% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 7. Töſidus.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr07.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "7. Töſidus." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key d \major \time 4/4 \tempo "Sammudes ja tõſiſelt." b'4^\f d''4 g''4 fis''8[ e''8]  |  % p014 T1
   d''8[ cis''8] b'8[ ais'8] b'4~ b'4^\fermata  |  % p014 T2
  \break  b'4^. cis''4^. d''4^. d''4^.  |  % p014 T3
   fis''4. fis''8 fis''2^\fermata  |  % p014 T4
   d''4 b'4 e''4 fis''8[ g''8]  |  % p014 T5
  \break  b'4 cis''4 d''2  |  % p015 T1
   e''4^\f e''4 a''4. g''8  |  % p015 T2
   fis''4 e''4 d''2^\fermata \bar "|." |  % p015 T3
}

tenorZwei = {
   b'4 d''4 g''4 fis''8[ e''8] |  % p014 T1
   d''8[ cis''8] b'8[ ais'8] b'4~ b'4 |  % p014 T2
   b'4 ais'4 b'4 d''4 |  % p014 T3
   d''4. d''8 cis''2 |  % p014 T4
   b'4 b'4 b'4 b'4 |  % p014 T5
   b'4 ais'4 b'2 |  % p015 T1
   d''4 cis''4 d''4. d''8 |  % p015 T2
   d''4 cis''4 a'2 |  % p015 T3
}

bassEins = {
  \key d \major \time 4/4  b,4 d4 g4 fis8[ e8]  |  % p014 T1
   d8[ cis8] b,8[ ais,8] b,8[( d8] fis8[ b8])  |  % p014 T2
  \break  g4 fis4 b4 b4  |  % p014 T3
   b4. b8 ais2  |  % p014 T4
   fis4 fis4 b4 a8[ g8]  |  % p014 T5
  \break  fis4 fis4 fis2  |  % p015 T1
   gis4 a4 a4. b8  |  % p015 T2
   a4 a8[ g8] fis2 \bar "|." |  % p015 T3
}

bassZwei = {
   b,4_\f d4 g4 fis8[ e8] |  % p014 T1
   d8[ cis8] b,8[ ais,8] b,8[( d8] fis8[ b8])_\fermata |  % p014 T2
   g4_. fis4_. b4_. g4_. |  % p014 T3
   fis4. fis8 <fis, fis>2_\fermata |  % p014 T4
   b,4 d4 g4 fis8[ e8] |  % p014 T5
   d4 cis4 b,2 |  % p015 T1
   e4_\f a8[ g8] fis4. g8 |  % p015 T2
   a4 a,4 d2_\fermata |  % p015 T3
}

worte = \lyricmode {
  \set stanza = "1."
  "Tõ" -- "ſi" -- "dus," "ſa" "tae" -- "wa" "taim,"  % p014 S1
  "õit" -- "ſe" "i" -- "lus" "i" -- "ſa" -- "maal!" "Si" -- "na" "o" -- "led"  % p014 S2
  "e" -- "lu" "waim," "tõs" -- "tad" "rah" -- "wa" "ü" -- "le" -- "mal."  % p015 S1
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Taewa taime iluga" } "Ehi ennaſt Eestimees!" "Küll ſiis tõuſeb wõimuga" "Truudus ſinu ſüdames." } \hspace #6 \column { \concat { \hspace #3 "3. Hüidma ſaab ſiis iga keel:" } "Eks ſee ole Eestimees!" "Rahu nõuab tema meel" "Truudus iga asja ſees." } } } }
\markup { \vspace #0.5 }
\markup { \fill-line { \column { \concat { \hspace #3 "4. Taewa taim, ſa tõſidus," } "Õitsma jää, ſa meie maal!" "Truudus elu kinnitus," "Ole ehteks iſamaal!" } } }
\markup { \fill-line { "" "J. E." } }

\score { \satz \midi { \tempo 4 = 80 } }
