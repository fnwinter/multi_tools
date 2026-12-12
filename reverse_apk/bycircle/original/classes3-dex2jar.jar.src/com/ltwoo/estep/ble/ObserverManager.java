package com.ltwoo.estep.ble;

import com.clj.fastble.data.BleDevice;
import java.util.ArrayList;
import java.util.List;

public class ObserverManager implements Observable {
  private final List<Observer> observers = new ArrayList<>();
  
  public static ObserverManager getInstance() {
    return ObserverManagerHolder.-$$Nest$sfgetsObserverManager();
  }
  
  public void addObserver(Observer paramObserver) {
    this.observers.add(paramObserver);
  }
  
  public void deleteObserver(Observer paramObserver) {
    if (this.observers.indexOf(paramObserver) >= 0)
      this.observers.remove(paramObserver); 
  }
  
  public void notifyObserver(BleDevice paramBleDevice) {
    for (byte b = 0; b < this.observers.size(); b++)
      ((Observer)this.observers.get(b)).disConnected(paramBleDevice); 
  }
  
  private static class ObserverManagerHolder {
    private static final ObserverManager sObserverManager = new ObserverManager();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\ble\ObserverManager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */