public OnIncomingRPC(playerid, rpcid, BitStream:bs)
{
   // printf("INCOMING RPC: %d", rpcid);
	if(rpcid == 128)
	{
		new action;
        new id;
		new damage;
        if(!BS_ReadUint32(bs, action))
        {
            return 1;
        }
		if(action == 22)
        {
			printf("INCOMING DAMAGE:");
		}
        if(action == 1)
        {
			printf("INCOMING DAMAGE:");
			if(!BS_ReadUint16(bs, id))
            {
                return 1;
            }
			if(!BS_ReadUint32(bs, damage))
            {
                return 1;
            }
			printf("INCOMING DAMAGE: %d HP for ID: %d", id, damage);
		}
	}
    if(rpcid == 97)
    {
        new action, action2;
        new actionSubtype, actionSubtype2;

        if(!BS_ReadUint32(bs, action))
        {
            return 1;
        }
        if(!BS_ReadUint16(bs, action2))
        {
            return 1;
        }
		if(!BS_ReadUint8(bs, actionSubtype))
        {
            return 1;
        }
     //   printf("rpcid 97, uint32 action: %d, uint8 actionSubtype: %d, action2: %d", action, actionSubtype, action2);
		
        if(action2 == 1)
		{
			new vehicleid;
			new turnStatus;
            //ShowNotification(playerid, 2, 5, -1, -1, "bsbsbsbs", "");

			if(!BS_ReadUint16(bs, vehicleid)) return 1;
			if(!BS_ReadUint32(bs, turnStatus)) return 1;
          //  printf("vehcileid: %d, turnstatus: %d", vehicleid, turnStatus);

			if(vehicleid <= 0 || vehicleid >= MAX_VEHICLES) return 1;
			if(!IsValidVehicle(vehicleid)) return 1;
			if(GetPlayerVehicleID(playerid) != vehicleid) return 1;
			if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return 1;
			if(turnStatus < 1 || turnStatus > 3) return 1;

			if(TurnSignalState[vehicleid] == turnStatus && TurnSignalDriver[vehicleid] == playerid)
			{
				StopVehicleTurnSignal(vehicleid);
				printf("[TurnSignal] Player %d turned OFF turn signal on vehicle %d", playerid, vehicleid);
				g_PlayerDvPovorotnikStatus[playerid] = 2;
			}
			else
			{
				StopVehicleTurnSignal(vehicleid);
				StartVehicleTurnSignal(playerid, vehicleid, turnStatus);

				if(g_PlayerTestActive[playerid])
				{
					if(turnStatus == 2)
					{
						g_PlayerDvPovorotnikStatus[playerid] = 2;
					}
					else if(turnStatus == 1)
					{
						g_PlayerDvPovorotnikStatus[playerid] = 1;
					}
				}
				
				new statusText[16];
				if(turnStatus == 1) statusText = "RIGHT";
				else if(turnStatus == 2) statusText = "LEFT";
				else if(turnStatus == 3) statusText = "HAZARD";
				
				printf("[TurnSignal] Player %d turned ON %s turn signal on vehicle %d (Model: %d)", 
					playerid, statusText, vehicleid, GetVehicleModel(vehicleid));
			}
			return 1;
		}
       
        if(action == 1)
        {
            new vehicleid, vehicleid2, vehicleid3;
            new Float:damage;
            new damagedPiece;

            if(!BS_ReadUint16(bs, vehicleid)) return 1;
            if(!BS_ReadFloat(bs, damage)) return 1;
            if(!BS_ReadUint16(bs, damagedPiece)) return 1;

            printf("[VehicleDamage] VehicleID: %d, Damage: %.2f, DamagedPiece: %d, vehicleid2: %d, vehicleid3: %d", vehicleid, damage, damagedPiece, vehicleid2, vehicleid3);

            new Float: hp;

		    GetVehicleHealth(vehicleid, hp);
       
            hp -= damage;

            if(hp < 250.0) hp = 250.0;
            if(hp > 1000.0) hp = 1000.0;

            
            SetVehicleHealth(vehicleid, hp);
            if(hp <= 320.0 && GetVehicleParam(vehicleid, V_ENGINE) == 1)
            {
                SetVehicleParam(vehicleid, V_ENGINE, 0);
                ShowNotification(playerid, 2, 5, 0, 0, "Двигатель был заглушен!", " ");
            }
                SetVehicleData(vehicleid, V_HEALTH, hp);
            }

        if(action == 14)
        {
            switch(actionSubtype)
            {
                case 0:
                {
                    DonateBlackPassTasks(playerid);
                }
                case 1:
                {
                    DonateBlackPassTasks(playerid);
                }
                case 2:
                {
                    callcmd::donate(playerid);
                }
				case 4:
                {
                    ShowTabletGUI(playerid);
                }
            }
        }

        switch(action)
        {
            case 4:
            {
                ShowVehicleRadial(playerid);
            }
            case 18:
            {
                if(IsPlayerNearMikhail(playerid))
                {
                    return callcmd::quest(playerid, "");
                }
               	if(IsPlayerNearContainer(playerid))
               	{
                   	return callcmd::cont(playerid, "");
                }
                if(IsPlayerAtATM(playerid))
                {
                	ShowPlayerATM(playerid);
                } 
				if(IsPlayerAreaDv(playerid))
				{
					return SekretarTutor(playerid);
				}

                if(IsPlayerNearHelper(playerid))
                {
                    return callcmd::help(playerid, "");
                }

                if(!IsPlayerAtATM(playerid))
                {
                    new pi_target = PI_GetNearestPlayer(playerid, 3.0);
                    if(pi_target != INVALID_PLAYER_ID) return ShowPlayerInteractMenu(playerid, pi_target);
                }
            }
        }
        return 1;
    }
    return 1;
}