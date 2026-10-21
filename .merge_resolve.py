import glob, json, re, sys

ROOT = "/home/ss/Desktop/NewProyects/calendaria/app/lib/l10n/"
PAT = re.compile(r"<<<<<<< [^\n]*\n(.*?)=======\n(.*?)>>>>>>> [^\n]*\n", re.S)
KEY = re.compile(r'^\s*"([^"]+)"\s*:', re.M)

apply = "--apply" in sys.argv
for f in sorted(glob.glob(ROOT + "*.arb")):
    s = open(f).read()
    blocks = PAT.findall(s)
    if not blocks:
        continue
    def fix(m):
        ours, theirs = m.group(1), m.group(2)
        their_keys = set(KEY.findall(theirs))
        # drop top-level one-line entries from ours that theirs also defines
        kept = [l for l in ours.splitlines(True)
                if not (KEY.match(l) and KEY.match(l).group(1) in their_keys)]
        return "".join(kept) + theirs
    out = PAT.sub(fix, s)
    ok = True
    try:
        json.loads(out)
    except Exception as e:
        ok = False
        print("JSON ERR", f, e)
    print(f.split("/")[-1], len(blocks),
          [(KEY.findall(a), KEY.findall(b)) for a, b in blocks] if not apply else "", ok)
    if apply and ok:
        open(f, "w").write(out)
