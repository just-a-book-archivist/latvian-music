% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 31. Kilplaste joogi laul.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr31.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "31. Kilplaste joogi laul." composer = "J. Zimſe." arranger = "" tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
  oddFooterMarkup = \markup { \small "*) Wiimaſid taktiſi lauldes, lüiakſe klaaſa kokku." }
}
tenorEins = {
  \key g \major \time 4/4 \tempo "Naljalikult." g'4 d''4 d''4 d''8 d''8  |  % p049 T1
   e''8 d''8 c''8 b'8 a'2  |  % p049 T2
  \break  d''8 c''8 b'8 a'8 g'2  |  % p049 T3
   a'8 g'8 fis'8 e'8 d'2  |  % p049 T4
  \break  g'4 d''4 d''4 d''8 d''8  |  % p049 T5
   e''8 d''8 c''8 b'8 a'2  |  % p049 T6
  \break  d''8 c''8 b'8 a'8 g'2  |  % p050 T1
   a'8 g'8 fis'8 e'8 d'4( e'8[ fis'8])  |  % p050 T2
  \break  g'4 d''8 d''8 d''4 d''8 d''8  |  % p050 T3
   e''2 d''2  |  % p050 T4
   c''2 b'2  |  % p050 T5
   a'2 g'2 \bar "|." |  % p050 T6
}

tenorZwei = {
   g'4 b'4 b'4 b'8 b'8 |  % p049 T1
   c''8 b'8 a'8 g'8 d'2 |  % p049 T2
   b'8 a'8 g'8 fis'8 e'2 |  % p049 T3
   e'8 e'8 d'8 cis'8 d'2 |  % p049 T4
   g'4 b'4 b'4 b'8 b'8 |  % p049 T5
   c''8 b'8 a'8 g'8 d'2 |  % p049 T6
   b'8 a'8 g'8 fis'8 e'2 |  % p050 T1
   e'8 e'8 d'8 cis'8 d'4 e'8[( fis'8]) |  % p050 T2
   g'4 b'8 b'8 b'4 b'8 b'8 |  % p050 T3
   c''2 b'2 |  % p050 T4
   a'2 g'2 |  % p050 T5
   g'4( fis'4) g'2 |  % p050 T6
}

bassEins = {
  \key g \major \time 4/4  g4 g4 g4 g8 g8  |  % p049 T1
   g8 g8 g8 g8 fis2  |  % p049 T2
  \break  g8 g8 d8 d8 e2  |  % p049 T3
   cis8 cis8 d8 e8 \once \override NoteColumn.force-hshift = #0 d2  |  % p049 T4
  \break  g4 g4 g4 g8 g8  |  % p049 T5
   g8 g8 g8 g8 fis2  |  % p049 T6
  \break  g8 g8 d8 d8 e2  |  % p050 T1
   cis8 cis8 d8 e8 d2  |  % p050 T2
  \break  g4 g8 g8 g4 g8 g8  |  % p050 T3
   g2 g2  |  % p050 T4
   e2 d2  |  % p050 T5
   e4( d4) g2 \bar "|." |  % p050 T6
}

bassZwei = {
   g4 g4 g4 g8 g8 |  % p049 T1
   c8 c8 c8 c8 d2 |  % p049 T2
   b,8 c8 d8 d8 e2 |  % p049 T3
   a,8 a,8 a,8 a,8 \once \override NoteColumn.force-hshift = #1 d8[ c8^( b,8 a,8)] |  % p049 T4
   g,4 g,4 g4 g8 g8 |  % p049 T5
   c8 c8 c8 c8 d2 |  % p049 T6
   b,8 c8 d8 d8 e2 |  % p050 T1
   a,8 a,8 a,8 a,8 d2 |  % p050 T2
   g4 g8 g8 g4 g8 g8 |  % p050 T3
   c2 g,2 |  % p050 T4
   a,2 b,2 |  % p050 T5
   c4( d4) g,2 |  % p050 T6
}

worte = \lyricmode {
  "Nüid" "me’" "ſõ" -- "brak" -- "ſed" "kok" -- "ku" "juh" -- "tu" -- "nud,"  % p049 S1
  "kok" -- "ku" "juh" -- "tu" -- "nud," "kok" -- "ku" "juh" -- "tu" -- "nud;"  % p049 S2
  "kuul" -- "ge" "ſõ" -- "brak" -- "ſed," "joo" -- "gem" "jäl" -- "le" "nüid,"  % p049 S3
  "joo" -- "gem" "jäl" -- "le" "nüid," "joo" -- "gem" "jäl" -- "le" "nüid!"  % p050 S1
  "Joo," "mi" -- "nu" "ſõ" -- "bra" -- "ke," "*) joo," "joo," "joo," "joo," "joo," "joo!"  % p050 S2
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
