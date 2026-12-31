% Printed page 27: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key f \major \time 2/4

oben = {
  << { d''8. bes'16 g'8 g'8 } \\ { g'8. g'16 g'8 f'8 } >> |  % T1 S1
  << { g'8 g'8 g'8 g'8 } \\ { e'8 e'8 e'8 e'8 } >> |  % T2 S1
  << { c''8. a'16 f'8 f'8 } \\ { f'8. f'16 f'8 f'8 } >> |  % T3 S1
  << { c''8^\< c''8 d''8 e''8\! } \\ { g'8 g'8 d''8 cis''8 } >> |  % T4 S2
  << { f''4 g''4 } \\ { d''4 b'4 } >> |  % T5 S2
  << { e''8^\p e''8 d''8 e''8 } \\ { bes'!8 bes'8 bes'8 bes'8 } >> |  % T6 S2
  %{dauer 3/8%} << { \after 8 \! f''4^\> } \\ { a'4 } >> r8 \bar "|." |  % T7 S2
}

unten = {
  << { d8. d16 d8 d8 } \\ { bes,8. bes,16 bes,8 b,8 } >> |  % T1 S1
  << { c8 d8 c8 c8 } \\ { c8 d8 c8 bes,8 } >> |  % T2 S1
  << { c8. f16 f8 f8 } \\ { a,8. c16 f8 d8 } >> |  % T3 S1
  << { e8 e8 f8 a8 } \\ { c8_\< c8 bes,8 a,8\! } >> |  % T4 S2
  << { a4 f4 } \\ { d4 \after 8. \! d4_\> } >> |  % T5 S2
  << { g8 g8 g8 c8 } \\ { c8_\p c8 c8 c8 } >> |  % T6 S2
  %{dauer 3/8%} << { \after 8 \! c4^\> } \\ { f,4 } >> r8 \bar "|." |  % T7 S2
}
