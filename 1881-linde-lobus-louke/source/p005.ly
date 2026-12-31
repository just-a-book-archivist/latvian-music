% Printed page 5: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 1
% kopf T1: \key g \major \time 2/4

oben = {
  \tempo "Parajaste." << { d''8^\f g''8 d''8 b'8 } \\ { b'8 d''8 b'8 g'8 } >> |  % T1 S1
  << { c''8 d''8 e''8 e''8 } \\ { g'8 b'8 c''8 c''8 } >> |  % T2 S1
  << { d''8 g''8 b'8 b'8 } \\ { b'8 d''8 g'8 g'8 } >> |  % T3 S1
  << { c''8 a'8 g'8 g'8 } \\ { e'8 fis'8 g'8 g'8 } >> |  % T4 S2
  << { c''8^\mf c''8 b'8 g'8 } \\ { g'8 g'8 g'8 g'8 } >> |  % T5 S2
  << { c''16[ b'16] c''16[ d''16] e''8 e''8 } \\ { g'8 g'16[ b'16] c''8 c''8 } >> |  % T6 S2
  << { d''8 g''8 d''8 b'16[ g'16] } \\ { b'8 d''8 b'8 g'8 } >> |  % T7 S3
  << { a'8 b'8 a'8 a'8 } \\ { fis'8 g'8 fis'8 fis'8 } >> |  % T8 S3
  << { c''8 d''16[ c''16] b'8 g'8 } \\ { g'8 g'8 g'8 g'8 } >> |  % T9 S3
}

unten = {
  << { g8 b8 g8 g8 } \\ { g8_\f g8 g8 f8 } >> |  % T1 S1
  << { g8 g8 g8 g8 } \\ { e8 d8 c8 c8 } >> |  % T2 S1
  << { g8 b8 g8 d8 } \\ { g8 g8 g,8 b,8 } >> |  % T3 S1
  << { d8 d8 g8 g8 } \\ { d8 d8 g8 g8 } >> |  % T4 S2
  << { e8 e8 d8 d8 } \\ { e8_\mf g,8 d8 g,8 } >> |  % T5 S2
  << { g8 g8 g8 g8 } \\ { e16[ f16] e16[ d16] c8 c8 } >> |  % T6 S2
  << { g8 b8 g8 d8 } \\ { g8 g8 g,8 b,8 } >> |  % T7 S3
  << { d8 d8 d8 d8 } \\ { d8 d8 d8 d8 } >> |  % T8 S3
  << { g8 g8 g8 g8 } \\ { e8 e8 d8 d8 } >> |  % T9 S3
}
