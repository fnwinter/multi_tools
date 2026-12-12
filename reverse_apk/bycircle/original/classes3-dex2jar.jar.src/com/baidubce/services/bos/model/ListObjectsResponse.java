package com.baidubce.services.bos.model;

import java.util.ArrayList;
import java.util.List;

public class ListObjectsResponse extends BosResponse {
  private String bucketName;
  
  private List<String> commonPrefixes;
  
  private List<BosObjectSummary> contents = new ArrayList<>();
  
  private String delimiter;
  
  private boolean isTruncated;
  
  private String marker;
  
  private int maxKeys;
  
  private String nextMarker;
  
  private String prefix;
  
  public String getBucketName() {
    return this.bucketName;
  }
  
  public List<String> getCommonPrefixes() {
    return this.commonPrefixes;
  }
  
  public List<BosObjectSummary> getContents() {
    return this.contents;
  }
  
  public String getDelimiter() {
    return this.delimiter;
  }
  
  public String getMarker() {
    return this.marker;
  }
  
  public int getMaxKeys() {
    return this.maxKeys;
  }
  
  public String getNextMarker() {
    return this.nextMarker;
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
  
  public void setContents(List<BosObjectSummary> paramList) {
    this.contents = paramList;
  }
  
  public void setDelimiter(String paramString) {
    this.delimiter = paramString;
  }
  
  public void setMarker(String paramString) {
    this.marker = paramString;
  }
  
  public void setMaxKeys(int paramInt) {
    this.maxKeys = paramInt;
  }
  
  public void setNextMarker(String paramString) {
    this.nextMarker = paramString;
  }
  
  public void setPrefix(String paramString) {
    this.prefix = paramString;
  }
  
  public void setTruncated(boolean paramBoolean) {
    this.isTruncated = paramBoolean;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\ListObjectsResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */