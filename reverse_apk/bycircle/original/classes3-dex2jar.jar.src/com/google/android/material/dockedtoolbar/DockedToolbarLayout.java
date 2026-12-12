package com.google.android.material.dockedtoolbar;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.appcompat.widget.TintTypedArray;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.graphics.Insets;
import androidx.core.view.WindowInsetsCompat;
import com.google.android.material.R;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.ShapeAppearanceModel;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;

public class DockedToolbarLayout extends FrameLayout {
  private static final int DEF_STYLE_RES = R.style.Widget_Material3_DockedToolbar;
  
  private static final String TAG = "DockedToolbarLayout";
  
  private Boolean paddingBottomSystemWindowInsets;
  
  private Boolean paddingTopSystemWindowInsets;
  
  public DockedToolbarLayout(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public DockedToolbarLayout(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.dockedToolbarStyle);
  }
  
  public DockedToolbarLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    this(paramContext, paramAttributeSet, paramInt, DEF_STYLE_RES);
  }
  
  public DockedToolbarLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt1, paramInt2), paramAttributeSet, paramInt1);
    Context context = getContext();
    TintTypedArray tintTypedArray = ThemeEnforcement.obtainTintedStyledAttributes(context, paramAttributeSet, R.styleable.DockedToolbar, paramInt1, paramInt2, new int[0]);
    if (tintTypedArray.hasValue(R.styleable.DockedToolbar_backgroundTint)) {
      int i = tintTypedArray.getColor(R.styleable.DockedToolbar_backgroundTint, 0);
      MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable(ShapeAppearanceModel.builder(context, paramAttributeSet, paramInt1, paramInt2).build());
      materialShapeDrawable.setFillColor(ColorStateList.valueOf(i));
      setBackground((Drawable)materialShapeDrawable);
    } 
    if (tintTypedArray.hasValue(R.styleable.DockedToolbar_paddingTopSystemWindowInsets))
      this.paddingTopSystemWindowInsets = Boolean.valueOf(tintTypedArray.getBoolean(R.styleable.DockedToolbar_paddingTopSystemWindowInsets, true)); 
    if (tintTypedArray.hasValue(R.styleable.DockedToolbar_paddingBottomSystemWindowInsets))
      this.paddingBottomSystemWindowInsets = Boolean.valueOf(tintTypedArray.getBoolean(R.styleable.DockedToolbar_paddingBottomSystemWindowInsets, true)); 
    ViewUtils.doOnApplyWindowInsets((View)this, new ViewUtils.OnApplyWindowInsetsListener() {
          final DockedToolbarLayout this$0;
          
          public WindowInsetsCompat onApplyWindowInsets(View param1View, WindowInsetsCompat param1WindowInsetsCompat, ViewUtils.RelativePadding param1RelativePadding) {
            byte b1;
            byte b2;
            if (DockedToolbarLayout.this.paddingTopSystemWindowInsets != null && DockedToolbarLayout.this.paddingBottomSystemWindowInsets != null && !DockedToolbarLayout.this.paddingTopSystemWindowInsets.booleanValue() && !DockedToolbarLayout.this.paddingBottomSystemWindowInsets.booleanValue())
              return param1WindowInsetsCompat; 
            Insets insets = param1WindowInsetsCompat.getInsets(WindowInsetsCompat.Type.systemBars() | WindowInsetsCompat.Type.displayCutout() | WindowInsetsCompat.Type.ime());
            int j = insets.bottom;
            int i = insets.top;
            ViewGroup.LayoutParams layoutParams = param1View.getLayoutParams();
            if (DockedToolbarLayout.this.hasGravity(layoutParams, 48) && DockedToolbarLayout.this.paddingTopSystemWindowInsets == null && DockedToolbarLayout.this.getFitsSystemWindows()) {
              b1 = i;
            } else {
              b1 = 0;
            } 
            if (DockedToolbarLayout.this.hasGravity(layoutParams, 80) && DockedToolbarLayout.this.paddingBottomSystemWindowInsets == null && DockedToolbarLayout.this.getFitsSystemWindows()) {
              b2 = j;
            } else {
              b2 = 0;
            } 
            if (DockedToolbarLayout.this.paddingBottomSystemWindowInsets != null)
              if (DockedToolbarLayout.this.paddingBottomSystemWindowInsets.booleanValue()) {
                b2 = j;
              } else {
                b2 = 0;
              }  
            if (DockedToolbarLayout.this.paddingTopSystemWindowInsets != null)
              if (DockedToolbarLayout.this.paddingTopSystemWindowInsets.booleanValue()) {
                b1 = i;
              } else {
                b1 = 0;
              }  
            param1RelativePadding.top += b1;
            param1RelativePadding.bottom += b2;
            param1RelativePadding.applyToView(param1View);
            return param1WindowInsetsCompat;
          }
        });
    setImportantForAccessibility(1);
    tintTypedArray.recycle();
  }
  
  private boolean hasGravity(ViewGroup.LayoutParams paramLayoutParams, int paramInt) {
    boolean bool = paramLayoutParams instanceof CoordinatorLayout.LayoutParams;
    boolean bool1 = true;
    boolean bool2 = true;
    if (bool) {
      if ((((CoordinatorLayout.LayoutParams)paramLayoutParams).gravity & paramInt) == paramInt) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
      return bool1;
    } 
    if (paramLayoutParams instanceof FrameLayout.LayoutParams) {
      if ((((FrameLayout.LayoutParams)paramLayoutParams).gravity & paramInt) != paramInt)
        bool1 = false; 
      return bool1;
    } 
    return false;
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    super.onMeasure(paramInt1, paramInt2);
    if (View.MeasureSpec.getMode(paramInt2) != 1073741824) {
      int j = getChildCount();
      int i = Math.max(getMeasuredHeight(), getSuggestedMinimumHeight() + getPaddingTop() + getPaddingBottom());
      for (paramInt2 = 0; paramInt2 < j; paramInt2++)
        measureChild(getChildAt(paramInt2), paramInt1, View.MeasureSpec.makeMeasureSpec(i, 1073741824)); 
      setMeasuredDimension(getMeasuredWidth(), i);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\dockedtoolbar\DockedToolbarLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */