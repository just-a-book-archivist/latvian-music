% Printed page 12: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key c \major \time 4/4

oben = {
  << { b'4 a'4 g'8[ fis'!8] e'4 } \\ { fis'4 fis'4 g'8[ fis'!8] e'4 } >> |  % T1 S1
  << { a'4^\< b'4 c''4 d''4 } \\ { a'4 b'4 c''4 c''4 } >> |  % T2 S1
  << { e''4 e''4^\f a'4^\fermata } \\ { c''4 b'4 a'4 } >> r4 \bar "|." |  % T3 S1
}

unten = {
  << { dis4 dis4 e4 e4 } \\ { b,4 b,4 e4 e4 } >> |  % T1 S1
  << { a4 a4 a4 a4 } \\ { a4_\< a4 f!4 f4 } >> |  % T2 S1
  << { a4 gis4^\f a4 } \\ { \after 8 \! e4 <e, e>4 <a, a>4_\fermata } >> r4 \bar "|." |  % T3 S1
}
