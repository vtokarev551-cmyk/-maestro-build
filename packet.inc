stock SendPacketToClient(playerid, guiid, Node:json)
{
    if(guiid==33){new t;JSON_GetInt(json,"t",t);if(t==19)JSON_GetInt(json,"s",g_felix_inv_reply[playerid]);}
    if(guiid==33) {
        new opened; JSON_GetInt(json,"o",opened);
        if(opened==1) {
            new Node:items; JSON_GetArray(json,"it",items);
            if(items!=Node:0) {
                new rev=++g_felix_inv_revision[playerid];
                JSON_SetInt(json,"iv",rev);
                // Dedicated bridge preserves metadata even if a native inventory parser filters keys.
                new Node:sync=JSON_Object("t",JSON_Int(9128),"iv",JSON_Int(rev));
                SendPacketToClient(playerid,22,sync);JSON_Cleanup(sync);
            }
        }
    }
    if(guiid == 38 || guiid == 50)
    {
        new opened; JSON_GetInt(json, "o", opened);
        if(opened == 1) FelixSession_State(playerid, false);
        new closed; JSON_GetInt(json, "c", closed);
        if(closed == 1) FelixSession_EnterWorld(playerid);
    }
    FelixSession_Capture(playerid, guiid, json);
    FelixShop_OnReply(playerid, guiid, json);
    new BitStream:bitstream = BS_New();
    BS_WriteValue(bitstream, PR_UINT8, 252);
    BS_WriteValue(bitstream, PR_UINT16, guiid);

    new data[2048];
    JSON_Stringify(json, data, sizeof(data));

    BS_WriteValue(bitstream, PR_UINT32, strlen(data));
    BS_WriteValue(bitstream, PR_STRING, data);
    PR_SendPacket(bitstream, playerid, PR_HIGH_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bitstream);
}

stock SendPacketToClientString(playerid, guiid, const data[])
{
    new BitStream:bitstream = BS_New();
    BS_WriteValue(bitstream, PR_UINT8, 252);
    BS_WriteValue(bitstream, PR_UINT16, guiid);
    BS_WriteValue(bitstream, PR_UINT32, strlen(data));
    BS_WriteValue(bitstream, PR_STRING, data);
    PR_SendPacket(bitstream, playerid, PR_HIGH_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bitstream);
}

stock ShowPlayerGUI(playerid, guiid, Node:json)
{
    JSON_SetInt(json, "o", 1);
    SendPacketToClient(playerid, guiid, json);
}

stock HidePlayerGUI(playerid, guiid)
{
	new Node:json = JSON_Object();
	JSON_SetInt(json, "c", 1);
	SendPacketToClient(playerid, guiid, json);
}