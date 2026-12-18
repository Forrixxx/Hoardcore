// ==========================================
// MADE BY FORRIXXX
// ==========================================

// ULTIMATE DOOM

class PortableMedikit : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a medikit.";
        Inventory.Icon "MEDIA0";
        Tag "Medikit";
        +INVENTORY.INVBAR;
    }

    override bool Use(bool pickup)
    {
        if (Owner.Health < Owner.GetMaxHealth())
        {
            Owner.GiveBody(25);
            return true;
        }
        return false;
    }

    States
    {
    Spawn:
        MEDI A -1;
        Stop;
    }
}

class PortableStimpack : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a stimpack.";
        Inventory.Icon "STIMA0";
        Tag "Stimpack";
        +INVENTORY.INVBAR;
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
        STIM A -1;
        Stop;
    }
}

class PortableSoulsphere : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a supercharge!";
        Inventory.Icon "SOULA0";
        Tag "Soulsphere";
        +INVENTORY.INVBAR;
        +COUNTITEM;
    }

    override bool Use(bool pickup)
    {
        if (Owner.Health < 200)
        {
            Owner.GiveBody(100, 200);
            return true;
        }
        return false;
    }

    States
    {
    Spawn:
        SOUL ABCDCB 6 Bright;
        Loop;
    }
}

class PortableGreenArmor : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up an armor.";
        Inventory.Icon "ARM1A0";
        Tag "Green Armor";
        +INVENTORY.INVBAR;
    }

    override bool Use(bool pickup)
    {
        let currentArmor = BasicArmor(Owner.FindInventory("BasicArmor"));
        if (!currentArmor || currentArmor.Amount < 100)
        {
            Owner.GiveInventory("GreenArmor", 1);
            return true;
        }
        return false;
    }

    States
    {
    Spawn:
        ARM1 A -1;
        Stop;
    }
}

class PortableBlueArmor : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a mega armor!";
        Inventory.Icon "ARM2A0";
        Tag "Blue Armor";
        +INVENTORY.INVBAR;
    }

    override bool Use(bool pickup)
    {
        let currentArmor = BasicArmor(Owner.FindInventory("BasicArmor"));
        if (!currentArmor || currentArmor.Amount < 200 || currentArmor.SavePercent < 0.5)
        {
            Owner.GiveInventory("BlueArmor", 1);
            return true;
        }
        return false;
    }

    States
    {
    Spawn:
        ARM2 A -1;
        Stop;
    }
}

class PortableInvulnerability : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up an invulnerability sphere!";
        Inventory.Icon "PINVA0";
        Tag "Invulnerability";
        +INVENTORY.INVBAR;
        +COUNTITEM;
    }

    override bool Use(bool pickup)
    {
        if (!Owner.FindInventory("PowerInvulnerable"))
        {
            Owner.GiveInventory("PowerupGiverFactory", 1);
            let giver = PowerupGiverFactory(Owner.FindInventory("PowerupGiverFactory"));
            if (giver)
            {
                giver.PowerupType = "PowerInvulnerable";
                giver.Use(false);
                Owner.RemoveInventory(giver);
            }
            return true;
        }
        return false;
    }

    States
    {
    Spawn:
        PINV ABCD 6 Bright;
        Loop;
    }
}

class PortableInvisibility : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a partial invisibility sphere!";
        Inventory.Icon "PINSA0";
        Tag "Invisibility";
        +INVENTORY.INVBAR;
        +COUNTITEM;
    }

    override bool Use(bool pickup)
    {
        if (!Owner.FindInventory("PowerInvisibility"))
        {
            Owner.GiveInventory("PowerupGiverFactory", 1);
            let giver = PowerupGiverFactory(Owner.FindInventory("PowerupGiverFactory"));
            if (giver)
            {
                giver.PowerupType = "PowerInvisibility";
                giver.Use(false);
                Owner.RemoveInventory(giver);
            }
            return true;
        }
        return false;
    }

    States
    {
    Spawn:
        PINS ABCD 6 Bright;
        Loop;
    }
}

class PortableBerserk : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a berserk pack!";
        Inventory.Icon "PSTRA0";
        Tag "Berserk";
        +INVENTORY.INVBAR;
        +COUNTITEM;
    }

    override bool Use(bool pickup)
    {
        Owner.GiveInventory("PowerupGiverFactory", 1);
        let giver = PowerupGiverFactory(Owner.FindInventory("PowerupGiverFactory"));
        if (giver)
        {
            giver.PowerupType = "PowerStrength";
            giver.Use(false);
            Owner.RemoveInventory(giver);
        }
        Owner.GiveBody(100, 100);
        return true;
    }

    States
    {
    Spawn:
        PSTR A -1;
        Stop;
    }
}

class PortableArmorBonus : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up an armor bonus.";
        Inventory.Icon "BON2A0";
        Tag "Armor Bonus";
        +INVENTORY.INVBAR;
    }

    override bool Use(bool pickup)
    {
        let currentArmor = BasicArmor(Owner.FindInventory("BasicArmor"));
        if (!currentArmor || currentArmor.Amount < 200)
        {
            Owner.GiveInventory("ArmorBonus", 1);
            return true;
        }
        return false;
    }

    States
    {
    Spawn:
        BON2 ABCDCB 6;
        Loop;
    }
}

class PortableHealthBonus : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a health bonus.";
        Inventory.Icon "BON1A0";
        Tag "Health Bonus";
        +INVENTORY.INVBAR;
    }

    override bool Use(bool pickup)
    {
        if (Owner.Health < 200)
        {
            Owner.GiveBody(1, 200);
            return true;
        }
        return false;
    }

    States
    {
    Spawn:
        BON1 ABCDCB 6;
        Loop;
    }
}

class PortableRadSuit : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a radiation shielding suit.";
        Inventory.Icon "SUITA0";
        Tag "Radiation Suit";
        +INVENTORY.INVBAR;
    }

    override bool Use(bool pickup)
    {
        if (!Owner.FindInventory("PowerIronFeet"))
        {
            Owner.GiveInventory("PowerupGiverFactory", 1);
            let giver = PowerupGiverFactory(Owner.FindInventory("PowerupGiverFactory"));
            if (giver)
            {
                giver.PowerupType = "PowerIronFeet";
                giver.Use(false);
                Owner.RemoveInventory(giver);
            }
            return true;
        }
        return false;
    }

    States
    {
    Spawn:
        SUIT A -1;
        Stop;
    }
}

class PortableComputerMap : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a computer area map.";
        Inventory.Icon "PMAPA0";
        Tag "Computer Area Map";
        +INVENTORY.INVBAR;
        +COUNTITEM;
    }

    override bool Use(bool pickup)
    {
        if (!Owner.FindInventory("Allmap"))
        {
            Owner.GiveInventory("Allmap", 1);
            return true;
        }
        return false;
    }

    States
    {
    Spawn:
        PMAP ABCDCB 6;
        Loop;
    }
}

class PortableLightAmp : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a light amplification visor.";
        Inventory.Icon "PVISA0";
        Tag "Light Amplification Visor";
        +INVENTORY.INVBAR;
    }

    override bool Use(bool pickup)
    {
        if (!Owner.FindInventory("PowerLightAmp"))
        {
            Owner.GiveInventory("PowerupGiverFactory", 1);
            let giver = PowerupGiverFactory(Owner.FindInventory("PowerupGiverFactory"));
            if (giver)
            {
                giver.PowerupType = "PowerLightAmp";
                giver.Use(false);
                Owner.RemoveInventory(giver);
            }
            return true;
        }
        return false;
    }

    States
    {
    Spawn:
        PVIS A 6 Bright;
        PVIS B 6;
        Loop;
    }
}

class PortableBackpack : Inventory
{
    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        Inventory.PickupMessage "Picked up a backpack full of ammo!";
        Inventory.Icon "BPAKA0";
        Tag "Backpack";
        +INVENTORY.INVBAR;
    }

    override bool Use(bool pickup)
    {
        Owner.GiveInventory("Backpack", 1);
        return true;
    }

    States
    {
    Spawn:
        BPAK A -1;
        Stop;
    }
}

class PortableClip : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up a clip.";
        Inventory.Icon "CLIPA0";
        Tag "Bullets";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "Clip";
        amountToGive = 10;
    }

    States
    {
    Spawn:
        CLIP A -1;
        Stop;
    }
}

class PortableClipBox : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up a box of bullets.";
        Inventory.Icon "AMMOA0";
        Tag "Box of Bullets";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "Clip";
        amountToGive = 50;
    }

    States
    {
    Spawn:
        AMMO A -1;
        Stop;
    }
}

class PortableShell : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up a shotgun shells.";
        Inventory.Icon "SHELA0";
        Tag "Shells";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "Shell";
        amountToGive = 4;
    }

    States
    {
    Spawn:
        SHEL A -1;
        Stop;
    }
}

class PortableShellBox : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up a box of shotgun shells.";
        Inventory.Icon "SBOXA0";
        Tag "Box of Shells";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "Shell";
        amountToGive = 20;
    }

    States
    {
    Spawn:
        SBOX A -1;
        Stop;
    }
}

class PortableRocket : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up a rocket.";
        Inventory.Icon "ROCKA0";
        Tag "Rocket";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "RocketAmmo";
        amountToGive = 1;
    }

    States
    {
    Spawn:
        ROCK A -1;
        Stop;
    }
}

class PortableRocketBox : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up a box of rockets.";
        Inventory.Icon "BROKA0";
        Tag "Box of Rockets";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "RocketAmmo";
        amountToGive = 5;
    }

    States
    {
    Spawn:
        BROK A -1;
        Stop;
    }
}

class PortableCell : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up an energy cell.";
        Inventory.Icon "CELLA0";
        Tag "Energy Cell";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "Cell";
        amountToGive = 20;
    }

    States
    {
    Spawn:
        CELL A -1;
        Stop;
    }
}

class PortableCellPack : BasePortableAmmo
{
    Default
    {
        Inventory.PickupMessage "Picked up an energy cell pack.";
        Inventory.Icon "CELPA0";
        Tag "Bulk Energy Cell";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        ammoType = "Cell";
        amountToGive = 100;
    }

    States
    {
    Spawn:
        CELP A -1;
        Stop;
    }
}

class PortableChainsaw : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got the chainsaw! Find some meat!";
        Inventory.Icon "CSAWA0";
        Tag "Chainsaw";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "Chainsaw";
    }

    States
    {
    Spawn:
        CSAW A -1;
        Stop;
    }
}

class PortablePistol : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got a pistol!";
        Inventory.Icon "PISTA0";
        Tag "Pistol";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "Pistol";
		ammoType = "Clip";
        amountToGive = 20;
    }

    States
    {
    Spawn:
        PIST A -1;
        Stop;
    }
}

class PortableShotgun : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got a shotgun!";
        Inventory.Icon "SHOTA0";
        Tag "Shotgun";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "Shotgun";
		ammoType = "Shell";
        amountToGive = 8;
    }

    States
    {
    Spawn:
        SHOT A -1;
        Stop;
    }
}

class PortableChaingun : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got a chaingun!";
        Inventory.Icon "MGUNA0";
        Tag "Chaingun";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "Chaingun";
		ammoType = "Clip";
        amountToGive = 20;
    }

    States
    {
    Spawn:
        MGUN A -1;
        Stop;
    }
}

class PortableRocketLauncher : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got a rocket launcher!";
        Inventory.Icon "LAUNA0";
        Tag "Rocket Launcher";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "RocketLauncher";
		ammoType = "RocketAmmo";
        amountToGive = 2;
    }

    States
    {
    Spawn:
        LAUN A -1;
        Stop;
    }
}

class PortablePlasmaRifle : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got the plasma rifle!";
        Inventory.Icon "PLASA0";
        Tag "Plasma Rifle";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "PlasmaRifle";
		ammoType = "Cell";
        amountToGive = 40;
    }

    States
    {
    Spawn:
        PLAS A -1;
        Stop;
    }
}

class PortableBFG9000 : BasePortableWeapon
{
    Default
    {
        Inventory.PickupMessage "You got the BFG9000! Oh, yes.";
        Inventory.Icon "BFUGA0";
        Tag "BFG9000";
    }

    override void BeginPlay()
    {
        Super.BeginPlay();
        weaponType = "BFG9000";
		ammoType = "Cell";
        amountToGive = 40;
    }

    States
    {
    Spawn:
        BFUG A -1;
        Stop;
    }
}

// ==========================================
// MADE BY FORRIXXX
// ==========================================