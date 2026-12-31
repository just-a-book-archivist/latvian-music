% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 30. Talwel.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr30.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "30. Talwel." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key g \major \time 3/4 \tempo "Pitkalt." \partial 4 b'8. b'16  |  % p047 T1
   c''4 a'4 c''8. c''16  |  % p047 T2
   b'4 a'4 g'8. b'16  |  % p047 T3
  \break  e''4.-\tweak X-offset #-4 ^\markup { \italic "cresc." } d''8 d''8 cis''8  |  % p047 T4
   d''4  \oneVoice r4 \voiceOne  d''8.-\tweak X-offset #-2 ^\f d''16  |  % p047 T5
   g''8[ fis''8] e''4 e''8. e''16  |  % p047 T6
  \break  d''4-\tweak X-offset #1 ^\markup { \italic "decresc." } b'4 g'8. b'16  |  % p048 T1
   d''4.-\tweak X-offset #-2 ^\p b'8 a'8. fis'16  |  % p048 T2
  %{dauer 2/4%} g'4 \oneVoice r4 \voiceOne \bar "|."  % p048 T3
}

tenorZwei = {
  \partial 4 g'8.-\tweak X-offset #-2 _\p g'16 |  % p047 T1
   a'4 fis'4 g'8. g'16 |  % p047 T2
   fis'4 fis'4 g'8. a'16 |  % p047 T3
   b'4. b'8 a'8 a'8 |  % p047 T4
   a'4  s4  a'8. a'16 |  % p047 T5
   d''4 c''4 bes'8. bes'16 |  % p047 T6
   a'4 g'4 g'8. g'16 |  % p048 T1
   b'4. g'8 fis'8. a'16 |  % p048 T2
   g'4 s4  % p048 T3
}

bassEins = {
  \key g \major \time 3/4 \partial 4 d8. d16  |  % p047 T1
   d4 d4 e8. e16  |  % p047 T2
   fis4 dis!4 e8. fis16  |  % p047 T3
  \break  g4. f8 fis8 g!8  |  % p047 T4
   fis4  \oneVoice r4 \voiceOne  fis8. fis16  |  % p047 T5
   g4 g4 g8. g16  |  % p047 T6
  \break  fis4 g4 g8. g16  |  % p048 T1
   g4. d8 c8. c16  |  % p048 T2
  %{dauer 2/4%} b,4 \oneVoice r4 \voiceOne \bar "|."  % p048 T3
}

bassZwei = {
  \partial 4 g,8.-\tweak X-offset #-2 _\p g,16 |  % p047 T1
   d4 d4 e8. e16 |  % p047 T2
   dis4 b,4 e8. b,16 |  % p047 T3
   g,4.-\tweak X-offset #-4 _\markup { \italic "cresc." } gis,8 a,8 a,8 |  % p047 T4
   d4  s4  d8.-\tweak X-offset #-2 _\f c!16 |  % p047 T5
   b,4 c4 cis8. cis16 |  % p047 T6
   d4-\tweak X-offset #1 _\markup { \italic "decresc." } e4 e8. e16 |  % p048 T1
   d4.-\tweak X-offset #-2 _\p d8 <d, d>8. <d, d>16 |  % p048 T2
   g,4 s4  % p048 T3
}

worte = \lyricmode {
  \set stanza = "1."
  "Lõh" -- "naw" "i" -- "lus" "ſui" "on" "läi" -- "nud," "käes" "on"  % p047 S1
  "kurb" -- "lik" "tal" -- "we" "tund." "Loo" -- "mus," "mis" "meil" "rõe" -- "mu"  % p047 S2
  "tei" -- "nud," "ma" -- "gab" "mu" -- "res" "ſur" -- "ma" "und."  % p048 S1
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Halja roheliſe muru" } "Katab kinni walge waib," "Õues kiunub tuul ja maru" "Haledast’ kui walu käib." " " \concat { \hspace #3 "3. Noored lilled nutwad wangis" } "Kinni kaetud palgedel," "Tähte tuli walgis angis" "Särab kultſelt hiilguſel." } \hspace #6 \column { \concat { \hspace #3 "4. Linde ſuus on lein ja kume," } "Kõrbes tuiſud kõhawad," "Kahwatanud taewa jume" "Wainul kõndwad wärinad." " " \concat { \hspace #3 "5. Ära rööwind külma käre" } "Päikſel puna põskedelt," "Kustunud ta kuldne ſäre," "Wiltu waatab ülewelt." } } } }
\markup { \vspace #0.5 }
\markup { \fill-line { \column { \concat { \hspace #3 "6. Ümberringi öö ja udu," } "Pakatanud pime ilm:" "Millal näeb lille radu" "Kewadil mu kurblik ſilm!" } } }
\markup { \fill-line { "" "A. Reinwaldt." } }

\score { \satz \midi { \tempo 4 = 80 } }
