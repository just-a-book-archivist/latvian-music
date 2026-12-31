% Printed page 6: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 1
% kopf T1: \key g \major \time 2/4
% lied T4: 2
% kopf T4: \key c \major \time 2/4

oben = {
  << { e''8 g''8 d''8 d''8 } \\ { c''8 c''8 b'8 b'8 } >> |  % T1 S1
  << { d''8 d''8 d''8 e''16[ fis''16] } \\ { c''8 c''8 c''8 c''8 } >> |  % T2 S1
  << { g''8 g''8 g''8 g''8^\fermata } \\ { c''8 c''8 b'8 b'8 } >> \bar "|." |  % T3 S1
  \tempo "Rõemſaste." << { g''8^\f e''8 g''8 e''8 } \\ { e''8 c''8 e''8 c''8 } >> |  % T4 S2
  << { d''8 e''16[ d''16] c''8 c''8 } \\ { b'8 b'8 c''8 c''8 } >> |  % T5 S2
  << { f''8 f''8 e''8 e''8 } \\ { c''8 b'8 c''8 c''8 } >> |  % T6 S2
}

unten = {
  << { g8 g8 g8 g8 } \\ { c8 e8 g8 g8 } >> |  % T1 S1
  << { a8 a8 a8 a8 } \\ { fis8 d8 fis8 d8 } >> |  % T2 S1
  << { g8 e8 d8 d8 } \\ { g,8 g,8 g,8 g,8_\fermata } >> \bar "|." |  % T3 S1
  << { c'8 g8 c'8 g8 } \\ { c8_\f c8 c8 c8 } >> |  % T4 S2
  << { g8 g8 g8 g8 } \\ { g8 g16[ f16] e8 e8 } >> |  % T5 S2
  << { a8 g8 g8 g8 } \\ { d8 d8 c16[ d16] e16[ c16] } >> |  % T6 S2
}
