#!/usr/bin/env perl

use strict; use warnings;
use FindBin;
use lib "$FindBin::Bin/../lib";
use manwar;
use Plack::Builder;

# Redirect to HTTPS, except for local development.
my $is_local = qr/^(?:localhost|127\.0\.0\.1)(?::\d+)?$/;

builder {
    enable_if { ($_[0]->{HTTP_HOST} // '') !~ $is_local } "RedirectSSL";
    mount '/' => manwar->to_app;
};
