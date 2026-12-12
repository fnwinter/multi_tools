package com.google.android.material.slider;

public interface LabelFormatter {
  public static final int LABEL_FLOATING = 0;
  
  public static final int LABEL_GONE = 2;
  
  public static final int LABEL_VISIBLE = 3;
  
  public static final int LABEL_WITHIN_BOUNDS = 1;
  
  String getFormattedValue(float paramFloat);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\slider\LabelFormatter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */