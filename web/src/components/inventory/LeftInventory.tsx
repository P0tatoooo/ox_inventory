import TabbedInventory from './TabbedInventory';
import { useAppSelector } from '../../store';
import { selectDressingInventory, selectLeftInventory } from '../../store/inventory';
import React from 'react';

/**
 * The player's panel: « Inventaire » and « Vêtements » (MyCity: the clothes they own and do not wear,
 * `dressing:<citizenid>`; they go to a storage's or a trash's clothes tab, never to the ground or another player).
 */
const LeftInventory: React.FC<{ BelowComponent?: JSX.Element }> = ({ BelowComponent }) => {
  const leftInventory = useAppSelector(selectLeftInventory);
  const dressing = useAppSelector(selectDressingInventory);

  return (
    <TabbedInventory main={leftInventory} clothes={dressing} mainLabel="Inventaire" BelowComponent={BelowComponent} mcCoin />
  );
};

export default LeftInventory;
