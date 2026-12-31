% Printed page 16: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key c \major \time 2/4

oben = {
  << { d''8^\< d''8 d''8 b'8 } \\ { g'8 c''8 b'8 g'8 } >> |  % T1 S1
  << { c''8 \after 16 \! e''8 g''8.^\f e''16 } \\ { g'8 c''8 e''8. c''16 } >> |  % T2 S1
  << { f''8 f''8 f''16[ e''16] d''8 } \\ { d''8 c''8 b'8 b'8 } >> |  % T3 S1
  << { e''8 e''8 e''8. e''16 } \\ { c''8 d''8 c''8. b'16 } >> |  % T4 S2
  << { d''8 d''8 d''8 d''8 } \\ { a'8 c''8 c''8 b'8 } >> |  % T5 S2
  << { c''8 c''8 c''4^\fermata } \\ { g'8 a'8 g'4 } >> \bar "|." |  % T6 S2
}

unten = {
  << { d8 fis8 g8 g8 } \\ { b,8_\< a,8 g,8 g16[ fis16] } >> |  % T1 S1
  << { g8 g8 c'8. g16 } \\ { e8 \after 16 \! c8 c8._\f c16 } >> |  % T2 S1
  << { b8 a8 g8 g8 } \\ { g8 g8 g8 g8 } >> |  % T3 S1
  << { c'8 b8 a8. g16 } \\ { c'8 b8 a8. g16 } >> |  % T4 S2
  << { a8 aes8 g8 f8 } \\ { f8 f8 g8 g,8 } >> |  % T5 S2
  << { e8 f8 e4 } \\ { c8 c8 c4_\fermata } >> \bar "|." |  % T6 S2
}
