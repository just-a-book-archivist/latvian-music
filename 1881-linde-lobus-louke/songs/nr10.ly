% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 10. Soldati laul.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr10.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "10. Soldati laul." composer = "J. Zimſe." arranger = "" tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key a \major \time 4/4 \tempo "Pitkalt." a'4^\p cis''8[ d''8] e''4 d''8[ cis''8]  |  % p018 T1
   b'4 b'4 b'4 \oneVoice r4 \voiceOne |  % p018 T2
  \break  b'4^\mf d''8[ e''8] fis''4 e''8[ d''8]  |  % p018 T3
   cis''4^\f fis''4 e''4 \oneVoice r4 \voiceOne |  % p018 T4
   e''4 fis''8[ gis''8] a''4 gis''8[ fis''8]  |  % p018 T5
  \break  e''4 a''4 gis''4 \oneVoice r4 \voiceOne |  % p019 T1
   cis''4^\p b'8[ cis''8] d''4 cis''8[ b'8]  |  % p019 T2
   a'4 a'4 a'4 \oneVoice r4 \voiceOne \bar "|." |  % p019 T3
}

tenorZwei = {
   a'4 a'4 b'4 b'8[ a'8] |  % p018 T1
   a'4 a'4 gis'4 s4 |  % p018 T2
   b'4 b'8[ cis''8] d''4 cis''8[ b'8] |  % p018 T3
   a'4 d''4 cis''4 s4 |  % p018 T4
   b'4 b'8[ e''8] e''4 dis''4 |  % p018 T5
   e''4 cis''8[ dis''8] e''4 s4 |  % p019 T1
   e'4 fis'4 b'8[ a'8] gis'4 |  % p019 T2
   fis'4 fis'4 e'4 s4 |  % p019 T3
}

bassEins = {
  \key a \major \time 4/4  a4 a4 gis4 fis8[ e8]  |  % p018 T1
   fis4 fis4 e4 \oneVoice r4 \voiceOne |  % p018 T2
  \break  gis4 fis8[ e8] d4 e8[ fis8]  |  % p018 T3
   e4 a8[ b8] cis'4 \oneVoice r4 \voiceOne |  % p018 T4
   gis4 b4 a4 b4  |  % p018 T5
  \break  b4 a4 b4 \oneVoice r4 \voiceOne |  % p019 T1
   a4 fis4 fis4 eis4  |  % p019 T2
   fis4 d4 cis4 \oneVoice r4 \voiceOne \bar "|." |  % p019 T3
}

bassZwei = {
   a4_\p fis4 e4 b,8[ cis8] |  % p018 T1
   d4 dis4 e4 s4 |  % p018 T2
   e4_\mf d8[ cis8] b,4 cis8[ d8] |  % p018 T3
   e4_\f fis8[ gis8] a4 s4 |  % p018 T4
   e4 dis8[ d8] cis4 b,8[ a8] |  % p018 T5
   gis4 fis4 e4 s4 |  % p019 T1
   a,4_\p d8[ cis8] b,4 cis4 |  % p019 T2
   fis4 d4 a,4 s4 |  % p019 T3
}

worte = \lyricmode {
  \set stanza = "1."
  "Tä" -- "na" "ſiin" "weel" "o" -- "le" -- "me,"  % p018 S1
  "hom" -- "me" "ä" -- "ra" "lä" -- "hä" -- "me." "Mei" -- "e" "pia" -- "me"  % p018 S2
  "rän" -- "da" -- "ma," "ä" -- "ra" "kau" -- "gel’" "kõn" -- "di" -- "ma."  % p019 S1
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Maha jätan wanemad," } "Kes meid järel nutawad," "Maha wenda õdeda," "Maha kena neiuda." " " \concat { \hspace #3 "3. Ärge kallid kaebage!" } "Ega ärdaſt nuttage!" "Kuhu ka ma lähän weel" "Teie juures wiibib meel." } \hspace #6 \column { \concat { \hspace #3 "4. Piakſin ehk wara ka" } "Lahengisſe langema," "On ſurm minu huuledel," "Terwiſt ſaadan tuuledel." " " \concat { \hspace #3 "5. Ärge nutke ärdaste," } "Taewa iſa paluge!" "Küll ſiis jõuan kodusſe," "Oma iſa peſasſe." } } } }
\markup { \fill-line { "" "Dr. M. Weske." } }

\score { \satz \midi { \tempo 4 = 80 } }
