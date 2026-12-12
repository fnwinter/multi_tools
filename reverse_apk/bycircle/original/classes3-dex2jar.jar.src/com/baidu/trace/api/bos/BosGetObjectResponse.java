package com.baidu.trace.api.bos;

import com.baidubce.services.bos.model.ObjectMetadata;
import java.io.ByteArrayOutputStream;

public final class BosGetObjectResponse extends BosObjectResponse {
  private String c;
  
  private ObjectMetadata d = null;
  
  private ByteArrayOutputStream e = null;
  
  public BosGetObjectResponse() {}
  
  public BosGetObjectResponse(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
  }
  
  public final String getETag() {
    return this.c;
  }
  
  public final ObjectMetadata getMetaData() {
    return this.d;
  }
  
  public final ByteArrayOutputStream getObjectContent() {
    return this.e;
  }
  
  public final void setETag(String paramString) {
    this.c = paramString;
  }
  
  public final void setMetaData(ObjectMetadata paramObjectMetadata) {
    this.d = paramObjectMetadata;
  }
  
  public final void setObjectContent(ByteArrayOutputStream paramByteArrayOutputStream) {
    this.e = paramByteArrayOutputStream;
  }
  
  public final String toString() {
    boolean bool;
    String str1;
    ObjectMetadata objectMetadata = this.d;
    if (objectMetadata != null) {
      str1 = objectMetadata.toString();
    } else {
      str1 = "";
    } 
    ByteArrayOutputStream byteArrayOutputStream = this.e;
    if (byteArrayOutputStream != null) {
      bool = byteArrayOutputStream.size();
    } else {
      bool = false;
    } 
    int i = this.tag;
    int j = this.status;
    String str3 = this.message;
    BosObjectType bosObjectType = this.a;
    String str4 = this.b;
    String str2 = this.c;
    return "BosGetObjectResponse [tag=" + i + ", status=" + j + ", message=" + str3 + ", objectType=" + bosObjectType + ", objectKey=" + str4 + ", eTag=" + str2 + ", metaData=" + str1 + ", objectContent size=" + bool + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\bos\BosGetObjectResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */