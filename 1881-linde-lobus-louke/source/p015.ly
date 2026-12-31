% Printed page 15: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key d \major \time 4/4
% lied T4: 8
% kopf T4: \key c \major \time 2/4

oben = {
  << { b'4 cis''4 d''2 } \\ { b'4 ais'4 b'2 } >> |  % T1 S1
  << { e''4^\f e''4 a''4. g''8 } \\ { d''4 cis''4 d''4. d''8 } >> |  % T2 S1
  << { fis''4 e''4 d''2^\fermata } \\ { d''4 cis''4 a'2 } >> \bar "|." |  % T3 S1
  \partial 8 \tempo "Pitgalt." << { g'8^\p } \\ { g'8 } >> |  % T4 S2
  << { c''8^\< c''8 c''16[ b'16] \after 16 \! a'8 } \\ { g'8 gis'8 a'16[ g'16] f'8 } >> |  % T5 S2
  << { a'8^\> g'8 g'8. \after 32 \! g'16 } \\ { f'8 f'8 e'8. e'16 } >> |  % T6 S2
}

unten = {
  << { fis4 fis4 fis2 } \\ { d4 cis4 b,2 } >> |  % T1 S1
  << { gis4 a4 a4. b8 } \\ { e4_\f a8[ g8] fis4. g8 } >> |  % T2 S1
  << { a4 a8[ g8] fis2 } \\ { a4 a,4 d2_\fermata } >> \bar "|." |  % T3 S1
  \partial 8 << { g8 } \\ { g8_\p } >> |  % T4 S2
  << { e8 e8 f8 c8 } \\ { c8_\< c8 f,8 \after 16 \! a,8 } >> |  % T5 S2
  << { c8 c8 c8. c16 } \\ { c8_\> c8 c8 \after 16 \! c8 } >> |  % T6 S2
}
