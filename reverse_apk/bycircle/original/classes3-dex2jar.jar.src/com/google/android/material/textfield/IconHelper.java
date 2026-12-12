package com.google.android.material.textfield;

import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.ImageView;
import androidx.core.graphics.drawable.DrawableCompat;
import com.google.android.material.internal.CheckableImageButton;
import java.util.Arrays;

class IconHelper {
  static void applyIconTint(TextInputLayout paramTextInputLayout, CheckableImageButton paramCheckableImageButton, ColorStateList paramColorStateList, PorterDuff.Mode paramMode) {
    Drawable drawable2 = paramCheckableImageButton.getDrawable();
    Drawable drawable1 = drawable2;
    if (drawable2 != null) {
      drawable2 = DrawableCompat.wrap(drawable2).mutate();
      if (paramColorStateList != null && paramColorStateList.isStateful()) {
        drawable2.setTintList(ColorStateList.valueOf(paramColorStateList.getColorForState(mergeIconState(paramTextInputLayout, paramCheckableImageButton), paramColorStateList.getDefaultColor())));
      } else {
        drawable2.setTintList(paramColorStateList);
      } 
      drawable1 = drawable2;
      if (paramMode != null) {
        drawable2.setTintMode(paramMode);
        drawable1 = drawable2;
      } 
    } 
    if (paramCheckableImageButton.getDrawable() != drawable1)
      paramCheckableImageButton.setImageDrawable(drawable1); 
  }
  
  static ImageView.ScaleType convertScaleType(int paramInt) {
    return (paramInt != 0) ? ((paramInt != 1) ? ((paramInt != 2) ? ((paramInt != 3) ? ((paramInt != 5) ? ((paramInt != 6) ? ImageView.ScaleType.CENTER : ImageView.ScaleType.CENTER_INSIDE) : ImageView.ScaleType.CENTER_CROP) : ImageView.ScaleType.FIT_END) : ImageView.ScaleType.FIT_CENTER) : ImageView.ScaleType.FIT_START) : ImageView.ScaleType.FIT_XY;
  }
  
  private static int[] mergeIconState(TextInputLayout paramTextInputLayout, CheckableImageButton paramCheckableImageButton) {
    int[] arrayOfInt1 = paramTextInputLayout.getDrawableState();
    int[] arrayOfInt2 = paramCheckableImageButton.getDrawableState();
    int i = arrayOfInt1.length;
    arrayOfInt1 = Arrays.copyOf(arrayOfInt1, arrayOfInt1.length + arrayOfInt2.length);
    System.arraycopy(arrayOfInt2, 0, arrayOfInt1, i, arrayOfInt2.length);
    return arrayOfInt1;
  }
  
  static void refreshIconDrawableState(TextInputLayout paramTextInputLayout, CheckableImageButton paramCheckableImageButton, ColorStateList paramColorStateList) {
    Drawable drawable = paramCheckableImageButton.getDrawable();
    if (paramCheckableImageButton.getDrawable() != null && paramColorStateList != null && paramColorStateList.isStateful()) {
      int i = paramColorStateList.getColorForState(mergeIconState(paramTextInputLayout, paramCheckableImageButton), paramColorStateList.getDefaultColor());
      Drawable drawable1 = DrawableCompat.wrap(drawable).mutate();
      drawable1.setTintList(ColorStateList.valueOf(i));
      paramCheckableImageButton.setImageDrawable(drawable1);
    } 
  }
  
  static void setCompatRippleBackgroundIfNeeded(CheckableImageButton paramCheckableImageButton) {}
  
  private static void setIconClickable(CheckableImageButton paramCheckableImageButton, View.OnLongClickListener paramOnLongClickListener) {
    boolean bool1;
    boolean bool = paramCheckableImageButton.hasOnClickListeners();
    boolean bool2 = false;
    byte b = 1;
    if (paramOnLongClickListener != null) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    if (bool || bool1)
      bool2 = true; 
    paramCheckableImageButton.setFocusable(bool2);
    paramCheckableImageButton.setClickable(bool);
    paramCheckableImageButton.setPressable(bool);
    paramCheckableImageButton.setLongClickable(bool1);
    if (!bool2)
      b = 2; 
    paramCheckableImageButton.setImportantForAccessibility(b);
  }
  
  static void setIconMinSize(CheckableImageButton paramCheckableImageButton, int paramInt) {
    paramCheckableImageButton.setMinimumWidth(paramInt);
    paramCheckableImageButton.setMinimumHeight(paramInt);
  }
  
  static void setIconOnClickListener(CheckableImageButton paramCheckableImageButton, View.OnClickListener paramOnClickListener, View.OnLongClickListener paramOnLongClickListener) {
    paramCheckableImageButton.setOnClickListener(paramOnClickListener);
    setIconClickable(paramCheckableImageButton, paramOnLongClickListener);
  }
  
  static void setIconOnLongClickListener(CheckableImageButton paramCheckableImageButton, View.OnLongClickListener paramOnLongClickListener) {
    paramCheckableImageButton.setOnLongClickListener(paramOnLongClickListener);
    setIconClickable(paramCheckableImageButton, paramOnLongClickListener);
  }
  
  static void setIconScaleType(CheckableImageButton paramCheckableImageButton, ImageView.ScaleType paramScaleType) {
    paramCheckableImageButton.setScaleType(paramScaleType);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\textfield\IconHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */