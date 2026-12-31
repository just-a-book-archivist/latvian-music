% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 17. Lenda!
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr17.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "17. Lenda!" composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key c \major \time 2/4 \tempo "Rõemſaste, kähku." c'8 e'16[ g'16] c''8 c''8  |  % p028 T1
   d''8 c''8 b'8 a'8  |  % p028 T2
  \break  g'8 a'16[ b'16] c''16[ d''16] e''8  |  % p028 T3
   d''8. \once \override NoteColumn.force-hshift = #1.1 d''16 d''4  |  % p028 T4
   g''8.^\f d''16 e''8 d''8  |  % p028 T5
  \break  d''16[ c''16] b'16[ a'16] g'8 g'8  |  % p028 T6
   c''8^\markup { \italic "rit." } c''8 c''8 f''8  |  % p028 T7
   e''8. d''16 c''4 \bar "|." |  % p028 T8
}

tenorZwei = {
   c'8 e'16[ g'16] c''8 c''8 |  % p028 T1
   a'8 a'8 g'8 f'8 |  % p028 T2
   g'8 a'16[ b'16] c''16[ b'16] c''8 |  % p028 T3
   b'8. \once \override NoteColumn.force-hshift = #0 c''16 b'4 |  % p028 T4
   d''8. b'16 c''8 b'8 |  % p028 T5
   b'16[ a'16] g'16[ fis'16] g'8 g'8 |  % p028 T6
   c''8 bes'8 a'8 d''8 |  % p028 T7
   c''8. b'16 c''4 |  % p028 T8
}

bassEins = {
  \key c \major \time 2/4  c8 e16[ g16] c'16[ b16] a16[ g16]  |  % p028 T1
   a8 f8 f8 f8  |  % p028 T2
  \break  g8 g8 g8 g8  |  % p028 T3
   g8. a16 g4  |  % p028 T4
   b8. g16 g8 g8  |  % p028 T5
  \break  d8 d8 g16[ f!16] e16[ d16]  |  % p028 T6
   e8 g8 f8 a8  |  % p028 T7
   g8. f16 e4 \bar "|." |  % p028 T8
}

bassZwei = {
   c8 e16[ g16] c'16[ b16] a16[ g16] |  % p028 T1
   f8 f8 f8 f8 |  % p028 T2
   g8 f8 e16[ d16] c8 |  % p028 T3
   g8. fis16 g4 |  % p028 T4
   g8. g16 g8 g8 |  % p028 T5
   d8 d8 g16[ f16] e16[ d16] |  % p028 T6
   c8_\markup { \italic "rit." } e8 f8 f8 |  % p028 T7
   g8. g,16 c4 |  % p028 T8
}

worte = \lyricmode {
  \set stanza = "1."
  "Kau" -- "gel" "kõn" -- "nib" "ar" -- "mu" -- "ke" -- "ne,"  % p028 S1
  "tead" -- "ma" -- "ta" "on" "te" -- "ma" "tee." "Len" -- "da," "len" -- "da"  % p028 S2
  "lin" -- "nu" -- "ke" -- "ne!" "Kan" -- "na" "tal" -- "le" "ſõ" -- "nu" -- "me!"  % p028 S3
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Mõrsja ſüdant muljub mure," } "Kärſitu on tema meel," "Igatſus ei hinga, ſure," "Peiuſt räägib tema keel." } \hspace #6 \column { \concat { \hspace #3 "3. Lenda, lenda linnukene!" } "Üle järwe, üle maa," "Ütle, et kui armukene" "Wiibib, pian ſurema." } } } }
\markup { \vspace #0.5 }
\markup { \fill-line { \column { \concat { \hspace #3 "4. Tema armastus on mulle" } "Elu jõuuks igapäew." "Tema wiibimine jälle" "On mull rääkimata waew." } } }
\markup { \fill-line { "" "J. Eglon." } }

\score { \satz \midi { \tempo 4 = 80 } }
