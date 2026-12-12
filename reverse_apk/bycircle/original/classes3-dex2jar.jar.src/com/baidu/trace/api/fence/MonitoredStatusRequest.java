package com.baidu.trace.api.fence;

import com.baidu.trace.model.BaseRequest;
import java.util.List;

public final class MonitoredStatusRequest extends BaseRequest {
  private String a;
  
  private List<Long> b;
  
  private FenceType c;
  
  private int d;
  
  private int e;
  
  private MonitoredStatusRequest(int paramInt, long paramLong, String paramString, List<Long> paramList, FenceType paramFenceType) {
    super(paramInt, paramLong);
    this.a = paramString;
    this.b = paramList;
    this.c = paramFenceType;
  }
  
  public static MonitoredStatusRequest buildLocalRequest(int paramInt, long paramLong, String paramString, List<Long> paramList) {
    return new MonitoredStatusRequest(paramInt, paramLong, paramString, paramList, FenceType.local);
  }
  
  public static MonitoredStatusRequest buildServerRequest(int paramInt, long paramLong, String paramString, List<Long> paramList) {
    return new MonitoredStatusRequest(paramInt, paramLong, paramString, paramList, FenceType.server);
  }
  
  public static MonitoredStatusRequest buildServerRequest(int paramInt1, long paramLong, String paramString, List<Long> paramList, int paramInt2, int paramInt3) {
    MonitoredStatusRequest monitoredStatusRequest = new MonitoredStatusRequest(paramInt1, paramLong, paramString, paramList, FenceType.server);
    monitoredStatusRequest.setPageIndex(paramInt2);
    monitoredStatusRequest.setPageSize(paramInt3);
    return monitoredStatusRequest;
  }
  
  public final List<Long> getFenceIds() {
    return this.b;
  }
  
  public final FenceType getFenceType() {
    return this.c;
  }
  
  public final String getMonitoredPerson() {
    return this.a;
  }
  
  public final int getPageIndex() {
    return this.d;
  }
  
  public final int getPageSize() {
    return this.e;
  }
  
  public final void setFenceIds(List<Long> paramList) {
    this.b = paramList;
  }
  
  public final void setMonitoredPerson(String paramString) {
    this.a = paramString;
  }
  
  public final void setPageIndex(int paramInt) {
    this.d = paramInt;
  }
  
  public final void setPageSize(int paramInt) {
    this.e = paramInt;
  }
  
  public final String toString() {
    int k = this.tag;
    long l = this.serviceId;
    String str = this.a;
    List<Long> list = this.b;
    FenceType fenceType = this.c;
    int j = this.d;
    int i = this.e;
    return "MonitoredStatusRequest [tag=" + k + ", serviceId=" + l + ", monitoredPerson=" + str + ", fenceIds=" + list + ", fenceType=" + fenceType + ", pageIndex = " + j + ", pageSize = " + i + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\MonitoredStatusRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */