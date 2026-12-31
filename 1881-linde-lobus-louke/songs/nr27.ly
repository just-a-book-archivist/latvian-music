% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 27. Löbus laulmiſe koht.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr27.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "27. Löbus laulmiſe koht." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key c \major \time 4/4 \tempo "Rõemſaste, ruttades." g'4^. fis'8[^. a'8] g'4^. g'4^.  |  % p042 T4
   c''4 d''4 d''4 \oneVoice r4 \voiceOne |  % p042 T5
  \break  e''4.-\tweak X-offset #-2 ^\f d''8 c''4 b'4  |  % p043 T1
   a'4 gis'4 a'4 \oneVoice r4 \voiceOne |  % p043 T2
   c''4^.-\tweak X-offset #-3 ^\mf b'8[^. d''8] c''4^. c''4^.  |  % p043 T3
  \break  f''4 f''4 e''4 \oneVoice r4 \voiceOne |  % p043 T4
   c''4 e''4 f''4 f''4  |  % p043 T5
   e''4 d''4 c''4 \oneVoice r4 \voiceOne \bar "|." |  % p043 T6
}

tenorZwei = {
   e'4-\tweak X-offset #-3 _\mf dis'4 e'4 g'4 |  % p042 T4
   c''4 c''4 b'4 s4 |  % p042 T5
   e''4. d''8 c''4 b'4 |  % p043 T1
   a'4 gis'4 a'4 s4 |  % p043 T2
   a'4 gis'4 a'4 c''4 |  % p043 T3
   c''4 b'4 c''4 s4 |  % p043 T4
   c''4 c''4 c''4 c''4 |  % p043 T5
   c''4 b'4 c''4 s4 |  % p043 T6
}

bassEins = {
  \key c \major \time 4/4  c4 c4 c4 d!4  |  % p042 T4
   e4 fis4 g4 \oneVoice r4 \voiceOne |  % p042 T5
  \break  e4. d8 c4 b,4  |  % p043 T1
   a,4 gis,4 a,4 \oneVoice r4 \voiceOne |  % p043 T2
   f4 f4 f4 g!4  |  % p043 T3
  \break  a4 g4 g4 \oneVoice r4 \voiceOne |  % p043 T4
   c'4 bes4 a4 aes4  |  % p043 T5
   g4 g8[ f8] e4 \oneVoice r4 \voiceOne \bar "|." |  % p043 T6
}

bassZwei = {
   c4_.-\tweak X-offset #-3 _\mf c4_. c4_. b,4 |  % p042 T4
   a,4 a,4 g,4 s4 |  % p042 T5
   e4.-\tweak X-offset #-2 _\f d8 c4 b,4 |  % p043 T1
   a,4 gis,4 a,4 s4 |  % p043 T2
   f4_.-\tweak X-offset #-3 _\mf f4_. f4_. e4_. |  % p043 T3
   d4 d4 c4 s4 |  % p043 T4
   c'4 bes4 a4 aes4 |  % p043 T5
   g4 g,4 c4 s4 |  % p043 T6
}

worte = \lyricmode {
  \set stanza = "1."
  "Lil" -- "led" "õits" -- "wad" "aa" -- "ſa" "peal,"  % p042 S2
  "kõr" -- "geſt" "kõ" -- "lab" "lau" -- "lu" "heal." "Öö" -- "pitk," "lõ" -- "u"  % p043 S1
  "ku" -- "ku" -- "lind" "kuts" -- "wad" "laan" -- "de" "laul" -- "ma" "mind."  % p043 S2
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Rõemuga ma ruttan ſiis," } "Suus on lõbus laulu wiis." "Lehwitades lehtega" "Tahan lauljaid tereta." " " \concat { \hspace #3 "3. Tere! Ööpitk, lõuke," } "Kes te’ iſtnud ilule." "Tere kuulus kukulind," "Pitgi ſilmi ootſin ſind." } \hspace #6 \column { \concat { \hspace #3 "4. Laulge, laulge lõbuſaſt!" } "Teie laul on ülewaſt." "Lõu lenda kõrgele," "Tänu laula Loojale." " " \concat { \hspace #3 "5. Kuule kulla kukulind," } "Ütle, ööpitk, palun ſind." "Kuhu pian istuma," "Et wõin lahkeſt laulda ka? —" } } } }
\markup { \vspace #0.5 }
\markup { \fill-line { \column { \concat { \hspace #3 "6. Nii! ſiin kõrge kiwi peal" } "Laskem leiku, et me’ heal" "Kostab üle mere, maa" "Üle pikſe pilwe ra’a." } } }
\markup { \fill-line { "" "Piirikiwi." } }

\score { \satz \midi { \tempo 4 = 80 } }
