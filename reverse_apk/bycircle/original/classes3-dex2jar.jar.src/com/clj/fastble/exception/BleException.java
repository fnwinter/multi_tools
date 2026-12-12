package com.clj.fastble.exception;

import java.io.Serializable;

public abstract class BleException implements Serializable {
  public static final int ERROR_CODE_GATT = 101;
  
  public static final int ERROR_CODE_OTHER = 102;
  
  public static final int ERROR_CODE_TIMEOUT = 100;
  
  private static final long serialVersionUID = 8004414918500865564L;
  
  private int code;
  
  private String description;
  
  public BleException(int paramInt, String paramString) {
    this.code = paramInt;
    this.description = paramString;
  }
  
  public int getCode() {
    return this.code;
  }
  
  public String getDescription() {
    return this.description;
  }
  
  public BleException setCode(int paramInt) {
    this.code = paramInt;
    return this;
  }
  
  public BleException setDescription(String paramString) {
    this.description = paramString;
    return this;
  }
  
  public String toString() {
    return "BleException { code=" + this.code + ", description='" + this.description + "'}";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\exception\BleException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */