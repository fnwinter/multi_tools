package com.baidu.trace.api.entity;

import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import com.baidu.trace.model.Point;
import java.util.Map;

public class LatestLocation extends Point {
  private String h;
  
  private double i;
  
  private String j;
  
  private Map<String, String> k;
  
  public LatestLocation() {}
  
  public LatestLocation(CoordType paramCoordType) {
    this.b = paramCoordType;
  }
  
  public LatestLocation(String paramString, double paramDouble) {
    this.h = paramString;
    this.i = paramDouble;
  }
  
  public Map<String, String> getColumns() {
    return this.k;
  }
  
  public double getDistance() {
    return this.i;
  }
  
  public String getFloor() {
    return this.h;
  }
  
  public String getObjectName() {
    return this.j;
  }
  
  public void setColumns(Map<String, String> paramMap) {
    this.k = paramMap;
  }
  
  public void setDistance(double paramDouble) {
    this.i = paramDouble;
  }
  
  public void setFloor(String paramString) {
    this.h = paramString;
  }
  
  public void setObjectName(String paramString) {
    this.j = paramString;
  }
  
  public String toString() {
    LatLng latLng = this.a;
    CoordType coordType = this.b;
    double d1 = this.c;
    long l = this.d;
    int i = this.e;
    double d4 = this.f;
    double d3 = this.g;
    String str1 = this.h;
    double d2 = this.i;
    String str2 = this.j;
    Map<String, String> map = this.k;
    return "LatestLocation [location=" + latLng + ", coordType=" + coordType + ", radius=" + d1 + ", locTime=" + l + ", direction=" + i + ", speed=" + d4 + ", height=" + d3 + ", floor=" + str1 + ", distance=" + d2 + ", objectName=" + str2 + ", columns=" + map + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\entity\LatestLocation.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */