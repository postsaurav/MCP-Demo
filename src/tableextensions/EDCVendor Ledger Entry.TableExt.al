tableextension 50034 tableextension50034 extends "Vendor Ledger Entry"
{
    fields
    {
        field(50103; "Coupa PO No."; Code[40])
        {
            DataClassification = ToBeClassified;
            Description = 'Coupa';
            Editable = false;
        }
    }


    //Unsupported feature: Code Modification on "CopyFromGenJnlLine(PROCEDURE 6)".

    //procedure CopyFromGenJnlLine();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    "Vendor No." := GenJnlLine."Account No.";
    "Posting Date" := GenJnlLine."Posting Date";
    "Document Date" := GenJnlLine."Document Date";
    #4..40
    "Adjustment Applies-to" := GenJnlLine."Adjustment Applies-to";
    "Financially Voided Cheque" := GenJnlLine."Financially Voided Cheque";

    OnAfterCopyVendLedgerEntryFromGenJnlLine(Rec,GenJnlLine);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..43
    //Coupa
    "Coupa PO No." := GenJnlLine."Coupa PO No.";
    //Coupa
    OnAfterCopyVendLedgerEntryFromGenJnlLine(Rec,GenJnlLine);
    */
    //end;
}

