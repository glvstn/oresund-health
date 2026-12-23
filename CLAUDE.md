# Instruktioner för Claude

Läs `README.md` för hur projektet hänger ihop. Sajten är två fristående HTML-filer utan byggsteg, `app/index.html` och `app/karta.html`.

## Principer som inte ändras utan beslut i docs/beslut.md

1. **Hälsa och rörelse hålls isär.** Bara parametrar som säger något om ekologisk hälsa får betyg. Högvatten, salt inflöde och stark ström är väder, inte sjukdom. Påverkan, det människor gör mot sundet, beskrivs men betygsätts inte.
2. **Hitta inte på vetenskapen.** Gränser och klassningar lånas från myndigheter (HaV, HELCOM, vattendirektivet). Där sådana saknas jämförs mot historiken.
3. **Det sämsta delvärdet styr helheten.** Inga medelvärden som döljer problem.
4. **Normalt = p10 till p90** av dygnsmedel inom +-7 dagar från samma datum under basåren.
5. **Ärlig om osäkerhet.** Kort historik, luckor och ogranskade tolkningar sägs ut på sidan.
6. **Källangivelse på sidan**, med att datat är bearbetat.
7. **Respektera källornas villkor.** Hämta från SMHI högst en gång i timmen via en server och cacha. Besökares webbläsare frågar aldrig SMHI direkt.

## När du ändrar något

- Lägg till en rad i `docs/beslut.md` om en princip, gräns eller källa ändras.
- Uppdatera `docs/datakallor.md` om en källa läggs till eller tas bort.
- Uppdatera `docs/indikatorer.md` om ett mått, en gräns eller en beräkning ändras, och `README.md` om filer eller driften ändras.
- På kartan får illustrerat aldrig se ut som uppmätt. Varje illustrerat lager säger vad det är.
- Rör inte grenen `data` för hand, workflowen skriver över den.
- Repot är publikt. Skriv inga namn, mejl eller hemligheter i filerna.
- Kör `scripts/fetch_smhi.py` och kontrollera att utdata ser rimlig ut innan du drar slutsatser om läget.
