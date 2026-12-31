% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 11. Truu ſöber.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr11.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "11. Truu ſöber." composer = "Fr. Silcher." arranger = "" tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key c \major \time 4/4 \partial 4 \tempo "Sammudes." g'4^\mf  |  % p019 T4
   c''4 e''4 e''4 d''4  |  % p019 T5
   c''2 g'4 c''8[ d''8]  |  % p019 T6
   e''4 g''4 g''4 f''4  |  % p019 T7
  \break %{dauer 3/4%} e''2^\mf \oneVoice r4 \voiceOne \bar ":|."  % p020 T1
  \partial 4 c''8[ d''8]  |  % p020 T2
   e''4 e''4 e''4 d''4  |  % p020 T3
   e''4.( f''8) g''4 f''8[ e''8]  |  % p020 T4
  \break  d''4 d''4 d''4 d''8[ c''8]  |  % p020 T5
   d''4.( e''8) f''4 g''4  |  % p020 T6
   e''4 e''4 d''4 d''8[ e''8]  |  % p020 T7
  \break  c''2 d''2  |  % p020 T8
   e''4 g''4 d''4 d''8[ e''8]  |  % p020 T9
  %{dauer 3/4%} c''2 \oneVoice r4 \voiceOne \bar "|."  % p020 T10
}

tenorZwei = {
  \partial 4 g'4 |  % p019 T4
   g'4 c''4 c''4 b'4 |  % p019 T5
   g'2 g'4 g'8[ b'8] |  % p019 T6
   c''4 e''4 e''4 d''4 |  % p019 T7
   c''2 s4  % p020 T1
  \partial 4 g'4 |  % p020 T2
   g'4 c''4 c''4 b'4 |  % p020 T3
   c''4.( d''8) e''4 d''8[ c''8] |  % p020 T4
   b'4 b'4 b'4 b'8[ a'8] |  % p020 T5
   b'4.( c''8) d''4 b'4 |  % p020 T6
   c''4 c''4 b'4 b'4 |  % p020 T7
   c''2 b'2 |  % p020 T8
   c''4 e''4 b'4 b'4 |  % p020 T9
   g'2 s4  % p020 T10
}

bassEins = {
  \key c \major \time 4/4 \partial 4 g4  |  % p019 T4
   e4 g4 g4 f4  |  % p019 T5
   e2 e4 g4  |  % p019 T6
   g4 g4 g4 g4  |  % p019 T7
  \break %{dauer 3/4%} g2 \oneVoice r4 \voiceOne \bar ":|."  % p020 T1
  \partial 4 e8[ g8]  |  % p020 T2
   g4 g4 g4 g4  |  % p020 T3
   g2 g4 g4  |  % p020 T4
  \break  g4 g4 g4 g4  |  % p020 T5
   g2 g4 g4  |  % p020 T6
   g4 g4 g4 g4  |  % p020 T7
  \break  g2 g2  |  % p020 T8
   g4 g4 g4 f4  |  % p020 T9
  %{dauer 3/4%} e2 \oneVoice r4 \voiceOne \bar "|."  % p020 T10
}

bassZwei = {
  \partial 4 g4_\mf |  % p019 T4
   c4 c4 g4 g,4 |  % p019 T5
   c2 c4 e8[ d8] |  % p019 T6
   c4 c4 g,4 b,4 |  % p019 T7
   c2_\mf s4  % p020 T1
  \partial 4 c4 |  % p020 T2
   c'4 g4 e4 g4 |  % p020 T3
   c2 c4 c4 |  % p020 T4
   g4 d4 b,4 d4 |  % p020 T5
   g,2 g,4 g,4 |  % p020 T6
   c4 e4 g4 f4 |  % p020 T7
   e2 g2 |  % p020 T8
   c4 c8[ e8] g4 g,4 |  % p020 T9
   c2 s4  % p020 T10
}

worte = \lyricmode {
  \set stanza = "1."
  "Mull" "o" -- "li" "üks" "hea" "ſõ" -- "ber," "ei" "pa" -- "re" -- "mat" "ma"  % p019 S2
  "ſaa," "ei" "wõi" -- "nud" "ta" "mind" "jät" -- "ta," "kui"  % p020 S1
  "trum" -- "mid" "hüit" -- "ſid" "ſõt" -- "ta;" "mu" "kõr" -- "wal" "ſõ" -- "dis"  % p020 S2
  "ta," "mu" "kõr" -- "wal" "ſõ" -- "dis" "ta."  % p020 S3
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Üks kuul ſeal tuli lendes:" } "Kas mulle ehk kas ſull’?" "See temale on tõtnud," "Surm teda minult wõtnud;" "Oh oleks tulnd ka mull." } \hspace #6 \column { \concat { \hspace #3 "3. Ta tahtis kätt mull anda," } "„Ei kätt wõi anda ma.“" "Püſs ſeiſis ſihil ſilmas:" "„Oh jää ka teiſes ilmas" "Mull truuiks ſõbraks ſa.“" } } } }
\markup { \fill-line { "" "Dr. M. Weske." } }

\score { \satz \midi { \tempo 4 = 80 } }
