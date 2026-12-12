package com.baidu.trace.api.track;

import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import com.baidu.trace.model.Point;
import java.util.Map;

public class TrackPoint extends Point {
  private String h;
  
  private String i;
  
  private Map<String, String> j;
  
  private String k;
  
  private String l;
  
  private String m;
  
  private String n;
  
  private int o;
  
  private double p;
  
  private String q;
  
  public TrackPoint() {}
  
  public TrackPoint(CoordType paramCoordType) {
    this.b = paramCoordType;
  }
  
  public TrackPoint(String paramString1, String paramString2, Map<String, String> paramMap) {
    this.h = paramString1;
    this.i = paramString2;
    this.j = paramMap;
  }
  
  public TrackPoint(String paramString1, String paramString2, Map<String, String> paramMap, String paramString3, String paramString4, String paramString5, String paramString6) {
    this.h = paramString1;
    this.i = paramString2;
    this.j = paramMap;
    this.k = paramString3;
    this.l = paramString4;
    this.m = paramString5;
    this.n = paramString6;
  }
  
  public TrackPoint(String paramString1, String paramString2, Map<String, String> paramMap, String paramString3, String paramString4, String paramString5, String paramString6, double paramDouble, String paramString7) {
    this.h = paramString1;
    this.i = paramString2;
    this.j = paramMap;
    this.k = paramString3;
    this.l = paramString4;
    this.m = paramString5;
    this.n = paramString6;
    this.p = paramDouble;
    this.q = paramString7;
  }
  
  public double getCarLimitSpeed() {
    return this.p;
  }
  
  public Map<String, String> getColumns() {
    return this.j;
  }
  
  public String getCreateTime() {
    return this.h;
  }
  
  public String getFloor() {
    return this.q;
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
  
  public int getSupplement() {
    return this.o;
  }
  
  public String getTransportMode() {
    return this.n;
  }
  
  public void setCarLimitSpeed(double paramDouble) {
    this.p = paramDouble;
  }
  
  public void setColumns(Map<String, String> paramMap) {
    this.j = paramMap;
  }
  
  public void setCreateTime(String paramString) {
    this.h = paramString;
  }
  
  public void setFloor(String paramString) {
    this.q = paramString;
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
  
  public void setSupplement(int paramInt) {
    this.o = paramInt;
  }
  
  public void setTransportMode(String paramString) {
    this.n = paramString;
  }
  
  public String toString() {
    LatLng latLng = this.a;
    CoordType coordType = this.b;
    double d3 = this.c;
    long l = this.d;
    int j = this.e;
    double d2 = this.f;
    double d1 = this.g;
    String str1 = this.h;
    String str2 = this.i;
    Map<String, String> map = this.j;
    String str6 = this.k;
    String str5 = this.l;
    String str3 = this.m;
    String str7 = this.n;
    int i = this.o;
    double d4 = this.p;
    String str4 = this.q;
    return "TrackPoint [location=" + latLng + ", coordType=" + coordType + ", radius=" + d3 + ", locTime=" + l + ", direction=" + j + ", speed=" + d2 + ", height=" + d1 + ", createTime=" + str1 + ", objectName=" + str2 + ", columns=" + map + ", roadGrade=" + str6 + ", roadName=" + str5 + ", locateMode=" + str3 + ", transportMode=" + str7 + ", supplement=" + i + ", carLimitSpeed=" + d4 + ", floor=" + str4 + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\TrackPoint.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */