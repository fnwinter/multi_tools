package com.baidu.trace.api.bos;

public enum BosObjectType {
  data, image, video;
  
  private static final BosObjectType[] a;
  
  static {
    BosObjectType bosObjectType2 = new BosObjectType("data", 0);
    data = bosObjectType2;
    BosObjectType bosObjectType3 = new BosObjectType("image", 1);
    image = bosObjectType3;
    BosObjectType bosObjectType1 = new BosObjectType("video", 2);
    video = bosObjectType1;
    a = new BosObjectType[] { bosObjectType2, bosObjectType3, bosObjectType1 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\bos\BosObjectType.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */