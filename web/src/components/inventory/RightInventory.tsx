import TabbedInventory from './TabbedInventory';
import { useAppSelector } from '../../store';
import { selectRightClothesInventory, selectRightInventory } from '../../store/inventory';
import React from 'react';

/**
 * The other side: its items and, for a storage, a trash or a searched player, its « Vêtements » (MyCity: a
 * storage's clothes tab `clothes:<its id>`; a searched player's tab is shown, read-only).
 */
const RightInventory: React.FC<{ BelowComponent?: JSX.Element }> = ({ BelowComponent }) => {
  const rightInventory = useAppSelector(selectRightInventory);
  const clothes = useAppSelector(selectRightClothesInventory);

  return (
    <TabbedInventory
      main={rightInventory}
      clothes={clothes}
      mainLabel={rightInventory.label || 'Inventaire'}
      BelowComponent={BelowComponent}
    />
  );
};

export default RightInventory;
