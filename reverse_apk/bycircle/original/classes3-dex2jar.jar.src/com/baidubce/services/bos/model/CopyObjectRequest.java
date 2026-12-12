package com.baidubce.services.bos.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.model.AbstractBceRequest;
import com.baidubce.util.CheckUtils;

public class CopyObjectRequest extends GenericObjectRequest {
  private String eTag;
  
  private String modifiedSinceConstraint;
  
  private ObjectMetadata newObjectMetadata = null;
  
  private String noneMatchETagConstraint;
  
  private String sourceBucketName;
  
  private String sourceKey;
  
  private String storageClass;
  
  private String unmodifiedSinceConstraint;
  
  public CopyObjectRequest(String paramString1, String paramString2, String paramString3, String paramString4) {
    super(paramString3, paramString4);
    setSourceBucketName(paramString1);
    setSourceKey(paramString2);
  }
  
  public String getETag() {
    return this.eTag;
  }
  
  public String getModifiedSinceConstraint() {
    return this.modifiedSinceConstraint;
  }
  
  public ObjectMetadata getNewObjectMetadata() {
    return this.newObjectMetadata;
  }
  
  public String getNoneMatchETagConstraint() {
    return this.noneMatchETagConstraint;
  }
  
  public String getSourceBucketName() {
    return this.sourceBucketName;
  }
  
  public String getSourceKey() {
    return this.sourceKey;
  }
  
  public String getStorageClass() {
    return this.storageClass;
  }
  
  public String getUnmodifiedSinceConstraint() {
    return this.unmodifiedSinceConstraint;
  }
  
  public void setETag(String paramString) {
    this.eTag = paramString;
  }
  
  public void setModifiedSinceConstraint(String paramString) {
    this.modifiedSinceConstraint = paramString;
  }
  
  public void setNewObjectMetadata(ObjectMetadata paramObjectMetadata) {
    this.newObjectMetadata = paramObjectMetadata;
  }
  
  public void setNoneMatchETagConstraint(String paramString) {
    this.noneMatchETagConstraint = paramString;
  }
  
  public void setSourceBucketName(String paramString) {
    CheckUtils.isNotNull(paramString, "sourceBucketName should not be null");
    this.sourceBucketName = paramString;
  }
  
  public void setSourceKey(String paramString) {
    CheckUtils.isNotNull(paramString, "sourceKey should not be null");
    this.sourceKey = paramString;
  }
  
  public void setStorageClass(String paramString) {
    this.storageClass = paramString;
  }
  
  public void setUnmodifiedSinceConstraint(String paramString) {
    this.unmodifiedSinceConstraint = paramString;
  }
  
  public CopyObjectRequest withBucketName(String paramString) {
    setBucketName(paramString);
    return this;
  }
  
  public CopyObjectRequest withETag(String paramString) {
    setETag(paramString);
    return this;
  }
  
  public CopyObjectRequest withKey(String paramString) {
    setKey(paramString);
    return this;
  }
  
  public CopyObjectRequest withModifiedSinceConstraint(String paramString) {
    setModifiedSinceConstraint(paramString);
    return this;
  }
  
  public CopyObjectRequest withNewObjectMetadata(ObjectMetadata paramObjectMetadata) {
    setNewObjectMetadata(paramObjectMetadata);
    return this;
  }
  
  public CopyObjectRequest withNoMatchingETagConstraint(String paramString) {
    setNoneMatchETagConstraint(paramString);
    return this;
  }
  
  public CopyObjectRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
  
  public CopyObjectRequest withSourceBucketName(String paramString) {
    setSourceBucketName(paramString);
    return this;
  }
  
  public CopyObjectRequest withSourceKey(String paramString) {
    setSourceKey(paramString);
    return this;
  }
  
  public CopyObjectRequest withStorageClass(String paramString) {
    setStorageClass(paramString);
    return this;
  }
  
  public CopyObjectRequest withUnmodifiedSinceConstraint(String paramString) {
    setUnmodifiedSinceConstraint(paramString);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\CopyObjectRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */