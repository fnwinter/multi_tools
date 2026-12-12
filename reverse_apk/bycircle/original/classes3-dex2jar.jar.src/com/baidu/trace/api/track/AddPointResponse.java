package com.baidu.trace.api.track;

import com.baidu.trace.model.BaseResponse;

public class AddPointResponse extends BaseResponse {
  public AddPointResponse() {}
  
  public AddPointResponse(int paramInt) {
    this.tag = paramInt;
  }
  
  public AddPointResponse(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
  }
  
  public String toString() {
    StringBuffer stringBuffer = new StringBuffer("AddPointResponse{tag=");
    stringBuffer.append(this.tag);
    stringBuffer.append(", status=").append(this.status);
    stringBuffer.append(", message=").append(this.message).append("'}");
    return stringBuffer.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\AddPointResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */