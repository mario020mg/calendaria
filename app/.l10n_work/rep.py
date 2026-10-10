"""Applies exact-once replacements from a spec file.

Spec format:
FILE path/to/file.dart
<<<<
old text
====
new text
>>>>
(repeatable; FILE switches the target file)
"""
import sys

spec = open(sys.argv[1], encoding='utf-8').read().split('\n')
target = None
files = {}
i = 0
errors = []
while i < len(spec):
    line = spec[i]
    if line.startswith('FILE '):
        target = line[5:].strip()
        if target not in files:
            files[target] = open(target, encoding='utf-8').read()
        i += 1
    elif line == 'KEYS':
        k = spec.index('ENDKEYS', i)
        keys_to_add = [l for l in spec[i + 1:k] if l.strip()]
        for l in keys_to_add:
            if len(l.split('\t')) != 3:
                errors.append(f'bad key line: {l!r}')
        files.setdefault('__keys__', []).extend(keys_to_add)
        i = k + 1
    elif line == '<<<<':
        j = spec.index('====', i)
        k = spec.index('>>>>', j)
        old = '\n'.join(spec[i + 1:j])
        new = '\n'.join(spec[j + 1:k])
        n = files[target].count(old)
        if n != 1:
            errors.append(f'{target}: {n} matches for:\n{old}\n')
        else:
            files[target] = files[target].replace(old, new)
        i = k + 1
    else:
        i += 1
if errors:
    print('\n'.join(errors))
    sys.exit(1)
new_keys = files.pop('__keys__', [])
existing = {l.split('\t')[0] for l in open('.l10n_work/keys.tsv', encoding='utf-8') if l.strip()}
for l in new_keys:
    if l.split('\t')[0] in existing:
        print('duplicate key', l.split('\t')[0])
        sys.exit(1)
    existing.add(l.split('\t')[0])
for path, text in files.items():
    open(path, 'w', encoding='utf-8').write(text)
with open('.l10n_work/keys.tsv', 'a', encoding='utf-8') as f:
    for l in new_keys:
        f.write(l + '\n')
print('ok', len(files))
