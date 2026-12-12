package com.luck.picture.lib.magical;

import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;

public class MagicalViewWrapper {
  private final ViewGroup.MarginLayoutParams params;
  
  private final View viewWrapper;
  
  public MagicalViewWrapper(View paramView) {
    this.viewWrapper = paramView;
    ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)paramView.getLayoutParams();
    this.params = marginLayoutParams;
    if (marginLayoutParams instanceof LinearLayout.LayoutParams)
      ((LinearLayout.LayoutParams)marginLayoutParams).gravity = 8388611; 
  }
  
  public int getHeight() {
    return this.params.height;
  }
  
  public int getMarginBottom() {
    return this.params.bottomMargin;
  }
  
  public int getMarginLeft() {
    return this.params.leftMargin;
  }
  
  public int getMarginRight() {
    return this.params.rightMargin;
  }
  
  public int getMarginTop() {
    return this.params.topMargin;
  }
  
  public int getWidth() {
    return this.params.width;
  }
  
  public void setHeight(float paramFloat) {
    this.params.height = Math.round(paramFloat);
    this.viewWrapper.setLayoutParams((ViewGroup.LayoutParams)this.params);
  }
  
  public void setMarginBottom(int paramInt) {
    this.params.bottomMargin = paramInt;
    this.viewWrapper.setLayoutParams((ViewGroup.LayoutParams)this.params);
  }
  
  public void setMarginLeft(int paramInt) {
    this.params.leftMargin = paramInt;
    this.viewWrapper.setLayoutParams((ViewGroup.LayoutParams)this.params);
  }
  
  public void setMarginRight(int paramInt) {
    this.params.rightMargin = paramInt;
    this.viewWrapper.setLayoutParams((ViewGroup.LayoutParams)this.params);
  }
  
  public void setMarginTop(int paramInt) {
    this.params.topMargin = paramInt;
    this.viewWrapper.setLayoutParams((ViewGroup.LayoutParams)this.params);
  }
  
  public void setWidth(float paramFloat) {
    this.params.width = Math.round(paramFloat);
    this.viewWrapper.setLayoutParams((ViewGroup.LayoutParams)this.params);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\magical\MagicalViewWrapper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */