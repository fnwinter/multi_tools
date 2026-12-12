package com.baidubce.services.bos.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.model.AbstractBceRequest;
import com.baidubce.util.CheckUtils;
import java.io.File;
import java.io.InputStream;

public class AppendObjectRequest extends PutObjectRequest {
  private Long offset;
  
  public AppendObjectRequest(String paramString1, String paramString2, File paramFile) {
    this(paramString1, paramString2, paramFile, (InputStream)null, new ObjectMetadata());
    CheckUtils.isNotNull(paramFile, "file should not be null.");
  }
  
  public AppendObjectRequest(String paramString1, String paramString2, File paramFile, ObjectMetadata paramObjectMetadata) {
    this(paramString1, paramString2, paramFile, (InputStream)null, paramObjectMetadata);
    CheckUtils.isNotNull(paramFile, "file should not be null.");
    CheckUtils.isNotNull(paramObjectMetadata, "metadata should not be null.");
  }
  
  private AppendObjectRequest(String paramString1, String paramString2, File paramFile, InputStream paramInputStream, ObjectMetadata paramObjectMetadata) {
    super(paramString1, paramString2, paramFile, paramInputStream, paramObjectMetadata);
  }
  
  public AppendObjectRequest(String paramString1, String paramString2, InputStream paramInputStream) {
    this(paramString1, paramString2, (File)null, paramInputStream, new ObjectMetadata());
    CheckUtils.isNotNull(paramInputStream, "inputStream should not be null.");
  }
  
  public AppendObjectRequest(String paramString1, String paramString2, InputStream paramInputStream, ObjectMetadata paramObjectMetadata) {
    this(paramString1, paramString2, (File)null, paramInputStream, paramObjectMetadata);
    CheckUtils.isNotNull(paramInputStream, "inputStream should not be null.");
    CheckUtils.isNotNull(paramObjectMetadata, "metadata should not be null.");
  }
  
  public Long getOffset() {
    return this.offset;
  }
  
  public void setOffset(Long paramLong) {
    this.offset = paramLong;
  }
  
  public AppendObjectRequest withBucketName(String paramString) {
    setBucketName(paramString);
    return this;
  }
  
  public AppendObjectRequest withFile(File paramFile) {
    setFile(paramFile);
    return this;
  }
  
  public AppendObjectRequest withInputStream(InputStream paramInputStream) {
    setInputStream(paramInputStream);
    return this;
  }
  
  public AppendObjectRequest withKey(String paramString) {
    setKey(paramString);
    return this;
  }
  
  public AppendObjectRequest withObjectMetadata(ObjectMetadata paramObjectMetadata) {
    setObjectMetadata(paramObjectMetadata);
    return this;
  }
  
  public AppendObjectRequest withOffset(Long paramLong) {
    setOffset(paramLong);
    return this;
  }
  
  public AppendObjectRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\AppendObjectRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */