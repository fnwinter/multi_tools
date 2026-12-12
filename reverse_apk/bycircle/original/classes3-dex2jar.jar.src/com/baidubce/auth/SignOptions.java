package com.baidubce.auth;

import java.util.Date;
import java.util.Set;

public class SignOptions {
  public static final SignOptions DEFAULT = new SignOptions();
  
  public static final int DEFAULT_EXPIRATION_IN_SECONDS = 1800;
  
  private int expirationInSeconds = 1800;
  
  private Set<String> headersToSign = null;
  
  private Date timestamp = null;
  
  public int getExpirationInSeconds() {
    return this.expirationInSeconds;
  }
  
  public Set<String> getHeadersToSign() {
    return this.headersToSign;
  }
  
  public Date getTimestamp() {
    return this.timestamp;
  }
  
  public void setExpirationInSeconds(int paramInt) {
    this.expirationInSeconds = paramInt;
  }
  
  public void setHeadersToSign(Set<String> paramSet) {
    this.headersToSign = paramSet;
  }
  
  public void setTimestamp(Date paramDate) {
    this.timestamp = paramDate;
  }
  
  public String toString() {
    return "SignOptions [\n  headersToSign=" + this.headersToSign + ",\n  timestamp=" + this.timestamp + ",\n  expirationInSeconds=" + this.expirationInSeconds + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\auth\SignOptions.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */