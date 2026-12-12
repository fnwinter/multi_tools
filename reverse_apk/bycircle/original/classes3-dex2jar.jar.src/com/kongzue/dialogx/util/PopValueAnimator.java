package com.kongzue.dialogx.util;

import android.animation.ValueAnimator;

public class PopValueAnimator extends ValueAnimator {
  float endValue;
  
  float startValue;
  
  public static PopValueAnimator ofFloat(float... paramVarArgs) {
    PopValueAnimator popValueAnimator = new PopValueAnimator();
    popValueAnimator.setFloatValues(paramVarArgs);
    return popValueAnimator;
  }
  
  public float getEndValue() {
    return this.endValue;
  }
  
  public float getStartValue() {
    return this.startValue;
  }
  
  public void setFloatValues(float... paramVarArgs) {
    if (paramVarArgs.length > 1) {
      this.startValue = paramVarArgs[0];
      this.endValue = paramVarArgs[paramVarArgs.length - 1];
    } 
    super.setFloatValues(paramVarArgs);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\PopValueAnimator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */