% Printed page 39: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key g \major \time 2/4

solo = {
  a'4 r8 d''8 |  % T1 S1
  d''8[ e''8] fis''8[ g''8] |  % T2 S1
  a''8[ fis''8] e''8[ d''8] |  % T3 S1
  b'8[ d''8] e''8[ fis''8] |  % T4 S1
  g''4^\fermata-\tweak X-offset #2.5 ^\markup { "*" } d''4 |  % T5 S2
  g''4 fis''8[ e''8] |  % T6 S2
  d''8[ b'8] e''8[ d''8] |  % T7 S2
  d''4 fis'4 |  % T8 S2
  g'4.^\fermata r8 \bar "|." |  % T9 S2
}

oben = {
  fis'4 c''4 |  % T1 S1
  b'4 d''4 |  % T2 S1
  c''4 a'4 |  % T3 S1
  b'4 c''4 |  % T4 S1
  cis''4^\fermata d''8[ b'8] |  % T5 S2
  e''4 d''8[ c''8] |  % T6 S2
  b'8[ g'8] g'8[ b'8] |  % T7 S2
  b'4 c''4 |  % T8 S2
  b'4.^\fermata r8 \bar "|." |  % T9 S2
}

unten = {
  << { d4 g8[ a8] } \\ { d4 e8[ fis8] } >> |  % T1 S1
  << { g4 g4 } \\ { g4 b,4 } >> |  % T2 S1
  << { fis4 a4 } \\ { d4 fis4 } >> |  % T3 S1
  << { g4 g8[ a8] } \\ { f4 e4 } >> |  % T4 S1
  << { bes4 b8[ g8] } \\ { ees4_\fermata d4 } >> |  % T5 S2
  << { g4 g4 } \\ { c4 c4 } >> |  % T6 S2
  << { g8[ d'8] b8[ g8] } \\ { d4 d4 } >> |  % T7 S2
  << { g4 a4 } \\ { d8[ b8] a8[ d8] } >> |  % T8 S2
  << { g4. } \\ { <g, d>4._\fermata } >> r8 \bar "|." |  % T9 S2
}
