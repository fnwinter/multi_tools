package com.google.android.material.drawable;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.graphics.Outline;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.ColorStateListDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Xml;
import androidx.core.graphics.drawable.DrawableCompat;
import java.io.IOException;
import java.util.Arrays;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

public final class DrawableUtils {
  public static final int INTRINSIC_SIZE = -1;
  
  private static final int UNSPECIFIED_HEIGHT = -1;
  
  private static final int UNSPECIFIED_WIDTH = -1;
  
  public static Drawable compositeTwoLayeredDrawable(Drawable paramDrawable1, Drawable paramDrawable2) {
    return compositeTwoLayeredDrawable(paramDrawable1, paramDrawable2, -1, -1);
  }
  
  public static Drawable compositeTwoLayeredDrawable(Drawable paramDrawable1, Drawable paramDrawable2, int paramInt1, int paramInt2) {
    if (paramDrawable1 == null)
      return paramDrawable2; 
    if (paramDrawable2 == null)
      return paramDrawable1; 
    int i = paramInt1;
    if (paramInt1 == -1)
      i = getTopLayerIntrinsicWidth(paramDrawable1, paramDrawable2); 
    paramInt1 = paramInt2;
    if (paramInt2 == -1)
      paramInt1 = getTopLayerIntrinsicHeight(paramDrawable1, paramDrawable2); 
    if (i > paramDrawable1.getIntrinsicWidth() || paramInt1 > paramDrawable1.getIntrinsicHeight()) {
      float f = i / paramInt1;
      if (f >= paramDrawable1.getIntrinsicWidth() / paramDrawable1.getIntrinsicHeight()) {
        i = paramDrawable1.getIntrinsicWidth();
        paramInt1 = (int)(i / f);
      } else {
        paramInt1 = paramDrawable1.getIntrinsicHeight();
        i = (int)(f * paramInt1);
      } 
    } 
    LayerDrawable layerDrawable = new LayerDrawable(new Drawable[] { paramDrawable1, paramDrawable2 });
    layerDrawable.setLayerSize(1, i, paramInt1);
    layerDrawable.setLayerGravity(1, 17);
    return (Drawable)layerDrawable;
  }
  
  public static Drawable createTintableDrawableIfNeeded(Drawable paramDrawable, ColorStateList paramColorStateList, PorterDuff.Mode paramMode) {
    return createTintableMutatedDrawableIfNeeded(paramDrawable, paramColorStateList, paramMode, false);
  }
  
  public static Drawable createTintableMutatedDrawableIfNeeded(Drawable paramDrawable, ColorStateList paramColorStateList, PorterDuff.Mode paramMode) {
    return createTintableMutatedDrawableIfNeeded(paramDrawable, paramColorStateList, paramMode, false);
  }
  
  private static Drawable createTintableMutatedDrawableIfNeeded(Drawable paramDrawable, ColorStateList paramColorStateList, PorterDuff.Mode paramMode, boolean paramBoolean) {
    Drawable drawable;
    if (paramDrawable == null)
      return null; 
    if (paramColorStateList != null) {
      paramDrawable = DrawableCompat.wrap(paramDrawable).mutate();
      drawable = paramDrawable;
      if (paramMode != null) {
        paramDrawable.setTintMode(paramMode);
        drawable = paramDrawable;
      } 
    } else {
      drawable = paramDrawable;
      if (paramBoolean) {
        paramDrawable.mutate();
        drawable = paramDrawable;
      } 
    } 
    return drawable;
  }
  
  public static int[] getCheckedState(int[] paramArrayOfint) {
    for (byte b = 0; b < paramArrayOfint.length; b++) {
      int i = paramArrayOfint[b];
      if (i == 16842912)
        return paramArrayOfint; 
      if (i == 0) {
        paramArrayOfint = (int[])paramArrayOfint.clone();
        paramArrayOfint[b] = 16842912;
        return paramArrayOfint;
      } 
    } 
    int[] arrayOfInt = Arrays.copyOf(paramArrayOfint, paramArrayOfint.length + 1);
    arrayOfInt[paramArrayOfint.length] = 16842912;
    return arrayOfInt;
  }
  
