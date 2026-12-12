package com.baidu.trace.api.track;

public enum SupplementContent {
  distance_and_points, only_distance;
  
  private static final SupplementContent[] a;
  
  static {
    SupplementContent supplementContent1 = new SupplementContent("only_distance", 0);
    only_distance = supplementContent1;
    SupplementContent supplementContent2 = new SupplementContent("distance_and_points", 1);
    distance_and_points = supplementContent2;
    a = new SupplementContent[] { supplementContent1, supplementContent2 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\SupplementContent.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */