package com.google.android.material.theme.overlay;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import androidx.appcompat.R;
import androidx.appcompat.view.ContextThemeWrapper;
import com.google.android.material.R;

public class MaterialThemeOverlay {
  private static final int[] ANDROID_THEME_OVERLAY_ATTRS = new int[] { 16842752, R.attr.theme };
  
  private static final int[] MATERIAL_THEME_OVERLAY_ATTR = new int[] { R.attr.materialThemeOverlay };
  
  private static int obtainAndroidThemeOverlayId(Context paramContext, AttributeSet paramAttributeSet) {
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, ANDROID_THEME_OVERLAY_ATTRS);
    int j = typedArray.getResourceId(0, 0);
    int i = typedArray.getResourceId(1, 0);
    typedArray.recycle();
    if (j != 0)
      i = j; 
    return i;
  }
  
  private static int[] obtainMaterialOverlayIds(Context paramContext, AttributeSet paramAttributeSet, int[] paramArrayOfint, int paramInt1, int paramInt2) {
    int[] arrayOfInt = new int[paramArrayOfint.length];
    if (paramArrayOfint.length > 0) {
      TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, paramArrayOfint, paramInt1, paramInt2);
      for (paramInt1 = 0; paramInt1 < paramArrayOfint.length; paramInt1++)
        arrayOfInt[paramInt1] = typedArray.getResourceId(paramInt1, 0); 
      typedArray.recycle();
    } 
    return arrayOfInt;
  }
  
  private static int obtainMaterialThemeOverlayId(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    return obtainMaterialOverlayIds(paramContext, paramAttributeSet, MATERIAL_THEME_OVERLAY_ATTR, paramInt1, paramInt2)[0];
  }
  
  public static Context wrap(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    return wrap(paramContext, paramAttributeSet, paramInt1, paramInt2, new int[0]);
  }
  
  public static Context wrap(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2, int[] paramArrayOfint) {
    int i;
    int j = obtainMaterialThemeOverlayId(paramContext, paramAttributeSet, paramInt1, paramInt2);
    boolean bool1 = paramContext instanceof ContextThemeWrapper;
    boolean bool = false;
    if (bool1 && ((ContextThemeWrapper)paramContext).getThemeResId() == j) {
      i = 1;
    } else {
      i = 0;
    } 
    if (j == 0 || i)
      return paramContext; 
    ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(paramContext, j);
    paramArrayOfint = obtainMaterialOverlayIds(paramContext, paramAttributeSet, paramArrayOfint, paramInt1, paramInt2);
    paramInt2 = paramArrayOfint.length;
    for (paramInt1 = bool; paramInt1 < paramInt2; paramInt1++) {
      i = paramArrayOfint[paramInt1];
      if (i != 0)
        contextThemeWrapper.getTheme().applyStyle(i, true); 
    } 
    paramInt1 = obtainAndroidThemeOverlayId(paramContext, paramAttributeSet);
    if (paramInt1 != 0)
      contextThemeWrapper.getTheme().applyStyle(paramInt1, true); 
    return (Context)contextThemeWrapper;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\theme\overlay\MaterialThemeOverlay.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */