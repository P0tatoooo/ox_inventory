import { Slot } from './slot';

export enum InventoryType {
  PLAYER = 'player',
  SHOP = 'shop',
  CONTAINER = 'container',
  CRAFTING = 'crafting',
  // MyCity: the clothes the player wears, in the slots around the character (ClothingSlots)
  CLOTHING = 'clothing',
  // MyCity: the clothes the player owns and does not wear, bound to them (the « Vêtements » tab, `dressing:<citizenid>`)
  DRESSING = 'dressing',
  // MyCity: the other side's clothes tab: a storage's or a trash's (`clothes:<its id>`), a searched player's (read-only)
  CLOTHES = 'clothes',
}

export type Inventory = {
  id: string;
  type: string;
  slots: number;
  items: Slot[];
  maxWeight?: number;
  label?: string;
  groups?: Record<string, number>;
  /** MyCity: with the player's inventory, the clothes they wear (server.lua openInventory). */
  clothing?: Inventory;
  /** MyCity: with the player's inventory, the clothes they own and do not wear (the « Vêtements » tab). */
  dressing?: Inventory;
  /** MyCity: with the other side, its clothes tab (a storage's, a trash's, a searched player's). */
  clothes?: Inventory;
  /** MyCity: shown, nothing taken from it nor put in it (a searched player's « Vêtements »). */
  readOnly?: boolean;
};
