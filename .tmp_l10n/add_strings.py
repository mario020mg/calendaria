"""Adds this cycle's strings to every ARB and generated l10n file."""
import json
import sys
from pathlib import Path

KEYS = [
    'notNow', 'planFree', 'planFreeDetail', 'onboardingAccountRequiredTitle',
    'onboardingAccountRequiredText', 'onboardingPlansTitle',
    'onboardingFreeNeedsPremium',
]

T = {
    'en': ["Not now", "Free", "No DuaStella AI: plans by rules or with your own key.", "Your account", "DuaStella AI runs on our server, so it needs an account. Sign in with Google or with your email.", "Choose your plan", "DuaStella AI needs Premium. Choose another AI option."],
    'es': ["Ahora no", "Gratis", "Sin IA de DuaStella: planes por reglas o con tu propia key.", "Tu cuenta", "La IA de DuaStella va por nuestro servidor, así que necesita una cuenta. Inicia sesión con Google o con tu email.", "Elige tu plan", "La IA de DuaStella necesita Premium. Elige otra opción de IA."],
    'bg': ["Не сега", "Безплатно", "Без ИИ на DuaStella: планове по правила или с ваш собствен ключ.", "Вашият акаунт", "ИИ на DuaStella работи през нашия сървър, затова изисква акаунт. Влезте с Google или с имейла си.", "Изберете план", "ИИ на DuaStella изисква Premium. Изберете друга опция за ИИ."],
    'cs': ["Teď ne", "Zdarma", "Bez AI DuaStella: plány podle pravidel nebo s vaším vlastním klíčem.", "Váš účet", "AI DuaStella běží přes náš server, proto potřebuje účet. Přihlaste se přes Google nebo e-mailem.", "Vyberte si plán", "AI DuaStella vyžaduje Premium. Vyberte jinou možnost AI."],
    'da': ["Ikke nu", "Gratis", "Uden DuaStella-AI: planer efter regler eller med din egen nøgle.", "Din konto", "DuaStella-AI kører via vores server, så den kræver en konto. Log ind med Google eller med din e-mail.", "Vælg din plan", "DuaStella-AI kræver Premium. Vælg en anden AI-mulighed."],
    'de': ["Jetzt nicht", "Kostenlos", "Ohne DuaStella-KI: Pläne nach Regeln oder mit deinem eigenen Schlüssel.", "Dein Konto", "Die DuaStella-KI läuft über unseren Server und braucht deshalb ein Konto. Melde dich mit Google oder deiner E-Mail an.", "Wähle deinen Plan", "Die DuaStella-KI braucht Premium. Wähle eine andere KI-Option."],
    'el': ["Όχι τώρα", "Δωρεάν", "Χωρίς την ΤΝ της DuaStella: πλάνα με κανόνες ή με το δικό σας κλειδί.", "Ο λογαριασμός σας", "Η ΤΝ της DuaStella λειτουργεί μέσω του διακομιστή μας, γι' αυτό χρειάζεται λογαριασμό. Συνδεθείτε με Google ή με το email σας.", "Επιλέξτε πλάνο", "Η ΤΝ της DuaStella χρειάζεται Premium. Επιλέξτε άλλη επιλογή ΤΝ."],
    'et': ["Mitte praegu", "Tasuta", "Ilma DuaStella tehisintellektita: plaanid reeglite järgi või sinu oma võtmega.", "Sinu konto", "DuaStella tehisintellekt töötab meie serveri kaudu, seega on vaja kontot. Logi sisse Google'i või oma e-postiga.", "Vali oma pakett", "DuaStella tehisintellekt vajab Premiumit. Vali mõni muu tehisintellekti valik."],
    'fi': ["Ei nyt", "Ilmainen", "Ilman DuaStellan tekoälyä: suunnitelmat sääntöjen mukaan tai omalla avaimellasi.", "Tilisi", "DuaStellan tekoäly toimii palvelimemme kautta, joten se vaatii tilin. Kirjaudu Googlella tai sähköpostillasi.", "Valitse tilaus", "DuaStellan tekoäly vaatii Premiumin. Valitse toinen tekoälyvaihtoehto."],
    'fr': ["Pas maintenant", "Gratuit", "Sans l'IA DuaStella : plans par règles ou avec votre propre clé.", "Votre compte", "L'IA DuaStella passe par notre serveur, elle demande donc un compte. Connectez-vous avec Google ou votre e-mail.", "Choisissez votre offre", "L'IA DuaStella nécessite Premium. Choisissez une autre option d'IA."],
    'ga': ["Ní anois", "Saor in aisce", "Gan AI DuaStella: pleananna de réir rialacha nó le d'eochair féin.", "Do chuntas", "Ritheann AI DuaStella ar ár bhfreastalaí, mar sin teastaíonn cuntas. Sínigh isteach le Google nó le do ríomhphost.", "Roghnaigh do phlean", "Teastaíonn Premium ó AI DuaStella. Roghnaigh rogha AI eile."],
    'hr': ["Ne sada", "Besplatno", "Bez DuaStella AI-ja: planovi po pravilima ili s vašim vlastitim ključem.", "Vaš račun", "DuaStella AI radi preko našeg poslužitelja, pa treba račun. Prijavite se Googleom ili e-poštom.", "Odaberite plan", "DuaStella AI treba Premium. Odaberite drugu AI opciju."],
    'hu': ["Most nem", "Ingyenes", "DuaStella MI nélkül: szabályok szerinti tervek vagy a saját kulcsoddal.", "A fiókod", "A DuaStella MI a szerverünkön fut, ezért fiók kell hozzá. Jelentkezz be Google-lel vagy az e-mail-címeddel.", "Válassz csomagot", "A DuaStella MI-hez Premium kell. Válassz másik MI-lehetőséget."],
    'it': ["Non ora", "Gratis", "Senza l'IA di DuaStella: piani con regole o con la tua chiave.", "Il tuo account", "L'IA di DuaStella passa dal nostro server, quindi serve un account. Accedi con Google o con la tua email.", "Scegli il tuo piano", "L'IA di DuaStella richiede Premium. Scegli un'altra opzione di IA."],
    'lt': ["Ne dabar", "Nemokamai", "Be DuaStella DI: planai pagal taisykles arba su jūsų raktu.", "Jūsų paskyra", "DuaStella DI veikia per mūsų serverį, todėl reikia paskyros. Prisijunkite su Google arba el. paštu.", "Pasirinkite planą", "DuaStella DI reikia Premium. Pasirinkite kitą DI parinktį."],
    'lv': ["Ne tagad", "Bez maksas", "Bez DuaStella MI: plāni pēc noteikumiem vai ar jūsu atslēgu.", "Jūsu konts", "DuaStella MI darbojas caur mūsu serveri, tāpēc vajag kontu. Pierakstieties ar Google vai e-pastu.", "Izvēlieties plānu", "DuaStella MI vajag Premium. Izvēlieties citu MI iespēju."],
    'mt': ["Mhux issa", "B'xejn", "Mingħajr l-IA ta' DuaStella: pjanijiet b'regoli jew biċ-ċavetta tiegħek.", "Il-kont tiegħek", "L-IA ta' DuaStella taħdem fuq is-server tagħna, għalhekk teħtieġ kont. Idħol b'Google jew bl-email tiegħek.", "Agħżel il-pjan tiegħek", "L-IA ta' DuaStella teħtieġ Premium. Agħżel għażla oħra ta' IA."],
    'nl': ["Niet nu", "Gratis", "Zonder DuaStella-AI: plannen volgens regels of met je eigen sleutel.", "Je account", "DuaStella-AI draait op onze server, dus er is een account nodig. Log in met Google of met je e-mail.", "Kies je abonnement", "DuaStella-AI heeft Premium nodig. Kies een andere AI-optie."],
    'pl': ["Nie teraz", "Za darmo", "Bez AI DuaStella: plany według reguł albo z twoim własnym kluczem.", "Twoje konto", "AI DuaStella działa przez nasz serwer, więc wymaga konta. Zaloguj się przez Google lub e-mailem.", "Wybierz plan", "AI DuaStella wymaga Premium. Wybierz inną opcję AI."],
    'pt': ["Agora não", "Grátis", "Sem a IA da DuaStella: planos por regras ou com a tua própria chave.", "A tua conta", "A IA da DuaStella passa pelo nosso servidor, por isso precisa de uma conta. Inicia sessão com o Google ou com o teu email.", "Escolhe o teu plano", "A IA da DuaStella precisa de Premium. Escolhe outra opção de IA."],
    'ro': ["Nu acum", "Gratuit", "Fără IA DuaStella: planuri după reguli sau cu propria ta cheie.", "Contul tău", "IA DuaStella rulează pe serverul nostru, deci are nevoie de un cont. Conectează-te cu Google sau cu e-mailul tău.", "Alege-ți planul", "IA DuaStella necesită Premium. Alege altă opțiune de IA."],
    'sk': ["Teraz nie", "Zadarmo", "Bez AI DuaStella: plány podľa pravidiel alebo s vaším vlastným kľúčom.", "Váš účet", "AI DuaStella beží cez náš server, preto potrebuje účet. Prihláste sa cez Google alebo e-mailom.", "Vyberte si plán", "AI DuaStella vyžaduje Premium. Vyberte inú možnosť AI."],
    'sl': ["Ne zdaj", "Brezplačno", "Brez UI DuaStella: načrti po pravilih ali z vašim lastnim ključem.", "Vaš račun", "UI DuaStella deluje prek našega strežnika, zato potrebuje račun. Prijavite se z Googlom ali e-pošto.", "Izberite paket", "UI DuaStella potrebuje Premium. Izberite drugo možnost UI."],
    'sv': ["Inte nu", "Gratis", "Utan DuaStellas AI: planer enligt regler eller med din egen nyckel.", "Ditt konto", "DuaStellas AI körs via vår server, så den kräver ett konto. Logga in med Google eller med din e-post.", "Välj din plan", "DuaStellas AI kräver Premium. Välj ett annat AI-alternativ."],
}

