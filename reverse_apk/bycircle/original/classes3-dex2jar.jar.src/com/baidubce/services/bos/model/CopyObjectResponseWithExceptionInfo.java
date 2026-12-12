package com.baidubce.services.bos.model;

public class CopyObjectResponseWithExceptionInfo extends CopyObjectResponse {
  private String code;
  
  private String message;
  
  private String requestId;
  
  public String getCode() {
    return this.code;
  }
  
  public String getMessage() {
    return this.message;
  }
  
  public String getRequestId() {
    return this.requestId;
  }
  
  public void setCode(String paramString) {
    this.code = paramString;
  }
  
  public void setMessage(String paramString) {
    this.message = paramString;
  }
  
  public void setRequestId(String paramString) {
    this.requestId = paramString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\CopyObjectResponseWithExceptionInfo.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */