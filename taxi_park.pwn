#if defined _SYSTEM_TAXI_PARK
	#endinput
#endif
#define _SYSTEM_TAXI_PARK

#define ShowNotificationLaird ShowNotification

stock UnloadOwnableCarTrunk(vehicleid)
{
	SetTimerEx("ResetInvTrunkDanya", 500, false, "i", vehicleid);
	return 1;
}

#define TAXI_PARK_COUNT				(3)

#define TAXI_PARK_YANDEX			(0)
#define TAXI_PARK_BLACK				(1)
#define TAXI_PARK_GETT				(2)

#define TAXI_PARK_INTERIOR_ID		(1)
#define TAXI_PARK_VW_BASE			(900000)

#define TAXI_PARK_INSIDE_X			(-0.311587)
#define TAXI_PARK_INSIDE_Y			(2501.925781)
#define TAXI_PARK_INSIDE_Z			(2011.045166)
#define TAXI_PARK_INSIDE_A			(0.036637)

#define TAXI_PARK_HIRE_X			(-2.741508)
#define TAXI_PARK_HIRE_Y			(2503.736328)
#define TAXI_PARK_HIRE_Z			(2011.040039)

#define TAXI_PARK_EXIT_X			(-0.270039)
#define TAXI_PARK_EXIT_Y			(2500.643798)
#define TAXI_PARK_EXIT_Z			(2011.045166)

#define TAXI_PARK_HIRE_PICKUP_MODEL	(19132)
#define TAXI_PARK_EXIT_PICKUP_MODEL	(19132)
#define TAXI_PARK_AUTOPARK_PICKUP_MODEL (19132)

#if !defined PICKUP_ACTION_TYPE_TAXI_PARK_ENT
	#define PICKUP_ACTION_TYPE_TAXI_PARK_ENT	(1002)
#endif
#define TAXI_PARK_ACTION_EXIT		(-101)
#define TAXI_PARK_ACTION_HIRE		(-102)
#define TAXI_PARK_ACTION_AUTOPARK	(-103)

#define TAXI_PARK_COLOR_YELLOW		(0xFFFF00FF)
#define TAXI_PARK_COLOR_LIGHTBLUE	(0x00BFFFFF)
#define TAXI_PARK_COLOR_WHITE		(0xFFFFFFFF)
#define TAXI_PARK_COLOR_RED			(0xFF0000FF)
#define TAXI_PARK_COLOR_GREEN		(0x33FF33FF)

#define TAXI_PARK_PVAR_JOB			"TaxiParkJob"
#define TAXI_PARK_PVAR_VEHICLE		"TaxiParkVeh"
#define TAXI_PARK_PVAR_TIMER			"TaxiParkTimer"
#define TAXI_PARK_PVAR_ORDER			"TaxiParkOrder"
#define TAXI_PARK_PVAR_ORDER_STAGE	"TaxiParkOrderStage"
#define TAXI_PARK_PVAR_DEST_X		"TaxiParkDestX"
#define TAXI_PARK_PVAR_DEST_Y		"TaxiParkDestY"
#define TAXI_PARK_PVAR_DEST_Z		"TaxiParkDestZ"
#define TAXI_PARK_PVAR_ORDER_DIST	"TaxiParkOrderDist"
#define TAXI_PARK_PVAR_ACTOR			"TaxiParkActor"
#define TAXI_PARK_PVAR_PENDING_CAR	"TaxiParkPendingCar"
#define TAXI_PARK_PVAR_LABEL			"TaxiParkLabel"
#define TAXI_PARK_PVAR_ICON			"TaxiParkIcon"

#define TAXI_PARK_RETURN_TIME		(60)
#define TAXI_PARK_ORDER_MIN_TIME		(50)
#define TAXI_PARK_ORDER_MAX_TIME		(110)
#define TAXI_PARK_MIN_ORDER_DIST		(200.0)
#define TAXI_PARK_MIN_DEST_DIST		(400.0)
#define TAXI_PARK_PAY_PER_100M		(1000)

#define TAXI_PARK_CAR_COUNT			(3)
#define TAXI_PARK_PARKING_SPOTS		(3)

#define TAXI_PARK_NPC_COUNT			(11)
#define TAXI_PARK_DEST_COUNT			(16)

#define TAXI_PARK_NOTIFICATION_ID	(101)

#define TAXI_PARK_ORDER_GUI_ID		(17)

forward TaxiPark_Legacy_OnPlayerPickUpPickupEx(playerid, pickupid, action_type, action_id);
forward TaxiPark_ReturnVehicleTimer(playerid);
forward TaxiPark_OrderTimer(playerid);
forward TaxiPark_OnJobLoaded(playerid);
forward TaxiPark_CheckArrive(playerid);
forward TaxiPark_UpdateReturnText(playerid, seconds);
forward TaxiPark_NotificationClick(playerid, sub_id);
forward TaxiPark_OnTaxiGUI(playerid, action, company, dest_id);

forward TaxiPark_OnClientOrder(playerid, company, rate, payment, Float: x, Float: y, price, comment[]);
forward TaxiPark_CancelPlayerOrder(playerid);

enum E_TAXI_PARK_DATA
{
	TP_NAME[32],
	Float: TP_ENTER_X,
	Float: TP_ENTER_Y,
	Float: TP_ENTER_Z,
	Float: TP_ENTER_A,
	TP_LABEL_TEXT[128],
	TP_LABEL_COLOR,
	Float: TP_EXIT_X,
	Float: TP_EXIT_Y,
	Float: TP_EXIT_Z,
	Float: TP_EXIT_A,
	Float: TP_AUTOPARK_X,
	Float: TP_AUTOPARK_Y,
	Float: TP_AUTOPARK_Z,
	Float: TP_AUTOPARK_A,
	Float: TP_PARK1_X, Float: TP_PARK1_Y, Float: TP_PARK1_Z, Float: TP_PARK1_A,
	Float: TP_PARK2_X, Float: TP_PARK2_Y, Float: TP_PARK2_Z, Float: TP_PARK2_A,
	Float: TP_PARK3_X, Float: TP_PARK3_Y, Float: TP_PARK3_Z, Float: TP_PARK3_A,
	TP_PICKUP_ENTER_ID,
	TP_PICKUP_EXIT_ID,
	TP_PICKUP_HIRE_ID,
	TP_PICKUP_AUTOPARK_ID,
	TP_VIRTUAL_WORLD
};

new g_TaxiPark[TAXI_PARK_COUNT][E_TAXI_PARK_DATA] =
{
	{
		"Ya.Taxi",
		2223.925781, -1723.143432, 22.320137, 33.810165,
		"Ya.Taxi",
		TAXI_PARK_COLOR_YELLOW,
		2223.755126, -1725.831787, 21.852500, 180.160858,
		2233.586914, -1691.110351, 21.852500, 359.657806,
		2213.184814, -1734.731567, 21.075531, 129.420944,
		2216.574462, -1735.091796, 21.069419, 359.760742,
		2220.705566, -1734.672119, 21.064792, 359.760742,
		-1, -1, -1, -1, -1
	},
	{
		"Black Taxi",
		2415.988281, 1394.843750, 12.687074, 353.196075,
		"Таксопарк {000000}Black Taxi",
		TAXI_PARK_COLOR_WHITE,
		2416.136718, 1392.381958, 12.191487, 178.377014,
		2432.926025, 1401.844360, 12.043049, 269.764495,
		2427.210205, 1377.970703, 11.252395, 264.955444,
		2424.258300, 1377.980102, 11.252429, 264.955444,
		2421.168701, 1377.488281, 11.252404, 0.515543,
		-1, -1, -1, -1, -1
	},
	{
		"Gett Taxi",
		381.760650, 1372.741333, 15.491137, 236.929077,
		"Таксопарк Gett",
		TAXI_PARK_COLOR_LIGHTBLUE,
		378.398803, 1373.023193, 15.343087, 80.821083,
		385.182586, 1339.206298, 15.194649, 180.558929,
		361.930511, 1347.712036, 14.404004, 1.948105,
		362.119598, 1350.723876, 14.403999, 1.948105,
		362.322540, 1353.599121, 14.404012, 263.892333,
		-1, -1, -1, -1, -1
	}
};

new g_TaxiParkCars[TAXI_PARK_CAR_COUNT] = {466, 411, 426};
new g_TaxiParkCarNames[TAXI_PARK_CAR_COUNT][32] =
{
	"BMW M5 F90",
	"Aston Martin DB11",
	"BMW M5 E39"
};

new g_TaxiParkCarPrice[TAXI_PARK_CAR_COUNT] = {10000, 4500, 1000};

new g_TaxiParkCarClass[TAXI_PARK_CAR_COUNT][16] =
{
	"Бизнес",
	"Комфорт",
	"Эконом"
};

new g_TaxiParkCarRank[TAXI_PARK_CAR_COUNT][16] =
{
	"Бизнес",
	"Комфорт",
	"Эконом"
};

#define TAXI_COMPANY_GOV_PRICE			(3000000)
#define TAXI_COMPANY_RENT_DAY			(15000)
#define TAXI_COMPANY_SAFE_BASE			(1000000)
#define TAXI_COMPANY_SAFE_UPG			(5000000)
#define TAXI_COMPANY_STAFF_BASE			(20)
#define TAXI_COMPANY_STAFF_UPG			(40)
#define TAXI_COMPANY_CARS_BASE			(3)
#define TAXI_COMPANY_CARS_UPG			(15)

enum E_TAXI_COMPANY
{
	TC_OWNER_ID,
	TC_BALANCE,
	Float: TC_RATING,
	TC_ORDERS,
	TC_CARS,
	TC_DRIVERS,
	TC_RENT_DAYS,
	TC_PRICE_ECO,
	TC_PRICE_COM,
	TC_PRICE_BIZ,
	TC_UPG_FLEET,
	TC_UPG_STAFF,
	TC_UPG_SAFE,
	TC_UPG_GAS,
	TC_UPG_DISP,
	TC_UPG_BOOST_CD,
	TC_BOOST_PROFIT,
	TC_BOOST_EXP,
	TC_BOOST_RATING,
	TC_BOOST_DELIVERY,
	TC_BOOST_CLIENT,
	TC_BOOST_FAST
};

new g_TaxiCompany[TAXI_PARK_COUNT][E_TAXI_COMPANY];
new g_TaxiCompanyOwnerName[TAXI_PARK_COUNT][24];

new g_TaxiDriverRank[MAX_PLAYERS];
new g_TaxiAreaExit[TAXI_PARK_COUNT];
new g_TaxiAreaHire[TAXI_PARK_COUNT];
new g_TaxiAreaAutopark[TAXI_PARK_COUNT];
new g_TaxiParkBizID[TAXI_PARK_COUNT] = {-1, ...};

#define TAXI_RANK_ECO		(0)
#define TAXI_RANK_COM		(1)
#define TAXI_RANK_BIZ		(2)
#define TAXI_RANK_DEPUTY	(3)
#define TAXI_RANK_DIRECTOR	(4)

new g_TaxiRankNames[TAXI_PARK_COUNT][5][24];
new g_TaxiDriverPct[TAXI_PARK_COUNT][3]; // eco, com, biz percent to driver
new g_TaxiFleetPrice[TAXI_PARK_COUNT][TAXI_PARK_CAR_COUNT];
new g_TaxiFleetRank[TAXI_PARK_COUNT][TAXI_PARK_CAR_COUNT]; // required rank 0-2
new g_TaxiFleetClass[TAXI_PARK_COUNT][TAXI_PARK_CAR_COUNT];
new g_TaxiFleetEnabled[TAXI_PARK_COUNT][TAXI_PARK_CAR_COUNT];
new g_TaxiFleetModel[TAXI_PARK_COUNT][TAXI_PARK_CAR_COUNT];
new g_TaxiFleetName[TAXI_PARK_COUNT][TAXI_PARK_CAR_COUNT][32];


new g_TaxiDriverSkill[MAX_PLAYERS];
new Float:g_TaxiDriverRating[MAX_PLAYERS];



new Float: g_TaxiParkNpcPos[TAXI_PARK_NPC_COUNT][4] =
{
	{807.616088, 882.075500, 12.352323, 116.456741},
	{1896.671875, 2290.392578, 15.633044, 94.488922},
	{1895.777343, 2157.128417, 15.892739, 100.949737},
	{1907.715209, 2098.423828, 15.707590, 76.638473},
	{1901.683349, 2050.331054, 15.987061, 356.458068},
	{1844.823608, 2051.369873, 15.922142, 2.510913},
	{1973.291259, 1893.257202, 15.565787, 85.372970},
	{1950.688842, 1728.204956, 15.889284, 185.440017},
	{-2541.593017, 42.217430, 27.734191, 278.973846},
	{-2457.039062, 146.560745, 26.165187, 179.614120},
	{-2478.711669, 28.149408, 26.415000, 219.635543}
};

new Float: g_TaxiParkDestPos[TAXI_PARK_DEST_COUNT][4] =
{
	{-2327.418457, -175.992324, 26.805496, 322.336700},
	{-2244.730712, -296.057708, 27.581912, 264.477905},
	{-2216.264160, -297.475341, 27.878917, 272.384185},
	{-2178.774169, -240.560287, 26.617984, 351.832855},
	{-2319.576904, 73.257209, 26.525085, 96.803176},
	{-2373.531982, 57.277076, 26.587593, 183.950241},
	{-2375.809082, 32.612709, 26.577419, 177.763092},
	{-2376.391601, 6.827797, 26.566242, 174.845932},
	{-2334.160888, -13.084966, 26.426216, 265.803649},
	{1953.213012, 1718.885498, 16.003572, 54.546764},
	{1949.738891, 1753.821777, 15.397899, 37.677158},
	{1979.854614, 1746.535888, 15.738937, 0.930935},
	{1980.544799, 1777.199707, 15.624352, 345.255249},
	{1951.654296, 1809.611328, 15.564719, 47.618633},
	{1953.909057, 1896.671386, 15.557974, 9.347331},
	{2381.960937, 1666.193359, 13.750861, 53.705459}
};

#define TAXI_PARK_DELIVERY_COUNT		(23)

new Float: g_TaxiParkDeliveryPos[TAXI_PARK_DELIVERY_COUNT][4] =
{
	{-2470.138427, 69.022926, 26.418479, 230.852798},
	{-2476.728027, 52.591629, 26.415000, 270.583404},
	{-2476.891113, 25.579538, 26.416732, 263.142639},
	{-2477.479736, -0.079402, 26.419567, 271.496368},
	{-2471.212158, -18.332578, 26.462005, 327.683074},
	{-2427.725585, -42.937572, 26.422943, 355.357971},
	{-2417.581054, 9.051924, 26.597137, 269.615722},
	{-2403.405029, 94.905059, 26.372539, 182.980422},
	{-2179.138183, -89.941970, 26.759498, 105.773735},
	{-2181.497314, -69.753425, 26.727741, 97.458282},
	{-2184.773437, -51.099288, 26.665241, 101.886596},
	{-2208.257080, -41.977947, 26.696483, 177.912933},
	{-2241.403808, -42.290725, 26.751178, 176.345474},
	{-2261.043945, -40.711879, 26.751178, 176.643478},
	{-2280.747802, -40.408515, 26.754341, 185.616012},
	{-2268.248535, -73.402946, 27.008377, 275.399566},
	{-1867.150512, 420.668395, 28.365486, 14.219474},
	{-1885.657836, 463.249328, 28.571689, 22.616342},
	{-1965.123901, 511.223937, 29.087745, 21.544107},
	{-1968.791870, 471.273162, 29.643600, 196.383529},
	{-1545.252441, 680.623168, 31.490268, 181.255477},
	{-1506.273925, 629.331604, 31.458728, 207.859527},
	{-1467.975585, 646.729980, 30.977813, 221.379516}
};

new g_TaxiPark_PendingHire[MAX_PLAYERS];
new g_TaxiPark_PlayerOrderTimer[MAX_PLAYERS];
new g_TaxiPark_PlayerReturnTimer[MAX_PLAYERS];
new g_TaxiPark_AvailableOrders[MAX_PLAYERS][TAXI_PARK_NPC_COUNT];
new g_TaxiPark_AvailableOrderCount[MAX_PLAYERS];

// Shared delivery orders per taxi park (same list for all drivers in park)
#define TAXI_SHARED_MAX			(8)
enum E_TAXI_SHARED_ORDER
{
	TS_ACTIVE,			// 0 free, 1 waiting, 2 taken
	TS_NPC,
	Float: TS_TO_X,
	Float: TS_TO_Y,
	Float: TS_TO_Z,
	TS_PRICE,
	TS_TAKEN_BY
};
new g_TaxiShared[TAXI_PARK_COUNT][TAXI_SHARED_MAX][E_TAXI_SHARED_ORDER];
new g_TaxiSharedCount[TAXI_PARK_COUNT];
new g_TaxiParkGenTimer[TAXI_PARK_COUNT];

new g_TaxiPark_SelectedOrder[MAX_PLAYERS];
new g_TaxiPark_ArriveTimer[MAX_PLAYERS];

#define TAXI_PLAYER_ORDER_NONE		(0)
#define TAXI_PLAYER_ORDER_WAITING	(1)
#define TAXI_PLAYER_ORDER_ACCEPTED	(2)
#define TAXI_PLAYER_ORDER_PICKUP	(3)
#define TAXI_PLAYER_ORDER_DRIVE		(4)

enum E_TAXI_PLAYER_ORDER
{
	TPO_STATE,
	TPO_PASSENGER,
	TPO_DRIVER,
	TPO_COMPANY,
	Float: TPO_FROM_X,
	Float: TPO_FROM_Y,
	Float: TPO_FROM_Z,
	Float: TPO_TO_X,
	Float: TPO_TO_Y,
	Float: TPO_TO_Z,
	TPO_PRICE,
	TPO_PAYMENT,
	TPO_RATE
};

new g_TaxiPlayerOrder[MAX_PLAYERS][E_TAXI_PLAYER_ORDER];
new g_TaxiPendingCompany[MAX_PLAYERS];
new g_TaxiPendingDest[MAX_PLAYERS];
new Float:g_TaxiPendingToX[MAX_PLAYERS];
new Float:g_TaxiPendingToY[MAX_PLAYERS];
new Float:g_TaxiPendingToZ[MAX_PLAYERS];
new g_TaxiPendingPrice[MAX_PLAYERS];

new Float:g_TaxiGPS_public_places[][3] = {
	{-2569.206787, 2248.303710, 58.188438},
	{-2561.733398, 37.204780, 27.866283},
	{1916.5503, 2302.2786, 15.1412},
	{-286.9034, 576.8859, 12.8447}
};

new Float:g_TaxiGPS_entertainment[][3] = {
	{1334.033569, 2370.760742, 17.664188},
	{611.408325, 1693.072387, 11.243210},
	{-2378.568847, 32.216888, 26.566650}
};

new Float:g_TaxiGPS_autosalons[][3] = {
	{2477.189941, -720.067810, 12.331512},
	{1409.747558, 458.474578, 13.163024},
	{657.475830, 2661.963134, 13.516562},
	{-2243.496826, 264.510131, 24.539062},
	{-908.8949, 1182.4471, 10.7247},
	{1980.827392, -550.358337, 11.974724}
};

new Float:g_TaxiGPS_cities[][3] = {
	{2741.322753, -1434.873046, 23.814182},
	{214.106903, 819.745117, 12.132319},
	{-630.529113, 964.976379, 12.004625},
	{-1062.917114, 424.410278, 20.436664},
	{1888.277709, 2253.680419, 15.952725},
	{-2117.363281, -269.016113, 25.883516},
	{-1489.310546, 2370.496826, 57.790000},
	{-514.984130, -1594.674072, 40.964874},
	{385.337463, -1252.215576, 40.561260}
};

new Float:g_TaxiGPS_vokzals[][3] = {
	{829.268920, 799.759826, 13.029401},
	{2768.988281, -2418.091552, 20.974534},
	{1806.439086, 2518.951660, 14.819187}
};

new Float:g_TaxiGPS_berths[][3] = {
	{2310.545654, 300.313903, 2.039983},
	{2506.951171, -1253.455688, 1.436212},
	{654.545776, 168.784423, 2.081145},
	{-2530.635986, 355.645568, 2.100287}
};

new Float:g_TaxiGPS_transport[][3] = {
	{2382.080810, 1723.076171, -1.847625},
	{615.201660, 1669.412475, 12.070997},
	{-1044.015136, 2207.833740, 38.119235}
};

new Float:g_TaxiGPS_state[][3] = {
	{-2569.206787, 2248.303710, 58.188438},
	{1907.813720, -2232.832275, 11.227499},
	{2578.9482, -2416.1196, 21.9922},
	{-2399.9565, -383.9907, 29.4402},
	{-286.9034, 576.8859, 12.8447},
	{2412.250488, -1841.700439, 22.949813},
	{1731.4894, 1768.2654, 16.7501}
};

new Float:g_TaxiGPS_gangs[][3] = {
	{409.9953, 1049.5887, 12.0788},
	{1943.9056, 2164.6016, 15.2714},
	{-2405.8662, 58.9733, 26.5702}
};

new Float:g_TaxiGPS_jobs[][3] = {
	{1836.6302, -116.0337, 15.5716},
	{2760.593505, -2396.189697, 21.890625},
	{2773.839355, -2452.672607, 21.882169},
	{889.022521, 787.449279, 14.198203},
	{1795.219238, 2530.799804, 15.672040}
};

new Float:g_TaxiGPS_banks[][3] = {
	{393.282592, 758.764648, 12.034260},
	{1852.014404, 2041.454711, 15.922142},
	{2376.754882, -2143.508544, 22.000938}
};


new g_TaxiDriverOrderIdx[MAX_PLAYERS];
new g_TaxiDriverOrderCount[MAX_PLAYERS];
new g_TaxiDriverOrderType[MAX_PLAYERS][10]; 
new g_TaxiDriverOrderId[MAX_PLAYERS][10]; 
new g_TaxiDistTimer[MAX_PLAYERS];
new bool:g_TaxiDestSelected[MAX_PLAYERS];
new bool:g_TaxiCompanySelected[MAX_PLAYERS];
new g_TaxiDayTrips[MAX_PLAYERS];
new g_TaxiDayIncome[MAX_PLAYERS];
new g_TaxiDayStamp[MAX_PLAYERS];
new Float:g_TaxiDriverOrderToX[MAX_PLAYERS][10];
new Float:g_TaxiDriverOrderToY[MAX_PLAYERS][10];
new Float:g_TaxiDriverOrderToZ[MAX_PLAYERS][10];
new g_TaxiDriverOrderPrice[MAX_PLAYERS][10];

new g_TaxiDriverCarClass[MAX_PLAYERS]; // 0=eco, 1=com, 2=biz - class of rented car
new g_TaxiDriverFleetSlot[MAX_PLAYERS]; // which fleet slot is taken (-1 = none)
new g_TaxiFleetTaken[TAXI_PARK_COUNT][TAXI_PARK_CAR_COUNT]; // playerid who took it, or INVALID_PLAYER_ID
new PlayerText:g_TaxiReturnTD[MAX_PLAYERS];
new g_TaxiReturnSeconds[MAX_PLAYERS];
new g_TaxiPassengerLeaveTimer[MAX_PLAYERS];
new g_TaxiPassengerLeaveSeconds[MAX_PLAYERS];
new PlayerText:g_TaxiPassengerLeaveTD[MAX_PLAYERS];

stock TaxiPark_GetPlayerJob(playerid)
{
	new job = GetPVarInt(playerid, TAXI_PARK_PVAR_JOB);
	if(job <= 0) return -1;
	return job - 1;
}

stock TaxiPark_SetPlayerJob(playerid, park_id)
{
	SetPVarInt(playerid, TAXI_PARK_PVAR_JOB, park_id + 1);
	UpdatePlayerDatabaseInt(playerid, "taxi_park", park_id);
	if(park_id >= 0)
	{
		if(g_TaxiDriverRating[playerid] < 0.1) g_TaxiDriverRating[playerid] = 5.00;
		if(g_TaxiDriverRank[playerid] < 0) g_TaxiDriverRank[playerid] = 0;
		UpdatePlayerDatabaseInt(playerid, "taxi_rank", g_TaxiDriverRank[playerid]);
	}
	else
	{
		g_TaxiDriverRank[playerid] = 0;
		UpdatePlayerDatabaseInt(playerid, "taxi_rank", 0);
	}
	return 1;
}

stock TaxiPark_SetPlayerRank(playerid, rank)
{
	if(rank < 0) rank = 0;
	if(rank > 4) rank = 4;
	g_TaxiDriverRank[playerid] = rank;
	UpdatePlayerDatabaseInt(playerid, "taxi_rank", rank);
	return 1;
}

stock TaxiPark_RemovePlayerJob(playerid)
{
	SetPVarInt(playerid, TAXI_PARK_PVAR_JOB, 0);
	g_TaxiDriverRank[playerid] = 0;
	UpdatePlayerDatabaseInt(playerid, "taxi_park", -1);
	UpdatePlayerDatabaseInt(playerid, "taxi_rank", 0);
	TaxiPark_DestroyPlayerVehicle(playerid);
	TaxiPark_CancelOrder(playerid);
	return 1;
}

stock TaxiPark_LoadJobFromDB(playerid)
{
	if(!IsPlayerConnected(playerid)) return 0;
	if(!IsPlayerLogged(playerid)) return 0;
	new query[200];
	mysql_format(mysql, query, sizeof query,
		"SELECT `taxi_park`,`taxi_rank` FROM `accounts` WHERE `id`=%d LIMIT 1",
		GetPlayerAccountID(playerid));
	mysql_tquery(mysql, query, "TaxiPark_OnJobLoaded", "i", playerid);
	return 1;
}

public TaxiPark_OnJobLoaded(playerid)
{
	if(!IsPlayerConnected(playerid)) return 0;
	new rows = cache_num_rows();
	if(rows <= 0)
	{
		SetPVarInt(playerid, TAXI_PARK_PVAR_JOB, 0);
		g_TaxiDriverRank[playerid] = 0;
		return 1;
	}
	new park_id = cache_get_field_content_int(0, "taxi_park");
	new rank = cache_get_field_content_int(0, "taxi_rank");
	if(park_id >= 0 && park_id < TAXI_PARK_COUNT)
	{
		SetPVarInt(playerid, TAXI_PARK_PVAR_JOB, park_id + 1);
		if(rank < 0) rank = 0;
		if(rank > 4) rank = 4;
		g_TaxiDriverRank[playerid] = rank;
		if(TaxiPark_IsOwner(playerid, park_id))
			g_TaxiDriverRank[playerid] = TAXI_RANK_DIRECTOR;
	}
	else
	{
		SetPVarInt(playerid, TAXI_PARK_PVAR_JOB, 0);
		g_TaxiDriverRank[playerid] = 0;
	}
	return 1;
}

stock TaxiPark_Init()
{
	new hire_label[144], auto_label[144];
	mysql_tquery(mysql, "ALTER TABLE `accounts` ADD COLUMN IF NOT EXISTS `taxi_park` INT NOT NULL DEFAULT -1");
	mysql_tquery(mysql, "ALTER TABLE `accounts` ADD COLUMN IF NOT EXISTS `taxi_rank` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "CREATE TABLE IF NOT EXISTS `taxi_by_workk` (		`park_id` INT NOT NULL PRIMARY KEY,		`owner_id` INT NOT NULL DEFAULT 0,		`owner_name` VARCHAR(24) NOT NULL DEFAULT '',		`balance` INT NOT NULL DEFAULT 0,		`rating` FLOAT NOT NULL DEFAULT 5.0,		`orders` INT NOT NULL DEFAULT 0,		`cars` INT NOT NULL DEFAULT 0,		`rent_days` INT NOT NULL DEFAULT 0,		`price_eco` INT NOT NULL DEFAULT 100,		`price_com` INT NOT NULL DEFAULT 150,		`price_biz` INT NOT NULL DEFAULT 220,		`pct_eco` INT NOT NULL DEFAULT 70,		`pct_com` INT NOT NULL DEFAULT 70,		`pct_biz` INT NOT NULL DEFAULT 70	) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");

	// Ensure all taxi_by_workk columns exist (owner, fleet, upgrades)
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `owner_id` INT NOT NULL DEFAULT -1");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `owner_name` VARCHAR(24) NOT NULL DEFAULT ''");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `balance` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `rating` FLOAT NOT NULL DEFAULT 5.0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `orders` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `cars` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `rent_days` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `price_eco` INT NOT NULL DEFAULT 300");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `price_com` INT NOT NULL DEFAULT 500");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `price_biz` INT NOT NULL DEFAULT 750");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `pct_eco` INT NOT NULL DEFAULT 40");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `pct_com` INT NOT NULL DEFAULT 40");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `pct_biz` INT NOT NULL DEFAULT 50");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `upg_fleet` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `upg_staff` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `upg_safe` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `upg_gas` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `upg_disp` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `upg_boost_cd` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `boost_profit` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `boost_exp` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `boost_rating` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `boost_delivery` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `boost_client` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `boost_fast` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f0_en` TINYINT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f0_model` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f0_name` VARCHAR(32) NOT NULL DEFAULT ''");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f0_price` INT NOT NULL DEFAULT 1000");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f0_rank` TINYINT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f0_class` TINYINT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f1_en` TINYINT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f1_model` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f1_name` VARCHAR(32) NOT NULL DEFAULT ''");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f1_price` INT NOT NULL DEFAULT 1000");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f1_rank` TINYINT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f1_class` TINYINT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f2_en` TINYINT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f2_model` INT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f2_name` VARCHAR(32) NOT NULL DEFAULT ''");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f2_price` INT NOT NULL DEFAULT 1000");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f2_rank` TINYINT NOT NULL DEFAULT 0");
	mysql_tquery(mysql, "ALTER TABLE `taxi_by_workk` ADD COLUMN IF NOT EXISTS `f2_class` TINYINT NOT NULL DEFAULT 0");

	mysql_tquery(mysql, "CREATE TABLE IF NOT EXISTS `taxi_order_log` (		`id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,		`park_id` INT NOT NULL DEFAULT -1,		`driver_id` INT NOT NULL DEFAULT 0,		`passenger_id` INT NOT NULL DEFAULT 0,		`order_type` TINYINT NOT NULL DEFAULT 0,		`price` INT NOT NULL DEFAULT 0,		`driver_share` INT NOT NULL DEFAULT 0,		`company_share` INT NOT NULL DEFAULT 0,		`created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP	) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	mysql_tquery(mysql, "CREATE TABLE IF NOT EXISTS `taxi_driver_stats` (		`account_id` INT NOT NULL PRIMARY KEY,		`trips` INT NOT NULL DEFAULT 0,		`income` INT NOT NULL DEFAULT 0,		`skill` INT NOT NULL DEFAULT 0,		`park_id` INT NOT NULL DEFAULT -1	) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");

	CreatePickup(1239, 1, 0.0, 0.0, 0.0, 999999);

	for(new i = 0; i < TAXI_PARK_COUNT; i++)
	{
		for(new s = 0; s < TAXI_PARK_CAR_COUNT; s++)
			g_TaxiFleetTaken[i][s] = INVALID_PLAYER_ID;
		g_TaxiPark[i][TP_VIRTUAL_WORLD] = TAXI_PARK_VW_BASE + i;

		g_TaxiPark[i][TP_PICKUP_ENTER_ID] = CreatePickup(19132, 23,
			g_TaxiPark[i][TP_ENTER_X], g_TaxiPark[i][TP_ENTER_Y], g_TaxiPark[i][TP_ENTER_Z],
			0, PICKUP_ACTION_TYPE_TAXI_PARK_ENT, i);



		g_TaxiPark[i][TP_PICKUP_EXIT_ID] = CreatePickup(TAXI_PARK_EXIT_PICKUP_MODEL, 23,
			TAXI_PARK_EXIT_X, TAXI_PARK_EXIT_Y, TAXI_PARK_EXIT_Z,
			g_TaxiPark[i][TP_VIRTUAL_WORLD], TAXI_PARK_ACTION_EXIT, i);
		g_TaxiAreaExit[i] = CreateDynamicSphere(TAXI_PARK_EXIT_X, TAXI_PARK_EXIT_Y, TAXI_PARK_EXIT_Z, 1.5, g_TaxiPark[i][TP_VIRTUAL_WORLD], TAXI_PARK_INTERIOR_ID, -1);
		CreateDynamic3DTextLabel("{FFCC00}Выход", 0xFFFFFFFF,
			TAXI_PARK_EXIT_X, TAXI_PARK_EXIT_Y, TAXI_PARK_EXIT_Z + 0.4, 10.0,
			INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, g_TaxiPark[i][TP_VIRTUAL_WORLD], TAXI_PARK_INTERIOR_ID);


		g_TaxiPark[i][TP_PICKUP_HIRE_ID] = CreatePickup(TAXI_PARK_HIRE_PICKUP_MODEL, 23,
			TAXI_PARK_HIRE_X, TAXI_PARK_HIRE_Y, TAXI_PARK_HIRE_Z,
			g_TaxiPark[i][TP_VIRTUAL_WORLD], TAXI_PARK_ACTION_HIRE, i);
		g_TaxiAreaHire[i] = CreateDynamicSphere(TAXI_PARK_HIRE_X, TAXI_PARK_HIRE_Y, TAXI_PARK_HIRE_Z, 1.5, g_TaxiPark[i][TP_VIRTUAL_WORLD], -1, -1);


		format(hire_label, sizeof hire_label,
			"{FFCC00}%s\n{FFFFFF}%s {FFCC00}%s",
			"Трудоустройство",
			"Подойдите для",
			"взаимодействия");
		CreateDynamic3DTextLabel(hire_label, 0xFFFFFFFF,
			TAXI_PARK_HIRE_X, TAXI_PARK_HIRE_Y, TAXI_PARK_HIRE_Z + 0.30, 15.0,
			INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, g_TaxiPark[i][TP_VIRTUAL_WORLD], TAXI_PARK_INTERIOR_ID);

		g_TaxiPark[i][TP_PICKUP_AUTOPARK_ID] = CreatePickup(TAXI_PARK_AUTOPARK_PICKUP_MODEL, 23,
			g_TaxiPark[i][TP_AUTOPARK_X], g_TaxiPark[i][TP_AUTOPARK_Y], g_TaxiPark[i][TP_AUTOPARK_Z],
			0, TAXI_PARK_ACTION_AUTOPARK, i);
		g_TaxiAreaAutopark[i] = CreateDynamicSphere(g_TaxiPark[i][TP_AUTOPARK_X], g_TaxiPark[i][TP_AUTOPARK_Y], g_TaxiPark[i][TP_AUTOPARK_Z], 1.5, 0, -1, -1);


		format(auto_label, sizeof auto_label,
			"{FFCC00}%s\n{FFFFFF}%s {FFCC00}%s",
			"Аренда транспорта",
			"Подойдите для",
			"взаимодействия");
		CreateDynamic3DTextLabel(auto_label, 0xFFFFFFFF,
			g_TaxiPark[i][TP_AUTOPARK_X], g_TaxiPark[i][TP_AUTOPARK_Y], g_TaxiPark[i][TP_AUTOPARK_Z] + 0.30, 15.0,
			INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, 0, 0);
	}

	
	for(new c = 0; c < TAXI_PARK_COUNT; c++)
	{
		g_TaxiCompany[c][TC_OWNER_ID] = -1;
		format(g_TaxiCompanyOwnerName[c], 24, "Государство");
		g_TaxiCompany[c][TC_BALANCE] = 0;
		g_TaxiCompany[c][TC_RATING] = 5.00;
		g_TaxiCompany[c][TC_ORDERS] = 0;
		g_TaxiCompany[c][TC_CARS] = 0;
		g_TaxiCompany[c][TC_DRIVERS] = 0;
		g_TaxiCompany[c][TC_RENT_DAYS] = 27;
		g_TaxiCompany[c][TC_PRICE_ECO] = 300;
		g_TaxiCompany[c][TC_PRICE_COM] = 500;
		g_TaxiCompany[c][TC_PRICE_BIZ] = 750;
		g_TaxiCompany[c][TC_UPG_FLEET] = 0;
		g_TaxiCompany[c][TC_UPG_STAFF] = 0;
		g_TaxiCompany[c][TC_UPG_SAFE] = 0;
		g_TaxiCompany[c][TC_UPG_GAS] = 0;
		g_TaxiCompany[c][TC_UPG_DISP] = 0;
		g_TaxiCompany[c][TC_UPG_BOOST_CD] = 0;
		g_TaxiCompany[c][TC_BOOST_PROFIT] = 0;
		g_TaxiCompany[c][TC_BOOST_EXP] = 0;
		g_TaxiCompany[c][TC_BOOST_RATING] = 0;
		g_TaxiCompany[c][TC_BOOST_DELIVERY] = 0;
		g_TaxiCompany[c][TC_BOOST_CLIENT] = 0;
		g_TaxiCompany[c][TC_BOOST_FAST] = 0;
	}
	
	for(new c = 0; c < TAXI_PARK_COUNT; c++)
	{
		format(g_TaxiRankNames[c][0], 24, "%s", "Эконом");
		format(g_TaxiRankNames[c][1], 24, "%s", "Комфорт");
		format(g_TaxiRankNames[c][2], 24, "%s", "Бизнес");
		format(g_TaxiRankNames[c][3], 24, "%s", "Заместитель директора");
		format(g_TaxiRankNames[c][4], 24, "%s", "Директор");
		g_TaxiDriverPct[c][0] = 40;
		g_TaxiDriverPct[c][1] = 40;
		g_TaxiDriverPct[c][2] = 50;
		for(new v = 0; v < TAXI_PARK_CAR_COUNT; v++)
		{
			g_TaxiFleetPrice[c][v] = 1000;
			g_TaxiFleetEnabled[c][v] = 0;
			g_TaxiFleetRank[c][v] = 0;
			g_TaxiFleetClass[c][v] = 0;
			g_TaxiFleetModel[c][v] = 0;
			g_TaxiFleetName[c][v][0] = 0;
		}
	}
	TaxiPark_LoadCompanies();
	printf("[TaxiPark] загружено таксопарков: %d (пикапы + 3D-тексты созданы)", TAXI_PARK_COUNT);
	return 1;
}

stock TaxiPark_OnEnter(playerid, park_id)
{
	SetPVarInt(playerid, "player_state_pickup", false);
	if(park_id < 0 || park_id >= TAXI_PARK_COUNT) return 0;
	SetPlayerInterior(playerid, TAXI_PARK_INTERIOR_ID);
	SetPlayerVirtualWorld(playerid, g_TaxiPark[park_id][TP_VIRTUAL_WORLD]);
	SetPlayerPos(playerid, TAXI_PARK_INSIDE_X, TAXI_PARK_INSIDE_Y, TAXI_PARK_INSIDE_Z);
	SetPlayerFacingAngle(playerid, TAXI_PARK_INSIDE_A);
	// Owner of this park - ensure job is set to this park
	if(TaxiPark_IsOwner(playerid, park_id))
	{
		new job = TaxiPark_GetPlayerJob(playerid);
		if(job != park_id)
		{
			if(job != -1) TaxiPark_RemovePlayerJob(playerid);
			g_TaxiDriverRank[playerid] = TAXI_RANK_DIRECTOR;
			TaxiPark_SetPlayerJob(playerid, park_id);
		}
	}
	return 1;
}

stock TaxiPark_OnExit(playerid, park_id)
{
	SetPVarInt(playerid, "player_state_pickup", false);
	if(park_id < 0 || park_id >= TAXI_PARK_COUNT) return 0;
	if(GetPVarInt(playerid, "TaxiParkActFlood") > GetTickCount()) return 1;
	SetPVarInt(playerid, "TaxiParkActFlood", GetTickCount() + 1500);
	SetPlayerInterior(playerid, 0);
	SetPlayerVirtualWorld(playerid, 0);
	SetPlayerPos(playerid, g_TaxiPark[park_id][TP_EXIT_X], g_TaxiPark[park_id][TP_EXIT_Y], g_TaxiPark[park_id][TP_EXIT_Z]);
	SetPlayerFacingAngle(playerid, g_TaxiPark[park_id][TP_EXIT_A]);
	return 1;
}

stock TaxiPark_OnHirePickup(playerid, park_id)
{
	SetPVarInt(playerid, "player_state_pickup", false);
	if(park_id < 0 || park_id >= TAXI_PARK_COUNT) return 0;
	if(GetPVarInt(playerid, "TaxiParkActFlood") > GetTickCount()) return 1;
	SetPVarInt(playerid, "TaxiParkActFlood", GetTickCount() + 1500);
	new current_job = TaxiPark_GetPlayerJob(playerid);
	if(current_job == park_id)
	{
		SendClientMessage(playerid, -1, "{ff2400}| {ffffff}Вы уже устроены в этом таксопарке, если вы хотите уволиться введите /tmenu");
		return 1;
	}
	if(current_job != -1)
	{
		SendClientMessage(playerid, -1, "{ff2400}| {ffffff}Вы уже устроены в другом таксопарке, если вы хотите уволиться введите /tmenu");
		return 1;
	}
	g_TaxiPark_PendingHire[playerid] = park_id;
	new caption[64], info[160];
	format(caption, sizeof caption, "%s | Устроиться?", g_TaxiPark[park_id][TP_NAME]);
	format(info, sizeof info, "Вы хотите устроиться работать в %s?", g_TaxiPark[park_id][TP_NAME]);
	Dialog_Open(playerid, "TaxiPark_HireResponse", DIALOG_STYLE_MSGBOX, caption, info, "Да", "Нет");
	return 1;
}

Dialog_Response:TaxiPark_HireResponse(playerid, response, listitem, inputtext[])
{
	if(!response) return 1;
	new park_id = g_TaxiPark_PendingHire[playerid];
	if(park_id < 0 || park_id >= TAXI_PARK_COUNT) return 1;
	new current_job = TaxiPark_GetPlayerJob(playerid);
	if(current_job != -1)
	{
		if(current_job == park_id)
			SendClientMessage(playerid, -1, "{ff2400}| {ffffff}Вы уже устроены в этом таксопарке, если вы хотите уволиться введите /tmenu");
		else
			SendClientMessage(playerid, -1, "{ff2400}| {ffffff}Вы уже устроены в другом таксопарке, если вы хотите уволиться введите /tmenu");
		return 1;
	}
	g_TaxiDriverRank[playerid] = TAXI_RANK_ECO;
	TaxiPark_SetPlayerJob(playerid, park_id);
	new msg[144];
	format(msg, sizeof msg, "%s %s", "Вы успешно устроились в таксокомпанию", g_TaxiPark[park_id][TP_NAME]);
	ShowNotificationLaird(playerid, 3, 6, 0, 0, msg, "");
	ShowNotificationLaird(playerid, 3, 6, 0, 0, "Используйте команду /tmenu для ознакомления.", "");
	return 1;
}

stock TaxiPark_OnAutoparkPickup(playerid, park_id)
{
	SetPVarInt(playerid, "player_state_pickup", false);
	if(park_id < 0 || park_id >= TAXI_PARK_COUNT) return 0;
	if(GetPVarInt(playerid, "TaxiParkActFlood") > GetTickCount()) return 1;
	SetPVarInt(playerid, "TaxiParkActFlood", GetTickCount() + 1500);
	new current_job = TaxiPark_GetPlayerJob(playerid);
	// Owner of this park can always use autopark (auto-hire as director if needed)
	if(TaxiPark_IsOwner(playerid, park_id))
	{
		if(current_job != park_id)
		{
			g_TaxiDriverRank[playerid] = TAXI_RANK_DIRECTOR;
			TaxiPark_SetPlayerJob(playerid, park_id);
			current_job = park_id;
		}
	}
	else if(current_job == -1)
	{
		SendClientMessage(playerid, -1, "{ff2400}| {ffffff}Вы не устроены в таксопарк, зайдите в таксопарк и устройтесь");
		return 1;
	}
	else if(current_job != park_id)
	{
		SendClientMessage(playerid, -1, "{ff2400}| {ffffff}Вы находитесь в другом таксопарке, используйте автопарк вашего таксопарка, или увольтесь");
		return 1;
	}
	if(GetPVarInt(playerid, TAXI_PARK_PVAR_VEHICLE) != 0)
	{
		SendClientMessage(playerid, -1, "{ff2400}| {ffffff}У вас уже есть арендованный транспорт");
		return 1;
	}
	new caption[64], list[512];
	format(caption, sizeof caption, "BLACK RUSSIA | Автопарк");
	format(list, sizeof list,
		"Название\tДоступно с ранга\tКласс\tСтоимость аренды\n");
	new shown = 0;
	new map_idx[TAXI_PARK_CAR_COUNT];
	for(new i = 0; i < TAXI_PARK_CAR_COUNT; i++)
	{
		if(!g_TaxiFleetEnabled[park_id][i]) continue;
		// Skip occupied cars
		if(g_TaxiFleetTaken[park_id][i] != INVALID_PLAYER_ID && IsPlayerConnected(g_TaxiFleetTaken[park_id][i]))
			continue;
		new r = g_TaxiFleetRank[park_id][i];
		if(r < 0) r = 0; if(r > 2) r = 2;
		new c = g_TaxiFleetClass[park_id][i];
		if(c < 0) c = 0; if(c > 2) c = 2;
		format(list, sizeof list, "%s%s\t%s\t%s\t%d %s\n",
			list,
			g_TaxiFleetName[park_id][i],
			g_TaxiRankNames[park_id][r],
			g_TaxiRankNames[park_id][c],
			g_TaxiFleetPrice[park_id][i],
			"рублей");
		map_idx[shown] = i;
		shown++;
	}
	if(shown == 0)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "На данный момент свободных машин нету", "");
		return 1;
	}
	for(new m = 0; m < shown; m++)
		SetPVarInt(playerid, "TaxiRentMap", map_idx[m]); // overwrite - need per index
	SetPVarInt(playerid, "TaxiRentShown", shown);
	for(new m = 0; m < shown; m++)
	{
		new pvn[24];
		format(pvn, sizeof pvn, "TaxiRentMap%d", m);
		SetPVarInt(playerid, pvn, map_idx[m]);
	}
	SetPVarInt(playerid, TAXI_PARK_PVAR_PENDING_CAR, park_id);
	Dialog_Open(playerid, "TaxiPark_AutoparkResponse", DIALOG_STYLE_TABLIST_HEADERS, caption, list, "Выбрать", "Закрыть");
	return 1;
}

Dialog_Response:TaxiPark_AutoparkResponse(playerid, response, listitem, inputtext[])
{
	if(!response) return 1;
	new park_id = GetPVarInt(playerid, TAXI_PARK_PVAR_PENDING_CAR);
	if(park_id < 0 || park_id >= TAXI_PARK_COUNT) return 1;
	new shown = GetPVarInt(playerid, "TaxiRentShown");
	if(listitem < 0 || listitem >= shown) return 1;
	new pvn[24];
	format(pvn, sizeof pvn, "TaxiRentMap%d", listitem);
	listitem = GetPVarInt(playerid, pvn);
	if(listitem < 0 || listitem >= TAXI_PARK_CAR_COUNT) return 1;
	if(!g_TaxiFleetEnabled[park_id][listitem])
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "В таксопарке не найдено автомобилей", "");
		return 1;
	}
	if(GetPVarInt(playerid, TAXI_PARK_PVAR_VEHICLE) != 0)
	{
		SendClientMessage(playerid, -1, "{ff2400}| {ffffff}У вас уже есть арендованный транспорт");
		return 1;
	}
	new rent_price = g_TaxiFleetPrice[park_id][listitem];
	if(GetPlayerMoney(playerid) < rent_price)
	{
		new msg[96];
		format(msg, sizeof msg, "{ff2400}| {ffffff}Недостаточно средств. Нужно %d руб", rent_price);
		SendClientMessage(playerid, -1, msg);
		return 1;
	}
	new slot = random(TAXI_PARK_PARKING_SPOTS);
	new Float: px, Float: py, Float: pz, Float: pa;
	switch(slot)
	{
		case 0: { px = g_TaxiPark[park_id][TP_PARK1_X]; py = g_TaxiPark[park_id][TP_PARK1_Y]; pz = g_TaxiPark[park_id][TP_PARK1_Z]; pa = g_TaxiPark[park_id][TP_PARK1_A]; }
		case 1: { px = g_TaxiPark[park_id][TP_PARK2_X]; py = g_TaxiPark[park_id][TP_PARK2_Y]; pz = g_TaxiPark[park_id][TP_PARK2_Z]; pa = g_TaxiPark[park_id][TP_PARK2_A]; }
		default: { px = g_TaxiPark[park_id][TP_PARK3_X]; py = g_TaxiPark[park_id][TP_PARK3_Y]; pz = g_TaxiPark[park_id][TP_PARK3_Z]; pa = g_TaxiPark[park_id][TP_PARK3_A]; }
	}
	new model = g_TaxiFleetModel[park_id][listitem];
	if(model < 400) model = g_TaxiParkCars[listitem];
	new vehicleid = CreateVehicle(model, px, py, pz, pa, 1, 1, -1);
	if(vehicleid == INVALID_VEHICLE_ID || vehicleid == 0)
	{
		SendClientMessage(playerid, -1, "{ff2400}| {ffffff}Не удалось создать машину, попробуйте позже");
		return 1;
	}
	GivePlayerMoneyEx(playerid, -rent_price, "TaxiPark", true, true);
	if(g_TaxiCompany[park_id][TC_BALANCE] + rent_price <= TaxiPark_GetSafeMax(park_id))
		g_TaxiCompany[park_id][TC_BALANCE] += rent_price;
	TaxiPark_AddProfit(park_id, rent_price);
	TaxiPark_SaveCompany(park_id);
	SetVehicleVirtualWorld(vehicleid, 0);
	LinkVehicleToInterior(vehicleid, 0);
	SetPVarInt(playerid, TAXI_PARK_PVAR_VEHICLE, vehicleid);
	// Store car class and mark fleet slot taken
	new car_class = g_TaxiFleetClass[park_id][listitem];
	if(car_class < 0) car_class = 0;
	if(car_class > 2) car_class = 2;
	g_TaxiDriverCarClass[playerid] = car_class;
	g_TaxiDriverFleetSlot[playerid] = listitem;
	g_TaxiFleetTaken[park_id][listitem] = playerid;
	SetTimerEx("DelayedPutPlayerInVehicle", 150, false, "ii", playerid, vehicleid);

	new label_str[64];
	format(label_str, sizeof label_str, "Такси%c%s", 10, g_TaxiPark[park_id][TP_NAME]);
	new Text3D:label = CreateDynamic3DTextLabel(label_str, 0xFFFF00FF, 0.0, 0.0, 1.3, 30.0, INVALID_PLAYER_ID, vehicleid);
	SetPVarInt(playerid, TAXI_PARK_PVAR_LABEL, _:label);

	new icon = GetPVarInt(playerid, TAXI_PARK_PVAR_ICON);
	if(icon != 0)
		RemovePlayerMapIcon(playerid, 99);
	SetPlayerMapIcon(playerid, 99, px, py, pz, 55, 0, MAPICON_LOCAL);
	SetPVarInt(playerid, TAXI_PARK_PVAR_ICON, 99);

	new caption[72], info[512];
	format(caption, sizeof caption, "%s | Начало работы в такси", g_TaxiPark[park_id][TP_NAME]);
	format(info, sizeof info,
		"Вы начали работу на линии с агрегатором %s.\n\n\
Пожалуйста, соблюдайте все правила дорожного движения и помните:\n\
в случае нарушения правил дорожного движения или низкого рейтинга\n\
Вам будет закрыт доступ к работе в таксопарке.\n\n\
- /tord для ознакомления со списком заказов",
		g_TaxiPark[park_id][TP_NAME]);
	Dialog_Open(playerid, "TaxiPark_StartWorkResponse", DIALOG_STYLE_MSGBOX, caption, info, "Понятно", "");

	TaxiPark_StartOrderTimer(playerid);
	return 1;
}

Dialog_Response:TaxiPark_StartWorkResponse(playerid, response, listitem, inputtext[])
{
	return 1;
}

stock TaxiPark_DestroyPlayerVehicle(playerid)
{
	new vehicleid = GetPVarInt(playerid, TAXI_PARK_PVAR_VEHICLE);
	new label = GetPVarInt(playerid, TAXI_PARK_PVAR_LABEL);
	if(label != 0)
	{
		DestroyDynamic3DTextLabel(Text3D:label);
		SetPVarInt(playerid, TAXI_PARK_PVAR_LABEL, 0);
	}
	if(GetPVarInt(playerid, TAXI_PARK_PVAR_ICON) != 0)
	{
		RemovePlayerMapIcon(playerid, 99);
		SetPVarInt(playerid, TAXI_PARK_PVAR_ICON, 0);
	}
	if(vehicleid != 0 && GetVehicleModel(vehicleid) != 0)
		DestroyVehicle(vehicleid);
	SetPVarInt(playerid, TAXI_PARK_PVAR_VEHICLE, 0);
	// Free fleet slot
	new slot = g_TaxiDriverFleetSlot[playerid];
	new park = TaxiPark_GetPlayerJob(playerid);
	if(slot >= 0 && slot < TAXI_PARK_CAR_COUNT && park >= 0 && park < TAXI_PARK_COUNT)
	{
		if(g_TaxiFleetTaken[park][slot] == playerid)
			g_TaxiFleetTaken[park][slot] = INVALID_PLAYER_ID;
	}
	g_TaxiDriverFleetSlot[playerid] = -1;
	g_TaxiDriverCarClass[playerid] = 0;
	if(g_TaxiPark_PlayerReturnTimer[playerid] != 0)
	{
		KillTimer(g_TaxiPark_PlayerReturnTimer[playerid]);
		g_TaxiPark_PlayerReturnTimer[playerid] = 0;
	}
	// Hide return TextDraw
	if(_:g_TaxiReturnTD[playerid] != 0)
	{
		PlayerTextDrawHide(playerid, g_TaxiReturnTD[playerid]);
		PlayerTextDrawDestroy(playerid, g_TaxiReturnTD[playerid]);
		g_TaxiReturnTD[playerid] = PlayerText:0;
	}
	g_TaxiReturnSeconds[playerid] = 0;
	return 1;
}

public TaxiPark_ReturnVehicleTimer(playerid)
{
	if(!IsPlayerConnected(playerid)) return 0;
	new vehicleid = GetPVarInt(playerid, TAXI_PARK_PVAR_VEHICLE);
	if(vehicleid == 0)
	{
		g_TaxiPark_PlayerReturnTimer[playerid] = 0;
		return 0;
	}
	if(IsPlayerInVehicle(playerid, vehicleid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
	{
		// Cancelled - player returned
		if(_:g_TaxiReturnTD[playerid] != 0)
		{
			PlayerTextDrawHide(playerid, g_TaxiReturnTD[playerid]);
			PlayerTextDrawDestroy(playerid, g_TaxiReturnTD[playerid]);
			g_TaxiReturnTD[playerid] = PlayerText:0;
		}
		g_TaxiReturnSeconds[playerid] = 0;
		g_TaxiPark_PlayerReturnTimer[playerid] = 0;
		return 1;
	}
	g_TaxiReturnSeconds[playerid]--;
	if(g_TaxiReturnSeconds[playerid] <= 0)
	{
		if(_:g_TaxiReturnTD[playerid] != 0)
		{
			PlayerTextDrawHide(playerid, g_TaxiReturnTD[playerid]);
			PlayerTextDrawDestroy(playerid, g_TaxiReturnTD[playerid]);
			g_TaxiReturnTD[playerid] = PlayerText:0;
		}
		TaxiPark_DestroyPlayerVehicle(playerid);
		TaxiPark_CancelOrder(playerid);
		SendClientMessage(playerid, -1, "{ff2400}| {ffffff}Машина возвращена в автопарк");
		g_TaxiPark_PlayerReturnTimer[playerid] = 0;
		return 1;
	}
	// Update TextDraw
	new str[32];
	format(str, sizeof str, "%d", g_TaxiReturnSeconds[playerid]);
	if(_:g_TaxiReturnTD[playerid] != 0)
		PlayerTextDrawSetString(playerid, g_TaxiReturnTD[playerid], str);
	g_TaxiPark_PlayerReturnTimer[playerid] = SetTimerEx("TaxiPark_ReturnVehicleTimer", 1000, false, "i", playerid);
	return 1;
}

stock TaxiPark_StartReturnTimer(playerid)
{
	if(g_TaxiPark_PlayerReturnTimer[playerid] != 0)
		KillTimer(g_TaxiPark_PlayerReturnTimer[playerid]);
	g_TaxiReturnSeconds[playerid] = TAXI_PARK_RETURN_TIME;
	SendClientMessage(playerid, -1, "{ff2400}| {ffffff}Вы вышли из машины, если вы не вернетесь в нее в течении 60 секунд то она будет возвращена в автопарк");
	if(_:g_TaxiReturnTD[playerid] != 0)
	{
		PlayerTextDrawDestroy(playerid, g_TaxiReturnTD[playerid]);
		g_TaxiReturnTD[playerid] = PlayerText:0;
	}
	g_TaxiReturnTD[playerid] = CreatePlayerTextDraw(playerid, 280.0, 200.0, "60");
	PlayerTextDrawFont(playerid, g_TaxiReturnTD[playerid], 2);
	PlayerTextDrawLetterSize(playerid, g_TaxiReturnTD[playerid], 0.6, 2.2);
	PlayerTextDrawColor(playerid, g_TaxiReturnTD[playerid], 0x33FF33FF);
	PlayerTextDrawSetOutline(playerid, g_TaxiReturnTD[playerid], 1);
	PlayerTextDrawSetProportional(playerid, g_TaxiReturnTD[playerid], 1);
	PlayerTextDrawShow(playerid, g_TaxiReturnTD[playerid]);
	g_TaxiPark_PlayerReturnTimer[playerid] = SetTimerEx("TaxiPark_ReturnVehicleTimer", 1000, false, "i", playerid);
	return 1;
}

public TaxiPark_UpdateReturnText(playerid, seconds)
{
	if(!IsPlayerConnected(playerid)) return 0;
	if(g_TaxiPark_PlayerReturnTimer[playerid] == 0) return 0;
	new vehicleid = GetPVarInt(playerid, TAXI_PARK_PVAR_VEHICLE);
	if(vehicleid == 0) return 0;
	if(IsPlayerInVehicle(playerid, vehicleid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
	{
		g_TaxiPark_PlayerReturnTimer[playerid] = 0;
		return 1;
	}
	if(seconds <= 0) return 1;
	new str[32];
	format(str, sizeof str, "~g~%d", seconds);
	GameTextForPlayer(playerid, str, 1000, 4);
	SetTimerEx("TaxiPark_UpdateReturnText", 1000, false, "ii", playerid, seconds - 1);
	return 1;
}

stock TaxiPark_StartOrderTimer(playerid)
{
	if(g_TaxiPark_PlayerOrderTimer[playerid] != 0)
		KillTimer(g_TaxiPark_PlayerOrderTimer[playerid]);
	new delay = TAXI_PARK_ORDER_MIN_TIME + random(TAXI_PARK_ORDER_MAX_TIME - TAXI_PARK_ORDER_MIN_TIME + 1);
	g_TaxiPark_PlayerOrderTimer[playerid] = SetTimerEx("TaxiPark_OrderTimer", delay * 1000, false, "i", playerid);
	return 1;
}

stock TaxiPark_NotifyParkDrivers(park_id, shared_slot)
{
	if(park_id < 0 || park_id >= TAXI_PARK_COUNT) return 0;
	for(new i = 0, j = GetPlayerPoolSize(); i <= j; i++)
	{
		if(!IsPlayerConnected(i)) continue;
		if(TaxiPark_GetPlayerJob(i) != park_id) continue;
		if(GetPVarInt(i, TAXI_PARK_PVAR_VEHICLE) == 0) continue;
		if(GetPVarInt(i, TAXI_PARK_PVAR_ORDER_STAGE) != 0) continue;
		// subId = shared_slot + 1 (0 reserved)
		ShowNotificationLaird(i, 4, 8, TAXI_PARK_NOTIFICATION_ID, shared_slot + 1, "У вас новый вызов", "открыть");
	}
	return 1;
}

stock TaxiPark_AddSharedDelivery(park_id)
{
	if(park_id < 0 || park_id >= TAXI_PARK_COUNT) return -1;
	new slot = -1;
	for(new s = 0; s < TAXI_SHARED_MAX; s++)
	{
		if(g_TaxiShared[park_id][s][TS_ACTIVE] == 0)
		{
			slot = s;
			break;
		}
	}
	if(slot == -1) return -1;

	new npc = random(TAXI_PARK_NPC_COUNT);
	new dest = random(TAXI_PARK_DEST_COUNT);
	new tries = 0;
	while(tries < 20)
	{
		new d = random(TAXI_PARK_DEST_COUNT);
		new Float: dd = GetDistanceBetweenPoints(
			g_TaxiParkNpcPos[npc][0], g_TaxiParkNpcPos[npc][1], g_TaxiParkNpcPos[npc][2],
			g_TaxiParkDestPos[d][0], g_TaxiParkDestPos[d][1], g_TaxiParkDestPos[d][2]);
		if(dd >= TAXI_PARK_MIN_DEST_DIST)
		{
			dest = d;
			break;
		}
		tries++;
	}
	new Float: trip = GetDistanceBetweenPoints(
		g_TaxiParkNpcPos[npc][0], g_TaxiParkNpcPos[npc][1], g_TaxiParkNpcPos[npc][2],
		g_TaxiParkDestPos[dest][0], g_TaxiParkDestPos[dest][1], g_TaxiParkDestPos[dest][2]);
	new price = TaxiPark_CalcPrice(trip, 0);

	g_TaxiShared[park_id][slot][TS_ACTIVE] = 1;
	g_TaxiShared[park_id][slot][TS_NPC] = npc;
	g_TaxiShared[park_id][slot][TS_TO_X] = g_TaxiParkDestPos[dest][0];
	g_TaxiShared[park_id][slot][TS_TO_Y] = g_TaxiParkDestPos[dest][1];
	g_TaxiShared[park_id][slot][TS_TO_Z] = g_TaxiParkDestPos[dest][2];
	g_TaxiShared[park_id][slot][TS_PRICE] = price;
	g_TaxiShared[park_id][slot][TS_TAKEN_BY] = INVALID_PLAYER_ID;
	g_TaxiSharedCount[park_id]++;

	TaxiPark_NotifyParkDrivers(park_id, slot);
	return slot;
}

public TaxiPark_OrderTimer(playerid)
{
	if(!IsPlayerConnected(playerid)) return 0;
	new vehicleid = GetPVarInt(playerid, TAXI_PARK_PVAR_VEHICLE);
	if(vehicleid == 0)
	{
		g_TaxiPark_PlayerOrderTimer[playerid] = 0;
		return 0;
	}
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1)
	{
		g_TaxiPark_PlayerOrderTimer[playerid] = 0;
		return 0;
	}

	// Count waiting shared deliveries
	new waiting = 0;
	for(new s = 0; s < TAXI_SHARED_MAX; s++)
		if(g_TaxiShared[park_id][s][TS_ACTIVE] == 1) waiting++;

	// Rare delivery spawn (max 3 waiting per park)
	if(waiting < 3)
	{
		TaxiPark_AddSharedDelivery(park_id);
	}
	TaxiPark_StartOrderTimer(playerid);
	return 1;
}

stock Float: GetDistanceBetweenPoints(Float:x1, Float:y1, Float:z1, Float:x2, Float:y2, Float:z2)
{
	return floatsqroot(floatpower(x1 - x2, 2.0) + floatpower(y1 - y2, 2.0) + floatpower(z1 - z2, 2.0));
}

public TaxiPark_NotificationClick(playerid, sub_id)
{
	if(!IsPlayerConnected(playerid)) return 0;
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(GetPVarInt(playerid, TAXI_PARK_PVAR_VEHICLE) == 0) return 1;
	if(GetPVarInt(playerid, TAXI_PARK_PVAR_ORDER_STAGE) != 0)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "У вас уже есть активный заказ такси", "");
		return 1;
	}
	TaxiPark_BuildDriverOrders(playerid);
	if(g_TaxiDriverOrderCount[playerid] <= 0)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Нет доступных вызовов", "");
		return 1;
	}
	// sub_id from notification: shared_slot+1 for delivery. Open that order in list.
	g_TaxiDriverOrderIdx[playerid] = 0;
	if(sub_id > 0)
	{
		new slot = sub_id - 1;
		for(new i = 0; i < g_TaxiDriverOrderCount[playerid]; i++)
		{
			if(g_TaxiDriverOrderType[playerid][i] == 0 && g_TaxiDriverOrderId[playerid][i] == slot)
			{
				g_TaxiDriverOrderIdx[playerid] = i;
				break;
			}
		}
	}
	ShowTaxiGUI(playerid, 0.11, g_TaxiDriverOrderCount[playerid], g_TaxiDayIncome[playerid]);
	return 1;
}


stock TaxiPark_StartPlayerTrip(driverid, passenger)
{
	if(!IsPlayerConnected(driverid) || !IsPlayerConnected(passenger)) return 0;
	if(g_TaxiPlayerOrder[passenger][TPO_STATE] == TAXI_PLAYER_ORDER_DRIVE) return 0;

	// Accept PICKUP or ACCEPTED (or even WAITING if somehow seated)
	new st = g_TaxiPlayerOrder[passenger][TPO_STATE];
	if(st != TAXI_PLAYER_ORDER_PICKUP && st != TAXI_PLAYER_ORDER_ACCEPTED)
	{
		printf("[TAXI TRIP] bad state=%d pass=%d", st, passenger);
		return 0;
	}
	if(g_TaxiPlayerOrder[passenger][TPO_DRIVER] != driverid)
	{
		printf("[TAXI TRIP] driver mismatch order=%d me=%d (force link)", g_TaxiPlayerOrder[passenger][TPO_DRIVER], driverid);
		// still link if order was accepted by this driver via PVar
		if(GetPVarInt(driverid, "TaxiOrderPassenger") != passenger)
			return 0;
	}
	g_TaxiPlayerOrder[passenger][TPO_DRIVER] = driverid;

	// Vehicle: prefer ACTUAL vehicle driver sits in, then PVar
	new vehicleid = GetPlayerVehicleID(driverid);
	if(vehicleid == 0)
		vehicleid = GetPVarInt(driverid, TAXI_PARK_PVAR_VEHICLE);
	if(vehicleid == 0)
	{
		printf("[TAXI TRIP] no vehicle driver=%d", driverid);
		return 0;
	}

	new pveh = GetPlayerVehicleID(passenger);
	new pstate = GetPlayerState(passenger);
	printf("[TAXI TRIP try] drv=%d pass=%d dveh=%d pveh=%d pstate=%d stage=%d",
		driverid, passenger, vehicleid, pveh, pstate, GetPVarInt(driverid, TAXI_PARK_PVAR_ORDER_STAGE));

	if(pveh == 0 || pveh != vehicleid)
		return 0;

	new Float: dx = g_TaxiPlayerOrder[passenger][TPO_TO_X];
	new Float: dy = g_TaxiPlayerOrder[passenger][TPO_TO_Y];
	new Float: dz = g_TaxiPlayerOrder[passenger][TPO_TO_Z];
	if(dx == 0.0 && dy == 0.0)
	{
		dx = g_TaxiPendingToX[passenger];
		dy = g_TaxiPendingToY[passenger];
		dz = g_TaxiPendingToZ[passenger];
	}
	if(dx == 0.0 && dy == 0.0)
	{
		new d = random(TAXI_PARK_DEST_COUNT);
		dx = g_TaxiParkDestPos[d][0];
		dy = g_TaxiParkDestPos[d][1];
		dz = g_TaxiParkDestPos[d][2];
	}
	g_TaxiPlayerOrder[passenger][TPO_TO_X] = dx;
	g_TaxiPlayerOrder[passenger][TPO_TO_Y] = dy;
	g_TaxiPlayerOrder[passenger][TPO_TO_Z] = dz;

	if(g_TaxiDistTimer[passenger] != 0)
	{
		KillTimer(g_TaxiDistTimer[passenger]);
		g_TaxiDistTimer[passenger] = 0;
	}
	if(GetPVarInt(driverid, "TaxiBoardTimer") != 0)
	{
		KillTimer(GetPVarInt(driverid, "TaxiBoardTimer"));
		SetPVarInt(driverid, "TaxiBoardTimer", 0);
	}

	DisablePlayerGPS(driverid);
	DisablePlayerGPS(passenger);

	g_TaxiPlayerOrder[passenger][TPO_STATE] = TAXI_PLAYER_ORDER_DRIVE;
	SetPVarInt(driverid, TAXI_PARK_PVAR_ORDER_STAGE, 2);
	SetPVarInt(driverid, "TaxiOrderIsPlayer", 1);
	SetPVarInt(driverid, "TaxiOrderPassenger", passenger);
	SetPVarFloat(driverid, TAXI_PARK_PVAR_DEST_X, dx);
	SetPVarFloat(driverid, TAXI_PARK_PVAR_DEST_Y, dy);
	SetPVarFloat(driverid, TAXI_PARK_PVAR_DEST_Z, dz);

	ShowNotificationLaird(driverid, 3, 6, 0, 0, "Клиент сел в машину, точка отмечена на карте", "");
	ShowNotificationLaird(passenger, 3, 6, 0, 0, "Поездка началась", "");
	SendClientMessage(driverid, -1, "{33FF33}| {ffffff}Клиент в машине. Везите по GPS к точке назначения.");
	SendClientMessage(passenger, -1, "{33FF33}| {ffffff}Поездка началась. Точка назначения отмечена на карте.");

	EnablePlayerGPS(driverid, 0, dx, dy, dz, "Довезите клиента");
	EnablePlayerGPS(passenger, 0, dx, dy, dz, "Точка назначения");

	// ensure arrive timer still runs for stage 2
	if(g_TaxiPark_ArriveTimer[driverid] == 0)
		g_TaxiPark_ArriveTimer[driverid] = SetTimerEx("TaxiPark_CheckArrive", 1000, true, "i", driverid);

	printf("[TAXI TRIP START OK] drv=%d pass=%d veh=%d -> %.2f %.2f %.2f", driverid, passenger, vehicleid, dx, dy, dz);
	return 1;
}

forward TaxiPark_BoardWatch(driverid);
public TaxiPark_BoardWatch(driverid)
{
	if(!IsPlayerConnected(driverid))
	{
		SetPVarInt(driverid, "TaxiBoardTimer", 0);
		return 0;
	}
	if(GetPVarInt(driverid, TAXI_PARK_PVAR_ORDER_STAGE) != 1)
	{
		SetPVarInt(driverid, "TaxiBoardTimer", 0);
		return 0;
	}
	new passenger = GetPVarInt(driverid, "TaxiOrderPassenger");
	if(!IsPlayerConnected(passenger))
	{
		SetPVarInt(driverid, "TaxiBoardTimer", 0);
		return 0;
	}
	if(g_TaxiPlayerOrder[passenger][TPO_STATE] == TAXI_PLAYER_ORDER_DRIVE)
	{
		SetPVarInt(driverid, "TaxiBoardTimer", 0);
		return 0;
	}

	new dveh = GetPlayerVehicleID(driverid);
	if(dveh == 0)
		dveh = GetPVarInt(driverid, TAXI_PARK_PVAR_VEHICLE);

	new pveh = GetPlayerVehicleID(passenger);

	if(dveh != 0 && pveh == dveh)
	{
		printf("[TAXI BOARD] passenger seated - start trip");
		if(TaxiPark_StartPlayerTrip(driverid, passenger))
		{
			SetPVarInt(driverid, "TaxiBoardTimer", 0);
			return 1;
		}
	}

	// unlock doors when passenger near so they can press F
	if(dveh != 0 && GetPlayerState(passenger) == PLAYER_STATE_ONFOOT)
	{
		new Float: vx, Float: vy, Float: vz;
		GetVehiclePos(dveh, vx, vy, vz);
		if(IsPlayerInRangeOfPoint(passenger, 8.0, vx, vy, vz))
		{
			if(GetPVarInt(driverid, "TaxiNearTicks") == 0)
			{
				new engine, lights, alarm, doors, bonnet, boot, objective;
				GetVehicleParamsEx(dveh, engine, lights, alarm, doors, bonnet, boot, objective);
				SetVehicleParamsEx(dveh, engine, lights, alarm, 0, bonnet, boot, objective);
				SetPVarInt(driverid, "TaxiNearTicks", 1);
			}
		}
		else SetPVarInt(driverid, "TaxiNearTicks", 0);
	}

	SetPVarInt(driverid, "TaxiBoardTimer", SetTimerEx("TaxiPark_BoardWatch", 250, false, "i", driverid));
	return 1;
}

stock TaxiPark_StartBoardWatch(driverid)
{
	if(!IsPlayerConnected(driverid)) return 0;
	if(GetPVarInt(driverid, "TaxiBoardTimer") != 0)
		KillTimer(GetPVarInt(driverid, "TaxiBoardTimer"));
	SetPVarInt(driverid, "TaxiBoardTick", 0);
	SetPVarInt(driverid, "TaxiNearTicks", 0);
	SetPVarInt(driverid, "TaxiPutTried", 0);
	SetPVarInt(driverid, "TaxiBoardTimer", SetTimerEx("TaxiPark_BoardWatch", 250, false, "i", driverid));
	printf("[TAXI BOARD] watch started for driver=%d pass=%d", driverid, GetPVarInt(driverid, "TaxiOrderPassenger"));
	return 1;
}

forward TaxiPark_DelayedStartTrip(driverid, passenger);
forward TaxiPark_DelayedStartTrip(driverid, passenger);
forward TaxiPark_DelayedStartTrip(driverid, passenger);
public TaxiPark_DelayedStartTrip(driverid, passenger)
{
	return TaxiPark_StartPlayerTrip(driverid, passenger);
}

public TaxiPark_CheckArrive(playerid)
{
	if(!IsPlayerConnected(playerid)) return 0;
	new stage = GetPVarInt(playerid, TAXI_PARK_PVAR_ORDER_STAGE);
	if(stage == 0) return 0;
	new vehicleid = GetPVarInt(playerid, TAXI_PARK_PVAR_VEHICLE);
	if(vehicleid == 0 || !IsPlayerInVehicle(playerid, vehicleid)) return 1;

	new is_player_order = GetPVarInt(playerid, "TaxiOrderIsPlayer");

	if(stage == 1)
	{
		if(is_player_order)
		{
			new passenger = GetPVarInt(playerid, "TaxiOrderPassenger");
			if(!IsPlayerConnected(passenger))
			{
				SendClientMessage(playerid, -1, "{ff2400}| {ffffff}Клиент вышел с сервера, заказ отменён");
				TaxiPark_CancelOrder(playerid);
				return 1;
			}
			// Always try trip if same vehicle
			new dveh = GetPlayerVehicleID(playerid);
			if(dveh == 0) dveh = vehicleid;
			new pveh = GetPlayerVehicleID(passenger);
			if(dveh != 0 && pveh == dveh)
			{
				TaxiPark_StartPlayerTrip(playerid, passenger);
				return 1;
			}
			if(g_TaxiPlayerOrder[passenger][TPO_STATE] == TAXI_PLAYER_ORDER_ACCEPTED &&
			   IsPlayerInRangeOfPlayer(playerid, passenger, 20.0))
			{
				if(g_TaxiDistTimer[passenger] != 0)
				{
					KillTimer(g_TaxiDistTimer[passenger]);
					g_TaxiDistTimer[passenger] = 0;
				}
				g_TaxiPlayerOrder[passenger][TPO_STATE] = TAXI_PLAYER_ORDER_PICKUP;
				ShowNotificationLaird(playerid, 3, 5, 0, 0, "Вы приехали, ожидайте пока клиент сядет в машину", "");
				ShowNotificationLaird(passenger, 3, 5, 0, 0, "Ваш таксист подъехал, садитесь в машину", "");
				new Float: vx, Float: vy, Float: vz;
				new usev = dveh;
				if(usev == 0) usev = vehicleid;
				GetVehiclePos(usev, vx, vy, vz);
				EnablePlayerGPS(passenger, 0, vx, vy, vz, "Садитесь в такси");
				{
					new engine, lights, alarm, doors, bonnet, boot, objective;
					GetVehicleParamsEx(usev, engine, lights, alarm, doors, bonnet, boot, objective);
					SetVehicleParamsEx(usev, engine, lights, alarm, 0, bonnet, boot, objective);
				}
				TaxiPark_StartBoardWatch(playerid);
				printf("[TAXI ARRIVE] driver=%d passenger=%d -> PICKUP + board watch", playerid, passenger);
			}
			else if(g_TaxiPlayerOrder[passenger][TPO_STATE] == TAXI_PLAYER_ORDER_PICKUP)
			{
				if(GetPVarInt(playerid, "TaxiBoardTimer") == 0)
					TaxiPark_StartBoardWatch(playerid);
			}
		}
		else
		{
			new npc_idx = g_TaxiPark_SelectedOrder[playerid];
			new Float: nx = g_TaxiParkNpcPos[npc_idx][0];
			new Float: ny = g_TaxiParkNpcPos[npc_idx][1];
			new Float: nz = g_TaxiParkNpcPos[npc_idx][2];
			if(IsPlayerInRangeOfPoint(playerid, 8.0, nx, ny, nz))
			{
				new actorid = GetPVarInt(playerid, TAXI_PARK_PVAR_ACTOR);
				if(actorid != 0)
				{
					DestroyActor(actorid);
					SetPVarInt(playerid, TAXI_PARK_PVAR_ACTOR, 0);
				}
				DisablePlayerGPS(playerid);
				new dest_idx = -1, tries = 0;
				while(tries < 30)
				{
					new idx = random(TAXI_PARK_DEST_COUNT);
					new Float: ddist = GetDistanceBetweenPoints(nx, ny, nz, g_TaxiParkDestPos[idx][0], g_TaxiParkDestPos[idx][1], g_TaxiParkDestPos[idx][2]);
					if(ddist >= TAXI_PARK_MIN_DEST_DIST)
					{
						dest_idx = idx;
						break;
					}
					tries++;
				}
				if(dest_idx == -1) dest_idx = random(TAXI_PARK_DEST_COUNT);
				new Float: dx = g_TaxiParkDestPos[dest_idx][0];
				new Float: dy = g_TaxiParkDestPos[dest_idx][1];
				new Float: dz = g_TaxiParkDestPos[dest_idx][2];
				SetPVarFloat(playerid, TAXI_PARK_PVAR_DEST_X, dx);
				SetPVarFloat(playerid, TAXI_PARK_PVAR_DEST_Y, dy);
				SetPVarFloat(playerid, TAXI_PARK_PVAR_DEST_Z, dz);
				new Float: trip_dist = GetDistanceBetweenPoints(nx, ny, nz, dx, dy, dz);
				SetPVarFloat(playerid, TAXI_PARK_PVAR_ORDER_DIST, trip_dist);
				SetPVarInt(playerid, TAXI_PARK_PVAR_ORDER_STAGE, 2);
				ShowNotificationLaird(playerid, 3, 5, 0, 0, "Вы подобрали клиента, довезите его до нужного места.", "");
				EnablePlayerGPS(playerid, 0, dx, dy, dz, "????В разработке ???????? ?? ?????");
			}
		}
	}
	else if(stage == 2)
	{
		if(is_player_order)
		{
			new passenger = GetPVarInt(playerid, "TaxiOrderPassenger");
			if(!IsPlayerConnected(passenger))
			{
				TaxiPark_CancelOrder(playerid);
				return 1;
			}
			new Float: dx = g_TaxiPlayerOrder[passenger][TPO_TO_X];
			new Float: dy = g_TaxiPlayerOrder[passenger][TPO_TO_Y];
			new Float: dz = g_TaxiPlayerOrder[passenger][TPO_TO_Z];
			if(IsPlayerInRangeOfPoint(playerid, 8.0, dx, dy, dz))
			{
				DisablePlayerGPS(playerid);
				DisablePlayerGPS(passenger);
				new payment = g_TaxiPlayerOrder[passenger][TPO_PRICE];
				new pay_method = g_TaxiPlayerOrder[passenger][TPO_PAYMENT];

				if(pay_method == 1)
				{
					
					
					
					if(GetPlayerMoney(passenger) >= payment)
						GivePlayerMoneyEx(passenger, -payment, "TaxiPark", true, true);
				}
				else
				{
					if(GetPlayerMoney(passenger) >= payment)
						GivePlayerMoneyEx(passenger, -payment, "TaxiPark", true, true);
				}
				TaxiPark_CheckDay(playerid);
				new _park = TaxiPark_GetPlayerJob(playerid);
				new driver_share = payment;
				new company_share = 0;
				if(_park != -1)
				{
					g_TaxiCompany[_park][TC_ORDERS]++;
					new class_id = g_TaxiDriverCarClass[playerid];
					if(class_id < 0) class_id = 0;
					if(class_id > 2) class_id = 2;
					new drv_pct = g_TaxiDriverPct[_park][class_id];
					if(drv_pct < 20) drv_pct = 20;
					if(drv_pct > 75) drv_pct = 75;
					driver_share = payment * drv_pct / 100;
					company_share = payment - driver_share;
					if(g_TaxiCompany[_park][TC_BALANCE] + company_share <= TaxiPark_GetSafeMax(_park))
						g_TaxiCompany[_park][TC_BALANCE] += company_share;
					TaxiPark_AddProfit(_park, company_share);
					if(TaxiPark_BoostActive(_park, TC_BOOST_EXP))
						g_TaxiDriverSkill[playerid] += 2;
					else
						g_TaxiDriverSkill[playerid] += 1;
					TaxiPark_SaveCompany(_park);
				}
				// Percent already taken from payment — credit only driver share
				GivePlayerMoneyEx(playerid, driver_share, "TaxiPark", true, true);
				g_TaxiDayTrips[playerid]++;
				g_TaxiDayIncome[playerid] += driver_share;
				new msg[128];
				format(msg, sizeof msg, "{33FF33}| {ffffff}Вызов выполнен. Получено: %d руб (из %d)", driver_share, payment);
				SendClientMessage(playerid, -1, msg);
				SendClientMessage(passenger, -1, "{33FF33}| {ffffff}Вы приехали на точку назначения, выйдите пожалуйста из машины");
				ShowNotificationLaird(passenger, 3, 5, 0, 0, "Вы приехали на точку назначения, выйдите пожалуйста из машины", "");
				ShowNotificationLaird(playerid, 3, 5, 0, 0, "Вызов выполнен", "");
				TaxiPark_ResetPlayerOrder(passenger);
				TaxiPark_CancelOrder(playerid);
			}
		}
		else
		{
			new Float: dx = GetPVarFloat(playerid, TAXI_PARK_PVAR_DEST_X);
			new Float: dy = GetPVarFloat(playerid, TAXI_PARK_PVAR_DEST_Y);
			new Float: dz = GetPVarFloat(playerid, TAXI_PARK_PVAR_DEST_Z);
			if(IsPlayerInRangeOfPoint(playerid, 8.0, dx, dy, dz))
			{
				DisablePlayerGPS(playerid);
				new payment = GetPVarInt(playerid, "TaxiOrderPrice");
				if(payment <= 0)
				{
					new Float: trip_dist = GetPVarFloat(playerid, TAXI_PARK_PVAR_ORDER_DIST);
					payment = floatround(trip_dist / 100.0) * TAXI_PARK_PAY_PER_100M;
					if(payment < 500) payment = 500;
				}
				TaxiPark_CheckDay(playerid);
				new _park = TaxiPark_GetPlayerJob(playerid);
				new driver_share = payment;
				new company_share = 0;
				if(_park != -1)
				{
					g_TaxiCompany[_park][TC_ORDERS]++;
					new class_id = g_TaxiDriverCarClass[playerid];
					if(class_id < 0) class_id = 0;
					if(class_id > 2) class_id = 2;
					new drv_pct = g_TaxiDriverPct[_park][class_id];
					if(drv_pct < 20) drv_pct = 20;
					if(drv_pct > 75) drv_pct = 75;
					driver_share = payment * drv_pct / 100;
					company_share = payment - driver_share;
					if(g_TaxiCompany[_park][TC_BALANCE] + company_share <= TaxiPark_GetSafeMax(_park))
						g_TaxiCompany[_park][TC_BALANCE] += company_share;
					TaxiPark_AddProfit(_park, company_share);
					if(TaxiPark_BoostActive(_park, TC_BOOST_EXP))
						g_TaxiDriverSkill[playerid] += 2;
					else
						g_TaxiDriverSkill[playerid] += 1;
					TaxiPark_SaveCompany(_park);
				}
				GivePlayerMoneyEx(playerid, driver_share, "TaxiPark", true, true);
				g_TaxiDayTrips[playerid]++;
				g_TaxiDayIncome[playerid] += driver_share;
				new msg[128];
				format(msg, sizeof msg, "{33FF33}| {ffffff}Вызов выполнен. Получено: %d руб (из %d)", driver_share, payment);
				ShowNotificationLaird(playerid, 3, 5, 0, 0, "Вызов выполнен", "");
				SendClientMessage(playerid, -1, msg);
				TaxiPark_CancelOrder(playerid);
			}
		}
	}
	return 1;
}

stock TaxiPark_CancelOrder(playerid)
{
	if(GetPVarInt(playerid, TAXI_PARK_PVAR_ORDER_STAGE) == 0) return 1;
	new actorid = GetPVarInt(playerid, TAXI_PARK_PVAR_ACTOR);
	if(actorid != 0)
	{
		DestroyActor(actorid);
		SetPVarInt(playerid, TAXI_PARK_PVAR_ACTOR, 0);
	}
	DisablePlayerGPS(playerid);
	if(g_TaxiPark_ArriveTimer[playerid] != 0)
	{
		KillTimer(g_TaxiPark_ArriveTimer[playerid]);
		g_TaxiPark_ArriveTimer[playerid] = 0;
	}
	if(GetPVarInt(playerid, "TaxiOrderIsPlayer"))
	{
		new passenger = GetPVarInt(playerid, "TaxiOrderPassenger");
		if(IsPlayerConnected(passenger) && g_TaxiPlayerOrder[passenger][TPO_DRIVER] == playerid)
		{
			if(g_TaxiPlayerOrder[passenger][TPO_STATE] != TAXI_PLAYER_ORDER_NONE)
			{
				g_TaxiPlayerOrder[passenger][TPO_STATE] = TAXI_PLAYER_ORDER_WAITING;
				g_TaxiPlayerOrder[passenger][TPO_DRIVER] = INVALID_PLAYER_ID;
				SendClientMessage(passenger, -1, "{ff2400}| {ffffff}???????? ??????? ?????. ???? ???????...");
			}
		}
	}
	// Free shared delivery slot if any
	new slot = GetPVarInt(playerid, "TaxiSharedSlot");
	new park = TaxiPark_GetPlayerJob(playerid);
	if(slot >= 0 && slot < TAXI_SHARED_MAX && park != -1)
	{
		if(g_TaxiShared[park][slot][TS_TAKEN_BY] == playerid)
		{
			g_TaxiShared[park][slot][TS_ACTIVE] = 0;
			g_TaxiShared[park][slot][TS_TAKEN_BY] = INVALID_PLAYER_ID;
		}
	}
	SetPVarInt(playerid, "TaxiSharedSlot", -1);
	SetPVarInt(playerid, "TaxiOrderIsDelivery", 0);
	SetPVarInt(playerid, TAXI_PARK_PVAR_ORDER_STAGE, 0);
	SetPVarFloat(playerid, TAXI_PARK_PVAR_ORDER_DIST, 0.0);
	SetPVarInt(playerid, "TaxiOrderIsPlayer", 0);
	g_TaxiPark_SelectedOrder[playerid] = -1;
	return 1;
}

stock TaxiPark_CheckDay(playerid)
{
	new day, month, year;
	getdate(year, month, day);
	new stamp = year * 10000 + month * 100 + day;
	if(g_TaxiDayStamp[playerid] != stamp)
	{
		g_TaxiDayStamp[playerid] = stamp;
		g_TaxiDayTrips[playerid] = 0;
		g_TaxiDayIncome[playerid] = 0;
	}
	return 1;
}

stock ShowTaxiGUI(playerid, Float:rating, orders, cash, bool:is_open = true)
{
	#pragma unused orders, cash
	TaxiPark_CheckDay(playerid);

	new idx = g_TaxiDriverOrderIdx[playerid];
	new count = g_TaxiDriverOrderCount[playerid];

	new start_str[64], end_str[64], dist_str[32], time_str[32], type_str[16];
	new price = 0;
	format(start_str, sizeof start_str, "-");
	format(end_str, sizeof end_str, "-");
	format(dist_str, sizeof dist_str, "-");
	format(time_str, sizeof time_str, "-");
	format(type_str, sizeof type_str, "-");

	if(count > 0 && idx >= 0 && idx < count)
	{
		new Float: fx, Float: fy, Float: fz, Float: tx, Float: ty, Float: tz;
		if(g_TaxiDriverOrderType[playerid][idx] == 0)
		{
			// Delivery: OrderId = shared slot
			new slot = g_TaxiDriverOrderId[playerid][idx];
			new park_id = TaxiPark_GetPlayerJob(playerid);
			new npc = 0;
			if(park_id != -1 && slot >= 0 && slot < TAXI_SHARED_MAX)
				npc = g_TaxiShared[park_id][slot][TS_NPC];
			fx = g_TaxiParkNpcPos[npc][0];
			fy = g_TaxiParkNpcPos[npc][1];
			fz = g_TaxiParkNpcPos[npc][2];
			tx = g_TaxiDriverOrderToX[playerid][idx];
			ty = g_TaxiDriverOrderToY[playerid][idx];
			tz = g_TaxiDriverOrderToZ[playerid][idx];
			price = g_TaxiDriverOrderPrice[playerid][idx];
			if(price < 300)
			{
				new Float: trip0 = GetDistanceBetweenPoints(fx, fy, fz, tx, ty, tz);
				price = TaxiPark_CalcPrice(trip0, 0);
				g_TaxiDriverOrderPrice[playerid][idx] = price;
			}
			format(type_str, sizeof type_str, "Доставка");
		}
		else
		{
			new pass = g_TaxiDriverOrderId[playerid][idx];
			fx = g_TaxiPlayerOrder[pass][TPO_FROM_X];
			fy = g_TaxiPlayerOrder[pass][TPO_FROM_Y];
			fz = g_TaxiPlayerOrder[pass][TPO_FROM_Z];
			tx = g_TaxiPlayerOrder[pass][TPO_TO_X];
			ty = g_TaxiPlayerOrder[pass][TPO_TO_Y];
			tz = g_TaxiPlayerOrder[pass][TPO_TO_Z];
			price = g_TaxiPlayerOrder[pass][TPO_PRICE];
			format(type_str, sizeof type_str, "Игрок");
		}
		new Float: trip = GetDistanceBetweenPoints(fx, fy, fz, tx, ty, tz);
		new etime = floatround(trip / 850.0);
		if(etime < 1) etime = 1;

		TaxiPark_FormatCity(fx, fy, start_str, sizeof(start_str));
		TaxiPark_FormatCity(tx, ty, end_str, sizeof(end_str));
		format(dist_str, sizeof dist_str, "%.0f m", trip);
		format(time_str, sizeof time_str, "%d min", etime);
	}

	if(is_open)
	{
		new Node:hdr = JSON_Object();
		JSON_SetInt(hdr, "t", 1);
		JSON_SetFloat(hdr, "r", rating);
		JSON_SetInt(hdr, "n", g_TaxiDayTrips[playerid]);
		JSON_SetInt(hdr, "m", g_TaxiDayIncome[playerid]);
		JSON_SetInt(hdr, "o", 1);
		SendPacketToClient(playerid, 16, hdr);
		JSON_Cleanup(hdr);
	}

	new Node:order = JSON_Object();
	JSON_SetInt(order, "t", 1);
	JSON_SetString(order, "s", start_str);
	JSON_SetString(order, "e", end_str);
	JSON_SetString(order, "d", dist_str);
	JSON_SetString(order, "ti", time_str);
	JSON_SetInt(order, "m", price);
	JSON_SetString(order, "ty", type_str);
	JSON_SetString(order, "co", "");
	if(is_open)
		JSON_SetInt(order, "o", 0);
	SendPacketToClient(playerid, 16, order);
	JSON_Cleanup(order);
	return 1;
}


stock TaxiPark_IsParkOwned(park_id)
{
	if(park_id < 0 || park_id >= TAXI_PARK_COUNT) return 0;
	if(g_TaxiCompany[park_id][TC_OWNER_ID] <= 0) return 0;
	if(!strcmp(g_TaxiCompanyOwnerName[park_id], "Государство", true)) return 0;
	return 1;
}

stock TaxiPark_CalcPrice(Float:dist, rate = 0)
{
	// GTA units ~ meters. Price per 100m by class.
	new per100 = 100;
	if(rate == 1) per100 = 150;
	else if(rate == 2) per100 = 220;
	new meters = floatround(dist);
	if(meters < 200) meters = 200;
	new price = (meters * per100) / 100;
	if(price < 300) price = 300;
	if(price > 50000) price = 50000;
	return price;
}

stock TaxiPark_CalcPriceForPark(park_id, Float:dist, rate = 0)
{
	// Prices work for both private and state-owned parks (defaults: 300/500/750)
	if(park_id < 0 || park_id >= TAXI_PARK_COUNT) park_id = 0;
	new per = g_TaxiCompany[park_id][TC_PRICE_ECO];
	if(rate == 1) per = g_TaxiCompany[park_id][TC_PRICE_COM];
	else if(rate == 2) per = g_TaxiCompany[park_id][TC_PRICE_BIZ];
	if(per <= 0)
	{
		if(rate == 1) per = 500;
		else if(rate == 2) per = 750;
		else per = 300;
	}
	new segs = floatround(dist / 300.0);
	if(segs < 1) segs = 1;
	return per * segs;
}

// Drivers on shift who took a taxi car from this park
stock TaxiPark_CountDriversWithCar(park_id)
{
	if(park_id < 0 || park_id >= TAXI_PARK_COUNT) return 0;
	new count = 0;
	for(new i = 0, j = GetPlayerPoolSize(); i <= j; i++)
	{
		if(!IsPlayerConnected(i)) continue;
		if(TaxiPark_GetPlayerJob(i) != park_id) continue;
		new vehid = GetPVarInt(i, TAXI_PARK_PVAR_VEHICLE);
		if(vehid != 0 && IsValidVehicle(vehid))
			count++;
	}
	return count;
}

stock TaxiPark_GetRankName(park_id, rank)
{
	static name[24];
	if(park_id < 0 || park_id >= TAXI_PARK_COUNT || rank < 0 || rank > 4)
	{
		format(name, sizeof name, "-");
		return name;
	}
	format(name, sizeof name, "%s", g_TaxiRankNames[park_id][rank]);
	return name;
}


stock TaxiPark_FillOrderPrices(Float:dist, &ye, &yc, &yb, &ce, &cc, &cb, &ge, &gc, &gb)
{
	ye = TaxiPark_CalcPriceForPark(0, dist, 0);
	yc = TaxiPark_CalcPriceForPark(0, dist, 1);
	yb = TaxiPark_CalcPriceForPark(0, dist, 2);
	ce = TaxiPark_CalcPriceForPark(1, dist, 0);
	cc = TaxiPark_CalcPriceForPark(1, dist, 1);
	cb = TaxiPark_CalcPriceForPark(1, dist, 2);
	ge = TaxiPark_CalcPriceForPark(2, dist, 0);
	gc = TaxiPark_CalcPriceForPark(2, dist, 1);
	gb = TaxiPark_CalcPriceForPark(2, dist, 2);
}

stock TaxiPark_FormatCity(Float:x, Float:y, dest[], size = sizeof(dest))
{
	new city[MAX_ZONES_NAME + 1];
	if(GetCityName(x, y, city, sizeof(city)) != -1 && city[0])
	{
		format(dest, size, "%s", city);
		return 1;
	}
	format(dest, size, "Неизвестно");
	return 0;
}

stock ShowTaxiOrderGUI(playerid, placeName[], Float:x, Float:y, fastestIndex, demandedIndex,
	moneyCash, moneyCard,
	priceYandexEconomy, priceYandexComfort, priceYandexBusiness,
	priceCityMobileEconomy, priceCityMobileComfort, priceCityMobileBusiness,
	priceGettEconomy, priceGettComfort, priceGettBusiness,
	bool:is_open = true)
{
	new Node:json = JSON_Object();

	new plbuf[64];
	format(plbuf, sizeof plbuf, "%s", placeName);

	JSON_SetString(json, "pl", plbuf, sizeof(plbuf));
	JSON_SetFloat(json, "x", x);
	JSON_SetFloat(json, "y", y);
	JSON_SetInt(json, "f", fastestIndex);
	JSON_SetInt(json, "s", demandedIndex);
	JSON_SetInt(json, "m", moneyCash);
	JSON_SetInt(json, "ca", moneyCard);

	new Node:prices = JSON_Array(
		JSON_Int(priceYandexEconomy),     JSON_Int(priceYandexComfort),     JSON_Int(priceYandexBusiness),
		JSON_Int(priceCityMobileEconomy), JSON_Int(priceCityMobileComfort), JSON_Int(priceCityMobileBusiness),
		JSON_Int(priceGettEconomy),       JSON_Int(priceGettComfort),       JSON_Int(priceGettBusiness)
	);
	JSON_SetArray(json, "p", prices);

	if(is_open)
		JSON_SetInt(json, "o", 1);
	else
		JSON_SetInt(json, "t", 2);

	new dbg[512];
	JSON_Stringify(json, dbg, sizeof(dbg));
	if(is_open)
		printf("[TAXI GUI -> CLIENT OPEN] pid=%d json=%s", playerid, dbg);
	else
		printf("[TAXI GUI -> CLIENT UPD] pid=%d json=%s", playerid, dbg);

	SendPacketToClient(playerid, TAXI_PARK_ORDER_GUI_ID, json);
	JSON_Cleanup(json);
	return 1;
}

stock CloseTaxiOrderGUI(playerid)
{
	if(!IsPlayerConnected(playerid)) return 0;
	new Node:json = JSON_Object();
	JSON_SetInt(json, "o", 0);
	JSON_SetInt(json, "t", 0);
	new dbg[128];
	JSON_Stringify(json, dbg, sizeof(dbg));
	printf("[TAXI GUI -> CLIENT CLOSE] pid=%d json=%s", playerid, dbg);
	SendPacketToClient(playerid, TAXI_PARK_ORDER_GUI_ID, json);
	JSON_Cleanup(json);
	return 1;
}

stock TaxiPark_UpdateTaxiOrderDriverFound(playerid, driverid)
{
	if(!IsPlayerConnected(playerid) || !IsPlayerConnected(driverid)) return 0;

	new dname[24];
	GetPlayerName(driverid, dname, sizeof dname);

	new veh_name[64];
	format(veh_name, sizeof veh_name, "Такси");
	new vehicleid = GetPVarInt(driverid, TAXI_PARK_PVAR_VEHICLE);
	if(vehicleid != 0 && IsValidVehicle(vehicleid))
	{
		new model = GetVehicleModel(vehicleid);
		GetVehicleModelName(model, veh_name, sizeof veh_name);
		if(!veh_name[0])
			format(veh_name, sizeof veh_name, "Авто #%d", model);
	}

	new phone[8];
	format(phone, sizeof phone, "-");

	// Official CEF protocol: t=0, n=name, nu=phone, a=car
	new Node:json = JSON_Object();
	JSON_SetInt(json, "t", 0);
	JSON_SetString(json, "n", dname, sizeof dname);
	JSON_SetString(json, "nu", phone, sizeof phone);
	JSON_SetString(json, "a", veh_name, sizeof veh_name);

	new dbg[256];
	JSON_Stringify(json, dbg, sizeof(dbg));
	printf("[TAXI GUI -> DRIVER FOUND] pid=%d json=%s", playerid, dbg);

	SendPacketToClient(playerid, TAXI_PARK_ORDER_GUI_ID, json);
	JSON_Cleanup(json);
	return 1;
}

stock TaxiPark_SendFoundState(playerid, driverid)
{
	if(!IsPlayerConnected(playerid) || !IsPlayerConnected(driverid)) return 0;

	new dname[24];
	GetPlayerName(driverid, dname, sizeof dname);

	new veh_name[64];
	format(veh_name, sizeof veh_name, "Такси");
	new vehicleid = GetPVarInt(driverid, TAXI_PARK_PVAR_VEHICLE);
	if(vehicleid != 0 && IsValidVehicle(vehicleid))
	{
		new model = GetVehicleModel(vehicleid);
		GetVehicleModelName(model, veh_name, sizeof veh_name);
		if(!veh_name[0])
			format(veh_name, sizeof veh_name, "Авто #%d", model);
	}

	new phone[8];
	format(phone, sizeof phone, "-");

	new Float: tx = g_TaxiPlayerOrder[playerid][TPO_TO_X];
	new Float: ty = g_TaxiPlayerOrder[playerid][TPO_TO_Y];
	new Float: px, Float: py, Float: pz;
	GetPlayerPos(playerid, px, py, pz);
	new placeName[64];
	TaxiPark_FormatCity(px, py, placeName, sizeof placeName);
	new Float: dist = GetDistanceBetweenPoints(px, py, pz, tx, ty, g_TaxiPlayerOrder[playerid][TPO_TO_Z]);
	new ye, yc, yb, ce, cc, cb, ge, gc, gb;
	TaxiPark_FillOrderPrices(dist, ye, yc, yb, ce, cc, cb, ge, gc, gb);

	new Node:json = JSON_Object();
	// o=2 hypothesized "found car" view (o=1 open, o=0 close)
	JSON_SetInt(json, "o", 2);
	JSON_SetInt(json, "t", 2);

	new plbuf[64];
	format(plbuf, sizeof plbuf, "%s", placeName);
	JSON_SetString(json, "pl", plbuf, sizeof plbuf);
	JSON_SetFloat(json, "x", tx);
	JSON_SetFloat(json, "y", ty);
	JSON_SetInt(json, "f", 0);
	JSON_SetInt(json, "s", 1);
	JSON_SetInt(json, "m", GetPlayerMoney(playerid));
	JSON_SetInt(json, "ca", GetPlayerMoney(playerid));
	new Node:prices = JSON_Array(
		JSON_Int(ye), JSON_Int(yc), JSON_Int(yb),
		JSON_Int(ce), JSON_Int(cc), JSON_Int(cb),
		JSON_Int(ge), JSON_Int(gc), JSON_Int(gb)
	);
	JSON_SetArray(json, "p", prices);

	JSON_SetString(json, "n", dname, sizeof dname);
	JSON_SetString(json, "name", dname, sizeof dname);
	JSON_SetString(json, "dn", dname, sizeof dname);
	JSON_SetString(json, "nm", dname, sizeof dname);
	JSON_SetString(json, "tn", dname, sizeof dname);
	JSON_SetString(json, "driverName", dname, sizeof dname);

	JSON_SetString(json, "ph", phone, sizeof phone);
	JSON_SetString(json, "num", phone, sizeof phone);
	JSON_SetString(json, "phone", phone, sizeof phone);
	JSON_SetString(json, "number", phone, sizeof phone);
	JSON_SetString(json, "tp", phone, sizeof phone);

	JSON_SetString(json, "car", veh_name, sizeof veh_name);
	JSON_SetString(json, "auto", veh_name, sizeof veh_name);
	JSON_SetString(json, "vn", veh_name, sizeof veh_name);
	JSON_SetString(json, "tc", veh_name, sizeof veh_name);
	JSON_SetString(json, "vehicle", veh_name, sizeof veh_name);
	JSON_SetString(json, "vehicleName", veh_name, sizeof veh_name);

	new Node:info = JSON_Array(JSON_String(dname), JSON_String(phone), JSON_String(veh_name));
	JSON_SetArray(json, "info", info);

	if(vehicleid != 0) JSON_SetInt(json, "vid", vehicleid);
	new company = g_TaxiPlayerOrder[playerid][TPO_COMPANY];
	if(company < 0) company = 0;
	JSON_SetInt(json, "c", company);

	new dbg[900];
	JSON_Stringify(json, dbg, sizeof(dbg));
	printf("[TAXI GUI -> FOUND STATE o=2 t=2] %s", dbg);
	SendPacketToClient(playerid, TAXI_PARK_ORDER_GUI_ID, json);
	JSON_Cleanup(json);
	return 1;
}

forward TaxiPark_FillFoundGUI(playerid, driverid);
public TaxiPark_FillFoundGUI(playerid, driverid)
{
	return TaxiPark_UpdateTaxiOrderDriverFound(playerid, driverid);
}

stock TaxiPark_BuildDriverOrders(playerid)
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	new count = 0;
	// Shared delivery orders of this park (all classes)
	if(park_id != -1)
	{
		for(new s = 0; s < TAXI_SHARED_MAX && count < 10; s++)
		{
			if(g_TaxiShared[park_id][s][TS_ACTIVE] != 1) continue;
			g_TaxiDriverOrderType[playerid][count] = 0; // delivery
			g_TaxiDriverOrderId[playerid][count] = s; // shared slot id
			g_TaxiDriverOrderToX[playerid][count] = g_TaxiShared[park_id][s][TS_TO_X];
			g_TaxiDriverOrderToY[playerid][count] = g_TaxiShared[park_id][s][TS_TO_Y];
			g_TaxiDriverOrderToZ[playerid][count] = g_TaxiShared[park_id][s][TS_TO_Z];
			g_TaxiDriverOrderPrice[playerid][count] = g_TaxiShared[park_id][s][TS_PRICE];
			count++;
		}
	}
	if(park_id != -1)
	{
		for(new i = 0, j = GetPlayerPoolSize(); i <= j && count < 10; i++)
		{
			if(!IsPlayerConnected(i)) continue;
			if(g_TaxiPlayerOrder[i][TPO_STATE] != TAXI_PLAYER_ORDER_WAITING) continue;
			if(g_TaxiPlayerOrder[i][TPO_COMPANY] != park_id) continue;
			// Class matching: order rate must match driver's car class
			new order_rate = g_TaxiPlayerOrder[i][TPO_RATE];
			if(order_rate < 0) order_rate = 0;
			if(order_rate > 2) order_rate = 2;
			if(g_TaxiDriverCarClass[playerid] != order_rate) continue;
			g_TaxiDriverOrderType[playerid][count] = 1;
			g_TaxiDriverOrderId[playerid][count] = i;
			g_TaxiDriverOrderToX[playerid][count] = g_TaxiPlayerOrder[i][TPO_TO_X];
			g_TaxiDriverOrderToY[playerid][count] = g_TaxiPlayerOrder[i][TPO_TO_Y];
			g_TaxiDriverOrderToZ[playerid][count] = g_TaxiPlayerOrder[i][TPO_TO_Z];
			g_TaxiDriverOrderPrice[playerid][count] = g_TaxiPlayerOrder[i][TPO_PRICE];
			count++;
		}
	}
	g_TaxiDriverOrderCount[playerid] = count;
	if(count <= 0) g_TaxiDriverOrderIdx[playerid] = 0;
	else if(g_TaxiDriverOrderIdx[playerid] >= count) g_TaxiDriverOrderIdx[playerid] = count - 1;
	else if(g_TaxiDriverOrderIdx[playerid] < 0) g_TaxiDriverOrderIdx[playerid] = 0;
	return count;
}

cmd:tord(playerid, params[])
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1)
	{
		SendClientMessage(playerid, -1, "{ff2400}| {ffffff}Вы не устроены ни в одном таксопарке");
		return 1;
	}
	if(GetPVarInt(playerid, TAXI_PARK_PVAR_VEHICLE) == 0)
	{
		SendClientMessage(playerid, -1, "{ff2400}| {ffffff}Сначала возьмите машину в автопарке");
		return 1;
	}
	TaxiPark_BuildDriverOrders(playerid);
	if(g_TaxiDriverOrderCount[playerid] <= 0)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "На данный момент заказов нету", "");
		return 1;
	}
	g_TaxiDriverOrderIdx[playerid] = 0;
	ShowTaxiGUI(playerid, 0.11, g_TaxiDriverOrderCount[playerid], g_TaxiDayIncome[playerid]);
	return 1;
}

cmd:taxi(playerid, params[])
{
	#pragma unused params
	if(TaxiPark_GetPlayerJob(playerid) != -1 && GetPVarInt(playerid, TAXI_PARK_PVAR_VEHICLE) != 0)
	{
		SendClientMessage(playerid, -1, "{ff2400}| {ffffff}Вы на смене водителя. Используйте /tord");
		return 1;
	}
	if(g_TaxiPlayerOrder[playerid][TPO_STATE] != TAXI_PLAYER_ORDER_NONE)
	{
		SendClientMessage(playerid, -1, "{ff2400}| {ffffff}У вас уже есть активный заказ такси");
		return 1;
	}

	
	g_TaxiPendingDest[playerid] = 0;

	new Float:px, Float:py, Float:pz;
	GetPlayerPos(playerid, px, py, pz);
	g_TaxiPendingToX[playerid] = 0.0;
	g_TaxiPendingToY[playerid] = 0.0;
	g_TaxiPendingToZ[playerid] = 0.0;
	g_TaxiDestSelected[playerid] = false;
	g_TaxiPendingPrice[playerid] = 300;

	new priceYE, priceYC, priceYB, priceCE, priceCC, priceCB, priceGE, priceGC, priceGB;
	TaxiPark_FillOrderPrices(300.0, priceYE, priceYC, priceYB, priceCE, priceCC, priceCB, priceGE, priceGC, priceGB);

	new placeName[64];
	TaxiPark_FormatCity(px, py, placeName, sizeof(placeName));

	ShowTaxiOrderGUI(playerid,
		placeName,
		px, py,
		0, 1,
		GetPlayerMoney(playerid),
		GetPlayerMoney(playerid),
		priceYE, priceYC, priceYB,
		priceCE, priceCC, priceCB,
		priceGE, priceGC, priceGB);
	return 1;
}

stock TaxiPark_OpenDestDialog(playerid)
{
	if(g_TaxiPlayerOrder[playerid][TPO_STATE] != TAXI_PLAYER_ORDER_NONE)
	{
		SendClientMessage(playerid, -1, "{ff2400}| {ffffff}У вас уже есть активный заказ такси");
		return 1;
	}

	new list[768];
	format(list, sizeof list,
		"1. Важные места\n"\
		"2. Работы для новичков\n"\
		"3. Основные работы\n"\
		"4. Государственные организации\n"\
		"5. Преступные группировки\n"\
		"6. Таксопарки\n"\
		"7. Развлечения\n"\
		"8. Банки\n"\
		"9. Причалы\n"\
		"10. Автосалоны\n"\
		"11. СТО и тюнинг-ателье\n"\
		"12. Города и населенные пункты\n"\
		"13. Вокзалы\n"\
		"14. Поиск ближайших мест"
	);

	Dialog_Open(playerid, "TaxiPark_DestMainResponse", DIALOG_STYLE_LIST,
		"Workk RP | Выбор места поездки",
		list, "Выбрать", "Закрыть");
	return 1;
}

stock TaxiPark_ApplyDestCoords(playerid, Float:tx, Float:ty, Float:tz)
{
	if(g_TaxiPlayerOrder[playerid][TPO_STATE] != TAXI_PLAYER_ORDER_NONE)
	{
		SendClientMessage(playerid, -1, "{ff2400}| {ffffff}У вас уже есть активный заказ такси");
		return 1;
	}

	g_TaxiPendingToX[playerid] = tx;
	g_TaxiPendingToY[playerid] = ty;
	g_TaxiPendingToZ[playerid] = tz;
	g_TaxiPendingDest[playerid] = 0;
	g_TaxiDestSelected[playerid] = true;

	new Float:px, Float:py, Float:pz;
	GetPlayerPos(playerid, px, py, pz);

	new Float:dist = GetDistanceBetweenPoints(px, py, pz, tx, ty, tz);
	new priceYE, priceYC, priceYB, priceCE, priceCC, priceCB, priceGE, priceGC, priceGB;
	TaxiPark_FillOrderPrices(dist, priceYE, priceYC, priceYB, priceCE, priceCC, priceCB, priceGE, priceGC, priceGB);
	g_TaxiPendingPrice[playerid] = priceYE;

	new placeName[64];
	TaxiPark_FormatCity(px, py, placeName, sizeof(placeName));

	ShowTaxiOrderGUI(playerid, placeName,
		tx, ty,
		0, 1,
		GetPlayerMoney(playerid), GetPlayerMoney(playerid),
		priceYE, priceYC, priceYB,
		priceCE, priceCC, priceCB,
		priceGE, priceGC, priceGB,
		false);

	return 1;
}

Dialog_Response:TaxiPark_DestMainResponse(playerid, response, listitem, inputtext[])
{
	if(!response) return 1;
	if(listitem < 0 || listitem > 13) return 1;

	new title[64];
	format(title, sizeof title, "Workk RP | Выбор места поездки");

	switch(listitem + 1)
	{
		case 1:
		{
			Dialog_Open(playerid, "TaxiPark_DestPublicResponse", DIALOG_STYLE_LIST, title,
				"1. Правительство\n2. Автошкола\n3. Военкомат\n4. Городская больница г.Арзамас",
				"Выбрать", "Назад");
		}
		case 2:
		{
			Dialog_Open(playerid, "TP_DestNewbie", DIALOG_STYLE_LIST, title,
				"1. Шахта\n2. Грузчик\n3. Завод",
				"Выбрать", "Назад");
		}
		case 3:
		{
			Dialog_Open(playerid, "TaxiPark_DestJobsResponse", DIALOG_STYLE_LIST, title,
				"1. База механиков\n2. Курьерская служба доставки\n3. Аренда автобуса(Южный)\n4. Аренда автобуса(Арзамас)\n5. Аренда автобуса(Батырево)",
				"Выбрать", "Назад");
		}
		case 4:
		{
			Dialog_Open(playerid, "TaxiPark_DestStateResponse", DIALOG_STYLE_LIST, title,
				"1. Правительство области\n2. Отдел полиции №1 (ГИБДД)\n3. Отдел полиции №2 (УМВД)\n4. Отдел ФСБ\n5. Городская больница г. Арзамас\n6. СМИ\n7. Воинская часть",
				"Выбрать", "Назад");
		}
		case 5:
		{
			Dialog_Open(playerid, "TaxiPark_DestGangsResponse", DIALOG_STYLE_LIST, title,
				"1. Арзамасская ОПГ\n2. Батыревская ОПГ\n3. Лыткаринская ОПГ",
				"Выбрать", "Назад");
		}
		case 6:
		{
			new list[256];
			list[0] = EOS;
			for(new i = 0; i < TAXI_PARK_COUNT; i++)
				format(list, sizeof list, "%s%d. %s\n", list, i + 1, g_TaxiPark[i][TP_NAME]);
			Dialog_Open(playerid, "TP_DestParks", DIALOG_STYLE_LIST, title,
				list, "Выбрать", "Назад");
		}
		case 7:
		{
			Dialog_Open(playerid, "TP_DestFun", DIALOG_STYLE_LIST, title,
				"1. Казино\n2. Битва за контейнеры\n3. Компьютерный клуб",
				"Выбрать", "Назад");
		}
		case 8:
		{
			Dialog_Open(playerid, "TaxiPark_DestBanksResponse", DIALOG_STYLE_LIST, title,
				"1. Центральный банк Арзамас\n2. Центральный банк Батырево\n3. Центральный банк Южный",
				"Выбрать", "Назад");
		}
		case 9:
		{
			Dialog_Open(playerid, "TaxiPark_DestBerthsResponse", DIALOG_STYLE_LIST, title,
				"1. Причал возле Гарели\n2. Причал г.Южный\n3. Причал г.Арзамас\n4. Причал г.Лыткарино",
				"Выбрать", "Назад");
		}
		case 10:
		{
			Dialog_Open(playerid, "TaxiPark_DestAutosResponse", DIALOG_STYLE_LIST, title,
				"1. Автосалон низкого класса\n2. Автосалон среднего класса\n3. Автосалон высокого класса\n4. Салон грузовых автомобилей\n5. Мотосалон Harley Davidson\n6. Авторынок поддержанных автомобилей",
				"Выбрать", "Назад");
		}
		case 11:
		{
			TaxiPark_ApplyDestCoords(playerid, 1822.497070, -143.917648, 15.688644);
		}
		case 12:
		{
			Dialog_Open(playerid, "TaxiPark_DestCitiesResponse", DIALOG_STYLE_LIST, title,
				"1. г. Южный\n2. г. Арзамас\n3. д. Рублевка\n4. п. Егоровка\n5. пгт. Батырево\n6. г. Лыткарино\n7. г. Эдово\n8. п. Бусаево\n9. д. Корякино",
				"Выбрать", "Назад");
		}
		case 13:
		{
			Dialog_Open(playerid, "TP_DestVokzal", DIALOG_STYLE_LIST, title,
				"1. Вокзал г. Арзамас\n2. Вокзал г. Южный\n3. Вокзал пгт. Батырево",
				"Выбрать", "Назад");
		}
		case 14:
		{
			Dialog_Open(playerid, "TP_DestNear", DIALOG_STYLE_LIST, title,
				"1. Ближайший банк\n2. Ближайшее важное место\n3. Ближайший автосалон\n4. Ближайший вокзал",
				"Выбрать", "Назад");
		}
	}
	return 1;
}

Dialog_Response:TaxiPark_DestPublicResponse(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenDestDialog(playerid);
	if(listitem < 0 || listitem >= 4) return 1;
	TaxiPark_ApplyDestCoords(playerid, g_TaxiGPS_public_places[listitem][0], g_TaxiGPS_public_places[listitem][1], g_TaxiGPS_public_places[listitem][2]);
	return 1;
}

Dialog_Response:TP_DestNewbie(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenDestDialog(playerid);
	if(listitem < 0 || listitem >= 3) return 1;
	TaxiPark_ApplyDestCoords(playerid, g_TaxiGPS_transport[listitem][0], g_TaxiGPS_transport[listitem][1], g_TaxiGPS_transport[listitem][2]);
	return 1;
}

Dialog_Response:TaxiPark_DestJobsResponse(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenDestDialog(playerid);
	if(listitem < 0 || listitem >= 5) return 1;
	TaxiPark_ApplyDestCoords(playerid, g_TaxiGPS_jobs[listitem][0], g_TaxiGPS_jobs[listitem][1], g_TaxiGPS_jobs[listitem][2]);
	return 1;
}

Dialog_Response:TaxiPark_DestStateResponse(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenDestDialog(playerid);
	if(listitem < 0 || listitem >= 7) return 1;
	TaxiPark_ApplyDestCoords(playerid, g_TaxiGPS_state[listitem][0], g_TaxiGPS_state[listitem][1], g_TaxiGPS_state[listitem][2]);
	return 1;
}

Dialog_Response:TaxiPark_DestGangsResponse(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenDestDialog(playerid);
	if(listitem < 0 || listitem >= 3) return 1;
	TaxiPark_ApplyDestCoords(playerid, g_TaxiGPS_gangs[listitem][0], g_TaxiGPS_gangs[listitem][1], g_TaxiGPS_gangs[listitem][2]);
	return 1;
}

Dialog_Response:TP_DestParks(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenDestDialog(playerid);
	if(listitem < 0 || listitem >= TAXI_PARK_COUNT) return 1;
	TaxiPark_ApplyDestCoords(playerid, g_TaxiPark[listitem][TP_ENTER_X], g_TaxiPark[listitem][TP_ENTER_Y], g_TaxiPark[listitem][TP_ENTER_Z]);
	return 1;
}

Dialog_Response:TP_DestFun(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenDestDialog(playerid);
	if(listitem < 0 || listitem >= 3) return 1;
	TaxiPark_ApplyDestCoords(playerid, g_TaxiGPS_entertainment[listitem][0], g_TaxiGPS_entertainment[listitem][1], g_TaxiGPS_entertainment[listitem][2]);
	return 1;
}

Dialog_Response:TaxiPark_DestBanksResponse(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenDestDialog(playerid);
	if(listitem < 0 || listitem >= 3) return 1;
	TaxiPark_ApplyDestCoords(playerid, g_TaxiGPS_banks[listitem][0], g_TaxiGPS_banks[listitem][1], g_TaxiGPS_banks[listitem][2]);
	return 1;
}

Dialog_Response:TaxiPark_DestBerthsResponse(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenDestDialog(playerid);
	if(listitem < 0 || listitem >= 4) return 1;
	TaxiPark_ApplyDestCoords(playerid, g_TaxiGPS_berths[listitem][0], g_TaxiGPS_berths[listitem][1], g_TaxiGPS_berths[listitem][2]);
	return 1;
}

Dialog_Response:TaxiPark_DestAutosResponse(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenDestDialog(playerid);
	if(listitem < 0 || listitem >= 6) return 1;
	TaxiPark_ApplyDestCoords(playerid, g_TaxiGPS_autosalons[listitem][0], g_TaxiGPS_autosalons[listitem][1], g_TaxiGPS_autosalons[listitem][2]);
	return 1;
}

Dialog_Response:TaxiPark_DestCitiesResponse(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenDestDialog(playerid);
	if(listitem < 0 || listitem >= 9) return 1;
	TaxiPark_ApplyDestCoords(playerid, g_TaxiGPS_cities[listitem][0], g_TaxiGPS_cities[listitem][1], g_TaxiGPS_cities[listitem][2]);
	return 1;
}

Dialog_Response:TP_DestVokzal(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenDestDialog(playerid);
	if(listitem < 0 || listitem >= 3) return 1;
	TaxiPark_ApplyDestCoords(playerid, g_TaxiGPS_vokzals[listitem][0], g_TaxiGPS_vokzals[listitem][1], g_TaxiGPS_vokzals[listitem][2]);
	return 1;
}


stock TaxiPark_FindNearestPoint(playerid, Float:points[][3], count, &Float:ox, &Float:oy, &Float:oz)
{
	new Float:px, Float:py, Float:pz;
	GetPlayerPos(playerid, px, py, pz);
	new best = 0;
	new Float:best_dist = 999999.0;
	for(new i = 0; i < count; i++)
	{
		new Float:d = GetDistanceBetweenPoints(px, py, pz, points[i][0], points[i][1], points[i][2]);
		if(d < best_dist)
		{
			best_dist = d;
			best = i;
		}
	}
	ox = points[best][0];
	oy = points[best][1];
	oz = points[best][2];
	return best;
}

Dialog_Response:TP_DestNear(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenDestDialog(playerid);
	if(listitem < 0 || listitem > 3) return 1;

	new Float:tx, Float:ty, Float:tz;

	switch(listitem)
	{
		case 0:
		{
			TaxiPark_FindNearestPoint(playerid, g_TaxiGPS_banks, 3, tx, ty, tz);
		}
		case 1:
		{
			TaxiPark_FindNearestPoint(playerid, g_TaxiGPS_public_places, 4, tx, ty, tz);
		}
		case 2:
		{
			TaxiPark_FindNearestPoint(playerid, g_TaxiGPS_autosalons, 6, tx, ty, tz);
		}
		case 3:
		{
			TaxiPark_FindNearestPoint(playerid, g_TaxiGPS_vokzals, 3, tx, ty, tz);
		}
	}

	TaxiPark_ApplyDestCoords(playerid, tx, ty, tz);
	return 1;
}

public TaxiPark_OnClientOrder(playerid, company, rate, payment, Float: x, Float: y, price, comment[])
{
	#pragma unused price, comment

	if(!IsPlayerConnected(playerid)) return 0;

	if(company < 0 || company >= TAXI_PARK_COUNT)
		company = 0;

	if(g_TaxiPlayerOrder[playerid][TPO_STATE] != TAXI_PLAYER_ORDER_NONE)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "У вас уже есть активный заказ такси", "");
		return 1;
	}

	// No drivers with a taken car in this park
	if(TaxiPark_CountDriversWithCar(company) <= 0)
	{
		ShowNotificationLaird(playerid, 2, 6, 0, 0, "В данном таксопарке нету водителей", "");
		return 1;
	}

	new Float: tx = g_TaxiPendingToX[playerid];
	new Float: ty = g_TaxiPendingToY[playerid];
	new Float: tz = g_TaxiPendingToZ[playerid];

	if(!g_TaxiDestSelected[playerid])
	{
		new Float: tmpz;
		GetPlayerPos(playerid, tx, ty, tmpz);
		tx = x;
		ty = y;
		tz = tmpz;
	}

	new Float: px, Float: py, Float: pz;
	GetPlayerPos(playerid, px, py, pz);

	new Float: dist = GetDistanceBetweenPoints(px, py, pz, tx, ty, tz);
	new final_price = TaxiPark_CalcPriceForPark(company, dist, rate);
	if(final_price <= 0)
		final_price = TaxiPark_CalcPrice(dist, rate); // fallback defaults
	g_TaxiPendingPrice[playerid] = final_price;

	if(GetPlayerMoney(playerid) < final_price)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Недостаточно денег для заказа такси", "");
		return 1;
	}

	g_TaxiPlayerOrder[playerid][TPO_STATE] = TAXI_PLAYER_ORDER_WAITING;
	g_TaxiPlayerOrder[playerid][TPO_PASSENGER] = playerid;
	g_TaxiPlayerOrder[playerid][TPO_DRIVER] = INVALID_PLAYER_ID;
	g_TaxiPlayerOrder[playerid][TPO_COMPANY] = company;
	g_TaxiPlayerOrder[playerid][TPO_FROM_X] = px;
	g_TaxiPlayerOrder[playerid][TPO_FROM_Y] = py;
	g_TaxiPlayerOrder[playerid][TPO_FROM_Z] = pz;
	g_TaxiPlayerOrder[playerid][TPO_TO_X] = tx;
	g_TaxiPlayerOrder[playerid][TPO_TO_Y] = ty;
	g_TaxiPlayerOrder[playerid][TPO_TO_Z] = tz;
	g_TaxiPlayerOrder[playerid][TPO_PRICE] = final_price;
	g_TaxiPlayerOrder[playerid][TPO_PAYMENT] = payment;
	g_TaxiPlayerOrder[playerid][TPO_RATE] = rate;

	ShowNotificationLaird(playerid, 3, 6, 0, 0, "Вы вызвали такси, ожидайте пока кто нибудь примет ваш вызов.", "");

	
	
	for(new i = 0, j = GetPlayerPoolSize(); i <= j; i++)
	{
		if(!IsPlayerConnected(i)) continue;
		if(TaxiPark_GetPlayerJob(i) != company) continue;
		if(GetPVarInt(i, TAXI_PARK_PVAR_VEHICLE) == 0) continue;
		ShowNotificationLaird(i, 4, 6, TAXI_PARK_NOTIFICATION_ID, 0, "У вас новый заказ", "принять");
	}

	return 1;
}

stock TaxiPark_ResetPlayerOrder(playerid)
{
	g_TaxiPlayerOrder[playerid][TPO_STATE] = TAXI_PLAYER_ORDER_NONE;
	g_TaxiPlayerOrder[playerid][TPO_PASSENGER] = INVALID_PLAYER_ID;
	g_TaxiPlayerOrder[playerid][TPO_DRIVER] = INVALID_PLAYER_ID;
	g_TaxiPlayerOrder[playerid][TPO_COMPANY] = -1;
	g_TaxiPlayerOrder[playerid][TPO_PRICE] = 0;
	g_TaxiPlayerOrder[playerid][TPO_PAYMENT] = 0;
	g_TaxiPlayerOrder[playerid][TPO_RATE] = 0;
	if(g_TaxiDistTimer[playerid] != 0)
	{
		KillTimer(g_TaxiDistTimer[playerid]);
		g_TaxiDistTimer[playerid] = 0;
	}
	g_TaxiDestSelected[playerid] = false;
	g_TaxiCompanySelected[playerid] = false;
	g_TaxiPendingDest[playerid] = -1;
	return 1;
}

stock TaxiPark_CancelPlayerOrder(playerid)
{
	if(!IsPlayerConnected(playerid)) return 0;

	new order_state = g_TaxiPlayerOrder[playerid][TPO_STATE];
	if(order_state == TAXI_PLAYER_ORDER_NONE)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "У вас нет активного заказа такси", "");
		return 1;
	}

	new driver = g_TaxiPlayerOrder[playerid][TPO_DRIVER];

	if(driver != INVALID_PLAYER_ID && IsPlayerConnected(driver))
	{
		ShowNotificationLaird(driver, 2, 5, 0, 0, "Игрок отменил вызов", "");
		SendClientMessage(driver, -1, "{ff2400}| {ffffff}Игрок отменил вызов");

		if(GetPVarInt(driver, "TaxiOrderIsPlayer") && GetPVarInt(driver, "TaxiOrderPassenger") == playerid)
		{
			DisablePlayerGPS(driver);
			if(g_TaxiPark_ArriveTimer[driver] != 0)
			{
				KillTimer(g_TaxiPark_ArriveTimer[driver]);
				g_TaxiPark_ArriveTimer[driver] = 0;
			}
			SetPVarInt(driver, TAXI_PARK_PVAR_ORDER_STAGE, 0);
			SetPVarInt(driver, "TaxiOrderIsPlayer", 0);
			SetPVarInt(driver, "TaxiOrderPassenger", INVALID_PLAYER_ID);
			g_TaxiPark_SelectedOrder[driver] = -1;
		}
	}

	TaxiPark_ResetPlayerOrder(playerid);
	DisablePlayerGPS(playerid);
	ShowNotificationLaird(playerid, 3, 5, 0, 0, "Вы отменили вызов такси", "");
	SendClientMessage(playerid, -1, "{33FF33}| {ffffff}Заказ такси отменён.");
	return 1;
}

forward TaxiPark_DistMessage(passenger);
public TaxiPark_DistMessage(passenger)
{
	if(!IsPlayerConnected(passenger)) return 0;
	if(g_TaxiPlayerOrder[passenger][TPO_STATE] != TAXI_PLAYER_ORDER_ACCEPTED &&
		g_TaxiPlayerOrder[passenger][TPO_STATE] != TAXI_PLAYER_ORDER_PICKUP)
		return 0;
	new driver = g_TaxiPlayerOrder[passenger][TPO_DRIVER];
	if(!IsPlayerConnected(driver)) return 0;
	new Float: px, Float: py, Float: pz, Float: dx, Float: dy, Float: dz;
	GetPlayerPos(passenger, px, py, pz);
	GetPlayerPos(driver, dx, dy, dz);
	new Float: dist = GetDistanceBetweenPoints(px, py, pz, dx, dy, dz);
	new msg[128];
	format(msg, sizeof msg, "[Taxi] Ваш таксист находится в %.0fм от вас", dist);
	SendClientMessage(passenger, -1, msg);
	format(msg, sizeof msg, "[Taxi] Клиент находится в %.0fм от вас", dist);
	SendClientMessage(driver, -1, msg);
	g_TaxiDistTimer[passenger] = SetTimerEx("TaxiPark_DistMessage", 15000, false, "i", passenger);
	return 1;
}

public TaxiPark_OnTaxiGUI(playerid, action, company, dest_id)
{
	if(!IsPlayerConnected(playerid)) return 0;

	
	if(action == 1)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "В разработке", "");
		return 1;
	}

	if(action == 2)
	{
		if(g_TaxiDriverOrderCount[playerid] <= 0)
		{
			ShowNotificationLaird(playerid, 2, 5, 0, 0, "Больше заказов на данный момент нету.", "");
			ShowTaxiGUI(playerid, 0.11, 0, GetPlayerMoney(playerid), false);
			return 1;
		}
		g_TaxiDriverOrderIdx[playerid]++;
		if(g_TaxiDriverOrderIdx[playerid] >= g_TaxiDriverOrderCount[playerid])
		{
			ShowNotificationLaird(playerid, 2, 5, 0, 0, "Больше заказов на данный момент нету.", "");
			g_TaxiDriverOrderIdx[playerid] = g_TaxiDriverOrderCount[playerid] - 1;
		}
		ShowTaxiGUI(playerid, 0.11, g_TaxiDriverOrderCount[playerid], GetPlayerMoney(playerid), false);
		return 1;
	}

	if(action == 3)
	{
		if(g_TaxiDriverOrderCount[playerid] <= 0)
		{
			ShowNotificationLaird(playerid, 2, 5, 0, 0, "Больше заказов на данный момент нету.", "");
			ShowTaxiGUI(playerid, 0.11, 0, GetPlayerMoney(playerid), false);
			return 1;
		}
		g_TaxiDriverOrderIdx[playerid]--;
		if(g_TaxiDriverOrderIdx[playerid] < 0)
		{
			ShowNotificationLaird(playerid, 2, 5, 0, 0, "Больше заказов на данный момент нету.", "");
			g_TaxiDriverOrderIdx[playerid] = 0;
		}
		ShowTaxiGUI(playerid, 0.11, g_TaxiDriverOrderCount[playerid], GetPlayerMoney(playerid), false);
		return 1;
	}

	
	if(action == 4)
	{
		TaxiPark_BuildDriverOrders(playerid);
		new idx = g_TaxiDriverOrderIdx[playerid];
		if(g_TaxiDriverOrderCount[playerid] <= 0 || idx < 0 || idx >= g_TaxiDriverOrderCount[playerid])
		{
			ShowNotificationLaird(playerid, 2, 5, 0, 0, "Больше заказов на данный момент нету.", "");
			return 1;
		}
		if(GetPVarInt(playerid, TAXI_PARK_PVAR_ORDER_STAGE) != 0)
		{
			SendClientMessage(playerid, -1, "{ff2400}| {ffffff}У вас уже есть активный заказ такси");
			return 1;
		}
		if(g_TaxiDriverOrderType[playerid][idx] == 0)
		{
			// Delivery: OrderId = shared slot
			new park_id = TaxiPark_GetPlayerJob(playerid);
			new slot = g_TaxiDriverOrderId[playerid][idx];
			if(park_id == -1 || slot < 0 || slot >= TAXI_SHARED_MAX || g_TaxiShared[park_id][slot][TS_ACTIVE] != 1)
			{
				ShowNotificationLaird(playerid, 2, 5, 0, 0, "данный вызов уже принят", "");
				TaxiPark_BuildDriverOrders(playerid);
				ShowTaxiGUI(playerid, 0.11, g_TaxiDriverOrderCount[playerid], g_TaxiDayIncome[playerid], false);
				return 1;
			}
			// Take shared order for whole park
			g_TaxiShared[park_id][slot][TS_ACTIVE] = 2;
			g_TaxiShared[park_id][slot][TS_TAKEN_BY] = playerid;
			if(g_TaxiSharedCount[park_id] > 0) g_TaxiSharedCount[park_id]--;

			new Float: dx = g_TaxiShared[park_id][slot][TS_TO_X];
			new Float: dy = g_TaxiShared[park_id][slot][TS_TO_Y];
			new Float: dz = g_TaxiShared[park_id][slot][TS_TO_Z];
			new price = g_TaxiShared[park_id][slot][TS_PRICE];
			g_TaxiPark_SelectedOrder[playerid] = slot;
			SetPVarFloat(playerid, TAXI_PARK_PVAR_DEST_X, dx);
			SetPVarFloat(playerid, TAXI_PARK_PVAR_DEST_Y, dy);
			SetPVarFloat(playerid, TAXI_PARK_PVAR_DEST_Z, dz);
			SetPVarInt(playerid, "TaxiOrderPrice", price);
			SetPVarInt(playerid, TAXI_PARK_PVAR_ORDER_STAGE, 2);
			SetPVarInt(playerid, "TaxiOrderIsPlayer", 0);
			SetPVarInt(playerid, "TaxiOrderIsDelivery", 1);
			SetPVarInt(playerid, "TaxiSharedSlot", slot);

			EnablePlayerGPS(playerid, 0, dx, dy, dz, "Доставьте ремонтный набор");
			if(g_TaxiPark_ArriveTimer[playerid] != 0) KillTimer(g_TaxiPark_ArriveTimer[playerid]);
			g_TaxiPark_ArriveTimer[playerid] = SetTimerEx("TaxiPark_CheckArrive", 1000, true, "i", playerid);
			SendClientMessage(playerid, -1, "{33FF33}| {ffffff}Вы приняли вызов типа: \"Доставка\"");
			SendClientMessage(playerid, -1, "{33FF33}| {ffffff}Мы выдали вам ремонтный набор. И вам необходимо довести ремонтный набор на точку отмеченную вам на карте");
			ShowNotificationLaird(playerid, 3, 5, 0, 0, "Вызов принят: Доставка", "");
		}
		else
		{
			new passenger = g_TaxiDriverOrderId[playerid][idx];
			if(!IsPlayerConnected(passenger) || g_TaxiPlayerOrder[passenger][TPO_STATE] != TAXI_PLAYER_ORDER_WAITING)
			{
				ShowNotificationLaird(playerid, 2, 5, 0, 0, "данный вызов уже принят", "");
				return 1;
			}
			g_TaxiPlayerOrder[passenger][TPO_STATE] = TAXI_PLAYER_ORDER_ACCEPTED;
			g_TaxiPlayerOrder[passenger][TPO_DRIVER] = playerid;
			SetPVarInt(playerid, TAXI_PARK_PVAR_ORDER_STAGE, 1);
			SetPVarInt(playerid, "TaxiOrderIsPlayer", 1);
			SetPVarInt(playerid, "TaxiOrderPassenger", passenger);
			printf("[TAXI GUI ACCEPT] driver=%d passenger=%d -> UpdateTaxiOrderDriverFound", playerid, passenger);
			TaxiPark_UpdateTaxiOrderDriverFound(passenger, playerid);
			EnablePlayerGPS(playerid, 0, g_TaxiPlayerOrder[passenger][TPO_FROM_X], g_TaxiPlayerOrder[passenger][TPO_FROM_Y], g_TaxiPlayerOrder[passenger][TPO_FROM_Z], "Едьте к клиенту по GPS");
			if(g_TaxiPark_ArriveTimer[playerid] != 0) KillTimer(g_TaxiPark_ArriveTimer[playerid]);
			g_TaxiPark_ArriveTimer[playerid] = SetTimerEx("TaxiPark_CheckArrive", 1000, true, "i", playerid);
			// Board watch from accept moment (not only after arrive) — anticheat eats StateChange
			TaxiPark_StartBoardWatch(playerid);
			SendClientMessage(playerid, -1, "{33FF33}| {ffffff}Вызов от игрока принят. Езжайте к клиенту.");
			ShowNotificationLaird(passenger, 3, 5, 0, 0, "Ваш вызов принят, ожидайте", "");
			new dname[24], msg[144];
			GetPlayerName(playerid, dname, sizeof dname);
			format(msg, sizeof msg, "Ваш таксист выехал, Имя таксиста: %s", dname);
			SendClientMessage(passenger, -1, msg);
			SendClientMessage(passenger, -1, "Не уходите никуда от места где вы вызвали такси, иначе ваш заказ будет отменен");
			if(g_TaxiDistTimer[passenger] != 0) KillTimer(g_TaxiDistTimer[passenger]);
			g_TaxiDistTimer[passenger] = SetTimerEx("TaxiPark_DistMessage", 15000, false, "i", passenger);
		}
		TaxiPark_BuildDriverOrders(playerid);
		return 1;
	}
	return 1;
}


stock TaxiPark_GetAccID(playerid)
{
	#pragma unused playerid
	return -1;
}

stock TaxiPark_IsOwner(playerid, park_id)
{
	if(park_id < 0 || park_id >= TAXI_PARK_COUNT) return 0;
	if(g_TaxiCompany[park_id][TC_OWNER_ID] == -1 && !g_TaxiCompanyOwnerName[park_id][0]) return 0;
	if(!strcmp(g_TaxiCompanyOwnerName[park_id], "Государство", true)) return 0;
	new name[24];
	GetPlayerName(playerid, name, sizeof name);
	if(!strcmp(name, g_TaxiCompanyOwnerName[park_id], true)) return 1;
	return 0;
}

stock TaxiPark_CountDrivers(park_id)
{
	new count = 0;
	for(new i = 0, j = GetPlayerPoolSize(); i <= j; i++)
	{
		if(!IsPlayerConnected(i)) continue;
		if(TaxiPark_GetPlayerJob(i) == park_id) count++;
	}
	return count;
}

stock TaxiPark_GetSafeMax(park_id)
{
	if(g_TaxiCompany[park_id][TC_UPG_SAFE]) return TAXI_COMPANY_SAFE_UPG;
	return TAXI_COMPANY_SAFE_BASE;
}

stock TaxiPark_GetStaffMax(park_id)
{
	if(g_TaxiCompany[park_id][TC_UPG_STAFF]) return TAXI_COMPANY_STAFF_UPG;
	return TAXI_COMPANY_STAFF_BASE;
}

stock TaxiPark_GetCarsMax(park_id)
{
	if(g_TaxiCompany[park_id][TC_UPG_FLEET]) return TAXI_COMPANY_CARS_UPG;
	return TAXI_COMPANY_CARS_BASE;
}

stock TaxiPark_BoostActive(park_id, field)
{
	new until = g_TaxiCompany[park_id][field];
	if(until <= 0) return 0;
	return (gettime() < until);
}

stock TaxiPark_RankName(rank, dest[], size = sizeof dest)
{
	switch(rank)
	{
		case 1: format(dest, size, "%s", "Комфорт");
		case 2: format(dest, size, "%s", "Бизнес");
		default: format(dest, size, "%s", "Эконом");
	}
	return 1;
}

stock TaxiPark_UpgStatus(owned, dest[], size = sizeof dest)
{
	if(owned) format(dest, size, "{33AA33}[%s]", "Приобретено");
	else format(dest, size, "{FF3333}[%s]", "Не приобретено");
	return 1;
}

stock TaxiPark_BoostStatus(active, dest[], size = sizeof dest)
{
	if(active) format(dest, size, "{33AA33}[%s]", "Действует");
	else format(dest, size, "{FFCC00}[%s]", "Не действует");
	return 1;
}


// Гарантирует, что в автопарке есть хотя бы 1 машина среднего класса (Комфорт)
#define TAXI_PARK_MID_CLASS			(1)
#define TAXI_PARK_MID_CAR_IDX		(1) // индекс в g_TaxiParkCars (411 - Комфорт)

stock TaxiPark_EnsureMidClassCar(park_id)
{
	if(park_id < 0 || park_id >= TAXI_PARK_COUNT) return 0;

	new free_slot = -1, last_slot = -1;
	for(new v = 0; v < TAXI_PARK_CAR_COUNT; v++)
	{
		if(g_TaxiFleetEnabled[park_id][v])
		{
			// Машина среднего класса уже есть
			if(g_TaxiFleetClass[park_id][v] == TAXI_PARK_MID_CLASS) return 0;
			if(g_TaxiFleetTaken[park_id][v] == INVALID_PLAYER_ID) last_slot = v;
		}
		else if(free_slot == -1) free_slot = v;
	}

	new slot = free_slot;
	if(slot == -1) slot = last_slot; // свободных слотов нет - заменяем последнюю незанятую машину
	if(slot == -1) return 0;

	g_TaxiFleetEnabled[park_id][slot] = 1;
	g_TaxiFleetModel[park_id][slot] = g_TaxiParkCars[TAXI_PARK_MID_CAR_IDX];
	format(g_TaxiFleetName[park_id][slot], 32, "%s", g_TaxiParkCarNames[TAXI_PARK_MID_CAR_IDX]);
	g_TaxiFleetPrice[park_id][slot] = g_TaxiParkCarPrice[TAXI_PARK_MID_CAR_IDX];
	g_TaxiFleetRank[park_id][slot] = TAXI_PARK_MID_CLASS;
	g_TaxiFleetClass[park_id][slot] = TAXI_PARK_MID_CLASS;

	new cnt = 0;
	for(new v = 0; v < TAXI_PARK_CAR_COUNT; v++)
		if(g_TaxiFleetEnabled[park_id][v]) cnt++;
	g_TaxiCompany[park_id][TC_CARS] = cnt;
	return 1;
}

stock TaxiPark_LoadCompanies()
{
	mysql_tquery(mysql,
		"CREATE TABLE IF NOT EXISTS `taxi_by_workk` (\
		`park_id` INT NOT NULL PRIMARY KEY,\
		`owner_id` INT NOT NULL DEFAULT -1,\
		`owner_name` VARCHAR(24) NOT NULL DEFAULT '',\
		`balance` INT NOT NULL DEFAULT 0,\
		`rating` FLOAT NOT NULL DEFAULT 5.0,\
		`orders` INT NOT NULL DEFAULT 0,\
		`cars` INT NOT NULL DEFAULT 0,\
		`rent_days` INT NOT NULL DEFAULT 27,\
		`price_eco` INT NOT NULL DEFAULT 300,\
		`price_com` INT NOT NULL DEFAULT 450,\
		`price_biz` INT NOT NULL DEFAULT 600,\
		`pct_eco` INT NOT NULL DEFAULT 40,\
		`pct_com` INT NOT NULL DEFAULT 40,\
		`pct_biz` INT NOT NULL DEFAULT 50,\
		`upg_fleet` TINYINT NOT NULL DEFAULT 0,\
		`upg_staff` TINYINT NOT NULL DEFAULT 0,\
		`upg_safe` TINYINT NOT NULL DEFAULT 0,\
		`upg_gas` TINYINT NOT NULL DEFAULT 0,\
		`upg_disp` TINYINT NOT NULL DEFAULT 0,\
		`upg_boost_cd` INT NOT NULL DEFAULT 0,\
		`boost_profit` INT NOT NULL DEFAULT 0,\
		`boost_exp` INT NOT NULL DEFAULT 0,\
		`boost_rating` INT NOT NULL DEFAULT 0,\
		`boost_delivery` INT NOT NULL DEFAULT 0,\
		`boost_client` INT NOT NULL DEFAULT 0,\
		`boost_fast` INT NOT NULL DEFAULT 0,\
		`f0_en` TINYINT NOT NULL DEFAULT 0, `f0_model` INT NOT NULL DEFAULT 0, `f0_name` VARCHAR(32) NOT NULL DEFAULT '', `f0_price` INT NOT NULL DEFAULT 1000, `f0_rank` TINYINT NOT NULL DEFAULT 0, `f0_class` TINYINT NOT NULL DEFAULT 0,\
		`f1_en` TINYINT NOT NULL DEFAULT 0, `f1_model` INT NOT NULL DEFAULT 0, `f1_name` VARCHAR(32) NOT NULL DEFAULT '', `f1_price` INT NOT NULL DEFAULT 1000, `f1_rank` TINYINT NOT NULL DEFAULT 0, `f1_class` TINYINT NOT NULL DEFAULT 0,\
		`f2_en` TINYINT NOT NULL DEFAULT 0, `f2_model` INT NOT NULL DEFAULT 0, `f2_name` VARCHAR(32) NOT NULL DEFAULT '', `f2_price` INT NOT NULL DEFAULT 1000, `f2_rank` TINYINT NOT NULL DEFAULT 0, `f2_class` TINYINT NOT NULL DEFAULT 0\
		) ENGINE=InnoDB DEFAULT CHARSET=cp1251");
	mysql_tquery(mysql, "SELECT * FROM `taxi_by_workk`", "TaxiPark_OnCompaniesLoad", "");
	return 1;
}

public TaxiPark_OnCompaniesLoad()
{
	new rows = cache_num_rows();
	new bool: park_in_db[TAXI_PARK_COUNT];
	for(new r = 0; r < rows; r++)
	{
		new park_id = cache_get_field_content_int(r, "park_id");
		if(park_id < 0 || park_id >= TAXI_PARK_COUNT) continue;
		park_in_db[park_id] = true;

		g_TaxiCompany[park_id][TC_OWNER_ID] = cache_get_field_content_int(r, "owner_id");
		cache_get_field_content(r, "owner_name", g_TaxiCompanyOwnerName[park_id], .max_len = 24);
		if(g_TaxiCompany[park_id][TC_OWNER_ID] <= 0 || !g_TaxiCompanyOwnerName[park_id][0])
			format(g_TaxiCompanyOwnerName[park_id], 24, "%s", "Государство");

		g_TaxiCompany[park_id][TC_BALANCE] = cache_get_field_content_int(r, "balance");
		g_TaxiCompany[park_id][TC_RATING] = cache_get_field_content_float(r, "rating");
		g_TaxiCompany[park_id][TC_ORDERS] = cache_get_field_content_int(r, "orders");
		g_TaxiCompany[park_id][TC_CARS] = cache_get_field_content_int(r, "cars");
		g_TaxiCompany[park_id][TC_RENT_DAYS] = cache_get_field_content_int(r, "rent_days");
		g_TaxiCompany[park_id][TC_PRICE_ECO] = cache_get_field_content_int(r, "price_eco");
		g_TaxiCompany[park_id][TC_PRICE_COM] = cache_get_field_content_int(r, "price_com");
		g_TaxiCompany[park_id][TC_PRICE_BIZ] = cache_get_field_content_int(r, "price_biz");

		new pe = cache_get_field_content_int(r, "pct_eco");
		new pc = cache_get_field_content_int(r, "pct_com");
		new pb = cache_get_field_content_int(r, "pct_biz");
		if(pe >= 20 && pe <= 75) g_TaxiDriverPct[park_id][0] = pe;
		if(pc >= 20 && pc <= 75) g_TaxiDriverPct[park_id][1] = pc;
		if(pb >= 20 && pb <= 75) g_TaxiDriverPct[park_id][2] = pb;

		g_TaxiCompany[park_id][TC_UPG_FLEET] = cache_get_field_content_int(r, "upg_fleet");
		g_TaxiCompany[park_id][TC_UPG_STAFF] = cache_get_field_content_int(r, "upg_staff");
		g_TaxiCompany[park_id][TC_UPG_SAFE] = cache_get_field_content_int(r, "upg_safe");
		g_TaxiCompany[park_id][TC_UPG_GAS] = cache_get_field_content_int(r, "upg_gas");
		g_TaxiCompany[park_id][TC_UPG_DISP] = cache_get_field_content_int(r, "upg_disp");
		g_TaxiCompany[park_id][TC_UPG_BOOST_CD] = cache_get_field_content_int(r, "upg_boost_cd");
		g_TaxiCompany[park_id][TC_BOOST_PROFIT] = cache_get_field_content_int(r, "boost_profit");
		g_TaxiCompany[park_id][TC_BOOST_EXP] = cache_get_field_content_int(r, "boost_exp");
		g_TaxiCompany[park_id][TC_BOOST_RATING] = cache_get_field_content_int(r, "boost_rating");
		g_TaxiCompany[park_id][TC_BOOST_DELIVERY] = cache_get_field_content_int(r, "boost_delivery");
		g_TaxiCompany[park_id][TC_BOOST_CLIENT] = cache_get_field_content_int(r, "boost_client");
		g_TaxiCompany[park_id][TC_BOOST_FAST] = cache_get_field_content_int(r, "boost_fast");

		g_TaxiFleetEnabled[park_id][0] = cache_get_field_content_int(r, "f0_en");
		g_TaxiFleetModel[park_id][0] = cache_get_field_content_int(r, "f0_model");
		cache_get_field_content(r, "f0_name", g_TaxiFleetName[park_id][0], .max_len = 32);
		g_TaxiFleetPrice[park_id][0] = cache_get_field_content_int(r, "f0_price");
		g_TaxiFleetRank[park_id][0] = cache_get_field_content_int(r, "f0_rank");
		g_TaxiFleetClass[park_id][0] = cache_get_field_content_int(r, "f0_class");

		g_TaxiFleetEnabled[park_id][1] = cache_get_field_content_int(r, "f1_en");
		g_TaxiFleetModel[park_id][1] = cache_get_field_content_int(r, "f1_model");
		cache_get_field_content(r, "f1_name", g_TaxiFleetName[park_id][1], .max_len = 32);
		g_TaxiFleetPrice[park_id][1] = cache_get_field_content_int(r, "f1_price");
		g_TaxiFleetRank[park_id][1] = cache_get_field_content_int(r, "f1_rank");
		g_TaxiFleetClass[park_id][1] = cache_get_field_content_int(r, "f1_class");

		g_TaxiFleetEnabled[park_id][2] = cache_get_field_content_int(r, "f2_en");
		g_TaxiFleetModel[park_id][2] = cache_get_field_content_int(r, "f2_model");
		cache_get_field_content(r, "f2_name", g_TaxiFleetName[park_id][2], .max_len = 32);
		g_TaxiFleetPrice[park_id][2] = cache_get_field_content_int(r, "f2_price");
		g_TaxiFleetRank[park_id][2] = cache_get_field_content_int(r, "f2_rank");
		g_TaxiFleetClass[park_id][2] = cache_get_field_content_int(r, "f2_class");

		new cnt = 0;
		for(new v = 0; v < TAXI_PARK_CAR_COUNT; v++)
			if(g_TaxiFleetEnabled[park_id][v]) cnt++;
		g_TaxiCompany[park_id][TC_CARS] = cnt;
	}
	printf("[TAXI] Loaded %d companies from taxi_by_workk", rows);

	// В каждом таксопарке должна быть хотя бы 1 машина среднего класса
	for(new p = 0; p < TAXI_PARK_COUNT; p++)
	{
		if(TaxiPark_EnsureMidClassCar(p) && park_in_db[p])
			TaxiPark_SaveCompany(p);
	}
	return 1;
}

stock TaxiPark_SaveCompany(park_id)
{
	if(park_id < 0 || park_id >= TAXI_PARK_COUNT) return 0;

	new cnt = 0;
	for(new v = 0; v < TAXI_PARK_CAR_COUNT; v++)
		if(g_TaxiFleetEnabled[park_id][v]) cnt++;
	g_TaxiCompany[park_id][TC_CARS] = cnt;

	new query[1600];
	mysql_format(mysql, query, sizeof query,
		"INSERT INTO `taxi_by_workk` (		park_id,owner_id,owner_name,balance,rating,orders,cars,rent_days,		price_eco,price_com,price_biz,pct_eco,pct_com,pct_biz,		upg_fleet,upg_staff,upg_safe,upg_gas,upg_disp,upg_boost_cd,		boost_profit,boost_exp,boost_rating,boost_delivery,boost_client,boost_fast,		f0_en,f0_model,f0_name,f0_price,f0_rank,f0_class,		f1_en,f1_model,f1_name,f1_price,f1_rank,f1_class,		f2_en,f2_model,f2_name,f2_price,f2_rank,f2_class		) VALUES (		%d,%d,'%e',%d,%f,%d,%d,%d,		%d,%d,%d,%d,%d,%d,		%d,%d,%d,%d,%d,%d,		%d,%d,%d,%d,%d,%d,		%d,%d,'%e',%d,%d,%d,		%d,%d,'%e',%d,%d,%d,		%d,%d,'%e',%d,%d,%d		) ON DUPLICATE KEY UPDATE 		owner_id=%d,owner_name='%e',balance=%d,rating=%f,orders=%d,cars=%d,rent_days=%d,		price_eco=%d,price_com=%d,price_biz=%d,pct_eco=%d,pct_com=%d,pct_biz=%d,		upg_fleet=%d,upg_staff=%d,upg_safe=%d,upg_gas=%d,upg_disp=%d,upg_boost_cd=%d,		boost_profit=%d,boost_exp=%d,boost_rating=%d,boost_delivery=%d,boost_client=%d,boost_fast=%d,		f0_en=%d,f0_model=%d,f0_name='%e',f0_price=%d,f0_rank=%d,f0_class=%d,		f1_en=%d,f1_model=%d,f1_name='%e',f1_price=%d,f1_rank=%d,f1_class=%d,		f2_en=%d,f2_model=%d,f2_name='%e',f2_price=%d,f2_rank=%d,f2_class=%d",
		park_id,
		g_TaxiCompany[park_id][TC_OWNER_ID], g_TaxiCompanyOwnerName[park_id],
		g_TaxiCompany[park_id][TC_BALANCE], g_TaxiCompany[park_id][TC_RATING],
		g_TaxiCompany[park_id][TC_ORDERS], g_TaxiCompany[park_id][TC_CARS], g_TaxiCompany[park_id][TC_RENT_DAYS],
		g_TaxiCompany[park_id][TC_PRICE_ECO], g_TaxiCompany[park_id][TC_PRICE_COM], g_TaxiCompany[park_id][TC_PRICE_BIZ],
		g_TaxiDriverPct[park_id][0], g_TaxiDriverPct[park_id][1], g_TaxiDriverPct[park_id][2],
		g_TaxiCompany[park_id][TC_UPG_FLEET], g_TaxiCompany[park_id][TC_UPG_STAFF], g_TaxiCompany[park_id][TC_UPG_SAFE],
		g_TaxiCompany[park_id][TC_UPG_GAS], g_TaxiCompany[park_id][TC_UPG_DISP], g_TaxiCompany[park_id][TC_UPG_BOOST_CD],
		g_TaxiCompany[park_id][TC_BOOST_PROFIT], g_TaxiCompany[park_id][TC_BOOST_EXP], g_TaxiCompany[park_id][TC_BOOST_RATING],
		g_TaxiCompany[park_id][TC_BOOST_DELIVERY], g_TaxiCompany[park_id][TC_BOOST_CLIENT], g_TaxiCompany[park_id][TC_BOOST_FAST],
		g_TaxiFleetEnabled[park_id][0], g_TaxiFleetModel[park_id][0], g_TaxiFleetName[park_id][0], g_TaxiFleetPrice[park_id][0], g_TaxiFleetRank[park_id][0], g_TaxiFleetClass[park_id][0],
		g_TaxiFleetEnabled[park_id][1], g_TaxiFleetModel[park_id][1], g_TaxiFleetName[park_id][1], g_TaxiFleetPrice[park_id][1], g_TaxiFleetRank[park_id][1], g_TaxiFleetClass[park_id][1],
		g_TaxiFleetEnabled[park_id][2], g_TaxiFleetModel[park_id][2], g_TaxiFleetName[park_id][2], g_TaxiFleetPrice[park_id][2], g_TaxiFleetRank[park_id][2], g_TaxiFleetClass[park_id][2],
		g_TaxiCompany[park_id][TC_OWNER_ID], g_TaxiCompanyOwnerName[park_id],
		g_TaxiCompany[park_id][TC_BALANCE], g_TaxiCompany[park_id][TC_RATING],
		g_TaxiCompany[park_id][TC_ORDERS], g_TaxiCompany[park_id][TC_CARS], g_TaxiCompany[park_id][TC_RENT_DAYS],
		g_TaxiCompany[park_id][TC_PRICE_ECO], g_TaxiCompany[park_id][TC_PRICE_COM], g_TaxiCompany[park_id][TC_PRICE_BIZ],
		g_TaxiDriverPct[park_id][0], g_TaxiDriverPct[park_id][1], g_TaxiDriverPct[park_id][2],
		g_TaxiCompany[park_id][TC_UPG_FLEET], g_TaxiCompany[park_id][TC_UPG_STAFF], g_TaxiCompany[park_id][TC_UPG_SAFE],
		g_TaxiCompany[park_id][TC_UPG_GAS], g_TaxiCompany[park_id][TC_UPG_DISP], g_TaxiCompany[park_id][TC_UPG_BOOST_CD],
		g_TaxiCompany[park_id][TC_BOOST_PROFIT], g_TaxiCompany[park_id][TC_BOOST_EXP], g_TaxiCompany[park_id][TC_BOOST_RATING],
		g_TaxiCompany[park_id][TC_BOOST_DELIVERY], g_TaxiCompany[park_id][TC_BOOST_CLIENT], g_TaxiCompany[park_id][TC_BOOST_FAST],
		g_TaxiFleetEnabled[park_id][0], g_TaxiFleetModel[park_id][0], g_TaxiFleetName[park_id][0], g_TaxiFleetPrice[park_id][0], g_TaxiFleetRank[park_id][0], g_TaxiFleetClass[park_id][0],
		g_TaxiFleetEnabled[park_id][1], g_TaxiFleetModel[park_id][1], g_TaxiFleetName[park_id][1], g_TaxiFleetPrice[park_id][1], g_TaxiFleetRank[park_id][1], g_TaxiFleetClass[park_id][1],
		g_TaxiFleetEnabled[park_id][2], g_TaxiFleetModel[park_id][2], g_TaxiFleetName[park_id][2], g_TaxiFleetPrice[park_id][2], g_TaxiFleetRank[park_id][2], g_TaxiFleetClass[park_id][2]
	);
	mysql_tquery(mysql, query);
	return 1;
}

stock TaxiPark_OpenMainMenu(playerid)
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Вы не устроены ни в одном таксопарке", "");
		return 0;
	}
	new caption[72], list[700];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Управление таксокомпанией");
	format(list, sizeof list,
		"#\t%s\t%s\n#1.\t%s\t%s\n#2.\t%s\t%s\n#3.\t%s\t%s\n#4.\t%s\t%s\n#5.\t%s\t%s\n#6.\t%s\t%s\n#7.\t%s\t%s\n#8.\t%s\t%s\n#9.\t%s\t%s",
		"Название", "Доступное действие",
		"Информация о компании", "Нажмите для взаимодействия",
		"Управление компанией", "Нажмите для взаимодействия",
		"Улучшения компании", "Нажмите для взаимодействия",
		"Бусты компании", "Нажмите для взаимодействия",
		"Список сотрудников компании", "Нажмите для взаимодействия",
		"Личная карточка таксиста", "Нажмите для взаимодействия",
		"Сейф", "Нажмите для взаимодействия",
		"Помощь по компании", "Нажмите для взаимодействия",
		"Покинуть компанию", "Нажмите для взаимодействия");
	Dialog_Open(playerid, "TaxiPark_TMenuMain", DIALOG_STYLE_TABLIST_HEADERS, caption, list, "Далее", "Закрыть");
	return 1;
}

cmd:tmenu(playerid, params[])
{
	#pragma unused params
	TaxiPark_OpenMainMenu(playerid);
	return 1;
}

Dialog_Response:TaxiPark_TMenuMain(playerid, response, listitem, inputtext[])
{
	if(!response) return 1;
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	switch(listitem)
	{
		case 0: TaxiPark_OpenInfo(playerid, park_id);
		case 1: TaxiPark_OpenManage(playerid, park_id);
		case 2: TaxiPark_OpenUpgrades(playerid, park_id);
		case 3: TaxiPark_OpenBoosts(playerid, park_id);
		case 4: TaxiPark_OpenStaffMenu(playerid, park_id);
		case 5: TaxiPark_OpenPersonalCard(playerid, park_id);
		case 6: TaxiPark_OpenSafeMenu(playerid, park_id);
		case 7: TaxiPark_OpenHelp(playerid);
		case 8: TaxiPark_OpenLeave(playerid);
	}
	return 1;
}

Dialog_Response:TaxiPark_TMenuBack(playerid, response, listitem, inputtext[])
{
	#pragma unused response, listitem, inputtext
	TaxiPark_OpenMainMenu(playerid);
	return 1;
}

stock TaxiPark_OpenInfo(playerid, park_id)
{
	new caption[72], info[1200];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Информация о компании");
	new drivers = TaxiPark_CountDrivers(park_id);
	new car_count = g_TaxiCompany[park_id][TC_CARS];
	if(car_count < 1) car_count = TaxiPark_GetCarsMax(park_id);
	format(info, sizeof info,
		"%s %s\n\n1. %s: %s\n2. %s: %.2f\n3. %s: %d\n4. %s: %d %s\n5. %s: %d %s\n6. %s: %d %s (%s %d %s)\n\n7. %s:\n* %s: %d %s\n* %s: %d %s\n* %s: %d %s\n\n8. %s:\n%s\n- %s 120 180 40\n- %s 225 275 45\n- %s 375 375 50",
		"Информация о компании", g_TaxiPark[park_id][TP_NAME],
		"Владелец компании", g_TaxiCompanyOwnerName[park_id],
		"Рейтинг компании", g_TaxiCompany[park_id][TC_RATING],
		"Количество выполненных заказов", g_TaxiCompany[park_id][TC_ORDERS],
		"Количество машин в автопарке", car_count, "шт.",
		"Количество водителей в компании", drivers, "шт.",
		"Аренда помещения", TAXI_COMPANY_RENT_DAY, "рублей в день",
		"Оплачено на", g_TaxiCompany[park_id][TC_RENT_DAYS], "дней",
		"Стоимость 1 километра для разных типов",
		"Эконом", g_TaxiCompany[park_id][TC_PRICE_ECO], "рублей",
		"Комфорт", g_TaxiCompany[park_id][TC_PRICE_COM], "рублей",
		"Бизнес", g_TaxiCompany[park_id][TC_PRICE_BIZ], "рублей",
		"Доход водителя и компании за 1 км",
		"Класс  Водитель  Компания  Процент",
		"Эконом", "Комфорт", "Бизнес");
	Dialog_Open(playerid, "TaxiPark_TMenuBack", DIALOG_STYLE_MSGBOX, caption, info, "Назад", "");
	return 1;
}


stock TaxiPark_AddProfit(park_id, amount)
{
	if(park_id < 0 || park_id >= TAXI_PARK_COUNT || amount <= 0) return 0;
	new biz = g_TaxiParkBizID[park_id];
	if(biz < 0) return 0;
	new sql_id = GetBusinessData(biz, B_SQL_ID);
	new query[256];
	mysql_format(mysql, query, sizeof query,
		"INSERT INTO business_profit (bid,uid,uip,time,money,view) VALUES (%d,0,'taxi',%d,%d,1)",
		sql_id, gettime(), amount);
	mysql_tquery(mysql, query);
	return 1;
}

stock TaxiPark_OpenManage(playerid, park_id)
{
	new caption[72], list[700];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Управление компанией");
	if(!TaxiPark_IsOwner(playerid, park_id))
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Доступно только директору таксокомпании", "");
		return TaxiPark_OpenMainMenu(playerid);
	}
	format(list, sizeof list,
		"#\t%s\t%s\n#1.\t%s\t%s\n#2.\t%s\t%s\n#3.\t%s\t%s\n#4.\t%s\t%s\n#5.\t%s\t%s",
		"Наименование", "Доступное действие",
		"Управление автопарком", "Нажмите для взаимодействия",
		"Изменение цены за поездку", "Нажмите для взаимодействия",
		"Изменение процента водителю", "Нажмите для взаимодействия",
		"Увольнение игрока", "Нажмите для взаимодействия",
		"Финансовая статистика", "Нажмите для взаимодействия");
	Dialog_Open(playerid, "TaxiPark_TMenuManage", DIALOG_STYLE_TABLIST_HEADERS, caption, list, "Выбрать", "Назад");
	return 1;
}

Dialog_Response:TaxiPark_TMenuManage(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenMainMenu(playerid);
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(!TaxiPark_IsOwner(playerid, park_id)) return TaxiPark_OpenMainMenu(playerid);
	switch(listitem)
	{
		case 0: TaxiPark_OpenFleetManage(playerid, park_id);
		case 1: TaxiPark_OpenPriceManage(playerid, park_id);
		case 2: TaxiPark_OpenPctManage(playerid, park_id);
		case 3: TaxiPark_OpenFirePlayer(playerid, park_id);
		case 4: TaxiPark_OpenFinanceStats(playerid, park_id);
	}
	return 1;
}


stock TaxiPark_OpenAddVehicle(playerid, park_id)
{
	#pragma unused park_id
	new query[128];
	mysql_format(mysql, query, sizeof query,
		"SELECT id, model_id FROM ownable_cars WHERE owner_id=%d LIMIT 30",
		GetPlayerAccountID(playerid));
	mysql_tquery(mysql, query, "TaxiPark_OnPlayerCarsLoad", "i", playerid);
	return 1;
}

forward TaxiPark_OnPlayerCarsLoad(playerid);
public TaxiPark_OnPlayerCarsLoad(playerid)
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	new rows = cache_num_rows();
	if(rows <= 0)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "У вас нет личного транспорта", "");
		return TaxiPark_OpenFleetManage(playerid, park_id);
	}
	new caption[72], list[1200], name[32];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Добавление тс в таксопарк");
	list[0] = 0;
	new count = 0;
	for(new i = 0; i < rows; i++)
	{
		new sql_id = cache_get_field_content_int(i, "id");
		new model = cache_get_field_content_int(i, "model_id");
		GetVehicleModelName(model, name, sizeof name);
		if(!name[0]) format(name, sizeof name, "Model %d", model);
		format(list, sizeof list, "%s%d. %s\n", list, i + 1, name);
		new pvn[24];
		format(pvn, sizeof pvn, "TaxiAddCar%d", count);
		SetPVarInt(playerid, pvn, sql_id);
		format(pvn, sizeof pvn, "TaxiAddModel%d", count);
		SetPVarInt(playerid, pvn, model);
		count++;
	}
	SetPVarInt(playerid, "TaxiAddCount", count);
	Dialog_Open(playerid, "TaxiPark_TMenuAddCar", DIALOG_STYLE_LIST, caption, list, "Добавить", "Назад");
	return 1;
}

Dialog_Response:TaxiPark_TMenuAddCar(playerid, response, listitem, inputtext[])
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(!response) return TaxiPark_OpenFleetManage(playerid, park_id);
	new count = GetPVarInt(playerid, "TaxiAddCount");
	if(listitem < 0 || listitem >= count) return TaxiPark_OpenFleetManage(playerid, park_id);

	new free_slot = -1;
	for(new v = 0; v < TAXI_PARK_CAR_COUNT; v++)
	{
		if(!g_TaxiFleetEnabled[park_id][v])
		{
			free_slot = v;
			break;
		}
	}
	if(free_slot == -1)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Все слоты автопарка заняты", "");
		return TaxiPark_OpenFleetManage(playerid, park_id);
	}

	new pvn[24], model, name[32];
	format(pvn, sizeof pvn, "TaxiAddModel%d", listitem);
	model = GetPVarInt(playerid, pvn);
	GetVehicleModelName(model, name, sizeof name);
	if(!name[0]) format(name, sizeof name, "Model %d", model);

	new pvn_sql[24];
	format(pvn_sql, sizeof pvn_sql, "TaxiAddCar%d", listitem);
	new sql_id = GetPVarInt(playerid, pvn_sql);
	TaxiPark_TakePlayerOwnableCar(playerid, sql_id);

	g_TaxiFleetEnabled[park_id][free_slot] = 1;
	g_TaxiFleetModel[park_id][free_slot] = model;
	format(g_TaxiFleetName[park_id][free_slot], 32, "%s", name);
	if(g_TaxiFleetPrice[park_id][free_slot] <= 0)
		g_TaxiFleetPrice[park_id][free_slot] = 1000;
	g_TaxiCompany[park_id][TC_CARS] = 0;
	for(new v = 0; v < TAXI_PARK_CAR_COUNT; v++)
		if(g_TaxiFleetEnabled[park_id][v]) g_TaxiCompany[park_id][TC_CARS]++;
	TaxiPark_SaveCompany(park_id);

	new msg[96];
	format(msg, sizeof msg, "%s %s", "Транспорт добавлен:", name);
	ShowNotificationLaird(playerid, 3, 5, 0, 0, msg, "");
	return TaxiPark_OpenFleetManage(playerid, park_id);
}

stock TaxiPark_TakePlayerOwnableCar(playerid, sql_id)
{
	if(sql_id <= 0) return 0;
	new query[160];
	mysql_format(mysql, query, sizeof query,
		"DELETE FROM ownable_cars WHERE id=%d AND owner_id=%d",
		sql_id, GetPlayerAccountID(playerid));
	mysql_tquery(mysql, query);
	mysql_format(mysql, query, sizeof query, "DELETE FROM trunks WHERE oc_id=%d", sql_id);
	mysql_tquery(mysql, query);

	for(new idx = 0; idx < g_ownable_car_loaded; idx++)
	{
		if(GetOwnableCarData(idx, OC_SQL_ID) != sql_id) continue;
		if(GetOwnableCarData(idx, OC_OWNER_ID) != GetPlayerAccountID(playerid)) continue;
		SetOwnableCarData(idx, OC_SQL_ID, 0);
		SetOwnableCarData(idx, OC_OWNER_ID, 0);
		SetOwnableCarData(idx, OC_CREATE, 0);
		for(new vid = 1; vid < MAX_VEHICLES; vid++)
		{
			if(!IsValidVehicle(vid)) continue;
			if(!IsAOwnableCar(vid)) continue;
			if(GetVehicleData(vid, V_ACTION_ID) != idx) continue;
			DestroyVehicleLabel(vid);
			UnloadOwnableCarTrunk(vid);
			DestroyVehicle(vid);
			break;
		}
		break;
	}
	return 1;
}

stock TaxiPark_OpenFleetManage(playerid, park_id)
{
	new caption[72], list[1100], rank_n[24], class_n[24];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Управление автопарком");
	format(list, sizeof list, "%s\t%s\t%s\t%s",
		"Название", "Доступно с ранга", "Класс", "Стоимость аренды");
	format(list, sizeof list, "%s\n%s\t-\t-\t-", list, "Добавить транспорт");
	new shown = 0;
	for(new v = 0; v < TAXI_PARK_CAR_COUNT; v++)
	{
		if(!g_TaxiFleetEnabled[park_id][v]) continue;
		new r = g_TaxiFleetRank[park_id][v];
		if(r < 0) r = 0; if(r > 2) r = 2;
		new c = g_TaxiFleetClass[park_id][v];
		if(c < 0) c = 0; if(c > 2) c = 2;
		format(rank_n, sizeof rank_n, "%s", g_TaxiRankNames[park_id][r]);
		format(class_n, sizeof class_n, "%s", g_TaxiRankNames[park_id][c]);
		format(list, sizeof list, "%s\n%s\t%s\t%s\t%d %s",
			list, g_TaxiFleetName[park_id][v], rank_n, class_n, g_TaxiFleetPrice[park_id][v], "рублей");
		new pvn[24];
		format(pvn, sizeof pvn, "TaxiFleetMap%d", shown);
		SetPVarInt(playerid, pvn, v);
		shown++;
	}
	SetPVarInt(playerid, "TaxiFleetShown", shown);
	Dialog_Open(playerid, "TaxiPark_TMenuFleet", DIALOG_STYLE_TABLIST_HEADERS, caption, list, "Выбрать", "Назад");
	return 1;
}

Dialog_Response:TaxiPark_TMenuFleet(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenManage(playerid, TaxiPark_GetPlayerJob(playerid));
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1 || listitem < 0) return 1;
	if(listitem == 0)
		return TaxiPark_OpenAddVehicle(playerid, park_id);
	listitem -= 1;
	new shown = GetPVarInt(playerid, "TaxiFleetShown");
	if(listitem < 0 || listitem >= shown) return 1;
	new pvn[24];
	format(pvn, sizeof pvn, "TaxiFleetMap%d", listitem);
	new car = GetPVarInt(playerid, pvn);
	if(car < 0 || car >= TAXI_PARK_CAR_COUNT) return 1;
	SetPVarInt(playerid, "TaxiFleetCar", car);
	new caption[72], list[200];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", g_TaxiFleetName[park_id][listitem]);
	new en_str[40];
	if(g_TaxiFleetEnabled[park_id][listitem])
		format(en_str, sizeof en_str, "%s", "Отключить автомобиль");
	else
		format(en_str, sizeof en_str, "%s", "Включить автомобиль");
	format(list, sizeof list, "1. %s\n2. %s\n3. %s\n4. %s\n5. %s",
		"Изменить ранг доступа",
		"Изменить класс",
		"Изменить стоимость аренды",
		en_str,
		"Назад");
	Dialog_Open(playerid, "TaxiPark_TMenuFleetEdit", DIALOG_STYLE_LIST, caption, list, "Выбрать", "Назад");
	return 1;
}

Dialog_Response:TaxiPark_TMenuFleetEdit(playerid, response, listitem, inputtext[])
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(!response) return TaxiPark_OpenFleetManage(playerid, park_id);
	new car = GetPVarInt(playerid, "TaxiFleetCar");
	if(listitem == 4) return TaxiPark_OpenFleetManage(playerid, park_id);
	if(listitem == 3)
	{
		g_TaxiFleetEnabled[park_id][car] = !g_TaxiFleetEnabled[park_id][car];
		TaxiPark_SaveCompany(park_id);
		if(g_TaxiFleetEnabled[park_id][car])
			ShowNotificationLaird(playerid, 3, 4, 0, 0, "Автомобиль добавлен в автопарк", "");
		else
			ShowNotificationLaird(playerid, 3, 4, 0, 0, "Автомобиль убран из автопарка", "");
		return TaxiPark_OpenFleetManage(playerid, park_id);
	}
	SetPVarInt(playerid, "TaxiFleetEdit", listitem);
	if(listitem == 0 || listitem == 1)
	{
		new caption[72], list[200];
		new _cap[32];
	if(listitem == 0) format(_cap, sizeof _cap, "%s", "Ранг доступа");
	else format(_cap, sizeof _cap, "%s", "Класс");
	format(caption, sizeof caption, "BLACK RUSSIA | %s", _cap);
		format(list, sizeof list, "1. %s\n2. %s\n3. %s",
			g_TaxiRankNames[park_id][0], g_TaxiRankNames[park_id][1], g_TaxiRankNames[park_id][2]);
		Dialog_Open(playerid, "TaxiPark_TMenuFleetSet", DIALOG_STYLE_LIST, caption, list, "Выбрать", "Назад");
	}
	else
	{
		new caption[72], info[160];
		format(caption, sizeof caption, "BLACK RUSSIA | %s", "Стоимость аренды");
		format(info, sizeof info, "%s\n%s: %d", "Введите новую стоимость аренды:", "Сейчас", g_TaxiFleetPrice[park_id][car]);
		Dialog_Open(playerid, "TaxiPark_TMenuFleetPrice", DIALOG_STYLE_INPUT, caption, info, "Изменить", "Назад");
	}
	return 1;
}

Dialog_Response:TaxiPark_TMenuFleetSet(playerid, response, listitem, inputtext[])
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(!response) return TaxiPark_OpenFleetManage(playerid, park_id);
	new car = GetPVarInt(playerid, "TaxiFleetCar");
	new edit = GetPVarInt(playerid, "TaxiFleetEdit");
	if(listitem < 0 || listitem > 2) return TaxiPark_OpenFleetManage(playerid, park_id);
	if(edit == 0) g_TaxiFleetRank[park_id][car] = listitem;
	else g_TaxiFleetClass[park_id][car] = listitem;
	TaxiPark_SaveCompany(park_id);
	ShowNotificationLaird(playerid, 3, 4, 0, 0, "Настройки автопарка сохранены", "");
	return TaxiPark_OpenFleetManage(playerid, park_id);
}

Dialog_Response:TaxiPark_TMenuFleetPrice(playerid, response, listitem, inputtext[])
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(!response) return TaxiPark_OpenFleetManage(playerid, park_id);
	new car = GetPVarInt(playerid, "TaxiFleetCar");
	new price = strval(inputtext);
	if(price < 0 || price > 1000000)
	{
		ShowNotificationLaird(playerid, 2, 4, 0, 0, "Некорректная стоимость", "");
		return TaxiPark_OpenFleetManage(playerid, park_id);
	}
	g_TaxiFleetPrice[park_id][car] = price;
	TaxiPark_SaveCompany(park_id);
	ShowNotificationLaird(playerid, 3, 4, 0, 0, "Стоимость аренды изменена", "");
	return TaxiPark_OpenFleetManage(playerid, park_id);
}

stock TaxiPark_OpenRanksManage(playerid, park_id)
{
	new caption[72], list[400];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Управление рангами");
	format(list, sizeof list, "#\t%s\t%s\n#1.\t%s\t%s\n#2.\t%s\t%s\n#3.\t%s\t%s",
		"Название", "Взаимодействие",
		g_TaxiRankNames[park_id][0], "Нажмите для изменения",
		g_TaxiRankNames[park_id][1], "Нажмите для изменения",
		g_TaxiRankNames[park_id][2], "Нажмите для изменения");
	Dialog_Open(playerid, "TaxiPark_TMenuRanks", DIALOG_STYLE_TABLIST_HEADERS, caption, list, "Выбрать", "Назад");
	return 1;
}

Dialog_Response:TaxiPark_TMenuRanks(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenManage(playerid, TaxiPark_GetPlayerJob(playerid));
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1 || listitem < 0 || listitem > 2) return 1;
	SetPVarInt(playerid, "TaxiRankEdit", listitem);
	new caption[72], info[400];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Управление рангами");
	format(info, sizeof info,
		"%s\n\n%s\n\n%s: {%s}%s\n\n%s",
		"Введите в поле ниже новое название для ранга.",
		"Помните, что название ранга должно соблюдать все правила проекта и не должно быть оскорбительным или унизительным.",
		"Текущее название ранга", "FFFF00", g_TaxiRankNames[park_id][listitem],
		"Нажмите для ввода");
	Dialog_Open(playerid, "TaxiPark_TMenuRankEdit", DIALOG_STYLE_INPUT, caption, info, "Изменить", "Назад");
	return 1;
}

Dialog_Response:TaxiPark_TMenuRankEdit(playerid, response, listitem, inputtext[])
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(!response) return TaxiPark_OpenRanksManage(playerid, park_id);
	new rid = GetPVarInt(playerid, "TaxiRankEdit");
	if(strlen(inputtext) < 1 || strlen(inputtext) > 20)
	{
		ShowNotificationLaird(playerid, 2, 4, 0, 0, "Название от 1 до 20 символов", "");
		return TaxiPark_OpenRanksManage(playerid, park_id);
	}
	format(g_TaxiRankNames[park_id][rid], 24, "%s", inputtext);
	TaxiPark_SaveCompany(park_id);
	ShowNotificationLaird(playerid, 3, 4, 0, 0, "Название ранга изменено", "");
	return TaxiPark_OpenRanksManage(playerid, park_id);
}

stock TaxiPark_OpenPriceManage(playerid, park_id)
{
	new caption[72], list[300];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Изменение цены за поездку");
	format(list, sizeof list, "%s\t%s\n%s\t%d\n%s\t%d\n%s\t%d",
		"Класс", "Цена за 1 км",
		g_TaxiRankNames[park_id][0], g_TaxiCompany[park_id][TC_PRICE_ECO],
		g_TaxiRankNames[park_id][1], g_TaxiCompany[park_id][TC_PRICE_COM],
		g_TaxiRankNames[park_id][2], g_TaxiCompany[park_id][TC_PRICE_BIZ]);
	Dialog_Open(playerid, "TaxiPark_TMenuPrices", DIALOG_STYLE_TABLIST_HEADERS, caption, list, "Выбрать", "Назад");
	return 1;
}

Dialog_Response:TaxiPark_TMenuPrices(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenManage(playerid, TaxiPark_GetPlayerJob(playerid));
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1 || listitem < 0 || listitem > 2) return 1;
	SetPVarInt(playerid, "TaxiPriceEdit", listitem);
	new caption[72], info[160], cur;
	if(listitem == 0) cur = g_TaxiCompany[park_id][TC_PRICE_ECO];
	else if(listitem == 1) cur = g_TaxiCompany[park_id][TC_PRICE_COM];
	else cur = g_TaxiCompany[park_id][TC_PRICE_BIZ];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Цена за поездку");
	format(info, sizeof info, "%s\n%s: %d", "Введите новую цену за 1 км:", "Сейчас", cur);
	Dialog_Open(playerid, "TaxiPark_TMenuPriceEdit", DIALOG_STYLE_INPUT, caption, info, "Изменить", "Назад");
	return 1;
}

Dialog_Response:TaxiPark_TMenuPriceEdit(playerid, response, listitem, inputtext[])
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(!response) return TaxiPark_OpenPriceManage(playerid, park_id);
	new price = strval(inputtext);
	if(price < 50 || price > 50000)
	{
		ShowNotificationLaird(playerid, 2, 4, 0, 0, "Цена от 50 до 50000", "");
		return TaxiPark_OpenPriceManage(playerid, park_id);
	}
	new ed = GetPVarInt(playerid, "TaxiPriceEdit");
	if(ed == 0) g_TaxiCompany[park_id][TC_PRICE_ECO] = price;
	else if(ed == 1) g_TaxiCompany[park_id][TC_PRICE_COM] = price;
	else g_TaxiCompany[park_id][TC_PRICE_BIZ] = price;
	TaxiPark_SaveCompany(park_id);
	ShowNotificationLaird(playerid, 3, 4, 0, 0, "Цена изменена", "");
	return TaxiPark_OpenPriceManage(playerid, park_id);
}

stock TaxiPark_OpenPctManage(playerid, park_id)
{
	new caption[72], list[300];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Изменение процента водителю");
	format(list, sizeof list, "#\t%s\t%s\t%s\n#1.\t%s\t%d\t%s\n#2.\t%s\t%d\t%s\n#3.\t%s\t%d\t%s",
		"Класс", "Процент", "Взаимодействие",
		g_TaxiRankNames[park_id][0], g_TaxiDriverPct[park_id][0], "Нажмите для изменения",
		g_TaxiRankNames[park_id][1], g_TaxiDriverPct[park_id][1], "Нажмите для изменения",
		g_TaxiRankNames[park_id][2], g_TaxiDriverPct[park_id][2], "Нажмите для изменения");
	Dialog_Open(playerid, "TaxiPark_TMenuPct", DIALOG_STYLE_TABLIST_HEADERS, caption, list, "Выбрать", "Назад");
	return 1;
}

Dialog_Response:TaxiPark_TMenuPct(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenManage(playerid, TaxiPark_GetPlayerJob(playerid));
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1 || listitem < 0 || listitem > 2) return 1;
	SetPVarInt(playerid, "TaxiPctEdit", listitem);
	new caption[72], info[320];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Изменение процента водителю");
	format(info, sizeof info,
		"%s\n\n%s\n\n%s",
		"Выберите процент от суммы вызова водителю",
		"Примечание: процент не может быть больше 75% и не меньше 20%",
		"Нажмите для ввода");
	Dialog_Open(playerid, "TaxiPark_TMenuPctEdit", DIALOG_STYLE_INPUT, caption, info, "Изменить", "Назад");
	return 1;
}

Dialog_Response:TaxiPark_TMenuPctEdit(playerid, response, listitem, inputtext[])
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(!response) return TaxiPark_OpenPctManage(playerid, park_id);
	new pct = strval(inputtext);
	if(pct < 20 || pct > 75)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Процент должен быть от 20 до 75", "");
		return TaxiPark_OpenPctManage(playerid, park_id);
	}
	new ed = GetPVarInt(playerid, "TaxiPctEdit");
	g_TaxiDriverPct[park_id][ed] = pct;
	TaxiPark_SaveCompany(park_id);
	ShowNotificationLaird(playerid, 3, 4, 0, 0, "Процент водителю изменён", "");
	return TaxiPark_OpenPctManage(playerid, park_id);
}

stock TaxiPark_OpenFirePlayer(playerid, park_id)
{
	#pragma unused park_id
	new caption[72], info[320];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Увольнение игрока");
	format(info, sizeof info,
		"%s\n\n%s\n\n%s",
		"Введите в поле ниже ID или никнейм игрока, которого Вы желаете уволить из таксопарка.",
		"Примечание: Persona_Persona или 228",
		"Нажмите для ввода");
	Dialog_Open(playerid, "TaxiPark_TMenuFire", DIALOG_STYLE_INPUT, caption, info, "Уволить", "Назад");
	return 1;
}

Dialog_Response:TaxiPark_TMenuFire(playerid, response, listitem, inputtext[])
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(!response) return TaxiPark_OpenManage(playerid, park_id);
	new target = -1;
	if(IsNumeric(inputtext))
	{
		target = strval(inputtext);
		if(!IsPlayerConnected(target)) target = -1;
	}
	else
	{
		for(new i = 0, j = GetPlayerPoolSize(); i <= j; i++)
		{
			if(!IsPlayerConnected(i)) continue;
			new name[24];
			GetPlayerName(i, name, sizeof name);
			if(!strcmp(name, inputtext, true))
			{
				target = i;
				break;
			}
		}
	}
	if(target == -1 || TaxiPark_GetPlayerJob(target) != park_id)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Данного игрока нет в списке работников таксопарка", "");
		return TaxiPark_OpenManage(playerid, park_id);
	}
	if(target == playerid)
	{
		ShowNotificationLaird(playerid, 2, 4, 0, 0, "Нельзя уволить самого себя", "");
		return TaxiPark_OpenManage(playerid, park_id);
	}
	new tname[24], msg[96];
	GetPlayerName(target, tname, sizeof tname);
	TaxiPark_DestroyPlayerVehicle(target);
	TaxiPark_CancelPlayerOrder(target);
	TaxiPark_RemovePlayerJob(target);
	format(msg, sizeof msg, "%s %s", "Вы успешно уволили игрока", tname);
	ShowNotificationLaird(playerid, 3, 5, 0, 0, msg, "");
	ShowNotificationLaird(target, 2, 5, 0, 0, "Вас уволили из таксопарка", "");
	return TaxiPark_OpenManage(playerid, park_id);
}

stock TaxiPark_OpenFinanceStats(playerid, park_id)
{
	new biz = g_TaxiParkBizID[park_id];
	if(biz < 0)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Бизнес не привязан", "");
		return TaxiPark_OpenManage(playerid, park_id);
	}
	new sql_id = GetBusinessData(biz, B_SQL_ID);
	new query[256];
	new time = gettime();
	new cur_day = time - (time % 86400);
	new start_day = cur_day - (86400 * 20);
	mysql_format(mysql, query, sizeof query,
		"SELECT FROM_UNIXTIME(time, '%%Y-%%m-%%d') AS date, SUM(money) as total FROM business_profit WHERE bid=%d AND view=1 AND time>=%d AND time<=%d GROUP BY date ORDER BY date DESC LIMIT 20",
		sql_id, start_day, time);
	mysql_tquery(mysql, query, "TaxiPark_OnFinanceStats", "ii", playerid, park_id);
	return 1;
}

forward TaxiPark_OnFinanceStats(playerid, park_id);
public TaxiPark_OnFinanceStats(playerid, park_id)
{
	new caption[72], string[900], fmt_str[48];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Финансовая статистика");
	new rows = cache_num_rows();
	if(rows)
		format(string, sizeof string, "%s\t%s\n", "Дата", "Прибыль");
	else
		format(string, sizeof string, "%s", "Финансовая статистика Вашего таксопарка еще не сформирована");
	for(new idx = 0; idx < rows; idx++)
	{
		cache_get_row(idx, 0, fmt_str, mysql, sizeof fmt_str);
		format(string, sizeof string, "%s%s\t%d %s\n", string, fmt_str, cache_get_row_int(idx, 1), "рублей");
	}
	Dialog_Open(playerid, "TaxiPark_TMenuFinBack", DIALOG_STYLE_TABLIST_HEADERS, caption, string, "Назад", "");
	return 1;
}

Dialog_Response:TaxiPark_TMenuFinBack(playerid, response, listitem, inputtext[])
{
	#pragma unused response, listitem, inputtext
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	return TaxiPark_OpenManage(playerid, park_id);
}

stock TaxiPark_OpenUpgrades(playerid, park_id)
{
	new caption[72], list[900], s0[32], s1[32], s2[32], s3[32], s4[32], s5[32];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Улучшения компании");
	TaxiPark_UpgStatus(g_TaxiCompany[park_id][TC_UPG_FLEET], s0);
	TaxiPark_UpgStatus(g_TaxiCompany[park_id][TC_UPG_STAFF], s1);
	TaxiPark_UpgStatus(g_TaxiCompany[park_id][TC_UPG_SAFE], s2);
	TaxiPark_UpgStatus(g_TaxiCompany[park_id][TC_UPG_GAS], s3);
	TaxiPark_UpgStatus(g_TaxiCompany[park_id][TC_UPG_DISP], s4);
	TaxiPark_UpgStatus(g_TaxiCompany[park_id][TC_UPG_BOOST_CD], s5);
	format(list, sizeof list,
		"%s\t%s\t%s\n%s\t%s\t%s\n%s\t%s\t%s\n%s\t%s\t%s\n%s\t%s\t%s\n%s\t%s\t%s\n%s\t%s\t%s",
		"Название", "Статус", "Взаимодействие",
		"Увеличенный автопарк", s0, "Нажмите для взаимодействия",
		"Увеличенный штат", s1, "Нажмите для взаимодействия",
		"Увеличенное хранилище сейфа", s2, "Нажмите для взаимодействия",
		"Собственная автозаправочная станция", s3, "Нажмите для взаимодействия",
		"Расширенный штаб диспетчеров", s4, "Нажмите для взаимодействия",
		"Сокращенное время блокировки бустов", s5, "Нажмите для взаимодействия");
	Dialog_Open(playerid, "TaxiPark_TMenuUpgrades", DIALOG_STYLE_TABLIST_HEADERS, caption, list, "Выбрать", "Назад");
	return 1;
}

Dialog_Response:TaxiPark_TMenuUpgrades(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenMainMenu(playerid);
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(!TaxiPark_IsOwner(playerid, park_id))
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Доступно только владельцу таксокомпании", "");
		return TaxiPark_OpenMainMenu(playerid);
	}
	SetPVarInt(playerid, "TaxiUpgSel", listitem);
	TaxiPark_OpenUpgradeBuy(playerid, park_id, listitem);
	return 1;
}

stock TaxiPark_OpenUpgradeBuy(playerid, park_id, upg)
{
	new caption[72], info[700];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Покупка улучшения");
	switch(upg)
	{
		case 0: format(info, sizeof info, "%s\n\n%s\n\n%s",
			"Увеличенный автопарк - больше машин для аренды водителями.",
			"Вы получите расширенный автопарк компании.",
			"Всего за 2.000.000 рублей и 300 выполненных заказов.");
		case 1: format(info, sizeof info, "%s\n\n%s\n\n%s\n%s",
			"Увеличенный штат - это больше водителей для Вашего таксопарка.",
			"Помните, что количество работников прямо влияет на Вашу прибыль.",
			"Всего за 2.500.000 рублей и 500 выполненных заказов.",
			"Вы получите новые 20 рабочих мест для Вашего таксопарка");
		case 2: format(info, sizeof info, "%s\n\n%s\n\n%s",
			"Увеличенный сейф - большой и современный сейф для хранения средств компании.",
			"Улучшенный сейф позволит хранить в банке до 5.000.000 рублей.",
			"Всего за 1.000.000 рублей и 1000 выполненных заказов Вы получите сейф ProudSafe.");
		case 3: format(info, sizeof info, "%s\n\n%s\n\n%s\n%s",
			"Собственная автозаправочная станция - способ экономить на заправке автомобилей.",
			"Средства с заправки автомобилей будут отправляться государству.",
			"АЗС появится недалеко от офиса таксопарка.",
			"Стоимость: 5.000.000 рублей и 5000 выполненных заказов");
		case 4: format(info, sizeof info, "%s\n\n%s\n\n%s",
			"Расширенный штаб диспетчеров - вложение для улучшения таксопарка.",
			"С большим числом диспетчеров таксопарк сможет обрабатывать до 50 заказов (в 5 раз больше).",
			"Всего за 3.000.000 рублей и 100 выполненных поездок.");
		default: format(info, sizeof info, "%s\n\n%s\n\n%s",
			"Бусты - способ вывода компании в ТОП. Обычно буст раз в 48 часов.",
			"С этим улучшением время покупки бустов сокращается до 24 часов.",
			"Стоимость: 7.000.000 рублей и 350 выполненных заказов");
	}
	Dialog_Open(playerid, "TaxiPark_TMenuUpgBuy", DIALOG_STYLE_MSGBOX, caption, info, "Купить", "Назад");
	return 1;
}

Dialog_Response:TaxiPark_TMenuUpgBuy(playerid, response, listitem, inputtext[])
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(!response) return TaxiPark_OpenUpgrades(playerid, park_id);
	if(!TaxiPark_IsOwner(playerid, park_id)) return TaxiPark_OpenMainMenu(playerid);
	new upg = GetPVarInt(playerid, "TaxiUpgSel");
	new cost, need_orders;
	switch(upg)
	{
		case 0: { cost = 2000000; need_orders = 300; if(g_TaxiCompany[park_id][TC_UPG_FLEET]) return ShowNotificationLaird(playerid, 2, 4, 0, 0, "Уже приобретено", ""); }
		case 1: { cost = 2500000; need_orders = 500; if(g_TaxiCompany[park_id][TC_UPG_STAFF]) return ShowNotificationLaird(playerid, 2, 4, 0, 0, "Уже приобретено", ""); }
		case 2: { cost = 1000000; need_orders = 1000; if(g_TaxiCompany[park_id][TC_UPG_SAFE]) return ShowNotificationLaird(playerid, 2, 4, 0, 0, "Уже приобретено", ""); }
		case 3: { cost = 5000000; need_orders = 5000; if(g_TaxiCompany[park_id][TC_UPG_GAS]) return ShowNotificationLaird(playerid, 2, 4, 0, 0, "Уже приобретено", ""); }
		case 4: { cost = 3000000; need_orders = 100; if(g_TaxiCompany[park_id][TC_UPG_DISP]) return ShowNotificationLaird(playerid, 2, 4, 0, 0, "Уже приобретено", ""); }
		default: { cost = 7000000; need_orders = 350; if(g_TaxiCompany[park_id][TC_UPG_BOOST_CD]) return ShowNotificationLaird(playerid, 2, 4, 0, 0, "Уже приобретено", ""); }
	}
	if(g_TaxiCompany[park_id][TC_BALANCE] < cost)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Недостаточно средств в сейфе компании", "");
		return TaxiPark_OpenUpgrades(playerid, park_id);
	}
	if(g_TaxiCompany[park_id][TC_ORDERS] < need_orders)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Недостаточно выполненных заказов компании", "");
		return TaxiPark_OpenUpgrades(playerid, park_id);
	}
	g_TaxiCompany[park_id][TC_BALANCE] -= cost;
	g_TaxiCompany[park_id][TC_ORDERS] -= need_orders;
	if(upg == 0) { g_TaxiCompany[park_id][TC_UPG_FLEET] = 1; g_TaxiCompany[park_id][TC_CARS] = TAXI_COMPANY_CARS_UPG; }
	else if(upg == 1) g_TaxiCompany[park_id][TC_UPG_STAFF] = 1;
	else if(upg == 2) g_TaxiCompany[park_id][TC_UPG_SAFE] = 1;
	else if(upg == 3) g_TaxiCompany[park_id][TC_UPG_GAS] = 1;
	else if(upg == 4) g_TaxiCompany[park_id][TC_UPG_DISP] = 1;
	else g_TaxiCompany[park_id][TC_UPG_BOOST_CD] = 1;
	TaxiPark_SaveCompany(park_id);
	ShowNotificationLaird(playerid, 3, 5, 0, 0, "Улучшение успешно приобретено", "");
	return TaxiPark_OpenUpgrades(playerid, park_id);
}

stock TaxiPark_OpenBoosts(playerid, park_id)
{
	new caption[72], list[900], s0[32], s1[32], s2[32], s3[32], s4[32], s5[32];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Бусты компании");
	TaxiPark_BoostStatus(TaxiPark_BoostActive(park_id, TC_BOOST_PROFIT), s0);
	TaxiPark_BoostStatus(TaxiPark_BoostActive(park_id, TC_BOOST_EXP), s1);
	TaxiPark_BoostStatus(TaxiPark_BoostActive(park_id, TC_BOOST_RATING), s2);
	TaxiPark_BoostStatus(TaxiPark_BoostActive(park_id, TC_BOOST_DELIVERY), s3);
	TaxiPark_BoostStatus(TaxiPark_BoostActive(park_id, TC_BOOST_CLIENT), s4);
	TaxiPark_BoostStatus(TaxiPark_BoostActive(park_id, TC_BOOST_FAST), s5);
	format(list, sizeof list,
		"%s\t%s\t%s\t%s\n%s\t%s\t{33AA33}[%s]\t%s\n%s\t%s\t{33AA33}[%s]\t%s\n%s\t%s\t{33AA33}[%s]\t%s\n%s\t%s\t{33AA33}[%s]\t%s\n%s\t%s\t{33AA33}[%s]\t%s\n%s\t%s\t{33AA33}[%s]\t%s",
		"Название", "Статус", "Доступность", "Взаимодействие",
		"Увеличенная прибыль заказа", s0, "Доступен", "Нажмите для взаимодействия",
		"Увеличенный опыт", s1, "Доступен", "Нажмите для взаимодействия",
		"Из последних сил", s2, "Доступен", "Нажмите для взаимодействия",
		"Большой район", s3, "Доступен", "Нажмите для взаимодействия",
		"Бесконечность - не предел", s4, "Доступен", "Нажмите для взаимодействия",
		"Поломанный навигатор", s5, "Доступен", "Нажмите для взаимодействия");
	Dialog_Open(playerid, "TaxiPark_TMenuBoosts", DIALOG_STYLE_TABLIST_HEADERS, caption, list, "Выбрать", "Назад");
	return 1;
}

Dialog_Response:TaxiPark_TMenuBoosts(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenMainMenu(playerid);
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(!TaxiPark_IsOwner(playerid, park_id))
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Доступно только владельцу таксокомпании", "");
		return TaxiPark_OpenMainMenu(playerid);
	}
	SetPVarInt(playerid, "TaxiBoostSel", listitem);
	TaxiPark_OpenBoostBuy(playerid, park_id, listitem);
	return 1;
}

stock TaxiPark_OpenBoostBuy(playerid, park_id, boost)
{
	#pragma unused park_id
	new caption[72], info[800];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Покупка буста");
	switch(boost)
	{
		case 0: format(info, sizeof info, "%s\n\n%s\n\n%s\n%s",
			"В таксопарк можно приобретать временные улучшения - (бусты).",
			"Буст к прибыли заказа: водители получают дополнительные 10 процентов от стоимости заказа.",
			"Стоимость: 200.000 рублей и 50 выполненных заказов.",
			"Буст будет активен в течение 24 часов с момента покупки.");
		case 1: format(info, sizeof info, "%s\n\n%s\n\n%s\n%s",
			"В таксопарк можно приобретать временные улучшения - (бусты).",
			"Буст к опыту: водители получают удвоенные очки навыка по выполнению заказа.",
			"Стоимость: 200.000 рублей и 50 выполненных заказов.",
			"Буст будет активен в течение 24 часов с момента покупки.");
		case 2: format(info, sizeof info, "%s\n\n%s\n\n%s\n%s",
			"В таксопарк можно приобретать временные улучшения - (бусты).",
			"Буст рейтинга: дополнительный балл при оценке меньше 3 звезд.",
			"Стоимость: 400.000 рублей и 50 выполненных заказов.",
			"Буст будет активен в течение 24 часов с момента покупки.");
		case 3: format(info, sizeof info, "%s\n\n%s\n\n%s\n%s",
			"В таксопарк можно приобретать временные улучшения - (бусты).",
			"Буст времени доставки: время выполнения заказов с доставкой увеличено в 1,5 раза.",
			"Стоимость: 500.000 рублей и 50 выполненных заказов.",
			"Буст будет активен в течение 24 часов с момента покупки.");
		case 4: format(info, sizeof info, "%s\n\n%s\n\n%s\n%s",
			"В таксопарк можно приобретать временные улучшения - (бусты).",
			"Буст времени с клиентом: время выполнения заказов с клиентом увеличено в 1,5 раза.",
			"Стоимость: 1.000.000 рублей и 50 выполненных заказов.",
			"Буст будет активен в течение 24 часов с момента покупки.");
		default: format(info, sizeof info, "%s\n\n%s\n\n%s\n%s",
			"В таксопарк можно приобретать временные улучшения - (бусты).",
			"Буст ускоренного появления заказов с доставкой: заказы появляются в 2 раза быстрее.",
			"Стоимость: 500.000 рублей и 50 выполненных заказов.",
			"Буст будет активен в течение 24 часов с момента покупки.");
	}
	Dialog_Open(playerid, "TaxiPark_TMenuBoostBuy", DIALOG_STYLE_MSGBOX, caption, info, "Купить", "Назад");
	return 1;
}

Dialog_Response:TaxiPark_TMenuBoostBuy(playerid, response, listitem, inputtext[])
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(!response) return TaxiPark_OpenBoosts(playerid, park_id);
	if(!TaxiPark_IsOwner(playerid, park_id)) return TaxiPark_OpenMainMenu(playerid);
	new boost = GetPVarInt(playerid, "TaxiBoostSel");
	new cost = 200000, need_orders = 50;
	switch(boost)
	{
		case 0: cost = 200000;
		case 1: cost = 200000;
		case 2: cost = 400000;
		case 3: cost = 500000;
		case 4: cost = 1000000;
		default: cost = 500000;
	}
	if(g_TaxiCompany[park_id][TC_BALANCE] < cost)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Недостаточно средств в сейфе компании", "");
		return TaxiPark_OpenBoosts(playerid, park_id);
	}
	if(g_TaxiCompany[park_id][TC_ORDERS] < need_orders)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Недостаточно выполненных заказов компании", "");
		return TaxiPark_OpenBoosts(playerid, park_id);
	}
	g_TaxiCompany[park_id][TC_BALANCE] -= cost;
	g_TaxiCompany[park_id][TC_ORDERS] -= need_orders;
	new until = gettime() + 24 * 3600;
	if(boost == 0) g_TaxiCompany[park_id][TC_BOOST_PROFIT] = until;
	else if(boost == 1) g_TaxiCompany[park_id][TC_BOOST_EXP] = until;
	else if(boost == 2) g_TaxiCompany[park_id][TC_BOOST_RATING] = until;
	else if(boost == 3) g_TaxiCompany[park_id][TC_BOOST_DELIVERY] = until;
	else if(boost == 4) g_TaxiCompany[park_id][TC_BOOST_CLIENT] = until;
	else g_TaxiCompany[park_id][TC_BOOST_FAST] = until;
	TaxiPark_SaveCompany(park_id);
	ShowNotificationLaird(playerid, 3, 5, 0, 0, "Буст успешно приобретён на 24 часа", "");
	return TaxiPark_OpenBoosts(playerid, park_id);
}

stock TaxiPark_OpenStaffMenu(playerid, park_id)
{
	#pragma unused park_id
	new caption[72], list[200];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Список сотрудников компании");
	format(list, sizeof list, "#\t%s\t%s\n#1.\t%s\t%s\n#2.\t%s\t%s",
		"Наименование", "Взаимодействие",
		"Список сотрудников в сети", "Нажмите для взаимодействия",
		"Список сотрудников не в сети", "Нажмите для взаимодействия");
	Dialog_Open(playerid, "TaxiPark_TMenuStaff", DIALOG_STYLE_TABLIST_HEADERS, caption, list, "Выбрать", "Назад");
	return 1;
}

Dialog_Response:TaxiPark_TMenuStaff(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenMainMenu(playerid);
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(listitem == 0) TaxiPark_OpenStaffOnline(playerid, park_id);
	else TaxiPark_OpenStaffOffline(playerid, park_id);
	return 1;
}

stock TaxiPark_OpenStaffOnline(playerid, park_id)
{
	new caption[72], list[1500], name[24], rank_str[16];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Список сотрудников в сети");
	format(list, sizeof list, "%s\t%s\t%s\t%s", "Ник", "Ранг", "Доход за 1 день", "Рейтинг");
	new count = 0;
	SetPVarInt(playerid, "TaxiStaffMode", 1);
	for(new i = 0, j = GetPlayerPoolSize(); i <= j; i++)
	{
		if(!IsPlayerConnected(i)) continue;
		if(TaxiPark_GetPlayerJob(i) != park_id) continue;
		GetPlayerName(i, name, sizeof name);
		TaxiPark_RankName(g_TaxiDriverRank[i], rank_str);
		format(list, sizeof list, "%s\n%s\t%s\t%d %s\t%.2f", list, name, rank_str, g_TaxiDayIncome[i], "рублей", g_TaxiDriverRating[i]);
		SetPVarInt(playerid, "TaxiStaffSlot", i); // last only - better use array
		count++;
		if(count >= 25) break;
	}
	if(count == 0) format(list, sizeof list, "%s", "Нет сотрудников в сети");
	Dialog_Open(playerid, "TaxiPark_TMenuStaffList", DIALOG_STYLE_TABLIST_HEADERS, caption, list, "Выбрать", "Назад");
	return 1;
}

stock TaxiPark_OpenStaffOffline(playerid, park_id)
{
	#pragma unused park_id
	new caption[72], list[200];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Список сотрудников не в сети");
	format(list, sizeof list, "%s", "Оффлайн-список загружается из базы при наличии записи taxi_park у аккаунта. Сейчас показаны только онлайн-сотрудники через первый пункт.");
	Dialog_Open(playerid, "TaxiPark_TMenuStaffList", DIALOG_STYLE_MSGBOX, caption, list, "Назад", "");
	return 1;
}

Dialog_Response:TaxiPark_TMenuStaffList(playerid, response, listitem, inputtext[])
{
	#pragma unused listitem, inputtext
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(!response) return TaxiPark_OpenStaffMenu(playerid, park_id);
	if(GetPVarInt(playerid, "TaxiStaffMode") == 1 && listitem >= 0)
	{
		// find Nth online employee
		new n = -1;
		for(new i = 0, j = GetPlayerPoolSize(); i <= j; i++)
		{
			if(!IsPlayerConnected(i)) continue;
			if(TaxiPark_GetPlayerJob(i) != park_id) continue;
			n++;
			if(n == listitem)
			{
				TaxiPark_OpenEmployeeCard(playerid, i);
				return 1;
			}
		}
	}
	return TaxiPark_OpenStaffMenu(playerid, park_id);
}

stock TaxiPark_OpenEmployeeCard(playerid, targetid)
{
	if(!IsPlayerConnected(targetid)) return TaxiPark_OpenMainMenu(playerid);
	new caption[72], info[400], name[24], rank_str[16];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Личная карточка сотрудника");
	GetPlayerName(targetid, name, sizeof name);
	TaxiPark_RankName(g_TaxiDriverRank[targetid], rank_str);
	format(info, sizeof info,
		"1. %s: %s\n2. %s: %s\n3. %s: %d\n4. %s: %.2f\n5. %s: %d\n6. %s: %d",
		"Имя сотрудника", name,
		"Должность", rank_str,
		"Количество выполненных заказов сегодня", g_TaxiDayTrips[targetid],
		"Рейтинг водителя", g_TaxiDriverRating[targetid],
		"Навык таксиста", g_TaxiDriverSkill[targetid],
		"Доход за сегодня", g_TaxiDayIncome[targetid]);
	Dialog_Open(playerid, "TaxiPark_TMenuStaffList", DIALOG_STYLE_MSGBOX, caption, info, "Назад", "");
	return 1;
}

stock TaxiPark_OpenPersonalCard(playerid, park_id)
{
	#pragma unused park_id
	TaxiPark_OpenEmployeeCard(playerid, playerid);
	return 1;
}


stock TaxiPark_OpenSafeMenu(playerid, park_id)
{
	#pragma unused park_id
	new caption[72], list[400];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Сейф");
	format(list, sizeof list, "#\t%s\t%s\n#1.\t%s\t%s\n#2.\t%s\t%s\n#3.\t%s\t%s",
		"Наименование", "Взаимодействие",
		"Содержимое сейфа", "Нажмите для просмотра",
		"Пополнить сейф компании", "Нажмите для пополнения",
		"Снять деньги с сейфа компании", "Нажмите для снятия");
	Dialog_Open(playerid, "TaxiPark_TMenuSafe", DIALOG_STYLE_TABLIST_HEADERS, caption, list, "Выбрать", "Назад");
	return 1;
}

Dialog_Response:TaxiPark_TMenuSafe(playerid, response, listitem, inputtext[])
{
	if(!response) return TaxiPark_OpenMainMenu(playerid);
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	switch(listitem)
	{
		case 0:
		{
			new caption[72], info[280], y, m, d, h, mi, s;
			getdate(y, m, d);
			gettime(h, mi, s);
			format(caption, sizeof caption, "BLACK RUSSIA | %s", "Содержимое сейфа");
			format(info, sizeof info,
				"%s: %s\n%s: %d %s\n\n%s: %02d.%02d.%04d - %02d:%02d:%02d",
				"Таксокомпания", g_TaxiPark[park_id][TP_NAME],
				"Содержимое сейфа", g_TaxiCompany[park_id][TC_BALANCE], "рублей",
				"Дата и время", d, m, y, h, mi, s);
			Dialog_Open(playerid, "TaxiPark_TMenuSafeBack", DIALOG_STYLE_MSGBOX, caption, info, "Назад", "");
		}
		case 1:
		{
			new caption[72], info[160];
			format(caption, sizeof caption, "BLACK RUSSIA | %s", "Пополнение сейфа компании");
			format(info, sizeof info, "%s", "Введите сумму которую хотите пополнить:");
			Dialog_Open(playerid, "TaxiPark_TMenuSafeDeposit", DIALOG_STYLE_INPUT, caption, info, "Пополнить", "Назад");
		}
		case 2:
		{
			if(!TaxiPark_IsOwner(playerid, park_id))
			{
				ShowNotificationLaird(playerid, 2, 5, 0, 0, "Взаимодействовать с этим может только директор", "");
				return TaxiPark_OpenSafeMenu(playerid, park_id);
			}
			new caption[72], info[220];
			format(caption, sizeof caption, "BLACK RUSSIA | %s", "Снятие денег с сейфа");
			format(info, sizeof info,
				"%s\n%s\n\n%s: %d",
				"Введите сумму которую хотите снять с сейфа таксопарка",
				"Примечание: сумма должна быть не больше 3000000 руб за раз",
				"Доступно", g_TaxiCompany[park_id][TC_BALANCE]);
			Dialog_Open(playerid, "TaxiPark_TMenuSafeWithdraw", DIALOG_STYLE_INPUT, caption, info, "Снять", "Назад");
		}
	}
	return 1;
}

Dialog_Response:TaxiPark_TMenuSafeBack(playerid, response, listitem, inputtext[])
{
	#pragma unused response, listitem, inputtext
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	return TaxiPark_OpenSafeMenu(playerid, park_id);
}

Dialog_Response:TaxiPark_TMenuSafeDeposit(playerid, response, listitem, inputtext[])
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(!response) return TaxiPark_OpenSafeMenu(playerid, park_id);
	new amount = strval(inputtext);
	if(amount <= 0)
	{
		ShowNotificationLaird(playerid, 2, 4, 0, 0, "Некорректная сумма", "");
		return TaxiPark_OpenSafeMenu(playerid, park_id);
	}
	if(GetPlayerMoney(playerid) < amount)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Недостаточно денег", "");
		return TaxiPark_OpenSafeMenu(playerid, park_id);
	}
	new maxs = TaxiPark_GetSafeMax(park_id);
	if(g_TaxiCompany[park_id][TC_BALANCE] + amount > maxs)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Превышен лимит сейфа компании", "");
		return TaxiPark_OpenSafeMenu(playerid, park_id);
	}
	GivePlayerMoneyEx(playerid, -amount, "TaxiPark", true, true);
	g_TaxiCompany[park_id][TC_BALANCE] += amount;
	TaxiPark_SaveCompany(park_id);
	new msg[96];
	format(msg, sizeof msg, "%s %d %s", "Вы пополнили", amount, "руб в сейф компании");
	ShowNotificationLaird(playerid, 3, 5, 0, 0, msg, "");
	return TaxiPark_OpenSafeMenu(playerid, park_id);
}

Dialog_Response:TaxiPark_TMenuSafeWithdraw(playerid, response, listitem, inputtext[])
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(!response) return TaxiPark_OpenSafeMenu(playerid, park_id);
	if(!TaxiPark_IsOwner(playerid, park_id))
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Взаимодействовать с этим может только директор", "");
		return TaxiPark_OpenSafeMenu(playerid, park_id);
	}
	new amount = strval(inputtext);
	if(amount <= 0 || amount > 3000000)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Сумма от 1 до 3000000", "");
		return TaxiPark_OpenSafeMenu(playerid, park_id);
	}
	if(amount > g_TaxiCompany[park_id][TC_BALANCE])
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "На балансе сейфа недостаточно средств", "");
		return TaxiPark_OpenSafeMenu(playerid, park_id);
	}
	g_TaxiCompany[park_id][TC_BALANCE] -= amount;
	GivePlayerMoneyEx(playerid, amount, "TaxiPark", true, true);
	TaxiPark_SaveCompany(park_id);
	ShowNotificationLaird(playerid, 3, 5, 0, 0, "Вы сняли деньги с сейфа компании", "");
	return TaxiPark_OpenSafeMenu(playerid, park_id);
}

stock TaxiPark_OpenHelp(playerid)
{
	new caption[72], info[1600];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Помощь таксокомпании");
	format(info, sizeof info,
		"%s\n1. /tmenu - %s\n2. /tc - %s\n3. /tord - %s\n4. /tuninvite - %s\n5. /trank - %s\n\n%s\n%s\n%s\n%s\n\n%s\n%s\n\n%s\n1. %s\n2. %s\n3. %s\n4. %s\n\n%s\n%s\n%s",
		"Команды для взаимодействия с таксопарком:",
		"меню управления таксокомпанией",
		"чат внутри таксопарка",
		"лист заказов в таксопарке",
		"уволить сотрудника таксопарка",
		"изменить ранг сотруднику таксопарка",
		"Описание системы",
		"Таксопарки - бизнес, который можно приобрести на аукционе.",
		"На сервере присутствует 3 таксопарка, расположенные в г. Арзамас, г. Южный и п. Роговичи.",
		"Найти таксопарки можно при помощи GPS - Таксопарки.",
		"Работать в данных таксопарках могут любые игроки, достигшие 3 уровня и имеющие водительские права категории B.",
		"В процессе работы водитель получает очки опыта, которые позволяют ему работать с заказами доставки или на личном автомобиле.",
		"Владелец компании может полностью управлять своим таксопарком:",
		"Закупать автомобили в таксопарк компании",
		"Настраивать ранги, в том числе их названия и доступ к автомобилям",
		"Настраивать автомобилям тип комфортности, а также стоимость 1 километра поездки",
		"Приобретать перманентные улучшения или временные бусты",
		"Важно: За покупку улучшений или бустов снимаются выполненные заказы компании.",
		"В случае их нехватки - их можно приобрести за ВС.",
		"Желаем Вам приятной игры и работы в таксопарках!");
	Dialog_Open(playerid, "TaxiPark_TMenuBack", DIALOG_STYLE_MSGBOX, caption, info, "Назад", "");
	return 1;
}

stock TaxiPark_OpenLeave(playerid)
{
	new caption[72], info[120];
	format(caption, sizeof caption, "BLACK RUSSIA | %s", "Покинуть компанию");
	format(info, sizeof info, "%s", "Вы действительно желаете покинуть компанию?");
	Dialog_Open(playerid, "TaxiPark_TMenuLeave", DIALOG_STYLE_MSGBOX, caption, info, "Да", "Нет");
	return 1;
}

Dialog_Response:TaxiPark_TMenuLeave(playerid, response, listitem, inputtext[])
{
	#pragma unused listitem, inputtext
	if(!response) return TaxiPark_OpenMainMenu(playerid);
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1) return 1;
	if(TaxiPark_IsOwner(playerid, park_id))
	{
		ShowNotificationLaird(playerid, 2, 6, 0, 0, "Владелец не может просто уйти. Продайте таксопарк государству", "");
		return TaxiPark_OpenMainMenu(playerid);
	}
	TaxiPark_DestroyPlayerVehicle(playerid);
	TaxiPark_CancelOrder(playerid);
	TaxiPark_RemovePlayerJob(playerid);
	ShowNotificationLaird(playerid, 3, 5, 0, 0, "Вы покинули таксокомпанию", "");
	return 1;
}



forward TaxiPark_OnBusinessesLoaded();
forward TaxiPark_OnBusinessBought(playerid, businessid);
forward TaxiPark_OnBusinessSold(businessid);

stock TaxiPark_GetParkByBusiness(businessid)
{
	if(businessid < 0) return -1;
	for(new i = 0; i < TAXI_PARK_COUNT; i++)
	{
		if(g_TaxiParkBizID[i] == businessid) return i;
	}
	// Fallback: match by coordinates (within 15m of park enter)
	if(businessid < g_business_loaded)
	{
		new Float: bx = GetBusinessData(businessid, B_POS_X);
		new Float: by = GetBusinessData(businessid, B_POS_Y);
		new Float: bz = GetBusinessData(businessid, B_POS_Z);
		new Float: best = 99999.0;
		new best_id = -1;
		for(new i = 0; i < TAXI_PARK_COUNT; i++)
		{
			new Float: d = GetDistanceBetweenPoints(bx, by, bz, g_TaxiPark[i][TP_ENTER_X], g_TaxiPark[i][TP_ENTER_Y], g_TaxiPark[i][TP_ENTER_Z]);
			if(d < 15.0 && d < best)
			{
				best = d;
				best_id = i;
			}
		}
		if(best_id != -1)
		{
			g_TaxiParkBizID[best_id] = businessid;
			return best_id;
		}
	}
	return -1;
}

stock TaxiPark_SyncOwnerFromBusiness(park_id)
{
	if(park_id < 0 || park_id >= TAXI_PARK_COUNT) return 0;
	new biz = g_TaxiParkBizID[park_id];
	if(biz < 0 || biz >= g_business_loaded) return 0;
	new owner_id = GetBusinessData(biz, B_OWNER_ID);
	if(owner_id <= 0)
	{
		g_TaxiCompany[park_id][TC_OWNER_ID] = -1;
		format(g_TaxiCompanyOwnerName[park_id], 24, "%s", "Государство");
	}
	else
	{
		g_TaxiCompany[park_id][TC_OWNER_ID] = owner_id;
		format(g_TaxiCompanyOwnerName[park_id], 24, "%s", GetBusinessData(biz, B_OWNER_NAME));
	}
	g_TaxiCompany[park_id][TC_BALANCE] = GetBusinessData(biz, B_BALANCE);
	TaxiPark_SaveCompany(park_id);
	TaxiPark_UpdateEnterLabelText(park_id);
	return 1;
}

stock TaxiPark_UpdateEnterLabelText(park_id)
{
	#pragma unused park_id
	return 1;
}

stock TaxiPark_EnsureBusinessRow(const name[], Float:x, Float:y, Float:z, Float:ex, Float:ey, Float:ez, Float:ea)
{
	new query[640];
	// Fix any type=18 business near these coords that has empty/wrong name
	mysql_format(mysql, query, sizeof query,
		"UPDATE `business` SET `name`='%e', `x`=%f, `y`=%f, `z`=%f, `exit_x`=%f, `exit_y`=%f, `exit_z`=%f, `exit_angle`=%f, `price`=3000000, `rent_price`=15000, `type`=18 		WHERE `type`=18 AND (ABS(`x`-%f)<5.0 AND ABS(`y`-%f)<5.0) AND (`name`='' OR `name` IS NULL OR `name`!='%e')",
		name, x, y, z, ex, ey, ez, ea, x, y, name);
	mysql_query(mysql, query, false);
	// Insert only if no type=18 with this name AND no type=18 within 5m
	mysql_format(mysql, query, sizeof query,
		"INSERT INTO `business` (`name`,`owner_id`,`improvements`,`products`,`prod_price`,`balance`,`rent_time`,`price`,`rent_price`,`type`,`interior`,`enter_price`,`enter_music`,`lock`,`x`,`y`,`z`,`exit_x`,`exit_y`,`exit_z`,`exit_angle`,`eviction`) 		SELECT '%e',0,0,0,0,0,0,3000000,15000,18,0,0,0,0,%f,%f,%f,%f,%f,%f,%f,0 FROM DUAL 		WHERE NOT EXISTS (SELECT 1 FROM `business` WHERE `type`=18 AND (`name`='%e' OR (ABS(`x`-%f)<5.0 AND ABS(`y`-%f)<5.0)) LIMIT 1)",
		name, x, y, z, ex, ey, ez, ea, name, x, y);
	mysql_query(mysql, query, false);
	return 1;
}

stock TaxiPark_PrepareBusinessRows()
{
	// Migrate old taxi rows: in old mod type=14 was taxi, in new mod 14=Tech Center, 18=TAXI
	mysql_query(mysql, "UPDATE `business` SET `type`=18 WHERE `type`=14 AND (`name` LIKE '%Taxi%' OR `name` LIKE '%taxi%' OR `name`='Ya.Taxi' OR `name`='Black Taxi' OR `name`='Gett Taxi' OR `name`='Yandex' OR `name`='Gett')", false);
	mysql_query(mysql, "UPDATE `business` SET `type`=18 WHERE `type`=14 AND ((ABS(`x`-2223.925781)<5.0 AND ABS(`y`-(-1723.143432))<5.0) OR (ABS(`x`-2415.988281)<5.0 AND ABS(`y`-1394.843750)<5.0) OR (ABS(`x`-381.760650)<5.0 AND ABS(`y`-1372.741333)<5.0))", false);

	TaxiPark_EnsureBusinessRow("Ya.Taxi", 2223.925781, -1723.143432, 22.320137, 2223.755126, -1725.831787, 21.852500, 180.160858);
	TaxiPark_EnsureBusinessRow("Black Taxi", 2415.988281, 1394.843750, 12.687074, 2416.136718, 1392.381958, 12.191487, 178.377014);
	TaxiPark_EnsureBusinessRow("Gett Taxi", 381.760650, 1372.741333, 15.491137, 378.398803, 1373.023193, 15.343087, 80.821083);

	// Remove orphan type=18 rows with empty name (duplicates that break /buybiz)
	mysql_query(mysql, "DELETE FROM `business` WHERE `type`=18 AND (`name`='' OR `name` IS NULL)", false);
	return 1;
}

public TaxiPark_OnBusinessesLoaded()
{
	TaxiPark_PrepareBusinessRows();
	mysql_tquery(mysql, "SELECT b.*, IFNULL(a.name, 'None') AS owner_name FROM business b LEFT JOIN accounts a ON a.id=b.owner_id WHERE b.type=18", "TaxiPark_OnTaxiBizQuery", "");
	return 1;
}

forward TaxiPark_OnTaxiBizQuery();
public TaxiPark_OnTaxiBizQuery()
{
	new rows = cache_num_rows();
	for(new r = 0; r < rows; r++)
	{
		new name[26];
		cache_get_field_content(r, "name", name, mysql, 26);
		new Float: bx = cache_get_field_content_float(r, "x");
		new Float: by = cache_get_field_content_float(r, "y");
		new Float: bz = cache_get_field_content_float(r, "z");
		new park_id = -1;
		if(!strcmp(name, "Ya.Taxi", true) || !strcmp(name, "Yandex", true) || !strcmp(name, "Ya Taxi", true))
			park_id = 0;
		else if(!strcmp(name, "Black Taxi", true) || !strcmp(name, "Black", true))
			park_id = 1;
		else if(!strcmp(name, "Gett Taxi", true) || !strcmp(name, "Gett", true) || !strcmp(name, "Gtaxi", true) || !strcmp(name, "G.Taxi", true))
			park_id = 2;
		if(park_id == -1)
		{
			new Float: best = 99999.0;
			for(new p = 0; p < TAXI_PARK_COUNT; p++)
			{
				new Float: d = GetDistanceBetweenPoints(bx, by, bz, g_TaxiPark[p][TP_ENTER_X], g_TaxiPark[p][TP_ENTER_Y], g_TaxiPark[p][TP_ENTER_Z]);
				if(d < 20.0 && d < best)
				{
					best = d;
					park_id = p;
				}
			}
		}
		if(park_id == -1) continue;

		new correct_name[32];
		format(correct_name, sizeof correct_name, "%s", g_TaxiPark[park_id][TP_NAME]);
		new sql_id = cache_get_field_content_int(r, "id");
		if(strcmp(name, correct_name, true))
		{
			new fixq[200];
			mysql_format(mysql, fixq, sizeof fixq,
				"UPDATE `business` SET `name`='%e', `x`=%f, `y`=%f, `z`=%f WHERE `id`=%d",
				correct_name, g_TaxiPark[park_id][TP_ENTER_X], g_TaxiPark[park_id][TP_ENTER_Y], g_TaxiPark[park_id][TP_ENTER_Z], sql_id);
			mysql_query(mysql, fixq, false);
			format(name, sizeof name, "%s", correct_name);
		}

		// Find already-loaded business: by SQL id OR type=18 near park enter (avoid 2nd slot)
		new biz_idx = -1;
		for(new i = 0; i < g_business_loaded; i++)
		{
			if(GetBusinessData(i, B_SQL_ID) == sql_id)
			{
				biz_idx = i;
				break;
			}
		}
		if(biz_idx == -1)
		{
			for(new i = 0; i < g_business_loaded; i++)
			{
				if(GetBusinessData(i, B_TYPE) != 18) continue;
				new Float: d = GetDistanceBetweenPoints(
					GetBusinessData(i, B_POS_X), GetBusinessData(i, B_POS_Y), GetBusinessData(i, B_POS_Z),
					g_TaxiPark[park_id][TP_ENTER_X], g_TaxiPark[park_id][TP_ENTER_Y], g_TaxiPark[park_id][TP_ENTER_Z]);
				if(d < 8.0)
				{
					biz_idx = i;
					break;
				}
			}
		}

		if(biz_idx == -1)
		{
			// Business not in memory yet — skip creating a second copy.
			// Main business loader already owns labels; only link next restart if needed.
			printf("[TaxiPark] biz sql=%d park=%d not in memory, skip duplicate create", sql_id, park_id);
			continue;
		}

		format(g_business[biz_idx][B_NAME], 24, "%s", g_TaxiPark[park_id][TP_NAME]);
		SetBusinessData(biz_idx, B_POS_X, g_TaxiPark[park_id][TP_ENTER_X]);
		SetBusinessData(biz_idx, B_POS_Y, g_TaxiPark[park_id][TP_ENTER_Y]);
		SetBusinessData(biz_idx, B_POS_Z, g_TaxiPark[park_id][TP_ENTER_Z]);
		SetBusinessData(biz_idx, B_TYPE, 18);
		g_TaxiParkBizID[park_id] = biz_idx;
		TaxiPark_SyncOwnerFromBusiness(park_id);
		CallLocalFunction("UpdateBusinessLabel", "i", biz_idx);
	}

	// Destroy DUPLICATE type=18 labels at same coords (keep first per park)
	for(new i = 0; i < g_business_loaded; i++)
	{
		if(GetBusinessData(i, B_TYPE) != 18) continue;
		for(new j = i + 1; j < g_business_loaded; j++)
		{
			if(GetBusinessData(j, B_TYPE) != 18) continue;
			new Float: d = GetDistanceBetweenPoints(
				GetBusinessData(i, B_POS_X), GetBusinessData(i, B_POS_Y), GetBusinessData(i, B_POS_Z),
				GetBusinessData(j, B_POS_X), GetBusinessData(j, B_POS_Y), GetBusinessData(j, B_POS_Z));
			if(d < 8.0)
			{
				new Text3D:lab = Text3D:GetBusinessData(j, B_LABEL);
				if(_:lab != 0)
				{
					DestroyDynamic3DTextLabel(lab);
					SetBusinessData(j, B_LABEL, 0);
					printf("[TaxiPark] removed duplicate 3D label biz=%d near biz=%d", j, i);
				}
			}
		}
	}

	// DB: delete type=18 rows with empty name or exact coord duplicates (keep lowest id)
	mysql_query(mysql, "DELETE FROM `business` WHERE `type`=18 AND (`name`='' OR `name` IS NULL)", false);
	mysql_query(mysql,
		"DELETE b1 FROM `business` b1 INNER JOIN `business` b2 \
		WHERE b1.type=18 AND b2.type=18 AND b1.id > b2.id \
		AND ABS(b1.x-b2.x)<3.0 AND ABS(b1.y-b2.y)<3.0", false);

	printf("[TaxiPark] Businesses linked: %d %d %d", g_TaxiParkBizID[0], g_TaxiParkBizID[1], g_TaxiParkBizID[2]);
	return 1;
}

public TaxiPark_OnBusinessBought(playerid, businessid)
{
	new park_id = TaxiPark_GetParkByBusiness(businessid);
	if(park_id == -1) return 0;
	// Link and fix name
	g_TaxiParkBizID[park_id] = businessid;
	format(g_business[businessid][B_NAME], 24, "%s", g_TaxiPark[park_id][TP_NAME]);
	new fixq[192];
	mysql_format(mysql, fixq, sizeof fixq, "UPDATE `business` SET `name`='%e' WHERE `id`=%d",
		g_TaxiPark[park_id][TP_NAME], GetBusinessData(businessid, B_SQL_ID));
	mysql_query(mysql, fixq, false);
	GetPlayerName(playerid, g_TaxiCompanyOwnerName[park_id], 24);
	g_TaxiCompany[park_id][TC_OWNER_ID] = GetBusinessData(businessid, B_OWNER_ID);
	g_TaxiCompany[park_id][TC_RENT_DAYS] = 7;
	g_TaxiCompany[park_id][TC_BALANCE] = 0;
	TaxiPark_SaveCompany(park_id);
	CallLocalFunction("UpdateBusinessLabel", "i", businessid);
	// If was employed elsewhere - leave old job first
	new old_job = TaxiPark_GetPlayerJob(playerid);
	if(old_job != -1 && old_job != park_id)
		TaxiPark_RemovePlayerJob(playerid);
	g_TaxiDriverRank[playerid] = TAXI_RANK_DIRECTOR;
	TaxiPark_SetPlayerJob(playerid, park_id);
	new msg[96];
	format(msg, sizeof msg, "%s %s", "Вы приобрели таксокомпанию", g_TaxiPark[park_id][TP_NAME]);
	ShowNotificationLaird(playerid, 3, 6, 0, 0, msg, "");
	ShowNotificationLaird(playerid, 3, 6, 0, 0, "Управление: /tmenu и /business", "");
	return 1;
}

public TaxiPark_OnBusinessSold(businessid)
{
	new park_id = TaxiPark_GetParkByBusiness(businessid);
	if(park_id == -1) return 0;
	g_TaxiCompany[park_id][TC_OWNER_ID] = -1;
	format(g_TaxiCompanyOwnerName[park_id], 24, "%s", "Государство");
	g_TaxiCompany[park_id][TC_BALANCE] = 0;
	TaxiPark_SaveCompany(park_id);
	return 1;
}


public OnPlayerPickUpPickupEx(playerid, pickupid, action_type, action_id)
{
	if(action_type == PICKUP_ACTION_TYPE_TAXI_PARK_ENT)
		TaxiPark_OnEnter(playerid, action_id);
	else if(action_type == TAXI_PARK_ACTION_EXIT)
		TaxiPark_OnExit(playerid, action_id);
	else if(action_type == TAXI_PARK_ACTION_HIRE)
		TaxiPark_OnHirePickup(playerid, action_id);
	else if(action_type == TAXI_PARK_ACTION_AUTOPARK)
		TaxiPark_OnAutoparkPickup(playerid, action_id);
	return TaxiPark_Legacy_OnPlayerPickUpPickupEx(playerid, pickupid, action_type, action_id);
}
#if defined _ALS_OnPlayerPickUpPickupEx
	#undef OnPlayerPickUpPickupEx
#else
	#define _ALS_OnPlayerPickUpPickupEx
#endif
#define OnPlayerPickUpPickupEx TaxiPark_Legacy_OnPlayerPickUpPickupEx


public OnPlayerEnterDynamicArea(playerid, areaid)
{
	for(new i = 0; i < TAXI_PARK_COUNT; i++)
	{
		if(areaid == g_TaxiAreaExit[i])
		{
			TaxiPark_OnExit(playerid, i);
			break;
		}
		if(areaid == g_TaxiAreaHire[i])
		{
			TaxiPark_OnHirePickup(playerid, i);
			break;
		}
		if(areaid == g_TaxiAreaAutopark[i])
		{
			TaxiPark_OnAutoparkPickup(playerid, i);
			break;
		}
	}
	#if defined TaxiPark_OnPlayerEnterDynArea
		return TaxiPark_OnPlayerEnterDynArea(playerid, areaid);
	#else
		return 1;
	#endif
}
#if defined _ALS_OnPlayerEnterDynamicArea
	#undef OnPlayerEnterDynamicArea
#else
	#define _ALS_OnPlayerEnterDynamicArea
#endif
#define OnPlayerEnterDynamicArea TaxiPark_OnPlayerEnterDynArea
#if defined TaxiPark_OnPlayerEnterDynArea
	forward TaxiPark_OnPlayerEnterDynArea(playerid, areaid);
#endif




CMD:trank(playerid, params[])
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1)
	{
		SendClientMessage(playerid, 0xAAAAAAFF, "Введите /trank [id игрока] [id должности] ( 0 - эконом  1 - комфорт 2 - бизнес 3 - заместитель директора)");
		return 1;
	}
	if(!TaxiPark_IsOwner(playerid, park_id) && g_TaxiDriverRank[playerid] != TAXI_RANK_DIRECTOR)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "У вас нету прав на использование этой команды", "");
		return 1;
	}
	new target_id, rank_id;
	if(sscanf(params, "ii", target_id, rank_id))
	{
		SendClientMessage(playerid, 0xAAAAAAFF, "Введите /trank [id игрока] [id должности] ( 0 - эконом  1 - комфорт 2 - бизнес 3 - заместитель директора)");
		return 1;
	}
	if(!IsPlayerConnected(target_id))
	{
		ShowNotificationLaird(playerid, 2, 4, 0, 0, "Игрок не в сети", "");
		return 1;
	}
	if(TaxiPark_GetPlayerJob(target_id) != park_id)
	{
		ShowNotificationLaird(playerid, 2, 5, 0, 0, "Данного игрока нет в списке работников таксопарка", "");
		return 1;
	}
	if(rank_id < 0 || rank_id > 3)
	{
		ShowNotificationLaird(playerid, 2, 4, 0, 0, "ID должности: 0-3", "");
		return 1;
	}
	TaxiPark_SetPlayerRank(target_id, rank_id);
	new tname[24], msg[128];
	GetPlayerName(target_id, tname, sizeof tname);
	format(msg, sizeof msg, "%s %s %s %s", "Вы выдали ранг", g_TaxiRankNames[park_id][rank_id], "игроку", tname);
	ShowNotificationLaird(playerid, 3, 5, 0, 0, msg, "");
	format(msg, sizeof msg, "%s %s", "Вам выдан ранг", g_TaxiRankNames[park_id][rank_id]);
	ShowNotificationLaird(target_id, 3, 5, 0, 0, msg, "");
	return 1;
}

CMD:tc(playerid, params[])
{
	new park_id = TaxiPark_GetPlayerJob(playerid);
	if(park_id == -1)
	{
		ShowNotificationLaird(playerid, 2, 4, 0, 0, "Вы не работаете в таксопарке", "");
		return 1;
	}
	if(params[0] == 0)
	{
		SendClientMessage(playerid, 0xAAAAAAFF, "Используйте /tc [сообщение]");
		return 1;
	}
	new pname[24], msg[160], rank = g_TaxiDriverRank[playerid];
	if(rank < 0) rank = 0;
	if(rank > 4) rank = 4;
	GetPlayerName(playerid, pname, sizeof pname);
	format(msg, sizeof msg, "[%s] %s (%s): %s", g_TaxiPark[park_id][TP_NAME], pname, g_TaxiRankNames[park_id][rank], params);
	for(new i = 0, j = GetPlayerPoolSize(); i <= j; i++)
	{
		if(!IsPlayerConnected(i)) continue;
		if(TaxiPark_GetPlayerJob(i) != park_id) continue;
		SendClientMessage(i, 0xFFAA00FF, msg);
	}
	return 1;
}


public OnPlayerSpawn(playerid)
{
	if(IsPlayerLogged(playerid) && GetPVarInt(playerid, "TaxiJobLoaded") == 0)
	{
		SetPVarInt(playerid, "TaxiJobLoaded", 1);
		TaxiPark_LoadJobFromDB(playerid);
	}
	#if defined TaxiPark_OnPlayerSpawn
		return TaxiPark_OnPlayerSpawn(playerid);
	#else
		return 1;
	#endif
}
#if defined _ALS_OnPlayerSpawn
	#undef OnPlayerSpawn
#else
	#define _ALS_OnPlayerSpawn
#endif
#define OnPlayerSpawn TaxiPark_OnPlayerSpawn
#if defined TaxiPark_OnPlayerSpawn
	forward TaxiPark_OnPlayerSpawn(playerid);
#endif


public OnPlayerConnect(playerid)
{
	SetPVarInt(playerid, "TaxiJobLoaded", 0);
	SetPVarInt(playerid, TAXI_PARK_PVAR_JOB, 0);
	g_TaxiDriverRank[playerid] = 0;
	g_TaxiDriverCarClass[playerid] = 0;
	g_TaxiDriverFleetSlot[playerid] = -1;
	g_TaxiReturnTD[playerid] = PlayerText:0;
	g_TaxiReturnSeconds[playerid] = 0;
	g_TaxiPassengerLeaveTimer[playerid] = 0;
	g_TaxiPassengerLeaveSeconds[playerid] = 0;
	g_TaxiPassengerLeaveTD[playerid] = PlayerText:0;
	#if defined TaxiPark_OnPlayerConnect
		return TaxiPark_OnPlayerConnect(playerid);
	#else
		return 1;
	#endif
}
#if defined _ALS_OnPlayerConnect
	#undef OnPlayerConnect
#else
	#define _ALS_OnPlayerConnect
#endif
#define OnPlayerConnect TaxiPark_OnPlayerConnect
#if defined TaxiPark_OnPlayerConnect
	forward TaxiPark_OnPlayerConnect(playerid);
#endif


// ==================== State / Disconnect handlers ====================

public OnPlayerStateChange(playerid, newstate, oldstate)
{
	// Passenger sat into taxi of their driver -> start trip + GPS dest
	if(newstate == PLAYER_STATE_PASSENGER)
	{
		if(g_TaxiPlayerOrder[playerid][TPO_STATE] == TAXI_PLAYER_ORDER_PICKUP ||
		   g_TaxiPlayerOrder[playerid][TPO_STATE] == TAXI_PLAYER_ORDER_ACCEPTED)
		{
			new driver = g_TaxiPlayerOrder[playerid][TPO_DRIVER];
			if(driver != INVALID_PLAYER_ID && IsPlayerConnected(driver))
			{
				// immediate + delayed (vehicle assign can lag 1 tick)
				TaxiPark_StartPlayerTrip(driver, playerid);
				SetTimerEx("TaxiPark_DelayedStartTrip", 300, false, "ii", driver, playerid);
				SetTimerEx("TaxiPark_DelayedStartTrip", 800, false, "ii", driver, playerid);
			}
		}
	}
	// Driver left taxi vehicle
	if(oldstate == PLAYER_STATE_DRIVER && newstate == PLAYER_STATE_ONFOOT)
	{
		new vehicleid = GetPVarInt(playerid, TAXI_PARK_PVAR_VEHICLE);
		if(vehicleid != 0)
		{
			TaxiPark_StartReturnTimer(playerid);
		}
	}
	// Driver entered back
	if(newstate == PLAYER_STATE_DRIVER)
	{
		new vehicleid = GetPVarInt(playerid, TAXI_PARK_PVAR_VEHICLE);
		if(vehicleid != 0 && IsPlayerInVehicle(playerid, vehicleid))
		{
			if(g_TaxiPark_PlayerReturnTimer[playerid] != 0)
			{
				KillTimer(g_TaxiPark_PlayerReturnTimer[playerid]);
				g_TaxiPark_PlayerReturnTimer[playerid] = 0;
			}
			if(_:g_TaxiReturnTD[playerid] != 0)
			{
				PlayerTextDrawHide(playerid, g_TaxiReturnTD[playerid]);
				PlayerTextDrawDestroy(playerid, g_TaxiReturnTD[playerid]);
				g_TaxiReturnTD[playerid] = PlayerText:0;
			}
			g_TaxiReturnSeconds[playerid] = 0;
		}
	}
	// Passenger left taxi before destination
	if(oldstate == PLAYER_STATE_PASSENGER && newstate == PLAYER_STATE_ONFOOT)
	{
		if(g_TaxiPlayerOrder[playerid][TPO_STATE] == TAXI_PLAYER_ORDER_DRIVE)
		{
			new driver = g_TaxiPlayerOrder[playerid][TPO_DRIVER];
			if(driver != INVALID_PLAYER_ID && IsPlayerConnected(driver))
			{
				new veh = GetPVarInt(driver, TAXI_PARK_PVAR_VEHICLE);
				if(veh != 0)
				{
					// Start passenger leave timer
					g_TaxiPassengerLeaveSeconds[playerid] = 60;
					SendClientMessage(playerid, -1, "{ff2400}| {ffffff}Вы вышли из такси, если вы не сядете в такси в течении 60 секунд, ваш вызов будет отменен");
					if(_:g_TaxiPassengerLeaveTD[playerid] != 0)
					{
						PlayerTextDrawDestroy(playerid, g_TaxiPassengerLeaveTD[playerid]);
						g_TaxiPassengerLeaveTD[playerid] = PlayerText:0;
					}
					g_TaxiPassengerLeaveTD[playerid] = CreatePlayerTextDraw(playerid, 280.0, 200.0, "60");
					PlayerTextDrawFont(playerid, g_TaxiPassengerLeaveTD[playerid], 2);
					PlayerTextDrawLetterSize(playerid, g_TaxiPassengerLeaveTD[playerid], 0.6, 2.2);
					PlayerTextDrawColor(playerid, g_TaxiPassengerLeaveTD[playerid], 0x33FF33FF);
					PlayerTextDrawSetOutline(playerid, g_TaxiPassengerLeaveTD[playerid], 1);
					PlayerTextDrawSetProportional(playerid, g_TaxiPassengerLeaveTD[playerid], 1);
					PlayerTextDrawShow(playerid, g_TaxiPassengerLeaveTD[playerid]);
					if(g_TaxiPassengerLeaveTimer[playerid] != 0) KillTimer(g_TaxiPassengerLeaveTimer[playerid]);
					g_TaxiPassengerLeaveTimer[playerid] = SetTimerEx("TaxiPark_PassengerLeaveTimer", 1000, false, "i", playerid);
				}
			}
		}
	}
	// Passenger re-entered
	if(newstate == PLAYER_STATE_PASSENGER)
	{
		if(g_TaxiPlayerOrder[playerid][TPO_STATE] == TAXI_PLAYER_ORDER_DRIVE || g_TaxiPlayerOrder[playerid][TPO_STATE] == TAXI_PLAYER_ORDER_PICKUP)
		{
			if(g_TaxiPassengerLeaveTimer[playerid] != 0)
			{
				KillTimer(g_TaxiPassengerLeaveTimer[playerid]);
				g_TaxiPassengerLeaveTimer[playerid] = 0;
			}
			if(_:g_TaxiPassengerLeaveTD[playerid] != 0)
			{
				PlayerTextDrawHide(playerid, g_TaxiPassengerLeaveTD[playerid]);
				PlayerTextDrawDestroy(playerid, g_TaxiPassengerLeaveTD[playerid]);
				g_TaxiPassengerLeaveTD[playerid] = PlayerText:0;
			}
			g_TaxiPassengerLeaveSeconds[playerid] = 0;
		}
	}
	#if defined TaxiPark_OnPlayerStateChange
		return TaxiPark_OnPlayerStateChange(playerid, newstate, oldstate);
	#else
		return 1;
	#endif
}
#if defined _ALS_OnPlayerStateChange
	#undef OnPlayerStateChange
#else
	#define _ALS_OnPlayerStateChange
#endif
#define OnPlayerStateChange TaxiPark_OnPlayerStateChange
#if defined TaxiPark_OnPlayerStateChange
	forward TaxiPark_OnPlayerStateChange(playerid, newstate, oldstate);
#endif

forward TaxiPark_PassengerLeaveTimer(playerid);
public TaxiPark_PassengerLeaveTimer(playerid)
{
	if(!IsPlayerConnected(playerid)) return 0;
	if(g_TaxiPlayerOrder[playerid][TPO_STATE] != TAXI_PLAYER_ORDER_DRIVE)
	{
		if(_:g_TaxiPassengerLeaveTD[playerid] != 0)
		{
			PlayerTextDrawHide(playerid, g_TaxiPassengerLeaveTD[playerid]);
			PlayerTextDrawDestroy(playerid, g_TaxiPassengerLeaveTD[playerid]);
			g_TaxiPassengerLeaveTD[playerid] = PlayerText:0;
		}
		g_TaxiPassengerLeaveTimer[playerid] = 0;
		return 0;
	}
	new driver = g_TaxiPlayerOrder[playerid][TPO_DRIVER];
	new veh = 0;
	if(driver != INVALID_PLAYER_ID && IsPlayerConnected(driver))
		veh = GetPVarInt(driver, TAXI_PARK_PVAR_VEHICLE);
	if(veh != 0 && IsPlayerInVehicle(playerid, veh))
	{
		// Returned
		if(_:g_TaxiPassengerLeaveTD[playerid] != 0)
		{
			PlayerTextDrawHide(playerid, g_TaxiPassengerLeaveTD[playerid]);
			PlayerTextDrawDestroy(playerid, g_TaxiPassengerLeaveTD[playerid]);
			g_TaxiPassengerLeaveTD[playerid] = PlayerText:0;
		}
		g_TaxiPassengerLeaveTimer[playerid] = 0;
		return 1;
	}
	g_TaxiPassengerLeaveSeconds[playerid]--;
	if(g_TaxiPassengerLeaveSeconds[playerid] <= 0)
	{
		if(_:g_TaxiPassengerLeaveTD[playerid] != 0)
		{
			PlayerTextDrawHide(playerid, g_TaxiPassengerLeaveTD[playerid]);
			PlayerTextDrawDestroy(playerid, g_TaxiPassengerLeaveTD[playerid]);
			g_TaxiPassengerLeaveTD[playerid] = PlayerText:0;
		}
		SendClientMessage(playerid, -1, "{ff2400}| {ffffff}Вызов отменён — вы не вернулись в такси");
		if(driver != INVALID_PLAYER_ID && IsPlayerConnected(driver))
		{
			ShowNotificationLaird(driver, 2, 5, 0, 0, "Клиент не вернулся в машину, заказ отменён", "");
			TaxiPark_CancelOrder(driver);
		}
		TaxiPark_ResetPlayerOrder(playerid);
		g_TaxiPassengerLeaveTimer[playerid] = 0;
		return 1;
	}
	new str[16];
	format(str, sizeof str, "%d", g_TaxiPassengerLeaveSeconds[playerid]);
	if(_:g_TaxiPassengerLeaveTD[playerid] != 0)
		PlayerTextDrawSetString(playerid, g_TaxiPassengerLeaveTD[playerid], str);
	g_TaxiPassengerLeaveTimer[playerid] = SetTimerEx("TaxiPark_PassengerLeaveTimer", 1000, false, "i", playerid);
	return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
	// If passenger disconnects
	if(g_TaxiPlayerOrder[playerid][TPO_STATE] != TAXI_PLAYER_ORDER_NONE)
	{
		new driver = g_TaxiPlayerOrder[playerid][TPO_DRIVER];
		new order_state = g_TaxiPlayerOrder[playerid][TPO_STATE];
		new price = g_TaxiPlayerOrder[playerid][TPO_PRICE];
		if(driver != INVALID_PLAYER_ID && IsPlayerConnected(driver))
		{
			// If taxi already arrived (PICKUP or DRIVE) - half payment
			if(order_state == TAXI_PLAYER_ORDER_PICKUP || order_state == TAXI_PLAYER_ORDER_DRIVE)
			{
				new half = price / 2;
				if(half > 0)
				{
					GivePlayerMoneyEx(driver, half, "TaxiPark", true, true);
					new _park = TaxiPark_GetPlayerJob(driver);
					if(_park != -1)
					{
						new class_id = g_TaxiDriverCarClass[driver];
						if(class_id < 0) class_id = 0;
						if(class_id > 2) class_id = 2;
						new drv_pct = g_TaxiDriverPct[_park][class_id];
						if(drv_pct < 20) drv_pct = 20;
						if(drv_pct > 75) drv_pct = 75;
						new company_share = half - (half * drv_pct / 100);
						if(company_share > 0)
						{
							if(g_TaxiCompany[_park][TC_BALANCE] + company_share <= TaxiPark_GetSafeMax(_park))
								g_TaxiCompany[_park][TC_BALANCE] += company_share;
							TaxiPark_AddProfit(_park, company_share);
							GivePlayerMoneyEx(driver, -company_share, "TaxiPark", true, true);
						}
						TaxiPark_SaveCompany(_park);
					}
					new msg[96];
					format(msg, sizeof msg, "{33FF33}| {ffffff}Клиент вышел. Получена половина оплаты: %d руб", half);
					SendClientMessage(driver, -1, msg);
				}
			}
			else
			{
				ShowNotificationLaird(driver, 2, 5, 0, 0, "Клиент вышел с сервера, заказ отменён", "");
			}
			TaxiPark_CancelOrder(driver);
		}
		TaxiPark_ResetPlayerOrder(playerid);
	}
	// Driver disconnect - destroy vehicle and cancel order
	if(GetPVarInt(playerid, TAXI_PARK_PVAR_VEHICLE) != 0)
	{
		TaxiPark_CancelOrder(playerid);
		TaxiPark_DestroyPlayerVehicle(playerid);
	}
	// Cleanup timers/textdraws
	if(g_TaxiPark_PlayerReturnTimer[playerid] != 0)
	{
		KillTimer(g_TaxiPark_PlayerReturnTimer[playerid]);
		g_TaxiPark_PlayerReturnTimer[playerid] = 0;
	}
	if(_:g_TaxiReturnTD[playerid] != 0)
	{
		PlayerTextDrawDestroy(playerid, g_TaxiReturnTD[playerid]);
		g_TaxiReturnTD[playerid] = PlayerText:0;
	}
	if(g_TaxiPassengerLeaveTimer[playerid] != 0)
	{
		KillTimer(g_TaxiPassengerLeaveTimer[playerid]);
		g_TaxiPassengerLeaveTimer[playerid] = 0;
	}
	if(_:g_TaxiPassengerLeaveTD[playerid] != 0)
	{
		PlayerTextDrawDestroy(playerid, g_TaxiPassengerLeaveTD[playerid]);
		g_TaxiPassengerLeaveTD[playerid] = PlayerText:0;
	}
	if(g_TaxiDistTimer[playerid] != 0)
	{
		KillTimer(g_TaxiDistTimer[playerid]);
		g_TaxiDistTimer[playerid] = 0;
	}
	#if defined TaxiPark_OnPlayerDisconnect
		return TaxiPark_OnPlayerDisconnect(playerid, reason);
	#else
		return 1;
	#endif
}
#if defined _ALS_OnPlayerDisconnect
	#undef OnPlayerDisconnect
#else
	#define _ALS_OnPlayerDisconnect
#endif
#define OnPlayerDisconnect TaxiPark_OnPlayerDisconnect
#if defined TaxiPark_OnPlayerDisconnect
	forward TaxiPark_OnPlayerDisconnect(playerid, reason);
#endif
