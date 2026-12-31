% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 13. Lahkumine.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr13.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "13. Lahkumine." composer = "D. Zimſe." arranger = "" tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key g \major \time 3/4 \partial 4 \tempo "Parajaste." d''8^\mf d''8  |  % p022 T1
   e''4 d''4 a'8 a'8  |  % p022 T2
   c''4 b'4 g'8 g'8  |  % p022 T3
  \break  b'4 a'4 e'8 fis'8  |  % p022 T4
   g'4  \oneVoice r4 \voiceOne  d''8^\f d''8  |  % p022 T5
   g''4 fis''4 d''8 d''8  |  % p022 T6
  \break  e''4 d''4 a'8^\> c''8  |  % p023 T1
   e''4 d''4 c''8 a'8  |  % p023 T2
  %{dauer 2/4%} \after 8 \! g'4 \oneVoice r4 \voiceOne \bar "|."  % p023 T3
}

tenorZwei = {
  \partial 4 b'8 b'8 |  % p022 T1
   c''4 b'4 a'8 g'8 |  % p022 T2
   fis'4 g'4 g'8 f'8 |  % p022 T3
   e'4 e'4 e'8 d'8 |  % p022 T4
   d'4  s4  b'8 c''8 |  % p022 T5
   d''4 d''4 g'8 b'8 |  % p022 T6
   a'4 d'4 e'8 a'8 |  % p023 T1
   ais'4 b'4 e'8 fis'8 |  % p023 T2
   g'4 s4  % p023 T3
}

bassEins = {
  \key g \major \time 3/4 \partial 4 g8 g8  |  % p022 T1
   fis4 g4 fis8 e8  |  % p022 T2
   dis4 e4 e8 d8  |  % p022 T3
  \break  c4 c4 c8 \once \override NoteColumn.force-hshift = #1.1 c8  |  % p022 T4
   b,4  \oneVoice r4 \voiceOne  g8 a8  |  % p022 T5
   b4 a4 g8 g8  |  % p022 T6
  \break  fis4 g4 a8 e8  |  % p023 T1
   g4 g4 d8 d8  |  % p023 T2
  %{dauer 2/4%} b,4 \oneVoice r4 \voiceOne \bar "|."  % p023 T3
}

bassZwei = {
  \partial 4 g8_\mf g8 |  % p022 T1
   fis4 g4 fis8 e8 |  % p022 T2
   dis4 e4 e8 d8 |  % p022 T3
   c4 c4 a,8 \once \override NoteColumn.force-hshift = #0 d8 |  % p022 T4
   g,4  s4  g8_\f g8 |  % p022 T5
   g4 d4 b,8 g,8 |  % p022 T6
   c4 b,4 c8_\> c8 |  % p023 T1
   cis4 d4 d8 c8 |  % p023 T2
   \after 8 \! g,4 s4  % p023 T3
}

worte = \lyricmode {
  \set stanza = "1."
  "Ko" -- "du" -- "ke" -- "ne," "Ju" -- "ma" -- "la" -- "ga!" "Kus" "ma"  % p022 S1
  "ſünt" -- "ſin" "il" -- "ma" -- "le." "Sur" -- "ma" -- "ni" "mull" "o" -- "led"  % p022 S2
  "pü" -- "ha," "kal" -- "lis" "ka" "mu" "ſil" -- "ma" -- "le."  % p023 S1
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Waimus käin ma ſinu pinnal;" } "Magades ſuſt unistan." "Sinu armſa õue rinnal" "Omakſid ma näha ſaan." } \hspace #6 \column { \concat { \hspace #3 "3. Jumalaga! Õed, wennad," } "Sugulaſed, ſõbrad ka." "Koduke, mult kaugel lennad," "Aga meeles ſeiſad ſa." } } } }
\markup { \vspace #0.5 }
\markup { \fill-line { \column { \concat { \hspace #3 "4. Kallis koht on tähte taga," } "Kus meid jälle ühendakſ’." "Kes ſiit ära lahkund waga," "Teda ſenna kutſutakſ.’" } } }
\markup { \fill-line { "" "A. L. M." } }

\score { \satz \midi { \tempo 4 = 80 } }
