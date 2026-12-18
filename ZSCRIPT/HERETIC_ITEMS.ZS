// ==========================================
// MADE BY FORRIXXX
// ==========================================

// HERETIC

class PortableCrystalVial : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a crystal vial.";
        Inventory.Icon "PTN1A0";
        Tag "Crystal Vial";
        +INVENTORY.INVBAR;
		+FLOATBOB;
    }
	
    override bool Use(bool pickup)
    {
        if (Owner.Health < Owner.GetMaxHealth())
        {
            Owner.GiveBody(10);
            return true;
        }
        return false;
    }
	
    States
    {
    Spawn:
		PTN1 A -1;
		Stop;
    }
}

class PortableSilverShield : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a silver shield.";
        Inventory.Icon "SHLDA0";
        Tag "Silver Shield";
        +INVENTORY.INVBAR;
		+FLOATBOB;
    }
	
	override bool Use(bool pickup)
    {
        let currentArmor = BasicArmor(Owner.FindInventory("BasicArmor"));
        if (!currentArmor || currentArmor.Amount < 100)
        {
            Owner.GiveInventory("SilverShield", 1);
            return true;
        }
        return false;
    }
	
    States
    {
    Spawn:
        SHLD A -1 Bright;
        Stop;
    }
}

class PortableEnchantedShield : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up an enchanted shield.";
        Inventory.Icon "SHD2A0";
        Tag "Enchanted Shield";
        +INVENTORY.INVBAR;
		+FLOATBOB;
    }
	
	override bool Use(bool pickup)
    {
        let currentArmor = BasicArmor(Owner.FindInventory("BasicArmor"));
        if (!currentArmor || currentArmor.Amount < 200 || currentArmor.SavePercent < 0.5)
        {
            Owner.GiveInventory("EnchantedShield", 1);
            return true;
        }
        return false;
    }
	
    States
    {
    Spawn:
        SHD2 A -1 Bright;
        Stop;
    }
}

class PortableMapScroll : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a map scroll.";
        Inventory.Icon "SPMPA0";
        Tag "Map Scroll";
        +INVENTORY.INVBAR;
        +COUNTITEM;
		+FLOATBOB
    }

    override bool Use(bool pickup)
    {
        if (!Owner.FindInventory("SuperMap"))
        {
            Owner.GiveInventory("SuperMap", 1);
            return true;
        }
        return false;
    }

    States
    {
    Spawn:
        SPMP A -1;
        Stop;
    }
}

class PortableBagOfHolding : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a bag of holding!";
        Inventory.Icon "BAGHA0";
        Tag "Bag of Holding";
        +INVENTORY.INVBAR;
		+COUNTITEM;
		+FLOATBOB
    }

    override bool Use(bool pickup)
    {
        Owner.GiveInventory("BagOfHolding", 1);
        return true;
    }

    States
    {
    Spawn:
        BAGH A -1;
        Stop;
    }
}

class PortableWandAmmo : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up a wand crystals.";
        Inventory.Icon "AMG1A0";
        Tag "Wand Crystals";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "GoldWandAmmo";
        amountToGive = 10;
    }
	
    States
    {
    Spawn:
        AMG1 A -1;
        Stop;
    }
}

class PortableWandHefty : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up a geode of wand crystals.";
        Inventory.Icon "AMG2A0";
        Tag "Geode of Crystals";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "GoldWandAmmo";
        amountToGive = 50;
    }
	
    States
    {
    Spawn:
        AMG2 ABC 4;
        Loop;
    }
}

class PortableCrossbowAmmo : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up an ethereal arrows.";
        Inventory.Icon "AMC1A0";
        Tag "Ethereal Arrows";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "CrossbowAmmo";
        amountToGive = 5;
    }
	
    States
    {
    Spawn:
        AMC1 A -1;
        Stop;
    }
}

class PortableCrossbowHefty : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up a quiver of ethereal arrows.";
        Inventory.Icon "AMC2A0";
        Tag "Quiver of Arrows";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "CrossbowAmmo";
        amountToGive = 20;
    }
	
    States
    {
    Spawn:
        AMC2 ABC 5;
        Loop;
    }
}

class PortableMaceAmmo : BasePortableAmmo
{
	Default
	{
		Inventory.PickupMessage "Picked up a mace spheres.";
		Inventory.Icon "AMM1A0";
		Tag "Mace Spheres";
	}
	
	override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "MaceAmmo";
        amountToGive = 20;
    }
	
	States
	{
	Spawn:
		AMM1 A -1;
		Stop;
	}
}

class PortableMaceHefty : BasePortableAmmo
{
	Default
	{
		Inventory.PickupMessage "Picked up a pile of mace spheres.";
		Inventory.Icon "AMM2A0";
		Tag "Pile of Mace Spheres";
	}
	
	override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "MaceAmmo";
        amountToGive = 100;
    }
	
	States
	{
	Spawn:
		AMM2 A -1;
		Stop;
	}
}

class PortableBlasterAmmo : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up a claw orbs.";
        Inventory.Icon "AMB1A0";
        Tag "Claw Orbs";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "BlasterAmmo";
        amountToGive = 10;
    }
	
    States
    {
    Spawn:
        AMB1 ABC 4;
        Loop;
    }
}

class PortableBlasterHefty : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up an energy orbs.";
        Inventory.Icon "AMB2A0";
        Tag "Energy Orbs";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "BlasterAmmo";
        amountToGive = 25;
    }
	
    States
    {
    Spawn:
        AMB2 ABC 4;
        Loop;
    }
}

class PortableSkullRodAmmo : BasePortableAmmo
{
	Default
	{
		Inventory.PickupMessage "Picked up a lesser runes.";
		Inventory.Icon "AMS1A0";
		Tag "Lesser Runes";
	}
	
	override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "SkullRodAmmo";
        amountToGive = 20;
    }
	
	States
	{
	Spawn:
		AMS1 AB 5;
		Loop;
	}
}

class PortableSkullRodHefty : BasePortableAmmo
{
	Default
	{
		Inventory.PickupMessage "Picked up a greater runes.";
		Inventory.Icon "AMS2A0";
		Tag "Greater Runes";
	}
	
	override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "SkullRodAmmo";
        amountToGive = 100;
    }
	
	States
	{
	Spawn:
		AMS2 AB 5;
		Loop;
	}
}

class PortablePhoenixRodAmmo : BasePortableAmmo
{
	Default
	{
		Inventory.PickupMessage "Picked up a flame orbs.";
		Inventory.Icon "AMP1A0";
		Tag "Flame Orbs";
	}
	
	override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "PhoenixRodAmmo";
        amountToGive = 1;
    }
	
	States
	{
	Spawn:
		AMP1 ABC 4;
		Loop;
	}
}

class PortablePhoenixRodHefty : BasePortableAmmo
{
	Default
	{
		Inventory.PickupMessage "Picked up an inferno orbs.";
		Inventory.Icon "AMP2A0";
		Tag "Inferno Orbs";
	}
	
	override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "PhoenixRodAmmo";
        amountToGive = 10;
    }
	
	States
	{
	Spawn:
		AMP2 ABC 4;
		Loop;
	}
}

class PortableGauntlets : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got the Gauntlets of the Necromancer!";
        Inventory.Icon "WGNTA0";
        Tag "Gauntlets of the Necromancer";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "Gauntlets";
    }
	
    States
    {
    Spawn:
        WGNT A -1;
        Stop;
    }
}

class PortableGoldWand : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got an elven wand!";
        Inventory.Icon "GWANA0";
        Tag "Elven Wand";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "GoldWand";
		ammoType = "GoldWandAmmo";
        amountToGive = 20;
    }
	
    States
    {
    Spawn:
        GWAN A -1;
        Stop;
    }
}

class PortableCrossbow : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got an ethereal crossbow!";
        Inventory.Icon "WBOWA0";
        Tag "Ethereal Crossbow";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "Crossbow";
		ammoType = "CrossbowAmmo";
        amountToGive = 10;
    }
	
    States
    {
    Spawn:
        WBOW A -1;
        Stop;
    }
}

class PortableMace : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got a firemace!";
        Inventory.Icon "WMCEA0";
        Tag "Firemace";
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "Mace";
		ammoType = "MaceAmmo";
        amountToGive = 50;
    }
	
    States
    {
    Spawn:
        WMCE A -1;
        Stop;
    }
}

class PortableBlaster : BasePortableWeapon
{
	Default
	{
		Inventory.PickupMessage "You got the Dragon Claw!";
		Inventory.Icon "WBLSA0";
		Tag "Dragon Claw";
	}
	
	override void BeginPlay()
	{
		Super.BeginPlay();
		weaponType = "Blaster";
		ammoType = "BlasterAmmo";
        amountToGive = 30;
	}
	
	States
	{
		Spawn:
		WBLS A -1;
		Stop;
	}
}

class PortableSkullRod : BasePortableWeapon
{
	Default
	{
		Inventory.PickupMessage "You got the Hellstaff!";
		Inventory.Icon "WSKLA0";
		Tag "Hellstaff";
	}
	
	override void BeginPlay()
	{
		Super.BeginPlay();
		weaponType = "SkullRod";
		ammoType = "SkullRodAmmo";
        amountToGive = 50;
	}
	
	States
	{
		Spawn:
		WSKL A -1;
		Stop;
	}
}

class PortablePhoenixRod : BasePortableWeapon
{
	Default
	{
		Inventory.PickupMessage "You got the Phoenix Rod!";
		Inventory.Icon "WPHXA0";
		Tag "Phoenix Rod";
	}
	
	override void BeginPlay()
	{
		Super.BeginPlay();
		weaponType = "PhoenixRod";
		ammoType = "PhoenixRodAmmo";
        amountToGive = 2;
	}
	
	States
	{
		Spawn:
		WPHX A -1;
		Stop;
	}
}

// ==========================================
// MADE BY FORRIXXX
// ==========================================