% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 18. Sala wöim.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr18.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "18. Sala wöim." composer = "J. Zimſe." arranger = "Sakſa rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key g \major \time 3/4 \partial 4 \tempo "Andante." d'4^\p  |  % p029 T1
   a'8. g'16 g'4. b'8  |  % p029 T2
   e''8.[ d''16] d''4  \oneVoice r8 \voiceOne  d''8  |  % p029 T3
  \break  e''4. d''8 a'8 b'8  |  % p029 T4
   g'4  \oneVoice r4 \voiceOne  d'4  |  % p029 T5
   \after 8 ^\mf d''8. c''16 a'4. c''8  |  % p029 T6
  \break  e''8.[ d''16] b'4  \oneVoice r8 \voiceOne  g'8  |  % p030 T1
   g''4.^\f^\< a'8 b'8 cis''8\!  |  % p030 T2
   d''4^\p  \oneVoice r4 \voiceOne  d'4  |  % p030 T3
  \break  a'8. g'16 g'4. b'8  |  % p030 T4
   e''8.[ d''16] d''4  \oneVoice r8 \voiceOne  b'8  |  % p030 T5
   e''4. d''8 a'8 b'8  |  % p030 T6
  \break  g'4  \oneVoice r4 \voiceOne  g'8[ g''8]  |  % p030 T7
   g''2^\f cis''4  |  % p030 T8
   d''2 a'8[ b'8]  |  % p030 T9
  %{dauer 2/4%} g'4 \oneVoice r4 \voiceOne \bar "|."  % p030 T10
}

tenorZwei = {
  \partial 4 d'4 |  % p029 T1
   fis'8. g'16 g'4. g'8 |  % p029 T2
   c''8.[ b'16] b'4  s8  b'8 |  % p029 T3
   c''4. b'8 a'8 b'8 |  % p029 T4
   g'4  s4  d'4 |  % p029 T5
   b'8. a'16 fis'4. a'8 |  % p029 T6
   c''8.[ b'16] g'4  s8  g'8 |  % p030 T1
   g'4. g'8 g'8 g'8 |  % p030 T2
   fis'4  s4  d'4 |  % p030 T3
   fis'8. g'16 g'4. g'8 |  % p030 T4
   c''4 b'4  s8  g'8 |  % p030 T5
   c''4. b'8 a'8 b'8 |  % p030 T6
   g'4  s4  g'4 |  % p030 T7
   bes'2 bes'4 |  % p030 T8
   b'!2 fis'4 |  % p030 T9
   g'4 s4  % p030 T10
}

bassEins = {
  \key g \major \time 3/4 \partial 4 d4  |  % p029 T1
   d8. d16 d4. d8  |  % p029 T2
   g4 g4  \oneVoice r8 \voiceOne  g8  |  % p029 T3
  \break  fis4. fis8 fis8 fis8  |  % p029 T4
   g4  \oneVoice r4 \voiceOne  d4  |  % p029 T5
   d8. d16 d4. d8  |  % p029 T6
  \break  g4 d4  \oneVoice r8 \voiceOne  g8  |  % p030 T1
   e4. e8 e8 e8  |  % p030 T2
   d4  \oneVoice r4 \voiceOne  d4  |  % p030 T3
  \break  d8. d16 d4. d8  |  % p030 T4
   fis8.[ g16] g4  \oneVoice r8 \voiceOne  g8  |  % p030 T5
   fis4. fis8 fis8 fis8  |  % p030 T6
  \break  e4  \oneVoice r4 \voiceOne  e4  |  % p030 T7
   g2 g4  |  % p030 T8
   g2 d8[ c8]  |  % p030 T9
  %{dauer 2/4%} b,4 \oneVoice r4 \voiceOne \bar "|."  % p030 T10
}

bassZwei = {
  \partial 4 d4_\p |  % p029 T1
   d8. b,16 b,4. g,8 |  % p029 T2
   g,4 g,4  s8  g8 |  % p029 T3
   d4. d8 d8 d8 |  % p029 T4
   g,4  s4  d4 |  % p029 T5
   \after 8 _\mf d8. d16 d4. d8 |  % p029 T6
   g,4 g,4  s8  g8 |  % p030 T1
   e4._\f_\< e8 e8 a,8\! |  % p030 T2
   d4_\p  s4  d4 |  % p030 T3
   c8. b,16 b,4. g,8 |  % p030 T4
   g,4 g,4  s8  g8 |  % p030 T5
   d4. d8 d8 d8 |  % p030 T6
   e4  s4  e4 |  % p030 T7
   ees2_\f ees4 |  % p030 T8
   d2 d4 |  % p030 T9
   g,4 s4  % p030 T10
}

worte = \lyricmode {
  \set stanza = "1."
  "Sa" "ke" -- "wa" -- "di" -- "ſel" "a" -- "jal" "näed,"  % p029 S1
  "loo" -- "mu" "är" -- "ka" -- "wat," "ja" "i" -- "ga" "aa" -- "ſa"  % p029 S2
  "ra" -- "jal" "ka" "õi" -- "ſi" "tär" -- "ka" -- "wat:" "Juſt"  % p030 S1
  "nõn" -- "da" "tõu" -- "ſeb" "rin" -- "nas" "ſull" "ar" -- "mas" -- "tu" -- "ſe"  % p030 S2
  "taim," "ſull" "ar" -- "mas" -- "tu" -- "ſe" "taim."  % p030 S3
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Ei taeme tõuuſu nähta" } "Siin ihu ſilmaga." "Ei armastuſeſt tehta" "Ka juttu ilmaga." "Ta waikſelt põues põkſub" "Kui ſala tuluke." } \hspace #6 \column { \concat { \hspace #3 "3. Tuld tuuled õhutawad" } "Küll leegiks põlema" "Ja armastuſt ka teewad" "Need ſilmad elama," "Kell tema wägi rinnas" "On wõtnud wõimuſe." } } } }
\markup { \vspace #0.5 }
\markup { \fill-line { \column { \concat { \hspace #3 "4. Wõim wõidab maal ja merel" } "Kõik ära iga kord." "Arm igal noorel werel" "Teeb ſedaſama wõrd," "Ei järel anna enne" "Kui käes on wõidu-kroon." } } }
\markup { \fill-line { "" "J. E." } }

\score { \satz \midi { \tempo 4 = 80 } }
