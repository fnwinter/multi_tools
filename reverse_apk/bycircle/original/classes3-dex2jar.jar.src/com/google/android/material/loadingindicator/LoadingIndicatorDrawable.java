package com.google.android.material.loadingindicator;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import androidx.vectordrawable.graphics.drawable.VectorDrawableCompat;
import com.google.android.material.R;
import com.google.android.material.progressindicator.AnimatorDurationScaleProvider;

public final class LoadingIndicatorDrawable extends Drawable implements Drawable.Callback {
  int alpha;
  
  private LoadingIndicatorAnimatorDelegate animatorDelegate;
  
  AnimatorDurationScaleProvider animatorDurationScaleProvider;
  
  private final Context context;
  
  private LoadingIndicatorDrawingDelegate drawingDelegate;
  
  Paint paint;
  
  private final LoadingIndicatorSpec specs;
  
  private Drawable staticDummyDrawable;
  
  LoadingIndicatorDrawable(Context paramContext, LoadingIndicatorSpec paramLoadingIndicatorSpec, LoadingIndicatorDrawingDelegate paramLoadingIndicatorDrawingDelegate, LoadingIndicatorAnimatorDelegate paramLoadingIndicatorAnimatorDelegate) {
    this.context = paramContext;
    this.specs = paramLoadingIndicatorSpec;
    this.drawingDelegate = paramLoadingIndicatorDrawingDelegate;
    this.animatorDelegate = paramLoadingIndicatorAnimatorDelegate;
    this.animatorDurationScaleProvider = new AnimatorDurationScaleProvider();
    this.paint = new Paint();
    paramLoadingIndicatorAnimatorDelegate.registerDrawable(this);
    setAlpha(255);
  }
  
  public static LoadingIndicatorDrawable create(Context paramContext, LoadingIndicatorSpec paramLoadingIndicatorSpec) {
    LoadingIndicatorDrawable loadingIndicatorDrawable = new LoadingIndicatorDrawable(paramContext, paramLoadingIndicatorSpec, new LoadingIndicatorDrawingDelegate(paramLoadingIndicatorSpec), new LoadingIndicatorAnimatorDelegate(paramLoadingIndicatorSpec));
    loadingIndicatorDrawable.setStaticDummyDrawable((Drawable)VectorDrawableCompat.create(paramContext.getResources(), R.drawable.ic_mtrl_arrow_circle, null));
    return loadingIndicatorDrawable;
  }
  
  private boolean isSystemAnimatorDisabled() {
    AnimatorDurationScaleProvider animatorDurationScaleProvider = this.animatorDurationScaleProvider;
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (animatorDurationScaleProvider != null) {
      bool1 = bool2;
      if (animatorDurationScaleProvider.getSystemAnimatorDurationScale(this.context.getContentResolver()) == 0.0F)
        bool1 = true; 
    } 
    return bool1;
  }
  
  public void draw(Canvas paramCanvas) {
    Rect rect2 = new Rect();
    Rect rect1 = getBounds();
    if (!rect1.isEmpty() && isVisible() && paramCanvas.getClipBounds(rect2)) {
      if (isSystemAnimatorDisabled()) {
        Drawable drawable = this.staticDummyDrawable;
        if (drawable != null) {
          drawable.setBounds(rect1);
          this.staticDummyDrawable.setTint(this.specs.indicatorColors[0]);
          this.staticDummyDrawable.draw(paramCanvas);
          return;
        } 
      } 
      paramCanvas.save();
      this.drawingDelegate.adjustCanvas(paramCanvas, rect1);
      this.drawingDelegate.drawContainer(paramCanvas, this.paint, this.specs.containerColor, getAlpha());
      this.drawingDelegate.drawIndicator(paramCanvas, this.paint, this.animatorDelegate.indicatorState, getAlpha());
      paramCanvas.restore();
    } 
  }
  
  public int getAlpha() {
    return this.alpha;
  }
  
  LoadingIndicatorAnimatorDelegate getAnimatorDelegate() {
    return this.animatorDelegate;
  }
  
  LoadingIndicatorDrawingDelegate getDrawingDelegate() {
    return this.drawingDelegate;
  }
  
  public int getIntrinsicHeight() {
    return this.drawingDelegate.getPreferredHeight();
  }
  
  public int getIntrinsicWidth() {
    return this.drawingDelegate.getPreferredWidth();
  }
  
  public int getOpacity() {
    return -3;
  }
  
  public Drawable getStaticDummyDrawable() {
    return this.staticDummyDrawable;
  }
  
  public void invalidateDrawable(Drawable paramDrawable) {
    Drawable.Callback callback = getCallback();
    if (callback != null)
      callback.invalidateDrawable(this); 
  }
  
  public void scheduleDrawable(Drawable paramDrawable, Runnable paramRunnable, long paramLong) {
    Drawable.Callback callback = getCallback();
    if (callback != null)
      callback.scheduleDrawable(this, paramRunnable, paramLong); 
  }
  
  public void setAlpha(int paramInt) {
    if (this.alpha != paramInt) {
      this.alpha = paramInt;
      invalidateSelf();
    } 
  }
  
  void setAnimatorDelegate(LoadingIndicatorAnimatorDelegate paramLoadingIndicatorAnimatorDelegate) {
    this.animatorDelegate = paramLoadingIndicatorAnimatorDelegate;
    paramLoadingIndicatorAnimatorDelegate.registerDrawable(this);
  }
  
  public void setColorFilter(ColorFilter paramColorFilter) {
    this.paint.setColorFilter(paramColorFilter);
    invalidateSelf();
  }
  
  void setDrawingDelegate(LoadingIndicatorDrawingDelegate paramLoadingIndicatorDrawingDelegate) {
    this.drawingDelegate = paramLoadingIndicatorDrawingDelegate;
  }
  
  public void setStaticDummyDrawable(Drawable paramDrawable) {
    this.staticDummyDrawable = paramDrawable;
  }
  
  public boolean setVisible(boolean paramBoolean1, boolean paramBoolean2) {
    return setVisible(paramBoolean1, paramBoolean2, paramBoolean1);
  }
  
  public boolean setVisible(boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3) {
    paramBoolean2 = super.setVisible(paramBoolean1, paramBoolean2);
    this.animatorDelegate.cancelAnimatorImmediately();
    if (paramBoolean1 && paramBoolean3 && !isSystemAnimatorDisabled())
      this.animatorDelegate.startAnimator(); 
    return paramBoolean2;
  }
  
  public void unscheduleDrawable(Drawable paramDrawable, Runnable paramRunnable) {
    Drawable.Callback callback = getCallback();
    if (callback != null)
      callback.unscheduleDrawable(this, paramRunnable); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\loadingindicator\LoadingIndicatorDrawable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */