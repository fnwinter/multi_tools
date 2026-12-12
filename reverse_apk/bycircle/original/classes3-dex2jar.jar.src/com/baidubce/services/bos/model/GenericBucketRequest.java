package com.baidubce.services.bos.model;

import com.baidubce.model.AbstractBceRequest;
import com.baidubce.util.CheckUtils;

public abstract class GenericBucketRequest extends AbstractBceRequest {
  private static final int MAX_BUCKET_NAME_LENGTH = 63;
  
  private static final int MIN_BUCKET_NAME_LENGTH = 3;
  
  private String bucketName;
  
  public GenericBucketRequest() {}
  
  public GenericBucketRequest(String paramString) {
    setBucketName(paramString);
  }
  
  private static boolean isLowercaseOrDigit(char paramChar) {
    return (Character.isDigit(paramChar) || (paramChar >= 'a' && paramChar <= 'z'));
  }
  
  public String getBucketName() {
    return this.bucketName;
  }
  
  public void setBucketName(String paramString) {
    CheckUtils.isNotNull(paramString, "bucketName should not be null.");
    paramString = paramString.trim();
    if (paramString.length() >= 3) {
      if (paramString.length() <= 63) {
        if (isLowercaseOrDigit(paramString.charAt(0))) {
          if (isLowercaseOrDigit(paramString.charAt(paramString.length() - 1))) {
            byte b = 1;
            while (b < paramString.length() - 1) {
              char c = paramString.charAt(b);
              if (isLowercaseOrDigit(c) || c == '-') {
                b++;
                continue;
              } 
              throw new IllegalArgumentException("Invalid bucketName:" + paramString + ". bucketName should contain only lowercase leters, digits and hyphens(-).");
            } 
            this.bucketName = paramString;
            return;
          } 
          throw new IllegalArgumentException("Invalid bucketName:" + paramString + ". bucketName should end with a lowercase letter or digit.");
        } 
        throw new IllegalArgumentException("Invalid bucketName:" + paramString + ". bucketName should start with a lowercase letter or digit.");
      } 
      throw new IllegalArgumentException("Invalid bucketName:" + paramString + ". bucketName should not be greater than 63.");
    } 
    throw new IllegalArgumentException("Invalid bucketNamse:" + paramString + ". bucketName should not be less than 3.");
  }
  
  public abstract GenericBucketRequest withBucketName(String paramString);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\GenericBucketRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */