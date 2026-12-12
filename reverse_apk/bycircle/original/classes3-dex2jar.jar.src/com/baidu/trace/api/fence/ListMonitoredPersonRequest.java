package com.baidu.trace.api.fence;

import com.baidu.trace.model.BaseRequest;

public class ListMonitoredPersonRequest extends BaseRequest {
  private int a;
  
  private FenceType b;
  
  private int c;
  
  private int d;
  
  public ListMonitoredPersonRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
  }
  
  public int getFenceId() {
    return this.a;
  }
  
  public FenceType getFenceType() {
    return this.b;
  }
  
  public int getPageIndex() {
    return this.c;
  }
  
  public int getPageSize() {
    return this.d;
  }
  
  public void setFenceId(int paramInt) {
    this.a = paramInt;
  }
  
  public void setFenceType(FenceType paramFenceType) {
    this.b = paramFenceType;
  }
  
  public void setPageIndex(int paramInt) {
    this.c = paramInt;
  }
  
  public void setPageSize(int paramInt) {
    this.d = paramInt;
  }
  
  public String toString() {
    int m = this.tag;
    long l = this.serviceId;
    int i = this.a;
    FenceType fenceType = this.b;
    int j = this.c;
    int k = this.d;
    return "ListMonitoredPersonRequest [tag = " + m + ", serviceId = " + l + ", fenceId = " + i + ", fenceType = " + fenceType + ", pageIndex = " + j + ", pageSize = " + k + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\ListMonitoredPersonRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */