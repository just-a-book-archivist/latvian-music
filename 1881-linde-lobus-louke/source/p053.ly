% Printed page 53: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key f \major \time 4/4

oben = {
  << { f''2( e''4) d''4 } \\ { a'2( c''4) bes'4 } >> |  % T1 S1
  << { c''2~ c''4 bes'4 } \\ { a'2~ a'4 g'4 } >> |  % T2 S1
  << { a'2 g'2 } \\ { f'2 g'2 } >> |  % T3 S1
  << { f'2 } \\ { f'2 } >> r2 \bar ":|." |  % T4 S1
}

unten = {
  << { f2~ f4 f4 } \\ { f,2( a,4) bes,4 } >> |  % T1 S1
  << { f2( d4) d4 } \\ { f2( bes,4) bes,4 } >> |  % T2 S1
  << { c2 e2 } \\ { c2 c2 } >> |  % T3 S1
  << { f2 } \\ { f2 } >> r2 \bar ":|." |  % T4 S1
}
