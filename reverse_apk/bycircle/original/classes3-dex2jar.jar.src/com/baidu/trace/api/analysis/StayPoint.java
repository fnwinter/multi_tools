package com.baidu.trace.api.analysis;

import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import com.baidu.trace.model.Point;

public class StayPoint extends Point {
  private long h;
  
  private long i;
  
  private int j;
  
  public StayPoint() {}
  
  public StayPoint(long paramLong1, long paramLong2, int paramInt, LatLng paramLatLng, CoordType paramCoordType) {
    this.h = paramLong1;
    this.i = paramLong2;
    this.j = paramInt;
    this.a = paramLatLng;
    this.b = paramCoordType;
  }
  
  public int getDuration() {
    return this.j;
  }
  
  public long getEndTime() {
    return this.i;
  }
  
  public LatLng getLocation() {
    return this.a;
  }
  
  public long getStartTime() {
    return this.h;
  }
  
  public void setDuration(int paramInt) {
    this.j = paramInt;
  }
  
  public void setEndTime(long paramLong) {
    this.i = paramLong;
  }
  
  public void setLocation(LatLng paramLatLng) {
    this.a = paramLatLng;
  }
  
  public void setStartTime(long paramLong) {
    this.h = paramLong;
  }
  
  public String toString() {
    long l2 = this.h;
    long l1 = this.i;
    int i = this.j;
    LatLng latLng = this.a;
    CoordType coordType = this.b;
    return "StayPoint [startTime=" + l2 + ", endTime=" + l1 + ", duration=" + i + ", location=" + latLng + ", coordType=" + coordType + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\analysis\StayPoint.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */