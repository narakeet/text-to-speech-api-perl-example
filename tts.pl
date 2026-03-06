use strict;
use warnings;
use HTTP::Tiny;

sub text_to_speech {
    my ($http, $api_key, $voice, $text, $output_path) = @_;

    my $url = "https://api.narakeet.com/text-to-speech/mp3?voice=$voice";

    my $response = $http->request('POST', $url, {
        headers => {
            'Accept'       => 'application/octet-stream',
            'Content-Type' => 'text/plain',
            'x-api-key'    => $api_key,
        },
        content => $text,
    });

    if (!$response->{success}) {
        die "API error $response->{status}: $response->{content}\n";
    }

    open my $fh, '>:raw', $output_path or die "Creating file: $!\n";
    print $fh $response->{content};
    close $fh;
}

my $api_key = $ENV{NARAKEET_API_KEY} || '';
if ($api_key eq '') {
    print "Please set NARAKEET_API_KEY environment variable\n";
    exit 1;
}

my $http = HTTP::Tiny->new(timeout => 30);

text_to_speech($http, $api_key, 'matt', 'Hi there from Perl', 'output.mp3');

print "File saved at: output.mp3\n";
