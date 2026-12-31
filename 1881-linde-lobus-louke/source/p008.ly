% Printed page 8: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 3
% kopf T1: \key c \major \time 3/4

oben = {
  \tempo "Andante." << { e''4.^\f c''8 f''8 e''8 } \\ { c''4. c''8 c''8 c''8 } >> |  % T1 S1
  << { d''8 c''8 b'4 g'4 } \\ { a'8 a'8 b'4 g'4 } >> |  % T2 S1
  << { d''4. d''8 g''8 f''8 } \\ { b'4. b'8 c''8 b'8 } >> |  % T3 S1
  << { e''8[^\> d''8] c''8[ b'8] \after 8. \! a'4^\fermata } \\ { c''8[ b'8] a'8[ gis'8] a'4 } >> |  % T4 S2
  << { c''4.^\p c''8 b'8 b'8 } \\ { fis'4( g'8) a'8 g'8 g'8 } >> |  % T5 S2
  << { c''8 a'8 g'4 e'4 } \\ { g'8 a'8 g'4 e'4 } >> |  % T6 S3
  << { c''4.-\tweak X-offset #-2 ^\f -\tweak X-offset #0.8 ^\markup { \italic "rit." } e''8 g''8 f''8 } \\ { c''4. c''8 d''8 d''8 } >> |  % T7 S3
  << { a'8^\> b'8 \after 8. \! c''4 } \\ { a'8 g'8 g'4 } >> r4 \bar "|." |  % T8 S3
}

unten = {
  << { g4. g8 a8 g8 } \\ { c4._\f e8 a8 g8 } >> |  % T1 S1
  << { f8 fis8 g4 g4 } \\ { f8 fis8 g4 g4 } >> |  % T2 S1
  << { g4. g8 g8 g8 } \\ { g4. f8 e8 d8 } >> |  % T3 S1
  << { g8[ f8] e8[ d8] c4 } \\ { c8[_\> d8] e4 \after 8. \! a,4_\fermata } >> |  % T4 S2
  << { d4( e8) fis8 g8 f8 } \\ { d4(_\p e8) fis8 g8 f8 } >> |  % T5 S2
  << { e8 f8 e4 c4 } \\ { e8 f8 c4 c4 } >> |  % T6 S3
  << { a4. a8 a8 a8 } \\ { a,4.-\tweak X-offset #-2 _\f -\tweak X-offset #0.8 _\markup { \italic "rit." } a,8 d8 d8 } >> |  % T7 S3
  << { f8 f8 e4 } \\ { g,8_\> g,8 \after 8. \! c4 } >> r4 \bar "|." |  % T8 S3
}
