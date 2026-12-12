package com.baidu.trace.api.track;

import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import com.baidu.trace.model.Point;
import java.util.Map;

public class LatestPoint extends Point {
  private String h;
  
  private String i;
  
  private Map<String, String> j;
  
  private String k;
  
  private String l;
  
  private String m;
  
  private String n;
  
  public LatestPoint() {}
  
  public LatestPoint(LatLng paramLatLng, CoordType paramCoordType) {
    super(paramLatLng, paramCoordType);
  }
  
  public LatestPoint(LatLng paramLatLng, CoordType paramCoordType, String paramString1, String paramString2, Map<String, String> paramMap) {
    super(paramLatLng, paramCoordType);
    this.h = paramString1;
    this.i = paramString2;
    this.j = paramMap;
  }
  
  public LatestPoint(LatLng paramLatLng, CoordType paramCoordType, String paramString1, String paramString2, Map<String, String> paramMap, String paramString3, String paramString4, String paramString5, String paramString6) {
    super(paramLatLng, paramCoordType);
    this.h = paramString1;
    this.i = paramString2;
    this.j = paramMap;
    this.k = paramString3;
    this.l = paramString4;
    this.m = paramString5;
    this.n = paramString6;
  }
  
  public Map<String, String> getColumns() {
    return this.j;
  }
  
  public String getFloor() {
    return this.h;
  }
  
  public String getLocateMode() {
    return this.m;
  }
  
  public String getObjectName() {
    return this.i;
  }
  
  public String getRoadGrade() {
    return this.k;
  }
  
  public String getRoadName() {
    return this.l;
  }
  
  public String getTransportMode() {
    return this.n;
  }
  
  public void setColumns(Map<String, String> paramMap) {
    this.j = paramMap;
  }
  
  public void setFloor(String paramString) {
    this.h = paramString;
  }
  
  public void setLocateMode(String paramString) {
    this.m = paramString;
  }
  
  public void setObjectName(String paramString) {
    this.i = paramString;
  }
  
  public void setRoadGrade(String paramString) {
    this.k = paramString;
  }
  
  public void setRoadName(String paramString) {
    this.l = paramString;
  }
  
  public void setTransportMode(String paramString) {
    this.n = paramString;
  }
  
  public String toString() {
    LatLng latLng = this.a;
    CoordType coordType = this.b;
    double d2 = this.c;
    long l = this.d;
    int i = this.e;
    double d1 = this.f;
    double d3 = this.g;
    String str3 = this.h;
    String str2 = this.i;
    Map<String, String> map = this.j;
    String str6 = this.k;
    String str4 = this.l;
    String str5 = this.m;
    String str1 = this.n;
    return "LatestPoint [location=" + latLng + ", coordType=" + coordType + ", radius=" + d2 + ", locTime=" + l + ", direction=" + i + ", speed=" + d1 + ", height=" + d3 + ", floor=" + str3 + ", objectName=" + str2 + ", columns=" + map + ", roadGrade=" + str6 + ", roadName=" + str4 + ", locateMode=" + str5 + ", transportMode=" + str1 + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\LatestPoint.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */