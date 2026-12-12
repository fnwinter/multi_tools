package com.yalantis.ucrop.model;

public class ExifInfo {
  private int mExifDegrees;
  
  private int mExifOrientation;
  
  private int mExifTranslation;
  
  public ExifInfo(int paramInt1, int paramInt2, int paramInt3) {
    this.mExifOrientation = paramInt1;
    this.mExifDegrees = paramInt2;
    this.mExifTranslation = paramInt3;
  }
  
  public boolean equals(Object paramObject) {
    boolean bool = true;
    if (this == paramObject)
      return true; 
    if (paramObject == null || getClass() != paramObject.getClass())
      return false; 
    paramObject = paramObject;
    if (this.mExifOrientation != ((ExifInfo)paramObject).mExifOrientation)
      return false; 
    if (this.mExifDegrees != ((ExifInfo)paramObject).mExifDegrees)
      return false; 
    if (this.mExifTranslation != ((ExifInfo)paramObject).mExifTranslation)
      bool = false; 
    return bool;
  }
  
  public int getExifDegrees() {
    return this.mExifDegrees;
  }
  
  public int getExifOrientation() {
    return this.mExifOrientation;
  }
  
  public int getExifTranslation() {
    return this.mExifTranslation;
  }
  
  public int hashCode() {
    return (this.mExifOrientation * 31 + this.mExifDegrees) * 31 + this.mExifTranslation;
  }
  
  public void setExifDegrees(int paramInt) {
    this.mExifDegrees = paramInt;
  }
  
  public void setExifOrientation(int paramInt) {
    this.mExifOrientation = paramInt;
  }
  
  public void setExifTranslation(int paramInt) {
    this.mExifTranslation = paramInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\model\ExifInfo.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */