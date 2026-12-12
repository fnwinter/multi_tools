package com.baidubce.services.bos.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.model.AbstractBceRequest;
import com.baidubce.util.CheckUtils;
import java.io.InputStream;

public class UploadPartRequest extends GenericUploadRequest {
  private InputStream inputStream;
  
  private String md5Digest;
  
  private int partNumber;
  
  private long partSize;
  
  public UploadPartRequest() {}
  
  public UploadPartRequest(String paramString1, String paramString2, String paramString3, int paramInt, long paramLong, InputStream paramInputStream) {
    super(paramString1, paramString2, paramString3);
    setPartNumber(paramInt);
    setPartSize(paramLong);
    setInputStream(paramInputStream);
  }
  
  public InputStream getInputStream() {
    return this.inputStream;
  }
  
  public String getMd5Digest() {
    return this.md5Digest;
  }
  
  public int getPartNumber() {
    return this.partNumber;
  }
  
  public long getPartSize() {
    return this.partSize;
  }
  
  public void setInputStream(InputStream paramInputStream) {
    CheckUtils.isNotNull(paramInputStream, "inputStream should not be null.");
    this.inputStream = paramInputStream;
  }
  
  public void setMd5Digest(String paramString) {
    this.md5Digest = paramString;
  }
  
  public void setPartNumber(int paramInt) {
    boolean bool;
    if (paramInt > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    CheckUtils.checkArgument(bool, "partNumber should be positive, but is %s", new Object[] { Integer.valueOf(paramInt) });
    this.partNumber = paramInt;
  }
  
  public void setPartSize(long paramLong) {
    boolean bool;
    if (paramLong >= 0L) {
      bool = true;
    } else {
      bool = false;
    } 
    CheckUtils.checkArgument(bool, "partSize should not be negative.");
    this.partSize = paramLong;
  }
  
  public UploadPartRequest withBucketName(String paramString) {
    setBucketName(paramString);
    return this;
  }
  
  public UploadPartRequest withInputStream(InputStream paramInputStream) {
    setInputStream(paramInputStream);
    return this;
  }
  
  public UploadPartRequest withKey(String paramString) {
    setKey(paramString);
    return this;
  }
  
  public UploadPartRequest withMD5Digest(String paramString) {
    setMd5Digest(paramString);
    return this;
  }
  
  public UploadPartRequest withPartNumber(int paramInt) {
    setPartNumber(paramInt);
    return this;
  }
  
  public UploadPartRequest withPartSize(long paramLong) {
    setPartSize(paramLong);
    return this;
  }
  
  public UploadPartRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
  
  public UploadPartRequest withUploadId(String paramString) {
    setUploadId(paramString);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\UploadPartRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */