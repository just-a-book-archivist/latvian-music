% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 16. Armastuſe igatſus.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr16.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "16. Armastuſe igatſus." composer = "D. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key f \major \time 2/4 \partial 8 \tempo "Parajaste, tundmiſega." c''8  |  % p026 T1
   f''8 a'8 c''8 f'8  |  % p026 T2
   a'8 g'8 f'8 f'8  |  % p026 T3
  \break  c''8 c''8 d''8 d''8  |  % p026 T4
   c''4  \oneVoice r8 \voiceOne  a'8  |  % p026 T5
   a'8 a'8 a'8 a'8  |  % p026 T6
  \break  d''8. bes'16 g'8 g'8  |  % p027 T1
   g'8 g'8 g'8 g'8  |  % p027 T2
   c''8. a'16 f'8 f'8  |  % p027 T3
  \break  c''8^\< c''8 d''8 e''8\!  |  % p027 T4
   f''4 g''4  |  % p027 T5
   e''8^\p e''8 d''8 e''8  |  % p027 T6
  %{dauer 3/8%} \after 8 \! f''4^\> \oneVoice r8 \voiceOne \bar "|."  % p027 T7
}

tenorZwei = {
  \partial 8 c''8 |  % p026 T1
   c''8 a'8 g'8 f'8 |  % p026 T2
   e'8 e'8 f'8 f'8 |  % p026 T3
   g'8 c''8 c''8 b'8 |  % p026 T4
   c''4  s8  f'8 |  % p026 T5
   a'8 a'8 a'8 a'8 |  % p026 T6
   g'8. g'16 g'8 f'8 |  % p027 T1
   e'8 e'8 e'8 e'8 |  % p027 T2
   f'8. f'16 f'8 f'8 |  % p027 T3
   g'8 g'8 d''8 cis''8 |  % p027 T4
   d''4 b'4 |  % p027 T5
   bes'!8 bes'8 bes'8 bes'8 |  % p027 T6
   a'4 s8  % p027 T7
}

bassEins = {
  \key f \major \time 2/4 \partial 8 c'8  |  % p026 T1
   a8 f8 g8 f8  |  % p026 T2
   c8 c8 a,8 d8  |  % p026 T3
  \break  e8 e8 a8 g16[ f16]  |  % p026 T4
   e4  \oneVoice r8 \voiceOne  f8  |  % p026 T5
   f8 f8 f8 e8  |  % p026 T6
  \break  d8. d16 d8 d8  |  % p027 T1
   c8 d8 c8 c8  |  % p027 T2
   c8. f16 f8 f8  |  % p027 T3
  \break  e8 e8 f8 a8  |  % p027 T4
   a4 f4  |  % p027 T5
   g8 g8 g8 c8  |  % p027 T6
  %{dauer 3/8%} \after 8 \! c4^\> \oneVoice r8 \voiceOne \bar "|."  % p027 T7
}

bassZwei = {
  \partial 8 c'8 |  % p026 T1
   f8 f8 e8 d8 |  % p026 T2
   c8 bes,8 f,8 d8 |  % p026 T3
   c8 a,8 f,8 g,8 |  % p026 T4
   c4  s8  f,8 |  % p026 T5
   f8 e8 d8 c8 |  % p026 T6
   bes,8. bes,16 bes,8 b,8 |  % p027 T1
   c8 d8 c8 bes,8 |  % p027 T2
   a,8. c16 f8 d8 |  % p027 T3
   c8_\< c8 bes,8 a,8\! |  % p027 T4
   d4 \after 8. \! d4_\> |  % p027 T5
   c8_\p c8 c8 c8 |  % p027 T6
   f,4 s8  % p027 T7
}

worte = \lyricmode {
  \set stanza = "1."
  "Su" "i" -- "gat" -- "ſus," "oh" "ro" -- "hi" -- "ke!" "Mull"  % p026 S1
  "nä" -- "rib" "ſü" -- "da" -- "mes." "Kui" "ſi" -- "nu" "pea" -- "le"  % p026 S2
  "mõt" -- "len" "ma" "ja" "ſind" "näen" "pii" -- "naſt" "närt" -- "ſi" -- "ma," "ſiis"  % p027 S1
  "ſee" "mull" "wa" -- "lu" "teeb," "ſiis" "ſee" "mull" "wa" -- "lu" "teeb."  % p027 S2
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Ju ammu igatſeſin ma," } "Mill näha ſaaks ma ſind!" "Sind olen kuulnud ütlema:" "„Ei tema oma ole ma!“" "Ah kuri kõne ſee." " " \concat { \hspace #3 "3. Säh, käſi ſiin, mis annan ſull" } "Nüid uue õnne peal." "Oh taewas anna õnnistuſt" "Ja puhasta me’ armastuſt," "Mis leegib ſüdames." } \hspace #6 \column { \concat { \hspace #3 "4. Ei keegi meid wõi lahuta," } "Ka tuli weſi ſiin." "Surm iſegi on jõuetu" "Meilt õnne riisma rammetu;" "Ei kau mu meeleſt ſa." " " \concat { \hspace #3 "5. Oh tule, tule tuike," } "Mu kallis armuke!" "Ma kannan ſind ſiin ſüdames," "Eks tunnista ſull igatſus," "Mu armastuſeſt ſull." } } } }
\markup { \fill-line { "" "A. L. M." } }

\score { \satz \midi { \tempo 4 = 80 } }
