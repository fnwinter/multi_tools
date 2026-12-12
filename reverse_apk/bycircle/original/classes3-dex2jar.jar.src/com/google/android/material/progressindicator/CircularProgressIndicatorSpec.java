package com.google.android.material.progressindicator;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import com.google.android.material.R;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.resources.MaterialResources;

public final class CircularProgressIndicatorSpec extends BaseProgressIndicatorSpec {
  public int indeterminateAnimationType;
  
  public boolean indeterminateTrackVisible;
  
  public int indicatorDirection;
  
  public int indicatorInset;
  
  public int indicatorSize;
  
  public CircularProgressIndicatorSpec(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.circularProgressIndicatorStyle);
  }
  
  public CircularProgressIndicatorSpec(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    this(paramContext, paramAttributeSet, paramInt, CircularProgressIndicator.DEF_STYLE_RES);
  }
  
  public CircularProgressIndicatorSpec(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    super(paramContext, paramAttributeSet, paramInt1, paramInt2);
    int i = paramContext.getResources().getDimensionPixelSize(R.dimen.mtrl_progress_circular_size_medium);
    int j = paramContext.getResources().getDimensionPixelSize(R.dimen.mtrl_progress_circular_inset_medium);
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(paramContext, paramAttributeSet, R.styleable.CircularProgressIndicator, paramInt1, paramInt2, new int[0]);
    this.indeterminateAnimationType = typedArray.getInt(R.styleable.CircularProgressIndicator_indeterminateAnimationTypeCircular, 0);
    this.indicatorSize = Math.max(MaterialResources.getDimensionPixelSize(paramContext, typedArray, R.styleable.CircularProgressIndicator_indicatorSize, i), this.trackThickness * 2);
    this.indicatorInset = MaterialResources.getDimensionPixelSize(paramContext, typedArray, R.styleable.CircularProgressIndicator_indicatorInset, j);
    this.indicatorDirection = typedArray.getInt(R.styleable.CircularProgressIndicator_indicatorDirectionCircular, 0);
    this.indeterminateTrackVisible = typedArray.getBoolean(R.styleable.CircularProgressIndicator_indeterminateTrackVisible, true);
    typedArray.recycle();
    validateSpec();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\progressindicator\CircularProgressIndicatorSpec.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */