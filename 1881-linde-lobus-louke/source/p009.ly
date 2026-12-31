% Printed page 9: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 4
% kopf T1: \key c \minor \time 2/4

oben = {
  \partial 4 \tempo "Sammudes. Maestoso." << { g'8^\f^\< g'8 } \\ { g'8 g'8 } >> |  % T1 S1
  << { c''4( \after 8 \! d''4) } \\ { g'4 b'4 } >> |  % T2 S1
  << { ees''4 d''8 b'8 } \\ { c''4 aes'8 g'8 } >> |  % T3 S1
  << { \after 4. \! b'2^\> } \\ { g'2 } >> |  % T4 S1
}

unten = {
  \partial 4 << { g8 g8 } \\ { g8_\f_\< f8 } >> |  % T1 S1
  << { g2 } \\ { ees4( \after 8 \! d4) } >> |  % T2 S1
  << { g4 aes8 g8 } \\ { c4 f8 g8 } >> |  % T3 S1
  << { d2 } \\ { \after 4. \! g,2_\> } >> |  % T4 S1
}
