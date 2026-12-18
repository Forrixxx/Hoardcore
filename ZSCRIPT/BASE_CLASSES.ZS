// ==========================================
// MADE BY FORRIXXX
// ==========================================

// COMMON
class BasePortableAmmo : Inventory abstract
{
    string ammoType;
    int amountToGive;

    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        +INVENTORY.INVBAR;
    }

    override bool Use(bool pickup)
    {
        let ammoItem = Ammo(Owner.FindInventory(ammoType));
        if (!ammoItem || ammoItem.Amount < ammoItem.MaxAmount)
        {
            Owner.GiveInventory(ammoType, amountToGive);
            return true;
        }
        return false;
    }
}

class BasePortableWeapon : Inventory abstract
{
    string weaponType;
	string ammoType;
    int amountToGive;

    Default
    {
        Inventory.MaxAmount 99;
        Inventory.InterHubAmount 99;
        +INVENTORY.INVBAR;
    }

    override bool Use(bool pickup)
    {
        if (!Owner.FindInventory(weaponType))
        {
            Owner.GiveInventory(weaponType, 1);
            let wpn = Weapon(Owner.FindInventory(weaponType));
            if (wpn && Owner.player) 
            { 
                Owner.player.PendingWeapon = wpn; 
            }
            return true;
        }

        let ammoItem = Ammo(Owner.FindInventory(ammoType));
        if (!ammoItem || ammoItem.Amount < ammoItem.MaxAmount)
        {
            Owner.GiveInventory(ammoType, amountToGive);
            return true;
        }
        return false;
    }
}

class PowerupGiverFactory : PowerupGiver
{
    Default
    {
        +INVENTORY.AUTOACTIVATE;
    }
}
