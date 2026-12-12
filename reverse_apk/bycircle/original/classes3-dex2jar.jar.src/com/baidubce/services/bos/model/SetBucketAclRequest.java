package com.baidubce.services.bos.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.model.AbstractBceRequest;
import java.util.List;

public class SetBucketAclRequest extends GenericBucketRequest {
  private List<Grant> accessControlList;
  
  private CannedAccessControlList cannedAcl;
  
  public SetBucketAclRequest(String paramString, CannedAccessControlList paramCannedAccessControlList) {
    super(paramString);
    setCannedAcl(paramCannedAccessControlList);
  }
  
  public SetBucketAclRequest(String paramString, List<Grant> paramList) {
    super(paramString);
    setAccessControlList(paramList);
  }
  
  public List<Grant> getAccessControlList() {
    return this.accessControlList;
  }
  
  public CannedAccessControlList getCannedAcl() {
    return this.cannedAcl;
  }
  
  public void setAccessControlList(List<Grant> paramList) {
    this.accessControlList = paramList;
  }
  
  public void setCannedAcl(CannedAccessControlList paramCannedAccessControlList) {
    this.cannedAcl = paramCannedAccessControlList;
  }
  
  public SetBucketAclRequest withAccessControlList(List<Grant> paramList) {
    setAccessControlList(paramList);
    return this;
  }
  
  public SetBucketAclRequest withBucketName(String paramString) {
    setBucketName(paramString);
    return this;
  }
  
  public SetBucketAclRequest withCannedAcl(CannedAccessControlList paramCannedAccessControlList) {
    setCannedAcl(paramCannedAccessControlList);
    return this;
  }
  
  public SetBucketAclRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\SetBucketAclRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */