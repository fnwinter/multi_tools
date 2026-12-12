package com.clj.fastble.exception;

public class GattException extends BleException {
  private int gattStatus;
  
  public GattException(int paramInt) {
    super(101, "Gatt Exception Occurred! ");
    this.gattStatus = paramInt;
  }
  
  public int getGattStatus() {
    return this.gattStatus;
  }
  
  public GattException setGattStatus(int paramInt) {
    this.gattStatus = paramInt;
    return this;
  }
  
  public String toString() {
    return "GattException{gattStatus=" + this.gattStatus + "} " + super.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\exception\GattException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */