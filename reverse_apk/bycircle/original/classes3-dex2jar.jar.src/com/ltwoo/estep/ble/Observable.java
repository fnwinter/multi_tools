package com.ltwoo.estep.ble;

import com.clj.fastble.data.BleDevice;

public interface Observable {
  void addObserver(Observer paramObserver);
  
  void deleteObserver(Observer paramObserver);
  
  void notifyObserver(BleDevice paramBleDevice);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\ble\Observable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */