package com.google.android.material.progressindicator;

import android.content.Context;
import android.util.AttributeSet;
import com.google.android.material.R;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.Objects;

public class LinearProgressIndicator extends BaseProgressIndicator<LinearProgressIndicatorSpec> {
  public static final int DEF_STYLE_RES = R.style.Widget_MaterialComponents_LinearProgressIndicator;
  
  public static final int INDETERMINATE_ANIMATION_TYPE_CONTIGUOUS = 0;
  
  public static final int INDETERMINATE_ANIMATION_TYPE_DISJOINT = 1;
  
  public static final int INDICATOR_DIRECTION_END_TO_START = 3;
  
  public static final int INDICATOR_DIRECTION_LEFT_TO_RIGHT = 0;
  
  public static final int INDICATOR_DIRECTION_RIGHT_TO_LEFT = 1;
  
  public static final int INDICATOR_DIRECTION_START_TO_END = 2;
  
  public LinearProgressIndicator(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public LinearProgressIndicator(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.linearProgressIndicatorStyle);
  }
  
  public LinearProgressIndicator(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt, DEF_STYLE_RES);
    initializeDrawables();
    this.initialized = true;
  }
  
  private void initializeDrawables() {
    LinearDrawingDelegate linearDrawingDelegate = new LinearDrawingDelegate(this.spec);
    setIndeterminateDrawable(IndeterminateDrawable.createLinearDrawable(getContext(), this.spec, linearDrawingDelegate));
    setProgressDrawable(DeterminateDrawable.createLinearDrawable(getContext(), this.spec, linearDrawingDelegate));
  }
  
  LinearProgressIndicatorSpec createSpec(Context paramContext, AttributeSet paramAttributeSet) {
    return new LinearProgressIndicatorSpec(paramContext, paramAttributeSet);
  }
  
  public int getIndeterminateAnimationType() {
    return this.spec.indeterminateAnimationType;
  }
  
  public int getIndicatorDirection() {
    return this.spec.indicatorDirection;
  }
  
  public int getTrackInnerCornerRadius() {
    return this.spec.trackInnerCornerRadius;
  }
  
  public Integer getTrackStopIndicatorPadding() {
    return this.spec.trackStopIndicatorPadding;
  }
  
  public int getTrackStopIndicatorSize() {
    return this.spec.trackStopIndicatorSize;
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    // Byte code:
    //   0: aload_0
    //   1: iload_1
    //   2: iload_2
    //   3: iload_3
    //   4: iload #4
    //   6: iload #5
    //   8: invokespecial onLayout : (ZIIII)V
    //   11: aload_0
    //   12: getfield spec : Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    //   15: checkcast com/google/android/material/progressindicator/LinearProgressIndicatorSpec
    //   18: astore #7
    //   20: aload_0
    //   21: getfield spec : Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    //   24: checkcast com/google/android/material/progressindicator/LinearProgressIndicatorSpec
    //   27: getfield indicatorDirection : I
    //   30: istore_2
    //   31: iconst_1
    //   32: istore #6
    //   34: iload #6
    //   36: istore_1
    //   37: iload_2
    //   38: iconst_1
    //   39: if_icmpeq -> 96
    //   42: aload_0
    //   43: invokevirtual getLayoutDirection : ()I
    //   46: iconst_1
    //   47: if_icmpne -> 67
    //   50: iload #6
    //   52: istore_1
    //   53: aload_0
    //   54: getfield spec : Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    //   57: checkcast com/google/android/material/progressindicator/LinearProgressIndicatorSpec
    //   60: getfield indicatorDirection : I
    //   63: iconst_2
    //   64: if_icmpeq -> 96
    //   67: aload_0
    //   68: invokevirtual getLayoutDirection : ()I
    //   71: ifne -> 94
    //   74: aload_0
    //   75: getfield spec : Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    //   78: checkcast com/google/android/material/progressindicator/LinearProgressIndicatorSpec
    //   81: getfield indicatorDirection : I
    //   84: iconst_3
    //   85: if_icmpne -> 94
    //   88: iload #6
    //   90: istore_1
    //   91: goto -> 96
    //   94: iconst_0
    //   95: istore_1
    //   96: aload #7
    //   98: iload_1
    //   99: putfield drawHorizontallyInverse : Z
    //   102: return
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    paramInt1 -= getPaddingLeft() + getPaddingRight();
    paramInt2 -= getPaddingTop() + getPaddingBottom();
    IndeterminateDrawable<LinearProgressIndicatorSpec> indeterminateDrawable = getIndeterminateDrawable();
    if (indeterminateDrawable != null)
      indeterminateDrawable.setBounds(0, 0, paramInt1, paramInt2); 
    DeterminateDrawable<LinearProgressIndicatorSpec> determinateDrawable = getProgressDrawable();
    if (determinateDrawable != null)
      determinateDrawable.setBounds(0, 0, paramInt1, paramInt2); 
  }
  
  public void setIndeterminateAnimationType(int paramInt) {
    if (this.spec.indeterminateAnimationType == paramInt)
      return; 
    if (!visibleToUser() || !isIndeterminate()) {
      this.spec.indeterminateAnimationType = paramInt;
      this.spec.validateSpec();
      if (paramInt == 0) {
        getIndeterminateDrawable().setAnimatorDelegate(new LinearIndeterminateContiguousAnimatorDelegate(this.spec));
      } else {
        getIndeterminateDrawable().setAnimatorDelegate(new LinearIndeterminateDisjointAnimatorDelegate(getContext(), this.spec));
      } 
      registerSwitchIndeterminateModeCallback();
      invalidate();
      return;
    } 
    throw new IllegalStateException("Cannot change indeterminate animation type while the progress indicator is show in indeterminate mode.");
  }
  
  public void setIndicatorColor(int... paramVarArgs) {
    super.setIndicatorColor(paramVarArgs);
    this.spec.validateSpec();
  }
  
  public void setIndicatorDirection(int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: getfield spec : Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    //   4: checkcast com/google/android/material/progressindicator/LinearProgressIndicatorSpec
    //   7: iload_1
    //   8: putfield indicatorDirection : I
    //   11: aload_0
    //   12: getfield spec : Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    //   15: checkcast com/google/android/material/progressindicator/LinearProgressIndicatorSpec
    //   18: astore #4
    //   20: iconst_1
    //   21: istore_3
    //   22: iload_3
    //   23: istore_2
    //   24: iload_1
    //   25: iconst_1
    //   26: if_icmpeq -> 72
    //   29: aload_0
    //   30: invokevirtual getLayoutDirection : ()I
    //   33: iconst_1
    //   34: if_icmpne -> 53
    //   37: iload_3
    //   38: istore_2
    //   39: aload_0
    //   40: getfield spec : Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    //   43: checkcast com/google/android/material/progressindicator/LinearProgressIndicatorSpec
    //   46: getfield indicatorDirection : I
    //   49: iconst_2
    //   50: if_icmpeq -> 72
    //   53: aload_0
    //   54: invokevirtual getLayoutDirection : ()I
    //   57: ifne -> 70
    //   60: iload_1
    //   61: iconst_3
    //   62: if_icmpne -> 70
    //   65: iload_3
    //   66: istore_2
    //   67: goto -> 72
    //   70: iconst_0
    //   71: istore_2
    //   72: aload #4
    //   74: iload_2
    //   75: putfield drawHorizontallyInverse : Z
    //   78: aload_0
    //   79: invokevirtual invalidate : ()V
    //   82: return
  }
  
  public void setProgressCompat(int paramInt, boolean paramBoolean) {
    if (this.spec != null && this.spec.indeterminateAnimationType == 0 && isIndeterminate())
      return; 
    super.setProgressCompat(paramInt, paramBoolean);
  }
  
  public void setTrackCornerRadius(int paramInt) {
    super.setTrackCornerRadius(paramInt);
    this.spec.validateSpec();
    invalidate();
  }
  
  public void setTrackInnerCornerRadius(int paramInt) {
    if (this.spec.trackInnerCornerRadius != paramInt) {
      this.spec.trackInnerCornerRadius = Math.round(Math.min(paramInt, this.spec.trackThickness / 2.0F));
      this.spec.useRelativeTrackInnerCornerRadius = false;
      this.spec.hasInnerCornerRadius = true;
      this.spec.validateSpec();
      invalidate();
    } 
  }
  
  public void setTrackInnerCornerRadiusFraction(float paramFloat) {
    if (this.spec.trackInnerCornerRadiusFraction != paramFloat) {
      this.spec.trackInnerCornerRadiusFraction = Math.min(paramFloat, 0.5F);
      this.spec.useRelativeTrackInnerCornerRadius = true;
      this.spec.hasInnerCornerRadius = true;
      this.spec.validateSpec();
      invalidate();
    } 
  }
  
  public void setTrackStopIndicatorPadding(Integer paramInteger) {
    if (!Objects.equals(this.spec.trackStopIndicatorPadding, paramInteger)) {
      this.spec.trackStopIndicatorPadding = paramInteger;
      invalidate();
    } 
  }
  
  public void setTrackStopIndicatorSize(int paramInt) {
    if (this.spec.trackStopIndicatorSize != paramInt) {
      this.spec.trackStopIndicatorSize = Math.min(paramInt, this.spec.trackThickness);
      this.spec.validateSpec();
      invalidate();
    } 
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface IndeterminateAnimationType {}
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface IndicatorDirection {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\progressindicator\LinearProgressIndicator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */