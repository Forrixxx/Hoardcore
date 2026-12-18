// ==========================================
// MADE BY FORRIXXX
// ==========================================

// HEXEN

class PortableMana1 : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up blue mana.";
        Inventory.Icon "MAN1A0";
        Tag "Blue Mana";
		+FLOATBOB
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "Mana1";
        amountToGive = 15;
    }
	
    States
    {
    Spawn:
        MAN1 ABCDEFGH 4 Bright;
        Loop;
    }
}

class PortableMana2 : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up green mana.";
        Inventory.Icon "MAN2A0";
        Tag "Green Mana";
		+FLOATBOB
    }
	
    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "Mana2";
        amountToGive = 15;
    }
	
    States
    {
    Spawn:
        MAN2 ABCDEFGH 4 Bright;
        Loop;
    }
}

class PortableMana3 : Inventory
{
    Default
    {
		Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up combined mana.";
        Inventory.Icon "MAN3A0";
        Tag "Combined Mana";
		+INVENTORY.INVBAR;
		+FLOATBOB
    }
	
    override bool Use(bool pickup)
    {
        let mana1Item = Ammo(Owner.FindInventory("Mana1"));
        let mana2Item = Ammo(Owner.FindInventory("Mana2"));

        bool canGiveMana1 = (!mana1Item || mana1Item.Amount < mana1Item.MaxAmount);
        bool canGiveMana2 = (!mana2Item || mana2Item.Amount < mana2Item.MaxAmount);

        if (!canGiveMana1 && !canGiveMana2)
        {
            return false;
        }

        if (canGiveMana1)
        {
            Owner.GiveInventory("Mana1", 20);
        }

        if (canGiveMana2)
        {
            Owner.GiveInventory("Mana2", 20);
        }

        return true; 
    }
	
    States
    {
    Spawn:
        MAN3 ABCDEFGH 4 Bright;
        Loop;
    }
}

class PortableMeshArmor : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up mesh armor.";
        Inventory.Icon "AR_1A0";
        Tag "Mesh Armor";
		+INVENTORY.INVBAR;
    }
	
	override bool Use(bool pickup)
    {
		
		if (owner is "FighterPlayer")
		{
			let hexenArmor = HexenArmor(owner.FindInventory("HexenArmor"));
			
			if (!hexenArmor || hexenArmor.Slots[0] < 5)
			{
				owner.GiveInventory("MeshArmor", 5);
				return true;
			}
		}
		
		if (owner is "ClericPlayer")
		{
			let hexenArmor = HexenArmor(owner.FindInventory("HexenArmor"));
			
			if (!hexenArmor || hexenArmor.Slots[0] < 2)
			{
				owner.GiveInventory("MeshArmor", 2);
				return true;
			}
		}
		
		if (owner is "MagePlayer")
		{
			let hexenArmor = HexenArmor(owner.FindInventory("HexenArmor"));
			
			if (!hexenArmor || hexenArmor.Slots[0] < 1)
			{
				owner.GiveInventory("MeshArmor", 1);
				return true;
			}
		}		
		
        return false;
    }
	
    States
    {
    Spawn:
        AR_1 A -1;
        Stop;
    }
}

class PortableFalconShield: Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a falcon shield.";
        Inventory.Icon "AR_2A0";
        Tag "Falcon Shield";
		+INVENTORY.INVBAR;
    }
	
	override bool Use(bool pickup)
    {
		
		if (owner is "FighterPlayer")
		{
			let hexenArmor = HexenArmor(owner.FindInventory("HexenArmor"));
			
			if (!hexenArmor || hexenArmor.Slots[1] < 4)
			{
				owner.GiveInventory("FalconShield", 4);
				return true;
			}
		}
		
		if (owner is "ClericPlayer")
		{
			let hexenArmor = HexenArmor(owner.FindInventory("HexenArmor"));
			
			if (!hexenArmor || hexenArmor.Slots[1] < 5)
			{
				owner.GiveInventory("FalconShield", 5);
				return true;
			}
		}
		
		if (owner is "MagePlayer")
		{
			let hexenArmor = HexenArmor(owner.FindInventory("HexenArmor"));
			
			if (!hexenArmor || hexenArmor.Slots[1] < 2)
			{
				owner.GiveInventory("FalconShield", 2);
				return true;
			}
		}		
		
        return false;
    }
	
    States
    {
    Spawn:
        AR_2 A -1;
        Stop;
    }
}

class PortablePlatinumHelm: Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a platinum helm.";
        Inventory.Icon "AR_3A0";
        Tag "Platinum Helm";
		+INVENTORY.INVBAR;
    }
	
	override bool Use(bool pickup)
    {
		
		if (owner is "FighterPlayer")
		{
			let hexenArmor = HexenArmor(owner.FindInventory("HexenArmor"));
			
			if (!hexenArmor || hexenArmor.Slots[2] < 3)
			{
				owner.GiveInventory("PlatinumHelm", 3);
				return true;
			}
		}
		
		if (owner is "ClericPlayer")
		{
			let hexenArmor = HexenArmor(owner.FindInventory("HexenArmor"));
			
			if (!hexenArmor || hexenArmor.Slots[2] < 1)
			{
				owner.GiveInventory("PlatinumHelm", 1);
				return true;
			}
		}
		
		if (owner is "MagePlayer")
		{
			let hexenArmor = HexenArmor(owner.FindInventory("HexenArmor"));
			
			if (!hexenArmor || hexenArmor.Slots[2] < 2)
			{
				owner.GiveInventory("PlatinumHelm", 2);
				return true;
			}
		}		
		
        return false;
    }
	
    States
    {
    Spawn:
        AR_3 A -1;
        Stop;
    }
}

class PortableAmuletOfWarding : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up an amulet of warding.";
        Inventory.Icon "AR_4A0";
        Tag "Amulet of Warding";
		+INVENTORY.INVBAR;
    }
	
	override bool Use(bool pickup)
    {
		
		if (owner is "FighterPlayer")
		{
			let hexenArmor = HexenArmor(owner.FindInventory("HexenArmor"));
			
			if (!hexenArmor || hexenArmor.Slots[3] < 1)
			{
				owner.GiveInventory("AmuletOfWarding", 1);
				return true;
			}
		}
		
		if (owner is "ClericPlayer")
		{
			let hexenArmor = HexenArmor(owner.FindInventory("HexenArmor"));
			
			if (!hexenArmor || hexenArmor.Slots[3] < 4)
			{
				owner.GiveInventory("AmuletOfWarding", 4);
				return true;
			}
		}
		
		if (owner is "MagePlayer")
		{
			let hexenArmor = HexenArmor(owner.FindInventory("HexenArmor"));
			
			if (!hexenArmor || hexenArmor.Slots[3] < 2)
			{
				owner.GiveInventory("AmuletOfWarding", 2);
				return true;
			}
		}		
		
        return false;
    }
	
    States
    {
    Spawn:
        AR_4 A -1;
        Stop;
    }
}

class PortableFWeapAxe : BasePortableWeapon
{
	Default
	{
		Inventory.PickupMessage "You got Timon's Axe!";
		Inventory.Icon "WFAXA0";
		Tag "Timon's Axe";
	}
	
	override void BeginPlay()
	{
		Super.BeginPlay();
		weaponType = "FWeapAxe";
		ammoType = "Mana1";
        amountToGive = 25;
	}
	
	States
	{
		Spawn:
		WFAX A -1;
		Stop;
	}
}

class PortableFWeapHammer : BasePortableWeapon
{
	Default
	{
		Inventory.PickupMessage "You got the Hammer of Retribution!";
		Inventory.Icon "WFHMA0";
		Tag "Hammer of Retribution";
	}
	
	override void BeginPlay()
	{
		Super.BeginPlay();
		weaponType = "FWeapHammer";
		ammoType = "Mana2";
        amountToGive = 25;
	}
	
	States
	{
		Spawn:
		WFHM A -1;
		Stop;
	}
}

class PortableCWeapStaff : BasePortableWeapon
{
	Default
	{
		Inventory.PickupMessage "You got the Serpent Staff!";
		Inventory.Icon "WCSSA0";
		Tag "Serpent Staff";
	}
	
	override void BeginPlay()
	{
		Super.BeginPlay();
		weaponType = "CWeapStaff";
		ammoType = "Mana1";
        amountToGive = 25;
	}
	
	States
	{
		Spawn:
		WCSS A -1;
		Stop;
	}
}

class PortableCWeapFlame : BasePortableWeapon
{
	Default
	{
		Inventory.PickupMessage "You got the Firestorm!";
		Inventory.Icon "WCFMA0";
		Tag "Firestorm";
	}
	
	override void BeginPlay()
	{
		Super.BeginPlay();
		weaponType = "CWeapFlame";
		ammoType = "Mana2";
        amountToGive = 25;
	}
	
	States
	{
		Spawn:
		WCFM ABCDEFGH 4 Bright;
		Loop;
	}
}

class PortableMWeapFrost : BasePortableWeapon
{
	Default
	{
		Inventory.PickupMessage "You got frost shards!";
		Inventory.Icon "WMCSA0";
		Tag "Frost Shardsf";
	}
	
	override void BeginPlay()
	{
		Super.BeginPlay();
		weaponType = "MWeapFrost";
		ammoType = "Mana1";
        amountToGive = 25;
	}
	
	States
	{
		Spawn:
		WMCS ABC 8 Bright;
		Loop;
	}
}

class PortableMWeapLightning : BasePortableWeapon
{
	Default
	{
		Inventory.PickupMessage "You got the Arc of Death!";
		Inventory.Icon "WMLGC0";
		Tag "Arc of Death";
	}
	
	override void BeginPlay()
	{
		Super.BeginPlay();
		weaponType = "MWeapLightning";
		ammoType = "Mana2";
        amountToGive = 25;
	}
	
	States
	{
		Spawn:
		WMLG ABCDEFGH 4 Bright;
		Loop;
	}
}

// ==========================================
// MADE BY FORRIXXX
// ==========================================