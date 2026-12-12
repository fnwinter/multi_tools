package com.baidu.trace.api.bos;

import com.baidu.trace.model.BaseRequest;

public class BosObjectRequest extends BaseRequest {
  private String a = null;
  
  private BosObjectType b;
  
  public BosObjectRequest() {
    this.b = BosObjectType.image;
  }
  
  public BosObjectRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
    this.b = BosObjectType.image;
  }
  
  public BosObjectRequest(int paramInt, long paramLong, String paramString, BosObjectType paramBosObjectType) {
    super(paramInt, paramLong);
    BosObjectType bosObjectType = BosObjectType.image;
    this.a = paramString;
    this.b = paramBosObjectType;
  }
  
  public String getObjectKey() {
    return this.a;
  }
  
  public BosObjectType getObjectType() {
    return this.b;
  }
  
  public void setObjectKey(String paramString) {
    this.a = paramString;
  }
  
  public void setObjectType(BosObjectType paramBosObjectType) {
    this.b = paramBosObjectType;
  }
  
  public String toString() {
    StringBuffer stringBuffer = new StringBuffer("BosObjectRequest{objectKey='");
    stringBuffer.append(this.a).append("', objectType=");
    stringBuffer.append(this.b);
    stringBuffer.append('}');
    return stringBuffer.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\bos\BosObjectRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */