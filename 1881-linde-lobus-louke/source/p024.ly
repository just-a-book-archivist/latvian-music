% Printed page 24: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key f \major \time 4/4

oben = {
  << { a''8[^\> g''8] f''8[ e''8] d''4 \after 8 \! d''4 } \\ { b'4 b'8[ c''8] c''4 b'4 } >> |  % T1 S1
  << { c''2. c''4 } \\ { c''2. c''4 } >> |  % T2 S1
  << { f''4.^\markup { \italic "cresc." } a'8 bes'4 a'4 } \\ { c''4. a'8 f'4 fis'4 } >> |  % T3 S1
  << { g'4 d''4 c''4. c''8 } \\ { g'4 as'4 g'4. a'8 } >> |  % T4 S2
  << { d''4. c''8 d''4 e''4 } \\ { bes'4. c''8 bes'4 bes'4 } >> |  % T5 S2
  %{dauer 3/4%} << { f''2. } \\ { a'2. } >> \bar "|." |  % T6 S2
}

unten = {
  << { f4 f8[ g8] a4 g8[ f8] } \\ { d4_\> d8[ e8] f4 \after 8 \! g4 } >> |  % T1 S1
  << { e4( f4 g4) bes4 } \\ { c4( d4 e4) g4 } >> |  % T2 S1
  << { a4. f8 f4 ees!4 } \\ { f4._\markup { \italic "cresc." } ees8 d4 c4 } >> |  % T3 S1
  << { d4 f!4 e4. f8 } \\ { bes,4 b,4 c4. f8 } >> |  % T4 S2
  << { f4. f8 bes4 g4 } \\ { bes,4. a,8 g,4 c4 } >> |  % T5 S2
  %{dauer 3/4%} << { f2. } \\ { f,2. } >> \bar "|." |  % T6 S2
}
