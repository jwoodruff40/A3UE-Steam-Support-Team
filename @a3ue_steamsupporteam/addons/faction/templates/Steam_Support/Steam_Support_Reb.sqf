#include "..\..\script_component.hpp"
#pragma hemtt ignore_variables ["_fnc_saveNames","_fnc_createLoadoutData","_fnc_generateAndSaveUnitsToTemplate","_fnc_saveToTemplate"]

///////////////////////////
//   Rebel Information   //
///////////////////////////

["name", "STEAM SPT"] call _fnc_saveToTemplate;
["flagTexture", QPATHTOFOLDER(data\flag_steam_support_co.paa)] call _fnc_saveToTemplate;
["flag", "Flag_FIA_F"] call _fnc_saveToTemplate;
["flagMarkerType", "flag_SteamSupport"] call _fnc_saveToTemplate;

///////////////////////////
//       Vehicles        //
///////////////////////////

private _vehiclesBasic = ["B_Quadbike_01_F"];
private _vehiclesLightUnarmed = ["B_Steam_Van_02_vehicle_F"];
private _vehiclesLightArmed = ["B_Steam_Offroad_01_armed_F"];
private _vehiclesTruck = ["B_Steam_Offroad_01_comms_F", "B_Steam_Offroad_01_F"];
private _vehiclesAT = ["B_Steam_Offroad_01_AT_F"];
private _vehiclesAA = [];
private _vehiclesBoat = ["B_Boat_Transport_01_F"];
private _vehiclesPlanes = [];
private _vehiclesMedical = ["a3a_Van_02_black_medevac_F"];

private _staticMG = ["I_HMG_02_high_F", "I_HMG_02_F"];
private _staticAT = ["I_static_AT_F"];
private _staticAA = ["I_static_AA_F"];
private _staticMortar = ["I_Mortar_01_F"];
private _staticMortarMagHE = ["8Rnd_82mm_Mo_shells"];
private _staticMortarMagSmoke = ["8Rnd_82mm_Mo_Smoke_white"];
//private _staticMortarMagFlare = [];
private _minesAT = ["ATMine_Range_Mag"];
private _minesAPERS = ["APERSMine_Range_Mag"];
private _breachingExplosivesAPC = [["DemoCharge_Remote_Mag", 1]];
private _breachingExplosivesTank = [["SatchelCharge_Remote_Mag", 1], ["DemoCharge_Remote_Mag", 2]];

private _vehiclesCivCar = ["C_Offroad_02_unarmed_F", "C_Offroad_01_F", "C_Offroad_01_covered_F"];
private _vehiclesCivTruck = ["C_Van_01_transport_F"];
private _vehiclesCivSupply = ["C_Van_01_box_F", "C_Van_02_vehicle_F"];
private _vehiclesCivHeli = ["C_Heli_Light_01_civil_F"];
private _vehiclesCivBoat = ["C_Boat_Civil_01_F", "C_Rubberboat", "C_Boat_Transport_02_F", "C_Scooter_Transport_01_F"];
private _vehiclesCivPlane = [];

#include "..\Definitions\Reb_Vehicles_SaveToTemplate.sqf"

["variants", [
    ["C_Heli_Light_01_civil_F", ["Ion", 1]]
]] call _fnc_saveToTemplate;


///////////////////////////
//  Rebel Starting Gear  //
///////////////////////////

private _initialRebelEquipment = [
    "JCA_V_CarrierRigKBT_01_combat_steam_F", "JCA_V_CarrierRigKBT_01_command_steam_F", "JCA_V_CarrierRigKBT_01_compact_steam_F", "JCA_V_CarrierRigKBT_01_CQB_steam_F", "JCA_V_CarrierRigKBT_01_crew_steam_F", "JCA_V_CarrierRigKBT_01_recon_steam_F", "JCA_V_CarrierRigKBT_01_security_steam_F", "JCA_V_CarrierRigKBT_01_tactical_steam_F",
    "B_AssaultPack_steam", "B_Kitbag_steam",
    ["DemoCharge_Remote_Mag", 10], ["SatchelCharge_Remote_Mag", 3],
    "Binocular",
    "acc_flashlight","acc_flashlight_smg_01","acc_flashlight_pistol"
];

if (isClass (configFile >> "CfgWeapons" >> "JCA_smg_UMP_black_F")) then {
    _initialRebelEquipment append ["JCA_smg_UMP_black_F", "JCA_25Rnd_45ACP_UMP_Mag", "JCA_hgun_M9A1_black_F", "JCA_15Rnd_9x19_M9A1_Mag", ["JCA_launch_M72_black_F", 5]];
} else {
    _initialRebelEquipment append ["hgun_P07_blk_F", "hgun_PDW2000_F", "30Rnd_9x21_Mag", "16Rnd_9x21_Mag", ["launch_RPG32_F", 2], ["RPG32_F", 6]];
};

// Add TFAR radios to the initial rebel equipment if the mod is present and the player starts with long-range radios
if (A3A_hasTFAR) then {_initialRebelEquipment append ["tf_microdagr", "tf_anprc154"]};
if (A3A_hasTFAR && startWithLongRangeRadio) then {
    _initialRebelEquipment pushBack "tf_anprc155";
    _initialRebelEquipment pushBack "tf_anprc155_coyote";
};
if (A3A_hasTFARBeta) then {_initialRebelEquipment append ["TFAR_microdagr", "TFAR_anprc154"]};
if (A3A_hasTFARBeta && startWithLongRangeRadio) then {
    _initialRebelEquipment pushBack "TFAR_anprc155";
    _initialRebelEquipment pushBack "TFAR_anprc155_coyote";
};

_initialRebelEquipment append ["Chemlight_blue","Chemlight_green","Chemlight_red","Chemlight_yellow"];

["initialRebelEquipment", _initialRebelEquipment] call _fnc_saveToTemplate;

private _rebUniforms = ["STEAM_U_Full", "STEAM_U_Long", "STEAM_U_Polo", "STEAM_U_Rolled", "STEAM_U_TShirt"];
private _rebUniformsAI = _rebUniforms;
private _rebHeadgear = ["STEAM_H_CAP", "STEAM_H_Cap_headset", "JCA_H_HelmetHBK_steam_F", "JCA_H_HelmetHBK_chops_steam_F", "JCA_H_HelmetHBK_ear_steam_F", "JCA_H_HelmetHBK_headset_steam_F", "STEAM_Helmet_2", "STEAM_Helmet_1"];
private _rebFacewear = ["JCA_G_FaceMask_01_goggles_black_F", "JCA_G_Glasses_Tactical_tinted_black_F", "JCA_G_FaceMask_01_black_F", "JCA_G_FaceMask_01_goggles_black_F"];

["uniforms", _rebUniforms] call _fnc_saveToTemplate;
["headgear", _rebHeadgear] call _fnc_saveToTemplate;

/////////////////////
///  Identities   ///
/////////////////////

private _rebFaces = ["TanoanHead_A3_01","TanoanHead_A3_02","TanoanHead_A3_03","TanoanHead_A3_04","TanoanHead_A3_05","TanoanHead_A3_06","TanoanHead_A3_07","TanoanHead_A3_08"];
private _rebVoices = ["Male01ENGB", "Male02ENGB", "Male03ENGB", "Male04ENGB", "Male05ENGB"];

["faces", _rebFaces] call _fnc_saveToTemplate;
["voices", _rebVoices] call _fnc_saveToTemplate;

"IndianMen" call _fnc_saveNames;

/////////////////////
//     Petros      //
/////////////////////

/*
["petrosIdentity", createHashMapFromArray [
    ["face", ""], // face classname, e.g. "WhiteHead_01"
    ["speaker", ""], // speaker (voice) classname, e.g. "Male01ENGB"
    ["pitch", 1.1], // pitch of the voice
    ["firstName", ""], // first name of the character, e.g. "Petros"
    ["lastName", ""] // last name of the character, e.g. ":)"
]] call _fnc_saveToTemplate;
*/
["petrosHeadgear", "JCA_H_HelmetHBK_headset_steam_F"] call _fnc_saveToTemplate;
["petrosUniform", "STEAM_U_Full"] call _fnc_saveToTemplate;
["petrosVest", "JCA_V_CarrierRigKBT_01_command_steam_F"] call _fnc_saveToTemplate;
["petrosGoggles", "JCA_G_AirPurifyingRespirator_04_black_tinted_F"] call _fnc_saveToTemplate;

//////////////////////////
//       Loadouts       //
//////////////////////////

#include "..\Definitions\Reb_Loadouts.sqf"

////////////////////////
//  Rebel Unit Types  //
///////////////////////.

#include "..\Definitions\Reb_Unit_Templates.sqf"
