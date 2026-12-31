% Printed page 17: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 9
% kopf T1: \key c \major \time 4/4

oben = {
  \tempo "Andante." << { c''4.^\p c''8 c''4 \after 8. \! c''4^\< } \\ { g'4. g'8 a'4 g'4 } >> |  % T1 S1
  << { g'4. g'8 g'4 b'4 } \\ { f'4. f'8 e'4 f'4 } >> |  % T2 S1
  << { c''4 c''4 c''4 e''4 } \\ { g'4 bes'4 a'4 c''4 } >> |  % T3 S1
  << { f''4.^\f f''8 f''4^\fermata } \\ { d''4. c''8 b'4 } >> r4 |  % T4 S2
  << { e''4^.^\pp e''4^. e''4^. e''4^. } \\ { c''4 c''4 d''4 c''4 } >> |  % T5 S2
  << { d''4.^\mf d''8 d''4 d''4 } \\ { c''4. c''8 b'4 b'4 } >> |  % T6 S2
  << { g''4^\f f''4 e''4. d''8 } \\ { c''4 a'8[ b'8] c''4. a'8 } >> |  % T7 S3
  << { c''4-\tweak X-offset #-4 ^\markup { \italic "rit." } ^\> \after 8. \! b'4 c''4^\fermata } \\ { g'4 g'4 g'4 } >> r4 \bar "|." |  % T8 S3
}

unten = {
  << { e4. e8 f4 e4 } \\ { c4._\p c8 c4 \after 8. \! c4_\< } >> |  % T1 S1
  << { d4. d8 c4 d4 } \\ { b,4. b,8 c4 d4 } >> |  % T2 S1
  << { e4 g4 f4 g4 } \\ { e4 g4 f4 c4 } >> |  % T3 S1
  << { b4. a8 g4 } \\ { g4._\f g8 g,4_\fermata } >> r4 |  % T4 S2
  << { g4 g4 gis4 a4 } \\ { c4_._\pp c4_. b,4_. a,4_. } >> |  % T5 S2
  << { a4. a8 g4 g4 } \\ { f4._\mf fis8 g4 f4 } >> |  % T6 S2
  << { g4 g4 g4. f8 } \\ { e4_\f d4 c4. f,8 } >> |  % T7 S3
  << { e4 d8[ f8] e4 } \\ { g,4-\tweak X-offset #-4 _\markup { \italic "rit." } _\> \after 8. \! g,4 c4_\fermata } >> r4 \bar "|." |  % T8 S3
}
