package com.baidubce.services.sts.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.model.AbstractBceRequest;

public class GetSessionTokenRequest extends AbstractBceRequest {
  private String acl;
  
  private Integer durationSeconds = Integer.valueOf(43200);
  
  public String getAcl() {
    return this.acl;
  }
  
  public Integer getDurationSeconds() {
    return this.durationSeconds;
  }
  
  public void setAcl(String paramString) {
    this.acl = paramString;
  }
  
  public void setDurationSeconds(Integer paramInteger) {
    this.durationSeconds = paramInteger;
  }
  
  public GetSessionTokenRequest withAcl(String paramString) {
    this.acl = paramString;
    return this;
  }
  
  public GetSessionTokenRequest withDurationSeconds(Integer paramInteger) {
    this.durationSeconds = paramInteger;
    return this;
  }
  
  public GetSessionTokenRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\sts\model\GetSessionTokenRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */