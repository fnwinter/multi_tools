package com.clj.fastble.callback;

import com.clj.fastble.exception.BleException;

public abstract class BleRssiCallback extends BleBaseCallback {
  public abstract void onRssiFailure(BleException paramBleException);
  
  public abstract void onRssiSuccess(int paramInt);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\callback\BleRssiCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */