tableextension 50095 tableextension50095 extends "User Setup"
{
    fields
    {
        modify("Unlimited Request Approval")
        {
            Caption = 'Unlimited Request Approval';
        }
        modify("Allow FA Posting From")
        {
            Caption = 'Allow FA Posting From';
        }
        modify("Allow FA Posting To")
        {
            Caption = 'Allow FA Posting To';
        }
        modify("Sales Resp. Ctr. Filter")
        {
            Caption = 'Sales Resp. Ctr. Filter';
        }
        modify("Purchase Resp. Ctr. Filter")
        {
            Caption = 'Purchase Resp. Ctr. Filter';
        }
        modify("Service Resp. Ctr. Filter")
        {
            Caption = 'Service Resp. Ctr. Filter';
        }
        field(50000; "Type Limits"; Boolean)
        {
            Description = 'MJE-001I';
        }
        field(50001; "Finance User"; Boolean)
        {
            Description = 'JA-002I';
        }
        field(50002; "View All Purchase Approvals"; Boolean)
        {
            Description = 'JA-003I';
        }
        field(50003; "View All Sales Approvals"; Boolean)
        {
            Description = 'JA-003I';
        }
        field(50004; "View All Sales Return Approval"; Boolean)
        {
            Description = 'JA-003I';
        }
        field(50005; "Authorised to Post Sales"; Boolean)
        {
            Description = 'JA-004I';
        }
        field(50006; "Authorised to Post Purchases"; Boolean)
        {
            Description = 'JA-004I';
        }
        field(50007; "Allow Item Unblock"; Boolean)
        {
            Description = 'TEC.YKS.3499';
        }
        field(50008; "Allow Main Item Page"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'DS-15502-C4L5';
        }
        field(50011; "Authorise Stock Holding"; Boolean)
        {
            Description = 'TR1.16';
        }
        field(50012; "Accounts Filter"; Text[250])
        {
        }
        field(50013; "Authorise Job Planing Edit"; Boolean)
        {
            Description = 'DS';
        }
        field(50014; "Authorise Sales Price"; Boolean)
        {
            Description = 'DS';
        }
        field(50015; "Authorised Post Purch Invoice"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'COUPA';
        }
        field(50016; "Edit PO Line Details"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'COUPA';
        }
        field(50017; "Update Coupa ID"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'COUPA';
        }
        field(50018; "Update Req Coupa ID"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'DS-18843-F7M8';
        }
        field(50019; "Job Status Access"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'DS-38796-Y5D0';
        }
        field(16008331; "Generate EFT"; Boolean)
        {
            Caption = 'Generate EFT';
            Description = 'HOSEFT01';
        }
    }
}

