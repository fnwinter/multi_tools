package com.baidu.trace.api.analysis;

import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import com.baidu.trace.model.Point;

public class StartPoint extends Point {
  private String h;
  
  public StartPoint() {}
  
  public StartPoint(CoordType paramCoordType) {
    this.b = paramCoordType;
  }
  
  public StartPoint(String paramString) {
    this.h = paramString;
  }
  
  public String getAddress() {
    return this.h;
  }
  
  public void setAddress(String paramString) {
    this.h = paramString;
  }
  
  public String toString() {
    LatLng latLng = this.a;
    CoordType coordType = this.b;
    long l = this.d;
    String str = this.h;
    return "StartPoint [location=" + latLng + ", coordType=" + coordType + ", locTime=" + l + ", address=" + str + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\analysis\StartPoint.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */