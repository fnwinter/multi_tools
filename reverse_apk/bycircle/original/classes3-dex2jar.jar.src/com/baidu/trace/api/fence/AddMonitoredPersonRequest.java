package com.baidu.trace.api.fence;

import com.baidu.trace.model.BaseRequest;

public class AddMonitoredPersonRequest extends BaseRequest {
  private int a;
  
  private String b;
  
  private FenceType c;
  
  private AddMonitoredPersonRequest(int paramInt1, long paramLong, int paramInt2, String paramString, FenceType paramFenceType) {
    super(paramInt1, paramLong);
    this.a = paramInt2;
    this.b = paramString;
    this.c = paramFenceType;
  }
  
  public static AddMonitoredPersonRequest buildServerRequest(int paramInt1, long paramLong, int paramInt2, String paramString) {
    return new AddMonitoredPersonRequest(paramInt1, paramLong, paramInt2, paramString, FenceType.server);
  }
  
  public int getFenceId() {
    return this.a;
  }
  
  public FenceType getFenceType() {
    return this.c;
  }
  
  public String getMonitoredPerson() {
    return this.b;
  }
  
  public void setFenceId(int paramInt) {
    this.a = paramInt;
  }
  
  public void setFenceType(FenceType paramFenceType) {
    this.c = paramFenceType;
  }
  
  public void setMonitoredPerson(String paramString) {
    this.b = paramString;
  }
  
  public String toString() {
    int j = this.tag;
    long l = this.serviceId;
    int i = this.a;
    String str = this.b;
    FenceType fenceType = this.c;
    return "AddMonitoredPersonRequest [tag = " + j + ", serviceId = " + l + ", fenceId = " + i + ", monitoredPerson = " + str + ", fenceType = " + fenceType + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\AddMonitoredPersonRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */