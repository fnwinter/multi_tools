package com.blankj.utilcode.util;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.text.DecimalFormat;
import java.text.NumberFormat;

public final class NumberUtils {
  private static final ThreadLocal<DecimalFormat> DF_THREAD_LOCAL = new ThreadLocal<DecimalFormat>() {
      protected DecimalFormat initialValue() {
        return (DecimalFormat)NumberFormat.getInstance();
      }
    };
  
  private NumberUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static double float2Double(float paramFloat) {
    return (new BigDecimal(String.valueOf(paramFloat))).doubleValue();
  }
  
  public static String format(double paramDouble, int paramInt) {
    return format(paramDouble, false, 1, paramInt, true);
  }
  
  public static String format(double paramDouble, int paramInt1, int paramInt2, boolean paramBoolean) {
    return format(paramDouble, false, paramInt1, paramInt2, paramBoolean);
  }
  
  public static String format(double paramDouble, int paramInt, boolean paramBoolean) {
    return format(paramDouble, false, 1, paramInt, paramBoolean);
  }
  
  public static String format(double paramDouble, boolean paramBoolean, int paramInt) {
    return format(paramDouble, paramBoolean, 1, paramInt, true);
  }
  
  public static String format(double paramDouble, boolean paramBoolean1, int paramInt1, int paramInt2, boolean paramBoolean2) {
    RoundingMode roundingMode;
    DecimalFormat decimalFormat = getSafeDecimalFormat();
    decimalFormat.setGroupingUsed(paramBoolean1);
    if (paramBoolean2) {
      roundingMode = RoundingMode.HALF_UP;
    } else {
      roundingMode = RoundingMode.DOWN;
    } 
    decimalFormat.setRoundingMode(roundingMode);
    decimalFormat.setMinimumIntegerDigits(paramInt1);
    decimalFormat.setMinimumFractionDigits(paramInt2);
    decimalFormat.setMaximumFractionDigits(paramInt2);
    return decimalFormat.format(paramDouble);
  }
  
  public static String format(double paramDouble, boolean paramBoolean1, int paramInt, boolean paramBoolean2) {
    return format(paramDouble, paramBoolean1, 1, paramInt, paramBoolean2);
  }
  
  public static String format(float paramFloat, int paramInt) {
    return format(paramFloat, false, 1, paramInt, true);
  }
  
  public static String format(float paramFloat, int paramInt1, int paramInt2, boolean paramBoolean) {
    return format(paramFloat, false, paramInt1, paramInt2, paramBoolean);
  }
  
  public static String format(float paramFloat, int paramInt, boolean paramBoolean) {
    return format(paramFloat, false, 1, paramInt, paramBoolean);
  }
  
  public static String format(float paramFloat, boolean paramBoolean, int paramInt) {
    return format(paramFloat, paramBoolean, 1, paramInt, true);
  }
  
  public static String format(float paramFloat, boolean paramBoolean1, int paramInt1, int paramInt2, boolean paramBoolean2) {
    return format(float2Double(paramFloat), paramBoolean1, paramInt1, paramInt2, paramBoolean2);
  }
  
  public static String format(float paramFloat, boolean paramBoolean1, int paramInt, boolean paramBoolean2) {
    return format(paramFloat, paramBoolean1, 1, paramInt, paramBoolean2);
  }
  
  public static DecimalFormat getSafeDecimalFormat() {
    return DF_THREAD_LOCAL.get();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\NumberUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */