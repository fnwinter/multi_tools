package com.baidubce.services.bos.model;

import java.util.Date;

public class CopyObjectResponse extends BosResponse {
  private String eTag;
  
  private Date lastModified;
  
  public String getETag() {
    return this.eTag;
  }
  
  public Date getLastModified() {
    return this.lastModified;
  }
  
  public void setETag(String paramString) {
    this.eTag = paramString;
  }
  
  public void setLastModified(Date paramDate) {
    this.lastModified = paramDate;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\CopyObjectResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */