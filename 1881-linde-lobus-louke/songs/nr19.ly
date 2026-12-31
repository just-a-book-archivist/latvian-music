% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 19. Pitkalt kiigub paadikene.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr19.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "19. Pitkalt kiigub paadikene." composer = "D. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key g \major \time 2/4 \tempo "Kiikudes." g'8^\p b'8 d''8 d''8  |  % p031 T1
   \after 16 ^\< g''8 d''8 b'8 \after 16 \! d''8  |  % p031 T2
  \break  d''8^\> c''8 a'8 \after 16 \! c''8  |  % p031 T3
   b'8. a'16 g'8 \oneVoice r8 \voiceOne |  % p031 T4
   g'8 b'8 d''8 d''8  |  % p031 T5
  \break  g''8^\markup { \italic "cresc." } g''8 g''8 g''8  |  % p032 T1
   a''8.^\f g''16 fis''8 e''8^\markup { \italic "dim." }  |  % p032 T2
   d''8 fis''8 g''4 \bar "|." |  % p032 T3
}

tenorZwei = {
   g'8 g'8 b'8 b'8 |  % p031 T1
   b'8 g'8 g'8 b'8 |  % p031 T2
   a'8 fis'8 d'8 fis'8 |  % p031 T3
   g'8 fis'8 g'8 s8 |  % p031 T4
   g'8 g'8 a'8 b'8 |  % p031 T5
   c''8 f''8 e''8 d''8 |  % p032 T1
   e''8. e''16 a'8 a'8 |  % p032 T2
   c''!8 c''8 b'4 |  % p032 T3
}

bassEins = {
  \key g \major \time 2/4  g8 d8 g8 d8  |  % p031 T1
   d8 d8 g8 g8  |  % p031 T2
  \break  fis8 d8 fis8 d8  |  % p031 T3
   g8 d8 d8 \oneVoice r8 \voiceOne |  % p031 T4
   g8 g8 fis8 g8  |  % p031 T5
  \break  g8 b8 c'8 g8  |  % p032 T1
   c'8. b16 a8 g8  |  % p032 T2
   fis8 a8 g4 \bar "|." |  % p032 T3
}

bassZwei = {
   g8 d8 g8 d8 |  % p031 T1
   \after 16 _\< g,8 b,8 d8 \after 16 \! g8 |  % p031 T2
   fis8_\> d8 fis8 \after 16 \! d8 |  % p031 T3
   g8 d8 b,8 s8 |  % p031 T4
   g8 g8 fis8 f8 |  % p031 T5
   e8_\markup { \italic "cresc." } d8 c8 b,8 |  % p032 T1
   a,8._\f b,16 c8 cis8_\markup { \italic "dim." } |  % p032 T2
   d8 d8 g,4 |  % p032 T3
}

worte = \lyricmode {
  \set stanza = "1."
  "Pit" -- "kalt" "kii" -- "gub" "paa" -- "di" -- "ke" -- "ne"  % p031 S1
  "möö" -- "da" "jõ" -- "ge" "e" -- "da" -- "ſi." "Mõt" -- "tes" "paa" -- "di"  % p031 S2
  "ää" -- "rel" "is" -- "tun," "waa" -- "tan" "ma" -- "ha" "laen" -- "des" -- "ſe."  % p032 S1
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Pealt küll hiilgwad, paikſe paiste" } "Armſaste neid kullatab," "Kuldne weſi ellal wiiſil" "Allapool mind meelitab." " " \concat { \hspace #3 "3. Aga küll ma teda tunnen!" } "Pealt nii kena waga ta:" "Alt ta põhi ſurma, waewa," "Koleduſt ſaab warjama." } \hspace #6 \column { \concat { \hspace #3 "4. Jõgi nagu armukene," } "Nagu Tiiu oled ſa:" "See ka mõistab naeratada," "Ellaſt, armſaſt meelita." " " \concat { \hspace #3 "5. Ära uſu, ära uſu" } "Waga ſilmanägu ſa —" "Waluſalt oh päraſt tunned," "Kuis ta mõiſtnud waleta!" } } } }
\markup { \fill-line { "" "Koidula." } }

\score { \satz \midi { \tempo 4 = 80 } }
