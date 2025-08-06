tableextension 50089 tableextension50089 extends "Posted Whse. Receipt Header"
{
    fields
    {
        field(50000; "Vessel Name"; Text[50])
        {
            Caption = 'Vessel Name';
            Description = 'HOS-USS 001I 05/09/05';
        }
        field(50001; "Container Name"; Text[50])
        {
            Caption = 'Container Name';
            Description = 'HOS-USS 001I 05/09/05';
        }
        field(50002; "Shipping Agent Code"; Code[10])
        {
            Caption = 'Shipping Agent Code';
            Description = 'HOS-USS 001I 05/09/05';
            TableRelation = "Shipping Agent";
        }
        field(50003; "Shipment Method Code"; Code[10])
        {
            Caption = 'Shipment Method Code';
            Description = 'HOS-USS 001I 05/09/05';
            TableRelation = "Shipment Method";
        }
        field(50004; Status; Option)
        {
            Caption = 'Status';
            Description = 'HOS-USS 001I 05/09/05';
            OptionCaption = ' ,Loading,On Sea,In Air,Docking,Clearance,In Transit';
            OptionMembers = " ",Loading,"On Sea","In Air",Docking,Clearance,"In Transit";
        }
        field(50005; "Departure Date"; Date)
        {
            Caption = 'Departure Date';
            Description = 'HOS-USS 001I 05/09/05';
        }
        field(50006; "Arrival Date"; Date)
        {
            Caption = 'Arrival Date';
            Description = 'HOS-USS 001I 05/09/05';
        }
        field(50007; "Expected Receipt Date"; Date)
        {
            Caption = 'Expected Receipt Date';
            Description = 'HOS-USS 001I 05/09/05';
        }
        field(50008; "Last Updated PO Lines"; DateTime)
        {
            Caption = 'Last Updated PO Lines';
            Description = 'HOS-USS 001I 05/09/05';
            Editable = false;
        }
    }
}

