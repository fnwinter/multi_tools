package com.clj.fastble.callback;

import com.clj.fastble.exception.BleException;

public abstract class BleWriteCallback extends BleBaseCallback {
  public abstract void onWriteFailure(BleException paramBleException);
  
  public abstract void onWriteSuccess(int paramInt1, int paramInt2, byte[] paramArrayOfbyte);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\callback\BleWriteCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */