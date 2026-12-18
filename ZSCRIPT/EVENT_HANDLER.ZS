// ==========================================
// MADE BY FORRIXXX
// ==========================================

class LootVacuumEventHandler : EventHandler
{
    override void WorldThingSpawned(WorldEvent e)
    {
        let item = Inventory(e.Thing);
        if (!item) return;
		
		string className = item.GetClassName();
		if (className.Left(8) == "Portable" || item is "BasePortableAmmo" || item is "BasePortableWeapon")
		{
			item.bAlwaysPickup = true;
		}
    }

    override void CheckReplacement(ReplaceEvent e)
    {
		// ULTIMATE DOOM
		
		if (e.Replacee == 'Allmap') { let cv = CVar.GetCVar("vacuum_replace_computermap", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableComputerMap'; } }
        else if (e.Replacee == 'Infrared') { let cv = CVar.GetCVar("vacuum_replace_lightamp", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableLightAmp'; } }
        else if (e.Replacee == 'Soulsphere') { let cv = CVar.GetCVar("vacuum_replace_soulsphere", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableSoulsphere'; } }
        else if (e.Replacee == 'InvulnerabilitySphere') { let cv = CVar.GetCVar("vacuum_replace_invuln", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableInvulnerability'; } }
        else if (e.Replacee == 'BlurSphere') { let cv = CVar.GetCVar("vacuum_replace_invis", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableInvisibility'; } }
        else if (e.Replacee == 'Berserk') { let cv = CVar.GetCVar("vacuum_replace_berserk", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableBerserk'; } }
        else if (e.Replacee == 'Backpack') { let cv = CVar.GetCVar("vacuum_replace_backpack", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableBackpack'; } }
        else if (e.Replacee == 'RadSuit') { let cv = CVar.GetCVar("vacuum_replace_radsuit", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableRadSuit'; } }
		
        else if (e.Replacee == 'HealthBonus') { let cv = CVar.GetCVar("vacuum_replace_healthbonus", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableHealthBonus'; } }
        else if (e.Replacee == 'Medikit') { let cv = CVar.GetCVar("vacuum_replace_medikit", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableMedikit'; } }
        else if (e.Replacee == 'Stimpack') { let cv = CVar.GetCVar("vacuum_replace_stimpack", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableStimpack'; } }
        else if (e.Replacee == 'ArmorBonus') { let cv = CVar.GetCVar("vacuum_replace_armorbonus", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableArmorBonus'; } }
        else if (e.Replacee == 'GreenArmor') { let cv = CVar.GetCVar("vacuum_replace_greenarmor", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableGreenArmor'; } }
        else if (e.Replacee == 'BlueArmor') { let cv = CVar.GetCVar("vacuum_replace_bluearmor", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableBlueArmor'; } }
		
        else if (e.Replacee == 'Clip') { let cv = CVar.GetCVar("vacuum_replace_clip", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableClip'; } }
        else if (e.Replacee == 'ClipBox') { let cv = CVar.GetCVar("vacuum_replace_clipbox", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableClipBox'; } }
        else if (e.Replacee == 'Shell') { let cv = CVar.GetCVar("vacuum_replace_shell", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableShell'; } }
        else if (e.Replacee == 'ShellBox') { let cv = CVar.GetCVar("vacuum_replace_shellbox", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableShellBox'; } }
        else if (e.Replacee == 'RocketAmmo') { let cv = CVar.GetCVar("vacuum_replace_rocket", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableRocket'; } }
        else if (e.Replacee == 'RocketBox') { let cv = CVar.GetCVar("vacuum_replace_rocketbox", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableRocketBox'; } }
        else if (e.Replacee == 'Cell') { let cv = CVar.GetCVar("vacuum_replace_cell", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableCell'; } }
        else if (e.Replacee == 'CellPack') { let cv = CVar.GetCVar("vacuum_replace_cellpack", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableCellPack'; } }
		
        else if (e.Replacee == 'Chainsaw') { let cv = CVar.GetCVar("vacuum_replace_chainsaw", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableChainsaw'; } }
        else if (e.Replacee == 'Pistol') { let cv = CVar.GetCVar("vacuum_replace_pistol", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortablePistol'; } }
        else if (e.Replacee == 'Shotgun') { let cv = CVar.GetCVar("vacuum_replace_shotgun", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableShotgun'; } }
        else if (e.Replacee == 'Chaingun') { let cv = CVar.GetCVar("vacuum_replace_chaingun", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableChaingun'; } }
        else if (e.Replacee == 'RocketLauncher') { let cv = CVar.GetCVar("vacuum_replace_rocketlauncher", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableRocketLauncher'; } }
        else if (e.Replacee == 'PlasmaRifle') { let cv = CVar.GetCVar("vacuum_replace_plasmarifle", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortablePlasmaRifle'; } }
        else if (e.Replacee == 'BFG9000') { let cv = CVar.GetCVar("vacuum_replace_bfg9000", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableBFG9000'; } }

		// DOOM II
		
		else if (e.Replacee == 'SuperShotgun') { let cv = CVar.GetCVar("vacuum_replace_supershotgun", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableSuperShotgun'; } }
        else if (e.Replacee == 'Megasphere') { let cv = CVar.GetCVar("vacuum_replace_megasphere", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableMegasphere'; } }
		
		// HERETIC
		
        else if (e.Replacee == 'CrystalVial') { let cv = CVar.GetCVar("vacuum_replace_crystalvial", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableCrystalVial'; } }
        else if (e.Replacee == 'SilverShield') { let cv = CVar.GetCVar("vacuum_replace_silvershield", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableSilverShield'; } }
        else if (e.Replacee == 'EnchantedShield') { let cv = CVar.GetCVar("vacuum_replace_enchantedshield", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableEnchantedShield'; } }
        else if (e.Replacee == 'SuperMap') { let cv = CVar.GetCVar("vacuum_replace_mapscroll", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableMapScroll'; } }
        else if (e.Replacee == 'BagOfHolding') { let cv = CVar.GetCVar("vacuum_replace_bagofholding", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableBagOfHolding'; } }
		
        else if (e.Replacee == 'GoldWandAmmo') { let cv = CVar.GetCVar("vacuum_replace_wandammo", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableWandAmmo'; } }
        else if (e.Replacee == 'GoldWandHefty') { let cv = CVar.GetCVar("vacuum_replace_wandhefty", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableWandHefty'; } }
        else if (e.Replacee == 'CrossbowAmmo') { let cv = CVar.GetCVar("vacuum_replace_crossbowammo", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableCrossbowAmmo'; } }
        else if (e.Replacee == 'CrossbowHefty') { let cv = CVar.GetCVar("vacuum_replace_crossbowhefty", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableCrossbowHefty'; } }
        else if (e.Replacee == 'MaceAmmo') { let cv = CVar.GetCVar("vacuum_replace_maceammo", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableMaceAmmo'; } }
        else if (e.Replacee == 'MaceHefty') { let cv = CVar.GetCVar("vacuum_replace_macehefty", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableMaceHefty'; } }
        else if (e.Replacee == 'BlasterAmmo') { let cv = CVar.GetCVar("vacuum_replace_blasterammo", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableBlasterAmmo'; } }
        else if (e.Replacee == 'BlasterHefty') { let cv = CVar.GetCVar("vacuum_replace_blasterhefty", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableBlasterHefty'; } }
        else if (e.Replacee == 'SkullRodAmmo') { let cv = CVar.GetCVar("vacuum_replace_skullrodammo", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableSkullRodAmmo'; } }
        else if (e.Replacee == 'SkullRodHefty') { let cv = CVar.GetCVar("vacuum_replace_skullrodhefty", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableSkullRodHefty'; } }
        else if (e.Replacee == 'PhoenixRodAmmo') { let cv = CVar.GetCVar("vacuum_replace_phoenixrodammo", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortablePhoenixRodAmmo'; } }
        else if (e.Replacee == 'PhoenixRodHefty') { let cv = CVar.GetCVar("vacuum_replace_phoenixrodhefty", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortablePhoenixRodHefty'; } }
		
        else if (e.Replacee == 'Gauntlets') { let cv = CVar.GetCVar("vacuum_replace_gauntlets", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableGauntlets'; } }
        else if (e.Replacee == 'GoldWand') { let cv = CVar.GetCVar("vacuum_replace_goldwand", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableGoldWand'; } }
        else if (e.Replacee == 'Crossbow') { let cv = CVar.GetCVar("vacuum_replace_crossbow", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableCrossbow'; } }
        else if (e.Replacee == 'Mace') { let cv = CVar.GetCVar("vacuum_replace_mace", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableMace'; } }
        else if (e.Replacee == 'Blaster') { let cv = CVar.GetCVar("vacuum_replace_blaster", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableBlaster'; } }
        else if (e.Replacee == 'SkullRod') { let cv = CVar.GetCVar("vacuum_replace_skullrod", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableSkullRod'; } }
        else if (e.Replacee == 'PhoenixRod') { let cv = CVar.GetCVar("vacuum_replace_phoenixrod", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortablePhoenixRod'; } }

		
		// HEXEN
		
        else if (e.Replacee == 'MeshArmor') { let cv = CVar.GetCVar("vacuum_replace_mesharmor", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableMeshArmor'; } }
        else if (e.Replacee == 'FalconShield') { let cv = CVar.GetCVar("vacuum_replace_falconshield", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableFalconShield'; } }
        else if (e.Replacee == 'PlatinumHelm') { let cv = CVar.GetCVar("vacuum_replace_platinumhelm", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortablePlatinumHelm'; } }
        else if (e.Replacee == 'AmuletOfWarding') { let cv = CVar.GetCVar("vacuum_replace_amuletwarding", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableAmuletOfWarding'; } }
		
        else if (e.Replacee == 'Mana1') { let cv = CVar.GetCVar("vacuum_replace_mana1", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableMana1'; } }
        else if (e.Replacee == 'Mana2') { let cv = CVar.GetCVar("vacuum_replace_mana2", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableMana2'; } }
        else if (e.Replacee == 'Mana3') { let cv = CVar.GetCVar("vacuum_replace_mana3", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableMana3'; } }
		
        else if (e.Replacee == 'FWeapAxe') { let cv = CVar.GetCVar("vacuum_replace_fweapaxe", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableFWeapAxe'; } }
        else if (e.Replacee == 'FWeapHammer') { let cv = CVar.GetCVar("vacuum_replace_fweaphammer", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableFWeapHammer'; } }
        else if (e.Replacee == 'CWeapStaff') { let cv = CVar.GetCVar("vacuum_replace_cweapstaff", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableCWeapStaff'; } }
        else if (e.Replacee == 'CWeapFlame') { let cv = CVar.GetCVar("vacuum_replace_cweapflame", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableCWeapFlame'; } }
        else if (e.Replacee == 'MWeapFrost') { let cv = CVar.GetCVar("vacuum_replace_mweapfrost", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableMWeapFrost'; } }
        else if (e.Replacee == 'MWeapLightning') { let cv = CVar.GetCVar("vacuum_replace_mweaplightning", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableMWeapLightning'; } }

		
		// STRIFE

        else if (e.Replacee == 'ElectricBolts') { let cv = CVar.GetCVar("vacuum_replace_electricbolts", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableElectricBolts'; } }
        else if (e.Replacee == 'PoisonBolts') { let cv = CVar.GetCVar("vacuum_replace_poisonbolts", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortablePoisonBolts'; } }
        else if (e.Replacee == 'ClipOfBullets') { let cv = CVar.GetCVar("vacuum_replace_clipofbullets", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableClipOfBullets'; } }
        else if (e.Replacee == 'BoxOfBullets') { let cv = CVar.GetCVar("vacuum_replace_boxofbullets", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableBoxOfBullets'; } }
        else if (e.Replacee == 'MiniMissiles') { let cv = CVar.GetCVar("vacuum_replace_minimissiles", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableMiniMissiles'; } }
        else if (e.Replacee == 'CrateOfMissiles') { let cv = CVar.GetCVar("vacuum_replace_crateofmissiles", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableCrateOfMissiles'; } }
        else if (e.Replacee == 'HEGrenadeRounds') { let cv = CVar.GetCVar("vacuum_replace_hegrenades", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableHEGrenadeRounds'; } }
        else if (e.Replacee == 'PhosphorusGrenadeRounds') { let cv = CVar.GetCVar("vacuum_replace_phosphorusgrenades", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortablePhosphorusGrenadeRounds'; } }
        else if (e.Replacee == 'EnergyPod') { let cv = CVar.GetCVar("vacuum_replace_energypod", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableEnergyPod'; } }
        else if (e.Replacee == 'EnergyPack') { let cv = CVar.GetCVar("vacuum_replace_energypack", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableEnergyPack'; } }
		
        else if (e.Replacee == 'StrifeCrossbow') { let cv = CVar.GetCVar("vacuum_replace_strifecrossbow", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableStrifeCrossbow'; } }
        else if (e.Replacee == 'StrifeCrossbow2') { let cv = CVar.GetCVar("vacuum_replace_strifecrossbow2", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableStrifeCrossbow2'; } }
        else if (e.Replacee == 'AssaultGun') { let cv = CVar.GetCVar("vacuum_replace_assaultgun", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableAssaultGun'; } }
        else if (e.Replacee == 'FlameThrower') { let cv = CVar.GetCVar("vacuum_replace_flamethrower", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableFlameThrower'; } }
        else if (e.Replacee == 'MiniMissileLauncher') { let cv = CVar.GetCVar("vacuum_replace_minimissilelauncher", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableMiniMissileLauncher'; } }
        else if (e.Replacee == 'StrifeGrenadeLauncher') { let cv = CVar.GetCVar("vacuum_replace_strifegrenadelauncher", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableStrifeGrenadeLauncher'; } }
        else if (e.Replacee == 'StrifeGrenadeLauncher2') { let cv = CVar.GetCVar("vacuum_replace_strifegrenadelauncher2", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableStrifeGrenadeLauncher2'; } }
        else if (e.Replacee == 'Mauler') { let cv = CVar.GetCVar("vacuum_replace_mauler", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableMauler'; } }
		
        else if (e.Replacee == 'AmmoSatchel') { let cv = CVar.GetCVar("vacuum_replace_ammosatchel", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableAmmoSatchel'; } }
        else if (e.Replacee == 'StrifeMap') { let cv = CVar.GetCVar("vacuum_replace_strifemap", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableStrifeMap'; } }
		
        else if (e.Replacee == 'LeatherArmor') { let cv = CVar.GetCVar("vacuum_replace_leatherarmor", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableLeatherArmor'; } }
        else if (e.Replacee == 'MetalArmor') { let cv = CVar.GetCVar("vacuum_replace_metalarmor", players[consoleplayer]); if (cv && cv.GetBool()) { e.Replacement = 'PortableMetalArmor'; } }
    }
}

// ==========================================
// MADE BY FORRIXXX
// ==========================================