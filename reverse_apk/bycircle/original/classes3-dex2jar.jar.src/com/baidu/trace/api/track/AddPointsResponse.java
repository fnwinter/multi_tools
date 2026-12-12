package com.baidu.trace.api.track;

import com.baidu.trace.model.BaseResponse;

public class AddPointsResponse extends BaseResponse {
  private int a;
  
  private FailInfo b;
  
  public AddPointsResponse() {}
  
  public AddPointsResponse(int paramInt) {
    this.tag = paramInt;
  }
  
  public AddPointsResponse(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
  }
  
  public AddPointsResponse(int paramInt1, int paramInt2, String paramString, int paramInt3, FailInfo paramFailInfo) {
    super(paramInt1, paramInt2, paramString);
    this.a = paramInt3;
    this.b = paramFailInfo;
  }
  
  public FailInfo getFailInfo() {
    return this.b;
  }
  
  public int getSuccessNum() {
    return this.a;
  }
  
  public void setFailInfo(FailInfo paramFailInfo) {
    this.b = paramFailInfo;
  }
  
  public void setSuccessNum(int paramInt) {
    this.a = paramInt;
  }
  
  public String toString() {
    StringBuffer stringBuffer = new StringBuffer("AddPointsResponse{tag=");
    stringBuffer.append(this.tag);
    stringBuffer.append(", status=").append(this.status);
    stringBuffer.append(", message=").append(this.message).append("', successNum=");
    stringBuffer.append(this.a);
    stringBuffer.append(", failInfo=").append(this.b);
    stringBuffer.append('}');
    return stringBuffer.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\AddPointsResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */