// Welcome to your new AL extension.
// Remember that object names and IDs should be unique across all extensions.
// AL snippets start with t*, like tpageext - give them a try and happy coding!

namespace DefaultPublisher.ALProject3;

using Microsoft.Sales.Customer;
using System.Utilities;

pageextension 50100 CustomerListExt extends "Customer List"
{
    trigger OnOpenPage();
    var
        SelectDate: Record Date;
    begin
        Message('App published: Hello world');
        Rec.CALCFIELDS(Amount);
        page.Run(0, SelectDate);
    end;
}