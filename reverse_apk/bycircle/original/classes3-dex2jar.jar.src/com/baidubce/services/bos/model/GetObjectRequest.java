package com.baidubce.services.bos.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.model.AbstractBceRequest;
import com.baidubce.util.CheckUtils;

public class GetObjectRequest extends GenericObjectRequest {
  private long[] range;
  
  public GetObjectRequest() {}
  
  public GetObjectRequest(String paramString1, String paramString2) {
    super(paramString1, paramString2);
  }
  
  public long[] getRange() {
    long[] arrayOfLong = this.range;
    if (arrayOfLong == null) {
      arrayOfLong = null;
    } else {
      arrayOfLong = (long[])arrayOfLong.clone();
    } 
    return arrayOfLong;
  }
  
  public void setRange(long paramLong1, long paramLong2) {
    boolean bool;
    if (paramLong1 >= 0L) {
      bool = true;
    } else {
      bool = false;
    } 
    CheckUtils.checkArgument(bool, "start should be non-negative.");
    if (paramLong1 <= paramLong2) {
      bool = true;
    } else {
      bool = false;
    } 
    CheckUtils.checkArgument(bool, "start should not be greater than end");
    this.range = new long[] { paramLong1, paramLong2 };
  }
  
  public GetObjectRequest withBucketName(String paramString) {
    setBucketName(paramString);
    return this;
  }
  
  public GetObjectRequest withKey(String paramString) {
    setKey(paramString);
    return this;
  }
  
  public GetObjectRequest withRange(long paramLong1, long paramLong2) {
    setRange(paramLong1, paramLong2);
    return this;
  }
  
  public GetObjectRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\GetObjectRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */