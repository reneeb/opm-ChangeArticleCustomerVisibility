# --
# Copyright (C) 2026 Università di Genova
# --
# This software comes with ABSOLUTELY NO WARRANTY. For details, see
# the enclosed file COPYING for license information (AGPL). If you
# did not receive this file, see http://www.gnu.org/licenses/agpl.txt.
# --

package Kernel::Language::it_ChangeArticleCustomerVisibility;

use strict;
use warnings;
use utf8;

sub Data {
    my $Self = shift;

    my $Lang = $Self->{Translation};

    return if ref $Lang ne 'HASH';

    $Lang->{'Change customer visibility'} = 'Cambia visibilità per il cliente';
    $Lang->{'Make visible to customer'}   = 'Rendi visibile al cliente';
    $Lang->{'Hide from customer'}         = 'Nascondi al cliente';
    $Lang->{'Change Article Visibility'}  = q{Cambia visibilità dell'articolo};
    $Lang->{'Change article visibility.'} = q{Cambia la visibilità dell'articolo.};
    $Lang->{'Is visible for customer'}    = 'È visibile per il cliente';

    $Lang->{'Switched on customer visibility'}  = 'Visibilità per il cliente attivata';
    $Lang->{'Switched off customer visibility'} = 'Visibilità per il cliente disattivata';

    return 1;
}

1;
