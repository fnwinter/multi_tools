package com.baidu.trace.api.fence;

import com.baidu.trace.model.BaseResponse;

public class AddMonitoredPersonResponse extends BaseResponse {
  private FenceType a;
  
  public AddMonitoredPersonResponse(int paramInt1, int paramInt2, String paramString, FenceType paramFenceType) {
    super(paramInt1, paramInt2, paramString);
    this.a = paramFenceType;
  }
  
  public FenceType getFenceType() {
    return this.a;
  }
  
  public void setFenceType(FenceType paramFenceType) {
    this.a = paramFenceType;
  }
  
  public String toString() {
    int i = this.tag;
    int j = this.status;
    String str = this.message;
    FenceType fenceType = this.a;
    return "AddMonitoredPersonResponse [tag = " + i + ", status = " + j + ", message = " + str + ", fenceType = " + fenceType + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\AddMonitoredPersonResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */