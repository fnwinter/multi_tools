package com.baidubce.services.sts.model;

import com.baidubce.model.AbstractBceResponse;
import java.util.Date;

public class GetSessionTokenResponse extends AbstractBceResponse {
  private String accessKeyId;
  
  private Date expiration;
  
  private String secretAccessKey;
  
  private String sessionToken;
  
  public String getAccessKeyId() {
    return this.accessKeyId;
  }
  
  public Date getExpiration() {
    return this.expiration;
  }
  
  public String getSecretAccessKey() {
    return this.secretAccessKey;
  }
  
  public String getSessionToken() {
    return this.sessionToken;
  }
  
  public void setAccessKeyId(String paramString) {
    this.accessKeyId = paramString;
  }
  
  public void setExpiration(Date paramDate) {
    this.expiration = paramDate;
  }
  
  public void setSecretAccessKey(String paramString) {
    this.secretAccessKey = paramString;
  }
  
  public void setSessionToken(String paramString) {
    this.sessionToken = paramString;
  }
  
  public String toString() {
    StringBuilder stringBuilder = new StringBuilder("Credentials{accessKeyId='");
    stringBuilder.append(this.accessKeyId).append("', secretAccessKey='");
    stringBuilder.append(this.secretAccessKey).append("', sessionToken='");
    stringBuilder.append(this.sessionToken).append("', expiration=");
    stringBuilder.append(this.expiration);
    stringBuilder.append('}');
    return stringBuilder.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\sts\model\GetSessionTokenResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */