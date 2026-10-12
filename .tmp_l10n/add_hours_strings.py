"""Adds wake/bed/plannable strings and rewrites guideHoursText in every locale."""
import json
import re
import sys
from pathlib import Path

KEYS = ['settingsWakeTime', 'settingsBedTime', 'settingsPlanFrom',
        'settingsPlanUntil', 'settingsSleepWindowError']

T = {
    'en': ["Wake-up time", "Bedtime", "Plan from", "Plan until", "The hours to plan must fall between your wake-up time and your bedtime.", "Set above when you wake up and go to bed, and which hours in between can be planned: the plan will only use those. Save to continue."],
    'es': ["Hora de levantarse", "Hora de acostarse", "Planificar desde", "Planificar hasta", "Las horas para planificar tienen que estar entre la hora de levantarte y la de acostarte.", "Pon arriba a qué hora te levantas y te acuestas, y qué horas de en medio se pueden planificar: el plan solo usará esas. Guárdalo para seguir."],
    'bg': ["Час на ставане", "Час на лягане", "Планиране от", "Планиране до", "Часовете за планиране трябва да са между ставането и лягането.", "Задайте горе кога ставате и лягате и кои часове между тях могат да се планират: планът ще използва само тях. Запазете, за да продължите."],
    'cs': ["Čas vstávání", "Čas spánku", "Plánovat od", "Plánovat do", "Hodiny k plánování musí být mezi časem vstávání a časem spánku.", "Nahoře nastavte, kdy vstáváte a chodíte spát a které hodiny mezi tím lze plánovat: plán použije jen ty. Pro pokračování uložte."],
    'da': ["Står op", "Går i seng", "Planlæg fra", "Planlæg til", "Timerne til planlægning skal ligge mellem, hvornår du står op og går i seng.", "Angiv øverst, hvornår du står op og går i seng, og hvilke timer derimellem der kan planlægges: planen bruger kun dem. Gem for at fortsætte."],
    'de': ["Aufstehen", "Schlafengehen", "Planen ab", "Planen bis", "Die planbaren Stunden müssen zwischen Aufstehen und Schlafengehen liegen.", "Lege oben fest, wann du aufstehst und schlafen gehst und welche Stunden dazwischen geplant werden dürfen: Der Plan nutzt nur diese. Speichere, um fortzufahren."],
    'el': ["Ώρα αφύπνισης", "Ώρα ύπνου", "Προγραμματισμός από", "Προγραμματισμός έως", "Οι ώρες προγραμματισμού πρέπει να είναι ανάμεσα στην ώρα αφύπνισης και την ώρα ύπνου.", "Όρισε επάνω πότε ξυπνάς και πότε πας για ύπνο, και ποιες ώρες ενδιάμεσα μπορούν να προγραμματιστούν: το πλάνο θα χρησιμοποιεί μόνο αυτές. Αποθήκευσε για να συνεχίσεις."],
    'et': ["Ärkamisaeg", "Magamamineku aeg", "Planeeri alates", "Planeeri kuni", "Planeeritavad tunnid peavad jääma ärkamise ja magamamineku vahele.", "Määra üleval, millal sa ärkad ja magama lähed ning milliseid tunde nende vahel saab planeerida: plaan kasutab ainult neid. Jätkamiseks salvesta."],
    'fi': ["Heräämisaika", "Nukkumaanmenoaika", "Suunnittele alkaen", "Suunnittele asti", "Suunniteltavien tuntien on oltava heräämisen ja nukkumaanmenon välissä.", "Aseta ylhäällä, milloin heräät ja menet nukkumaan ja mitkä tunnit niiden välillä voi suunnitella: suunnitelma käyttää vain niitä. Tallenna jatkaaksesi."],
    'fr': ["Heure de lever", "Heure de coucher", "Planifier à partir de", "Planifier jusqu'à", "Les heures à planifier doivent être comprises entre ton lever et ton coucher.", "Indique en haut quand tu te lèves et te couches, et quelles heures entre les deux peuvent être planifiées : le plan n'utilisera que celles-là. Enregistre pour continuer."],
    'ga': ["Am éirithe", "Am codlata", "Pleanáil ó", "Pleanáil go dtí", "Caithfidh na huaireanta pleanála a bheith idir am éirithe agus am codlata.", "Socraigh thuas cathain a éiríonn tú agus a théann tú a chodladh, agus cé na huaireanta eatarthu is féidir a phleanáil: ní úsáidfidh an plean ach iad sin. Sábháil chun leanúint ar aghaidh."],
    'hr': ["Vrijeme buđenja", "Vrijeme spavanja", "Planiraj od", "Planiraj do", "Sati za planiranje moraju biti između buđenja i odlaska na spavanje.", "Gore postavite kada se budite i idete spavati te koji se sati između mogu planirati: plan će koristiti samo njih. Spremite za nastavak."],
    'hu': ["Ébredés", "Lefekvés", "Tervezés ettől", "Tervezés eddig", "A tervezhető óráknak az ébredés és a lefekvés közé kell esniük.", "Fent add meg, mikor kelsz és fekszel le, és közte mely órák tervezhetők: a terv csak ezeket használja. A folytatáshoz ments."],
    'it': ["Ora della sveglia", "Ora di andare a letto", "Pianifica dalle", "Pianifica fino alle", "Le ore da pianificare devono stare tra la sveglia e l'ora di andare a letto.", "Indica in alto quando ti svegli e vai a letto, e quali ore in mezzo si possono pianificare: il piano userà solo quelle. Salva per continuare."],
    'lt': ["Kėlimosi laikas", "Ėjimo miegoti laikas", "Planuoti nuo", "Planuoti iki", "Planuojamos valandos turi būti tarp kėlimosi ir ėjimo miegoti.", "Viršuje nurodykite, kada keliatės ir einate miegoti ir kurias valandas tarp jų galima planuoti: planas naudos tik jas. Išsaugokite, kad tęstumėte."],
    'lv': ["Celšanās laiks", "Gulētiešanas laiks", "Plānot no", "Plānot līdz", "Plānojamajām stundām jābūt starp celšanos un gulētiešanu.", "Augšā norādi, kad tu celies un ej gulēt un kuras stundas starp tām var plānot: plāns izmantos tikai tās. Saglabā, lai turpinātu."],
    'mt': ["Meta tqum", "Meta torqod", "Ippjana minn", "Ippjana sa", "Is-sigħat għall-ippjanar iridu jkunu bejn meta tqum u meta torqod.", "Issettja hawn fuq meta tqum u meta torqod, u liema sigħat bejniethom jistgħu jiġu ppjanati: il-pjan juża biss dawk. Issejvja biex tkompli."],
    'nl': ["Opstaan", "Naar bed", "Plannen vanaf", "Plannen tot", "De te plannen uren moeten tussen opstaan en naar bed gaan liggen.", "Stel bovenaan in wanneer je opstaat en naar bed gaat, en welke uren daartussen gepland mogen worden: het plan gebruikt alleen die. Sla op om verder te gaan."],
    'pl': ["Pobudka", "Pójście spać", "Planuj od", "Planuj do", "Godziny do planowania muszą mieścić się między pobudką a pójściem spać.", "Ustaw u góry, kiedy wstajesz i kładziesz się spać oraz które godziny pomiędzy można planować: plan użyje tylko ich. Zapisz, aby kontynuować."],
    'pt': ["Hora de acordar", "Hora de deitar", "Planear a partir de", "Planear até", "As horas a planear têm de ficar entre a hora de acordar e a de deitar.", "Indica em cima a que horas acordas e te deitas, e que horas pelo meio se podem planear: o plano só usará essas. Guarda para continuar."],
    'ro': ["Ora de trezire", "Ora de culcare", "Planifică de la", "Planifică până la", "Orele de planificat trebuie să fie între ora de trezire și cea de culcare.", "Setează sus când te trezești și te culci și ce ore dintre ele pot fi planificate: planul va folosi doar acelea. Salvează pentru a continua."],
    'sk': ["Čas vstávania", "Čas spánku", "Plánovať od", "Plánovať do", "Hodiny na plánovanie musia byť medzi časom vstávania a časom spánku.", "Hore nastavte, kedy vstávate a chodíte spať a ktoré hodiny medzi tým sa dajú plánovať: plán použije len tie. Na pokračovanie uložte."],
    'sl': ["Čas vstajanja", "Čas spanja", "Načrtuj od", "Načrtuj do", "Ure za načrtovanje morajo biti med vstajanjem in odhodom spat.", "Zgoraj nastavite, kdaj vstanete in greste spat ter katere ure vmes je mogoče načrtovati: načrt bo uporabljal samo te. Za nadaljevanje shranite."],
    'sv': ["Uppstigning", "Läggdags", "Planera från", "Planera till", "Timmarna att planera måste ligga mellan när du går upp och när du lägger dig.", "Ange överst när du går upp och lägger dig, och vilka timmar däremellan som får planeras: planen använder bara dem. Spara för att fortsätta."],
}

ANCHOR = 'onboardingFreeNeedsPremium'


def dart_str(v):
    return json.dumps(v, ensure_ascii=False).replace('$', '\\$')


def main(l10n_dir):
    d = Path(l10n_dir)
    assert len(T) == 24 and all(len(v) == len(KEYS) + 1 for v in T.values())
    for lang, values in T.items():
        new, guide = values[:-1], values[-1]

        arb = d / f'app_{lang}.arb'
        text = arb.read_text(encoding='utf-8')
        text, n = re.subn(r'("guideHoursText": )"(?:[^"\\]|\\.)*"',
                          lambda m: m.group(1) + json.dumps(guide, ensure_ascii=False),
                          text)
        assert n == 1, (lang, 'arb guide')
        if '"settingsWakeTime"' not in text:
            end = text.rstrip().rfind('}')
            body = text[:end].rstrip()
            extra = ''.join(
                f',\n  {json.dumps(k)}: {json.dumps(v, ensure_ascii=False)}'
                for k, v in zip(KEYS, new))
            text = body + extra + '\n}\n'
        arb.write_text(text, encoding='utf-8')

        dart = d / f'app_localizations_{lang}.dart'
        text = dart.read_text(encoding='utf-8')
        text, n = re.subn(
            r"(String get guideHoursText =>)\s*(?:'(?:[^'\\]|\\.)*'|\"(?:[^\"\\]|\\.)*\");",
            lambda m: m.group(1) + ' ' + dart_str(guide) + ';', text)
        assert n == 1, (lang, 'dart guide')
        if 'get settingsWakeTime' not in text:
            end = text.rstrip().rfind('}')
            extra = ''.join(
                f'\n  @override\n  String get {k} => {dart_str(v)};\n'
                for k, v in zip(KEYS, new))
            text = text[:end].rstrip() + '\n' + extra + '}\n'
        dart.write_text(text, encoding='utf-8')

    base = d / 'app_localizations.dart'
    text = base.read_text(encoding='utf-8')
    text, n = re.subn(
        r"(/// No description provided for @guideHoursText\.\n  ///\n  /// In en, this message translates to:\n  /// \*\*')[^\n]*('\*\*)",
        lambda m: m.group(1) + T['en'][-1] + m.group(2), text)
    assert n == 1, 'base guide'
    if 'String get settingsWakeTime;' not in text:
        anchor = f'  String get {ANCHOR};\n'
        i = text.index(anchor) + len(anchor)
        extra = ''.join(
            f"\n  /// No description provided for @{k}.\n  ///\n"
            f"  /// In en, this message translates to:\n"
            f"  /// **'{v}'**\n  String get {k};\n"
            for k, v in zip(KEYS, T['en']))
        text = text[:i] + extra + text[i:]
    base.write_text(text, encoding='utf-8')


if __name__ == '__main__':
    main(sys.argv[1])
