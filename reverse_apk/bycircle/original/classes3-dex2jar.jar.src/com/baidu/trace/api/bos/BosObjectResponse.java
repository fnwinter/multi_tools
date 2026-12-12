package com.baidu.trace.api.bos;

import com.baidu.trace.model.BaseResponse;

public class BosObjectResponse extends BaseResponse {
  protected BosObjectType a = BosObjectType.image;
  
  protected String b = "";
  
  public BosObjectResponse() {}
  
  public BosObjectResponse(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
  }
  
  public String getObjectKey() {
    return this.b;
  }
  
  public BosObjectType getObjectType() {
    return this.a;
  }
  
  public void setObjectKey(String paramString) {
    this.b = paramString;
  }
  
  public void setObjectType(BosObjectType paramBosObjectType) {
    this.a = paramBosObjectType;
  }
  
  public String toString() {
    int i = this.tag;
    int j = this.status;
    String str2 = this.message;
    BosObjectType bosObjectType = this.a;
    String str1 = this.b;
    return "BosObjectResponse [tag=" + i + ", status=" + j + ", message=" + str2 + ", objectType=" + bosObjectType + ", objectKey=" + str1 + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\bos\BosObjectResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */