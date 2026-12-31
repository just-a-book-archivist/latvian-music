% Printed page 33: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key g \major \time 6/8

oben = {
  << { a'4 c''8 \after 8 ^\< e''4 \after 16 \! d''8 } \\ { d'4 a'8 c''4 b'8 } >> |  % T1 S1
  << { d''4^\> b'8\! g'4 g''8 } \\ { b'4 g'8 g'4 d''8 } >> |  % T2 S1
  << { g''4^\mf g''8 a''4 g''8 } \\ { \after 8 _\< d''4 d''8 d''4 \after 16 \! d''8 } >> |  % T3 S1
  << { g''4^\> e''8 d''4 c''8\! } \\ { c''4 c''8 b'4 a'8 } >> |  % T4 S2
  << { b'4 b'8 e''4 d''8 } \\ { g'4 g'8 g'4 g'8 } >> |  % T5 S2
  %{dauer 5/8%} << { c''4 a'8 g'4 } \\ { g'4 fis'8 g'4 } >> \bar "|." |  % T6 S2
}

unten = {
  R2. |  % T1 S1
  r4 r8 r4 << { b8 } \\ { g8 } >> |  % T2 S1
  << { b4 b8 b4 b8 } \\ { \after 8 _\< f4_\mf f8 f4 \after 16 \! f8 } >> |  % T3 S1
  << { g4 g8 g4 fis8 } \\ { e4_\> c8 d4 dis8\! } >> |  % T4 S2
  << { g4 g8 g4 g8 } \\ { e4 d!8 c4 b,8 } >> |  % T5 S2
  %{dauer 5/8%} << { e4 \once \override NoteColumn.force-hshift = #0 c8 b,4 } \\ { a,4 \once \override NoteColumn.force-hshift = #0.9 d8 g,4 } >> \bar "|." |  % T6 S2
}
