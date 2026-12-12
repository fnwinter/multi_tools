package com.baidu.trace.api.bos;

public enum FontStyle {
  bold, italic, normal;
  
  private static final FontStyle[] a;
  
  static {
    FontStyle fontStyle2 = new FontStyle("normal", 0);
    normal = fontStyle2;
    FontStyle fontStyle1 = new FontStyle("italic", 1);
    italic = fontStyle1;
    FontStyle fontStyle3 = new FontStyle("bold", 2);
    bold = fontStyle3;
    a = new FontStyle[] { fontStyle2, fontStyle1, fontStyle3 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\bos\FontStyle.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */