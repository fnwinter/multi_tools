package com.baidu.trace.api.fence;

public enum FenceType {
  local, server;
  
  private static final FenceType[] a;
  
  static {
    FenceType fenceType1 = new FenceType("local", 0);
    local = fenceType1;
    FenceType fenceType2 = new FenceType("server", 1);
    server = fenceType2;
    a = new FenceType[] { fenceType1, fenceType2 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\FenceType.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */