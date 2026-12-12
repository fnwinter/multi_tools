package com.baidubce.services.bos.model;

import com.baidubce.util.CheckUtils;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

public class ObjectMetadata {
  private long appendOffset;
  
  private String bceContentSha256;
  
  private String cacheControl;
  
  private String contentDisposition;
  
  private String contentEncoding;
  
  private long contentLength = -1L;
  
  private String contentMd5;
  
  private String contentRange;
  
  private String contentType;
  
  private String eTag;
  
  private String expires;
  
  private long instanceLength = -1L;
  
  private Date lastModified;
  
  private String objectType;
  
  private String storageClass;
  
  private Map<String, String> userMetadata = new HashMap<>();
  
  public ObjectMetadata() {}
  
  public ObjectMetadata(ObjectMetadata paramObjectMetadata) {
    if (paramObjectMetadata.userMetadata != null)
      this.userMetadata = new HashMap<>(paramObjectMetadata.userMetadata); 
    setBceContentSha256(paramObjectMetadata.getBceContentSha256());
    setContentDisposition(paramObjectMetadata.getContentDisposition());
    setContentEncoding(paramObjectMetadata.getContentEncoding());
    setContentLength(paramObjectMetadata.getContentLength());
    setContentMd5(paramObjectMetadata.getContentMd5());
    setContentType(paramObjectMetadata.getContentType());
    setETag(paramObjectMetadata.getETag());
    setInstanceLength(paramObjectMetadata.getInstanceLength());
    setLastModified(paramObjectMetadata.getLastModified());
    setExpires(paramObjectMetadata.getExpires());
    setAppendOffset(paramObjectMetadata.getAppendOffset());
    setObjectType(paramObjectMetadata.getObjectType());
    setCacheControl(paramObjectMetadata.getCacheControl());
    setStorageClass(paramObjectMetadata.getStorageClass());
  }
  
  public void addUserMetadata(String paramString1, String paramString2) {
    this.userMetadata.put(paramString1, paramString2);
  }
  
  public long getAppendOffset() {
    return this.appendOffset;
  }
  
  public String getBceContentSha256() {
    return this.bceContentSha256;
  }
  
  public String getCacheControl() {
    return this.cacheControl;
  }
  
  public String getContentDisposition() {
    return this.contentDisposition;
  }
  
  public String getContentEncoding() {
    return this.contentEncoding;
  }
  
  public long getContentLength() {
    return this.contentLength;
  }
  
  public String getContentMd5() {
    return this.contentMd5;
  }
  
  public String getContentRange() {
    return this.contentRange;
  }
  
  public String getContentType() {
    return this.contentType;
  }
  
  public String getETag() {
    return this.eTag;
  }
  
  public String getExpires() {
    return this.expires;
  }
  
  public long getInstanceLength() {
    return this.instanceLength;
  }
  
  public Date getLastModified() {
    return this.lastModified;
  }
  
  public String getObjectType() {
    return this.objectType;
  }
  
  public String getStorageClass() {
    return this.storageClass;
  }
  
  public String getUserMetaDataOf(String paramString) {
    Map<String, String> map = this.userMetadata;
    if (map == null) {
      paramString = null;
    } else {
      paramString = map.get(paramString);
    } 
    return paramString;
  }
  
  public Map<String, String> getUserMetadata() {
    return this.userMetadata;
  }
  
  public void setAppendOffset(long paramLong) {
    this.appendOffset = paramLong;
  }
  
  public void setBceContentSha256(String paramString) {
    this.bceContentSha256 = paramString;
  }
  
  public void setCacheControl(String paramString) {
    this.cacheControl = paramString;
  }
  
  public void setContentDisposition(String paramString) {
    this.contentDisposition = paramString;
  }
  
  public void setContentEncoding(String paramString) {
    this.contentEncoding = paramString;
  }
  
  public void setContentLength(long paramLong) {
    this.contentLength = paramLong;
  }
  
  public void setContentMd5(String paramString) {
    this.contentMd5 = paramString;
  }
  
  public void setContentRange(String paramString) {
    this.contentRange = paramString;
  }
  
  public void setContentType(String paramString) {
    this.contentType = paramString;
  }
  
  public void setETag(String paramString) {
    this.eTag = paramString;
  }
  
  public void setExpires(String paramString) {
    this.expires = paramString;
  }
  
  public void setInstanceLength(long paramLong) {
    this.instanceLength = paramLong;
  }
  
  public void setLastModified(Date paramDate) {
    this.lastModified = paramDate;
  }
  
  public void setObjectType(String paramString) {
    this.objectType = paramString;
  }
  
  public void setStorageClass(String paramString) {
    this.storageClass = paramString;
  }
  
  public void setUserMetadata(Map<String, String> paramMap) {
    CheckUtils.isNotNull(paramMap, "userMetadata should not be null.");
    this.userMetadata = paramMap;
  }
  
  public String toString() {
    StringBuilder stringBuilder = new StringBuilder("ObjectMetadata [userMetadata=");
    stringBuilder.append(this.userMetadata);
    if (this.bceContentSha256 != null)
      stringBuilder.append(", bceContentSha256=").append(this.bceContentSha256); 
    if (this.contentDisposition != null)
      stringBuilder.append(", contentDisposition=").append(this.contentDisposition); 
    if (this.contentEncoding != null)
      stringBuilder.append(", contentEncoding=").append(this.contentEncoding); 
    if (this.contentLength >= 0L)
      stringBuilder.append(", contentLength=").append(this.contentLength); 
    if (this.contentMd5 != null)
      stringBuilder.append(", contentMd5=").append(this.contentMd5); 
    if (this.contentType != null)
      stringBuilder.append(", contentType=").append(this.contentType); 
    if (this.eTag != null)
      stringBuilder.append(", eTag=").append(this.eTag); 
    if (this.instanceLength >= 0L)
      stringBuilder.append(", instanceLength=").append(this.instanceLength); 
    if (this.lastModified != null)
      stringBuilder.append(", lastModified=").append(this.lastModified); 
    if (this.cacheControl != null)
      stringBuilder.append(", cacheControl=").append(this.cacheControl); 
    if (this.storageClass != null)
      stringBuilder.append(", storageClass=").append(this.storageClass); 
    stringBuilder.append(']');
    return stringBuilder.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\ObjectMetadata.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */