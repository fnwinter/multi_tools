package com.baidu.trace.api.bos;

public class ImageProcessCommand {
  private int a = 0;
  
  private int b;
  
  private int c;
  
  private int d;
  
  private ImageFormat e = ImageFormat.jpg;
  
  private int f = 0;
  
  private ImageDisplay g;
  
  private boolean h;
  
  private boolean i;
  
  private int j;
  
  private int k;
  
  private int l;
  
  private int m;
  
  public ImageProcessCommand() {
    this.g = ImageDisplay.baseline;
    this.h = false;
    this.i = false;
    this.j = 0;
    this.k = 0;
  }
  
  public ImageProcessCommand(int paramInt1, int paramInt2, int paramInt3, int paramInt4, ImageFormat paramImageFormat, int paramInt5, ImageDisplay paramImageDisplay, boolean paramBoolean1, boolean paramBoolean2, int paramInt6, int paramInt7, int paramInt8, int paramInt9) {
    ImageDisplay imageDisplay = ImageDisplay.baseline;
    this.a = paramInt1;
    this.b = paramInt2;
    this.c = paramInt3;
    this.d = paramInt4;
    this.e = paramImageFormat;
    this.f = paramInt5;
    this.g = paramImageDisplay;
    this.h = paramBoolean1;
    this.i = paramBoolean2;
    this.j = paramInt6;
    this.k = paramInt7;
    this.l = paramInt8;
    this.m = paramInt9;
  }
  
  public int getAngle() {
    return this.f;
  }
  
  public int getCropHeight() {
    return this.m;
  }
  
  public int getCropWidth() {
    return this.l;
  }
  
  public ImageDisplay getDisplay() {
    return this.g;
  }
  
  public ImageFormat getFormat() {
    return this.e;
  }
  
  public int getMaxHeight() {
    return this.c;
  }
  
  public int getMaxWidth() {
    return this.b;
  }
  
  public int getOffsetX() {
    return this.j;
  }
  
  public int getOffsetY() {
    return this.k;
  }
  
  public int getQuality() {
    return this.d;
  }
  
  public int getScale() {
    return this.a;
  }
  
  public boolean isCrop() {
    return this.i;
  }
  
  public boolean isLimit() {
    return this.h;
  }
  
  public void setAngle(int paramInt) {
    this.f = paramInt;
  }
  
  public void setCrop(boolean paramBoolean) {
    this.i = paramBoolean;
  }
  
  public void setCropHeight(int paramInt) {
    this.m = paramInt;
  }
  
  public void setCropWidth(int paramInt) {
    this.l = paramInt;
  }
  
  public void setDisplay(ImageDisplay paramImageDisplay) {
    this.g = paramImageDisplay;
  }
  
  public void setFormat(ImageFormat paramImageFormat) {
    this.e = paramImageFormat;
  }
  
  public void setLimit(boolean paramBoolean) {
    this.h = paramBoolean;
  }
  
  public void setMaxHeight(int paramInt) {
    this.c = paramInt;
  }
  
  public void setMaxWidth(int paramInt) {
    this.b = paramInt;
  }
  
  public void setOffsetX(int paramInt) {
    this.j = paramInt;
  }
  
  public void setOffsetY(int paramInt) {
    this.k = paramInt;
  }
  
  public void setQuality(int paramInt) {
    this.d = paramInt;
  }
  
  public void setScale(int paramInt) {
    this.a = paramInt;
  }
  
  public String toString() {
    int k = this.a;
    int i = this.b;
    int j = this.c;
    int i4 = this.d;
    ImageFormat imageFormat = this.e;
    int m = this.f;
    ImageDisplay imageDisplay = this.g;
    boolean bool1 = this.h;
    boolean bool2 = this.i;
    int n = this.j;
    int i3 = this.k;
    int i1 = this.l;
    int i2 = this.m;
    return "ImageProcessCommand [scale=" + k + ", maxWidth=" + i + ", maxHeight=" + j + ", quality=" + i4 + ", format=" + imageFormat + ", angle=" + m + ", display=" + imageDisplay + ", limit=" + bool1 + ", crop=" + bool2 + ", offsetX=" + n + ", offsetY=" + i3 + ", cropWidth=" + i1 + ", cropHeight=" + i2 + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\bos\ImageProcessCommand.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */