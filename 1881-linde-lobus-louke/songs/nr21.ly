% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 21. Tamm.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr21.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "21. Tamm." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key d \major \time 2/4 \tempo "Rõemſaste." d''8^.^\f a'8^. d''8^. fis''8^.  |  % p034 T1
   e''8 a'8 a'8 d''8  |  % p034 T2
  \break  b'8 b'8 b'8 d''8  |  % p034 T3
   a'8 b'8 a'4  |  % p034 T4
   g'8 a'8 g'8^\< a'8\!  |  % p034 T5
  \break  fis'8^\< \after 16. ^\f a'8 d''8[ fis''8]^\fermata  |  % p034 T6
   e''8-\tweak X-offset #-2.5 ^\ff \after 16 ^\markup { \italic "rit." } e''8 a''8 fis''8  |  % p034 T7
   \after 16 ^\> e''8 \after 16 \! e''8 d''4 \bar "|." |  % p034 T8
}

tenorZwei = {
   d''8 a'8 d''8 d''8 |  % p034 T1
   cis''8 a'8 a'8 a'8 |  % p034 T2
   g'8 g'8 g'8 b'8 |  % p034 T3
   fis'8 g'8 fis'4 |  % p034 T4
   g'8_\p a'8 g'8 a'8 |  % p034 T5
   fis'8 a'8 b'8[ d''8] |  % p034 T6
   d''8 cis''8 d''8 d''8 |  % p034 T7
   d''8 cis''8 a'4 |  % p034 T8
}

bassEins = {
  \key d \major \time 2/4  d8 a,8 d8 a8  |  % p034 T1
   a8 a8 a8 fis8  |  % p034 T2
  \break  g8 g8 d8 d8  |  % p034 T3
   d8 d8 d4  |  % p034 T4
   e8 e8 e8^\< e8\!  |  % p034 T5
  \break  d8 e8 fis8[ a8]  |  % p034 T6
   b8 a16[ g!16] fis8 a8  |  % p034 T7
   b8 a16[ g16] fis4 \bar "|." |  % p034 T8
}

bassZwei = {
   d8_._\f a,8_. d8_. d8_. |  % p034 T1
   a,8 a16[ g16] fis8 d8 |  % p034 T2
   g8 d8 b,8 g,8 |  % p034 T3
   d8 d8 d4 |  % p034 T4
   e8_\p a,8 e8 a,8 |  % p034 T5
   d8_\< \after 16. _\f cis8 b,8[ a,8]_\fermata |  % p034 T6
   gis,8-\tweak X-offset #-2.5 _\ff \after 16 _\markup { \italic "rit." } a,8 fis8 d8 |  % p034 T7
   g,8_\> a,8\! d4 |  % p034 T8
}

worte = \lyricmode {
  \set stanza = "1."
  "Ta" -- "lu" "õu" -- "es" "tõu" -- "ſis" "tam" -- "me"  % p034 S1
  "tü" -- "ſel" "tü" -- "wel" "ü" -- "les" -- "ſe." "Ei" "ja," "ei" "ja,"  % p034 S2
  "ei" "ja" "ja" "tü" -- "ſel" "tü" -- "wel" "ü" -- "les" -- "ſe."  % p034 S3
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Juured jõutſid tõuſu tujul" } "Musta mulla hõlmasſe." " " \concat { \hspace #3 "3. Omad okſad armſad arud" } "Lautas ta laiali." } \hspace #6 \column { \concat { \hspace #3 "4. Linnud lõiwad tema ladwas" } "Ime kena luguſi." " " \concat { \hspace #3 "5. Perepoega tema wilus" } "Hoidis rinnal armukeſt." } } } }
\markup { \vspace #0.5 }
\markup { \fill-line { \column { \concat { \hspace #3 "6. Nõdra naeſe toetaja" } "Tahab olla ta kui tamm." } } }
\markup { \fill-line { "" "J. E." } }

\score { \satz \midi { \tempo 4 = 80 } }
