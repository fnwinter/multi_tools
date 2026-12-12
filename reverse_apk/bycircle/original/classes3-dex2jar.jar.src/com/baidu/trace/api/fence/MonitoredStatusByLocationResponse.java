package com.baidu.trace.api.fence;

import com.baidu.trace.model.BaseResponse;
import java.util.List;

public final class MonitoredStatusByLocationResponse extends BaseResponse {
  private int a;
  
  private int b;
  
  private FenceType c;
  
  private List<MonitoredStatusInfo> d;
  
  public MonitoredStatusByLocationResponse(int paramInt1, int paramInt2, String paramString, int paramInt3, int paramInt4, FenceType paramFenceType, List<MonitoredStatusInfo> paramList) {
    this(paramInt1, paramInt2, paramString, paramFenceType);
    this.a = paramInt3;
    this.b = paramInt4;
    this.d = paramList;
  }
  
  public MonitoredStatusByLocationResponse(int paramInt1, int paramInt2, String paramString, int paramInt3, FenceType paramFenceType, List<MonitoredStatusInfo> paramList) {
    this(paramInt1, paramInt2, paramString, paramFenceType);
    this.b = paramInt3;
    this.d = paramList;
  }
  
  public MonitoredStatusByLocationResponse(int paramInt1, int paramInt2, String paramString, FenceType paramFenceType) {
    super(paramInt1, paramInt2, paramString);
    this.c = paramFenceType;
  }
  
  public final FenceType getFenceType() {
    return this.c;
  }
  
  public final List<MonitoredStatusInfo> getMonitoredStatusInfos() {
    return this.d;
  }
  
  public final int getSize() {
    return this.b;
  }
  
  public final int getTotalSize() {
    return this.a;
  }
  
  public final void setFenceType(FenceType paramFenceType) {
    this.c = paramFenceType;
  }
  
  public final void setMonitoredStatusInfos(List<MonitoredStatusInfo> paramList) {
    this.d = paramList;
  }
  
  public final void setSize(int paramInt) {
    this.b = paramInt;
  }
  
  public final void setTotalSize(int paramInt) {
    this.a = paramInt;
  }
  
  public final String toString() {
    int j = this.tag;
    int m = this.status;
    String str = this.message;
    int k = this.b;
    FenceType fenceType = this.c;
    List<MonitoredStatusInfo> list = this.d;
    int i = this.a;
    return "MonitoredStatusByLocationResponse [tag=" + j + ", status=" + m + ", message=" + str + ", size=" + k + ", fenceType=" + fenceType + ", monitoredStatusInfos=" + list + ", totalSize = " + i + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\MonitoredStatusByLocationResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */