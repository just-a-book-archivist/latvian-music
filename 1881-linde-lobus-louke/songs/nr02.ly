% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 2. Karjapoiſs.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr02.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "2. Karjapoiſs." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key c \major \time 2/4 \tempo "Rõemſaste." g''8^\f e''8 g''8 e''8  |  % p006 T4
   d''8 e''16[ d''16] c''8 c''8  |  % p006 T5
   f''8 f''8 e''8 e''8  |  % p006 T6
  \break  d''8 d''8 g''4  |  % p007 T1
   c''8^\p c''8 b'8 g'8  |  % p007 T2
   c''8 e''8 d''8 g''16[ f''16]  |  % p007 T3
  \break  e''8 e''8 d''8 d''8  |  % p007 T4
   c''8 c''8 c''4 \bar "|." |  % p007 T5
}

tenorZwei = {
   e''8 c''8 e''8 c''8 |  % p006 T4
   b'8 b'8 c''8 c''8 |  % p006 T5
   c''8 b'8 c''8 c''8 |  % p006 T6
   b'8 b'8 b'4 |  % p007 T1
   a'8 a'8 g'8 g'8 |  % p007 T2
   g'8 c''8 b'8 b'8 |  % p007 T3
   c''8 c''8 b'8 b'8 |  % p007 T4
   g'8 g'8 g'4 |  % p007 T5
}

bassEins = {
  \key c \major \time 2/4  c'8 g8 c'8 g8  |  % p006 T4
   g8 g8 g8 g8  |  % p006 T5
   a8 g8 g8 g8  |  % p006 T6
  \break  g8 g8 g4  |  % p007 T1
   e8 e8 e16[ f16] e16[ d16]  |  % p007 T2
   e8 g8 g8 g8  |  % p007 T3
  \break  g8 g8 g8 f8  |  % p007 T4
   f8 e16[ d16] e4 \bar "|." |  % p007 T5
}

bassZwei = {
   c8_\f c8 c8 c8 |  % p006 T4
   g8 g16[ f16] e8 e8 |  % p006 T5
   d8 d8 c16[ d16] e16[ c16] |  % p006 T6
   g8 d16[ b,16] g,4 |  % p007 T1
   a,16_\p[ b,16] c16[ a,16] e16[ f16] e16[ d16] |  % p007 T2
   c8 c8 g8 g,8 |  % p007 T3
   c16[ d16] e16[ c16] g8 g,8 |  % p007 T4
   c8 c8 c4 |  % p007 T5
}

worte = \lyricmode {
  \set stanza = "1."
  "Ke" -- "na" "ke" -- "ſa" -- "nur" -- "me" "kes" -- "kel" "kõn" -- "nib" "kar" -- "ja" --  % p006 S2
  "poi" -- "ſi" -- "ke," "kõn" -- "nib" "lam" -- "ba" -- "kar" -- "ja" "üm" -- "ber"  % p007 S1
  "hoi" -- "ab" "lam" -- "baid" "hool" -- "ſas" -- "te."  % p007 S2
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Rahul lambad rohtu maitswad," } "Talled kõrwal tantſiwad," "Linnud ümberkeeru laulwad," "Lilled läigitawad maad." " " \concat { \hspace #3 "3. Lõõu hõiskab õite õhul" } "Keerutelles kõrgele;" "Lõõu lõõrituſe ſekka" "Kõlab ka nüid karjane." " " \concat { \hspace #3 "4. Tuule tuhik hakkab tõusma," } "Pilwed pakſuks paiſuma," "Ikka ligimalle lendwad" "Wihm ju walab wälguga." " " \concat { \hspace #3 "5. Karjapoiſs ei enam hõiska," } "Lõõuke ei laulagi," "Lambakari kogub kokku," "Talled jääwad waguſi." } \hspace #6 \column { \concat { \hspace #3 "6. Karjapoiſs, nii aja tuuled," } "Aja tormid tulewad," "Ära rõemu, ära nooruſt" "Wiledaste wiiwad nad." " " \concat { \hspace #3 "7. Pikſe tümin kõmab kaugel," } "Sadu ſõitnud kaugele;" "Päike paistab wihma tilku" "Rohu ladwul lahkeste." " " \concat { \hspace #3 "8. Laiali lääb lambakari," } "Jälle laulab lõõuke;" "Kõik nüid koſub kaunimine," "Jälle hõiskab karjane." " " \concat { \hspace #3 "9. Hõiska, hella poiſikene," } "Kaſu põlwel kaſinal!" "Mõni kurbdus, mõni mure" "Tuleb põlwel tulewal." } } } }
\markup { \fill-line { "" "Dr. M. Weske." } }

\score { \satz \midi { \tempo 4 = 80 } }
