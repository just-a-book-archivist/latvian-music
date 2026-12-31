% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 20. Soowimine.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr20.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "20. Soowimine." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key g \major \time 6/8 \partial 8 \tempo "Andante." d''8  |  % p032 T4
   d''4 c''8 c''4 a'8  |  % p032 T5
   a'4 g'8 g'4 g'8  |  % p032 T6
  \break  a'4 c''8 \after 8 ^\< e''4 \after 16 \! d''8  |  % p033 T1
   d''4^\> b'8\! g'4 g''8  |  % p033 T2
   g''4^\mf g''8 a''4 g''8  |  % p033 T3
  \break  g''4^\> e''8 d''4 c''8\!  |  % p033 T4
   b'4 b'8 e''4 d''8  |  % p033 T5
  %{dauer 5/8%} c''4 a'8 g'4 \bar "|."  % p033 T6
}

tenorZwei = {
  \partial 8 b'8_\p |  % p032 T4
   b'4 a'8 a'4 d'8 |  % p032 T5
   d'4 b8 b4 b8 |  % p032 T6
   d'4 a'8 c''4 b'8 |  % p033 T1
   b'4 g'8 g'4 d''8 |  % p033 T2
   \after 8 _\< d''4 d''8 d''4 \after 16 \! d''8 |  % p033 T3
   c''4 c''8 b'4 a'8 |  % p033 T4
   g'4 g'8 g'4 g'8 |  % p033 T5
   g'4 fis'8 g'4  % p033 T6
}

bassEins = {
  \key g \major \time 6/8 \partial 8  \oneVoice r8 \voiceOne  |  % p032 T4
   \oneVoice R2. \voiceOne  |  % p032 T5
   \oneVoice R2. \voiceOne  |  % p032 T6
  \break  \oneVoice R2. \voiceOne  |  % p033 T1
   \oneVoice r4 r8 r4 \voiceOne  b8  |  % p033 T2
   b4 b8 b4 b8  |  % p033 T3
  \break  g4 g8 g4 fis8  |  % p033 T4
   g4 g8 g4 g8  |  % p033 T5
  %{dauer 5/8%} e4 \once \override NoteColumn.force-hshift = #0 c8 b,4 \bar "|."  % p033 T6
}

bassZwei = {
  \partial 8 s8 |  % p032 T4
   s2. |  % p032 T5
   s2. |  % p032 T6
   s2. |  % p033 T1
   s4 s8 s4  g8 |  % p033 T2
   \after 8 _\< f4_\mf f8 f4 \after 16 \! f8 |  % p033 T3
   e4_\> c8 d4 dis8\! |  % p033 T4
   e4 d!8 c4 b,8 |  % p033 T5
   a,4 \once \override NoteColumn.force-hshift = #0.9 d8 g,4  % p033 T6
}

worte = \lyricmode {
  \set stanza = "1."
  "Oh" "o" -- "leks" "ma" "üks" "lil" -- "li" -- "ke," "ſiis"  % p032 S2
  "ehk" "mu" "pea" -- "le" "waa" -- "taks" "ta," "ſiis" "ehk" "ta" "juuk" -- "ſis"  % p033 S1
  "wõik" -- "ſin" "ma" "ja" "te" -- "ma" "rin" -- "nal" "hin" -- "ga" -- "ta."  % p033 S2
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
\markup { \vspace #0.5 }
\markup { \fill-line { \column { \concat { \hspace #3 "2. Nüid minuſt mööda astub ta," } "Ei waata mu peal iialgi;" "Tall teadmata, mis ihaldus" "Mull täidab minu ſüdame." } } }
\markup { \fill-line { "" "T. M. R." } }

\score { \satz \midi { \tempo 4 = 80 } }
