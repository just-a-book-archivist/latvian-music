% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 33. Toaſt.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr33.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "33. Toaſt." composer = "" arranger = "" tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key c \major \time 4/4 \partial 4. g'8 a'8 b'8  |  % p051 T6
   c''4 g'4 d''4 g'4  |  % p051 T7
   e''2  \oneVoice r8 \voiceOne  d''8 c''8 b'8  |  % p051 T8
  \break  a'8[( f''8 e''8)] d''8 g''4 b'4  |  % p051 T9
  %{dauer 5/8%} c''2 \oneVoice r8 \voiceOne \bar "|."  % p051 T10
}

tenorZwei = {
  \partial 4. g'8 a'8 b'8 |  % p051 T6
   c''4 g'4 b'4 g'4 |  % p051 T7
   c''2  s8  b'8 a'8 g'8 |  % p051 T8
   a'8[( d''8 c''8)] c''8 c''4 g'4 |  % p051 T9
   g'2 s8  % p051 T10
}

bassEins = {
  \key c \major \time 4/4 \partial 4. g8 a8 b8  |  % p051 T6
   c'4 g4 g4 g4  |  % p051 T7
   g2  \oneVoice r8 \voiceOne  g8 a8 e8  |  % p051 T8
  \break  f4( g8) a8 d'4 f4  |  % p051 T9
  %{dauer 5/8%} e2 \oneVoice r8 \voiceOne \bar "|."  % p051 T10
}

bassZwei = {
  \partial 4. g8 a8 b8 |  % p051 T6
   c'4 g4 g4 g4 |  % p051 T7
   c2  s8  g8 a8 e8 |  % p051 T8
   f8[( d8 e8)] f8 g4 g,4 |  % p051 T9
   c2 s8  % p051 T10
}

worteZwei = \lyricmode {
  "Ja" "tei" -- "ne" "kord:" "ta" "e" -- "la" -- "gu," "ta" "e" -- "la" --  % p051 S2
  "gu" "ta" "e" -- "la" -- "gu!"  % p051 S3
}
worteDrei = \lyricmode {
  "Weel" "kol" -- "mas" "kord:" "ta" "e" -- "la" -- "gu," "ta" "e" -- "la" --  % p051 S2
  "gu" "ta" "e" -- "la" -- "gu!"  % p051 S3
}
worte = \lyricmode {
  "Ta" "e" -- "la" -- "gu," "ta" "e" -- "la" -- "gu," "ta" "e" -- "la" --  % p051 S2
  "gu" "ta" "e" -- "la" -- "gu!"  % p051 S3
}
satz = \new ChoirStaff <<
  \new Staff << \clef treble \mergeDifferentlyDottedOn
    \new Voice = "tenorEins" { \voiceOne \autoBeamOff \dynamicUp \tenorEins }
    \new Voice = "tenorZwei" { \voiceTwo \autoBeamOff \dynamicDown \tenorZwei }
  >>
  \new Lyrics \lyricsto "tenorEins" { \worte }
  \new Lyrics \lyricsto "tenorEins" { \worteZwei }
  \new Lyrics \lyricsto "tenorEins" { \worteDrei }
  \new Staff << \clef bass \mergeDifferentlyDottedOn
    \new Voice = "bassEins" { \voiceOne \autoBeamOff \dynamicUp \bassEins }
    \new Voice = "bassZwei" { \voiceTwo \autoBeamOff \dynamicDown \bassZwei }
  >>
>>
\score { \satz \layout { } }

\score { \satz \midi { \tempo 4 = 80 } }
