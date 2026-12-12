package com.baidu.trace.api.fence;

import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.CoordType;
import java.util.List;

public final class HistoryAlarmRequest extends BaseRequest {
  private long a;
  
  private long b;
  
  private String c;
  
  private List<Long> d;
  
  private CoordType e;
  
  private FenceType f;
  
  private HistoryAlarmRequest(int paramInt, long paramLong1, long paramLong2, long paramLong3, String paramString, List<Long> paramList, CoordType paramCoordType, FenceType paramFenceType) {
    super(paramInt, paramLong1);
    CoordType coordType = CoordType.bd09ll;
    this.a = paramLong2;
    this.b = paramLong3;
    this.c = paramString;
    this.d = paramList;
    this.e = paramCoordType;
    this.f = paramFenceType;
  }
  
  public static HistoryAlarmRequest buildLocalRequest(int paramInt, long paramLong1, long paramLong2, long paramLong3, String paramString, List<Long> paramList) {
    return new HistoryAlarmRequest(paramInt, paramLong1, paramLong2, paramLong3, paramString, paramList, CoordType.bd09ll, FenceType.local);
  }
  
  public static HistoryAlarmRequest buildServerRequest(int paramInt, long paramLong1, long paramLong2, long paramLong3, String paramString, List<Long> paramList, CoordType paramCoordType) {
    return new HistoryAlarmRequest(paramInt, paramLong1, paramLong2, paramLong3, paramString, paramList, paramCoordType, FenceType.server);
  }
  
  public final CoordType getCoordTypeOutput() {
    return this.e;
  }
  
  public final long getEndTime() {
    return this.b;
  }
  
  public final List<Long> getFenceIds() {
    return this.d;
  }
  
  public final FenceType getFenceType() {
    return this.f;
  }
  
  public final String getMonitoredPerson() {
    return this.c;
  }
  
  public final long getStartTime() {
    return this.a;
  }
  
  public final void setCoordTypeOutput(CoordType paramCoordType) {
    if (FenceType.server == this.f)
      this.e = paramCoordType; 
  }
  
  public final void setEndTime(long paramLong) {
    this.b = paramLong;
  }
  
  public final void setFenceIds(List<Long> paramList) {
    this.d = paramList;
  }
  
  public final void setMonitoredPerson(String paramString) {
    this.c = paramString;
  }
  
  public final void setStartTime(long paramLong) {
    this.a = paramLong;
  }
  
  public final String toString() {
    int i = this.tag;
    long l1 = this.serviceId;
    long l2 = this.a;
    long l3 = this.b;
    String str = this.c;
    List<Long> list = this.d;
    CoordType coordType = this.e;
    FenceType fenceType = this.f;
    return "HistoryAlarmRequest [tag=" + i + ", serviceId=" + l1 + ", startTime=" + l2 + ", endTime=" + l3 + ", monitoredPerson=" + str + ", fenceIds=" + list + ", coordTypeOutput=" + coordType + ", fenceType=" + fenceType + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\HistoryAlarmRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */