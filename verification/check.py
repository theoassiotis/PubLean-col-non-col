"""Check the source inventory, pinned dependencies and theorem contracts."""
from pathlib import Path
import argparse
import hashlib
import json
import re
import tomllib
from lean_lex import spans, token_hash, self_test

ROOT = Path(__file__).resolve().parents[1]
ALLOWED = {'propext', 'Classical.choice', 'Quot.sound'}

def load(name):
    return json.loads((ROOT/name).read_text())

def validate():
    self_test()
    expected = {}
    for line in (ROOT/'verification/files.sha256').read_text().splitlines():
        digest, name = line.split('  ', 1)
        p = ROOT/name
        assert p.resolve().is_relative_to(ROOT) and p.is_file() and not p.is_symlink(), name
        assert hashlib.sha256(p.read_bytes()).hexdigest() == digest, name
        expected[name] = digest
    actual = {p.relative_to(ROOT).as_posix() for p in ROOT.rglob('*') if p.is_file()
              and not {'.lake', '.git', '__pycache__'} & set(p.relative_to(ROOT).parts)}
    assert actual == set(expected) | {'verification/files.sha256'}, actual ^ set(expected)
    assert not (ROOT/'.github').exists()
    source = load('verification/lean-sources.json')
    holes = []
    for name, info in source.items():
        text = (ROOT/name).read_text()
        assert token_hash(text) == info['executable_token_sha256'], name
        for kind, word in spans(text):
            if kind == 'identifier' and word in {'sorry', 'admit', 'axiom'}:
                holes.append((name, word))
    assert len(holes) == 4 and all(n in {'comparators/core/Challenge.lean',
        'comparators/sine/Challenge.lean'} and w == 'sorry' for n,w in holes), holes
    lock = load('lake-manifest.json')
    for p in lock['packages']:
        if p['type'] == 'git':
            assert re.fullmatch('[0-9a-f]{40}', p['rev'])
            assert p['url'].split('/')[3] in {'leanprover', 'leanprover-community'}
        else:
            assert p['type'] == 'path' and p['dir'].startswith('vendor/')
            assert (ROOT/p['dir']/'lakefile.toml').is_file()
    for p in ROOT.rglob('lakefile.toml'):
        if '.lake' in p.parts: continue
        cfg = tomllib.loads(p.read_text())
        for dep in cfg.get('require', []):
            if 'git' in dep:
                assert dep['git'].split('/')[3] in {'leanprover', 'leanprover-community'}
            else:
                assert (p.parent/dep['path']).resolve().is_relative_to(ROOT)
                assert (p.parent/dep['path']/'lakefile.toml').is_file()
    statements = load('verification/statements.json')['statements']
    assert len(statements) == 4
    for suite in ['core','sine']:
        config = load(f'comparators/{suite}/comparator.json')
        assert set(config['permitted_axioms']) == ALLOWED
        named = {s['declaration'] for s in statements if s['suite'] == suite}
        assert set(config['theorem_names']) == named
        text = (ROOT/f'comparators/{suite}/Challenge.lean').read_text()
        for s in statements:
            if s['suite'] != suite: continue
            name = s['declaration'].split('.')[-1]
            start = re.search(r'(?m)^theorem '+name+r'\b', text).start()
            assert token_hash(text[start:text.index(':= by',start)].rstrip()) == s['signature_token_sha256']
    print(f'PASS inventory {len(expected)} files; Lean token contracts {len(source)}; four isolated challenge placeholders; dependency pins and theorem contracts.')

def axioms(path):
    text = Path(path).read_text()
    reports = re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", text, re.S)
    found = set()
    for name, raw in reports:
        assert {x.strip() for x in raw.split(',') if x.strip()} <= ALLOWED, name
        found.add(name)
    assert {'CollisionNoncollision.theorem12','CollisionNoncollision.theorem14',
        'CollisionNoncollision.theorem15','CollisionNoncollision.sineBeta_collision_qe_dichotomy_of_checked_tail'} <= found
    print('PASS main-result transitive axiom reports')

if __name__ == '__main__':
    if not __debug__: raise SystemExit('Python assertions must be enabled.')
    parser = argparse.ArgumentParser()
    parser.add_argument('--axiom-log')
    args = parser.parse_args()
    validate()
    if args.axiom_log: axioms(args.axiom_log)
