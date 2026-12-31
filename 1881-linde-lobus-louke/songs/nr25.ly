% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 25. Linnule.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr25.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "25. Linnule." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key bes \major \time 2/4 \tempo "Rõemſaste, kärmi." f''4-\tweak X-offset #-3 ^\mf bes'4  |  % p040 T1
   c''8 bes'8 c''8 bes'8  |  % p040 T2
   c''4 bes'4  |  % p040 T3
   ees''4-\tweak X-offset #-2 ^\f g''4  |  % p040 T4
  \break  g''8 ees''8 g''8 f''8  |  % p040 T5
   f''4 \oneVoice r4 \voiceOne |  % p040 T6
   f''4 f''4  |  % p040 T7
   f''8 f''8 g''8 f''8  |  % p040 T8
  \break  ees''4 c''4  |  % p040 T9
   ees''4^\> ees''4  |  % p040 T10
   f''8 ees''8 d''8 c''8  |  % p040 T11
   \after 16 \! bes'4 \oneVoice r4 \voiceOne \bar "|." |  % p040 T12
}

tenorZwei = {
   bes'4 bes'4 |  % p040 T1
   a'8 bes'8 f'8 f'8 |  % p040 T2
   a'4 bes'4 |  % p040 T3
   bes'4 ees''4 |  % p040 T4
   ees''8 c''8 ees''8 ees''8 |  % p040 T5
   d''4 s4 |  % p040 T6
   d''4 des''4 |  % p040 T7
   c''8 c''8 b'8 b'8 |  % p040 T8
   c''4 c''4 |  % p040 T9
   c''4 bes'4 |  % p040 T10
   a'8 c''8 bes'8 a'8 |  % p040 T11
   bes'4 s4 |  % p040 T12
}

bassEins = {
  \key bes \major \time 2/4  d'4 f4  |  % p040 T1
   f8 f8 ees8 d8  |  % p040 T2
   ees4 d4  |  % p040 T3
   bes4 bes4  |  % p040 T4
  \break  c'8 bes8 a8 a8  |  % p040 T5
   bes4 \oneVoice r4 \voiceOne |  % p040 T6
   bes4 bes4  |  % p040 T7
   c'8 c'8 d'8 g8  |  % p040 T8
  \break  g4 ees4  |  % p040 T9
   g4 g4  |  % p040 T10
   f8 g16[ a16] bes8 \once \override NoteColumn.force-hshift = #0 ees8  |  % p040 T11
   d4 \oneVoice r4 \voiceOne \bar "|." |  % p040 T12
}

bassZwei = {
   bes4-\tweak X-offset #-3 _\mf d4 |  % p040 T1
   ees8 d8 a,8 bes,8 |  % p040 T2
   f,4 bes,4 |  % p040 T3
   g4-\tweak X-offset #-2 _\f ees4 |  % p040 T4
   c8 c8 f8 f8 |  % p040 T5
   bes,4 s4 |  % p040 T6
   bes4 bes4 |  % p040 T7
   aes8 aes8 g8 g8 |  % p040 T8
   c4 c4 |  % p040 T9
   c4_\> c4 |  % p040 T10
   f8 f8 f8 \once \override NoteColumn.force-hshift = #0.9 <f, f>8 |  % p040 T11
   \after 16 \! bes,4 s4 |  % p040 T12
}

worte = \lyricmode {
  \set stanza = "1."
  "Kuld" -- "ne" "koi" -- "du" "ku" -- "ma" "kau" -- "gelt" "ä" -- "ra" --  % p040 S1
  "ta" "mu" "lin" -- "du" "ſa," "ä" -- "ra" -- "ta" "ta" "tae" "wa"  % p040 S2
  "lau" -- "gelt" "uu" -- "eſt" "jäl" -- "le" "hõis" -- "ka" -- "ma."  % p040 S3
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Alles õitſeliste tuli" } "Wagal õhtul wilgub nüid," "Aga künni linnu heli —" "Ammu annab wiimaſt hüid!" " " \concat { \hspace #3 "3. Alles kiigub kodu ilmaſt" } "Eha paistel pärnapuu." "Aga tema haljaſt hõlmaſt" "Lahkund tuttaw linnu ſuu." } \hspace #6 \column { \concat { \hspace #3 "4. Waimud waikſed, metſad koled," } "Ei ſiin keegi’ tröösti meid," "Linnukene, kus ſa oled?" "Unustaſid ära mind?" " " \concat { \hspace #3 "5. Kaugel halli udu ſees," } "Taewa piiril tudub ta!" "Kes ta äratab weel üles" "Elu wainul wõitlema." } } } }
\markup { \fill-line { "" "A. Reinwaldt." } }

\score { \satz \midi { \tempo 4 = 80 } }
