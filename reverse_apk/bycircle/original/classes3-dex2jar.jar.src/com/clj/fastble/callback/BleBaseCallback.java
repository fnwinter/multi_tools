package com.clj.fastble.callback;

import android.os.Handler;

public abstract class BleBaseCallback {
  private Handler handler;
  
  private String key;
  
  public Handler getHandler() {
    return this.handler;
  }
  
  public String getKey() {
    return this.key;
  }
  
  public void setHandler(Handler paramHandler) {
    this.handler = paramHandler;
  }
  
  public void setKey(String paramString) {
    this.key = paramString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\callback\BleBaseCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */