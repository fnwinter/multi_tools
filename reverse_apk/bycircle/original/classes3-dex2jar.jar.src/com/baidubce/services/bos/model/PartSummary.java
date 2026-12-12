package com.baidubce.services.bos.model;

import java.util.Date;

public class PartSummary {
  private String eTag;
  
  private Date lastModified;
  
  private int partNumber;
  
  private long size;
  
  public String getETag() {
    return this.eTag;
  }
  
  public Date getLastModified() {
    return this.lastModified;
  }
  
  public int getPartNumber() {
    return this.partNumber;
  }
  
  public long getSize() {
    return this.size;
  }
  
  public void setETag(String paramString) {
    this.eTag = paramString;
  }
  
  public void setLastModified(Date paramDate) {
    this.lastModified = paramDate;
  }
  
  public void setPartNumber(int paramInt) {
    this.partNumber = paramInt;
  }
  
  public void setSize(long paramLong) {
    this.size = paramLong;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\PartSummary.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */