% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 3. Iſa ſönad.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr03.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "3. Iſa ſönad." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key c \major \time 3/4 \tempo "Andante." e''4.^\f c''8 f''8 e''8  |  % p008 T1
   d''8 c''8 b'4 g'4  |  % p008 T2
   d''4. d''8 g''8 f''8  |  % p008 T3
  \break  e''8[^\> d''8] c''8[ b'8] \after 8. \! a'4^\fermata  |  % p008 T4
   c''4.^\p c''8 b'8 b'8  |  % p008 T5
  \break  c''8 a'8 g'4 e'4  |  % p008 T6
   c''4.-\tweak X-offset #-2 ^\f -\tweak X-offset #0.8 ^\markup { \italic "rit." } e''8 g''8 f''8  |  % p008 T7
   a'8^\> b'8 \after 8. \! c''4 \oneVoice r4 \voiceOne \bar "|." |  % p008 T8
}

tenorZwei = {
   c''4. c''8 c''8 c''8 |  % p008 T1
   a'8 a'8 b'4 g'4 |  % p008 T2
   b'4. b'8 c''8 b'8 |  % p008 T3
   c''8[ b'8] a'8[ gis'8] a'4 |  % p008 T4
   fis'4( g'8) a'8 g'8 g'8 |  % p008 T5
   g'8 a'8 g'4 e'4 |  % p008 T6
   c''4. c''8 d''8 d''8 |  % p008 T7
   a'8 g'8 g'4 s4 |  % p008 T8
}

bassEins = {
  \key c \major \time 3/4  g4. g8 a8 g8  |  % p008 T1
   f8 fis8 g4 g4  |  % p008 T2
   g4. g8 g8 g8  |  % p008 T3
  \break  g8[ f8] e8[ d8] c4  |  % p008 T4
   d4( e8) fis8 g8 f8  |  % p008 T5
  \break  e8 f8 e4 c4  |  % p008 T6
   a4. a8 a8 a8  |  % p008 T7
   f8 f8 e4 \oneVoice r4 \voiceOne \bar "|." |  % p008 T8
}

bassZwei = {
   c4._\f e8 a8 g8 |  % p008 T1
   f8 fis8 g4 g4 |  % p008 T2
   g4. f8 e8 d8 |  % p008 T3
   c8[_\> d8] e4 \after 8. \! a,4_\fermata |  % p008 T4
   d4(_\p e8) fis8 g8 f8 |  % p008 T5
   e8 f8 c4 c4 |  % p008 T6
   a,4.-\tweak X-offset #-2 _\f -\tweak X-offset #0.8 _\markup { \italic "rit." } a,8 d8 d8 |  % p008 T7
   g,8_\> g,8 \after 8. \! c4 s4 |  % p008 T8
}

worte = \lyricmode {
  \set stanza = "1."
  "Mi" -- "nu" "i" -- "ſa" "üt" -- "les" "mul" -- "le:" "„Prii" "on" "jäl" -- "le"  % p008 S1
  "mei" -- "e" "maa," "prii" "on" "jäl" -- "le"  % p008 S2
  "mei" -- "e" "rah" -- "was," "ar" -- "mas" "poeg" "ſeſt" "rõe" -- "mus" -- "ta!“"  % p008 S3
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. „„Kudas priius meile tuli," } "Ütle, iſa, minule?““" "Iſa ütles: „Priius tuli" "Kui ſee koidu täheke.“" " " \concat { \hspace #3 "3. „Priius hakkas meile paiſtma" } "Kui ſee kume wara koit." "Priius hakkas helendama" "Kui ſee lõkkew koidu loit.“" " " \concat { \hspace #3 "4. „Priius tõuſis kui ſee päike" } "Koidu kuldſe kaiſu ſeeſt." "Orjapõli puges ära" "Kui ſee udu päikſe eeſt.“" " " \concat { \hspace #3 "5. Mina uuest’ iſalt nõudſin:" } "„„Kas meilt priius jälle kāub?““" "Iſa kostis: „Ei ta kau;" "Priius tõuſeb, orjus wāub.“" } \hspace #6 \column { \concat { \hspace #3 "6. „Wõiwad ohjad jõge hoida" } "Kui ta kolab kewadel?" "Kes wõib priiuſt paela panna," "Kui ta paiſub paistuſel?“" " " \concat { \hspace #3 "7. „Kes wõib meie metſal hüida," } "Kui on käes kewade:" "Kaaſik, ära aja kaſu," "Lepik, ära lehitſe!“" " " \concat { \hspace #3 "8. „Kes wõib tõusjal päikſel hüida:" } "Weere jälle tagaſi!" "Teda pilw küll warjab wahel," "Aga päew on ometi!“" " " \concat { \hspace #3 "9. „A l e k ſ a n d e r andis käsku:" } "„„Priius, paista Eestimaal!““" "Priius Eestimaal nüid paistab —" "Jäägu paiſtma igal a’al.“" } } } }
\markup { \fill-line { "" "Dr. M. Weske." } }

\score { \satz \midi { \tempo 4 = 80 } }
