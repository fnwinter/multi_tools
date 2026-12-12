package com.google.android.material.motion;

import android.animation.TimeInterpolator;
import android.content.Context;
import android.content.res.TypedArray;
import android.util.TypedValue;
import android.view.animation.AnimationUtils;
import android.view.animation.PathInterpolator;
import androidx.core.graphics.PathParser;
import androidx.dynamicanimation.animation.SpringForce;
import com.google.android.material.R;
import com.google.android.material.resources.MaterialAttributes;

public class MotionUtils {
  private static final String EASING_TYPE_CUBIC_BEZIER = "cubic-bezier";
  
  private static final String EASING_TYPE_FORMAT_END = ")";
  
  private static final String EASING_TYPE_FORMAT_START = "(";
  
  private static final String EASING_TYPE_PATH = "path";
  
  private static float getLegacyControlPoint(String[] paramArrayOfString, int paramInt) {
    float f = Float.parseFloat(paramArrayOfString[paramInt]);
    if (f >= 0.0F && f <= 1.0F)
      return f; 
    throw new IllegalArgumentException("Motion easing control point value must be between 0 and 1; instead got: " + f);
  }
  
  private static String getLegacyEasingContent(String paramString1, String paramString2) {
    return paramString1.substring(paramString2.length() + "(".length(), paramString1.length() - ")".length());
  }
  
  private static TimeInterpolator getLegacyThemeInterpolator(String paramString) {
    String[] arrayOfString;
    if (isLegacyEasingType(paramString, "cubic-bezier")) {
      arrayOfString = getLegacyEasingContent(paramString, "cubic-bezier").split(",");
      if (arrayOfString.length == 4)
        return (TimeInterpolator)new PathInterpolator(getLegacyControlPoint(arrayOfString, 0), getLegacyControlPoint(arrayOfString, 1), getLegacyControlPoint(arrayOfString, 2), getLegacyControlPoint(arrayOfString, 3)); 
      throw new IllegalArgumentException("Motion easing theme attribute must have 4 control points if using bezier curve format; instead got: " + arrayOfString.length);
    } 
    if (isLegacyEasingType((String)arrayOfString, "path"))
      return (TimeInterpolator)new PathInterpolator(PathParser.createPathFromPathData(getLegacyEasingContent((String)arrayOfString, "path"))); 
    throw new IllegalArgumentException("Invalid motion easing type: " + arrayOfString);
  }
  
  private static boolean isLegacyEasingAttribute(String paramString) {
    return (isLegacyEasingType(paramString, "cubic-bezier") || isLegacyEasingType(paramString, "path"));
  }
  
  private static boolean isLegacyEasingType(String paramString1, String paramString2) {
    boolean bool;
    if (paramString1.startsWith(paramString2 + "(") && paramString1.endsWith(")")) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static int resolveThemeDuration(Context paramContext, int paramInt1, int paramInt2) {
    return MaterialAttributes.resolveInteger(paramContext, paramInt1, paramInt2);
  }
  
  public static TimeInterpolator resolveThemeInterpolator(Context paramContext, int paramInt, TimeInterpolator paramTimeInterpolator) {
    TypedValue typedValue = new TypedValue();
    if (!paramContext.getTheme().resolveAttribute(paramInt, typedValue, true))
      return paramTimeInterpolator; 
    if (typedValue.type == 3) {
      String str = String.valueOf(typedValue.string);
      return (TimeInterpolator)(isLegacyEasingAttribute(str) ? getLegacyThemeInterpolator(str) : AnimationUtils.loadInterpolator(paramContext, typedValue.resourceId));
    } 
    throw new IllegalArgumentException("Motion easing theme attribute must be an @interpolator resource for ?attr/motionEasing*Interpolator attributes or a string for ?attr/motionEasing* attributes.");
  }
  
  public static SpringForce resolveThemeSpringForce(Context paramContext, int paramInt1, int paramInt2) {
    TypedArray typedArray;
    TypedValue typedValue = MaterialAttributes.resolve(paramContext, paramInt1);
    if (typedValue == null) {
      typedArray = paramContext.obtainStyledAttributes(null, R.styleable.MaterialSpring, 0, paramInt2);
    } else {
      typedArray = typedArray.obtainStyledAttributes(typedValue.resourceId, R.styleable.MaterialSpring);
    } 
    null = new SpringForce();
    try {
      float f = typedArray.getFloat(R.styleable.MaterialSpring_stiffness, Float.MIN_VALUE);
      if (f != Float.MIN_VALUE) {
        float f1 = typedArray.getFloat(R.styleable.MaterialSpring_damping, Float.MIN_VALUE);
        if (f1 != Float.MIN_VALUE) {
          null.setStiffness(f);
          null.setDampingRatio(f1);
          return null;
        } 
        IllegalArgumentException illegalArgumentException1 = new IllegalArgumentException();
        this("A MaterialSpring style must have a damping value.");
        throw illegalArgumentException1;
      } 
      IllegalArgumentException illegalArgumentException = new IllegalArgumentException();
      this("A MaterialSpring style must have stiffness value.");
      throw illegalArgumentException;
    } finally {
      typedArray.recycle();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\motion\MotionUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */