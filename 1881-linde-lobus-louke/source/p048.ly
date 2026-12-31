% Printed page 48: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key g \major \time 3/4

oben = {
  << { d''4-\tweak X-offset #1 ^\markup { \italic "decresc." } b'4 g'8. b'16 } \\ { a'4 g'4 g'8. g'16 } >> |  % T1 S1
  << { d''4.-\tweak X-offset #-2 ^\p b'8 a'8. fis'16 } \\ { b'4. g'8 fis'8. a'16 } >> |  % T2 S1
  %{dauer 2/4%} << { g'4 } \\ { g'4 } >> r4 \bar "|." |  % T3 S1
}

unten = {
  << { fis4 g4 g8. g16 } \\ { d4-\tweak X-offset #1 _\markup { \italic "decresc." } e4 e8. e16 } >> |  % T1 S1
  << { g4. d8 c8. c16 } \\ { d4.-\tweak X-offset #-2 _\p d8 <d, d>8. <d, d>16 } >> |  % T2 S1
  %{dauer 2/4%} << { b,4 } \\ { g,4 } >> r4 \bar "|." |  % T3 S1
}
