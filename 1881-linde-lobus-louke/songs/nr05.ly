% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 5. Tööutus iſamaale.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr05.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "5. Tööutus iſamaale." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key c \major \time 4/4 \tempo "Parajaste." c''4^\f e''4 d''8[ b'8] g'4  |  % p011 T1
   c''4 a'4 g'8[ f'8] e'4  |  % p011 T2
  \break  c''4.^\f d''8 e''4 g''4  |  % p011 T3
   f''4. e''8 d''4 \oneVoice r4 \voiceOne |  % p011 T4
   c''4^\p c''4 e''8[ d''8] c''4  |  % p011 T5
  \break  b'4 a'4 g'8[ fis'!8] e'4  |  % p012 T1
   a'4^\< b'4 c''4 d''4  |  % p012 T2
   e''4 e''4^\f a'4^\fermata \oneVoice r4 \voiceOne \bar "|." |  % p012 T3
}

tenorZwei = {
   c''4 c''4 g'4 g'8[ f'8] |  % p011 T1
   e'4 f'4 e'8[ d'8] c'4 |  % p011 T2
   c''4. b'8 c''4 e''4 |  % p011 T3
   d''4. c''8 b'4 s4 |  % p011 T4
   a'4 a'4 c''8[ b'8] a'4 |  % p011 T5
   fis'4 fis'4 g'8[ fis'!8] e'4 |  % p012 T1
   a'4 b'4 c''4 c''4 |  % p012 T2
   c''4 b'4 a'4 s4 |  % p012 T3
}

bassEins = {
  \key c \major \time 4/4  \oneVoice R1_\f \voiceOne  |  % p011 T1
   \oneVoice R1 \voiceOne  |  % p011 T2
  \break  c'4. g8 g4 g4  |  % p011 T3
   g4. g8 g4 \oneVoice r4 \voiceOne |  % p011 T4
   e4 e4 e4 e4  |  % p011 T5
  \break  dis4 dis4 e4 e4  |  % p012 T1
   a4 a4 a4 a4  |  % p012 T2
   a4 gis4^\f a4 \oneVoice r4 \voiceOne \bar "|." |  % p012 T3
}

bassZwei = {
   s1 |  % p011 T1
   s1 |  % p011 T2
   c'4._\f g8 e4 c4 |  % p011 T3
   g4. g8 g,4 s4 |  % p011 T4
   a,4_\p a,4 a,4 a,4 |  % p011 T5
   b,4 b,4 e4 e4 |  % p012 T1
   a4_\< a4 f!4 f4 |  % p012 T2
   \after 8 \! e4 <e, e>4 <a, a>4_\fermata s4 |  % p012 T3
}

worte = \lyricmode {
  \set stanza = "1."
  "Rin" -- "gi" "käi" -- "wad" "a" -- "ja" "rat" -- "tad,"  % p011 S1
  "rau" -- "ge" -- "ma" -- "ta" "ru" -- "tu" -- "ga," "miks" "ſa" "le" -- "ſe"  % p011 S2
  "kuu" -- "el" "ka" -- "tad" "en" -- "naſt," "ar" -- "mas" "Ees" -- "ti" -- "maa?"  % p012 S1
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Kas ſu muiſtſe aja päewad" } "Sind nii ſundwad leinama." "Kas ſu ſilmad praegu näewad" "Ükſi, mis ei rõemusta?" " " \concat { \hspace #3 "3. Jah, ſind kaua, kaua kattis" } "Pime öö, mu iſamaa," "Orjapõlw ſu õilmed mattis," "Leinal nutſid lauluta." " " \concat { \hspace #3 "4. Aga waata! koidu wiirud" } "Paiſtwad idas hiilguſel;" "Warsti ſelge päikſe kiirud" "Walitſewad walguſel." } \hspace #6 \column { \concat { \hspace #3 "5. Juba läinud talwe külmad," } "Juba tärkand mõni taim," "Lootus lubab lahked ilmad" "Wirgalt ärkab waba waim." " " \concat { \hspace #3 "6. Mina ka ſu armu rinnalt" } "Tahan teha ſulle tööd;" "Tahan ſinu püha pinnalt" "Püida ſaata uinu ööd!" " " \concat { \hspace #3 "7. Sinu päralt kallikene" } "Olen ihu hingega:" "Sina oled eſimene" "Oled wiimne, iſamaa!" } } } }
\markup { \vspace #0.5 }
\markup { \fill-line { \column { \concat { \hspace #3 "8. Külm ja maru, tormid tuuled" } "Sinuſt mind ei lahuta:" "Sind, ſind kiitwad minu huuled" "Sind ma laulan rahuta!" } } }
\markup { \fill-line { "" "—g—." } }

\score { \satz \midi { \tempo 4 = 80 } }
