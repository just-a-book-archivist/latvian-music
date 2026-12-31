% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 32. Toaſt.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr32.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "32. Toaſt." composer = "J. Zimſe." arranger = "" tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key c \major \time 3/4  c''8. g'16 a'4 d''4  |  % p050 T7
   c''8. c''16 b'4 b'4  |  % p050 T8
   a'8. b'16 c''4 f''4  |  % p050 T9
  \break  e''8. d''16 c''2^\fermata  |  % p051 T1
   g''2^\f g''4  |  % p051 T2
   g''2 g''4  |  % p051 T3
   g''2.  |  % p051 T4
   g''2.^\fermata \bar "|." |  % p051 T5
}

tenorZwei = {
   g'8. g'16 a'4 a'4 |  % p050 T7
   g'8. g'16 g'4 g'4 |  % p050 T8
   a'8. g'16 g'4 d''4 |  % p050 T9
   c''8. b'16 c''2 |  % p051 T1
   e''2 d''8[ c''8] |  % p051 T2
   b'2 b'4 |  % p051 T3
   c''2( f''4) |  % p051 T4
   e''2. |  % p051 T5
}

bassEins = {
  \key c \major \time 3/4  e8. e16 f4 f4  |  % p050 T7
   e8. e16 d4 d4  |  % p050 T8
   f8. f16 g4 a4  |  % p050 T9
  \break  g8. f16 e2  |  % p051 T1
   c'2 b8[ a8]  |  % p051 T2
   g2 g4  |  % p051 T3
   g2( b4)  |  % p051 T4
   c'2. \bar "|." |  % p051 T5
}

bassZwei = {
   c8. e16 f4 f,4 |  % p050 T7
   g,8. g,16 g,4 g,4 |  % p050 T8
   f8. f16 e4 d4 |  % p050 T9
   g8. g,16 c2_\fermata |  % p051 T1
   c'2-\tweak X-offset #-2.5 _\f b8[ a8] |  % p051 T2
   g2 f4 |  % p051 T3
   e2( <d g>4) |  % p051 T4
   <c g>2._\fermata |  % p051 T5
}

worte = \lyricmode {
  "Ju" -- "mal" "ant" -- "ku" "." "." "." "." "pit" -- "ka" "i" -- "ga"  % p050 S3
  "e" -- "la" -- "da!" "E" -- "la!" "E" -- "la!" "E" -- "la!"  % p051 S1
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

\score { \satz \midi { \tempo 4 = 80 } }
