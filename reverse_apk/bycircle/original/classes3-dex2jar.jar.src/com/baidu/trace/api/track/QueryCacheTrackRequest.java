package com.baidu.trace.api.track;

import com.baidu.trace.model.BaseRequest;

public final class QueryCacheTrackRequest extends BaseRequest {
  private String a;
  
  private boolean b;
  
  private short c;
  
  private long d;
  
  private long e;
  
  public QueryCacheTrackRequest() {
    this.b = false;
    this.c = 0;
  }
  
  public QueryCacheTrackRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
    this.b = false;
    this.c = 0;
  }
  
  public QueryCacheTrackRequest(int paramInt, long paramLong, String paramString) {
    super(paramInt, paramLong);
    this.b = false;
    this.c = 0;
    this.a = paramString;
  }
  
  public QueryCacheTrackRequest(int paramInt, long paramLong, String paramString, boolean paramBoolean, short paramShort) {
    super(paramInt, paramLong);
    this.a = paramString;
    this.b = paramBoolean;
    this.c = paramShort;
  }
  
  public QueryCacheTrackRequest(int paramInt, long paramLong1, String paramString, boolean paramBoolean, short paramShort, long paramLong2, long paramLong3) {
    super(paramInt, paramLong1);
    this.a = paramString;
    this.b = paramBoolean;
    this.c = paramShort;
    this.d = paramLong2;
    this.e = paramLong3;
  }
  
  public final long getEndTime() {
    return this.e;
  }
  
  public final String getEntityName() {
    return this.a;
  }
  
  public final short getRadiusThreshold() {
    return this.c;
  }
  
  public final long getStartTime() {
    return this.d;
  }
  
  public final boolean isQueryCacheDistance() {
    return this.b;
  }
  
  public final void setEndTime(long paramLong) {
    this.e = paramLong;
  }
  
  public final void setEntityName(String paramString) {
    this.a = paramString;
  }
  
  public final void setQueryCacheDistance(boolean paramBoolean) {
    this.b = paramBoolean;
  }
  
  public final void setRadiusThreshold(short paramShort) {
    this.c = paramShort;
  }
  
  public final void setStartTime(long paramLong) {
    this.d = paramLong;
  }
  
  public final String toString() {
    int i = this.tag;
    long l = this.serviceId;
    String str = this.a;
    boolean bool = this.b;
    short s = this.c;
    return "QueryCacheTrackRequest [tag=" + i + ", serviceId=" + l + ", entityName=" + str + ", isQueryCacheDistance = " + bool + ", radiusThreshold = " + s + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\QueryCacheTrackRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */