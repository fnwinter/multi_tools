package com.yalantis.ucrop.model;

import android.graphics.Bitmap;
import android.net.Uri;

public class CropParameters {
  private Bitmap.CompressFormat mCompressFormat;
  
  private int mCompressQuality;
  
  private Uri mContentImageInputUri;
  
  private Uri mContentImageOutputUri;
  
  private ExifInfo mExifInfo;
  
  private String mImageInputPath;
  
  private String mImageOutputPath;
  
  private int mMaxResultImageSizeX;
  
  private int mMaxResultImageSizeY;
  
  public CropParameters(int paramInt1, int paramInt2, Bitmap.CompressFormat paramCompressFormat, int paramInt3, String paramString1, String paramString2, ExifInfo paramExifInfo) {
    this.mMaxResultImageSizeX = paramInt1;
    this.mMaxResultImageSizeY = paramInt2;
    this.mCompressFormat = paramCompressFormat;
    this.mCompressQuality = paramInt3;
    this.mImageInputPath = paramString1;
    this.mImageOutputPath = paramString2;
    this.mExifInfo = paramExifInfo;
  }
  
  public Bitmap.CompressFormat getCompressFormat() {
    return this.mCompressFormat;
  }
  
  public int getCompressQuality() {
    return this.mCompressQuality;
  }
  
  public Uri getContentImageInputUri() {
    return this.mContentImageInputUri;
  }
  
  public Uri getContentImageOutputUri() {
    return this.mContentImageOutputUri;
  }
  
  public ExifInfo getExifInfo() {
    return this.mExifInfo;
  }
  
  public String getImageInputPath() {
    return this.mImageInputPath;
  }
  
  public String getImageOutputPath() {
    return this.mImageOutputPath;
  }
  
  public int getMaxResultImageSizeX() {
    return this.mMaxResultImageSizeX;
  }
  
  public int getMaxResultImageSizeY() {
    return this.mMaxResultImageSizeY;
  }
  
  public void setContentImageInputUri(Uri paramUri) {
    this.mContentImageInputUri = paramUri;
  }
  
  public void setContentImageOutputUri(Uri paramUri) {
    this.mContentImageOutputUri = paramUri;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\model\CropParameters.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */