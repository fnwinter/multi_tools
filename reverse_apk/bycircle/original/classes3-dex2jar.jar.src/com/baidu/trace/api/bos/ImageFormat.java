package com.baidu.trace.api.bos;

public enum ImageFormat {
  bmp, jpg, png, webp;
  
  private static final ImageFormat[] a;
  
  static {
    ImageFormat imageFormat1 = new ImageFormat("jpg", 0);
    jpg = imageFormat1;
    ImageFormat imageFormat4 = new ImageFormat("png", 1);
    png = imageFormat4;
    ImageFormat imageFormat2 = new ImageFormat("webp", 2);
    webp = imageFormat2;
    ImageFormat imageFormat3 = new ImageFormat("bmp", 3);
    bmp = imageFormat3;
    a = new ImageFormat[] { imageFormat1, imageFormat4, imageFormat2, imageFormat3 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\bos\ImageFormat.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */