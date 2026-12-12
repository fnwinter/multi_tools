package com.google.android.material.ripple;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.util.Log;
import android.util.StateSet;
import androidx.appcompat.R;
import androidx.core.graphics.ColorUtils;
import com.google.android.material.color.MaterialColors;

public class RippleUtils {
  private static final int[] ENABLED_PRESSED_STATE_SET;
  
  private static final int[] FOCUSED_STATE_SET;
  
  static final String LOG_TAG;
  
  private static final int[] PRESSED_STATE_SET = new int[] { 16842919 };
  
  private static final int[] SELECTED_PRESSED_STATE_SET;
  
  private static final int[] SELECTED_STATE_SET;
  
  static final String TRANSPARENT_DEFAULT_COLOR_WARNING = "Use a non-transparent color for the default color as it will be used to finish ripple animations.";
  
  @Deprecated
  public static final boolean USE_FRAMEWORK_RIPPLE = true;
  
  static {
    FOCUSED_STATE_SET = new int[] { 16842908 };
    SELECTED_PRESSED_STATE_SET = new int[] { 16842913, 16842919 };
    SELECTED_STATE_SET = new int[] { 16842913 };
    ENABLED_PRESSED_STATE_SET = new int[] { 16842910, 16842919 };
    LOG_TAG = "RippleUtils";
  }
  
  public static ColorStateList convertToRippleDrawableColor(ColorStateList paramColorStateList) {
    int[] arrayOfInt2 = SELECTED_STATE_SET;
    int k = getColorForState(paramColorStateList, SELECTED_PRESSED_STATE_SET);
    int[] arrayOfInt3 = FOCUSED_STATE_SET;
    int i = getColorForState(paramColorStateList, arrayOfInt3);
    int[] arrayOfInt1 = StateSet.NOTHING;
    int j = getColorForState(paramColorStateList, PRESSED_STATE_SET);
    return new ColorStateList(new int[][] { arrayOfInt2, arrayOfInt3, arrayOfInt1 }, new int[] { k, i, j });
  }
  
  public static Drawable createOvalRippleLollipop(Context paramContext, int paramInt) {
    return RippleUtilsLollipop.createOvalRipple(paramContext, paramInt);
  }
  
  private static int doubleAlpha(int paramInt) {
    return ColorUtils.setAlphaComponent(paramInt, Math.min(Color.alpha(paramInt) * 2, 255));
  }
  
  private static int getColorForState(ColorStateList paramColorStateList, int[] paramArrayOfint) {
    boolean bool;
    if (paramColorStateList != null) {
      bool = paramColorStateList.getColorForState(paramArrayOfint, paramColorStateList.getDefaultColor());
    } else {
      bool = false;
    } 
    return doubleAlpha(bool);
  }
  
  public static ColorStateList sanitizeRippleDrawableColor(ColorStateList paramColorStateList) {
    if (paramColorStateList != null) {
      if (Build.VERSION.SDK_INT <= 27 && Color.alpha(paramColorStateList.getDefaultColor()) == 0 && Color.alpha(paramColorStateList.getColorForState(ENABLED_PRESSED_STATE_SET, 0)) != 0)
        Log.w(LOG_TAG, "Use a non-transparent color for the default color as it will be used to finish ripple animations."); 
      return paramColorStateList;
    } 
    return ColorStateList.valueOf(0);
  }
  
  public static boolean shouldDrawRippleCompat(int[] paramArrayOfint) {
    // Byte code:
    //   0: aload_0
    //   1: arraylength
    //   2: istore #5
    //   4: iconst_0
    //   5: istore #8
    //   7: iconst_0
    //   8: istore #4
    //   10: iconst_0
    //   11: istore_3
    //   12: iload_3
    //   13: istore_2
    //   14: iload #4
    //   16: iload #5
    //   18: if_icmpge -> 83
    //   21: aload_0
    //   22: iload #4
    //   24: iaload
    //   25: istore #6
    //   27: iload #6
    //   29: ldc 16842910
    //   31: if_icmpne -> 39
    //   34: iconst_1
    //   35: istore_1
    //   36: goto -> 75
    //   39: iload #6
    //   41: ldc 16842908
    //   43: if_icmpne -> 53
    //   46: iconst_1
    //   47: istore_2
    //   48: iload_3
    //   49: istore_1
    //   50: goto -> 75
    //   53: iload #6
    //   55: ldc 16842919
    //   57: if_icmpne -> 63
    //   60: goto -> 46
    //   63: iload_3
    //   64: istore_1
    //   65: iload #6
    //   67: ldc 16843623
    //   69: if_icmpne -> 75
    //   72: goto -> 46
    //   75: iinc #4, 1
    //   78: iload_1
    //   79: istore_3
    //   80: goto -> 14
    //   83: iload #8
    //   85: istore #7
    //   87: iload_3
    //   88: ifeq -> 102
    //   91: iload #8
    //   93: istore #7
    //   95: iload_2
    //   96: ifeq -> 102
    //   99: iconst_1
    //   100: istore #7
    //   102: iload #7
    //   104: ireturn
  }
  
  private static class RippleUtilsLollipop {
    private static Drawable createOvalRipple(Context param1Context, int param1Int) {
      GradientDrawable gradientDrawable = new GradientDrawable();
      gradientDrawable.setColor(-1);
      gradientDrawable.setShape(1);
      InsetDrawable insetDrawable = new InsetDrawable((Drawable)gradientDrawable, param1Int, param1Int, param1Int, param1Int);
      return (Drawable)new RippleDrawable(MaterialColors.getColorStateList(param1Context, R.attr.colorControlHighlight, ColorStateList.valueOf(0)), null, (Drawable)insetDrawable);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\ripple\RippleUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */