import React, { useEffect, useRef, useState } from 'react';
import { useDrop } from 'react-dnd';
import InventoryGrid from './InventoryGrid';
import { useAppDispatch } from '../../store';
import { DragSource, Inventory } from '../../typings';
import { isClothes, isSlotWithItem } from '../../helpers';
import { onDrop } from '../../dnd/onDrop';
import { closeTooltip } from '../../store/tooltip';

type Tab = 'items' | 'clothes';

/**
 * MyCity: one of the two tabs at the head of a panel. An item dragged over a tab opens it after a moment; clothes
 * dropped on « Vêtements » go to its first free slot (a worn piece taken off, a piece put away in a storage).
 */
const TabPill: React.FC<{
  active: boolean;
  label: string;
  onOpen: () => void;
  clothes?: Inventory;
}> = ({ active, label, onOpen, clothes }) => {
  const dispatch = useAppDispatch();
  const timer = useRef<number | null>(null);

  const [{ isOver }, drop] = useDrop<DragSource, void, { isOver: boolean }>(
    () => ({
      accept: 'SLOT',
      collect: (monitor) => ({ isOver: monitor.isOver() }),
      canDrop: (source) =>
        !!clothes && !clothes.readOnly && source.inventory !== clothes.type && isClothes(source.item.name),
      drop: (source) => {
        if (!clothes) return;
        dispatch(closeTooltip());
        const free = clothes.items.find((slot) => !isSlotWithItem(slot));
        if (free) onDrop(source, { inventory: clothes.type, item: { slot: free.slot } });
      },
    }),
    [clothes]
  );

  useEffect(() => {
    if (isOver && !active) timer.current = window.setTimeout(onOpen, 350);
    return () => {
      if (timer.current) window.clearTimeout(timer.current);
      timer.current = null;
    };
  }, [isOver, active, onOpen]);

  return (
    <button type="button" ref={drop} className={`mc-pill${active ? ' mc-pill--active' : ''}`} onClick={onOpen} title={label}>
      {label}
    </button>
  );
};

/**
 * MyCity: a panel in two tabs: its items, and its « Vêtements » (clothes only, one piece a slot, they weigh
 * nothing). The player's own (`dressing`, bound to them), a storage's or a trash's (`clothes`), or a searched
 * player's (`clothes`, readOnly: shown, never taken). No clothes tab (a shop, the ground, a bag): the panel as it was.
 */
const TabbedInventory: React.FC<{
  main: Inventory;
  clothes: Inventory;
  mainLabel: string;
  BelowComponent?: JSX.Element;
  mcCoin?: boolean;
}> = ({ main, clothes, mainLabel, BelowComponent, mcCoin }) => {
  const [tab, setTab] = useState<Tab>('items');
  const openItems = React.useCallback(() => setTab('items'), []);
  const openClothes = React.useCallback(() => setTab('clothes'), []);

  // another inventory on this side (a trunk after a stash): from its items
  useEffect(() => setTab('items'), [main.id]);

  if (!clothes.id) return <InventoryGrid inventory={main} BelowComponent={BelowComponent} mcCoin={mcCoin} />;

  const owned = clothes.items.filter((slot) => isSlotWithItem(slot)).length;
  const clothesTab = tab === 'clothes';

  const tabs = (
    <div className="mc-pills">
      <TabPill active={!clothesTab} label={mainLabel} onOpen={openItems} />
      <TabPill active={clothesTab} label={`Vêtements · ${owned}`} onOpen={openClothes} clothes={clothes} />
    </div>
  );

  return clothesTab ? (
    <InventoryGrid
      inventory={clothes}
      BelowComponent={BelowComponent}
      tabs={tabs}
      fill={{ percent: clothes.slots ? (owned / clothes.slots) * 100 : 0, label: `${owned} / ${clothes.slots}` }}
      mcCoin={mcCoin}
      readOnly={clothes.readOnly}
    />
  ) : (
    <InventoryGrid inventory={main} BelowComponent={BelowComponent} tabs={tabs} mcCoin={mcCoin} />
  );
};

export default TabbedInventory;
