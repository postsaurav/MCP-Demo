tableextension 50032 tableextension50032 extends Vendor
{
    fields
    {
        modify("Post Dated Checks (LCY)")
        {
            Caption = 'Post Dated Checks (LCY)';
        }
        field(50000; "Website Vendor"; Boolean)
        {
            Description = 'MJE-002I';
        }
        field(50021; "Ship-to Name"; Text[100])
        {
            Caption = 'Ship-to Name';
            Description = 'TECIND1.00 Delivery Details';
        }
        field(50022; "Ship-to Name 2"; Text[50])
        {
            Caption = 'Ship-to Address 3';
            Description = 'TECIND1.00 Delivery Details';
        }
        field(50023; "Ship-to Address"; Text[100])
        {
            Caption = 'Ship-to Address';
            Description = 'TECIND1.00 Delivery Details';

            trigger OnValidate()
            begin
                PostCodeCheck.ValidateAddress(
                  CurrFieldNo, DATABASE::Customer, Rec.GETPOSITION, 0,
                  "Ship-to Name", "Ship-to Name 2", "Ship-to Contact", "Ship-to Address", "Ship-to Address 2",
                  "Ship-to City", "Ship-to Post Code", "Ship-to County", "Ship-to Country/Region Code");
            end;
        }
        field(50024; "Ship-to Address 2"; Text[50])
        {
            Caption = 'Ship-to Address 2';
            Description = 'TECIND1.00 Delivery Details';

            trigger OnValidate()
            begin
                PostCodeCheck.ValidateAddress(
                  CurrFieldNo, DATABASE::Customer, Rec.GETPOSITION, 0,
                  "Ship-to Name", "Ship-to Name 2", "Ship-to Contact", "Ship-to Address", "Ship-to Address 2",
                  "Ship-to City", "Ship-to Post Code", "Ship-to County", "Ship-to Country/Region Code");
            end;
        }
        field(50025; "Ship-to City"; Text[30])
        {
            Caption = 'Ship-to City';
            Description = 'TECIND1.00 Delivery Details';

            trigger OnLookup()
            begin
                PostCodeCheck.LookUpCity(
                  CurrFieldNo, DATABASE::Customer, Rec.GETPOSITION, 0,
                  "Ship-to Name", "Ship-to Name 2", "Ship-to Contact", "Ship-to Address", "Ship-to Address 2",
                  "Ship-to City", "Ship-to Post Code", "Ship-to County", "Ship-to Country/Region Code", TRUE);
            end;

            trigger OnValidate()
            begin
                PostCodeCheck.ValidateCity(
                  CurrFieldNo, DATABASE::Customer, Rec.GETPOSITION, 0,
                  "Ship-to Name", "Ship-to Name 2", "Ship-to Contact", "Ship-to Address", "Ship-to Address 2",
                  "Ship-to City", "Ship-to Post Code", "Ship-to County", "Ship-to Country/Region Code");
            end;
        }
        field(50026; "Ship-to Contact"; Text[100])
        {
            Caption = 'Ship-to Contact';
            Description = 'TECIND1.00 Delivery Details';
        }
        field(50027; "Ship-to Phone No."; Text[30])
        {
            Caption = 'Ship-to Phone No.';
            Description = 'TECIND1.00 Delivery Details';
        }
        field(50028; "Ship-to Telex No."; Text[20])
        {
            Caption = 'Ship-to Telex No.';
            Description = 'TECIND1.00 Delivery Details';
        }
        field(50029; "Ship-to Country/Region Code"; Code[10])
        {
            Caption = 'Ship-to Country/Region Code';
            Description = 'TECIND1.00 Delivery Details';
            TableRelation = Country/Region;
        }
        field(50030;"Ship-to Fax No.";Text[30])
        {
            Caption = 'Ship-to Fax No.';
            Description = 'TECIND1.00 Delivery Details';
        }
        field(50031;"Ship-to Post Code";Code[20])
        {
            Caption = 'Ship-to Post Code';
            Description = 'TECIND1.00 Delivery Details';
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnLookup()
            begin
                PostCodeCheck.LookUpPostCode(
                  CurrFieldNo,DATABASE::Customer,Rec.GETPOSITION,0,
                  "Ship-to Name","Ship-to Name 2","Ship-to Contact","Ship-to Address","Ship-to Address 2",
                  "Ship-to City","Ship-to Post Code","Ship-to County","Ship-to Country/Region Code",TRUE);
            end;

            trigger OnValidate()
            begin
                PostCodeCheck.ValidatePostCode(
                  CurrFieldNo,DATABASE::Customer,Rec.GETPOSITION,0,
                  "Ship-to Name","Ship-to Name 2","Ship-to Contact","Ship-to Address","Ship-to Address 2",
                  "Ship-to City","Ship-to Post Code","Ship-to County","Ship-to Country/Region Code");
            end;
        }
        field(50032;"Ship-to E-Mail";Text[80])
        {
            Caption = 'Ship-to E-Mail';
            Description = 'TECIND1.00 Delivery Details';
        }
        field(50033;"Ship-to County";Text[30])
        {
            Caption = 'Ship-to County';
            Description = 'TECIND1.00 Delivery Details';
        }
        field(50040;"Status of Supplier";Option)
        {
            Description = 'TR1.14';
            OptionCaption = ' ,Approved Supplier with our Terms signed,Approved Supplier with no Terms signed,Pending To Vet Can use,On Trial,Do not Use,Seek Approval before using';
            OptionMembers = " ","Approved Supplier with our Terms signed","Approved Supplier with no Terms signed","Pending To Vet Can use","On Trial","Do not Use","Seek Approval before using";
        }
        field(50041;"Use in Cost Analysis";Boolean)
        {
            Description = 'TR1.29';
        }
        field(50042;Department;Option)
        {
            Caption = 'Department';
            Description = 'TR1.29';
            OptionCaption = ' ,Project Manager,Engineer,Draftsman,Workshop,Estimator,Admin,Other,Finance,Procurement,Supplies,Corporate Services,Senior Mgt,Capital Sales,Service Sales,Estimating,Quality,Project Mgt-Capital,Project Management-Service,Document Control,Stores,Drafting,Marketing';
            OptionMembers = " ","Project Manager",Engineer,Draftsman,Workshop,Estimator,Admin,Other,Finance,Procurement,Supplies,"Corporate Services","Senior Mgt","Capital Sales","Service Sales",Estimating,Quality,"Project Mgt-Capital","Project Management-Service","Document Control",Stores,Drafting,Marketing;
        }
        field(50101;"Coupa ID";Code[20])
        {
            DataClassification = ToBeClassified;
            Description = 'Coupa';
        }
        field(50102;"Coupa Match Type";Option)
        {
            DataClassification = ToBeClassified;
            Description = 'Coupa';
            OptionCaption = '3-Way,2-Way';
            OptionMembers = "3-Way","2-Way";
        }
        field(16008331;"Lodgement Reference";Code[18])
        {
            Description = 'SCW-001I';
        }
    }
    keys
    {
        key(Key1;"Use in Cost Analysis",Department)
        {
        }
    }

    procedure "---TECIND1.00--"()
    begin
    end;

    procedure FillDeliveryAddress()
    var
        Check: Boolean;
    begin
        //>>TECIND1.00
        IF "Ship-to Name" = '' THEN BEGIN
          "Ship-to Name" := Name;
        END ELSE BEGIN
          IF ("Ship-to Name" <> Name) THEN BEGIN
            IF Check <> TRUE THEN
              Check := TRUE;
            "Ship-to Name" := Name;
          END;
        END;

        IF "Ship-to Name 2" = '' THEN BEGIN
          "Ship-to Name 2" := "Name 2";
        END ELSE BEGIN
          IF ("Ship-to Name 2" <> "Name 2") THEN BEGIN
            IF Check <> TRUE THEN
              Check := TRUE;
            "Ship-to Name 2" := "Name 2";
          END;
        END;

        IF "Ship-to Address" = '' THEN BEGIN
          "Ship-to Address" := Address;
        END ELSE BEGIN
          IF ("Ship-to Address" <> Address) THEN BEGIN
            IF Check <> TRUE THEN
              Check := TRUE;
            "Ship-to Address" := Address;
          END;
        END;

        IF "Ship-to Address 2" = '' THEN BEGIN
          "Ship-to Address 2" := "Address 2";
        END ELSE BEGIN
          IF ("Ship-to Address 2" <> "Address 2") THEN BEGIN
            IF Check <> TRUE THEN
              Check := TRUE;
            "Ship-to Address 2" := "Address 2";
          END;
        END;

        IF "Ship-to City" = '' THEN BEGIN
          "Ship-to City" := City;
        END ELSE BEGIN
          IF ("Ship-to City" <> City) THEN BEGIN
            IF Check <> TRUE THEN
              Check := TRUE;
            "Ship-to City" := City;
          END;
        END;

        IF "Ship-to Contact" = '' THEN BEGIN
          "Ship-to Contact" := Contact;
        END ELSE BEGIN
          IF ("Ship-to Contact" <> Contact) THEN BEGIN
            IF Check <> TRUE THEN
              Check := TRUE;
            "Ship-to Contact" := Contact;
          END;
        END;

        IF "Ship-to Phone No." = '' THEN BEGIN
          "Ship-to Phone No." := "Phone No.";
        END ELSE BEGIN
          IF ("Ship-to Phone No." <> "Phone No.") THEN BEGIN
            IF Check <> TRUE THEN
              Check := TRUE;
            "Ship-to Phone No." := "Phone No.";
          END;
        END;

        IF "Ship-to Telex No." = '' THEN BEGIN
          "Ship-to Telex No." := "Telex No.";
        END ELSE BEGIN
          IF ("Ship-to Telex No." <> "Telex No.") THEN BEGIN
            IF Check <> TRUE THEN
              Check := TRUE;
            "Ship-to Telex No." := "Telex No.";
          END;
        END;

        IF "Ship-to Country/Region Code" = '' THEN BEGIN
          "Ship-to Country/Region Code" := "Country/Region Code";
        END ELSE BEGIN
          IF ("Ship-to Country/Region Code" <> "Country/Region Code") THEN BEGIN
            IF Check <> TRUE THEN
              Check := TRUE;
            "Ship-to Country/Region Code" := "Country/Region Code";
          END;
        END;

        IF "Ship-to Fax No." = '' THEN BEGIN
          "Ship-to Fax No." := "Fax No.";
        END ELSE BEGIN
          IF ("Ship-to Fax No." <> "Fax No.") THEN BEGIN
            IF Check <> TRUE THEN
              Check := TRUE;
            "Ship-to Fax No." := "Fax No.";
          END;
        END;

        IF "Ship-to Post Code" = '' THEN BEGIN
          "Ship-to Post Code" := "Post Code";
        END ELSE BEGIN
          IF ("Ship-to Post Code" <> "Post Code") THEN BEGIN
            IF Check <> TRUE THEN
              Check := TRUE;
            "Ship-to Post Code" := "Post Code";
          END;
        END;

        IF "Ship-to County" = '' THEN BEGIN
          "Ship-to County" := County;
        END ELSE BEGIN
          IF ("Ship-to County" <> County) THEN BEGIN
            IF Check <> TRUE THEN
              Check := TRUE;
            "Ship-to County" := County;
          END;
        END;

        IF "Ship-to E-Mail" = '' THEN BEGIN
          "Ship-to E-Mail" := "E-Mail";
        END ELSE BEGIN
          IF ("Ship-to E-Mail" <> "E-Mail") THEN BEGIN
            IF Check <> TRUE THEN
              Check := TRUE;
            "Ship-to E-Mail" := "E-Mail";
          END;
        END;
        IF Check THEN BEGIN
          IF CONFIRM(Text50001,FALSE) THEN
            MODIFY;
        END ELSE
          MODIFY;
        //<<TECIND1.00
    end;


    //Unsupported feature: Property Modification (TextConstString) on "Text004(Variable 1019)".

    //var
        //>>>> ORIGINAL VALUE:
        //Text004 : ENU=Contact %1 %2 is not related to vendor %3 %4.;ENA=Contact %1 %2 is not related to vendor %3 %4.;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //Text004 : ENU=Contact %1 %2 is not related to vendor %3 %4.;ENA=Contact %1 %2 is not related to vendor %3 %4.;ENZ=Contact %1 %2 is not related to vendor %3 %4.;
        //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text005(Variable 1021)".

    //var
        //>>>> ORIGINAL VALUE:
        //Text005 : ENU=post;ENA=post;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //Text005 : ENU=post;ENA=post;ENZ=post;
        //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text006(Variable 1022)".

    //var
        //>>>> ORIGINAL VALUE:
        //Text006 : ENU=create;ENA=create;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //Text006 : ENU=create;ENA=create;ENZ=create;
        //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text007(Variable 1023)".

    //var
        //>>>> ORIGINAL VALUE:
        //Text007 : ENU=You cannot %1 this type of document when Vendor %2 is blocked with type %3;ENA=You cannot %1 this type of document when Vendor %2 is blocked with type %3;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //Text007 : ENU=You cannot %1 this type of document when Vendor %2 is blocked with type %3;ENA=You cannot %1 this type of document when Vendor %2 is blocked with type %3;ENZ=You cannot %1 this type of document when Vendor %2 is blocked with type %3;
        //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text008(Variable 1025)".

    //var
        //>>>> ORIGINAL VALUE:
        //Text008 : ENU=The %1 %2 has been assigned to %3 %4.\The same %1 cannot be entered on more than one %3.;ENA=The %1 %2 has been assigned to %3 %4.\The same %1 cannot be entered on more than one %3.;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //Text008 : ENU=The %1 %2 has been assigned to %3 %4.\The same %1 cannot be entered on more than one %3.;ENA=The %1 %2 has been assigned to %3 %4.\The same %1 cannot be entered on more than one %3.;ENZ=The %1 %2 has been assigned to %3 %4.\The same %1 cannot be entered on more than one %3.;
        //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text009(Variable 1027)".

    //var
        //>>>> ORIGINAL VALUE:
        //Text009 : ENU=Reconciling IC transactions may be difficult if you change IC Partner Code because this %1 has ledger entries in a fiscal year that has not yet been closed.\ Do you still want to change the IC Partner Code?;ENA=Reconciling IC transactions may be difficult if you change IC Partner Code because this %1 has ledger entries in a fiscal year that has not yet been closed.\ Do you still want to change the IC Partner Code?;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //Text009 : ENU=Reconciling IC transactions may be difficult if you change IC Partner Code because this %1 has ledger entries in a fiscal year that has not yet been closed.\ Do you still want to change the IC Partner Code?;ENA=Reconciling IC transactions may be difficult if you change IC Partner Code because this %1 has ledger entries in a fiscal year that has not yet been closed.\ Do you still want to change the IC Partner Code?;ENZ=Reconciling IC transactions may be difficult if you change IC Partner Code because this %1 has ledger entries in a fiscal year that has not yet been closed.\ Do you still want to change the IC Partner Code?;
        //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text010(Variable 1026)".

    //var
        //>>>> ORIGINAL VALUE:
        //Text010 : ENU=You cannot change the contents of the %1 field because this %2 has one or more open ledger entries.;ENA=You cannot change the contents of the %1 field because this %2 has one or more open ledger entries.;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //Text010 : ENU=You cannot change the contents of the %1 field because this %2 has one or more open ledger entries.;ENA=You cannot change the contents of the %1 field because this %2 has one or more open ledger entries.;ENZ=You cannot change the contents of the %1 field because this %2 has one or more open ledger entries.;
        //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text011(Variable 1004)".

    //var
        //>>>> ORIGINAL VALUE:
        //Text011 : ENU=Before you can use Online Map, you must fill in the Online Map Setup window.\See Setting Up Online Map in Help.;ENA=Before you can use Online Map, you must fill in the Online Map Setup window.\See Setting Up Online Map in Help.;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //Text011 : ENU=Before you can use Online Map, you must fill in the Online Map Setup window.\See Setting Up Online Map in Help.;ENA=Before you can use Online Map, you must fill in the Online Map Setup window.\See Setting Up Online Map in Help.;ENZ=Before you can use Online Map, you must fill in the Online Map Setup window.\See Setting Up Online Map in Help.;
        //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text15000(Variable 1500002)".

    //var
        //>>>> ORIGINAL VALUE:
        //Text15000 : ENU=The field %1 must be blank.;ENA=The field %1 must be blank.;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //Text15000 : ENU=The field %1 must be blank.;ENA=The field %1 must be blank.;ENZ=The field %1 must be blank.;
        //Variable type has not been exported.

    var
        "--TECIND1.00--": ;
        Text50000: Label 'Do you like to overwrite % with new value.';
        Text50001: Label 'Do you like to overwrite Delivery Address with new value.';
}

