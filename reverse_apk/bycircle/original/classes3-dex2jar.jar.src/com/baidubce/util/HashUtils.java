package com.baidubce.util;

import com.baidubce.BceClientException;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.Charset;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

public class HashUtils {
  private static final Charset UTF8 = Charset.forName("UTF-8");
  
  public static byte[] computeHash(InputStream paramInputStream, MessageDigest paramMessageDigest) throws IOException {
    // Byte code:
    //   0: sipush #16384
    //   3: newarray byte
    //   5: astore_3
    //   6: aload_0
    //   7: aload_3
    //   8: iconst_0
    //   9: sipush #16384
    //   12: invokevirtual read : ([BII)I
    //   15: istore_2
    //   16: iload_2
    //   17: iconst_m1
    //   18: if_icmpeq -> 31
    //   21: aload_1
    //   22: aload_3
    //   23: iconst_0
    //   24: iload_2
    //   25: invokevirtual update : ([BII)V
    //   28: goto -> 6
    //   31: aload_1
    //   32: invokevirtual digest : ()[B
    //   35: astore_1
    //   36: aload_0
    //   37: invokevirtual close : ()V
    //   40: aload_1
    //   41: areturn
    //   42: astore_0
    //   43: new com/baidubce/BceClientException
    //   46: dup
    //   47: ldc 'Fail to close InputStream.'
    //   49: aload_0
    //   50: invokespecial <init> : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   53: athrow
    //   54: astore_1
    //   55: aload_0
    //   56: invokevirtual close : ()V
    //   59: aload_1
    //   60: athrow
    //   61: astore_0
    //   62: new com/baidubce/BceClientException
    //   65: dup
    //   66: ldc 'Fail to close InputStream.'
    //   68: aload_0
    //   69: invokespecial <init> : (Ljava/lang/String;Ljava/lang/Throwable;)V
    //   72: athrow
    // Exception table:
    //   from	to	target	type
    //   0	6	54	finally
    //   6	16	54	finally
    //   21	28	54	finally
    //   31	36	54	finally
    //   36	40	42	java/lang/Exception
    //   55	59	61	java/lang/Exception
  }
  
  public static byte[] computeMd5Hash(InputStream paramInputStream) throws NoSuchAlgorithmException, IOException {
    return computeHash(paramInputStream, MessageDigest.getInstance("MD5"));
  }
  
  public static byte[] computeSha256Hash(InputStream paramInputStream) throws NoSuchAlgorithmException, IOException {
    return computeHash(paramInputStream, MessageDigest.getInstance("SHA-256"));
  }
  
  public static String sha256Hex(String paramString1, String paramString2) {
    try {
      Mac mac = Mac.getInstance("HmacSHA256");
      SecretKeySpec secretKeySpec = new SecretKeySpec();
      Charset charset = UTF8;
      this(paramString1.getBytes(charset), "HmacSHA256");
      mac.init(secretKeySpec);
      return new String(ConvertUtils.encodeHex(mac.doFinal(paramString2.getBytes(charset))));
    } catch (Exception exception) {
      throw new BceClientException("Fail to generate the signature", exception);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubc\\util\HashUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */