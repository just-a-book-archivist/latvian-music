% Printed page 50: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key g \major \time 4/4
% lied T7: 32
% kopf T7: \key c \major \time 3/4

oben = {
  << { d''8 c''8 b'8 a'8 g'2 } \\ { b'8 a'8 g'8 fis'8 e'2 } >> |  % T1 S1
  << { a'8 g'8 fis'8 e'8 d'4( e'8[ fis'8]) } \\ { e'8 e'8 d'8 cis'8 d'4 e'8[( fis'8]) } >> |  % T2 S1
  << { g'4 d''8 d''8 d''4 d''8 d''8 } \\ { g'4 b'8 b'8 b'4 b'8 b'8 } >> |  % T3 S2
  << { e''2 d''2 } \\ { c''2 b'2 } >> |  % T4 S2
  << { c''2 b'2 } \\ { a'2 g'2 } >> |  % T5 S2
  << { a'2 g'2 } \\ { g'4( fis'4) g'2 } >> \bar "|." |  % T6 S2
  << { c''8. g'16 a'4 d''4 } \\ { g'8. g'16 a'4 a'4 } >> |  % T7 S3
  << { c''8. c''16 b'4 b'4 } \\ { g'8. g'16 g'4 g'4 } >> |  % T8 S3
  << { a'8. b'16 c''4 f''4 } \\ { a'8. g'16 g'4 d''4 } >> |  % T9 S3
}

unten = {
  << { g8 g8 d8 d8 e2 } \\ { b,8 c8 d8 d8 e2 } >> |  % T1 S1
  << { cis8 cis8 d8 e8 d2 } \\ { a,8 a,8 a,8 a,8 d2 } >> |  % T2 S1
  << { g4 g8 g8 g4 g8 g8 } \\ { g4 g8 g8 g4 g8 g8 } >> |  % T3 S2
  << { g2 g2 } \\ { c2 g,2 } >> |  % T4 S2
  << { e2 d2 } \\ { a,2 b,2 } >> |  % T5 S2
  << { e4( d4) g2 } \\ { c4( d4) g,2 } >> \bar "|." |  % T6 S2
  << { e8. e16 f4 f4 } \\ { c8. e16 f4 f,4 } >> |  % T7 S3
  << { e8. e16 d4 d4 } \\ { g,8. g,16 g,4 g,4 } >> |  % T8 S3
  << { f8. f16 g4 a4 } \\ { f8. f16 e4 d4 } >> |  % T9 S3
}
