package com.baidu.trace.api.track;

public class CacheTrackInfo {
  private String a;
  
  private int b;
  
  private long c;
  
  private long d;
  
  private double e;
  
  public CacheTrackInfo() {
    this.e = 0.0D;
  }
  
  public CacheTrackInfo(String paramString, int paramInt, long paramLong1, long paramLong2) {
    this.e = 0.0D;
    this.a = paramString;
    this.b = paramInt;
    this.c = paramLong1;
    this.d = paramLong2;
  }
  
  public CacheTrackInfo(String paramString, int paramInt, long paramLong1, long paramLong2, double paramDouble) {
    this.a = paramString;
    this.b = paramInt;
    this.c = paramLong1;
    this.d = paramLong2;
    this.e = paramDouble;
  }
  
  public CacheTrackInfo(String paramString, long paramLong1, long paramLong2) {
    this.e = 0.0D;
    this.a = paramString;
    this.c = paramLong1;
    this.d = paramLong2;
  }
  
  public CacheTrackInfo(String paramString, long paramLong1, long paramLong2, double paramDouble) {
    this.a = paramString;
    this.c = paramLong1;
    this.d = paramLong2;
    this.e = paramDouble;
  }
  
  public double getCacheDistance() {
    return this.e;
  }
  
  public long getEndTime() {
    return this.d;
  }
  
  public String getEntityName() {
    return this.a;
  }
  
  public long getStartTime() {
    return this.c;
  }
  
  public int getTotal() {
    return this.b;
  }
  
  public void setCacheDistance(double paramDouble) {
    this.e = paramDouble;
  }
  
  public void setEndTime(long paramLong) {
    this.d = paramLong;
  }
  
  public void setEntityName(String paramString) {
    this.a = paramString;
  }
  
  public void setStartTime(long paramLong) {
    this.c = paramLong;
  }
  
  public void setTotal(int paramInt) {
    this.b = paramInt;
  }
  
  public String toString() {
    String str = this.a;
    int i = this.b;
    long l1 = this.c;
    long l2 = this.d;
    double d = this.e;
    return "CacheTrackInfo [entityName=" + str + ", total=" + i + ", startTime=" + l1 + ", endTime=" + l2 + ", cacheDistance=" + d + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\CacheTrackInfo.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */