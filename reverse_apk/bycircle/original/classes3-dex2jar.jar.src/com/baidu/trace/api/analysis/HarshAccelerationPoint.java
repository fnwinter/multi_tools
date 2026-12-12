package com.baidu.trace.api.analysis;

import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import com.baidu.trace.model.Point;

public class HarshAccelerationPoint extends Point {
  private double h;
  
  private double i;
  
  private double j;
  
  public HarshAccelerationPoint() {}
  
  public HarshAccelerationPoint(CoordType paramCoordType) {
    this.b = paramCoordType;
  }
  
  public HarshAccelerationPoint(LatLng paramLatLng, CoordType paramCoordType, long paramLong, double paramDouble1, double paramDouble2, double paramDouble3) {
    this.a = paramLatLng;
    this.b = paramCoordType;
    this.d = paramLong;
    this.h = paramDouble1;
    this.i = paramDouble2;
    this.j = paramDouble3;
  }
  
  public double getAcceleration() {
    return this.h;
  }
  
  public double getEndSpeed() {
    return this.j;
  }
  
  public double getInitialSpeed() {
    return this.i;
  }
  
  public void setAcceleration(double paramDouble) {
    this.h = paramDouble;
  }
  
  public void setEndSpeed(double paramDouble) {
    this.j = paramDouble;
  }
  
  public void setInitialSpeed(double paramDouble) {
    this.i = paramDouble;
  }
  
  public String toString() {
    LatLng latLng = this.a;
    CoordType coordType = this.b;
    long l = this.d;
    double d2 = this.h;
    double d3 = this.i;
    double d1 = this.j;
    return "HarshAccelerationPoint [location=" + latLng + ", coordType=" + coordType + ", locTime=" + l + ", acceleration=" + d2 + ", initialSpeed=" + d3 + ", endSpeed=" + d1 + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\analysis\HarshAccelerationPoint.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */