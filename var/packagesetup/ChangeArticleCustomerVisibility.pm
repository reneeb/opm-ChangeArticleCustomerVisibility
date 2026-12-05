# --
# Copyright (C) 2022 - 2023 Perl-Services.de, https://www.perl-services.de
# Copyright (C) 2026 Università di Genova
# --
# This software comes with ABSOLUTELY NO WARRANTY. For details, see
# the enclosed file COPYING for license information (AGPL). If you
# did not receive this file, see http://www.gnu.org/licenses/agpl.txt.
# --

package var::packagesetup::ChangeArticleCustomerVisibility;

use strict;
use warnings;

use utf8;

our @ObjectDependencies = qw(
    Kernel::Config
    Kernel::System::SysConfig
);

=head1 SYNOPSIS

All functions

=head1 PUBLIC INTERFACE

=over 4

=cut

=item new()

create an object

=cut

sub new {
    my ( $Type, %Param ) = @_;

    # allocate new hash for object
    my $Self = {};
    bless( $Self, $Type );

    return $Self;
}

=item CodeInstall()

run the code install part

    my $Result = $CodeObject->CodeInstall();

=cut

sub CodeInstall {
    my ( $Self, %Param ) = @_;

    return $Self->_ArticleActionsUpdate();
}

=item CodeReinstall()

run the code reinstall part

    my $Result = $CodeObject->CodeReinstall();

=cut

sub CodeReinstall {
    my ( $Self, %Param ) = @_;

    return $Self->_ArticleActionsUpdate();
}

=item CodeUpgrade()

run the code upgrade part

    my $Result = $CodeObject->CodeUpgrade();

=cut

sub CodeUpgrade {
    my ( $Self, %Param ) = @_;

    return $Self->_ArticleActionsUpdate();
}

=item CodeUninstall()

run the code uninstall part

    my $Result = $CodeObject->CodeUninstall();

=cut

sub CodeUninstall {
    my ( $Self, %Param ) = @_;

    return $Self->_ArticleActionsUpdate( Remove => 1 );
}

=item _ArticleActionsUpdate()

=cut

sub _ArticleActionsUpdate {
    my ( $Self, %Param ) = @_;

    my $SysConfigObject = $Kernel::OM->Get('Kernel::System::SysConfig');
    my $ConfigObject    = $Kernel::OM->Get('Kernel::Config');

    my $Base           = 'Ticket::Frontend::Article::Actions';
    my $ArticleActions = $ConfigObject->Get($Base) || {};

    my @Settings;

    my $ActionName = 'ChangeArticleCustomerVisibility';
    my $Module     = 'Kernel::Output::HTML::ArticleAction::AgentTicketChangeArticleCustomerVisibility';

    for my $Channel (qw(Internal Phone Email)) {
        next if ref $ArticleActions->{$Channel} ne 'HASH';

        if ( $Param{Remove} ) {
            next if !$ArticleActions->{$Channel}->{$ActionName};
            next if ( $ArticleActions->{$Channel}->{$ActionName}->{Module} || '' ) ne $Module;

            delete $ArticleActions->{$Channel}->{$ActionName};
        }
        else {
            next if $ArticleActions->{$Channel}->{$ActionName};

            $ArticleActions->{$Channel}->{$ActionName} = {
                Module => $Module,
                Prio   => 401,
                Valid  => 1,
            };
        }

        push @Settings, {
            Name           => $Base . '###' . $Channel,
            EffectiveValue => $ArticleActions->{$Channel},
        };
    }

    return 1 if !@Settings;

    return $SysConfigObject->SettingsSet(
        UserID   => 1,
        Comments => $Param{Remove}
            ? 'Remove ChangeArticleCustomerVisibility article actions'
            : 'Register ChangeArticleCustomerVisibility article actions',
        Settings => \@Settings,
    );
}

1;

=back

=head1 TERMS AND CONDITIONS

This software comes with ABSOLUTELY NO WARRANTY. For details, see
the enclosed file COPYING for license information (GPL). If you
did not receive this file, see L<http://www.gnu.org/licenses/gpl-2.0.txt>.

=cut

