package com.baidu.trace.api.bos;

import com.baidubce.services.bos.model.ObjectMetadata;

public final class BosPutObjectResponse extends BosObjectResponse {
  private String c;
  
  private ObjectMetadata d = null;
  
  public BosPutObjectResponse() {}
  
  public BosPutObjectResponse(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
  }
  
  public final String getETag() {
    return this.c;
  }
  
  public final ObjectMetadata getMetaData() {
    return this.d;
  }
  
  public final void setETag(String paramString) {
    this.c = paramString;
  }
  
  public final void setMetaData(ObjectMetadata paramObjectMetadata) {
    this.d = paramObjectMetadata;
  }
  
  public final String toString() {
    String str1;
    ObjectMetadata objectMetadata = this.d;
    if (objectMetadata != null) {
      str1 = objectMetadata.toString();
    } else {
      str1 = "";
    } 
    int i = this.tag;
    int j = this.status;
    String str4 = this.message;
    BosObjectType bosObjectType = this.a;
    String str3 = this.b;
    String str2 = this.c;
    return "BosPutObjectResponse [tag=" + i + ", status=" + j + ", message=" + str4 + ", objectType=" + bosObjectType + ", objectKey=" + str3 + ", eTag=" + str2 + ", metaData=" + str1 + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\bos\BosPutObjectResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */