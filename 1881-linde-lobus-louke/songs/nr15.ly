% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 15. Huule ja ſüdame nöelamine.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr15.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "15. Huule ja ſüdame nöelamine." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key ees \major \time 2/4 \tempo "Andante." ees''4^\p f''4^\markup { \italic "Solo." }  |  % p025 T1
   ees''4 bes'4  |  % p025 T2
   ees''4 d''8[ c''8]  |  % p025 T3
   bes'8[ aes'8] g'4  |  % p025 T4
   ees''4 f''4  |  % p025 T5
  \break  g''4 ees''4  |  % p025 T6
   aes''4 aes''4  |  % p025 T7
   aes''4 ~ aes''4^\fermata  |  % p025 T8
   g''8^\f^\markup { \italic "Tutti" } g''8 f''8 f''8  |  % p025 T9
  \break  ees''8 ees''8 d''8 d''8  |  % p025 T10
   c''8 f''8 ees''8 d''8  |  % p025 T11
   ees''8 ees''8 ees''4^\fermata \bar "|." |  % p025 T12
}

tenorZwei = {
   bes'4 bes'4 |  % p025 T1
   bes'4 bes'4 |  % p025 T2
   c''4 bes'8[ aes'8] |  % p025 T3
   g'8[ f'8] ees'4 |  % p025 T4
   c''4 d''4 |  % p025 T5
   ees''4 ees''4 |  % p025 T6
   ees''4 ees''4 |  % p025 T7
   ees''4( d''4) |  % p025 T8
   ees''8 ees''8 d''8 d''8 |  % p025 T9
   c''8 c''8 b'8 b'8 |  % p025 T10
   c''8 c''8 bes'!8 bes'8 |  % p025 T11
   bes'8 c''8 bes'4 |  % p025 T12
}

bassEins = {
  \key ees \major \time 2/4  g4 aes4  |  % p025 T1
   g4 g4  |  % p025 T2
   aes4 ees4  |  % p025 T3
   d4 ees4  |  % p025 T4
   g4 bes4  |  % p025 T5
  \break  bes4 bes4  |  % p025 T6
   c'4 ces'4  |  % p025 T7
   bes4 ~ bes4  |  % p025 T8
   bes8 bes8 bes8 bes8  |  % p025 T9
  \break  g8 g8 g8 g8  |  % p025 T10
   ees8 aes8 g8 f8  |  % p025 T11
   g8 aes8 g4 \bar "|." |  % p025 T12
}

bassZwei = {
   ees4_\p d4_\markup { \italic "Solo." } |  % p025 T1
   ees4 ees4 |  % p025 T2
   aes,4 aes,4 |  % p025 T3
   bes,4 ees4 |  % p025 T4
   c4 bes,4 |  % p025 T5
   ees4 g4 |  % p025 T6
   c'4 ces'4 |  % p025 T7
   bes4( bes,4)_\fermata |  % p025 T8
   ees16[-\tweak X-offset #-2 _\f -\tweak X-offset #0.8 _\markup { \italic "Tutti" } f16] g16[ aes16] bes8 bes,8 |  % p025 T9
   c16[ d16] ees16[ f16] g8 g,8 |  % p025 T10
   aes,8 aes,8 bes,8 bes,8 |  % p025 T11
   ees8 ees8 ees4_\fermata |  % p025 T12
}

worte = \lyricmode {
  \set stanza = "1."
  "Su" -- "we" "öh" -- "tu" "e" -- "ha" "a" -- "jal," "kui" "weel"  % p025 S1
  "ſää" -- "ſed" "ſu" -- "ru" -- "ſid" "ra" -- "hu" "o" -- "li"  % p025 S2
  "lin" -- "de" "ſaa" -- "jal," "kas" -- "te" "kat" -- "tis" "mu" -- "ru" -- "ſid."  % p025 S3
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Kõndiſin ma kenat rada," } "Mille ääred õiſi täis;" "Neiu nägu awaldada." "Wõttis ühe rooſi õis." " " \concat { \hspace #3 "3. Mina aſtſin rooſi ette," } "Õrnaſt armuſt ſunnitud;" "Ja ſiis wõtſin rooſi kätte," "Suiſa andſin rooſil ſuud." " " \concat { \hspace #3 "4. Aga meſilane õel," } "Uinus rooſi lehe all;" "Warſi tema walus nõel" "Seiſis huules ſügawal." } \hspace #6 \column { \concat { \hspace #3 "5. Kesſe teab kas meſilane" } "Head wõi ſanti ſõna tõi?" "Meſilane, tigedane," "Otſata ta ohtu lõi." " " \concat { \hspace #3 "6. Ei weel terwed olnud huuled" } "Nõelamiſe haiguſeſt," "Sõnumid ju tõiwad tuuled" "Neiu armu leiguſeſt." " " \concat { \hspace #3 "7. Siis ep paistetas mu ſüda" } "Hullem huule nõeluſeſt;" "Närtſima lõi elu ida" "Inimeste õeluſeſt." } } } }
\markup { \fill-line { "" "Dr. M. Weske." } }

\score { \satz \midi { \tempo 4 = 80 } }
