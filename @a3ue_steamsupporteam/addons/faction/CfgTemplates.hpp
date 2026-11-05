class A3A {
    class Templates {
        class GVAR(Steam_Support_Base) {
            requiredAddons[] = {"BL_STEAM_Faction", "Uniforms_F_JCA_IE", "2035_MRP"};
            logo = QPATHTOFOLDER(data\logo_steam.paa);
            basepath = QPATHTOFOLDER(templates\Steam_Support);
            flagTexture = QPATHTOFOLDER(data\flag_steam_support_co.paa);
            name = CSTRING(SST);
            description = CSTRING(SST_Description);
        };
        class GVAR(Steam_Support_Reb) : GVAR(Steam_Support_Base) {
            file = "Steam_Support_Reb";
            side = "Reb";
        };
        /*
        // TODO: Rival Faction
        class GVAR(Steam_Support_Riv) : GVAR(Steam_Support_Reb) {
            file = "Steam_Support_Riv";
            side = "Riv";
        };
        */
    };
};
