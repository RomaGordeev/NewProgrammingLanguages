use strict;
use warnings;
my $path = $ARGV[0];
if (!defined $path) { print "Log path: "; chomp($path = <STDIN> // ''); }
open my $in, '<', $path or die "Cannot read $path: $!";
my (%counts, %errors); my $invalid = 0;
while (my $line = <$in>) {
    chomp $line;
    if ($line =~ /^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2} (INFO|WARN|ERROR) (\w+) (.+)$/) {
        my ($level,$component) = ($1,$2);
        $counts{$level}++;
        $errors{$component}++ if $level eq 'ERROR';
    } else { $invalid++; }
}
close $in;
my @report = (map { "$_: " . ($counts{$_} // 0) } qw(INFO WARN ERROR));
push @report, "INVALID: $invalid", map { "ERROR $_: $errors{$_}" } sort keys %errors;
open my $out, '>', 'report.txt' or die $!;
for (@report) { print "$_\n"; print {$out} "$_\n"; }
close $out or die $!;
