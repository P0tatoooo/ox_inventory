import { CaseReducer, PayloadAction } from '@reduxjs/toolkit';
import { getItemData, itemDurability } from '../helpers';
import { Items } from '../store/items';
import { Inventory, State } from '../typings';

export const setupInventoryReducer: CaseReducer<
  State,
  PayloadAction<{
    leftInventory?: Inventory;
    rightInventory?: Inventory;
  }>
> = (state, action) => {
  const { leftInventory, rightInventory } = action.payload;
  const curTime = Math.floor(Date.now() / 1000);

  // MyCity: the worn clothes and the « Vêtements » tab come with the player's inventory (server.lua openInventory)
  const sideInventory = (side: Inventory): Inventory => ({
    ...side,
    items: Array.from(Array(side.slots), (_, index) => {
      const item = Object.values(side.items || {}).find((item) => item?.slot === index + 1) || {
        slot: index + 1,
      };

      if (!item.name) return item;

      if (typeof Items[item.name] === 'undefined') {
        getItemData(item.name);
      }

      return item;
    }),
  });

  if (leftInventory?.clothing) state.clothingInventory = sideInventory(leftInventory.clothing);
  if (leftInventory?.dressing) state.dressingInventory = sideInventory(leftInventory.dressing);
  // the other side's clothes tab comes with it, or there is none (a shop, the ground, a bag)
  if (rightInventory)
    state.rightClothesInventory = rightInventory.clothes
      ? sideInventory(rightInventory.clothes)
      : { id: '', type: 'clothes', slots: 0, items: [] };

  if (leftInventory)
    state.leftInventory = {
      ...leftInventory,
      items: Array.from(Array(leftInventory.slots), (_, index) => {
        const item = Object.values(leftInventory.items).find((item) => item?.slot === index + 1) || {
          slot: index + 1,
        };

        if (!item.name) return item;

        if (typeof Items[item.name] === 'undefined') {
          getItemData(item.name);
        }

        item.durability = itemDurability(item.metadata, curTime);
        return item;
      }),
    };

  if (rightInventory)
    state.rightInventory = {
      ...rightInventory,
      items: Array.from(Array(rightInventory.slots), (_, index) => {
        const item = Object.values(rightInventory.items).find((item) => item?.slot === index + 1) || {
          slot: index + 1,
        };

        if (!item.name) return item;

        if (typeof Items[item.name] === 'undefined') {
          getItemData(item.name);
        }

        item.durability = itemDurability(item.metadata, curTime);
        return item;
      }),
    };

  state.shiftPressed = false;
  state.isBusy = false;
};
