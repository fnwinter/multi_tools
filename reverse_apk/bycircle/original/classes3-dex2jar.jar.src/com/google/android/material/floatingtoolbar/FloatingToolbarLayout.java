package com.google.android.material.floatingtoolbar;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.appcompat.widget.TintTypedArray;
import androidx.core.graphics.Insets;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import com.google.android.material.R;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.ShapeAppearanceModel;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;

public class FloatingToolbarLayout extends FrameLayout {
  private static final int DEF_STYLE_RES = R.style.Widget_Material3_FloatingToolbar;
  
  private static final String TAG = "FloatingToolbarLayout";
  
  private int bottomMarginWindowInset;
  
  private int leftMarginWindowInset;
  
  private boolean marginBottomSystemWindowInsets;
  
  private boolean marginLeftSystemWindowInsets;
  
  private boolean marginRightSystemWindowInsets;
  
  private boolean marginTopSystemWindowInsets;
  
  private Rect originalMargins;
  
  private int rightMarginWindowInset;
  
  private int topMarginWindowInset;
  
  public FloatingToolbarLayout(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public FloatingToolbarLayout(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.floatingToolbarStyle);
  }
  
  public FloatingToolbarLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    this(paramContext, paramAttributeSet, paramInt, DEF_STYLE_RES);
  }
  
  public FloatingToolbarLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt1, paramInt2), paramAttributeSet, paramInt1);
    Context context = getContext();
    TintTypedArray tintTypedArray = ThemeEnforcement.obtainTintedStyledAttributes(context, paramAttributeSet, R.styleable.FloatingToolbar, paramInt1, paramInt2, new int[0]);
    if (tintTypedArray.hasValue(R.styleable.FloatingToolbar_backgroundTint)) {
      int i = tintTypedArray.getColor(R.styleable.FloatingToolbar_backgroundTint, 0);
      MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable(ShapeAppearanceModel.builder(context, paramAttributeSet, paramInt1, paramInt2).build());
      materialShapeDrawable.setFillColor(ColorStateList.valueOf(i));
      setBackground((Drawable)materialShapeDrawable);
    } 
    this.marginLeftSystemWindowInsets = tintTypedArray.getBoolean(R.styleable.FloatingToolbar_marginLeftSystemWindowInsets, true);
    this.marginTopSystemWindowInsets = tintTypedArray.getBoolean(R.styleable.FloatingToolbar_marginTopSystemWindowInsets, false);
    this.marginRightSystemWindowInsets = tintTypedArray.getBoolean(R.styleable.FloatingToolbar_marginRightSystemWindowInsets, true);
    this.marginBottomSystemWindowInsets = tintTypedArray.getBoolean(R.styleable.FloatingToolbar_marginBottomSystemWindowInsets, true);
    ViewCompat.setOnApplyWindowInsetsListener((View)this, new OnApplyWindowInsetsListener() {
          final FloatingToolbarLayout this$0;
          
          public WindowInsetsCompat onApplyWindowInsets(View param1View, WindowInsetsCompat param1WindowInsetsCompat) {
            if (!FloatingToolbarLayout.this.marginLeftSystemWindowInsets && !FloatingToolbarLayout.this.marginRightSystemWindowInsets && !FloatingToolbarLayout.this.marginTopSystemWindowInsets && !FloatingToolbarLayout.this.marginBottomSystemWindowInsets)
              return param1WindowInsetsCompat; 
            Insets insets = param1WindowInsetsCompat.getInsets(WindowInsetsCompat.Type.systemBars() | WindowInsetsCompat.Type.displayCutout() | WindowInsetsCompat.Type.ime());
            FloatingToolbarLayout.access$402(FloatingToolbarLayout.this, insets.bottom);
            FloatingToolbarLayout.access$502(FloatingToolbarLayout.this, insets.top);
            FloatingToolbarLayout.access$602(FloatingToolbarLayout.this, insets.right);
            FloatingToolbarLayout.access$702(FloatingToolbarLayout.this, insets.left);
            FloatingToolbarLayout.this.updateMargins();
            return param1WindowInsetsCompat;
          }
        });
    tintTypedArray.recycle();
  }
  
  private void updateMargins() {
    ViewGroup.LayoutParams layoutParams = getLayoutParams();
    Rect rect = this.originalMargins;
    if (rect == null) {
      Log.w(TAG, "Unable to update margins because original view margins are not set");
      return;
    } 
    int j = rect.left;
    boolean bool1 = this.marginLeftSystemWindowInsets;
    boolean bool = false;
    if (bool1) {
      i = this.leftMarginWindowInset;
    } else {
      i = 0;
    } 
    j += i;
    int k = this.originalMargins.right;
    if (this.marginRightSystemWindowInsets) {
      i = this.rightMarginWindowInset;
    } else {
      i = 0;
    } 
    k += i;
    int m = this.originalMargins.top;
    if (this.marginTopSystemWindowInsets) {
      i = this.topMarginWindowInset;
    } else {
      i = 0;
    } 
    m += i;
    int n = this.originalMargins.bottom;
    int i = bool;
    if (this.marginBottomSystemWindowInsets)
      i = this.bottomMarginWindowInset; 
    i = n + i;
    ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)layoutParams;
    if (marginLayoutParams.bottomMargin != i || marginLayoutParams.leftMargin != j || marginLayoutParams.rightMargin != k || marginLayoutParams.topMargin != m) {
      marginLayoutParams.bottomMargin = i;
      marginLayoutParams.leftMargin = j;
      marginLayoutParams.rightMargin = k;
      marginLayoutParams.topMargin = m;
      requestLayout();
    } 
  }
  
  public void setLayoutParams(ViewGroup.LayoutParams paramLayoutParams) {
    super.setLayoutParams(paramLayoutParams);
    if (paramLayoutParams instanceof ViewGroup.MarginLayoutParams) {
      ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)paramLayoutParams;
      this.originalMargins = new Rect(marginLayoutParams.leftMargin, marginLayoutParams.topMargin, marginLayoutParams.rightMargin, marginLayoutParams.bottomMargin);
      updateMargins();
    } else {
      this.originalMargins = null;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\floatingtoolbar\FloatingToolbarLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */