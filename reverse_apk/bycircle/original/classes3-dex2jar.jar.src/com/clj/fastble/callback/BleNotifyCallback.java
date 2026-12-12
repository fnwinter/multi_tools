package com.clj.fastble.callback;

import com.clj.fastble.exception.BleException;

public abstract class BleNotifyCallback extends BleBaseCallback {
  public abstract void onCharacteristicChanged(byte[] paramArrayOfbyte);
  
  public abstract void onNotifyFailure(BleException paramBleException);
  
  public abstract void onNotifySuccess();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\callback\BleNotifyCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */