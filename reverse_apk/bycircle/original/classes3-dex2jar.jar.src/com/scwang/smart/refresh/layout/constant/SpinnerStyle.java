package com.scwang.smart.refresh.layout.constant;

public class SpinnerStyle {
  public static final SpinnerStyle FixedBehind;
  
  public static final SpinnerStyle FixedFront;
  
  public static final SpinnerStyle MatchLayout;
  
  @Deprecated
  public static final SpinnerStyle Scale;
  
  public static final SpinnerStyle Translate;
  
  public static final SpinnerStyle[] values;
  
  public final boolean front;
  
  public final int ordinal;
  
  public final boolean scale;
  
  static {
    SpinnerStyle spinnerStyle1 = new SpinnerStyle(0, true, false);
    Translate = spinnerStyle1;
    SpinnerStyle spinnerStyle2 = new SpinnerStyle(1, true, true);
    Scale = spinnerStyle2;
    SpinnerStyle spinnerStyle4 = new SpinnerStyle(2, false, false);
    FixedBehind = spinnerStyle4;
    SpinnerStyle spinnerStyle5 = new SpinnerStyle(3, true, false);
    FixedFront = spinnerStyle5;
    SpinnerStyle spinnerStyle3 = new SpinnerStyle(4, true, false);
    MatchLayout = spinnerStyle3;
    values = new SpinnerStyle[] { spinnerStyle1, spinnerStyle2, spinnerStyle4, spinnerStyle5, spinnerStyle3 };
  }
  
  protected SpinnerStyle(int paramInt, boolean paramBoolean1, boolean paramBoolean2) {
    this.ordinal = paramInt;
    this.front = paramBoolean1;
    this.scale = paramBoolean2;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\layout\constant\SpinnerStyle.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */