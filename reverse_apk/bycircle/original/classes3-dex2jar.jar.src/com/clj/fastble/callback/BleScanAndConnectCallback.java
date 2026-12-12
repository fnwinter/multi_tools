package com.clj.fastble.callback;

import com.clj.fastble.data.BleDevice;

public abstract class BleScanAndConnectCallback extends BleGattCallback implements BleScanPresenterImp {
  public void onLeScan(BleDevice paramBleDevice) {}
  
  public abstract void onScanFinished(BleDevice paramBleDevice);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\callback\BleScanAndConnectCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */