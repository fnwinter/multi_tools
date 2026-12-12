package com.clj.fastble.data;

public class BleConnectStateParameter {
  private boolean isActive;
  
  private int status;
  
  public BleConnectStateParameter(int paramInt) {
    this.status = paramInt;
  }
  
  public int getStatus() {
    return this.status;
  }
  
  public boolean isActive() {
    return this.isActive;
  }
  
  public void setActive(boolean paramBoolean) {
    this.isActive = paramBoolean;
  }
  
  public void setStatus(int paramInt) {
    this.status = paramInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\data\BleConnectStateParameter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */