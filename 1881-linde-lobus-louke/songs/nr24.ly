% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 24. Emaſüda.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr24.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "24. Emaſüda." composer = "D. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
  oddFooterMarkup = \markup { \small "*) Neli wiimaſt takti laulawad kõik healed." }
}
solo = {
  \key g \major \time 2/4 \tempo "Pitkalt, tundmiſega." r4 r8 d''8 |  % p038 T1
  d''8[ e''8] c''8[ d''8] |  % p038 T2
  b'4 b'4 |  % p038 T3
  b'8[ c''8] a'8[ b'8] |  % p038 T4
  \break g'4 r8 d''8 |  % p038 T5
  g''4 fis''4 |  % p038 T6
  e''8[ d''8] c''8[ b'8] |  % p038 T7
  d''4. b'8 |  % p038 T8
  \break a'4 r8 d''8 |  % p039 T1
  d''8[ e''8] fis''8[ g''8] |  % p039 T2
  a''8[ fis''8] e''8[ d''8] |  % p039 T3
  b'8[ d''8] e''8[ fis''8] |  % p039 T4
  \break g''4^\fermata-\tweak X-offset #2.5 ^\markup { "*" } d''4 |  % p039 T5
  g''4 fis''8[ e''8] |  % p039 T6
  d''8[ b'8] e''8[ d''8] |  % p039 T7
  d''4 fis'4 |  % p039 T8
  g'4.^\fermata r8 \bar "|." |  % p039 T9
}

tenorEins = {
  \key g \major \time 2/4 b'2 |  % p038 T1
  c''4 a'4 |  % p038 T2
  g'4 a'4 |  % p038 T3
  g'4 fis'4 |  % p038 T4
  \break g'4 a'4 |  % p038 T5
  d''2 |  % p038 T6
  c''4 g'4 |  % p038 T7
  fis'8[ g'8] a'8[ g'8] |  % p038 T8
  \break fis'4 c''4 |  % p039 T1
  b'4 d''4 |  % p039 T2
  c''4 a'4 |  % p039 T3
  b'4 c''4 |  % p039 T4
  \break cis''4^\fermata d''8[ b'8] |  % p039 T5
  e''4 d''8[ c''8] |  % p039 T6
  b'8[ g'8] g'8[ b'8] |  % p039 T7
  b'4 c''4 |  % p039 T8
  b'4.^\fermata r8 \bar "|." |  % p039 T9
}

bassEins = {
  \key g \major \time 2/4  d2^\markup { "Ümiſewa healtega." }  |  % p038 T1
   fis4 fis4  |  % p038 T2
   d4 dis4  |  % p038 T3
   e4 dis4  |  % p038 T4
  \break  e4 fis4  |  % p038 T5
   g2  |  % p038 T6
   g2  |  % p038 T7
   \once \override NoteColumn.force-hshift = #0 d8[ e8] fis8[ g8]  |  % p038 T8
  \break  d4 g8[ a8]  |  % p039 T1
   g4 g4  |  % p039 T2
   fis4 a4  |  % p039 T3
   g4 g8[ a8]  |  % p039 T4
  \break  bes4 b8[ g8]  |  % p039 T5
   g4 g4  |  % p039 T6
   g8[ d'8] b8[ g8]  |  % p039 T7
   g4 a4  |  % p039 T8
   g4. \oneVoice r8 \voiceOne \bar "|." |  % p039 T9
}

bassZwei = {
   g,2 |  % p038 T1
   a,4 d4 |  % p038 T2
   g,4 b,4 |  % p038 T3
   e4 b,4 |  % p038 T4
   e4 c4 |  % p038 T5
   b,2 |  % p038 T6
   c4 e4 |  % p038 T7
   \once \override NoteColumn.force-hshift = #1.0 d2 |  % p038 T8
   d4 e8[ fis8] |  % p039 T1
   g4 b,4 |  % p039 T2
   d4 fis4 |  % p039 T3
   f4 e4 |  % p039 T4
   ees4_\fermata d4 |  % p039 T5
   c4 c4 |  % p039 T6
   d4 d4 |  % p039 T7
   d8[ b8] a8[ d8] |  % p039 T8
   <g, d>4._\fermata s8 |  % p039 T9
}

worte = \lyricmode {
  \set stanza = "1."
  "Uks" "pai" -- "ga" -- "ke" "ſiin" "il" -- "mas"  % p038 S1
  "on," "kus" "war" -- "jul" "truu" -- "dus," "arm" "ja"  % p038 S2
  "õnn;" "kõik" "mis" "nii" "arw" "ſiin" "il" -- "ma"  % p039 S1
  "peal," "on" "pel" -- "ju" -- "pai" -- "ka" "leid" -- "nud" "ſeal."  % p039 S2
}
satz = <<
  \new Staff << \clef treble \new Voice = "solo" { \autoBeamOff \dynamicUp \solo } >>
  \new Lyrics \lyricsto "solo" { \worte }
  \new ChoirStaff <<
  \new Staff << \clef treble \new Voice = "tenorEins" { \autoBeamOff \dynamicUp \tenorEins } >>
  \new Staff << \clef bass \mergeDifferentlyDottedOn
    \new Voice = "bassEins" { \voiceOne \autoBeamOff \dynamicUp \bassEins }
    \new Voice = "bassZwei" { \voiceTwo \autoBeamOff \dynamicDown \bassZwei }
  >>
  >>
>>
\score { \satz \layout { } }
\markup { \vspace #1 }
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Kas ema ſüda tunned ſa?" } "Nii õrn, nii kindel muutmata" "Ta ſinu rõemuſt rõemu näeb," "Su õnnetuſeſt oſa ſaab." " " \concat { \hspace #3 "3. Kui inimeste liikuwad" } "Au’, kiituſt, ſõbruſt tunda ſaad," "Kui kõik ſind põlgwad, wihkawad," "Kui uſk ja arm ſuſt langewad." } \hspace #6 \column { \concat { \hspace #3 "4. Siis emaſüda ilmſiks lääb!" } "Siis weel ü k s paik ſull üle jääb," "Kus nutta julged igal a’al:" "Truu, kindla ema rinna na’al!" " " \concat { \hspace #3 "5. Mõnd kalliſt ſüda kautſin," } "Mis järel nuttes leinaſin," "Aeg andis teiſt mull tagaſi:" "Ei emaſüdant — iialgi!" } } } }
\markup { \fill-line { "" "Koidula." } }

\score { \satz \midi { \tempo 4 = 80 } }
