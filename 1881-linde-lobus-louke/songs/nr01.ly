% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 1. Laulud.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr01.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "1. Laulud." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key g \major \time 2/4 \tempo "Parajaste." d''8^\f g''8 d''8 b'8  |  % p005 T1
   c''8 d''8 e''8 e''8  |  % p005 T2
   d''8 g''8 b'8 b'8  |  % p005 T3
  \break  c''8 a'8 g'8 g'8  |  % p005 T4
   c''8^\mf c''8 b'8 g'8  |  % p005 T5
   c''16[ b'16] c''16[ d''16] e''8 e''8  |  % p005 T6
  \break  d''8 g''8 d''8 b'16[ g'16]  |  % p005 T7
   a'8 b'8 a'8 a'8  |  % p005 T8
   c''8 d''16[ c''16] b'8 g'8  |  % p005 T9
  \break  e''8 g''8 d''8 d''8  |  % p006 T1
   d''8 d''8 d''8 e''16[ fis''16]  |  % p006 T2
   g''8 g''8 g''8 g''8^\fermata \bar "|." |  % p006 T3
}

tenorZwei = {
   b'8 d''8 b'8 g'8 |  % p005 T1
   g'8 b'8 c''8 c''8 |  % p005 T2
   b'8 d''8 g'8 g'8 |  % p005 T3
   e'8 fis'8 g'8 g'8 |  % p005 T4
   g'8 g'8 g'8 g'8 |  % p005 T5
   g'8 g'16[ b'16] c''8 c''8 |  % p005 T6
   b'8 d''8 b'8 g'8 |  % p005 T7
   fis'8 g'8 fis'8 fis'8 |  % p005 T8
   g'8 g'8 g'8 g'8 |  % p005 T9
   c''8 c''8 b'8 b'8 |  % p006 T1
   c''8 c''8 c''8 c''8 |  % p006 T2
   c''8 c''8 b'8 b'8 |  % p006 T3
}

bassEins = {
  \key g \major \time 2/4  g8 b8 g8 g8  |  % p005 T1
   g8 g8 g8 g8  |  % p005 T2
   g8 b8 g8 d8  |  % p005 T3
  \break  d8 d8 g8 g8  |  % p005 T4
   e8 e8 d8 d8  |  % p005 T5
   g8 g8 g8 g8  |  % p005 T6
  \break  g8 b8 g8 d8  |  % p005 T7
   d8 d8 d8 d8  |  % p005 T8
   g8 g8 g8 g8  |  % p005 T9
  \break  g8 g8 g8 g8  |  % p006 T1
   a8 a8 a8 a8  |  % p006 T2
   g8 e8 d8 d8 \bar "|." |  % p006 T3
}

bassZwei = {
   g8_\f g8 g8 f8 |  % p005 T1
   e8 d8 c8 c8 |  % p005 T2
   g8 g8 g,8 b,8 |  % p005 T3
   d8 d8 g8 g8 |  % p005 T4
   e8_\mf g,8 d8 g,8 |  % p005 T5
   e16[ f16] e16[ d16] c8 c8 |  % p005 T6
   g8 g8 g,8 b,8 |  % p005 T7
   d8 d8 d8 d8 |  % p005 T8
   e8 e8 d8 d8 |  % p005 T9
   c8 e8 g8 g8 |  % p006 T1
   fis8 d8 fis8 d8 |  % p006 T2
   g,8 g,8 g,8 g,8_\fermata |  % p006 T3
}

worte = \lyricmode {
  \set stanza = "1."
  "Las" -- "ke" "lau" -- "lud" "la" -- "du" -- "ſas" -- "te," "lau" -- "lu" "wii" -- "ſid"  % p005 S1
  "wii" -- "ſa" -- "kas" -- "te," "lau" -- "lu" "lu" -- "gud" "lus" -- "ti" -- "lis" -- "te"  % p005 S2
  "kand" -- "li" "kee" -- "li" "kee" -- "ri" -- "ta" -- "da" "et" "nad" "kuul" -- "mid"  % p005 S3
  "ku" -- "tis" -- "ta" -- "wad" "ſü" -- "da" -- "mi" -- "da" "ſü" -- "ti" -- "ta" -- "wad."  % p006 S1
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Nüüd on keſa kewadina" } "Talwe rinnalt wõerutanud," "Nurm kui neiu ikka nukus," "Õitſe urwal uhkendamas," "Mets on keelis, mets on healis," "Keelis, healis ſuwe ſaajal." " " \concat { \hspace #3 "3. Muru mattis murdes anged," } "Sula kautas wete kaaned," "Pani laened paiſumaie," "Laene keerud kerkimaie." "Päike pettis pääſukeſe," "Wirgus kiuru kergitama." } \hspace #6 \column { \concat { \hspace #3 "4. Wihmuke wiis idudelle" } "Suwe ſundja ſõnumida;" "Idu ärkas, wõſu tärkas" "Ahtraid maida kattemaie;" "Kaaſik hakkas kahiſema," "Lepik lehti lehwitama." " " \concat { \hspace #3 "5. Neiu, hella neiukene," } "Tõtta karja ſaatemaie!" "Neiu, hella neiukene," "Rutta karja kaitſemaie!" "Aja karja nurmeelle," "Lillepõllu peenerille!" } } } }
\markup { \fill-line { "" "Dr. M. Weske." } }
\markup { \fill-line { "" "(Wana Eesti rahwa laulu järele)." } }

\score { \satz \midi { \tempo 4 = 80 } }
