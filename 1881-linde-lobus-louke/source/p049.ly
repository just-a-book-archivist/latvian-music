% Printed page 49: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 31
% kopf T1: \key g \major \time 4/4

oben = {
  \tempo "Naljalikult." << { g'4 d''4 d''4 d''8 d''8 } \\ { g'4 b'4 b'4 b'8 b'8 } >> |  % T1 S1
  << { e''8 d''8 c''8 b'8 a'2 } \\ { c''8 b'8 a'8 g'8 d'2 } >> |  % T2 S1
  << { d''8 c''8 b'8 a'8 g'2 } \\ { b'8 a'8 g'8 fis'8 e'2 } >> |  % T3 S2
  << { a'8 g'8 fis'8 e'8 d'2 } \\ { e'8 e'8 d'8 cis'8 d'2 } >> |  % T4 S2
  << { g'4 d''4 d''4 d''8 d''8 } \\ { g'4 b'4 b'4 b'8 b'8 } >> |  % T5 S3
  << { e''8 d''8 c''8 b'8 a'2 } \\ { c''8 b'8 a'8 g'8 d'2 } >> |  % T6 S3
}

unten = {
  << { g4 g4 g4 g8 g8 } \\ { g4 g4 g4 g8 g8 } >> |  % T1 S1
  << { g8 g8 g8 g8 fis2 } \\ { c8 c8 c8 c8 d2 } >> |  % T2 S1
  << { g8 g8 d8 d8 e2 } \\ { b,8 c8 d8 d8 e2 } >> |  % T3 S2
  << { cis8 cis8 d8 e8 \once \override NoteColumn.force-hshift = #0 d2 } \\ { a,8 a,8 a,8 a,8 \once \override NoteColumn.force-hshift = #1 d8[ c8^( b,8 a,8)] } >> |  % T4 S2
  << { g4 g4 g4 g8 g8 } \\ { g,4 g,4 g4 g8 g8 } >> |  % T5 S3
  << { g8 g8 g8 g8 fis2 } \\ { c8 c8 c8 c8 d2 } >> |  % T6 S3
}