ANCHOR = 'errorAiNeedsPremium'


def main(l10n_dir):
    d = Path(l10n_dir)
    assert len(T) == 24 and all(len(v) == len(KEYS) for v in T.values())
    for lang, values in T.items():
        arb = d / f'app_{lang}.arb'
        text = arb.read_text(encoding='utf-8')
        if '"notNow"' in text:
            continue
        end = text.rstrip().rfind('}')
        body = text[:end].rstrip()
        extra = ''.join(
            f',\n  {json.dumps(k)}: {json.dumps(v, ensure_ascii=False)}'
            for k, v in zip(KEYS, values))
        arb.write_text(body + extra + '\n}\n', encoding='utf-8')

        dart = d / f'app_localizations_{lang}.dart'
        text = dart.read_text(encoding='utf-8')
        end = text.rstrip().rfind('}')
        extra = ''.join(
            f'\n  @override\n  String get {k} => {json.dumps(v, ensure_ascii=False).replace("$", chr(92) + "$")};\n'
            for k, v in zip(KEYS, values))
        dart.write_text(text[:end].rstrip() + '\n' + extra + '}\n',
                        encoding='utf-8')

    base = d / 'app_localizations.dart'
    text = base.read_text(encoding='utf-8')
    if 'String get notNow;' not in text:
        anchor = f'  String get {ANCHOR};\n'
        i = text.index(anchor) + len(anchor)
        extra = ''.join(
            f"\n  /// No description provided for @{k}.\n  ///\n"
            f"  /// In en, this message translates to:\n"
            f"  /// **'{v}'**\n  String get {k};\n"
            for k, v in zip(KEYS, T['en']))
        base.write_text(text[:i] + extra + text[i:], encoding='utf-8')


if __name__ == '__main__':
    main(sys.argv[1])
