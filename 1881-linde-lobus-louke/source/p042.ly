% Printed page 42: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key d \major \time 4/4
% lied T4: 27
% kopf T4: \key c \major \time 4/4

oben = {
  << { e''8[ d''8] e''8[ fis''8] g''4^\fermata b'4 } \\ { cis''8[ d''8] cis''8[ d''8] e''4 b'4 } >> |  % T1 S1
  << { g''4 e''4 fis''4 e''4 } \\ { b'4 b'4 d''4 cis''4 } >> |  % T2 S1
  %{dauer 3/4%} << { d''2. } \\ { a'2. } >> \bar "|." |  % T3 S1
  \tempo "Rõemſaste, ruttades." << { g'4^. fis'8[^. a'8] g'4^. g'4^. } \\ { e'4-\tweak X-offset #-3 _\mf dis'4 e'4 g'4 } >> |  % T4 S2
  << { c''4 d''4 d''4 } \\ { c''4 c''4 b'4 } >> r4 |  % T5 S2
}

unten = {
  << { \once \override NoteColumn.force-hshift = #1.1 a4 a4 a4 fis4 } \\ { \once \override NoteColumn.force-hshift = #0 g8[ fis8] e8[ d8] cis4_\fermata dis4 } >> |  % T1 S1
  << { g4 b4 a4 g4 } \\ { e4 g4 a4 a,4 } >> |  % T2 S1
  %{dauer 3/4%} << { fis2. } \\ { d2. } >> \bar "|." |  % T3 S1
  << { c4 c4 c4 d!4 } \\ { c4_.-\tweak X-offset #-3 _\mf c4_. c4_. b,4 } >> |  % T4 S2
  << { e4 fis4 g4 } \\ { a,4 a,4 g,4 } >> r4 |  % T5 S2
}
