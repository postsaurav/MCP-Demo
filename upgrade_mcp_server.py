# upgrade_mcp_server.py
from mcp.server.fastmcp import FastMCP

mcp = FastMCP("Upgrade Assistant")

@mcp.tool()
def suggest_rewrite(legacy: str) -> str:
    if "CALCFIELDS" in legacy:
        return legacy.replace("CALCFIELDS", "SetAutoCalcFields")
    return "No upgrade needed."

if __name__ == "__main__":
    mcp.run(transport="stdio")
