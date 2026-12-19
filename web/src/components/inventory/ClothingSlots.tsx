import React, { useLayoutEffect, useRef, useState } from 'react';
import { useDragLayer, useDrop } from 'react-dnd';
import { useAppDispatch, useAppSelector } from '../../store';
import { selectClothingInventory } from '../../store/inventory';
import { closeTooltip } from '../../store/tooltip';
import { DragSource, Inventory } from '../../typings';
import { isSlotWithItem } from '../../helpers';
import { fetchNui } from '../../utils/fetchNui';
import { onUse } from '../../dnd/onUse';
import InventorySlot from './InventorySlot';
import './ClothingSlots.scss';
import {
  BagIcon,
  BraceletIcon,
  DecalsIcon,
  EarIcon,
  GlassesIcon,
  GlovesIcon,
  HatIcon,
  LockIcon,
  MaskIcon,
  NeckIcon,
  OutfitIcon,
  PantsIcon,
  ShirtIcon,
  ShoesIcon,
  TShirtIcon,
  VestIcon,
  WatchIcon,
} from './ClothingIcons';

/**
 * MyCity: the clothes the player wears, as items, in slots around the character (the inventory `clothing:<citizenid>`,
 * Inventory.GetClothing). The slot numbers are the categories of MyCity_Appearance's shared/clothingslots.lua: an item
 * dropped on a slot puts the piece on, one dragged out takes it off; the server refuses a piece in the wrong slot.
 * A worn piece has a lock at its top right: locked (its metadata.locked), no outfit takes it off, it is worn over it
 * (MyCity_Appearance server lockSlot).
 */
type ClothingSlotDef = { slot: number; label: string; icon: React.FC };

// two columns at the character's sides: the body from head to feet, then the outfit; the accessories
const LEFT: ClothingSlotDef[] = [
  { slot: 1, label: 'Chapeau', icon: HatIcon },
  { slot: 2, label: 'Masque', icon: MaskIcon },
  { slot: 6, label: 'Veste', icon: ShirtIcon },
  { slot: 7, label: 'T-shirt', icon: TShirtIcon },
  { slot: 8, label: 'Gants', icon: GlovesIcon },
  { slot: 14, label: 'Pantalon', icon: PantsIcon },
  { slot: 15, label: 'Chaussures', icon: ShoesIcon },
  { slot: 16, label: 'Tenue', icon: OutfitIcon },
];

const RIGHT: ClothingSlotDef[] = [
  { slot: 3, label: 'Lunettes', icon: GlassesIcon },
  { slot: 4, label: "Boucles d'oreilles", icon: EarIcon },
  { slot: 5, label: 'Chaîne', icon: NeckIcon },
  { slot: 9, label: 'Gilet pare-balles', icon: VestIcon },
  { slot: 12, label: 'Montre', icon: WatchIcon },
  { slot: 13, label: 'Bracelet', icon: BraceletIcon },
  { slot: 10, label: 'Sac', icon: BagIcon },
  { slot: 11, label: 'Calque', icon: DecalsIcon },
];

const ClothingSlot: React.FC<{ def: ClothingSlotDef; inventory: Inventory }> = ({ def, inventory }) => {
  const item = inventory.items[def.slot - 1] || { slot: def.slot };
  const worn = isSlotWithItem(item);
  // pieces only: an outfit is what the lock keeps out, a bulletproof vest never goes into one
  const lockable = worn && item.name === 'clothing';
  const locked = lockable && item.metadata?.locked === true;

  return (
    <div className="clothing-slot">
      {!worn && (
        <div className="mc-inv-slot-empty">
          <def.icon />
          <span>{def.label}</span>
        </div>
      )}
      <InventorySlot
        item={item}
        inventoryType={inventory.type}
        inventoryGroups={inventory.groups}
        inventoryId={inventory.id}
      />
      {lockable && (
        <button
          type="button"
          className={`mc-inv-slot-lock${locked ? ' mc-inv-slot-lock--on' : ''}`}
          title={locked ? 'Verrouillé : reste porté sous une tenue' : 'Verrouiller : une tenue ne l’enlèvera pas'}
          onMouseDown={(event) => event.stopPropagation()}
          onClick={(event) => {
            event.stopPropagation();
            fetchNui('clothingLock', def.slot);
          }}
        >
          <LockIcon open={!locked} />
        </button>
      )}
    </div>
  );
};

