package com.google.android.material.progressindicator;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.util.TypedValue;
import com.google.android.material.R;
import com.google.android.material.internal.ThemeEnforcement;

public final class LinearProgressIndicatorSpec extends BaseProgressIndicatorSpec {
  boolean drawHorizontallyInverse;
  
  public boolean hasInnerCornerRadius;
  
  public int indeterminateAnimationType;
  
  public int indicatorDirection;
  
  public int trackInnerCornerRadius;
  
  public float trackInnerCornerRadiusFraction;
  
  public Integer trackStopIndicatorPadding;
  
  public int trackStopIndicatorSize;
  
  public boolean useRelativeTrackInnerCornerRadius;
  
  public LinearProgressIndicatorSpec(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.linearProgressIndicatorStyle);
  }
  
  public LinearProgressIndicatorSpec(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    this(paramContext, paramAttributeSet, paramInt, LinearProgressIndicator.DEF_STYLE_RES);
  }
  
  public LinearProgressIndicatorSpec(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    super(paramContext, paramAttributeSet, paramInt1, paramInt2);
    int[] arrayOfInt = R.styleable.LinearProgressIndicator;
    paramInt1 = R.attr.linearProgressIndicatorStyle;
    paramInt2 = LinearProgressIndicator.DEF_STYLE_RES;
    boolean bool = false;
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(paramContext, paramAttributeSet, arrayOfInt, paramInt1, paramInt2, new int[0]);
    this.indeterminateAnimationType = typedArray.getInt(R.styleable.LinearProgressIndicator_indeterminateAnimationType, 1);
    this.indicatorDirection = typedArray.getInt(R.styleable.LinearProgressIndicator_indicatorDirectionLinear, 0);
    this.trackStopIndicatorSize = Math.min(typedArray.getDimensionPixelSize(R.styleable.LinearProgressIndicator_trackStopIndicatorSize, 0), this.trackThickness);
    if (typedArray.hasValue(R.styleable.LinearProgressIndicator_trackStopIndicatorPadding))
      this.trackStopIndicatorPadding = Integer.valueOf(typedArray.getDimensionPixelSize(R.styleable.LinearProgressIndicator_trackStopIndicatorPadding, 0)); 
    TypedValue typedValue = typedArray.peekValue(R.styleable.LinearProgressIndicator_trackInnerCornerRadius);
    if (typedValue != null)
      if (typedValue.type == 5) {
        this.trackInnerCornerRadius = Math.min(TypedValue.complexToDimensionPixelSize(typedValue.data, typedArray.getResources().getDisplayMetrics()), this.trackThickness / 2);
        this.useRelativeTrackInnerCornerRadius = false;
        this.hasInnerCornerRadius = true;
      } else if (typedValue.type == 6) {
        this.trackInnerCornerRadiusFraction = Math.min(typedValue.getFraction(1.0F, 1.0F), 0.5F);
        this.useRelativeTrackInnerCornerRadius = true;
        this.hasInnerCornerRadius = true;
      }  
    typedArray.recycle();
    validateSpec();
    if (this.indicatorDirection == 1)
      bool = true; 
    this.drawHorizontallyInverse = bool;
  }
  
  public int getTrackInnerCornerRadiusInPx() {
    int i;
    if (!this.hasInnerCornerRadius) {
      i = getTrackCornerRadiusInPx();
    } else if (this.useRelativeTrackInnerCornerRadius) {
      i = (int)(this.trackThickness * this.trackInnerCornerRadiusFraction);
    } else {
      i = this.trackInnerCornerRadius;
    } 
    return i;
  }
  
  public boolean useStrokeCap() {
    boolean bool;
    if (super.useStrokeCap() && getTrackInnerCornerRadiusInPx() == getTrackCornerRadiusInPx()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  void validateSpec() {
    super.validateSpec();
    if (this.trackStopIndicatorSize >= 0) {
      if (this.indeterminateAnimationType == 0)
        if ((getTrackCornerRadiusInPx() <= 0 && (!this.hasInnerCornerRadius || getTrackInnerCornerRadiusInPx() <= 0)) || this.indicatorTrackGapSize != 0) {
          if (this.indicatorColors.length < 3)
            throw new IllegalArgumentException("Contiguous indeterminate animation must be used with 3 or more indicator colors."); 
        } else {
          throw new IllegalArgumentException("Rounded corners without gap are not supported in contiguous indeterminate animation.");
        }  
      return;
    } 
    throw new IllegalArgumentException("Stop indicator size must be >= 0.");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\progressindicator\LinearProgressIndicatorSpec.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */