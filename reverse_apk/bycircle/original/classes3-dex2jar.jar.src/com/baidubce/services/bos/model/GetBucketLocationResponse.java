package com.baidubce.services.bos.model;

public class GetBucketLocationResponse extends BosResponse {
  private String locationConstraint = "";
  
  public String getLocationConstraint() {
    return this.locationConstraint;
  }
  
  public void setLocationConstraint(String paramString) {
    this.locationConstraint = paramString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\GetBucketLocationResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */