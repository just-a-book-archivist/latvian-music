% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 28. Rahukoht.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr28.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "28. Rahukoht." composer = "J. Zimſe." arranger = "Sakſa rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key c \major \time 3/4 \tempo "Parajaste." \partial 8 g'8-\tweak X-offset #-3 ^\mf  |  % p044 T1
   c''8. d''16 e''4( d''8) c''8  |  % p044 T2
   b'8. d''16 d''4  \oneVoice r8 \voiceOne  g'8  |  % p044 T3
  \break  c''8. e''16 g''4. f''8  |  % p044 T4
   f''8[ e''8] e''4  \oneVoice r8 \voiceOne  c''8-\tweak X-offset #-2 ^\f  |  % p044 T5
   f''8. f''16 f''4. d''8  |  % p044 T6
  \break  e''8. e''16 e''4( d''8) c''8  |  % p044 T7
   b'8. d''16 g''4. b'8  |  % p044 T8
   d''8[ c''8] c''4  \oneVoice r8 \voiceOne  c''8  |  % p044 T9
  \break  f''8.-\tweak X-offset #-3 ^\ff f''16 f''4. d''8  |  % p045 T1
   e''8. e''16 e''4( d''8) c''8  |  % p045 T2
  \break  b'8. d''16 g''4. b'8  |  % p045 T3
  %{dauer 5/8%} d''8.[ c''16] c''4 \oneVoice r8 \voiceOne \bar "|."  % p045 T4
}

tenorZwei = {
  \partial 8 g'8 |  % p044 T1
   c''8. b'16 c''4. c''8 |  % p044 T2
   b'8. b'16 b'4  s8  g'8 |  % p044 T3
   g'8. c''16 d''4. b'8 |  % p044 T4
   d''8[ c''8] c''4  s8  c''8 |  % p044 T5
   c''8. c''16 d''4. d''8 |  % p044 T6
   b'8. b'16 c''4( b'8) a'8 |  % p044 T7
   g'8. b'16 b'4. g'8 |  % p044 T8
   g'4 g'4  s8  c''8 |  % p044 T9
   d''8. d''16 d''4. d''8 |  % p045 T1
   c''8. c''16 c''4~ c''8 c''8 |  % p045 T2
   b'8. b'16 b'4. g'8 |  % p045 T3
   g'4 g'4 s8  % p045 T4
}

bassEins = {
  \key c \major \time 3/4 \partial 8 g8  |  % p044 T1
   g8. g16 g4( f8) e8  |  % p044 T2
   d8. g16 g4  \oneVoice r8 \voiceOne  g8  |  % p044 T3
  \break  g8. g16 g4. g8  |  % p044 T4
   g4 g4  \oneVoice r8 \voiceOne  c'8  |  % p044 T5
   a8. a16 a4. a8  |  % p044 T6
  \break  gis8. gis16 a8[ g!8 fis8] fis8  |  % p044 T7
   g8. g16 g4. d8  |  % p044 T8
   f8[ e8] e4  \oneVoice r8 \voiceOne  c'8  |  % p044 T9
  \break  b8.-\tweak X-offset #-3 ^\ff b16 b4. b8  |  % p045 T1
   g8. g16 g4( f8) e8  |  % p045 T2
  \break  g8. g16 g4. \once \override NoteColumn.force-hshift = #0 f8  |  % p045 T3
  %{dauer 5/8%} f8.[ e16] e4 \oneVoice r8 \voiceOne \bar "|."  % p045 T4
}

bassZwei = {
  \partial 8 g8-\tweak X-offset #-3 _\mf |  % p044 T1
   e8. d16 c4. c8 |  % p044 T2
   g,8. g,16 g,4  s8  f8 |  % p044 T3
   e8. c16 b,4. g,8 |  % p044 T4
   c4 c4  s8  c'8-\tweak X-offset #-2 _\f |  % p044 T5
   f8. f16 d4. f8 |  % p044 T6
   e8. e16 a4( d8) d8 |  % p044 T7
   g8. g16 g,4. g,8 |  % p044 T8
   c4 c4  s8  c'8 |  % p044 T9
   g8. g16 g4. g8 |  % p045 T1
   c8. c16 c4. c8 |  % p045 T2
   g,8. g,16 g4. \once \override NoteColumn.force-hshift = #0.9 g8 |  % p045 T3
   c4 c4 s8  % p045 T4
}

worte = \lyricmode {
  \set stanza = "1."
  "Oh" "met" -- "ſa" -- "ke," "ſa" "ra" -- "hu" -- "koht," "kus"  % p044 S1
  "päik" -- "ſe" "pais" -- "tel" "wi" -- "lu." "Siin" "ka" -- "ub" "ä" -- "ra"  % p044 S2
  "hä" -- "da" "oht," "ſeſt" "ſilm" "näeb" "üks" -- "nes" "i" -- "lu:" "Lill"  % p044 S3
  "ſä" -- "rab" "o" -- "mas" "eh" -- "te" -- "des," "ja"  % p045 S1
  "lin" -- "nud" "laul" -- "wad" "leh" -- "tes."  % p045 S2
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
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Sa oled rahul waene rind!" } "Miks kurnab kurptus hinge?" "Eks waata, kas ſiin ükski lind" "Küll kardab tuult, mis winge?" "Kõik mets ſiin kõlab lauludeſt" "Ja ime kena luguſt." } \hspace #6 \column { \concat { \hspace #3 "3. Waat mõttid üsna uueks loob," } "Mis peſitaſid pähä." "See ſüdamesſe rahu toob," "Mis kuulda ja mis näha." "Seſt metſake on rahukoht," "Kus kaub ära häda." } } } }
\markup { \fill-line { "" "J. E." } }

\score { \satz \midi { \tempo 4 = 80 } }
