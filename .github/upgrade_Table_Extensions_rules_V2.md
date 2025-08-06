# Rules to remember while upgrading table extensions

## Object Naming Conventions

### Use all standard best practices while upgrading code from Microsoft MCP Server

### Every table extension name should start with EDC as Prefix and the object name CANNOT BE MORE than 30 characters. If it is more than 30 characters trim Object Name logically

#### Example

| Generated Object Name | Correct Object Name |
| --- | --- |
| tableextension 50055 tableextension50055 extends "Detailed Cust. Ledg. Entry" | tableextension 50055 “EDC Detailed Cust. Ledg. Entry” extends "Detailed Cust. Ledg. Entry" |
| tableextension 50038 tableextension50038 extends "Bank Acc. Reconciliation Line" | tableextension 50038 "EDC Bank Acc. Recon. Line" extends "Bank Acc. Reconciliation Line" |
| tableextension 50063 tableextension50063 extends Contact | tableextension 50063 “EDC Contact” extends Contact |