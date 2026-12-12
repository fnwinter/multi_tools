package com.baidu.trace.model;

public enum CoordType {
  bd09ll, gcj02, wgs84;
  
  private static final CoordType[] a;
  
  static {
    CoordType coordType3 = new CoordType("wgs84", 0);
    wgs84 = coordType3;
    CoordType coordType2 = new CoordType("gcj02", 1);
    gcj02 = coordType2;
    CoordType coordType1 = new CoordType("bd09ll", 2);
    bd09ll = coordType1;
    a = new CoordType[] { coordType3, coordType2, coordType1 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\model\CoordType.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */