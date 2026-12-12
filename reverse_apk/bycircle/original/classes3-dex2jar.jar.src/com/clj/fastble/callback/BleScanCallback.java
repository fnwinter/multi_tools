package com.clj.fastble.callback;

import com.clj.fastble.data.BleDevice;
import java.util.List;

public abstract class BleScanCallback implements BleScanPresenterImp {
  public void onLeScan(BleDevice paramBleDevice) {}
  
  public abstract void onScanFinished(List<BleDevice> paramList);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\callback\BleScanCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */