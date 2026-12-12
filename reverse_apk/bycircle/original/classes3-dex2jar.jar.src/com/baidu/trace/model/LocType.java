package com.baidu.trace.model;

public enum LocType {
  GPS, NET_WORK, NONE;
  
  private static final LocType[] a;
  
  static {
    LocType locType2 = new LocType("GPS", 0);
    GPS = locType2;
    LocType locType3 = new LocType("NET_WORK", 1);
    NET_WORK = locType3;
    LocType locType1 = new LocType("NONE", 2);
    NONE = locType1;
    a = new LocType[] { locType2, locType3, locType1 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\model\LocType.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */