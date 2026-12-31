% A. Linde (ed.), Lõbus Lõuke. Meeste healtele (Tartu 1881), 29. Laene ladwal.
% Set it with LilyPond 2.24 and the font Charis SIL (SIL, OFL):  lilypond nr29.ly  -> PDF and MIDI.
% Assembled from the page sources checked against the print (source/pNNN.ly) and from the words;
% every measure ends with  % pNNN T<n>  = printed page and measure. Generated: correct the sources.
% The tempo of the MIDI (quarter = 80) is not in the print.
\version "2.24.0"
#(set-global-staff-size 18)
\header { title = "29. Laene ladwal." composer = "J. Zimſe." arranger = "Läti rahwa wiis." tagline = ##f }
\paper {
  #(set-paper-size "a4")
  ragged-bottom = ##t
  print-page-number = ##f
  #(define fonts (set-global-fonts #:roman "Charis SIL" #:factor (/ staff-height pt 20)))
}
tenorEins = {
  \key d \major \time 4/4 \tempo "Rõemſaste, mõnuſaste."  \oneVoice R1 \voiceOne  |  % p046 T1
   a'4 d''8[ e''8] fis''4 d''4  |  % p046 T2
  \break  g''4.-\tweak X-offset #-2 ^\f fis''8 e''4 d''4  |  % p046 T3
   cis''4. b'8 a'4^\fermata \oneVoice r4 \voiceOne |  % p046 T4
   b'4-\tweak X-offset #-2 ^\f fis'8[ b'8] d''4 b'8[ d''8]  |  % p046 T5
  \break  fis''4 fis''4 fis''4 fis'4  |  % p046 T6
   fis''4 d''4 d''4 d''8[ e''8]  |  % p046 T7
   d''4 cis''4 d''4^\fermata \oneVoice r4 \voiceOne \bar "|." |  % p046 T8
}

tenorZwei = {
   s1 |  % p046 T1
   a'4 d''4 d''4 d''4 |  % p046 T2
   d''4. d''8_\> cis''4 \after 8 \! d''4 |  % p046 T3
   \after 16 _\markup { \italic "rit." } a'4 gis'4 a'4 s4 |  % p046 T4
   b'4 fis'8[ b'8] d''4 b'8[ d''8] |  % p046 T5
   fis''4 e''8[ d''8] cis''4 fis'4 |  % p046 T6
   d''4 d''8[ c''8] b'4 bes'4 |  % p046 T7
   a'4 a'4 a'4 s4 |  % p046 T8
}

bassEins = {
  \key d \major \time 4/4  d4 a,8[ d8] fis4 d8[ fis8]  |  % p046 T1
   a4 a4 a4 fis4  |  % p046 T2
  \break  b4 a4 \once \override NoteColumn.force-hshift = #1.1 a4 a4  |  % p046 T3
   a4 e8[ d8] cis4 \oneVoice r4 \voiceOne |  % p046 T4
   b,4 fis,8[ b,8] d4 b,8[ d8]  |  % p046 T5
  \break  fis4 cis'8[ b8] ais4 fis4  |  % p046 T6
   a!4 a4 g4 g4  |  % p046 T7
   fis4 e8[ g8] fis4 \oneVoice r4 \voiceOne \bar "|." |  % p046 T8
}

bassZwei = {
   d4-\tweak X-offset #-2 _\f a,8[ d8] fis4 d8[ fis8] |  % p046 T1
   a4 fis8[ e8] d4 d4 |  % p046 T2
   b4-\tweak X-offset #-2 _\f a4 \once \override NoteColumn.force-hshift = #0 g4_\> \after 8 \! fis4 |  % p046 T3
   \after 16 _\markup { \italic "rit." } e4 <e, e>4 a,4_\fermata s4 |  % p046 T4
   b,4-\tweak X-offset #-2 _\f fis,8[ b,8] d4 b,8[ d8] |  % p046 T5
   fis4 fis4 fis4 fis4 |  % p046 T6
   d4 fis4 g4 g,4 |  % p046 T7
   a,4 a,4 d4_\fermata s4 |  % p046 T8
}

worteBass = \lyricmode {
  \set stanza = "1."
  "Sõu" -- "a" "jõu" -- "a"  % p046 S1
}
worte = \lyricmode {
  "lae" -- "wu" -- "ke" -- "ne"  % p046 S1
  "ſen" -- "na" "kau" -- "ni" "kal" -- "da" -- "le!" "Lõi" -- "ka" "lä" -- "bi"  % p046 S2
  "lae" -- "ne" "lad" -- "wa!" "Ju" -- "ba" "pil" -- "gub" "pii" -- "ri" -- "ke."  % p046 S3
}
satz = \new ChoirStaff <<
  \new Staff << \clef treble \mergeDifferentlyDottedOn
    \new Voice = "tenorEins" { \voiceOne \autoBeamOff \dynamicUp \tenorEins }
    \new Voice = "tenorZwei" { \voiceTwo \autoBeamOff \dynamicDown \tenorZwei }
  >>
  \new Lyrics = "text" \lyricsto "tenorEins" { \worte }
  \new Staff << \clef bass \mergeDifferentlyDottedOn
    \new Voice = "bassEins" { \voiceOne \autoBeamOff \dynamicUp \bassEins }
    \new Voice = "bassZwei" { \voiceTwo \autoBeamOff \dynamicDown \bassZwei }
  >>
  \context Lyrics = "text" \lyricsto "bassEins" { \worteBass }
>>
\score { \satz \layout { } }
\markup { \vspace #1 }
\markup { \fill-line { \line { \column { \concat { \hspace #3 "2. Oh kui olen rõemu rajal," } "Igatſuſe iſtmetel," "Siis mu õnne hõiskamine" "Kõlab kõrgel ülewel." " " \concat { \hspace #3 "3. Tõuka, tõuka tuulekene" } "Laewa masti ladwakeſt!" "Uika randa huulekene," "Lakſutawa laenedeſt!" } \hspace #6 \column { \concat { \hspace #3 "4. Maarja maa! mu ſilmis ſinad," } "Waate wiirul walendad." "Rõemuſt rikas rinnakene" "Peagi ſa ſenna ſaad." " " \concat { \hspace #3 "5. Sõua jõua laewukene," } "Senna kalli kaldale!" "Lõhu läbi laene ladwa," "Juba paistab piirike." } } } }
\markup { \fill-line { "" "Piirikiwi." } }

\score { \satz \midi { \tempo 4 = 80 } }
