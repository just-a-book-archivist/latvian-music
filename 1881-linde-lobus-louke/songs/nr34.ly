% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 34. Боже Царя храни.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr34.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "34. Боже Царя храни." composer = "А. Львовъ." arranger = "" tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key f \major \time 4/4 \tempo "Allegro maestoso." c''2^\f d''4 d''4  |  % p052 T1
   c''4. a'8 f'2  |  % p052 T2
   f''2 e''4 d''4  |  % p052 T3
   c''2^> d''2^>  |  % p052 T4
  \break  bes'2 c''4 c''4  |  % p052 T5
   a'2^\< a'4 \after 8 \! b'4  |  % p052 T6
   c''2^\> \after 4 \! b'2  |  % p052 T7
   a'2 \oneVoice r2 \voiceOne \bar ":|." |  % p052 T8
  \break  bes'2 a'4 g'4  |  % p052 T9
   a'4. a'8 a'2  |  % p052 T10
   f''4.( e''8) d''4 cis''4  |  % p052 T11
   d''2 c''2  |  % p052 T12
  \break  f''2( e''4) d''4  |  % p053 T1
   c''2~ c''4 bes'4  |  % p053 T2
   a'2 g'2  |  % p053 T3
   f'2 \oneVoice r2 \voiceOne \bar ":|." |  % p053 T4
}

tenorZwei = {
   a'2 bes'4 bes'4 |  % p052 T1
   a'4. a'8 f'2 |  % p052 T2
   d''2 c''4 bes'4 |  % p052 T3
   a'2 a'2 |  % p052 T4
   g'2 g'4 g'4 |  % p052 T5
   f'2 f'4 a'4 |  % p052 T6
   a'2 gis'2 |  % p052 T7
   a'2 s2 |  % p052 T8
   g'!2 f'4 e'4 |  % p052 T9
   f'4. f'8 a'2 |  % p052 T10
   a'4.( bes'8) a'4 g'4 |  % p052 T11
   f'2 bes'2 |  % p052 T12
   a'2( c''4) bes'4 |  % p053 T1
   a'2~ a'4 g'4 |  % p053 T2
   f'2 g'2 |  % p053 T3
   f'2 s2 |  % p053 T4
}

bassEins = {
  \key f \major \time 4/4  f2 f4 f4  |  % p052 T1
   f4. f8 f2  |  % p052 T2
   f2 f4 f4  |  % p052 T3
   f2 fis2  |  % p052 T4
  \break  g2 e4 e4  |  % p052 T5
   \once \override NoteColumn.force-hshift = #1.1 f2 f4 f4  |  % p052 T6
   e2 e4_( d4)  |  % p052 T7
   c2 \oneVoice r2 \voiceOne \bar ":|." |  % p052 T8
  \break  e2 f4 g4  |  % p052 T9
   f4. f8 a4( g4)  |  % p052 T10
   f4( g4) f4 e4  |  % p052 T11
   d2 e2  |  % p052 T12
  \break  f2~ f4 f4  |  % p053 T1
   f2( d4) d4  |  % p053 T2
   c2 e2  |  % p053 T3
   f2 \oneVoice r2 \voiceOne \bar ":|." |  % p053 T4
}

bassZwei = {
   f,2-\tweak X-offset #-2 _\f bes,4 d4 |  % p052 T1
   f4. f8 f2 |  % p052 T2
   bes,2 bes,4 d4 |  % p052 T3
   f2_> d2_> |  % p052 T4
   g2 c4 c4 |  % p052 T5
   \once \override NoteColumn.force-hshift = #0 f4_\<( e4) d4 \after 8 \! d4 |  % p052 T6
   e2_\> \after 4 \! e,2 |  % p052 T7
   a,2 s2 |  % p052 T8
   c2 c4 c4 |  % p052 T9
   f4. f8 f4( e4) |  % p052 T10
   d4( g,4) a,4 a,4 |  % p052 T11
   bes,2 c2 |  % p052 T12
   f,2( a,4) bes,4 |  % p053 T1
   f2( bes,4) bes,4 |  % p053 T2
   c2 c2 |  % p053 T3
   f2 s2 |  % p053 T4
}

worte = \lyricmode {
  "Бо" -- "же" "Ца" -- "ря" "хра" -- "ни," "силь" -- "ный" "дер" -- "жав" -- "ный,"  % p052 S1
  "цар" -- "ствуй" "на" "сла" -- "ву," "на" "сла" -- "ву" "намъ!"  % p052 S2
  "Царствуй" _ "на" "страхъ" "врагамъ" _ "Царь" "пра" -- "во" -- "слав" -- "ный,"  % p052 S3
  "Бо" -- _ "же" "Ца" -- "ря" "хра" -- "ни!"  % p053 S1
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
\markup { \vspace #0.5 }
\markup { \fill-line { \column { \concat { \hspace #3 "Jumal Keisrit kaitſe Sa," } "Wägewalt, kuulſalt walitſeda" "Kiituſeks, kiituſeks!" "Elagu kaua Ta," "Walitſegu auuga!" "Jumal Keisrit kaitſe Sa!" } } }

\score { \satz \midi { \tempo 4 = 80 } }
