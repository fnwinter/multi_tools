package com.google.android.material.loadingindicator;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewParent;
import android.widget.ProgressBar;
import androidx.appcompat.R;
import com.google.android.material.R;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.progressindicator.AnimatorDurationScaleProvider;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;
import java.util.Arrays;

public final class LoadingIndicator extends View implements Drawable.Callback {
  static final int DEF_STYLE_RES = R.style.Widget_Material3_LoadingIndicator;
  
  private final LoadingIndicatorDrawable drawable;
  
  private final LoadingIndicatorSpec specs;
  
  public LoadingIndicator(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public LoadingIndicator(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.loadingIndicatorStyle);
  }
  
  public LoadingIndicator(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, DEF_STYLE_RES), paramAttributeSet, paramInt);
    paramContext = getContext();
    LoadingIndicatorDrawable loadingIndicatorDrawable = LoadingIndicatorDrawable.create(paramContext, new LoadingIndicatorSpec(paramContext, paramAttributeSet, paramInt));
    this.drawable = loadingIndicatorDrawable;
    loadingIndicatorDrawable.setCallback(this);
    this.specs = (loadingIndicatorDrawable.getDrawingDelegate()).specs;
    setAnimatorDurationScaleProvider(new AnimatorDurationScaleProvider());
  }
  
  public CharSequence getAccessibilityClassName() {
    return ProgressBar.class.getName();
  }
  
  public int getContainerColor() {
    return this.specs.containerColor;
  }
  
  public int getContainerHeight() {
    return this.specs.containerHeight;
  }
  
  public int getContainerWidth() {
    return this.specs.containerWidth;
  }
  
  public LoadingIndicatorDrawable getDrawable() {
    return this.drawable;
  }
  
  public int[] getIndicatorColor() {
    return this.specs.indicatorColors;
  }
  
  public int getIndicatorSize() {
    return this.specs.indicatorSize;
  }
  
  public void invalidateDrawable(Drawable paramDrawable) {
    invalidate();
  }
  
  boolean isEffectivelyVisible() {
    LoadingIndicator loadingIndicator = this;
    while (true) {
      int i = loadingIndicator.getVisibility();
      boolean bool = false;
      if (i != 0)
        return false; 
      ViewParent viewParent = loadingIndicator.getParent();
      if (viewParent == null) {
        if (getWindowVisibility() == 0)
          bool = true; 
        return bool;
      } 
      if (!(viewParent instanceof View))
        return true; 
      View view = (View)viewParent;
    } 
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    int i = paramCanvas.save();
    if (getPaddingLeft() != 0 || getPaddingTop() != 0)
      paramCanvas.translate(getPaddingLeft(), getPaddingTop()); 
    if (getPaddingRight() != 0 || getPaddingBottom() != 0)
      paramCanvas.clipRect(0, 0, getWidth() - getPaddingLeft() + getPaddingRight(), getHeight() - getPaddingTop() + getPaddingBottom()); 
    this.drawable.draw(paramCanvas);
    paramCanvas.restoreToCount(i);
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    int m = View.MeasureSpec.getMode(paramInt1);
    int i = View.MeasureSpec.getMode(paramInt2);
    int i1 = View.MeasureSpec.getSize(paramInt1);
    int k = View.MeasureSpec.getSize(paramInt2);
    LoadingIndicatorDrawingDelegate loadingIndicatorDrawingDelegate = this.drawable.getDrawingDelegate();
    int n = loadingIndicatorDrawingDelegate.getPreferredWidth() + getPaddingLeft() + getPaddingRight();
    int j = loadingIndicatorDrawingDelegate.getPreferredHeight() + getPaddingTop() + getPaddingBottom();
    if (m == Integer.MIN_VALUE) {
      paramInt1 = View.MeasureSpec.makeMeasureSpec(Math.min(i1, n), 1073741824);
    } else if (m == 0) {
      paramInt1 = View.MeasureSpec.makeMeasureSpec(n, 1073741824);
    } 
    if (i == Integer.MIN_VALUE) {
      paramInt2 = View.MeasureSpec.makeMeasureSpec(Math.min(k, j), 1073741824);
    } else if (i == 0) {
      paramInt2 = View.MeasureSpec.makeMeasureSpec(j, 1073741824);
    } 
    super.onMeasure(paramInt1, paramInt2);
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    this.drawable.setBounds(0, 0, paramInt1, paramInt2);
  }
  
  protected void onVisibilityChanged(View paramView, int paramInt) {
    boolean bool;
    super.onVisibilityChanged(paramView, paramInt);
    LoadingIndicatorDrawable loadingIndicatorDrawable = this.drawable;
    boolean bool1 = visibleToUser();
    if (paramInt == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    loadingIndicatorDrawable.setVisible(bool1, false, bool);
  }
  
  protected void onWindowVisibilityChanged(int paramInt) {
    boolean bool;
    super.onWindowVisibilityChanged(paramInt);
    LoadingIndicatorDrawable loadingIndicatorDrawable = this.drawable;
    boolean bool1 = visibleToUser();
    if (paramInt == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    loadingIndicatorDrawable.setVisible(bool1, false, bool);
  }
  
  public void setAnimatorDurationScaleProvider(AnimatorDurationScaleProvider paramAnimatorDurationScaleProvider) {
    this.drawable.animatorDurationScaleProvider = paramAnimatorDurationScaleProvider;
  }
  
  public void setContainerColor(int paramInt) {
    if (this.specs.containerColor != paramInt) {
      this.specs.containerColor = paramInt;
      invalidate();
    } 
  }
  
  public void setContainerHeight(int paramInt) {
    if (this.specs.containerHeight != paramInt) {
      this.specs.containerHeight = paramInt;
      requestLayout();
      invalidate();
    } 
  }
  
  public void setContainerWidth(int paramInt) {
    if (this.specs.containerWidth != paramInt) {
      this.specs.containerWidth = paramInt;
      requestLayout();
      invalidate();
    } 
  }
  
  public void setIndicatorColor(int... paramVarArgs) {
    int[] arrayOfInt = paramVarArgs;
    if (paramVarArgs.length == 0) {
      arrayOfInt = new int[1];
      arrayOfInt[0] = MaterialColors.getColor(getContext(), R.attr.colorPrimary, -1);
    } 
    if (!Arrays.equals(getIndicatorColor(), arrayOfInt)) {
      this.specs.indicatorColors = arrayOfInt;
      this.drawable.getAnimatorDelegate().invalidateSpecValues();
      invalidate();
    } 
  }
  
  public void setIndicatorSize(int paramInt) {
    if (this.specs.indicatorSize != paramInt) {
      this.specs.indicatorSize = paramInt;
      requestLayout();
      invalidate();
    } 
  }
  
  boolean visibleToUser() {
    boolean bool;
    if (isAttachedToWindow() && getWindowVisibility() == 0 && isEffectivelyVisible()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\loadingindicator\LoadingIndicator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */