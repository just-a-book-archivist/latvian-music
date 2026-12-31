% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 12. Kahjatſemine.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr12.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "12. Kahjatſemine." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key f \major \time 2/4 \tempo "Andante." g'8^.-\tweak X-offset #-2 ^\f -\tweak X-offset #0.8 ^\markup { \italic "Tutti." } a'8^. bes'8^.^\< c''8^.  |  % p021 T1
   d''8^. d''8^. d''8^. \after 16 \! d''8^.  |  % p021 T2
   f''8^\ff f''8 e''8 e''8  |  % p021 T3
  \break  d''8^\markup { \italic "rit." } d''8^\> cis''4\!^\fermata  |  % p021 T4
   e''8[^\markup { \italic "Solo" } a'8] e''8[ a'8]  |  % p021 T5
   d''8[ e''8] f''8[ d''8]  |  % p021 T6
  \break  ees''8-\tweak X-offset #-2 ^\f -\tweak X-offset #0.8 ^\markup { \italic "Tutti" } ees''8 d''8 d''8  |  % p021 T7
   d''8-\tweak X-offset #-4 ^\markup { \italic "rit." } ^\> cis''8 \after 8 \! d''4^\fermata \bar "|." |  % p021 T8
}

tenorZwei = {
   g'8 a'8 bes'8 c''8 |  % p021 T1
   d''8 d''8 d''8 d''8 |  % p021 T2
   d''8 d''8 d''8 cis''8 |  % p021 T3
   a'8 gis'8 a'4 |  % p021 T4
   cis''8[ a'8] cis''8[ a'8] |  % p021 T5
   a'4 a'4 |  % p021 T6
   bes'8 bes'8 a'8 gis'8 |  % p021 T7
   a'8 a'8 a'4 |  % p021 T8
}

bassEins = {
  \key f \major \time 2/4  g8 a8 bes8 c'8  |  % p021 T1
   d'8 c'8 bes8 bes8  |  % p021 T2
   a8 a8 a8 g8  |  % p021 T3
  \break  f8 f8 e4  |  % p021 T4
   e8[ g8] e8[ g8]  |  % p021 T5
   f8[ g8] a4  |  % p021 T6
  \break  g8 g8 f8 f8  |  % p021 T7
   e8 e16[ g16] fis4 \bar "|." |  % p021 T8
}

bassZwei = {
   g8_.-\tweak X-offset #-2 _\f -\tweak X-offset #0.8 _\markup { \italic "Tutti." } a8_. bes8_._\< c'8_. |  % p021 T1
   d'8_. c'8_. bes8_. \after 16 \! g8_. |  % p021 T2
   a8_\ff a8 a8 a,8 |  % p021 T3
   a,8_\markup { \italic "rit." } a,8_\> a,4\!_\fermata |  % p021 T4
   a,4_\markup { \italic "Solo" } a,4 |  % p021 T5
   f8[ e8] d8[ f8] |  % p021 T6
   g8-\tweak X-offset #-2 _\f -\tweak X-offset #0.8 _\markup { \italic "Tutti" } g,8 a,8 a,8 |  % p021 T7
   a,8-\tweak X-offset #-4 _\markup { \italic "rit." } _\> a,8 \after 8 \! d4_\fermata |  % p021 T8
}

worte = \lyricmode {
  \set stanza = "1."
  "Kui" "ma" "ä" -- "ra" "ſõt" -- "ta" "läk" -- "ſin," "kas" -- "wis" "maan" -- "tee"  % p021 S1
  "kal" -- "dal" "kaſk." "Ai" "ai" "ai" "ai!"  % p021 S2
  "Kas" -- "wis" "maan" -- "tee" "kal" -- "dal" "kaſk."  % p021 S3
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Mina waatſin ſenna poole:" } "Kaks ſeal ſeiſid kaſe na’al." " " \concat { \hspace #3 "3. Uks mu helde emakene," } "Teine hella armuke." } \hspace #6 \column { \concat { \hspace #3 "4. Kui mull oleks ſeda wõimu," } "Nagu Rootſi kuningal." " " \concat { \hspace #3 "5. Siis ma ſinu ligi wõtaks" } "Rootſi riigi piirile." } } } }
\markup { \vspace #0.5 }
\markup { \fill-line { \column { \concat { \hspace #3 "6. Siis ſu ſini ſilmad näeks," } "Kudas ſurma astun ma." } } }
\markup { \fill-line { "" "A. L. M." } }

\score { \satz \midi { \tempo 4 = 80 } }
