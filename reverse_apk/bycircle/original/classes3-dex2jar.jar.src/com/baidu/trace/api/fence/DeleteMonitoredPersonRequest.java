package com.baidu.trace.api.fence;

import com.baidu.trace.model.BaseRequest;

public class DeleteMonitoredPersonRequest extends BaseRequest {
  private int a;
  
  private String b;
  
  private FenceType c;
  
  public DeleteMonitoredPersonRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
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
    int i = this.tag;
    long l = this.serviceId;
    int j = this.a;
    String str = this.b;
    FenceType fenceType = this.c;
    return "DeleteMonitoredPersonRequest [tag = " + i + ", serviceId = " + l + ", fenceId = " + j + ", monitoredPerson = " + str + ", fenceType = " + fenceType + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\DeleteMonitoredPersonRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */