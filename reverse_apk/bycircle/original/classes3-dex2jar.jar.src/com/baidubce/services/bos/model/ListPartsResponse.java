package com.baidubce.services.bos.model;

import com.baidubce.model.User;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class ListPartsResponse extends BosResponse {
  private String bucketName;
  
  private Date initiated;
  
  private boolean isTruncated;
  
  private String key;
  
  private Integer maxParts;
  
  private int nextPartNumberMarker;
  
  private User owner;
  
  private int partNumberMarker;
  
  private List<PartSummary> parts;
  
  private String storageClass;
  
  private String uploadId;
  
  public String getBucketName() {
    return this.bucketName;
  }
  
  public Date getInitiated() {
    return this.initiated;
  }
  
  public String getKey() {
    return this.key;
  }
  
  public Integer getMaxParts() {
    return this.maxParts;
  }
  
  public int getNextPartNumberMarker() {
    return this.nextPartNumberMarker;
  }
  
  public User getOwner() {
    return this.owner;
  }
  
  public int getPartNumberMarker() {
    return this.partNumberMarker;
  }
  
  public List<PartSummary> getParts() {
    if (this.parts == null)
      this.parts = new ArrayList<>(); 
    return this.parts;
  }
  
  public String getStorageClass() {
    return this.storageClass;
  }
  
  public String getUploadId() {
    return this.uploadId;
  }
  
  public boolean isTruncated() {
    return this.isTruncated;
  }
  
  public void setBucketName(String paramString) {
    this.bucketName = paramString;
  }
  
  public void setInitiated(Date paramDate) {
    this.initiated = paramDate;
  }
  
  public void setKey(String paramString) {
    this.key = paramString;
  }
  
  public void setMaxParts(int paramInt) {
    this.maxParts = Integer.valueOf(paramInt);
  }
  
  public void setNextPartNumberMarker(int paramInt) {
    this.nextPartNumberMarker = paramInt;
  }
  
  public void setOwner(User paramUser) {
    this.owner = paramUser;
  }
  
  public void setPartNumberMarker(int paramInt) {
    this.partNumberMarker = paramInt;
  }
  
  public void setParts(List<PartSummary> paramList) {
    this.parts = paramList;
  }
  
  public void setStorageClass(String paramString) {
    this.storageClass = paramString;
  }
  
  public void setTruncated(boolean paramBoolean) {
    this.isTruncated = paramBoolean;
  }
  
  public void setUploadId(String paramString) {
    this.uploadId = paramString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\ListPartsResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */