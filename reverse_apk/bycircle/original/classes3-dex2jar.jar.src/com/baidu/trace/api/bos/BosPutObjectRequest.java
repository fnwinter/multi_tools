package com.baidu.trace.api.bos;

import java.io.File;
import java.io.InputStream;

public final class BosPutObjectRequest extends BosObjectRequest {
  private File a;
  
  private InputStream b;
  
  private byte[] c;
  
  private String d;
  
  private long e = 0L;
  
  private BosPutObjectRequest(int paramInt, long paramLong, String paramString1, BosObjectType paramBosObjectType, File paramFile, InputStream paramInputStream, byte[] paramArrayOfbyte, String paramString2) {
    super(paramInt, paramLong, paramString1, paramBosObjectType);
    this.a = paramFile;
    this.b = paramInputStream;
    this.c = paramArrayOfbyte;
    this.d = paramString2;
  }
  
  public static BosPutObjectRequest buildByteArrayRequest(int paramInt, long paramLong, String paramString, BosObjectType paramBosObjectType, byte[] paramArrayOfbyte) {
    return new BosPutObjectRequest(paramInt, paramLong, paramString, paramBosObjectType, null, null, paramArrayOfbyte, null);
  }
  
  public static BosPutObjectRequest buildFileRequest(int paramInt, long paramLong, String paramString, BosObjectType paramBosObjectType, File paramFile) {
    return new BosPutObjectRequest(paramInt, paramLong, paramString, paramBosObjectType, paramFile, null, null, null);
  }
  
  public static BosPutObjectRequest buildStreamReqeust(int paramInt, long paramLong, String paramString, BosObjectType paramBosObjectType, InputStream paramInputStream) {
    return new BosPutObjectRequest(paramInt, paramLong, paramString, paramBosObjectType, null, paramInputStream, null, null);
  }
  
  public static BosPutObjectRequest buildStringRequest(int paramInt, long paramLong, String paramString1, BosObjectType paramBosObjectType, String paramString2) {
    return new BosPutObjectRequest(paramInt, paramLong, paramString1, paramBosObjectType, null, null, null, paramString2);
  }
  
  public final byte[] getByteArray() {
    return this.c;
  }
  
  public final File getFile() {
    return this.a;
  }
  
  public final long getObjectSize() {
    return this.e;
  }
  
  public final InputStream getStreamData() {
    return this.b;
  }
  
  public final String getStringData() {
    return this.d;
  }
  
  public final void setByteArray(byte[] paramArrayOfbyte) {
    this.c = paramArrayOfbyte;
  }
  
  public final void setFile(File paramFile) {
    this.a = paramFile;
  }
  
  public final void setObjectSize(long paramLong) {
    this.e = paramLong;
  }
  
  public final void setStreamData(InputStream paramInputStream) {
    this.b = paramInputStream;
  }
  
  public final void setStringData(String paramString) {
    this.d = paramString;
  }
  
  public final String toString() {
    StringBuffer stringBuffer = new StringBuffer("BosPutObjectRequest{file=");
    stringBuffer.append(this.a);
    stringBuffer.append(", streamData=").append(this.b);
    stringBuffer.append(", byteArray=");
    if (this.c == null) {
      stringBuffer.append("null");
    } else {
      stringBuffer.append('[');
      for (byte b = 0; b < this.c.length; b++) {
        String str;
        if (b == 0) {
          str = "";
        } else {
          str = ", ";
        } 
        stringBuffer.append(str).append(this.c[b]);
      } 
      stringBuffer.append(']');
    } 
    stringBuffer.append(", stringData='").append(this.d).append("', objectSize=");
    stringBuffer.append(this.e);
    stringBuffer.append('}');
    return stringBuffer.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\bos\BosPutObjectRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */