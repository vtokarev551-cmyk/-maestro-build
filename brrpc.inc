stock SendGamePanel(playerid, panelType, time, value1, value2, value3 = 0) {
    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT8, 4);
    BS_WriteValue(bs, PR_UINT8, panelType);
    BS_WriteValue(bs, PR_UINT8, time);
    BS_WriteValue(bs, PR_UINT16, value1);
    BS_WriteValue(bs, PR_UINT16, value2);
    if ((panelType & 4) == 0) {
        BS_WriteValue(bs, PR_UINT16, value3);
    }
    PR_SendRPC(bs, playerid, 168, PR_HIGH_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
}
CMD:gamepanel(playerid, params[]) {
    new type, time, v1, v2, v3;
    if (sscanf(params, "iiiii", type, time, v1, v2, v3)) return SendClientMessage(playerid, -1, "Использование: /gamepanel [type] [time] [val1] [val2] [val3]");
    SendGamePanel(playerid, type, time, v1, v2, v3);
    return 1;
}

stock SendTouchButtonTexture(playerid, buttonId, bool:active) 
{
    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT8, 45);
    BS_WriteValue(bs, PR_UINT8, buttonId);
    BS_WriteValue(bs, PR_UINT8, active ? 1 : 0);
    PR_SendRPC(bs, playerid, 168, PR_HIGH_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
}
CMD:touchbutton(playerid, params[]) {
    new btn, act;
    if (sscanf(params, "ii", btn, act)) return SendClientMessage(playerid, -1, "Использование: /touchbutton [0-3] [0/1]");
    SendTouchButtonTexture(playerid, btn, act ? true : false);
    return 1;
}

stock SendTimecyclePreset(playerid, preset) {
    preset = FelixGraphics_Resolve(playerid, preset);
    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT8, 50, PR_UINT8, preset);
    PR_SendRPC(bs, playerid, 168, PR_HIGH_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
}
CMD:timecycle(playerid, params[]) {
    new pr;
    if (sscanf(params, "i", pr)) return SendClientMessage(playerid, -1, "Использование: /timecycle [preset]");
    SendTimecyclePreset(playerid, pr);
    return 1;
}

stock SendDailyCase(playerid, statse, maxvalue) {
    // state: 0 - выключено, 1 - включено, 2 - активно
    new BitStream:bs = BS_New();
    BS_WriteValue(bs,
        PR_UINT8, 54,
        PR_UINT8, statse,
        PR_UINT16, maxvalue
    );
    PR_SendRPC(bs, playerid, 168, PR_HIGH_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
}
CMD:dailycase(playerid, params[]) {
    new st, maxv;
    if (sscanf(params, "ii", st, maxv)) return SendClientMessage(playerid, -1, "Использование: /dailycase [state 0-2] [maxvalue]");
    SendDailyCase(playerid, st, maxv);
    return 1;
}

stock SendBlackpassPoints(playerid, points) {
    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT8, 55, PR_UINT16, points);
    PR_SendRPC(bs, playerid, 168, PR_HIGH_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
}
CMD:blackpa(playerid, params[]) {
    new pts;
    if (sscanf(params, "i", pts)) return SendClientMessage(playerid, -1, "Использование: /blackpass [points]");
    SendBlackpassPoints(playerid, pts);
    return 1;
}

stock SendEventButton(playerid, bool:enable) {
    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT8, 60, PR_UINT8, enable ? 1 : 0);
    PR_SendRPC(bs, playerid, 168, PR_HIGH_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
}
CMD:eventbutton(playerid, params[]) {
    new en;
    if (sscanf(params, "i", en)) return SendClientMessage(playerid, -1, "Использование: /eventbutton [0/1]");
    SendEventButton(playerid, en ? true : false);
    return 1;
}

stock SendVignette(playerid, bool:enable, color = 0, Float:intensity = 1.0, Float:param2 = 0.0, param3 = 0, param4 = 0) {
    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT8, 58);
    if (enable) {
        BS_WriteValue(bs, PR_UINT32, color);
        BS_WriteValue(bs, PR_FLOAT, intensity);
        BS_WriteValue(bs, PR_FLOAT, param2);
        BS_WriteValue(bs, PR_UINT8, param3);
        BS_WriteValue(bs, PR_UINT8, param4);
    } else {
        BS_WriteValue(bs, PR_UINT32, 0); // цвет 0 отключает
    }
    PR_SendRPC(bs, playerid, 168, PR_HIGH_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
}

CMD:vignette(playerid, params[]) {
    new en, col;
    new Float:int, Float:p2;
    new p3, p4;
    if (sscanf(params, "iififii", en, col, int, p2, p3, p4)) return SendClientMessage(playerid, -1, "Использование: /vignette [0/1] [color] [intensity] [param2] [param3] [param4]");
    SendVignette(playerid, en ? true : false, col, int, p2, p3, p4);
    return 1;
}

stock CuffPlayerRPC(playerid, bool:status)
{
    new BitStream:bitstream = BS_New();

    BS_WriteValue(bitstream, PR_UINT8, 63); 
    BS_WriteValue(bitstream, PR_INT8, status ? 1 : -1);  

    PR_SendRPC(bitstream, playerid, 168, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bitstream);
}

stock SendClearChat(playerid)
{
    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT8, 44);
    PR_SendRPC(bs, playerid, 168, PR_HIGH_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
}

stock SetVehicleDriftForPlayer(playerid, vehicleid, bool:enable)
{
    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT8, 5);
    BS_WriteValue(bs, PR_UINT16, vehicleid);
    BS_WriteValue(bs, PR_UINT8, enable);

    PR_SendRPC(bs, playerid, 168, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
    return 1;
}

stock SendCarMod(playerid, operation, vehicleid, param) {

    new BitStream:bs = BS_New();
    BS_WriteValue(bs,
        PR_UINT8, 15,
        PR_UINT8, operation,
        PR_UINT16, vehicleid,
        PR_UINT16, param
    );
    PR_SendRPC(bs, playerid, 168, PR_HIGH_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
}

stock SetGreenZoneForPlayer(playerid, value)
{
    if (!IsPlayerConnected(playerid)) return 0;

    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT8, 6);
    BS_WriteValue(bs, PR_UINT16, playerid);
    BS_WriteValue(bs, PR_UINT8, value);
    PR_SendRPC(bs, playerid, 168, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
    return 1;
}

stock DrawGPSLineForPlayer(playerid, Float:x1, Float:y1, Float:z1, Float:x2, Float:y2, Float:z2)
{
    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT8, 26);
    BS_WriteValue(bs, PR_FLOAT, x1);
    BS_WriteValue(bs, PR_FLOAT, y1);
    BS_WriteValue(bs, PR_FLOAT, z1);
    BS_WriteValue(bs, PR_FLOAT, x2);
    BS_WriteValue(bs, PR_FLOAT, y2);
    BS_WriteValue(bs, PR_FLOAT, z2);
    BS_WriteValue(bs, PR_UINT32, 0xFFFF5252FF);
    PR_SendRPC(bs, playerid, 168, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);

    SetPlayerGPSWithoutLine(playerid, 55, x1, y1, z1, "");
}

stock SetPlayerGPSPoint(playerid, Float:x, Float:y, Float:z, color = 0xFF5252FF)
{
    new BitStream:bs = BS_New();

    BS_WriteValue(bs, PR_UINT8, 0x1A);

    BS_WriteValue(bs, PR_UINT32, color);

    BS_WriteValue(bs, PR_FLOAT, x);
    BS_WriteValue(bs, PR_FLOAT, y);
    BS_WriteValue(bs, PR_FLOAT, z);

    PR_SendRPC(bs, playerid, 168, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);

    return 1;
}

stock ToggleInteractionWindow(playerid, bool:toggle)
{
    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT8, 2);
    BS_WriteValue(bs, PR_UINT8, toggle);

    PR_SendRPC(bs, playerid, 168, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
    return 1;
}

stock SetVehicleNeonForPlayer(playerid, vehicleid, color1, color2, color3)
{
	new BitStream:bs = BS_New();
	BS_WriteValue(bs, PR_UINT16, vehicleid);
	BS_WriteValue(bs, PR_UINT8, 9);

	BS_WriteValue(bs, PR_UINT32, color1);
	BS_WriteValue(bs, PR_UINT32, color2);
	BS_WriteValue(bs, PR_UINT32, color3);

	PR_SendRPC(bs, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
	BS_Delete(bs);
}

stock SetVehicleCollapseForPlayer(playerid, vehicleid, front, rear)
{
    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT16, vehicleid);
    BS_WriteValue(bs, PR_UINT8, 10); 
	
	BS_WriteValue(bs, PR_UINT32, (front));
	BS_WriteValue(bs, PR_UINT32, (rear));
	
    
    PR_SendRPC(bs, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
}

stock SetVehicleSuspensionForceForPlayer(playerid, vehicleid, bias)
{
    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT16, vehicleid);
    BS_WriteValue(bs, PR_UINT8, 1); 
    new packed = _:bias; 
    BS_WriteValue(bs, PR_UINT32, packed);
    PR_SendRPC(bs, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    printf("send force player packed %f, vehicle id %d, playerid %d", packed, vehicleid, playerid);
    BS_Delete(bs);	
}

stock SetVehicleSuspensionBiasForPlayer(playerid, vehicleid, bias)
{
    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT16, vehicleid);
    BS_WriteValue(bs, PR_UINT8, 2); 
	new packed = _:bias; 
	BS_WriteValue(bs, PR_UINT32, packed);
    PR_SendRPC(bs, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
}

stock SetVehicleWheelSizeForPlayer(playerid, vehicleid, size)
{
    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT16, vehicleid);
    BS_WriteValue(bs, PR_UINT8, 3);
    BS_WriteValue(bs, PR_FLOAT, float(size));
    PR_SendRPC(bs, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
}

stock SetVehicleWheelAddForPlayer(playerid, vehicleid, front, rear)
{
    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT16, vehicleid);
    BS_WriteValue(bs, PR_UINT8, 17);

    BS_WriteValue(bs, PR_UINT32, (front));
    BS_WriteValue(bs, PR_UINT32, (rear));

    PR_SendRPC(bs, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
}

stock SetVehicleTonerForPlayer(playerid, vehicleid, ft, rr)
{
    new BitStream:bitstream = BS_New();
    BS_WriteValue(bitstream, PR_UINT16, vehicleid);
    BS_WriteValue(bitstream, PR_UINT8, 0);

    BS_WriteValue(bitstream, PR_UINT32, ft);
    BS_WriteValue(bitstream, PR_UINT32, rr);
    BS_WriteValue(bitstream, PR_UINT32, ft);
    BS_WriteValue(bitstream, PR_UINT32, rr);

    PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bitstream);
}

stock PlayAudioStreamURL(playerid, const url[])
{
    new BitStream:bs = BS_New();
    new len = strlen(url);

    BS_WriteValue(bs, PR_INT32, 1);
    BS_WriteValue(bs, PR_UINT8, len);
    BS_WriteValue(bs, PR_STRING, url);
    BS_WriteValue(bs, PR_INT32, 0);
    BS_WriteValue(bs, PR_FLOAT, 1.0);
    BS_WriteValue(bs, PR_UINT8, 0);

    PR_SendRPC(bs, playerid, 41, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
}

stock StopAudioStream(playerid)
{
    new BitStream:bs = BS_New();

    BS_WriteValue(bs, PR_INT32, 1);
    BS_WriteValue(bs, PR_UINT8, 0);
    BS_WriteValue(bs, PR_INT32, 0);
    BS_WriteValue(bs, PR_FLOAT, 0.0);
    BS_WriteValue(bs, PR_UINT8, 1);

    PR_SendRPC(bs, playerid, 41, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
}

stock SetVehicleMaxSpeedFP(playerid, vehicleid, Float:speed)
{
    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT16, vehicleid);
    BS_WriteValue(bs, PR_UINT8, 4);

    BS_WriteValue(bs, PR_FLOAT, speed);

    PR_SendRPC(bs, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
}

stock SetVehicleAccelerationFP(playerid, vehicleid, Float:acceleration = 0.0)
{
	new BitStream:bitstream = BS_New();
	BS_WriteValue(bitstream, PR_UINT16, vehicleid);
	BS_WriteValue(bitstream, PR_UINT8, 5);

	BS_WriteValue(bitstream, PR_FLOAT, acceleration);

	PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
	BS_Delete(bitstream);
}

stock SetVehicleBrakePF(playerid, vehicleid, Float:brake = 0.0)
{
	new BitStream:bitstream = BS_New();
	BS_WriteValue(bitstream, PR_UINT16, vehicleid);
	BS_WriteValue(bitstream, PR_UINT8, 6);

	BS_WriteValue(bitstream, PR_FLOAT, brake);

	PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
	BS_Delete(bitstream);
}

stock SetVehicleVinylForPlayer(playerid, vehicleid, texture[])
{
	new BitStream:bitstream = BS_New();
	BS_WriteValue(bitstream, PR_UINT16, vehicleid);
	BS_WriteValue(bitstream, PR_UINT8, 12);

	BS_WriteValue(bitstream, PR_UINT8, strlen(texture));
	BS_WriteValue(bitstream, PR_STRING, texture);

	PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
	BS_Delete(bitstream);
}

stock SetVehicleChipTuneForPlayer(playerid, vehicleid, type)
{
    new BitStream:bitstream = BS_New();
    BS_WriteValue(bitstream, PR_UINT16, vehicleid);
    BS_WriteValue(bitstream, PR_UINT8, 20);

    BS_WriteValue(bitstream, PR_UINT32, type);

    PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bitstream);
}

stock SetVehicleHighLightForPlayer(playerid, vehicleid, type)
{
    new BitStream:bitstream = BS_New();
    BS_WriteValue(bitstream, PR_UINT16, vehicleid);
    BS_WriteValue(bitstream, PR_UINT8, 22);

    BS_WriteValue(bitstream, PR_UINT8, type);

    PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bitstream);
}

stock SetVehicleLaunchControlFP(playerid, vehicleid, type)
{
	new BitStream:bitstream = BS_New();
	BS_WriteValue(bitstream, PR_UINT16, vehicleid);
	BS_WriteValue(bitstream, PR_UINT8, 23);

	BS_WriteValue(bitstream, PR_UINT8, type);

	PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
	BS_Delete(bitstream);
}

stock SetVehicleHydraulicsForPlayer(playerid, vehicleid, type)
{
	new BitStream:bitstream = BS_New();
	BS_WriteValue(bitstream, PR_UINT16, vehicleid);
	BS_WriteValue(bitstream, PR_UINT8, 21);

	BS_WriteValue(bitstream, PR_UINT8, type);

	PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
	BS_Delete(bitstream);
}

stock SetVehicleStroboscopeForPlayer(playerid, vehicleid, type)
{
	new BitStream:bitstream = BS_New();
	BS_WriteValue(bitstream, PR_UINT16, vehicleid);
	BS_WriteValue(bitstream, PR_UINT8, 19);

	BS_WriteValue(bitstream, PR_UINT32, type);

	PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
	BS_Delete(bitstream);
}

stock ShowPlayerBackground(playerid, showtime, waittime, hidetime)
{
	new BitStream:bitstream = BS_New();
	BS_WriteValue(bitstream, PR_UINT8, 13);

	BS_WriteValue(bitstream, PR_UINT32, showtime);
	BS_WriteValue(bitstream, PR_UINT32, waittime);
	BS_WriteValue(bitstream, PR_UINT32, hidetime);

	PR_SendRPC(bitstream, playerid, 168, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
	BS_Delete(bitstream);
}

stock SetVehicleColorForPlayer(playerid, vehicleid, body, wheel)
{
	new BitStream:bitstream = BS_New();
	BS_WriteValue(bitstream, PR_UINT16, vehicleid);
	BS_WriteValue(bitstream, PR_UINT8, 18);
	BS_WriteValue(bitstream, PR_UINT32, body);
	BS_WriteValue(bitstream, PR_UINT32, wheel);
	BS_WriteValue(bitstream, PR_UINT32, wheel);
	BS_WriteValue(bitstream, PR_UINT32, body); 

	PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
	printf("set vehicle color");
	BS_Delete(bitstream);
}

stock SetVehicleColorHexForPlayers(playerid, vehicleid, body, wheel)
{
	new BitStream:bitstream = BS_New();
	BS_WriteValue(bitstream, PR_UINT16, vehicleid);
	BS_WriteValue(bitstream, PR_UINT8, 18);
	BS_WriteValue(bitstream, PR_UINT32, body);
	BS_WriteValue(bitstream, PR_UINT32, wheel);
	BS_WriteValue(bitstream, PR_UINT32, wheel);
	BS_WriteValue(bitstream, PR_UINT32, body); 

	PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
	printf("set vehicle color");
	BS_Delete(bitstream);
}

stock SetVehicleLightsColorForPlayers(playerid, vehicleid, light)
{
	new BitStream:bitstream = BS_New();
	BS_WriteValue(bitstream, PR_UINT16, vehicleid);
	BS_WriteValue(bitstream, PR_UINT8, 8);
	BS_WriteValue(bitstream, PR_UINT32, light); 

	PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
	BS_Delete(bitstream);
}

stock SetVehicleNumberPlateForPlayer(playerid, vehicleid, type, number[], region[])
{
    new BitStream:bitstream = BS_New();
    BS_WriteValue(bitstream, PR_UINT8, 7);

    BS_WriteValue(bitstream, PR_UINT16, vehicleid);

    BS_WriteValue(bitstream, PR_UINT8, type);

    BS_WriteValue(bitstream, PR_UINT8, strlen(number));
    BS_WriteValue(bitstream, PR_STRING, number);

    BS_WriteValue(bitstream, PR_UINT8, strlen(region));
    BS_WriteValue(bitstream, PR_STRING, region);

    PR_SendRPC(bitstream, playerid, 168, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bitstream);
}

stock SetVehicleSirenForPlayer(playerid, vehicleid, type)
{
	new BitStream:bitstream = BS_New();
	BS_WriteValue(bitstream, PR_UINT16, vehicleid);
	BS_WriteValue(bitstream, PR_UINT8, 26);

	BS_WriteValue(bitstream, PR_UINT8, type);

	PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
	BS_Delete(bitstream);
}

stock SetPlayerGreenZoneFP(playerid, status)
{
    new BitStream:bitstream = BS_New();

    BS_WriteValue(bitstream, PR_UINT8, 6);
    BS_WriteValue(bitstream, PR_UINT8, status);

    PR_SendRPC(bitstream, playerid, 168, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
}

stock SetVehicleSpeedometerInfoFP(playerid, vehicleid, Float:fuel = 52.0, Float:mileage = 1488.0)
{
	new BitStream:bitstream = BS_New();
	BS_WriteValue(bitstream, PR_UINT16, vehicleid);
	BS_WriteValue(bitstream, PR_UINT8, 14);

	BS_WriteValue(bitstream, PR_UINT32, fuel);
	BS_WriteValue(bitstream, PR_UINT32, mileage);

	PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
	BS_Delete(bitstream);
}

stock SetVehicleClearanceForPlayer(playerid, vehicleid, clearance)
{
    new BitStream:bitstream = BS_New();
    BS_WriteValue(bitstream, PR_UINT16, vehicleid);
    BS_WriteValue(bitstream, PR_UINT8, 1);

    new Float:change = clearance / 50.0;
    BS_WriteValue(bitstream, PR_FLOAT, change);

    PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bitstream);
}

stock SetVehicleSeparateClearanceFP(playerid, vehicleid, clearance)
{
    new BitStream:bitstream = BS_New();
    BS_WriteValue(bitstream, PR_UINT16, vehicleid);
    BS_WriteValue(bitstream, PR_UINT8, 2);

    new Float:change = clearance / 100.0;
    BS_WriteValue(bitstream, PR_FLOAT, change);

    PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bitstream);
}

stock SetVehicleWheelRadiusFP(playerid, vehicleid, radius)
{
    new BitStream:bitstream = BS_New();
    BS_WriteValue(bitstream, PR_UINT16, vehicleid);
    BS_WriteValue(bitstream, PR_UINT8, 3);

    BS_WriteValue(bitstream, PR_UINT32, (radius));

    PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bitstream);
}

stock SetVehicleWheelAlignmentFP(playerid, vehicleid, front, rear)
{
    new BitStream:bitstream = BS_New();
    BS_WriteValue(bitstream, PR_UINT16, vehicleid);
    BS_WriteValue(bitstream, PR_UINT8, 10);

    new Float:change;
    change = front / -200.0;
    BS_WriteValue(bitstream, PR_FLOAT, change);
    change = rear / -200.0;
    BS_WriteValue(bitstream, PR_FLOAT, change);

    PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bitstream);
}

stock SetVehicleWheelDepartureFP(playerid, vehicleid, front, rear)
{
    new BitStream:bitstream = BS_New();
    BS_WriteValue(bitstream, PR_UINT16, vehicleid);
    BS_WriteValue(bitstream, PR_UINT8, 16);

    BS_WriteValue(bitstream, PR_UINT32, (front));
	BS_WriteValue(bitstream, PR_UINT32, (rear));

    PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bitstream);
}

stock SetVehicleWheelWidthFP(playerid, vehicleid, front, rear)
{
    new BitStream:bitstream = BS_New();
    BS_WriteValue(bitstream, PR_UINT16, vehicleid);
    BS_WriteValue(bitstream, PR_UINT8, 17);

    new Float:change;
    change = (front / 80.0) + 0.5;
    BS_WriteValue(bitstream, PR_FLOAT, change);
    change = (rear / 80.0) + 0.5;
    BS_WriteValue(bitstream, PR_FLOAT, change);

    PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bitstream);
}

stock SetVehicleHornSoundForPlayer(playerid, vehicleid, horn_id)
{
    new BitStream:bitstream = BS_New();
    BS_WriteValue(bitstream, PR_UINT16, vehicleid);
    BS_WriteValue(bitstream, PR_UINT8, 15);

    BS_WriteValue(bitstream, PR_UINT8, horn_id);

    PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bitstream);
}

stock SetVehicleExhaustForPlayer(playerid, vehicleid, type)
{
    new BitStream:bitstream = BS_New();
    BS_WriteValue(bitstream, PR_UINT16, vehicleid);
    BS_WriteValue(bitstream, PR_UINT8, 24);

    BS_WriteValue(bitstream, PR_UINT16, type);

    PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bitstream);
}

stock SetVehicleEnableSirenForPlayer(playerid, vehicleid, type)
{
    new BitStream:bitstream = BS_New();
    BS_WriteValue(bitstream, PR_UINT16, vehicleid);
    BS_WriteValue(bitstream, PR_UINT8, 27);

    BS_WriteValue(bitstream, PR_UINT8, type);

    PR_SendRPC(bitstream, playerid, 167, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bitstream);
}

stock SetVehicleBodyKitsForPlayer(playerid, vehicleid, type, id)
{
    new BitStream:bitstream = BS_New();
    BS_WriteValue(bitstream, PR_UINT8, 15);

    BS_WriteValue(bitstream, PR_UINT16, vehicleid);

    BS_WriteValue(bitstream, PR_UINT8, type);
    BS_WriteValue(bitstream, PR_UINT32, id);

	PR_SendRPC(bitstream, playerid, 168, PR_LOW_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bitstream);
}

stock SendCreateWayPoint(playerid, waypoint_id, Float:x, Float:y, Float:z, icon_id, color, Float:dist, interior)
{
    new BitStream:bs = BS_New();
    BS_WriteValue
    (
        bs,
        PR_UINT16, waypoint_id,
        PR_FLOAT, x,
        PR_FLOAT, y,
        PR_FLOAT, z,
        PR_UINT32, icon_id,
        PR_UINT32, color,
        PR_FLOAT, dist,
        PR_UINT8, interior
    );

    PR_SendRPC(bs, playerid, 169, PR_HIGH_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
}

stock SendDestroyWayPoint(playerid, waypoint_id)
{
    new BitStream:bs = BS_New();
    BS_WriteValue(bs, PR_UINT16, waypoint_id);
    PR_SendRPC(bs, playerid, 170, PR_HIGH_PRIORITY, PR_RELIABLE_ORDERED);
    BS_Delete(bs);
    return 1;
}