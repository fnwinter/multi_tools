package com.bigkoo.pickerview.utils;

import com.bigkoo.pickerview.R;

public class PickerViewAnimateUtil {
  private static final int INVALID = -1;
  
  public static int getAnimationResource(int paramInt, boolean paramBoolean) {
    if (paramInt != 80)
      return -1; 
    if (paramBoolean) {
      paramInt = R.anim.pickerview_slide_in_bottom;
    } else {
      paramInt = R.anim.pickerview_slide_out_bottom;
    } 
    return paramInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bigkoo\pickervie\\utils\PickerViewAnimateUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */