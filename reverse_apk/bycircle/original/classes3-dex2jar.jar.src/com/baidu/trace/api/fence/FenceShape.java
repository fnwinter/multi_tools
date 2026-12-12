package com.baidu.trace.api.fence;

public enum FenceShape {
  circle, district, polygon, polyline;
  
  private static final FenceShape[] a;
  
  static {
    FenceShape fenceShape4 = new FenceShape("circle", 0);
    circle = fenceShape4;
    FenceShape fenceShape1 = new FenceShape("polygon", 1);
    polygon = fenceShape1;
    FenceShape fenceShape2 = new FenceShape("polyline", 2);
    polyline = fenceShape2;
    FenceShape fenceShape3 = new FenceShape("district", 3);
    district = fenceShape3;
    a = new FenceShape[] { fenceShape4, fenceShape1, fenceShape2, fenceShape3 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\FenceShape.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */