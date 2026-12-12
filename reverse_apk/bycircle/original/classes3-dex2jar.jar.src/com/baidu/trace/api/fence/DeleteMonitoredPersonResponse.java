package com.baidu.trace.api.fence;

import com.baidu.trace.model.BaseResponse;

public class DeleteMonitoredPersonResponse extends BaseResponse {
  private FenceType a;
  
  public DeleteMonitoredPersonResponse(int paramInt1, int paramInt2, String paramString, FenceType paramFenceType) {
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
    int j = this.tag;
    int i = this.status;
    String str = this.message;
    FenceType fenceType = this.a;
    return "DeleteMonitoredPersonResponse [tag = " + j + ", status = " + i + ", message = " + str + ", fenceType = " + fenceType + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\DeleteMonitoredPersonResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */