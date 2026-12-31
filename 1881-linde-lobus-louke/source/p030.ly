% Printed page 30: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key g \major \time 3/4

oben = {
  << { e''8.[ d''16] b'4 } \\ { c''8.[ b'16] g'4 } >> r8 << { g'8 } \\ { g'8 } >> |  % T1 S1
  << { g''4.^\f^\< a'8 b'8 cis''8\! } \\ { g'4. g'8 g'8 g'8 } >> |  % T2 S1
  << { d''4^\p } \\ { fis'4 } >> r4 << { d'4 } \\ { d'4 } >> |  % T3 S1
  << { a'8. g'16 g'4. b'8 } \\ { fis'8. g'16 g'4. g'8 } >> |  % T4 S2
  << { e''8.[ d''16] d''4 } \\ { c''4 b'4 } >> r8 << { b'8 } \\ { g'8 } >> |  % T5 S2
  << { e''4. d''8 a'8 b'8 } \\ { c''4. b'8 a'8 b'8 } >> |  % T6 S2
  << { g'4 } \\ { g'4 } >> r4 << { g'8[ g''8] } \\ { g'4 } >> |  % T7 S3
  << { g''2^\f cis''4 } \\ { bes'2 bes'4 } >> |  % T8 S3
  << { d''2 a'8[ b'8] } \\ { b'!2 fis'4 } >> |  % T9 S3
  %{dauer 2/4%} << { g'4 } \\ { g'4 } >> r4 \bar "|." |  % T10 S3
}

unten = {
  << { g4 d4 } \\ { g,4 g,4 } >> r8 << { g8 } \\ { g8 } >> |  % T1 S1
  << { e4. e8 e8 e8 } \\ { e4._\f_\< e8 e8 a,8\! } >> |  % T2 S1
  << { d4 } \\ { d4_\p } >> r4 << { d4 } \\ { d4 } >> |  % T3 S1
  << { d8. d16 d4. d8 } \\ { c8. b,16 b,4. g,8 } >> |  % T4 S2
  << { fis8.[ g16] g4 } \\ { g,4 g,4 } >> r8 << { g8 } \\ { g8 } >> |  % T5 S2
  << { fis4. fis8 fis8 fis8 } \\ { d4. d8 d8 d8 } >> |  % T6 S2
  << { e4 } \\ { e4 } >> r4 << { e4 } \\ { e4 } >> |  % T7 S3
  << { g2 g4 } \\ { ees2_\f ees4 } >> |  % T8 S3
  << { g2 d8[ c8] } \\ { d2 d4 } >> |  % T9 S3
  %{dauer 2/4%} << { b,4 } \\ { g,4 } >> r4 \bar "|." |  % T10 S3
}
