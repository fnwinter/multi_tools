package com.baidubce.services.bos.model;

import java.util.List;

public class GetBucketAclResponse extends BosResponse {
  public static final int MAX_SUPPORTED_ACL_VERSION = 1;
  
  private List<Grant> accessControlList;
  
  private Grantee owner;
  
  private int version = 1;
  
  public List<Grant> getAccessControlList() {
    return this.accessControlList;
  }
  
  public Grantee getOwner() {
    return this.owner;
  }
  
  public int getVersion() {
    return this.version;
  }
  
  public void setAccessControlList(List<Grant> paramList) {
    this.accessControlList = paramList;
  }
  
  public void setOwner(Grantee paramGrantee) {
    this.owner = paramGrantee;
  }
  
  public void setVersion(int paramInt) {
    this.version = paramInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\GetBucketAclResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */