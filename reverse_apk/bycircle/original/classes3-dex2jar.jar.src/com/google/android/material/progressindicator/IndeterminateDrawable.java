package com.google.android.material.progressindicator;

import android.animation.ObjectAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.drawable.Drawable;
import androidx.vectordrawable.graphics.drawable.Animatable2Compat;
import androidx.vectordrawable.graphics.drawable.VectorDrawableCompat;
import com.google.android.material.R;

public final class IndeterminateDrawable<S extends BaseProgressIndicatorSpec> extends DrawableWithAnimatedVisibilityChange {
  private IndeterminateAnimatorDelegate<ObjectAnimator> animatorDelegate;
  
  private DrawingDelegate<S> drawingDelegate;
  
  private Drawable staticDummyDrawable;
  
  IndeterminateDrawable(Context paramContext, BaseProgressIndicatorSpec paramBaseProgressIndicatorSpec, DrawingDelegate<S> paramDrawingDelegate, IndeterminateAnimatorDelegate<ObjectAnimator> paramIndeterminateAnimatorDelegate) {
    super(paramContext, paramBaseProgressIndicatorSpec);
    setDrawingDelegate(paramDrawingDelegate);
    setAnimatorDelegate(paramIndeterminateAnimatorDelegate);
  }
  
  public static IndeterminateDrawable<CircularProgressIndicatorSpec> createCircularDrawable(Context paramContext, CircularProgressIndicatorSpec paramCircularProgressIndicatorSpec) {
    return createCircularDrawable(paramContext, paramCircularProgressIndicatorSpec, new CircularDrawingDelegate(paramCircularProgressIndicatorSpec));
  }
  
  static IndeterminateDrawable<CircularProgressIndicatorSpec> createCircularDrawable(Context paramContext, CircularProgressIndicatorSpec paramCircularProgressIndicatorSpec, CircularDrawingDelegate paramCircularDrawingDelegate) {
    CircularIndeterminateAdvanceAnimatorDelegate circularIndeterminateAdvanceAnimatorDelegate;
    if (paramCircularProgressIndicatorSpec.indeterminateAnimationType == 1) {
      CircularIndeterminateRetreatAnimatorDelegate circularIndeterminateRetreatAnimatorDelegate = new CircularIndeterminateRetreatAnimatorDelegate(paramContext, paramCircularProgressIndicatorSpec);
    } else {
      circularIndeterminateAdvanceAnimatorDelegate = new CircularIndeterminateAdvanceAnimatorDelegate(paramCircularProgressIndicatorSpec);
    } 
    IndeterminateDrawable<BaseProgressIndicatorSpec> indeterminateDrawable = new IndeterminateDrawable<>(paramContext, paramCircularProgressIndicatorSpec, paramCircularDrawingDelegate, circularIndeterminateAdvanceAnimatorDelegate);
    indeterminateDrawable.setStaticDummyDrawable((Drawable)VectorDrawableCompat.create(paramContext.getResources(), R.drawable.ic_mtrl_arrow_circle, null));
    return (IndeterminateDrawable)indeterminateDrawable;
  }
  
  public static IndeterminateDrawable<LinearProgressIndicatorSpec> createLinearDrawable(Context paramContext, LinearProgressIndicatorSpec paramLinearProgressIndicatorSpec) {
    return createLinearDrawable(paramContext, paramLinearProgressIndicatorSpec, new LinearDrawingDelegate(paramLinearProgressIndicatorSpec));
  }
  
  static IndeterminateDrawable<LinearProgressIndicatorSpec> createLinearDrawable(Context paramContext, LinearProgressIndicatorSpec paramLinearProgressIndicatorSpec, LinearDrawingDelegate paramLinearDrawingDelegate) {
    LinearIndeterminateDisjointAnimatorDelegate linearIndeterminateDisjointAnimatorDelegate;
    if (paramLinearProgressIndicatorSpec.indeterminateAnimationType == 0) {
      LinearIndeterminateContiguousAnimatorDelegate linearIndeterminateContiguousAnimatorDelegate = new LinearIndeterminateContiguousAnimatorDelegate(paramLinearProgressIndicatorSpec);
    } else {
      linearIndeterminateDisjointAnimatorDelegate = new LinearIndeterminateDisjointAnimatorDelegate(paramContext, paramLinearProgressIndicatorSpec);
    } 
    return new IndeterminateDrawable<>(paramContext, paramLinearProgressIndicatorSpec, paramLinearDrawingDelegate, linearIndeterminateDisjointAnimatorDelegate);
  }
  
  private boolean isSystemAnimatorDisabled() {
    AnimatorDurationScaleProvider animatorDurationScaleProvider = this.animatorDurationScaleProvider;
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (animatorDurationScaleProvider != null) {
      bool1 = bool2;
      if (this.animatorDurationScaleProvider.getSystemAnimatorDurationScale(this.context.getContentResolver()) == 0.0F)
        bool1 = true; 
    } 
    return bool1;
  }
  
  public void draw(Canvas paramCanvas) {
    if (!getBounds().isEmpty() && isVisible() && paramCanvas.getClipBounds(this.clipBounds)) {
      boolean bool1;
      boolean bool2;
      byte b1;
      boolean bool = isSystemAnimatorDisabled();
      byte b2 = 0;
      if (bool) {
        Drawable drawable = this.staticDummyDrawable;
        if (drawable != null) {
          drawable.setBounds(getBounds());
          this.staticDummyDrawable.setTint(this.baseSpec.indicatorColors[0]);
          this.staticDummyDrawable.draw(paramCanvas);
          return;
        } 
      } 
      paramCanvas.save();
      this.drawingDelegate.validateSpecAndAdjustCanvas(paramCanvas, getBounds(), getGrowFraction(), isShowing(), isHiding());
      int j = this.baseSpec.indicatorTrackGapSize;
      int i = getAlpha();
      if (this.baseSpec instanceof LinearProgressIndicatorSpec || (this.baseSpec instanceof CircularProgressIndicatorSpec && ((CircularProgressIndicatorSpec)this.baseSpec).indeterminateTrackVisible)) {
        bool1 = true;
      } else {
        bool1 = false;
      } 
      if (bool1 && j == 0 && !this.baseSpec.hasWavyEffect(false)) {
        bool2 = true;
      } else {
        bool2 = false;
      } 
      if (bool2) {
        this.drawingDelegate.fillTrack(paramCanvas, this.paint, 0.0F, 1.0F, this.baseSpec.trackColor, i, 0);
        b1 = b2;
      } else {
        b1 = b2;
        if (bool1) {
          DrawingDelegate.ActiveIndicator activeIndicator1 = this.animatorDelegate.activeIndicators.get(0);
          DrawingDelegate.ActiveIndicator activeIndicator2 = this.animatorDelegate.activeIndicators.get(this.animatorDelegate.activeIndicators.size() - 1);
          DrawingDelegate<S> drawingDelegate = this.drawingDelegate;
          if (drawingDelegate instanceof LinearDrawingDelegate) {
            drawingDelegate.fillTrack(paramCanvas, this.paint, 0.0F, activeIndicator1.startFraction, this.baseSpec.trackColor, i, j);
            this.drawingDelegate.fillTrack(paramCanvas, this.paint, activeIndicator2.endFraction, 1.0F, this.baseSpec.trackColor, i, j);
            b1 = b2;
          } else {
            paramCanvas.save();
            paramCanvas.rotate(activeIndicator2.rotationDegree);
            this.drawingDelegate.fillTrack(paramCanvas, this.paint, activeIndicator2.endFraction, 1.0F + activeIndicator1.startFraction, this.baseSpec.trackColor, i, j);
            paramCanvas.restore();
            b1 = b2;
          } 
        } 
      } 
      while (b1 < this.animatorDelegate.activeIndicators.size()) {
        DrawingDelegate.ActiveIndicator activeIndicator = this.animatorDelegate.activeIndicators.get(b1);
        activeIndicator.phaseFraction = getPhaseFraction();
        this.drawingDelegate.fillIndicator(paramCanvas, this.paint, activeIndicator, getAlpha());
        if (b1 > 0 && !bool2 && bool1) {
          DrawingDelegate.ActiveIndicator activeIndicator1 = this.animatorDelegate.activeIndicators.get(b1 - 1);
          this.drawingDelegate.fillTrack(paramCanvas, this.paint, activeIndicator1.endFraction, activeIndicator.startFraction, this.baseSpec.trackColor, i, j);
        } 
        b1++;
      } 
      paramCanvas.restore();
    } 
  }
  
  IndeterminateAnimatorDelegate<ObjectAnimator> getAnimatorDelegate() {
    return this.animatorDelegate;
  }
  
  DrawingDelegate<S> getDrawingDelegate() {
    return this.drawingDelegate;
  }
  
  public int getIntrinsicHeight() {
    return this.drawingDelegate.getPreferredHeight();
  }
  
  public int getIntrinsicWidth() {
    return this.drawingDelegate.getPreferredWidth();
  }
  
  public Drawable getStaticDummyDrawable() {
    return this.staticDummyDrawable;
  }
  
  void setAnimatorDelegate(IndeterminateAnimatorDelegate<ObjectAnimator> paramIndeterminateAnimatorDelegate) {
    this.animatorDelegate = paramIndeterminateAnimatorDelegate;
    paramIndeterminateAnimatorDelegate.registerDrawable(this);
  }
  
  void setDrawingDelegate(DrawingDelegate<S> paramDrawingDelegate) {
    this.drawingDelegate = paramDrawingDelegate;
  }
  
  public void setStaticDummyDrawable(Drawable paramDrawable) {
    this.staticDummyDrawable = paramDrawable;
  }
  
  boolean setVisibleInternal(boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3) {
    boolean bool = super.setVisibleInternal(paramBoolean1, paramBoolean2, paramBoolean3);
    if (isSystemAnimatorDisabled()) {
      Drawable drawable = this.staticDummyDrawable;
      if (drawable != null)
        return drawable.setVisible(paramBoolean1, paramBoolean2); 
    } 
    if (!isRunning())
      this.animatorDelegate.cancelAnimatorImmediately(); 
    if (paramBoolean1 && paramBoolean3)
      this.animatorDelegate.startAnimator(); 
    return bool;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\progressindicator\IndeterminateDrawable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */