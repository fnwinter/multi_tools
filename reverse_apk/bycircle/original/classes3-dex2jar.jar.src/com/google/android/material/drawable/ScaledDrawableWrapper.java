package com.google.android.material.drawable;

import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import androidx.appcompat.graphics.drawable.DrawableWrapperCompat;

public class ScaledDrawableWrapper extends DrawableWrapperCompat {
  private boolean mutated;
  
  private ScaledDrawableWrapperState state;
  
  public ScaledDrawableWrapper(Drawable paramDrawable, int paramInt1, int paramInt2) {
    super(paramDrawable);
    this.state = new ScaledDrawableWrapperState(getConstantStateFrom(paramDrawable), paramInt1, paramInt2);
  }
  
  private Drawable.ConstantState getConstantStateFrom(Drawable paramDrawable) {
    if (paramDrawable != null) {
      Drawable.ConstantState constantState = paramDrawable.getConstantState();
    } else {
      paramDrawable = null;
    } 
    return (Drawable.ConstantState)paramDrawable;
  }
  
  public Drawable.ConstantState getConstantState() {
    Drawable.ConstantState constantState;
    if (this.state.canConstantState()) {
      constantState = this.state;
    } else {
      constantState = null;
    } 
    return constantState;
  }
  
  public int getIntrinsicHeight() {
    return this.state.height;
  }
  
  public int getIntrinsicWidth() {
    return this.state.width;
  }
  
  public Drawable mutate() {
    if (!this.mutated && super.mutate() == this) {
      Drawable drawable = getDrawable();
      if (drawable != null)
        drawable.mutate(); 
      this.state = new ScaledDrawableWrapperState(getConstantStateFrom(drawable), this.state.width, this.state.height);
      this.mutated = true;
    } 
    return (Drawable)this;
  }
  
  public void setDrawable(Drawable paramDrawable) {
    super.setDrawable(paramDrawable);
    ScaledDrawableWrapperState scaledDrawableWrapperState = this.state;
    if (scaledDrawableWrapperState != null) {
      ScaledDrawableWrapperState.access$202(scaledDrawableWrapperState, getConstantStateFrom(paramDrawable));
      this.mutated = false;
    } 
  }
  
  private static final class ScaledDrawableWrapperState extends Drawable.ConstantState {
    private final int height;
    
    private final int width;
    
    private Drawable.ConstantState wrappedDrawableState;
    
    ScaledDrawableWrapperState(Drawable.ConstantState param1ConstantState, int param1Int1, int param1Int2) {
      this.wrappedDrawableState = param1ConstantState;
      this.width = param1Int1;
      this.height = param1Int2;
    }
    
    boolean canConstantState() {
      boolean bool;
      if (this.wrappedDrawableState != null) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public int getChangingConfigurations() {
      boolean bool;
      Drawable.ConstantState constantState = this.wrappedDrawableState;
      if (constantState != null) {
        bool = constantState.getChangingConfigurations();
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public Drawable newDrawable() {
      return (Drawable)new ScaledDrawableWrapper(this.wrappedDrawableState.newDrawable(), this.width, this.height);
    }
    
    public Drawable newDrawable(Resources param1Resources) {
      return (Drawable)new ScaledDrawableWrapper(this.wrappedDrawableState.newDrawable(param1Resources), this.width, this.height);
    }
    
    public Drawable newDrawable(Resources param1Resources, Resources.Theme param1Theme) {
      return (Drawable)new ScaledDrawableWrapper(this.wrappedDrawableState.newDrawable(param1Resources, param1Theme), this.width, this.height);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\drawable\ScaledDrawableWrapper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */