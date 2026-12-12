package com.baidubce.services.bos.model;

import com.baidubce.model.User;
import java.util.Date;

public class MultipartUploadSummary {
  private Date initiated;
  
  private String key;
  
  private User owner;
  
  private String storageClass;
  
  private String uploadId;
  
  public Date getInitiated() {
    return this.initiated;
  }
  
  public String getKey() {
    return this.key;
  }
  
  public User getOwner() {
    return this.owner;
  }
  
  public String getStorageClass() {
    return this.storageClass;
  }
  
  public String getUploadId() {
    return this.uploadId;
  }
  
  public void setInitiated(Date paramDate) {
    this.initiated = paramDate;
  }
  
  public void setKey(String paramString) {
    this.key = paramString;
  }
  
  public void setOwner(User paramUser) {
    this.owner = paramUser;
  }
  
  public void setStorageClass(String paramString) {
    this.storageClass = paramString;
  }
  
  public void setUploadId(String paramString) {
    this.uploadId = paramString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\MultipartUploadSummary.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */