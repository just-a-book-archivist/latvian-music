% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 6. Waate.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr06.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "6. Waate." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key bes \major \time 2/4 \tempo "Rõemſaste." c''8.-\tweak X-offset #-10.5 ^\markup { "Ükſikud." } -\tweak X-offset #-2 ^\p c''16 c''8 ees''8  |  % p013 T1
   d''8. c''16 bes'8 bes'8  |  % p013 T2
  \break  f''8. g''16 f''8 d''8  |  % p013 T3
   c''8. c''16 c''4 \bar ".|:" |  % p013 T4
   ees''!8.^\markup { "kõik" } ees''16 ees''8 c''8  |  % p013 T5
  \break  d''8. c''16 bes'8 bes'8  |  % p013 T6
   c''8. bes'16 a'8 f'8  |  % p013 T7
   bes'8. bes'16 bes'4 \bar ":|." |  % p013 T8
}

tenorZwei = {
   a'8. a'16 a'8 c''8 |  % p013 T1
   bes'8. a'16 bes'8 bes'8 |  % p013 T2
   bes'8. bes'16 bes'8 bes'8 |  % p013 T3
   a'8. bes'16 a'4 |  % p013 T4
   c''8. c''16 c''8 g'8 |  % p013 T5
   a'8. a'16 g'8 g'8 |  % p013 T6
   g'8. g'16 f'8 f'8 |  % p013 T7
   f'8. g'16 f'4 |  % p013 T8
}

bassEins = {
  \key bes \major \time 2/4  f8. f16 f8 f8  |  % p013 T1
   f8. f16 f8 f8  |  % p013 T2
  \break  d8. ees16 d8 f8  |  % p013 T3
   f8. g16 f4 \bar ".|:" |  % p013 T4
   g8. g16 g8 g8  |  % p013 T5
  \break  fis8. fis16 g8 g8  |  % p013 T6
   e8. e16 f8 f8  |  % p013 T7
   d8. ees16 d4 \bar ":|." |  % p013 T8
}

bassZwei = {
   f8._\p f16 f8 a,8 |  % p013 T1
   bes,8. ees16 d8 d8 |  % p013 T2
   bes,8. bes,16 bes,8 d8 |  % p013 T3
   f8. e16 f4 |  % p013 T4
   c8. c16 c8 ees8 |  % p013 T5
   d8. d16 g8 g8 |  % p013 T6
   c8. c16 f8 ees8 |  % p013 T7
   bes,8. bes,16 bes,4 |  % p013 T8
}

worte = \lyricmode {
  \set stanza = "1."
  "Kõr" -- "ges" "tae" -- "was" "pais" -- "tab" "päi" -- "ke,"  % p013 S1
  "waa" -- "tab" "al" -- "la" "lah" -- "kes" -- "te," "ſaa" -- "dab" "wal" -- "gus" --  % p013 S2
  "tu" -- "ſe" "läi" -- "ke" "E" -- "ma" -- "jõ" -- "e" "a" -- "rus" -- "ſe."  % p013 S3
}
satz = \new ChoirStaff <<
  \new Staff << \clef treble \mergeDifferentlyDottedOn
    \new Voice = "tenorEins" { \voiceOne \autoBeamOff \dynamicUp \tenorEins }
    \new Voice = "tenorZwei" { \voiceTwo \autoBeamOff \dynamicDown \tenorZwei }
  >>
  \new Lyrics \lyricsto "tenorEins" { \worte }
  \new Staff << \clef bass \mergeDifferentlyDottedOn
    \new Voice = "bassEins" { \voiceOne \autoBeamOff \dynamicUp \bassEins }
    \new Voice = "bassZwei" { \voiceTwo \autoBeamOff \dynamicDown \bassZwei }
  >>
>>
\score { \satz \layout { } }
\markup { \vspace #1 }
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Igawene priius aimu" } "Ohkab rinnas kuſtmata," "Elustab ſu närtſind waimu" "Wõidu rikka wõimuga." " " \concat { \hspace #3 "3. Emajõgi ammu õhkas" } "Külma talwe katte all;" "Nüid ta kange katte lõhkus" "Päikſe paistel palawal." } \hspace #6 \column { \concat { \hspace #3 "4. Orja ike rahwaſt ſundis" } "Muljus maha mudasſe;" "Aga rahwas priiuſt tundis" "Priius tuli rahwale." " " \concat { \hspace #3 "5. Weſi laias laenes liigub" } "Naeratelleb päikſele;" "Jääde ſoga kõigub, kiigub," "Nutab ſurmas nukraste." } } } }
\markup { \fill-line { "" "P." } }

\score { \satz \midi { \tempo 4 = 80 } }
