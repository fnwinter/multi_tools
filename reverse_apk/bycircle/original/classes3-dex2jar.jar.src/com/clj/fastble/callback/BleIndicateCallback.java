package com.clj.fastble.callback;

import com.clj.fastble.exception.BleException;

public abstract class BleIndicateCallback extends BleBaseCallback {
  public abstract void onCharacteristicChanged(byte[] paramArrayOfbyte);
  
  public abstract void onIndicateFailure(BleException paramBleException);
  
  public abstract void onIndicateSuccess();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\callback\BleIndicateCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */