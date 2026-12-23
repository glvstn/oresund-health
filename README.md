# Hur mår Öresund

En dashboard som visar hur havet utanför Malmö mår, ungefär som Apple Health om Öresund vore en människa.

- Dashboarden: https://oresund-health.vercel.app
- Kartan: https://oresund-health.vercel.app/karta (ett test, länkas inte från dashboarden)

## Idén

Havsdata är många parametrar med komplexa värden. Sidan ska göra dem begripliga för någon som inte är oceanograf:

- **Hälsa** får betyg: syre vid botten mot myndigheternas gränser och temperatur mot normalt för årstiden.
- **Vitala värden** visar temperatur, syre, salthalt, klorofyll, klarhet och näringsämnen över tid. Bara temperatur och syre påverkar betyget.
- **Rörelse** beskrivs men betygsätts inte: ström, flödesriktning med prognos, vind och vattenstånd.
- **Påverkan** beskrivs men betygsätts inte: det människor gör mot sundet, i dag sjöfart och oljeutsläpp.

Kartan visar var mätningarna görs och spelar upp senaste dygnets flöde. Flödet och fartygen där är illustrerade och märkta så. Färgerna följer solen i Malmö, `?sol=dag`, `gryning`, `skymning` eller `natt` låser ett läge.

Sidan är ett fristående projekt. Ingen expert har granskat tolkningen.

## Så hänger det ihop

```
cron-job.org  ->  GitHub Actions  ->  grenen data  ->  Vercel  ->  webbläsaren
minut 17          hämtar, räknar      JSON-filer       /data/*.json
```

1. cron-job.org startar workflowen `refresh.yml` varje timme via GitHubs API. GitHubs eget schema startade aldrig och används inte.
2. Workflowen hämtar från SMHI och vind från DMI varje timme, strömprognosen fyra gånger per dygn, och SMHI:s arkiv och Copernicus en gång per dygn.
3. `scripts/publish_data.sh` lägger filerna i grenen `data`. Den har alltid bara en commit och skrivs över varje gång, så ändra inget där för hand.
4. Vercel servar `app/` och hämtar `/data/*.json` från grenen via raw.githubusercontent.com (se `vercel.json`). En push till `main` publicerar sajten.
5. Är senaste mätningen äldre än 6 timmar visar sidan inget betyg.

Näringsämnen och oljeutsläpp hämtas för hand en gång per år och checkas in. Sjöfartens siffror ligger direkt i `app/index.html`.

### Att hålla koll på

- Repot måste vara publikt, annars når Vercel inte datat.
- Token som cron-job.org använder gäller till 2027-11-22. Förnya den före dess.
- Hemligheter i GitHub Actions: `COPERNICUSMARINE_SERVICE_USERNAME` och `COPERNICUSMARINE_SERVICE_PASSWORD`. Inga andra behövs.
- Slutar sidan uppdateras, titta först under Actions på GitHub. Där går det också att starta en hämtning för hand.

## Filer

| Fil | Vad |
|---|---|
| `app/index.html` | Dashboarden, en fristående sida |
| `app/karta.html` | Kartan, en fristående sida |
| `app/naring.json`, `app/olja.json` | Årsdata som checkas in |
| `scripts/fetch_smhi.py` | Mätningar och normalspann från SMHI |
| `scripts/fetch_dmi.py` | Strömprognos och vind från DMI |
| `scripts/fetch_copernicus.py` | Klorofyll och klarhet från satellit |
| `scripts/fetch_shark.py` | Näringsämnen från SHARK, för hand |
| `scripts/fetch_helcom_oil.py` | Oljeutsläpp från HELCOM, för hand |
| `scripts/publish_data.sh` | Publicerar datat i grenen `data`, körs av workflowen |
| `docs/beslut.md` | Beslutslogg och öppna frågor |
| `docs/datakallor.md` | Källor, licenser, åtkomst och vad som valts bort |
| `docs/indikatorer.md` | Parametrar, gränser och hur normalt räknas |
| `data/` | Lokala uttag, checkas inte in |

## Kör lokalt

```
npm run dev       # öppna http://localhost:8000, kartan ligger på /karta.html
npm run data      # senaste dygnet från SMHI, högst en gång i timmen
npm run data:all  # även arkivet och normalspannet, tar en stund
npm run dmi       # strömprognos och vind från DMI
npm run naring    # näringsämnen, en gång per år
npm run olja      # oljeutsläpp, en gång per år
```

Det behövs Python 3 men ingen `npm install`. `npm run dev` länkar in `data/` i sajten och hämtar från SMHI om det inte finns något än. Är det lokala datat äldre än 6 timmar visar dashboarden inget betyg, kör då `npm run data`. Kartan använder i stället datat från den publicerade sidan.

Klorofyll och klarhet kräver ett gratis konto hos Copernicus Marine:

```
pip install copernicusmarine
copernicusmarine login
python3 scripts/fetch_copernicus.py
```

## Årsdata

- **Näringsämnen:** proverna från Klagshamn når SHARK ett till två år efter provtagning. Kör `npm run naring` när ett nytt år har publicerats, kontrollera utskriften och committa `app/naring.json`.
- **Oljeutsläpp:** HELCOM uppdaterar en gång per år. Kör `npm run olja`, kontrollera och committa `app/olja.json`. Ändra också årtalen i sidfoten.

## Källor

SMHI, SHARK, DMI, Copernicus Marine och HELCOM, allt bearbetat. Kartan bygger på OpenFreeMap och OpenStreetMap. Licenser och källangivelser står i `docs/datakallor.md` och i sidornas sidfot.
