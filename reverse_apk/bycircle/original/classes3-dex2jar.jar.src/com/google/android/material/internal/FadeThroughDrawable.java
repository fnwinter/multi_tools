package com.google.android.material.internal;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.drawable.Drawable;
import androidx.core.graphics.drawable.DrawableCompat;

public class FadeThroughDrawable extends Drawable {
  private final float[] alphas;
  
  private final Drawable fadeInDrawable;
  
  private final Drawable fadeOutDrawable;
  
  private float progress;
  
  public FadeThroughDrawable(Drawable paramDrawable1, Drawable paramDrawable2) {
    byte b;
    Drawable drawable1;
    Drawable drawable2;
    if (paramDrawable1 != null) {
      drawable1 = paramDrawable1.getConstantState().newDrawable().mutate();
    } else {
      drawable1 = new EmptyDrawable();
    } 
    this.fadeOutDrawable = drawable1;
    if (paramDrawable2 != null) {
      drawable2 = paramDrawable2.getConstantState().newDrawable().mutate();
    } else {
      drawable2 = new EmptyDrawable();
    } 
    this.fadeInDrawable = drawable2;
    int i = 3;
    if (paramDrawable1 != null) {
      b = DrawableCompat.getLayoutDirection(paramDrawable1);
    } else {
      b = 3;
    } 
    if (paramDrawable2 != null)
      i = DrawableCompat.getLayoutDirection(paramDrawable2); 
    DrawableCompat.setLayoutDirection(drawable1, b);
    DrawableCompat.setLayoutDirection(drawable2, i);
    drawable2.setAlpha(0);
    this.alphas = new float[2];
  }
  
  public void draw(Canvas paramCanvas) {
    this.fadeOutDrawable.draw(paramCanvas);
    this.fadeInDrawable.draw(paramCanvas);
  }
  
  public int getIntrinsicHeight() {
    return Math.max(this.fadeOutDrawable.getIntrinsicHeight(), this.fadeInDrawable.getIntrinsicHeight());
  }
  
  public int getIntrinsicWidth() {
    return Math.max(this.fadeOutDrawable.getIntrinsicWidth(), this.fadeInDrawable.getIntrinsicWidth());
  }
  
  public int getMinimumHeight() {
    return Math.max(this.fadeOutDrawable.getMinimumHeight(), this.fadeInDrawable.getMinimumHeight());
  }
  
  public int getMinimumWidth() {
    return Math.max(this.fadeOutDrawable.getMinimumWidth(), this.fadeInDrawable.getMinimumWidth());
  }
  
  public int getOpacity() {
    return -3;
  }
  
  public boolean isStateful() {
    return (this.fadeOutDrawable.isStateful() || this.fadeInDrawable.isStateful());
  }
  
  public void setAlpha(int paramInt) {
    if (this.progress <= 0.5F) {
      this.fadeOutDrawable.setAlpha(paramInt);
      this.fadeInDrawable.setAlpha(0);
    } else {
      this.fadeOutDrawable.setAlpha(0);
      this.fadeInDrawable.setAlpha(paramInt);
    } 
    invalidateSelf();
  }
  
  public void setBounds(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.setBounds(paramInt1, paramInt2, paramInt3, paramInt4);
    this.fadeOutDrawable.setBounds(paramInt1, paramInt2, paramInt3, paramInt4);
    this.fadeInDrawable.setBounds(paramInt1, paramInt2, paramInt3, paramInt4);
  }
  
  public void setColorFilter(ColorFilter paramColorFilter) {
    this.fadeOutDrawable.setColorFilter(paramColorFilter);
    this.fadeInDrawable.setColorFilter(paramColorFilter);
    invalidateSelf();
  }
  
  public void setProgress(float paramFloat) {
    if (this.progress != paramFloat) {
      this.progress = paramFloat;
      FadeThroughUtils.calculateFadeOutAndInAlphas(paramFloat, this.alphas);
      this.fadeOutDrawable.setAlpha((int)(this.alphas[0] * 255.0F));
      this.fadeInDrawable.setAlpha((int)(this.alphas[1] * 255.0F));
      invalidateSelf();
    } 
  }
  
  public boolean setState(int[] paramArrayOfint) {
    boolean bool = this.fadeOutDrawable.setState(paramArrayOfint);
    null = this.fadeInDrawable.setState(paramArrayOfint);
    return (bool || null);
  }
  
  private static class EmptyDrawable extends Drawable {
    private EmptyDrawable() {}
    
    public void draw(Canvas param1Canvas) {}
    
    public int getOpacity() {
      return -2;
    }
    
    public void setAlpha(int param1Int) {}
    
    public void setColorFilter(ColorFilter param1ColorFilter) {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\FadeThroughDrawable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */