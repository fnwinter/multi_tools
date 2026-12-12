package com.google.android.material.progressindicator;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.util.TypedValue;
import androidx.appcompat.R;
import com.google.android.material.R;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.resources.MaterialResources;

public abstract class BaseProgressIndicatorSpec {
  public int hideAnimationBehavior;
  
  public float indeterminateAnimatorDurationScale;
  
  public int[] indicatorColors = new int[0];
  
  public int indicatorTrackGapSize;
  
  public int showAnimationBehavior;
  
  public int trackColor;
  
  public int trackCornerRadius;
  
  public float trackCornerRadiusFraction;
  
  public int trackThickness;
  
  public boolean useRelativeTrackCornerRadius;
  
  public int waveAmplitude;
  
  public int waveSpeed;
  
  public int wavelengthDeterminate;
  
  public int wavelengthIndeterminate;
  
  protected BaseProgressIndicatorSpec(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    int i = paramContext.getResources().getDimensionPixelSize(R.dimen.mtrl_progress_track_thickness);
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(paramContext, paramAttributeSet, R.styleable.BaseProgressIndicator, paramInt1, paramInt2, new int[0]);
    this.trackThickness = MaterialResources.getDimensionPixelSize(paramContext, typedArray, R.styleable.BaseProgressIndicator_trackThickness, i);
    TypedValue typedValue = typedArray.peekValue(R.styleable.BaseProgressIndicator_trackCornerRadius);
    if (typedValue != null)
      if (typedValue.type == 5) {
        this.trackCornerRadius = Math.min(TypedValue.complexToDimensionPixelSize(typedValue.data, typedArray.getResources().getDisplayMetrics()), this.trackThickness / 2);
        this.useRelativeTrackCornerRadius = false;
      } else if (typedValue.type == 6) {
        this.trackCornerRadiusFraction = Math.min(typedValue.getFraction(1.0F, 1.0F), 0.5F);
        this.useRelativeTrackCornerRadius = true;
      }  
    this.showAnimationBehavior = typedArray.getInt(R.styleable.BaseProgressIndicator_showAnimationBehavior, 0);
    this.hideAnimationBehavior = typedArray.getInt(R.styleable.BaseProgressIndicator_hideAnimationBehavior, 0);
    this.indicatorTrackGapSize = typedArray.getDimensionPixelSize(R.styleable.BaseProgressIndicator_indicatorTrackGapSize, 0);
    paramInt1 = Math.abs(typedArray.getDimensionPixelSize(R.styleable.BaseProgressIndicator_wavelength, 0));
    this.wavelengthDeterminate = Math.abs(typedArray.getDimensionPixelSize(R.styleable.BaseProgressIndicator_wavelengthDeterminate, paramInt1));
    this.wavelengthIndeterminate = Math.abs(typedArray.getDimensionPixelSize(R.styleable.BaseProgressIndicator_wavelengthIndeterminate, paramInt1));
    this.waveAmplitude = Math.abs(typedArray.getDimensionPixelSize(R.styleable.BaseProgressIndicator_waveAmplitude, 0));
    this.waveSpeed = typedArray.getDimensionPixelSize(R.styleable.BaseProgressIndicator_waveSpeed, 0);
    this.indeterminateAnimatorDurationScale = typedArray.getFloat(R.styleable.BaseProgressIndicator_indeterminateAnimatorDurationScale, 1.0F);
    loadIndicatorColors(paramContext, typedArray);
    loadTrackColor(paramContext, typedArray);
    typedArray.recycle();
  }
  
  private void loadIndicatorColors(Context paramContext, TypedArray paramTypedArray) {
    if (!paramTypedArray.hasValue(R.styleable.BaseProgressIndicator_indicatorColor)) {
      this.indicatorColors = new int[] { MaterialColors.getColor(paramContext, R.attr.colorPrimary, -1) };
      return;
    } 
    if ((paramTypedArray.peekValue(R.styleable.BaseProgressIndicator_indicatorColor)).type != 1) {
      this.indicatorColors = new int[] { paramTypedArray.getColor(R.styleable.BaseProgressIndicator_indicatorColor, -1) };
      return;
    } 
    int[] arrayOfInt = paramContext.getResources().getIntArray(paramTypedArray.getResourceId(R.styleable.BaseProgressIndicator_indicatorColor, -1));
    this.indicatorColors = arrayOfInt;
    if (arrayOfInt.length != 0)
      return; 
    throw new IllegalArgumentException("indicatorColors cannot be empty when indicatorColor is not used.");
  }
  
  private void loadTrackColor(Context paramContext, TypedArray paramTypedArray) {
    if (paramTypedArray.hasValue(R.styleable.BaseProgressIndicator_trackColor)) {
      this.trackColor = paramTypedArray.getColor(R.styleable.BaseProgressIndicator_trackColor, -1);
      return;
    } 
    this.trackColor = this.indicatorColors[0];
    TypedArray typedArray = paramContext.getTheme().obtainStyledAttributes(new int[] { 16842803 });
    float f = typedArray.getFloat(0, 0.2F);
    typedArray.recycle();
    int i = (int)(f * 255.0F);
    this.trackColor = MaterialColors.compositeARGBWithAlpha(this.trackColor, i);
  }
  
  public int getTrackCornerRadiusInPx() {
    int i;
    if (this.useRelativeTrackCornerRadius) {
      i = (int)(this.trackThickness * this.trackCornerRadiusFraction);
    } else {
      i = this.trackCornerRadius;
    } 
    return i;
  }
  
  public boolean hasWavyEffect(boolean paramBoolean) {
    if (this.waveAmplitude > 0 && ((!paramBoolean && this.wavelengthIndeterminate > 0) || (paramBoolean && this.wavelengthDeterminate > 0))) {
      paramBoolean = true;
    } else {
      paramBoolean = false;
    } 
    return paramBoolean;
  }
  
  public boolean isHideAnimationEnabled() {
    boolean bool;
    if (this.hideAnimationBehavior != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isShowAnimationEnabled() {
    boolean bool;
    if (this.showAnimationBehavior != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean useStrokeCap() {
    boolean bool;
    if (this.useRelativeTrackCornerRadius && this.trackCornerRadiusFraction == 0.5F) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  void validateSpec() {
    if (this.indicatorTrackGapSize >= 0)
      return; 
    throw new IllegalArgumentException("indicatorTrackGapSize must be >= 0.");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\progressindicator\BaseProgressIndicatorSpec.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */