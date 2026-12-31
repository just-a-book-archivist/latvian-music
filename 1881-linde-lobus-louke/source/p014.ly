% Printed page 14: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 7
% kopf T1: \key d \major \time 4/4

oben = {
  \tempo "Sammudes ja tõſiſelt." << { b'4^\f d''4 g''4 fis''8[ e''8] } \\ { b'4 d''4 g''4 fis''8[ e''8] } >> |  % T1 S1
  << { d''8[ cis''8] b'8[ ais'8] b'4~ b'4^\fermata } \\ { d''8[ cis''8] b'8[ ais'8] b'4~ b'4 } >> |  % T2 S1
  << { b'4^. cis''4^. d''4^. d''4^. } \\ { b'4 ais'4 b'4 d''4 } >> |  % T3 S2
  << { fis''4. fis''8 fis''2^\fermata } \\ { d''4. d''8 cis''2 } >> |  % T4 S2
  << { d''4 b'4 e''4 fis''8[ g''8] } \\ { b'4 b'4 b'4 b'4 } >> |  % T5 S2
}

unten = {
  << { b,4 d4 g4 fis8[ e8] } \\ { b,4_\f d4 g4 fis8[ e8] } >> |  % T1 S1
  << { d8[ cis8] b,8[ ais,8] b,8[( d8] fis8[ b8]) } \\ { d8[ cis8] b,8[ ais,8] b,8[( d8] fis8[ b8])_\fermata } >> |  % T2 S1
  << { g4 fis4 b4 b4 } \\ { g4_. fis4_. b4_. g4_. } >> |  % T3 S2
  << { b4. b8 ais2 } \\ { fis4. fis8 <fis, fis>2_\fermata } >> |  % T4 S2
  << { fis4 fis4 b4 a8[ g8] } \\ { b,4 d4 g4 fis8[ e8] } >> |  % T5 S2
}
