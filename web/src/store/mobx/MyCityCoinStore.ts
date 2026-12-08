import {makeAutoObservable} from "mobx";

class MyCityCoinStore {
  cityCoin = 0;
  // the player's VIP rank (MyCity_CoreV2's Vip module): 0 none, 1 Silver, 2 Gold, 3 Diamant
  vip = 0;
  constructor() {
    makeAutoObservable(this);
  }

  update(newCount: number) {
    this.cityCoin = newCount ?? 0;
  }

  updateVip(rank: number) {
    this.vip = Number(rank) || 0;
  }
}

export  const myCityCoinStore = new MyCityCoinStore();
