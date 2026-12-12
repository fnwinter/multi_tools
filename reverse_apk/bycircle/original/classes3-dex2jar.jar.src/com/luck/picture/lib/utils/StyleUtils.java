package com.luck.picture.lib.utils;

import android.content.Context;
import android.graphics.ColorFilter;
import android.text.TextUtils;
import androidx.core.content.ContextCompat;
import androidx.core.graphics.BlendModeColorFilterCompat;
import androidx.core.graphics.BlendModeCompat;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class StyleUtils {
  private static final int INVALID = 0;
  
  public static boolean checkArrayValidity(int[] paramArrayOfint) {
    boolean bool;
    if (paramArrayOfint != null && paramArrayOfint.length > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean checkSizeValidity(int paramInt) {
    boolean bool;
    if (paramInt > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean checkStyleValidity(int paramInt) {
    boolean bool;
    if (paramInt != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean checkTextValidity(String paramString) {
    return TextUtils.isEmpty(paramString) ^ true;
  }
  
  public static ColorFilter getColorFilter(Context paramContext, int paramInt) {
    return BlendModeColorFilterCompat.createBlendModeColorFilterCompat(ContextCompat.getColor(paramContext, paramInt), BlendModeCompat.SRC_ATOP);
  }
  
  public static int getFormatCount(String paramString) {
    Matcher matcher = Pattern.compile("%[^%]*\\d").matcher(paramString);
    byte b;
    for (b = 0; matcher.find(); b++);
    return b;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\StyleUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */