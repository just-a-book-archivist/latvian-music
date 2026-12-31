% Printed page 20: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key c \major \time 4/4

oben = {
  %{dauer 3/4%} << { e''2^\mf } \\ { c''2 } >> r4 \bar ":|." |  % T1 S1
  \partial 4 << { c''8[ d''8] } \\ { g'4 } >> |  % T2 S1
  << { e''4 e''4 e''4 d''4 } \\ { g'4 c''4 c''4 b'4 } >> |  % T3 S1
  << { e''4.( f''8) g''4 f''8[ e''8] } \\ { c''4.( d''8) e''4 d''8[ c''8] } >> |  % T4 S1
  << { d''4 d''4 d''4 d''8[ c''8] } \\ { b'4 b'4 b'4 b'8[ a'8] } >> |  % T5 S2
  << { d''4.( e''8) f''4 g''4 } \\ { b'4.( c''8) d''4 b'4 } >> |  % T6 S2
  << { e''4 e''4 d''4 d''8[ e''8] } \\ { c''4 c''4 b'4 b'4 } >> |  % T7 S2
  << { c''2 d''2 } \\ { c''2 b'2 } >> |  % T8 S3
  << { e''4 g''4 d''4 d''8[ e''8] } \\ { c''4 e''4 b'4 b'4 } >> |  % T9 S3
  %{dauer 3/4%} << { c''2 } \\ { g'2 } >> r4 \bar "|." |  % T10 S3
}

unten = {
  %{dauer 3/4%} << { g2 } \\ { c2_\mf } >> r4 \bar ":|." |  % T1 S1
  \partial 4 << { e8[ g8] } \\ { c4 } >> |  % T2 S1
  << { g4 g4 g4 g4 } \\ { c'4 g4 e4 g4 } >> |  % T3 S1
  << { g2 g4 g4 } \\ { c2 c4 c4 } >> |  % T4 S1
  << { g4 g4 g4 g4 } \\ { g4 d4 b,4 d4 } >> |  % T5 S2
  << { g2 g4 g4 } \\ { g,2 g,4 g,4 } >> |  % T6 S2
  << { g4 g4 g4 g4 } \\ { c4 e4 g4 f4 } >> |  % T7 S2
  << { g2 g2 } \\ { e2 g2 } >> |  % T8 S3
  << { g4 g4 g4 f4 } \\ { c4 c8[ e8] g4 g,4 } >> |  % T9 S3
  %{dauer 3/4%} << { e2 } \\ { c2 } >> r4 \bar "|." |  % T10 S3
}
