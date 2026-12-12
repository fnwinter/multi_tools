package com.luck.picture.lib.entity;

public class MediaExtraInfo {
  private long duration;
  
  private int height;
  
  private String orientation;
  
  private String videoThumbnail;
  
  private int width;
  
  public long getDuration() {
    return this.duration;
  }
  
  public int getHeight() {
    return this.height;
  }
  
  public String getOrientation() {
    return this.orientation;
  }
  
  public String getVideoThumbnail() {
    return this.videoThumbnail;
  }
  
  public int getWidth() {
    return this.width;
  }
  
  public void setDuration(long paramLong) {
    this.duration = paramLong;
  }
  
  public void setHeight(int paramInt) {
    this.height = paramInt;
  }
  
  public void setOrientation(String paramString) {
    this.orientation = paramString;
  }
  
  public void setVideoThumbnail(String paramString) {
    this.videoThumbnail = paramString;
  }
  
  public void setWidth(int paramInt) {
    this.width = paramInt;
  }
  
  public String toString() {
    return "MediaExtraInfo{videoThumbnail='" + this.videoThumbnail + "', width=" + this.width + ", height=" + this.height + ", duration=" + this.duration + ", orientation='" + this.orientation + "'}";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\entity\MediaExtraInfo.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */