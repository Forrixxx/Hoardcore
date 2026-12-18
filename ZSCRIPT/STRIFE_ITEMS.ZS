// ==========================================
// MADE BY FORRIXXX
// ==========================================

// STRIFE

class PortableElectricBolts : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up electric bolts.";
        Inventory.Icon "XQRLA0";
        Tag "Electric Bolts";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "ElectricBolts";
        amountToGive = 10;
    }

    States
    {
    Spawn:
        XQRL A -1;
        Stop;
    }
}

class PortablePoisonBolts : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up poison bolts.";
        Inventory.Icon "PQRLA0";
        Tag "Poison Bolts";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "PoisonBolts";
        amountToGive = 10;
    }

    States
    {
    Spawn:
        PQRL A -1;
        Stop;
    }
}

class PortableClipOfBullets : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up a clip of bullets.";
        Inventory.Icon "BLITA0";
        Tag "Clip of Bullets";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "ClipOfBullets";
        amountToGive = 10;
    }
	
    States
	{
		Spawn:
			BLIT A -1;
			Stop;
	}
}

class PortableBoxOfBullets : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up a box of bullets.";
        Inventory.Icon "BBOXA0";
        Tag "Box of Bullets";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "ClipOfBullets";
        amountToGive = 50;
    }
	
    States
	{
		Spawn:
			BBOX A -1;
			Stop;
	}
}

class PortableMiniMissiles : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up mini-missiles.";
        Inventory.Icon "MSSLA0";
        Tag "Mini-Missiles";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "MiniMissiles";
        amountToGive = 4;
    }
	
    States
	{ 
		Spawn:
			MSSL A -1;
			Stop; 
	}
}

class PortableCrateOfMissiles : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up a crate of missiles.";
        Inventory.Icon "ROKTA0";
        Tag "Crate of Missiles";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "MiniMissiles";
        amountToGive = 20;
    }
	
    States
	{ 
		Spawn:
			ROKT A -1;
			Stop; 
	}
}

class PortableHEGrenadeRounds : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up high explosive grenades.";
        Inventory.Icon "GRN1A0";
        Tag "HE-Grenades Rounds";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "HEGrenadeRounds";
        amountToGive = 4;
    }

    States
    {
    Spawn:
        GRN1 A -1;
        Stop;
    }
}

class PortablePhosphorusGrenadeRounds : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up phosphorus-grenade rounds.";
        Inventory.Icon "GRN2A0";
        Tag "Phosphorus-Grenade Rounds";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "PhosphorusGrenadeRounds";
        amountToGive = 4;
    }

    States
    {
		Spawn:
			GRN2 A -1;
			Stop;
    }
}

class PortableEnergyPod : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up an energy pod.";
        Inventory.Icon "BRY1A0";
        Tag "Energy Pod";
    }
    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "EnergyPod";
        amountToGive = 20;
    }
    States
	{ 
		Spawn:
			BRY1 A -1;
			Stop; 
	}
}

class PortableEnergyPack : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up an energy pack.";
        Inventory.Icon "CPACA0";
        Tag "Energy Pack";
    }
    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "EnergyPod";
        amountToGive = 100;
    }
    States
	{ 
		Spawn:
			CPAC A -1;
			Stop; 
	}
}

class PortableStrifeCrossbow : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got a crossbow!";
        Inventory.Icon "CBOWA0";
        Tag "Crossbow";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "StrifeCrossbow";
        ammoType = "ElectricBolts"; 
        amountToGive = 8;
    }
	
    States 
	{ 
		Spawn:
			CBOW A -1;
			Stop;
	}
}

class PortableStrifeCrossbow2 : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got a poison crossbow!";
        Inventory.Icon "CBOWA0";
        Tag "Crossbow";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "StrifeCrossbow2";
        ammoType = "PoisonBolts"; 
        amountToGive = 8;
    }
	
    States 
	{ 
		Spawn:
			CBOW A -1;
			Stop;
	}
}

class PortableAssaultGun : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got an assault gun!";
        Inventory.Icon "RIFLA0";
        Tag "Assault Gun";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "AssaultGun";
        ammoType = "ClipOfBullets";
        amountToGive = 20;
    }
	
    States
	{
		Spawn:
			RIFL A -1;
			Stop;
	}
}

class PortableMiniMissileLauncher : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got a mini-missile launcher!";
        Inventory.Icon "MMSLA0";
        Tag "Mini-Missile Launcher";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "MiniMissileLauncher";
        ammoType = "MiniMissiles";
        amountToGive = 8;
    }
	
    States
	{
		Spawn:
			MMSL A -1;
			Stop; 
	}
}

class PortableStrifeGrenadeLauncher : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got a grenade launcher!";
        Inventory.Icon "GRNDA0";
        Tag "Grenade Launcher";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "StrifeGrenadeLauncher";
        ammoType = "HEGrenadeRounds"; 
        amountToGive = 12;
    }
	
    States
	{
		Spawn:
		GRND A -1;
		Stop; 
	}
}

class PortableStrifeGrenadeLauncher2 : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got a grenade launcher!";
        Inventory.Icon "GRNDA0";
        Tag "Grenade Launcher";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "StrifeGrenadeLauncher2";
        ammoType = "PhosphorusGrenadeRounds"; 
        amountToGive = 12;
    }
	
    States
	{
		Spawn:
		GRND A -1;
		Stop; 
	}
}

class PortableFlameThrower : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got a flame thrower!";
        Inventory.Icon "FLAMA0";
        Tag "Flame Thrower";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "FlameThrower";
        ammoType = "EnergyPod";
        amountToGive = 40;
    }
	
    States
	{ 
		Spawn:
			FLAM A -1;
			Stop;
	}
}

class PortableMauler : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got a mauler!";
        Inventory.Icon "TRPDA0";
        Tag "Mauler";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "Mauler";
        ammoType = "EnergyPod";
        amountToGive = 30;
    }
	
    States
	{ 
		Spawn:
			TRPD A -1;
			Stop; 
	}
}

class PortableAmmoSatchel : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up an ammo satchel!";
        Inventory.Icon "BKPKA0"; 
        Tag "Ammo Satchel";
        +INVENTORY.INVBAR;
    }

    override bool Use(bool pickup)
    {
        Owner.GiveInventory("AmmoSatchel", 1);
        return true;
    }

    States
    {
    Spawn:
        BKPK A -1;
        Stop;
    }
}

class PortableStrifeMap : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a map.";
        Inventory.Icon "SMAPA0"; 
        Tag "Map";
        +INVENTORY.INVBAR;
        +COUNTITEM;
    }

    override bool Use(bool pickup)
    {
        if (!Owner.FindInventory("StrifeMap"))
        {
            Owner.GiveInventory("StrifeMap", 1);
            return true;
        }
        return false;
    }

    States
    {
    Spawn:
        SMAP A -1;
        Stop;
    }
}

class PortableLeatherArmor : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up the leather armor.";
        Inventory.Icon "ARM4A0"; 
        Tag "Leather Armor";
        +INVENTORY.INVBAR;
    }

    override bool Use(bool pickup)
    {
        let currentArmor = BasicArmor(Owner.FindInventory("BasicArmor"));
        if (!currentArmor || currentArmor.Amount < 100)
        {
            Owner.GiveInventory("LeatherArmor", 1);
            return true;
        }
        return false;
    }

    States
    {
    Spawn:
        ARM4 A -1;
        Stop;
    }
}

class PortableMetalArmor : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up the metal armor!";
        Inventory.Icon "ARM3A0"; 
        Tag "Metal Armor";
        +INVENTORY.INVBAR;
    }

    override bool Use(bool pickup)
    {
        let currentArmor = BasicArmor(Owner.FindInventory("BasicArmor"));
        if (!currentArmor || currentArmor.Amount < 200 || currentArmor.SavePercent < 0.5)
        {
            Owner.GiveInventory("MetalArmor", 1);
            return true;
        }
        return false;
    }

    States
    {
    Spawn:
        ARM3 A -1;
        Stop;
    }
}

// FINELY, I MADE IT...

// ==========================================
// MADE BY FORRIXXX
// ==========================================