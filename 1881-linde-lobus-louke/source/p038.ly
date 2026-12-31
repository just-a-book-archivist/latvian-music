% Printed page 38: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 24
% kopf T1: \key g \major \time 2/4

solo = {
  \tempo "Pitkalt, tundmiſega." r4 r8 d''8 |  % T1 S1
  d''8[ e''8] c''8[ d''8] |  % T2 S1
  b'4 b'4 |  % T3 S1
  b'8[ c''8] a'8[ b'8] |  % T4 S1
  g'4 r8 d''8 |  % T5 S2
  g''4 fis''4 |  % T6 S2
  e''8[ d''8] c''8[ b'8] |  % T7 S2
  d''4. b'8 |  % T8 S2
}

oben = {
  b'2 |  % T1 S1
  c''4 a'4 |  % T2 S1
  g'4 a'4 |  % T3 S1
  g'4 fis'4 |  % T4 S1
  g'4 a'4 |  % T5 S2
  d''2 |  % T6 S2
  c''4 g'4 |  % T7 S2
  fis'8[ g'8] a'8[ g'8] |  % T8 S2
}

unten = {
  << { d2^\markup { "Ümiſewa healtega." } } \\ { g,2 } >> |  % T1 S1
  << { fis4 fis4 } \\ { a,4 d4 } >> |  % T2 S1
  << { d4 dis4 } \\ { g,4 b,4 } >> |  % T3 S1
  << { e4 dis4 } \\ { e4 b,4 } >> |  % T4 S1
  << { e4 fis4 } \\ { e4 c4 } >> |  % T5 S2
  << { g2 } \\ { b,2 } >> |  % T6 S2
  << { g2 } \\ { c4 e4 } >> |  % T7 S2
  << { \once \override NoteColumn.force-hshift = #0 d8[ e8] fis8[ g8] } \\ { \once \override NoteColumn.force-hshift = #1.0 d2 } >> |  % T8 S2
}
