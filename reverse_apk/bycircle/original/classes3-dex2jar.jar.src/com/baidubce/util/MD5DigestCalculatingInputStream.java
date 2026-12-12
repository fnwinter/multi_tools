package com.baidubce.util;

import java.io.FilterInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class MD5DigestCalculatingInputStream extends FilterInputStream {
  private MessageDigest digest = MessageDigest.getInstance("MD5");
  
  public MD5DigestCalculatingInputStream(InputStream paramInputStream) throws NoSuchAlgorithmException {
    super(paramInputStream);
  }
  
  public byte[] getMd5Digest() {
    return this.digest.digest();
  }
  
  public int read() throws IOException {
    int i = this.in.read();
    if (i != -1)
      this.digest.update((byte)i); 
    return i;
  }
  
  public int read(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) throws IOException {
    paramInt2 = this.in.read(paramArrayOfbyte, paramInt1, paramInt2);
    if (paramInt2 != -1)
      this.digest.update(paramArrayOfbyte, paramInt1, paramInt2); 
    return paramInt2;
  }
  
  public void reset() throws IOException {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: ldc 'MD5'
    //   5: invokestatic getInstance : (Ljava/lang/String;)Ljava/security/MessageDigest;
    //   8: putfield digest : Ljava/security/MessageDigest;
    //   11: goto -> 18
    //   14: astore_1
    //   15: goto -> 28
    //   18: aload_0
    //   19: getfield in : Ljava/io/InputStream;
    //   22: invokevirtual reset : ()V
    //   25: aload_0
    //   26: monitorexit
    //   27: return
    //   28: aload_0
    //   29: monitorexit
    //   30: aload_1
    //   31: athrow
    //   32: astore_1
    //   33: goto -> 18
    // Exception table:
    //   from	to	target	type
    //   2	11	32	java/security/NoSuchAlgorithmException
    //   2	11	14	finally
    //   18	25	14	finally
    //   28	30	14	finally
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubc\\util\MD5DigestCalculatingInputStream.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */