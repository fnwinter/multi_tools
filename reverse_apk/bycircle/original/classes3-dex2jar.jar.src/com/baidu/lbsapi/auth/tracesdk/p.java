package com.baidu.lbsapi.auth.tracesdk;

import android.text.TextUtils;
import java.nio.charset.StandardCharsets;
import java.security.KeyPair;
import javax.crypto.Cipher;

public final class p {
  private static KeyPair a;
  
  public static String a(String paramString) {
    if (!TextUtils.isEmpty(paramString) && a != null)
      try {
        Cipher cipher = Cipher.getInstance("RSA/ECB/PKCS1Padding");
        cipher.init(1, a.getPrivate());
        return b.a(cipher.doFinal(paramString.getBytes(StandardCharsets.UTF_8)), StandardCharsets.UTF_8.name());
      } catch (Exception exception) {
        exception.printStackTrace();
      }  
    return null;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\lbsapi\auth\tracesdk\p.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */