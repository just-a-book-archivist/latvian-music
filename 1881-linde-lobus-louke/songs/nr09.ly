% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 9. Iſa talult lahkumine.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr09.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "9. Iſa talult lahkumine." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key c \major \time 4/4 \tempo "Andante." c''4.^\p c''8 c''4 \after 8. \! c''4^\<  |  % p017 T1
   g'4. g'8 g'4 b'4  |  % p017 T2
   c''4 c''4 c''4 e''4  |  % p017 T3
  \break  f''4.^\f f''8 f''4^\fermata \oneVoice r4 \voiceOne |  % p017 T4
   e''4^.^\pp e''4^. e''4^. e''4^.  |  % p017 T5
   d''4.^\mf d''8 d''4 d''4  |  % p017 T6
  \break  g''4^\f f''4 e''4. d''8  |  % p017 T7
   c''4-\tweak X-offset #-4 ^\markup { \italic "rit." } ^\> \after 8. \! b'4 c''4^\fermata \oneVoice r4 \voiceOne \bar "|." |  % p017 T8
}

tenorZwei = {
   g'4. g'8 a'4 g'4 |  % p017 T1
   f'4. f'8 e'4 f'4 |  % p017 T2
   g'4 bes'4 a'4 c''4 |  % p017 T3
   d''4. c''8 b'4 s4 |  % p017 T4
   c''4 c''4 d''4 c''4 |  % p017 T5
   c''4. c''8 b'4 b'4 |  % p017 T6
   c''4 a'8[ b'8] c''4. a'8 |  % p017 T7
   g'4 g'4 g'4 s4 |  % p017 T8
}

bassEins = {
  \key c \major \time 4/4  e4. e8 f4 e4  |  % p017 T1
   d4. d8 c4 d4  |  % p017 T2
   e4 g4 f4 g4  |  % p017 T3
  \break  b4. a8 g4 \oneVoice r4 \voiceOne |  % p017 T4
   g4 g4 gis4 a4  |  % p017 T5
   a4. a8 g4 g4  |  % p017 T6
  \break  g4 g4 g4. f8  |  % p017 T7
   e4 d8[ f8] e4 \oneVoice r4 \voiceOne \bar "|." |  % p017 T8
}

bassZwei = {
   c4._\p c8 c4 \after 8. \! c4_\< |  % p017 T1
   b,4. b,8 c4 d4 |  % p017 T2
   e4 g4 f4 c4 |  % p017 T3
   g4._\f g8 g,4_\fermata s4 |  % p017 T4
   c4_._\pp c4_. b,4_. a,4_. |  % p017 T5
   f4._\mf fis8 g4 f4 |  % p017 T6
   e4_\f d4 c4. f,8 |  % p017 T7
   g,4-\tweak X-offset #-4 _\markup { \italic "rit." } _\> \after 8. \! g,4 c4_\fermata s4 |  % p017 T8
}

worte = \lyricmode {
  \set stanza = "1."
  "Kui" "mu" "kal" -- "liſt" "i" -- "ſa" "ta" -- "lu" "Ju" -- "ma" -- "la" -- "ga"  % p017 S1
  "jät" -- "ſin" "ma," "tun" -- "dis" "mi" -- "nu" "ſü" -- "da" "wa" -- "lu,"  % p017 S2
  "mis" "ei" "wõi" "ma" "ü" -- "tel" -- "da."  % p017 S3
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Wärawalt ma üle wälja" } "Sõitſin wenna ſaatuſel," "Sõitſin üle nurme ſelja," "Kuſt weel kodu nähtawal." " " \concat { \hspace #3 "3. Wend mull ütles: „Ära nuta," } "Ära enam kaeba nii!“" "Mina wastu: „„Ära rutta," "Siit näen kodu wiimati.““" } \hspace #6 \column { \concat { \hspace #3 "4. „„Hoia hobuſt kinni wähä," } "Laſ’ mind waata tagaſi," "Ehk ei ſaa ma enam nähä" "Iſa talu iialgi.““" " " \concat { \hspace #3 "5. „„Jumalaga iſa maja," } "Nurm ja niit ja karjamaa!" "Taewas anna, mis teil waja," "Jumal küll teid õnnista!““" } } } }
\markup { \fill-line { "" "Dr. M. Weske." } }

\score { \satz \midi { \tempo 4 = 80 } }
