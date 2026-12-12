package com.clj.fastble.callback;

import com.clj.fastble.exception.BleException;

public abstract class BleReadCallback extends BleBaseCallback {
  public abstract void onReadFailure(BleException paramBleException);
  
  public abstract void onReadSuccess(byte[] paramArrayOfbyte);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\callback\BleReadCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */