package com.baidu.trace.api.bos;

public class ImageWatermarkCommand {
  private String a;
  
  private int b;
  
  private int c;
  
  private int d;
  
  private int e;
  
  private int f;
  
  public ImageWatermarkCommand() {
    this.b = 9;
    this.c = 10;
    this.d = 10;
    this.e = 0;
    this.f = 100;
  }
  
  public ImageWatermarkCommand(String paramString, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5) {
    this.a = paramString;
    this.b = paramInt1;
    this.c = paramInt2;
    this.d = paramInt3;
    this.e = paramInt4;
    this.f = paramInt5;
  }
  
  public int getAngle() {
    return this.e;
  }
  
  public int getGravity() {
    return this.b;
  }
  
  public int getGravityX() {
    return this.c;
  }
  
  public int getGravityY() {
    return this.d;
  }
  
  public String getObjectKey() {
    return this.a;
  }
  
  public int getOpacity() {
    return this.f;
  }
  
  public void setAngle(int paramInt) {
    this.e = paramInt;
  }
  
  public void setGravity(int paramInt) {
    this.b = paramInt;
  }
  
  public void setGravityX(int paramInt) {
    this.c = paramInt;
  }
  
  public void setGravityY(int paramInt) {
    this.d = paramInt;
  }
  
  public void setObjectKey(String paramString) {
    this.a = paramString;
  }
  
  public void setOpacity(int paramInt) {
    this.f = paramInt;
  }
  
  public String toString() {
    String str = this.a;
    int n = this.b;
    int i = this.c;
    int j = this.d;
    int m = this.e;
    int k = this.f;
    return "ImageWatermarkCommand [objectKey=" + str + ", gravity=" + n + ", gravityX=" + i + ", gravityY=" + j + ", angle=" + m + ", opacity=" + k + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\bos\ImageWatermarkCommand.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */