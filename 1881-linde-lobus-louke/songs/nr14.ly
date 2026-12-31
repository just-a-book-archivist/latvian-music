% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 14. Neiu pilk.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr14.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "14. Neiu pilk." composer = "J. S. ja J. Z." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key f \major \time 4/4 \partial 4 \tempo "Parajaste, mahedaste." c''4^\p  |  % p023 T4
   f''4^. f''4^. f''4^. f''4^.  |  % p023 T5
   g''4^. g''4^. g''4^.^\< f''4\!^.  |  % p023 T6
  \break  a''8[^\> g''8] f''8[ e''8] d''4 \after 8 \! d''4  |  % p024 T1
   c''2. c''4  |  % p024 T2
   f''4.^\markup { \italic "cresc." } a'8 bes'4 a'4  |  % p024 T3
  \break  g'4 d''4 c''4. c''8  |  % p024 T4
   d''4. c''8 d''4 e''4  |  % p024 T5
  %{dauer 3/4%} f''2. \bar "|."  % p024 T6
}

tenorZwei = {
  \partial 4 c''4 |  % p023 T4
   c''4 c''4 d''4 d''4 |  % p023 T5
   d''4 d''4 c''4 c''4 |  % p023 T6
   b'4 b'8[ c''8] c''4 b'4 |  % p024 T1
   c''2. c''4 |  % p024 T2
   c''4. a'8 f'4 fis'4 |  % p024 T3
   g'4 as'4 g'4. a'8 |  % p024 T4
   bes'4. c''8 bes'4 bes'4 |  % p024 T5
   a'2.  % p024 T6
}

bassEins = {
  \key f \major \time 4/4 \partial 4 c'4  |  % p023 T4
   a4 a4 a4 a4  |  % p023 T5
   g4 f4 e4 a4  |  % p023 T6
  \break  f4 f8[ g8] a4 g8[ f8]  |  % p024 T1
   e4( f4 g4) bes4  |  % p024 T2
   a4. f8 f4 ees!4  |  % p024 T3
  \break  d4 f!4 e4. f8  |  % p024 T4
   f4. f8 bes4 g4  |  % p024 T5
  %{dauer 3/4%} f2. \bar "|."  % p024 T6
}

bassZwei = {
  \partial 4 c'4_\p |  % p023 T4
   f4_. e4_. d4_. c4_. |  % p023 T5
   bes,4_. b,4_. c4_._\< f4\!_. |  % p023 T6
   d4_\> d8[ e8] f4 \after 8 \! g4 |  % p024 T1
   c4( d4 e4) g4 |  % p024 T2
   f4._\markup { \italic "cresc." } ees8 d4 c4 |  % p024 T3
   bes,4 b,4 c4. f8 |  % p024 T4
   bes,4. a,8 g,4 c4 |  % p024 T5
   f,2.  % p024 T6
}

worte = \lyricmode {
  \set stanza = "1."
  "Oh" "nei" -- "u" -- "ke," "ſu" "pelg" -- "lik" "pilk," "ſu"  % p023 S2
  "ſi" -- "ni" "ſil" -- "ma" -- "del," "ſee" "on" "kui" "tae" -- "wa"  % p024 S1
  "rõe" -- "mu" "tilk" "mu" "noo" -- "rel" "ſü" -- "da" -- "mel."  % p024 S2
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Kui eila kõntſid kirku teel" } "Seal teiste hulgas ſa," "Siis nä’in, et tahtis ſinu keel" "Üht ſõna ütelda." " " \concat { \hspace #3 "3. Mis ſõna oleks olnud ſee," } "Mis näitis ſinu ſuu?" "Üks armu ſõna tõeste," "Ma tean, ei mitte muu." " " \concat { \hspace #3 "4. Oh neiuke, ſa nooreke," } "Kui olid õitſil ſa," "Siis tunda ſain ma täieste," "Et ſulle armas ma." } \hspace #6 \column { \concat { \hspace #3 "5. Su nägu ilus neiuke," } "Üks elu-raamat ſee!" "So pilk, oh helde piigake," "Üks taewas alati." " " \concat { \hspace #3 "6. Ma loen ſelleſt raamatuſt" } "Kas ſüda ſula ſull:" "Tean, nähes ſinu pilgutuſt," "Mis ilm on tulekul." " " \concat { \hspace #3 "7. Oh mine jälle kirikusſ’," } "Seſt luſt mull lugeda" "Ja imelik mull igatſus" "Su taewaſt waadata!" } } } }
\markup { \fill-line { "" "Dr. M. Weske." } }

\score { \satz \midi { \tempo 4 = 80 } }
