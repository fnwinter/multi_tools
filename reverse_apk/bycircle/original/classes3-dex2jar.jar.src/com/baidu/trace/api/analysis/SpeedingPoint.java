package com.baidu.trace.api.analysis;

import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import com.baidu.trace.model.Point;

public class SpeedingPoint extends Point {
  private double h;
  
  private double i;
  
  public SpeedingPoint() {}
  
  public SpeedingPoint(CoordType paramCoordType) {
    this.b = paramCoordType;
  }
  
  public SpeedingPoint(LatLng paramLatLng, CoordType paramCoordType, long paramLong, double paramDouble1, double paramDouble2) {
    this.a = paramLatLng;
    this.b = paramCoordType;
    this.d = paramLong;
    this.h = paramDouble1;
    this.i = paramDouble2;
  }
  
  public double getActualSpeed() {
    return this.h;
  }
  
  public double getLimitSpeed() {
    return this.i;
  }
  
  public void setActualSpeed(double paramDouble) {
    this.h = paramDouble;
  }
  
  public void setLimitSpeed(double paramDouble) {
    this.i = paramDouble;
  }
  
  public String toString() {
    LatLng latLng = this.a;
    CoordType coordType = this.b;
    long l = this.d;
    double d2 = this.h;
    double d1 = this.i;
    return "SpeedingPoint [location=" + latLng + ", coordType=" + coordType + ", locTime=" + l + ", actualSpeed=" + d2 + ", limitSpeed=" + d1 + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\analysis\SpeedingPoint.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */