package com.baidubce.auth;

import com.baidubce.util.CheckUtils;

public class DefaultBceSessionCredentials extends DefaultBceCredentials implements BceSessionCredentials {
  private final String sessionToken;
  
  public DefaultBceSessionCredentials(String paramString1, String paramString2, String paramString3) {
    super(paramString1, paramString2);
    CheckUtils.isNotNull(paramString3, "token should not be null.");
    CheckUtils.checkArgument(paramString3.isEmpty() ^ true, "token should not be empty.");
    this.sessionToken = paramString3;
  }
  
  public String getSessionToken() {
    return this.sessionToken;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\auth\DefaultBceSessionCredentials.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */