% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 4. Ärka ka!
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr04.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "4. Ärka ka!" composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key c \minor \time 2/4 \partial 4 \tempo "Sammudes. Maestoso." g'8^\f^\< g'8  |  % p009 T1
   c''4( \after 8 \! d''4)  |  % p009 T2
   ees''4 d''8 b'8  |  % p009 T3
   \after 4. \! b'2^\>  |  % p009 T4
  \break  g'4 c''8^\pp b'8  |  % p010 T1
   c''2~^\<  |  % p010 T2
   c''4 d''4  |  % p010 T3
   ees''4 \after 8 \! ees''4  |  % p010 T4
  \break  d''4^\fermata g''8^\ff g''8  |  % p010 T5
   g''4( f''4)  |  % p010 T6
   ees''4 d''8 d''8  |  % p010 T7
   d''4(^\> \after 8 \! c''4)  |  % p010 T8
  \break  b'4 c''8^\f^\< d''8  |  % p010 T9
   ees''4( d''4)  |  % p010 T10
   \after 4. \! c''2  |  % p010 T11
   d''4^\> b'4  |  % p010 T12
  %{dauer 1/4%} \after 8. \! c''4^\fermata \bar "|."  % p010 T13
}

tenorZwei = {
  \partial 4 g'8 g'8 |  % p009 T1
   g'4 b'4 |  % p009 T2
   c''4 aes'8 g'8 |  % p009 T3
   g'2 |  % p009 T4
   g'4 g'8 g'8 |  % p010 T1
   g'2~ |  % p010 T2
   g'4 g'4 |  % p010 T3
   c''4 c''4 |  % p010 T4
   b'4 ees''8 ees''8 |  % p010 T5
   ees''4( d''4) |  % p010 T6
   c''4 bes'8 g'8 |  % p010 T7
   fis'2 |  % p010 T8
   g'4 c''8 c''8 |  % p010 T9
   c''4( b'4) |  % p010 T10
   c''2 |  % p010 T11
   a'4 g'4 |  % p010 T12
   g'4  % p010 T13
}

bassEins = {
  \key c \minor \time 2/4 \partial 4 g8 g8  |  % p009 T1
   g2  |  % p009 T2
   g4 aes8 g8  |  % p009 T3
   d2  |  % p009 T4
  \break  g4 g8 g8  |  % p010 T1
   g4( f4  |  % p010 T2
   ees4) d4  |  % p010 T3
   g4 g4  |  % p010 T4
  \break  g4 bes!8 bes8  |  % p010 T5
   bes4( aes4)  |  % p010 T6
   g4 g8 g8  |  % p010 T7
   a2  |  % p010 T8
  \break  g4 aes!8 aes8  |  % p010 T9
   g4( f4)  |  % p010 T10
   g2  |  % p010 T11
   fis4 d4  |  % p010 T12
  %{dauer 1/4%} ees4 \bar "|."  % p010 T13
}

bassZwei = {
  \partial 4 g8_\f_\< f8 |  % p009 T1
   ees4( \after 8 \! d4) |  % p009 T2
   c4 f8 g8 |  % p009 T3
   \after 4. \! g,2_\> |  % p009 T4
   g,4 ees8_\pp ees8 |  % p010 T1
   ees4(_\< d4 |  % p010 T2
   c4) b,4 |  % p010 T3
   c8[ d8] ees8[ \after 16 \! f8] |  % p010 T4
   g4_\fermata ees8_\ff g8 |  % p010 T5
   bes4( bes,4) |  % p010 T6
   c4 g,8 bes,8 |  % p010 T7
   \after 4. \! d2_\> |  % p010 T8
   g4 aes!8_\f_\< f8 |  % p010 T9
   c4( d4) |  % p010 T10
   \after 4. \! ees2 |  % p010 T11
   d4_\> g,4 |  % p010 T12
   \after 8. \! c4_\fermata  % p010 T13
}

worte = \lyricmode {
  \set stanza = "1."
  "Kää" -- "pa" "jõ" -- "gi," "ſi" -- "nu" "ſü" --  % p009 S1
  "les" "hin" -- "gab" "Ees" -- "ti" "kal" -- "lim"  % p010 S1
  "hüid;" "är" -- "ka," "är" -- "ka" "üks" -- "kord" "ü" --  % p010 S2
  "les," "as" -- "tu" "wäl" -- "ja" "we" -- "teſt" "nüid!"  % p010 S3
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Sinu märga, wilu põuue" } "Suikus Eesti luule wõim," "Sinu külma, niiske õuue" "Langes wana laulu waim." " " \concat { \hspace #3 "3. Senna ſind kord kalew jättis" } "Kaaſaks kalli mõegale," "Wete woog ſind alla wõttis" "Seltſiks ſõja riistale." } \hspace #6 \column { \concat { \hspace #3 "4. Wene kotkas kutſus mõega" } "Wõidu raua wete alt," "Saatis waenu ſuure wäega" "Peitu Eesti piiridelt." " " \concat { \hspace #3 "5. Laul, ſa aga leſel elad" } "Ikka weel ſeal waiba all" "Utle, millal ärkad, kõlad" "Wana Kandle kõlinal?" } } } }
\markup { \fill-line { "" "Elſa." } }

\score { \satz \midi { \tempo 4 = 80 } }
