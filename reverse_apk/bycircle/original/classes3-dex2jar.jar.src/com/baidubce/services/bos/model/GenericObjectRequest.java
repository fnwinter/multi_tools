package com.baidubce.services.bos.model;

import com.baidubce.util.CheckUtils;

public abstract class GenericObjectRequest extends GenericBucketRequest {
  private static final int MAX_OBJECT_KEY_LENGTH = 1024;
  
  private static final int MIN_OBJECT_KEY_LENGTH = 0;
  
  private String key;
  
  public GenericObjectRequest() {}
  
  public GenericObjectRequest(String paramString1, String paramString2) {
    super(paramString1);
    setKey(paramString2);
  }
  
  public String getKey() {
    return this.key;
  }
  
  public void setKey(String paramString) {
    CheckUtils.isNotNull(paramString, "key should not be null.");
    if (paramString.length() >= 0) {
      if (paramString.length() <= 1024) {
        this.key = paramString;
        return;
      } 
      throw new IllegalArgumentException("Invalid objectKey:" + paramString + ". objectKey should not be greater than 1024.");
    } 
    throw new IllegalArgumentException("Invalid objectKey:" + paramString + ". objectKey should not be less than 0.");
  }
  
  public abstract GenericObjectRequest withKey(String paramString);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\GenericObjectRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */