% Printed page 22: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 13
% kopf T1: \key g \major \time 3/4

oben = {
  \partial 4 \tempo "Parajaste." << { d''8^\mf d''8 } \\ { b'8 b'8 } >> |  % T1 S1
  << { e''4 d''4 a'8 a'8 } \\ { c''4 b'4 a'8 g'8 } >> |  % T2 S1
  << { c''4 b'4 g'8 g'8 } \\ { fis'4 g'4 g'8 f'8 } >> |  % T3 S1
  << { b'4 a'4 e'8 fis'8 } \\ { e'4 e'4 e'8 d'8 } >> |  % T4 S2
  << { g'4 } \\ { d'4 } >> r4 << { d''8^\f d''8 } \\ { b'8 c''8 } >> |  % T5 S2
  << { g''4 fis''4 d''8 d''8 } \\ { d''4 d''4 g'8 b'8 } >> |  % T6 S2
}

unten = {
  \partial 4 << { g8 g8 } \\ { g8_\mf g8 } >> |  % T1 S1
  << { fis4 g4 fis8 e8 } \\ { fis4 g4 fis8 e8 } >> |  % T2 S1
  << { dis4 e4 e8 d8 } \\ { dis4 e4 e8 d8 } >> |  % T3 S1
  << { c4 c4 c8 \once \override NoteColumn.force-hshift = #1.1 c8 } \\ { c4 c4 a,8 \once \override NoteColumn.force-hshift = #0 d8 } >> |  % T4 S2
  << { b,4 } \\ { g,4 } >> r4 << { g8 a8 } \\ { g8_\f g8 } >> |  % T5 S2
  << { b4 a4 g8 g8 } \\ { g4 d4 b,8 g,8 } >> |  % T6 S2
}
