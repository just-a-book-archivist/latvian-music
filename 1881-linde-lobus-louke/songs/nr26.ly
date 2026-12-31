% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 26. Tolm ja pörm.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr26.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "26. Tolm ja pörm." composer = "D. Zimſe." arranger = "" tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key d \major \time 4/4 \tempo "Parajaste." \partial 4 a'4-\tweak X-offset #-2 ^\p  |  % p041 T1
   d''4. d''8 e''8[ d''8] cis''8[ b'8]  |  % p041 T2
   a'4. b'8 a'4 g'4  |  % p041 T3
  \break  fis'4 a'4 d''4. \once \override NoteColumn.force-hshift = #0 d'8  |  % p041 T4
   \once \override NoteColumn.force-hshift = #0 d'4  \oneVoice r4 r4 \voiceOne  d''4-\tweak X-offset #-3 ^\pp  |  % p041 T5
   cis''4 e''4 d''4 fis''4  |  % p041 T6
  \break  e''8[ d''8] e''8[ fis''8] g''4^\fermata b'4  |  % p042 T1
   g''4 e''4 fis''4 e''4  |  % p042 T2
  %{dauer 3/4%} d''2. \bar "|."  % p042 T3
}

tenorZwei = {
  \partial 4 a'4 |  % p041 T1
   a'4 a'4 b'4 g'4 |  % p041 T2
   fis'4. g'8 e'4 e'4 |  % p041 T3
   d'4 fis'4 g'4. \once \override NoteColumn.force-hshift = #0.9 g'8 |  % p041 T4
   \once \override NoteColumn.force-hshift = #0.9 fis'4  s4 s4  gis'4 |  % p041 T5
   a'4 a'4 a'4 d''4 |  % p041 T6
   cis''8[ d''8] cis''8[ d''8] e''4 b'4 |  % p042 T1
   b'4 b'4 d''4 cis''4 |  % p042 T2
   a'2.  % p042 T3
}

bassEins = {
  \key d \major \time 4/4 \partial 4 a4  |  % p041 T1
   fis4 d4 d4 d4  |  % p041 T2
   d4. d8 cis4 cis4  |  % p041 T3
  \break  d4 d4 d4. d8  |  % p041 T4
   d4  \oneVoice r4 r4 \voiceOne  e4  |  % p041 T5
   e4 g!4 fis4 a4  |  % p041 T6
  \break  \once \override NoteColumn.force-hshift = #1.1 a4 a4 a4 fis4  |  % p042 T1
   g4 b4 a4 g4  |  % p042 T2
  %{dauer 3/4%} fis2. \bar "|."  % p042 T3
}

bassZwei = {
  \partial 4 a4-\tweak X-offset #-2 _\p |  % p041 T1
   d4 fis,4 g,4 b,4 |  % p041 T2
   d4. d8 a,4 ais,4 |  % p041 T3
   b,4 c4 b,4 bes,4 |  % p041 T4
   d4  s4 s4  b,!4-\tweak X-offset #-3 _\pp |  % p041 T5
   a,4 a,4 fis4 d4 |  % p041 T6
   \once \override NoteColumn.force-hshift = #0 g8[ fis8] e8[ d8] cis4_\fermata dis4 |  % p042 T1
   e4 g4 a4 a,4 |  % p042 T2
   d2.  % p042 T3
}

worte = \lyricmode {
  \set stanza = "1."
  "Kas" "nä" -- "gid" "ruk" -- "ki" "põl" -- "du" "ſa," "kui"  % p041 S1
  "õit" -- "ſes" "tol" -- "ma" -- "tes?" "Eks" "tun" -- "ned" "ſe" -- "da"  % p041 S2
  "waa" -- "da" -- "tes" "ſa" "rõe" -- "mu" "ſü" -- "da" -- "mes?"  % p042 S1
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Kõik elu iud warjab tolm" } "Kui uinu rüppe ſees," "Nii kaua kui õitſ’miſe and’" "Meil ſeiſab ſilma ees." } \hspace #6 \column { \concat { \hspace #3 "3. Mis kaduw on, ſee piab kui põrm" } "Siin hauda langema," "Ja ootma, kunni Looja heal" "Saab hüidma: „Tõuſe ſa!“" } } } }
\markup { \fill-line { "" "Dr. R. Kreutzwald." } }

\score { \satz \midi { \tempo 4 = 80 } }
