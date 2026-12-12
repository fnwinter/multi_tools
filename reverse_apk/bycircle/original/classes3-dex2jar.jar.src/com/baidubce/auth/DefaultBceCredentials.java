package com.baidubce.auth;

import com.baidubce.util.CheckUtils;

public class DefaultBceCredentials implements BceCredentials {
  private final String accessKeyId;
  
  private final String secretKey;
  
  public DefaultBceCredentials(String paramString1, String paramString2) {
    CheckUtils.isNotNull(paramString1, "accessKeyId should not be null.");
    CheckUtils.checkArgument(paramString1.isEmpty() ^ true, "accessKeyId should not be empty.");
    CheckUtils.isNotNull(paramString2, "secretKey should not be null.");
    CheckUtils.checkArgument(paramString2.isEmpty() ^ true, "secretKey should not be empty.");
    this.accessKeyId = paramString1;
    this.secretKey = paramString2;
  }
  
  public String getAccessKeyId() {
    return this.accessKeyId;
  }
  
  public String getSecretKey() {
    return this.secretKey;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\auth\DefaultBceCredentials.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */