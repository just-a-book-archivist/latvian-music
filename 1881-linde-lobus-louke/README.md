# Adolf Linde (ed.): *Lõbus Lõuke. Meeste healtele* (Tartu 1881)

*Eesti keeles:* Adolf Linde „Lõbus Lõuke. Meeste healtele“ (Tartu 1881), 34 laulu neljahäälsele meeskoorile. Noodid ja sõnad
on siin nii, nagu need on trükitud, vanas kirjaviisis, ja skaneeringuga võrreldud. Noodid on LilyPondi failides (`songs/`);
PDF ja MIDI on jaotises „Releases“.

*Latviski:* 34 dziesmas četrbalsīgam vīru korim ar igauņu tekstu; 24 no tām ir latviešu tautas melodijas. Notis un vārdi ir
salīdzināti ar skenējumu. Notis ir LilyPond failos (`songs/`); PDF un MIDI ir sadaļā „Releases“.

*Lõbus Lõuke* ("The merry lark, for men's voices") is an Estonian songbook for four-part male choir. It stands in this repository
because of its tunes: 24 of the 34 songs are marked *Läti rahwa wiis*, "Latvian folk tune", most of them in settings by Jānis Cimze
(printed *J. Zimſe*). Two are marked as German folk tunes. The words are Estonian; the last song is the Russian
imperial anthem in Russian, with an Estonian stanza below it.

| | |
|---|---|
| Title page | `Lõbus Lõuke. / Meeste healtele. / Toimetanud / A. Linde.` (`transcription/p001.txt`) |
| Published | Tartu: Schnakenburg, 1881 (*Schnakenburgi trükk ja kulu*). Censor's permit Tallinn, 25 January 1880 (p. 2). |
| Printed | Movable music type, the words in Fraktur, two staves (tenors, basses); no. 24 with a solo voice on a third. |
| Contents | Cover, title page, motto (p. 3), nos. 1–34 on pp. 5–53, table of contents (p. 54). The publisher's list on the back cover is not part of this edition. |
| Language | Estonian in the spelling of its time (`wiis`, `nüid`, long `ſ`); no. 34 Russian. |
| Source | Internet Archive: <https://archive.org/details/LindeLL1881>, copy of the National Library of Estonia. `pages.tsv` names the page of the item's `Linde-LL-1881.pdf` for each printed page. |
| State | first proofreading complete, 31 December 2026: every measure and every line of words confirmed at the scan |

## What is here

- `songs/nr01.ly` … `nr34.ly` — each song complete in one file: four voices, dynamics, the words under the notes, the further
  stanzas below. Set with LilyPond 2.24 and the font Charis SIL: `lilypond nr01.ly` gives `nr01.pdf` and `nr01.midi`.
- `source/p005.ly` … `p053.ly` — the music of each printed page, one measure per line, as checked.
- `transcription/cover.txt`, `p001.txt` … `p054.txt` — the words of each page, line by line as printed, the left column of the stanzas
  before the right one. `_word_` is letterspaced. Performance signs and words over the notes (*rit.*, *kõik*, *Tutti*) are in the songs.
- `transcription/anmerkungen.tsv` — notes on 62 places, in German and English (`note_en`). `T7` = measure 7 of the page,
  `oben` = the tenors' staff, `unten` = the basses' staff.
- `editionsrichtlinien.md` — the editorial rules in full (in German).

## How it was made and checked

1. **Music** read from the enlarged scans, the heads measured against the staff lines, then compared with the scan **measure by
   measure**; all 341 measures confirmed. Optical music recognition (Audiveris) could not read this type; it was used
   only to find systems and measures. The check changed no pitch; in four measures two neighbouring notes had been given to the wrong voices.
2. **Words** read from the scans and confirmed line by line, all 856 lines. In every system the syllables were counted against the notes.
3. **Whole songs** looked through as set; in seven measures two signs at one note were moved side by side, as printed.
4. **Completeness:** pp. 5–54 searched for print outside everything transcribed; only page numbers, sheet signatures, ornaments and a
   library stamp are left out.

Not done yet: a second reading of the notes, and listening to the songs. If you find an error, please open an issue.

## Editorial notes

- **As printed.** Pitches, durations, beams, slurs, dynamics and their place follow the print; line breaks follow the printed systems.
  Spelling is not touched, inconsistencies included: `ö` in large headings where the text has `õ` (`Töſidus`, but `tõſiſelt`), `Uks` for `Üks`.
- **Two heads on one stem line.** Where two neighbouring notes share one line of stem, the print does not say which voice sings which.
  Each place was decided from the print and is listed in `anmerkungen.tsv`.
- **Not set:** a dot that would make the measure too long (p. 7 m. 2) and a dot taken for a speck (p. 50 m. 3), both in the basses.
- **Supplied:** in no. 12 the flat of the key, printed in the first system only, stands in every system. In the table of contents the lost
  page numbers of nos. 10 and 11 stand in brackets.
- **Clefs.** The upper staff has a plain treble clef; the print does not say that tenors sing an octave lower. The MIDI sounds as written.
- **Limits of the MIDI:** the print gives words for the tempo, no numbers; the MIDI runs at ♩ = 80 throughout. Fermatas are
  not held and repeats are not played.

## The songs

Names as printed; who they are, below. "Tune" is the mark under the title.

| No. | Title | Pages | Music | Tune | Words |
|---|---|---|---|---|---|
| 1 | Laulud | 5–6 | J. Zimſe | Latvian | Dr. M. Weske |
| 2 | Karjapoiſs | 6–7 | J. Zimſe | Latvian | Dr. M. Weske |
| 3 | Iſa ſönad | 8–9 | J. Zimſe | Latvian | Dr. M. Weske |
| 4 | Ärka ka! | 9–11 | J. Zimſe | Latvian | Elſa |
| 5 | Tööutus iſamaale | 11–12 | J. Zimſe | Latvian | —g— |
| 6 | Waate | 13–14 | J. Zimſe | Latvian | P. |
| 7 | Töſidus | 14–15 | J. Zimſe | Latvian | J. E. |
| 8 | Nekrudi lahkumiſe laul | 15–16 | J. Zimſe | Latvian | Dr. M. Weske |
| 9 | Iſa talult lahkumine | 17–18 | J. Zimſe | Latvian | Dr. M. Weske |
| 10 | Soldati laul | 18–19 | J. Zimſe |  | Dr. M. Weske |
| 11 | Truu ſöber | 19–20 | Fr. Silcher |  | Dr. M. Weske |
| 12 | Kahjatſemine | 21–22 | J. Zimſe | Latvian | A. L. M. |
| 13 | Lahkumine | 22–23 | D. Zimſe |  | A. L. M. |
| 14 | Neiu pilk | 23–24 | J. S. ja J. Z. | Latvian | Dr. M. Weske |
| 15 | Huule ja ſüdame nöelamine | 25–26 | J. Zimſe | Latvian | Dr. M. Weske |
| 16 | Armastuſe igatſus | 26–27 | D. Zimſe | Latvian | A. L. M. |
| 17 | Lenda! | 28–29 | J. Zimſe | Latvian | J. Eglon |
| 18 | Sala wöim | 29–31 | J. Zimſe | German | J. E. |
| 19 | Pitkalt kiigub paadikene | 31–32 | D. Zimſe | Latvian | Koidula |
| 20 | Soowimine | 32–33 | J. Zimſe | Latvian | T. M. R. |
| 21 | Tamm | 34–35 | J. Zimſe | Latvian | J. E. |
| 22 | Wöeral maal | 35–36 | J. Zimſe | Latvian | Dr. M. Weske |
| 23 | Helwetia laul | 37–38 | J. Zimſe | Latvian | Dr. M. Weske |
| 24 | Emaſüda | 38–39 | D. Zimſe | Latvian | Koidula |
| 25 | Linnule | 40–41 | J. Zimſe | Latvian | A. Reinwaldt |
| 26 | Tolm ja pörm | 41–42 | D. Zimſe |  | Dr. R. Kreutzwald |
| 27 | Löbus laulmiſe koht | 42–43 | J. Zimſe | Latvian | Piirikiwi |
| 28 | Rahukoht | 44–45 | J. Zimſe | German | J. E. |
| 29 | Laene ladwal | 46–47 | J. Zimſe | Latvian | Piirikiwi |
| 30 | Talwel | 47–48 | J. Zimſe | Latvian | A. Reinwaldt |
| 31 | Kilplaste joogi laul | 49–50 | J. Zimſe |  |  |
| 32 | Toaſt | 50–51 | J. Zimſe |  |  |
| 33 | Toaſt | 51 |  |  |  |
| 34 | Боже Царя храни | 52–53 | А. Львовъ |  |  |

**Music:** J. Zimſe = Jānis Cimze (1814–1881), D. Zimſe = Davis Cimze (1821–1872), Friedrich Silcher (1789–1860), Aleksei Lvov (1798–1870).
**Words:** Dr. M. Weske = Mihkel Veske (1843–1890), Koidula = Lydia Koidula (1843–1886), Dr. R. Kreutzwald = Friedrich Reinhold
Kreutzwald (1803–1882), J. Eglon = Johannes Eglon (1836–1908); after the
[catalogue of the National Library of Estonia](https://www.digar.ee/arhiiv/et/raamatud/75844). Piirikiwi is a pseudonym of Ado
Grenzstein (1849–1916). The editor, Adolf Linde, lived 1851–1908.

**Not known** is who stands behind `Elſa`, `—g—`, `P.`, `J. E.` (perhaps Johannes Eglon), `A. L. M.`, `T. M. R.` and the `J. S.` of
no. 14; of A. Reinwaldt only the name is known. Hints are welcome.

## PDF and MIDI

PDFs and MIDI files of all 34 songs: release
[`linde-1881-1`](https://github.com/just-a-book-archivist/latvian-music/releases/tag/linde-1881-1).
