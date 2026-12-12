package com.clj.fastble.callback;

import com.clj.fastble.exception.BleException;

public abstract class BleMtuChangedCallback extends BleBaseCallback {
  public abstract void onMtuChanged(int paramInt);
  
  public abstract void onSetMTUFailure(BleException paramBleException);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\callback\BleMtuChangedCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */