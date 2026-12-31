% Printed page 23: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key g \major \time 3/4
% lied T4: 14
% kopf T4: \key f \major \time 4/4

oben = {
  << { e''4 d''4 a'8^\> c''8 } \\ { a'4 d'4 e'8 a'8 } >> |  % T1 S1
  << { e''4 d''4 c''8 a'8 } \\ { ais'4 b'4 e'8 fis'8 } >> |  % T2 S1
  %{dauer 2/4%} << { \after 8 \! g'4 } \\ { g'4 } >> r4 \bar "|." |  % T3 S1
  \partial 4 \tempo "Parajaste, mahedaste." << { c''4^\p } \\ { c''4 } >> |  % T4 S2
  << { f''4^. f''4^. f''4^. f''4^. } \\ { c''4 c''4 d''4 d''4 } >> |  % T5 S2
  << { g''4^. g''4^. g''4^.^\< f''4\!^. } \\ { d''4 d''4 c''4 c''4 } >> |  % T6 S2
}

unten = {
  << { fis4 g4 a8 e8 } \\ { c4 b,4 c8_\> c8 } >> |  % T1 S1
  << { g4 g4 d8 d8 } \\ { cis4 d4 d8 c8 } >> |  % T2 S1
  %{dauer 2/4%} << { b,4 } \\ { \after 8 \! g,4 } >> r4 \bar "|." |  % T3 S1
  \partial 4 << { c'4 } \\ { c'4_\p } >> |  % T4 S2
  << { a4 a4 a4 a4 } \\ { f4_. e4_. d4_. c4_. } >> |  % T5 S2
  << { g4 f4 e4 a4 } \\ { bes,4_. b,4_. c4_._\< f4\!_. } >> |  % T6 S2
}
