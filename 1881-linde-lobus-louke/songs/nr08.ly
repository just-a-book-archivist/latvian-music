% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 8. Nekrudi lahkumiſe laul.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr08.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "8. Nekrudi lahkumiſe laul." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key c \major \time 2/4 \partial 8 \tempo "Pitgalt." g'8^\p  |  % p015 T4
   c''8^\< c''8 c''16[ b'16] \after 16 \! a'8  |  % p015 T5
   a'8^\> g'8 g'8. \after 32 \! g'16  |  % p015 T6
  \break  d''8^\< d''8 d''8 b'8  |  % p016 T1
   c''8 \after 16 \! e''8 g''8.^\f e''16  |  % p016 T2
   f''8 f''8 f''16[ e''16] d''8  |  % p016 T3
  \break  e''8 e''8 e''8. e''16  |  % p016 T4
   d''8 d''8 d''8 d''8  |  % p016 T5
   c''8 c''8 c''4^\fermata \bar "|." |  % p016 T6
}

tenorZwei = {
  \partial 8 g'8 |  % p015 T4
   g'8 gis'8 a'16[ g'16] f'8 |  % p015 T5
   f'8 f'8 e'8. e'16 |  % p015 T6
   g'8 c''8 b'8 g'8 |  % p016 T1
   g'8 c''8 e''8. c''16 |  % p016 T2
   d''8 c''8 b'8 b'8 |  % p016 T3
   c''8 d''8 c''8. b'16 |  % p016 T4
   a'8 c''8 c''8 b'8 |  % p016 T5
   g'8 a'8 g'4 |  % p016 T6
}

bassEins = {
  \key c \major \time 2/4 \partial 8 g8  |  % p015 T4
   e8 e8 f8 c8  |  % p015 T5
   c8 c8 c8. c16  |  % p015 T6
  \break  d8 fis8 g8 g8  |  % p016 T1
   g8 g8 c'8. g16  |  % p016 T2
   b8 a8 g8 g8  |  % p016 T3
  \break  c'8 b8 a8. g16  |  % p016 T4
   a8 aes8 g8 f8  |  % p016 T5
   e8 f8 e4 \bar "|." |  % p016 T6
}

bassZwei = {
  \partial 8 g8_\p |  % p015 T4
   c8_\< c8 f,8 \after 16 \! a,8 |  % p015 T5
   c8_\> c8 c8 \after 16 \! c8 |  % p015 T6
   b,8_\< a,8 g,8 g16[ fis16] |  % p016 T1
   e8 \after 16 \! c8 c8._\f c16 |  % p016 T2
   g8 g8 g8 g8 |  % p016 T3
   c'8 b8 a8. g16 |  % p016 T4
   f8 f8 g8 g,8 |  % p016 T5
   c8 c8 c4_\fermata |  % p016 T6
}

worte = \lyricmode {
  \set stanza = "1."
  "Nüid" "lah" -- "kun" "ä" -- "ra" "i" -- "ſa" -- "maalt" "ja"  % p015 S2
  "i" -- "ſa" -- "ma" -- "ja" "war" -- "ju" "alt," "pean" "wõe" -- "ral’" "maa" -- "le"  % p016 S1
  "mi" -- "ne" -- "ma" "ja" "ſaan" "ſeal" "wõe" -- "ras" "o" -- "le" -- "ma."  % p016 S2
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Jää Jumalaga, iſa ſa," } "Sull ütlen tänu otſata," "Et oled poega õpetand" "Ja meheks teda kaswatand." " " \concat { \hspace #3 "3. Jää Jumalaga, emake" } "Kes armastad mind heldeste!" "Sult lahkun mina ſilmawees" "Su õppuſt hoian ſüdames." " " \concat { \hspace #3 "4. Nüid Jumalaga, õeke," } "Sind armastan ma hellaste!" "Oh ära nuta ärdaste," "So rõhud minu ſüdame!" } \hspace #6 \column { \concat { \hspace #3 "5. Jää Jumalaga kallis wend!" } "Oh ära kurwasta nii end!" "Mees peale ſõtta ſammuma" "Ja iſamaa eeſt wõitlema." " " \concat { \hspace #3 "6. Ja ſina, minu neiuke" } "Mu ilus, ella õieke!" "Nüid ſinuſt ſaan ma lahutud" "Ja püsſi külgi laulatud." " " \concat { \hspace #3 "7. Nüid jätke järel hale nutt," } "Mind hõikab käſk, mull kibe rutt." "Mull julgus juurdleb ſüdames" "Ja kaswab üles kanguſes." } } } }
\markup { \fill-line { "" "Dr. M. Weske." } }

\score { \satz \midi { \tempo 4 = 80 } }