  public static ColorStateList getColorStateListOrNull(Drawable paramDrawable) {
    return (paramDrawable instanceof ColorDrawable) ? ColorStateList.valueOf(((ColorDrawable)paramDrawable).getColor()) : ((Build.VERSION.SDK_INT >= 29 && paramDrawable instanceof ColorStateListDrawable) ? ((ColorStateListDrawable)paramDrawable).getColorStateList() : null);
  }
  
  private static int getTopLayerIntrinsicHeight(Drawable paramDrawable1, Drawable paramDrawable2) {
    int i = paramDrawable2.getIntrinsicHeight();
    if (i == -1)
      i = paramDrawable1.getIntrinsicHeight(); 
    return i;
  }
  
  private static int getTopLayerIntrinsicWidth(Drawable paramDrawable1, Drawable paramDrawable2) {
    int i = paramDrawable2.getIntrinsicWidth();
    if (i == -1)
      i = paramDrawable1.getIntrinsicWidth(); 
    return i;
  }
  
  public static int[] getUncheckedState(int[] paramArrayOfint) {
    int[] arrayOfInt = new int[paramArrayOfint.length];
    int j = paramArrayOfint.length;
    byte b = 0;
    for (int i = 0; b < j; i = k) {
      int m = paramArrayOfint[b];
      int k = i;
      if (m != 16842912) {
        arrayOfInt[i] = m;
        k = i + 1;
      } 
      b++;
    } 
    return arrayOfInt;
  }
  
  public static AttributeSet parseDrawableXml(Context paramContext, int paramInt, CharSequence paramCharSequence) {
    try {
      int i;
      XmlResourceParser xmlResourceParser = paramContext.getResources().getXml(paramInt);
      do {
        i = xmlResourceParser.next();
      } while (i != 2 && i != 1);
      if (i == 2) {
        if (TextUtils.equals(xmlResourceParser.getName(), paramCharSequence))
          return Xml.asAttributeSet((XmlPullParser)xmlResourceParser); 
        XmlPullParserException xmlPullParserException1 = new XmlPullParserException();
        StringBuilder stringBuilder = new StringBuilder();
        this();
        this(stringBuilder.append("Must have a <").append(paramCharSequence).append("> start tag").toString());
        throw xmlPullParserException1;
      } 
      XmlPullParserException xmlPullParserException = new XmlPullParserException();
      this("No start tag found");
      throw xmlPullParserException;
    } catch (XmlPullParserException xmlPullParserException) {
    
    } catch (IOException iOException) {}
    Resources.NotFoundException notFoundException = new Resources.NotFoundException("Can't load badge resource ID #0x" + Integer.toHexString(paramInt));
    notFoundException.initCause(iOException);
    throw notFoundException;
  }
  
  public static void setOutlineToPath(Outline paramOutline, Path paramPath) {
    if (Build.VERSION.SDK_INT >= 30) {
      OutlineCompatR.setPath(paramOutline, paramPath);
    } else if (Build.VERSION.SDK_INT >= 29) {
      try {
        OutlineCompatL.setConvexPath(paramOutline, paramPath);
      } catch (IllegalArgumentException illegalArgumentException) {}
    } else if (paramPath.isConvex()) {
      OutlineCompatL.setConvexPath((Outline)illegalArgumentException, paramPath);
    } 
  }
  
  public static void setRippleDrawableRadius(RippleDrawable paramRippleDrawable, int paramInt) {
    paramRippleDrawable.setRadius(paramInt);
  }
  
  public static void setTint(Drawable paramDrawable, int paramInt) {
    boolean bool;
    if (paramInt != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    if (bool) {
      paramDrawable.setTint(paramInt);
    } else {
      paramDrawable.setTintList(null);
    } 
  }
  
  public static PorterDuffColorFilter updateTintFilter(Drawable paramDrawable, ColorStateList paramColorStateList, PorterDuff.Mode paramMode) {
    return (paramColorStateList == null || paramMode == null) ? null : new PorterDuffColorFilter(paramColorStateList.getColorForState(paramDrawable.getState(), 0), paramMode);
  }
  
  private static class OutlineCompatL {
    static void setConvexPath(Outline param1Outline, Path param1Path) {
      param1Outline.setConvexPath(param1Path);
    }
  }
  
  private static class OutlineCompatR {
    static void setPath(Outline param1Outline, Path param1Path) {
      param1Outline.setPath(param1Path);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\drawable\DrawableUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */