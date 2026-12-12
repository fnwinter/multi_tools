package com.baidu.trace.api.track;

public enum Extensions {
  base, road_info;
  
  private static final Extensions[] a;
  
  static {
    Extensions extensions2 = new Extensions("base", 0);
    base = extensions2;
    Extensions extensions1 = new Extensions("road_info", 1);
    road_info = extensions1;
    a = new Extensions[] { extensions2, extensions1 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\Extensions.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */