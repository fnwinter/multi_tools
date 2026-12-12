package com.google.android.material.slider;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import com.google.android.material.R;

public class Slider extends BaseSlider<Slider, Slider.OnChangeListener, Slider.OnSliderTouchListener> {
  public Slider(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public Slider(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.sliderStyle);
  }
  
  public Slider(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, new int[] { 16842788 });
    if (typedArray.hasValue(0))
      setValue(typedArray.getFloat(0, 0.0F)); 
    typedArray.recycle();
  }
  
  public float getValue() {
    return ((Float)getValues().get(0)).floatValue();
  }
  
  protected boolean pickActiveThumb() {
    if (getActiveThumbIndex() != -1)
      return true; 
    setActiveThumbIndex(0);
    return true;
  }
  
  public void setCustomThumbDrawable(int paramInt) {
    super.setCustomThumbDrawable(paramInt);
  }
  
  public void setCustomThumbDrawable(Drawable paramDrawable) {
    super.setCustomThumbDrawable(paramDrawable);
  }
  
  public void setValue(float paramFloat) {
    setValues(new Float[] { Float.valueOf(paramFloat) });
  }
  
  public static interface OnChangeListener extends BaseOnChangeListener<Slider> {
    void onValueChange(Slider param1Slider, float param1Float, boolean param1Boolean);
  }
  
  public static interface OnSliderTouchListener extends BaseOnSliderTouchListener<Slider> {
    void onStartTrackingTouch(Slider param1Slider);
    
    void onStopTrackingTouch(Slider param1Slider);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\slider\Slider.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */