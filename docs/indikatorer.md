# Indikatorer

## Hälsa (betygsätts)

| Del | Mått | Bedömning |
|---|---|---|
| Andning | Syrehalt vid botten, mg/l (SMHI ml/l x 1,429) | 6 eller mer: God. 4 till 6: Ansträngd. 2 till 4: Syrebrist. Under 2: Akut syrebrist |
| Temperatur | Dygnsmedel vid botten mot normalt, hela dygn | Över p90 tre dygn i rad: För varm. Annars: Normal. Kallare än normalt ger ingen varning |
| Helhet | Sämsta delbetyget | Mår bra, Lite ansträngd, Mår dåligt, Mår mycket dåligt |

## Vitala värden utan betyg (beskrivs mot normalt)

| Mått | Beskrivning |
|---|---|
| Salthalt vid botten | Över normalt betyder att salt Kattegattvatten trängt in, under normalt Östersjövatten. Ingen myndighetsgräns, och salt inflöde är väder (princip 1) |
| Klarhet vid ytan, satellit | Djupet där ljuset halverats, ln 2 / KD490, median över samma ruta som klorofyll, molnfria dygn mars till oktober. Grumligare, normalt eller klarare än normalt. Inte siktdjup |
| Klorofyll vid ytan, satellit | Median över en ruta kring Flinten, molnfria dygn mars till oktober. Mindre, normalt eller mer alger än normalt. Satelliten visar högre värden än vattenproven, så ingen jämförelse med HaV:s gränser |

## Rörelse (beskrivs)

| Mått | Beskrivning |
|---|---|
| Vattenstånd Klagshamn | Lågvatten, normalt eller högvatten mot normalspannet |
| Strömhastighet | Lugnare, normal eller kraftigare än normalt |
| Flöde | Skanör minus Viken. Över +5 cm norrut, under -5 cm söderut, däremellan nästan stilla |
| Vind vid Drogden fyr | Styrka enligt SMHI:s vindskala (svag, måttlig, frisk, hård, storm, orkan) och riktning varifrån det blåser. Förklarar strömmen, inget betyg |
| Prognos för flödet | DMI:s havsmodell, Skanör minus Viken per timme fem dygn framåt. Per dygn: norrut eller söderut efter medianen, osäkert under 10 cm, växlar om minst en fjärdedel av timmarna går åt vardera hållet |

## Näringsämnen (årsstatus, påverkar inte helheten)

| Mått | Bedömning |
|---|---|
| Totalkväve, totalfosfor, DIN, DIP vinter (dec till feb) och totalkväve, totalfosfor sommar (juli till aug), Klagshamn 0 till 10 m | Treårsmedel mot HVMFS 2019:25 bilaga 5, kusttyp 7, salthaltsberoende referens. Sammanvägt med normaliserat EK (bilaga 4, formel 1): Hög, God, Måttlig, Otillfredsställande, Dålig |
| Klorofyll sommar (juli till aug), 0,5 m | Treårsmedel mot bilaga 4 tabell 3.4, typ 7. Bedöms för sig |

Värden under rapporteringsgränsen räknas som halva gränsen.

### HaV:s gränser för klorofyll och näringsämnen

Läst ur HVMFS 2019:25, bilaga 4 tabell 3.4 och bilaga 5 tabell 2.2 till 2.7, 2026-11-23. SHARK placerar Klagshamn i typ 7, Skånes kustvatten (vattenförekomsten S Öresunds kustvatten). Typ 6 är Öresunds kustvatten. Vilken typ som gäller vid Flinten är inte kontrollerat.

- Gränserna gäller medelvärden över minst tre år från månadsvis provtagning i ytvattnet (0 till 10 m), inte enskilda prov. Näringsämnen bedöms på vinter (dec till mars för typ 6, dec till feb för typ 7) och sommar (juni till aug för typ 6, juli till aug för typ 7). Klorofyll på sommarhalter.
- EK = referensvärde delat med uppmätt värde. Referensvärdet beror på salthalten.
- God/Måttlig i µmol/l vid salthalt 15 (typ 6 / typ 7): totalkväve vinter 22,1 / 20,2, DIN vinter 3,4 / 3,4, totalfosfor vinter 0,80 / 0,72, DIP vinter 0,51 / 0,40, totalkväve sommar 17,2 / 19,5, totalfosfor sommar 0,49 / 0,40. Klorofyll sommar 1,59 / 1,94 µg/l.
- Osäkert: tabell 3.4 markerar med grått vilka typer som ska salthaltskorrigeras för klorofyll. Färgen syns inte i textutdraget.
- Slutsats: passar som årsstatus, inte som läget nu.

## Påverkan (beskrivs, betygsätts aldrig)

| Mått | Beskrivning |
|---|---|
| Oljeutsläpp | Observerade av flygövervakningen inom Öresund per år, HELCOM 1998 till senaste år. Senaste årets antal och spannet de senaste tio åren. Ingen jämförelse mot normalt |
| Sjöfart | Fartyg per år som passerar Öresunds södra infart (Stevns till Falsterbo), HELCOM 2006 till 2020. Andel per fartygstyp och ungefär antal per dag. Statiskt, ingen jämförelse mot normalt |

## Hur normalt räknas

1. Dygnsmedel per dag från timvärden.
2. För varje dag på året: alla dygnsmedel inom +-7 dagar från samma datum under basåren.
3. Normalspann = p10 till p90 av dessa. Normalvärde = medel.

Varje timme räknas en gång. Överlappar arkivet och senaste dygnet går SMHI:s granskade arkivvärde före. Pågående dygn markeras som ofullständigt (`partial`), med antal mätningar (`n`). 29 februari jämförs som 28 februari.

Basår: temperatur och salthalt 2017 till 2025, ström 2009 till 2025, vattenstånd 1996 till 2025 (30 år, så landhöjning och havsnivåhöjning inte snedvrider för mycket), syre 2024 till 2025 (för kort, därför fasta gränser).

## Kartan (`/karta`, betygsätter ingenting)

| Lager | Läge | Hur det räknas |
|---|---|---|
| Mätpunkter | Uppmätt | Senaste värdet per station. Flinten 16 får färg efter syrets gränser ovan |
| Vattnets flöde | Illustrerat | Riktning och takt ur Skanör minus Viken, timme för timme senaste dygnet. Under 5 cm nästan stilla, inget flöde om mätningen är äldre än 6 timmar. Linjerna är inte en strömmodell |
| Fartyg | Illustrerat | Femton fartyg med HELCOM:s andelar per typ 2020. Femton är vårt eget antagande: 78 passager per dygn och cirka fem timmar per passage |

## Kandidater

- Längre syrehistorik ur SHARK, för ett normalspann.
- Skiktning, skillnaden mellan ytsalt och bottensalt.
- Biologi: fisk, bottenfauna, tumlare, ålgräs, som årstrend.
