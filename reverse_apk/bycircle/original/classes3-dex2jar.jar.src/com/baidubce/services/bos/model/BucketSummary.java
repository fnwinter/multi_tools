package com.baidubce.services.bos.model;

import java.util.Date;

public class BucketSummary {
  private Date creationDate;
  
  private String location;
  
  private String name;
  
  public BucketSummary() {
    this.name = null;
    this.creationDate = null;
    this.location = null;
  }
  
  public BucketSummary(String paramString1, String paramString2) {
    this.creationDate = null;
    this.name = paramString1;
    this.location = paramString2;
  }
  
  public Date getCreationDate() {
    return this.creationDate;
  }
  
  public String getLocation() {
    return this.location;
  }
  
  public String getName() {
    return this.name;
  }
  
  public void setCreationDate(Date paramDate) {
    this.creationDate = paramDate;
  }
  
  public void setLocation(String paramString) {
    this.location = paramString;
  }
  
  public void setName(String paramString) {
    this.name = paramString;
  }
  
  public String toString() {
    return "Bucket [name=" + this.name + ", creationDate=" + this.creationDate + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\BucketSummary.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */