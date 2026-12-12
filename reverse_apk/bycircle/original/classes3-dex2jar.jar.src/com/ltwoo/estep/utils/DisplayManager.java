package com.ltwoo.estep.utils;

import android.content.Context;
import android.util.DisplayMetrics;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\0000\n\002\030\002\n\002\020\000\n\002\b\003\n\002\030\002\n\000\n\002\020\b\n\002\b\004\n\002\020\002\n\000\n\002\030\002\n\002\b\013\n\002\020\007\n\002\b\007\bÆ\002\030\0002\0020\001B\t\b\002¢\006\004\b\002\020\003J\016\020\013\032\0020\f2\006\020\r\032\0020\016J\r\020\021\032\004\030\0010\007¢\006\002\020\022J\r\020\023\032\004\030\0010\007¢\006\002\020\022J\025\020\024\032\004\030\0010\0072\006\020\025\032\0020\007¢\006\002\020\026J\025\020\027\032\004\030\0010\0072\006\020\030\032\0020\007¢\006\002\020\026J\035\020\027\032\004\030\0010\0072\006\020\030\032\0020\0072\006\020\031\032\0020\032¢\006\002\020\033J\025\020\034\032\004\030\0010\0072\006\020\030\032\0020\007¢\006\002\020\026J\035\020\034\032\004\030\0010\0072\006\020\030\032\0020\0072\006\020\035\032\0020\032¢\006\002\020\033J\025\020\036\032\004\030\0010\0072\006\020\037\032\0020\032¢\006\002\020 R\020\020\004\032\004\030\0010\005X\016¢\006\002\n\000R\022\020\006\032\004\030\0010\007X\016¢\006\004\n\002\020\bR\022\020\t\032\004\030\0010\007X\016¢\006\004\n\002\020\bR\022\020\n\032\004\030\0010\007X\016¢\006\004\n\002\020\bR\016\020\017\032\0020\007XT¢\006\002\n\000R\016\020\020\032\0020\007XT¢\006\002\n\000¨\006!"}, d2 = {"Lcom/ltwoo/estep/utils/DisplayManager;", "", "<init>", "()V", "displayMetrics", "Landroid/util/DisplayMetrics;", "screenWidth", "", "Ljava/lang/Integer;", "screenHeight", "screenDpi", "init", "", "context", "Landroid/content/Context;", "STANDARD_WIDTH", "STANDARD_HEIGHT", "getScreenWidth", "()Ljava/lang/Integer;", "getScreenHeight", "getPaintSize", "size", "(I)Ljava/lang/Integer;", "getRealWidth", "px", "parentWidth", "", "(IF)Ljava/lang/Integer;", "getRealHeight", "parentHeight", "dip2px", "dipValue", "(F)Ljava/lang/Integer;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class DisplayManager {
  public static final DisplayManager INSTANCE = new DisplayManager();
  
  private static final int STANDARD_HEIGHT = 1920;
  
  private static final int STANDARD_WIDTH = 1080;
  
  private static DisplayMetrics displayMetrics;
  
  private static Integer screenDpi;
  
  private static Integer screenHeight;
  
  private static Integer screenWidth;
  
  public final Integer dip2px(float paramFloat) {
    DisplayMetrics displayMetrics = displayMetrics;
    if (displayMetrics != null) {
      Float float_ = Float.valueOf(displayMetrics.density);
    } else {
      displayMetrics = null;
    } 
    Intrinsics.checkNotNull(displayMetrics);
    return Integer.valueOf((int)(paramFloat * displayMetrics.floatValue() + 0.5F));
  }
  
  public final Integer getPaintSize(int paramInt) {
    return getRealHeight(paramInt);
  }
  
  public final Integer getRealHeight(int paramInt) {
    return getRealHeight(paramInt, 1920.0F);
  }
  
  public final Integer getRealHeight(int paramInt, float paramFloat) {
    paramFloat = paramInt / paramFloat;
    Integer integer = getScreenHeight();
    Intrinsics.checkNotNull(integer);
    return Integer.valueOf((int)(paramFloat * integer.intValue()));
  }
  
  public final Integer getRealWidth(int paramInt) {
    return getRealWidth(paramInt, 1080.0F);
  }
  
  public final Integer getRealWidth(int paramInt, float paramFloat) {
    paramFloat = paramInt / paramFloat;
    Integer integer = getScreenWidth();
    Intrinsics.checkNotNull(integer);
    return Integer.valueOf((int)(paramFloat * integer.intValue()));
  }
  
  public final Integer getScreenHeight() {
    return screenHeight;
  }
  
  public final Integer getScreenWidth() {
    return screenWidth;
  }
  
  public final void init(Context paramContext) {
    Integer integer;
    Intrinsics.checkNotNullParameter(paramContext, "context");
    DisplayMetrics displayMetrics1 = paramContext.getResources().getDisplayMetrics();
    displayMetrics = displayMetrics1;
    DisplayMetrics displayMetrics2 = null;
    if (displayMetrics1 != null) {
      integer = Integer.valueOf(displayMetrics1.widthPixels);
    } else {
      displayMetrics1 = null;
    } 
    screenWidth = (Integer)displayMetrics1;
    displayMetrics1 = displayMetrics;
    if (displayMetrics1 != null) {
      integer = Integer.valueOf(displayMetrics1.heightPixels);
    } else {
      displayMetrics1 = null;
    } 
    screenHeight = (Integer)displayMetrics1;
    DisplayMetrics displayMetrics3 = displayMetrics;
    displayMetrics1 = displayMetrics2;
    if (displayMetrics3 != null)
      integer = Integer.valueOf(displayMetrics3.densityDpi); 
    screenDpi = integer;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\este\\utils\DisplayManager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */