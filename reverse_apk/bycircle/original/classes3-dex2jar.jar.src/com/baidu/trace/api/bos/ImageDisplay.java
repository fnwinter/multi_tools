package com.baidu.trace.api.bos;

public enum ImageDisplay {
  baseline, progressive;
  
  private static final ImageDisplay[] a;
  
  static {
    ImageDisplay imageDisplay2 = new ImageDisplay("baseline", 0);
    baseline = imageDisplay2;
    ImageDisplay imageDisplay1 = new ImageDisplay("progressive", 1);
    progressive = imageDisplay1;
    a = new ImageDisplay[] { imageDisplay2, imageDisplay1 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\bos\ImageDisplay.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */