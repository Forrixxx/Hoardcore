// ==========================================
// MADE BY FORRIXXX
// ==========================================

// DOOM II

class PortableMegasphere : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a megasphere!";
        Inventory.Icon "MEGAA0";
        Tag "Megasphere";
        +INVENTORY.INVBAR;
        +COUNTITEM;
    }

    override bool Use(bool pickup)
    {
        let currentArmor = BasicArmor(Owner.FindInventory("BasicArmor"));
        bool healthUsed = Owner.Health < 200;
        bool armorUsed = !currentArmor || currentArmor.Amount < 200 || currentArmor.SavePercent < 0.5;

        if (healthUsed || armorUsed)
        {
            Owner.GiveBody(200, 200);
            Owner.GiveInventory("BlueArmor", 1);
            let bArmor = BasicArmor(Owner.FindInventory("BasicArmor"));
            if (bArmor) 
            { 
                bArmor.Amount = 200; 
            }
            return true;
        }
        return false;
    }

    States
    {
    Spawn:
        MEGA ABCD 6 Bright;
        Loop;
    }
}

class PortableSuperShotgun : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got a super shotgun!";
        Inventory.Icon "SGN2A0";
        Tag "Super Shotgun";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "SuperShotgun";
		ammoType = "Shell";
        amountToGive = 8;
    }

    States
    {
    Spawn:
        SGN2 A -1;
        Stop;
    }
}

// ==========================================
// MADE BY FORRIXXX
// ==========================================