const Column: React.FC<{ defs: ClothingSlotDef[]; inventory: Inventory; className: string }> = ({
  defs,
  inventory,
  className,
}) => (
  <div className={className}>
    {defs.map((def) => (
      <ClothingSlot key={def.slot} def={def} inventory={inventory} />
    ))}
  </div>
);

/**
 * What dropped on the character itself is put on, in its own slot: a piece or an outfit from the « Vêtements » tab
 * (MyCity_Appearance server wearFromDressing, which knows the slot), a bulletproof vest from the inventory (its use).
 */
const wearable = (source: DragSource | null) =>
  !!source?.item &&
  ((source.inventory === 'dressing' && (source.item.name === 'clothing' || source.item.name === 'outfit')) ||
    (source.inventory === 'player' && source.item.name === 'bulletproof'));

/**
 * The middle between the two columns, over the character: a drop there puts the piece on, as on its slot. It lets the
 * clicks through, and takes the pointer only while something it can put on is carried (the drag backend finds its
 * targets under the pointer, and skips what has `pointer-events: none`).
 */
const PedDropZone: React.FC = () => {
  const dispatch = useAppDispatch();
  const carrying = useDragLayer((monitor) => monitor.isDragging() && wearable(monitor.getItem<DragSource>()));

  const [{ over }, drop] = useDrop<DragSource, void, { over: boolean }>(() => ({
    accept: 'SLOT',
    collect: (monitor) => ({ over: monitor.isOver() && monitor.canDrop() }),
    canDrop: (source) => wearable(source),
    drop: (source) => {
      dispatch(closeTooltip());
      if (source.inventory === 'dressing') fetchNui('clothingWear', source.item.slot);
      else onUse(source.item);
    },
  }));

  // MyCity_UI's drop area (.mc-inv-drop): lit (--over) while a piece is carried over the character
  const className = [
    'mc-inv-drop',
    'clothing-slots__ped',
    carrying && 'clothing-slots__ped--active',
    carrying && over && 'mc-inv-drop--over',
  ]
    .filter(Boolean)
    .join(' ');

  return <div ref={drop} className={className} />;
};

/**
 * Where the player's inventory beside it is drawn: from the top of its panel to the bottom of the buttons under it
 * (its wrapper is the whole screen's height, the two centred in it). The columns take that place exactly, so their
 * top and bottom line up with the inventory's; the slots' size follows (ClothingSlots.scss).
 */
const useSideBox = (ref: React.RefObject<HTMLDivElement>) => {
  const [box, setBox] = useState<{ height: number }>();

  useLayoutEffect(() => {
    const self = ref.current;
    const side = self?.previousElementSibling as HTMLElement | null;
    if (!side) return;
    const measure = () => {
      const first = side.firstElementChild;
      const last = side.lastElementChild;
      if (!first || !last) return;
      const top = first.getBoundingClientRect().top;
      const bottom = last.getBoundingClientRect().bottom;
      // its top is the stylesheet's (the same fixed margin as the inventories'): only the height is measured
      setBox({ height: bottom - top });
    };
    measure();
    const observer = new ResizeObserver(measure);
    observer.observe(side);
    Array.from(side.children).forEach((child) => observer.observe(child));
    return () => observer.disconnect();
  }, [ref]);

  return box;
};

export const ClothingSlots: React.FC = () => {
  const inventory = useAppSelector(selectClothingInventory);
  const ref = useRef<HTMLDivElement>(null);
  const style = useSideBox(ref);

  // not received yet (or a ped that has none): the space stays free for the character
  if (!inventory.id || inventory.items.length === 0) return <div className="clothing-slots" ref={ref} style={style} />;

  return (
    <div className="clothing-slots" ref={ref} style={style}>
      <div className="clothing-slots__sides">
        <Column defs={LEFT} inventory={inventory} className="clothing-slots__column" />
        <PedDropZone />
        <Column defs={RIGHT} inventory={inventory} className="clothing-slots__column" />
      </div>
    </div>
  );
};

export default ClothingSlots;
