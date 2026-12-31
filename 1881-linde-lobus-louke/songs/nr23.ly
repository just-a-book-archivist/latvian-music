% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 23. Helwetia laul.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr23.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "23. Helwetia laul." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key bes \major \time 3/4 \tempo "Andante." f''8. g''16 f''4 d''4  |  % p037 T1
   ees''8. g''16 c''4 c''4  |  % p037 T2
  \break  bes'8. bes'16 ees''4 ees''4  |  % p037 T3
   d''8. d''16 c''4 \oneVoice r4 \voiceOne |  % p037 T4
   d''8.-\tweak X-offset #-2 ^\f ees''16 f''4 f''4  |  % p037 T5
  \break  g''8. f''16 ees''8[ d''8] c''4  |  % p037 T6
   bes'8-\tweak X-offset #-2 ^\p d''8 \after 8 ^\markup { \italic "rit." } f''4 f''4  |  % p037 T7
   ees''8 ees''8 d''4 \oneVoice r4 \voiceOne \bar "|." |  % p037 T8
}

tenorZwei = {
   d''8. ees''16 d''4 bes'4 |  % p037 T1
   c''8. bes'16 a'4 a'4 |  % p037 T2
   bes'8. bes'16 c''4 c''4 |  % p037 T3
   bes'8. bes'16 a'4 s4 |  % p037 T4
   bes'8. c''16 d''4 d''4 |  % p037 T5
   d''8. d''16 c''4 g'4 |  % p037 T6
   bes'8 bes'8 ees''4 d''4 |  % p037 T7
   g'8 a'8 bes'4 s4 |  % p037 T8
}

bassEins = {
  \key bes \major \time 3/4  bes8. bes16 bes4 bes4  |  % p037 T1
   g8. g16 f4 f4  |  % p037 T2
  \break  f8. f16 g4 f4  |  % p037 T3
   f8. f16 f4 \oneVoice r4 \voiceOne |  % p037 T4
   bes8. bes16 bes4 aes4  |  % p037 T5
  \break  g8. g16 g4 g4  |  % p037 T6
   \once \override NoteColumn.force-hshift = #0 d8 f8 a4 bes4  |  % p037 T7
   f8 f8 f4 \oneVoice r4 \voiceOne \bar "|." |  % p037 T8
}

bassZwei = {
   bes,8. bes,16 bes,4 bes4 |  % p037 T1
   ees8. ees16 f4 ees4 |  % p037 T2
   d8. d16 c4 a,4 |  % p037 T3
   bes,8. d16 f4 s4 |  % p037 T4
   bes8.-\tweak X-offset #-2 _\f bes16 bes4 bes,4 |  % p037 T5
   b,8. b,16 c8[ d8] ees4 |  % p037 T6
   \once \override NoteColumn.force-hshift = #0.9 f8-\tweak X-offset #-2 _\p bes,8 \after 8 _\markup { \italic "rit" } f,4 bes,8[ d8] |  % p037 T7
   f8 f8 bes,4 s4 |  % p037 T8
}

worte = \lyricmode {
  \set stanza = "1."
  "Mä" -- "e" "peal" "ma" "ük" -- "ſi" "iſt" -- "ſin,"  % p037 S1
  "lin" -- "nu" -- "ke" -- "ſi" "waat" -- "ſin" "ma;" "üks" "ſeal" "hüi" -- "dis,"  % p037 S2
  "tei" -- "ne" "hüp" -- "pas," "mõ" -- "ni" "pu" -- "nus" "pe" -- "ſa" "ka."  % p037 S3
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Aias õite ſeas ma ſeiſin," } "Meſilaſi waatſin ma;" "Üks ſeal müras, teine üras," "Mõni kudus kärge ka." } \hspace #6 \column { \concat { \hspace #3 "3. Lepikusſe mina läkſin" } "Wainu linde waatſin ma;" "Üks ſeal lendas, teine laulis," "Kõik nad tegid iluga." } } } }
\markup { \vspace #0.5 }
\markup { \fill-line { \column { \concat { \hspace #3 "4. Ja ſiis tuleb armukene!" } "Rõemſast’ näitan temal ma," "Nende tegu, ja me’ naeram’" "Olem’ rõemſad nõnda ka." } } }
\markup { \fill-line { "" "Dr. M. Weske." } }

\score { \satz \midi { \tempo 4 = 80 } }
