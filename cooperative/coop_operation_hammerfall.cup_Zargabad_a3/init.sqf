//-- Player, Zombie Types, Triggers, Zombie Side, Condition, Code, Distance, Max Zombie Count, Interval, Despawn Distance
[player, [
    "tsp_tka_teamlead",
    "tsp_tka_rifleman_akm",
    "tsp_tka_medic",
    "tsp_tka_autorifleman",
    "tsp_tka_antitank",
    "tsp_tka_sf_teamlead",
    "tsp_tka_sf_scout",
    "tsp_tka_sf_scout_rpg",
    "tsp_tka_sf_medic",
    "tsp_tka_sf_autorifleman"
], [zone_zombie], independent, {true}, {}, 150, 3, 20, 350] spawn tsp_fnc_zombience;

if (!isServer) exitWith {};

[
    west, ["radar"], "Destroy SAM Site", "Open the Airspace for Spectre 1 by destroying the active SAM system.",
    "destroy", getpos aa, 
    {true}, {!alive sam1 && !alive sam2 && !alive sam3 && !alive sam4 && !alive sam5}, {false}, {false}, 
    {}, {
        myPlane enableSimulation true;
        myPlane setVelocityModelSpace [0,100,0];
        {
            _x moveInAny myPlane;
        } forEach (playableUnits select {"Pilot" in (_x getVariable ["role", ""])});
    }
] spawn tsp_fnc_task;
[
    west, ["depo"], "Eliminate Commanding Officers", "Saleh Ahmed has two COs. It is crucial to take them out.",
    "destroy",getpos hvt, {true}, {!alive co1 && !alive co2}
] spawn tsp_fnc_task;
[
    west, ["officer"], "Capture Saleh Ahmed", "Is likely to be at his estate. Has been seen wearing a red beret and uses a golden AK.", "Meet", getpos boss, 
    {true}, {count ([warboss] select {alive _x && (_x inArea warboss_out)}) > 0}, 
    {count ([warboss] select {alive _x}) == 0}
] spawn tsp_fnc_task;