import glob
import json

en = json.load(open('lib/l10n/app_en.arb', encoding='utf-8'))
ks = [k for k in en if not k.startswith('@')]
tsv = [l.split('\t')[0] for l in open('.l10n_work/keys.tsv', encoding='utf-8').read().splitlines() if l.strip()]
print('en keys', len(ks), 'tsv', len(tsv), 'diff', set(ks) ^ set(tsv))
for f in sorted(glob.glob('lib/l10n/*.arb')):
    d = json.load(open(f, encoding='utf-8'))
    k = [x for x in d if not x.startswith('@')]
    print(f, len(k), 'missing', sorted(set(ks) - set(k))[:10])
