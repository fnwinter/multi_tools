package com.clj.fastble.callback;

import com.clj.fastble.data.BleDevice;

public interface BleScanPresenterImp {
  void onScanStarted(boolean paramBoolean);
  
  void onScanning(BleDevice paramBleDevice);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\callback\BleScanPresenterImp.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */