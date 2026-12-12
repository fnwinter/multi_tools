package com.baidu.trace.api.entity;

import com.baidu.trace.model.BaseRequest;

public class LocRequest extends BaseRequest {
  public LocRequest() {}
  
  public LocRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
  }
  
  public LocRequest(long paramLong) {
    this.serviceId = paramLong;
  }
  
  public String toString() {
    StringBuffer stringBuffer = new StringBuffer("LocRequest{tag=");
    stringBuffer.append(this.tag);
    stringBuffer.append("serviceId=").append(this.serviceId);
    stringBuffer.append('}');
    return stringBuffer.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\entity\LocRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */