% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 22. Wöeral maal.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr22.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "22. Wöeral maal." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key c \major \time 4/4 \tempo "Pitkalt, haledalt." a'4^\p b'4 c''4 b'4  |  % p035 T1
   c''4^\< d''4 \after 8 \! e''4 e''4^\fermata  |  % p035 T2
   e''4^\< f''4\! g''4^\f f''8[ e''8]  |  % p035 T3
  \break  d''4^\> \after 8 \! d''4 e''4^\fermata \oneVoice r4 \voiceOne |  % p035 T4
   g''4^\f f''4 e''8[ d''8] c''4  |  % p035 T5
  \break  f''4 f''4 e''4 d''4  |  % p036 T1
   c''4^\p d''4 e''4 d''4  |  % p036 T2
   \after 8 ^\markup { \italic "rit" } c''4 c''4 b'4^\fermata \oneVoice r4 \voiceOne \bar "|." |  % p036 T3
}

tenorZwei = {
   a'4 b'4 c''4 b'4 |  % p035 T1
   c''4 a'4 b'4 b'4 |  % p035 T2
   c''4 c''4 e''4 d''8[ c''8] |  % p035 T3
   c''4 b'4 c''4 s4 |  % p035 T4
   e''4 d''8[ c''8] b'4 a'4 |  % p035 T5
   c''4 c''4 c''4 b'4 |  % p036 T1
   a'4 a'8[ b'8] c''4 b'4 |  % p036 T2
   a'4 a'4 gis'4 s4 |  % p036 T3
}

bassEins = {
  \key c \major \time 4/4  a4 b4 c'4 b4  |  % p035 T1
   a4 a4 a4 gis4  |  % p035 T2
   a4 a4 c'4 a8[ g8]  |  % p035 T3
  \break  a4 g4 g4 \oneVoice r4 \voiceOne |  % p035 T4
   c'8[ b8] a4 gis4 a4  |  % p035 T5
  \break  a4 a4 g4 g4  |  % p036 T1
   a4 f4 g4 f4  |  % p036 T2
   \after 8 ^\markup { \italic "rit." } e4 e4 e4 \oneVoice r4 \voiceOne \bar "|." |  % p036 T3
}

bassZwei = {
   a4_\p b4 c'4 b4 |  % p035 T1
   a4_\< f4 \after 8 \! e4 e4_\fermata |  % p035 T2
   a4_\< f4\! c4_\f d8[ e8] |  % p035 T3
   f4_\> \after 8 \! g4 c4_\fermata s4 |  % p035 T4
   c4_\f d4 e4 a4 |  % p035 T5
   f4 <f, f>4 c4 g4 |  % p036 T1
   a4_\p d4 c4 d4 |  % p036 T2
   a,8[ b,8] c8[ d8] e4_\fermata s4 |  % p036 T3
}

worte = \lyricmode {
  \set stanza = "1."
  "Miks" "nii" "kurb" "on" "mi" -- "nu" "ſü" -- "da?" "Miks" "nii" "mu" -- "res"  % p035 S1
  "mi" -- "nu" "meel?" "Meel" "on" "mu" -- "res,"  % p035 S2
  "kurb" "on" "ſü" -- "da," "et" "ma" "kau" -- "gel" "ko" -- "duſt" "weel."  % p036 S1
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Tali külm ja kuri läheb," } "Kätte tuleb kewade;" "Suwi ſoe ja ſume läheb," "Kätte jõuab ſügiſe." " " \concat { \hspace #3 "3. Tuleb kewade aeg kätte:" } "Tooming tõttab lehile," "Kaaſik lehtil lehwiteleb," "Kuuſel kaswab käbike." " " \concat { \hspace #3 "4. Tuleb ſügiſe aeg kätte:" } "Tõtwad lehed toominguſt," "Kaſeſt lehed kahanewad," "Käbi kukub kuuſikuſt." } \hspace #6 \column { \concat { \hspace #3 "5. Aga mull ei kurptus kau," } "Iſamaale igatſus," "Ei mult muret ära murra" "Wõera ilma iludus." " " \concat { \hspace #3 "6. Wõeral maal on uhked linnad," } "Külad kenad, iluſad," "Wõeral maal on laiad jõed," "Mäed märka kõrgemad." " " \concat { \hspace #3 "7. Aga minu iſa kodu," } "Iſa tare, kambrike," "Wäike küla, kink ja oja," "Armſamad nad minule." } } } }
\markup { \fill-line { "" "Dr. M. Weske." } }

\score { \satz \midi { \tempo 4 = 80 } }
