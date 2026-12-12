package com.baidubce.services.bos.model;

import java.util.ArrayList;
import java.util.List;

public class ListMultipartUploadsResponse extends BosResponse {
  private String bucketName;
  
  private List<String> commonPrefixes;
  
  private String delimiter;
  
  private boolean isTruncated;
  
  private String keyMarker;
  
  private int maxUploads;
  
  private List<MultipartUploadSummary> multipartUploads;
  
  private String nextKeyMarker;
  
  private String prefix;
  
  public String getBucketName() {
    return this.bucketName;
  }
  
  public List<String> getCommonPrefixes() {
    return this.commonPrefixes;
  }
  
  public String getDelimiter() {
    return this.delimiter;
  }
  
  public String getKeyMarker() {
    return this.keyMarker;
  }
  
  public int getMaxUploads() {
    return this.maxUploads;
  }
  
  public List<MultipartUploadSummary> getMultipartUploads() {
    if (this.multipartUploads == null)
      this.multipartUploads = new ArrayList<>(); 
    return this.multipartUploads;
  }
  
  public String getNextKeyMarker() {
    return this.nextKeyMarker;
  }
  
  public String getPrefix() {
    return this.prefix;
  }
  
  public boolean isTruncated() {
    return this.isTruncated;
  }
  
  public void setBucketName(String paramString) {
    this.bucketName = paramString;
  }
  
  public void setCommonPrefixes(List<String> paramList) {
    this.commonPrefixes = paramList;
  }
  
  public void setDelimiter(String paramString) {
    this.delimiter = paramString;
  }
  
  public void setKeyMarker(String paramString) {
    this.keyMarker = paramString;
  }
  
  public void setMaxUploads(int paramInt) {
    this.maxUploads = paramInt;
  }
  
  public void setMultipartUploads(List<MultipartUploadSummary> paramList) {
    this.multipartUploads = paramList;
  }
  
  public void setNextKeyMarker(String paramString) {
    this.nextKeyMarker = paramString;
  }
  
  public void setPrefix(String paramString) {
    this.prefix = paramString;
  }
  
  public void setTruncated(boolean paramBoolean) {
    this.isTruncated = paramBoolean;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\ListMultipartUploadsResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */