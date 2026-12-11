import { Inventory } from './inventory';
import { Slot } from './slot';

export type State = {
  leftInventory: Inventory;
  rightInventory: Inventory;
  /** MyCity: the clothes the player wears, one slot per category (ClothingSlots). */
  clothingInventory: Inventory;
  /** MyCity: the clothes the player owns and does not wear, bound to them (the « Vêtements » tab). */
  dressingInventory: Inventory;
  /** MyCity: the other side's clothes tab (a storage's, a trash's, a searched player's read-only). */
  rightClothesInventory: Inventory;
  itemAmount: number;
  shiftPressed: boolean;
  isBusy: boolean;
  additionalMetadata: Array<{ metadata: string; value: string }>;
  history?: {
    leftInventory: Inventory;
    rightInventory: Inventory;
    clothingInventory: Inventory;
    dressingInventory: Inventory;
    rightClothesInventory: Inventory;
  };
};
