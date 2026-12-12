package com.baidubce.services.bos.model;

public class PartETag {
  private String eTag;
  
  private int partNumber;
  
  public PartETag() {}
  
  public PartETag(int paramInt, String paramString) {
    setPartNumber(paramInt);
    setETag(paramString);
  }
  
  public boolean equals(Object paramObject) {
    if (this == paramObject)
      return true; 
    if (paramObject == null)
      return false; 
    if (getClass() != paramObject.getClass())
      return false; 
    PartETag partETag = (PartETag)paramObject;
    paramObject = this.eTag;
    if (paramObject == null) {
      if (partETag.eTag != null)
        return false; 
    } else if (!paramObject.equals(partETag.eTag)) {
      return false;
    } 
    return !(this.partNumber != partETag.partNumber);
  }
  
  public String getETag() {
    return this.eTag;
  }
  
  public int getPartNumber() {
    return this.partNumber;
  }
  
  public int hashCode() {
    int i;
    String str = this.eTag;
    if (str == null) {
      i = 0;
    } else {
      i = str.hashCode();
    } 
    return (i + 31) * 31 + this.partNumber;
  }
  
  public void setETag(String paramString) {
    this.eTag = paramString;
  }
  
  public void setPartNumber(int paramInt) {
    this.partNumber = paramInt;
  }
  
  public String toString() {
    return "PartETag [partNumber=" + this.partNumber + ", eTag=" + this.eTag + "]";
  }
  
  public PartETag withETag(String paramString) {
    setETag(paramString);
    return this;
  }
  
  public PartETag withPartNumber(int paramInt) {
    setPartNumber(paramInt);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\PartETag.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */