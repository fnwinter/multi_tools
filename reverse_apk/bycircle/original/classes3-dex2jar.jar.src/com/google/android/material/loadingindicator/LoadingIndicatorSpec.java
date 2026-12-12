package com.google.android.material.loadingindicator;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import androidx.appcompat.R;
import com.google.android.material.R;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.internal.ThemeEnforcement;

public final class LoadingIndicatorSpec {
  int containerColor;
  
  int containerHeight;
  
  int containerWidth;
  
  int[] indicatorColors = new int[0];
  
  int indicatorSize;
  
  boolean scaleToFit = false;
  
  public LoadingIndicatorSpec(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.loadingIndicatorStyle);
  }
  
  public LoadingIndicatorSpec(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    this(paramContext, paramAttributeSet, paramInt, LoadingIndicator.DEF_STYLE_RES);
  }
  
  public LoadingIndicatorSpec(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    int j = paramContext.getResources().getDimensionPixelSize(R.dimen.m3_loading_indicator_shape_size);
    int i = paramContext.getResources().getDimensionPixelSize(R.dimen.m3_loading_indicator_container_size);
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(paramContext, paramAttributeSet, R.styleable.LoadingIndicator, paramInt1, paramInt2, new int[0]);
    this.indicatorSize = typedArray.getDimensionPixelSize(R.styleable.LoadingIndicator_indicatorSize, j);
    this.containerWidth = typedArray.getDimensionPixelSize(R.styleable.LoadingIndicator_containerWidth, i);
    this.containerHeight = typedArray.getDimensionPixelSize(R.styleable.LoadingIndicator_containerHeight, i);
    loadIndicatorColors(paramContext, typedArray);
    this.containerColor = typedArray.getColor(R.styleable.LoadingIndicator_containerColor, 0);
    typedArray.recycle();
  }
  
  private void loadIndicatorColors(Context paramContext, TypedArray paramTypedArray) {
    if (!paramTypedArray.hasValue(R.styleable.LoadingIndicator_indicatorColor)) {
      this.indicatorColors = new int[] { MaterialColors.getColor(paramContext, R.attr.colorPrimary, -1) };
      return;
    } 
    if ((paramTypedArray.peekValue(R.styleable.LoadingIndicator_indicatorColor)).type != 1) {
      this.indicatorColors = new int[] { paramTypedArray.getColor(R.styleable.LoadingIndicator_indicatorColor, -1) };
      return;
    } 
    int[] arrayOfInt = paramContext.getResources().getIntArray(paramTypedArray.getResourceId(R.styleable.LoadingIndicator_indicatorColor, -1));
    this.indicatorColors = arrayOfInt;
    if (arrayOfInt.length != 0)
      return; 
    throw new IllegalArgumentException("indicatorColors cannot be empty when indicatorColor is not used.");
  }
  
  public void setScaleToFit(boolean paramBoolean) {
    this.scaleToFit = paramBoolean;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\loadingindicator\LoadingIndicatorSpec.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */