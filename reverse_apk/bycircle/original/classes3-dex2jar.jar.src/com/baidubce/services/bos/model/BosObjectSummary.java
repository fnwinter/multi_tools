package com.baidubce.services.bos.model;

import com.baidubce.model.User;
import java.util.Date;

public class BosObjectSummary {
  protected String bucketName;
  
  protected String eTag;
  
  protected String key;
  
  protected Date lastModified;
  
  protected User owner;
  
  protected long size;
  
  protected String storageClass;
  
  public String getBucketName() {
    return this.bucketName;
  }
  
  public String getETag() {
    return this.eTag;
  }
  
  public String getKey() {
    return this.key;
  }
  
  public Date getLastModified() {
    return this.lastModified;
  }
  
  public User getOwner() {
    return this.owner;
  }
  
  public long getSize() {
    return this.size;
  }
  
  public String getStorageClass() {
    return this.storageClass;
  }
  
  public void setBucketName(String paramString) {
    this.bucketName = paramString;
  }
  
  public void setETag(String paramString) {
    this.eTag = paramString;
  }
  
  public void setKey(String paramString) {
    this.key = paramString;
  }
  
  public void setLastModified(Date paramDate) {
    this.lastModified = paramDate;
  }
  
  public void setOwner(User paramUser) {
    this.owner = paramUser;
  }
  
  public void setSize(long paramLong) {
    this.size = paramLong;
  }
  
  public void setStorageClass(String paramString) {
    this.storageClass = paramString;
  }
  
  public String toString() {
    return "BosObjectSummary [\n  bucketName=" + this.bucketName + ", \n  key=" + this.key + ", \n  eTag=" + this.eTag + ", \n  size=" + this.size + ", \n  lastModified=" + this.lastModified + ", \n  owner=" + this.owner + ", \n  storageClass=" + this.storageClass + "\n]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\BosObjectSummary.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */