package com.baidu.trace.model;

public class Point {
  protected LatLng a;
  
  protected CoordType b;
  
  protected double c;
  
  protected long d;
  
  protected int e;
  
  protected double f;
  
  protected double g;
  
  public Point() {
    this.b = CoordType.bd09ll;
  }
  
  public Point(LatLng paramLatLng, CoordType paramCoordType) {
    CoordType coordType = CoordType.bd09ll;
    this.a = paramLatLng;
    this.b = paramCoordType;
  }
  
  public CoordType getCoordType() {
    return this.b;
  }
  
  public int getDirection() {
    return this.e;
  }
  
  public double getHeight() {
    return this.g;
  }
  
  public long getLocTime() {
    return this.d;
  }
  
  public LatLng getLocation() {
    return this.a;
  }
  
  public double getRadius() {
    return this.c;
  }
  
  public double getSpeed() {
    return this.f;
  }
  
  public void setCoordType(CoordType paramCoordType) {
    this.b = paramCoordType;
  }
  
  public void setDirection(int paramInt) {
    this.e = paramInt;
  }
  
  public void setHeight(double paramDouble) {
    this.g = paramDouble;
  }
  
  public void setLocTime(long paramLong) {
    this.d = paramLong;
  }
  
  public void setLocation(LatLng paramLatLng) {
    this.a = paramLatLng;
  }
  
  public void setRadius(double paramDouble) {
    this.c = paramDouble;
  }
  
  public void setSpeed(double paramDouble) {
    this.f = paramDouble;
  }
  
  public String toString() {
    LatLng latLng = this.a;
    CoordType coordType = this.b;
    double d2 = this.c;
    long l = this.d;
    int i = this.e;
    double d3 = this.f;
    double d1 = this.g;
    return "Point [location=" + latLng + ", coordType=" + coordType + ", radius=" + d2 + ", locTime=" + l + ", direction=" + i + ", speed=" + d3 + ", height=" + d1 + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\model\Point.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */