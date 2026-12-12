package com.blankj.utilcode.util;

import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Region;
import android.graphics.Shader;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.util.StateSet;
import android.view.View;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.core.view.ViewCompat;

public class ShadowUtils {
  private static final int SHADOW_TAG = -16;
  
  public static void apply(View paramView, Config paramConfig) {
    if (paramView != null && paramConfig != null) {
      Drawable drawable = paramView.getBackground();
      Object object = paramView.getTag(-16);
      if (object instanceof Drawable) {
        ViewCompat.setBackground(paramView, (Drawable)object);
      } else {
        Drawable drawable1 = paramConfig.apply(drawable);
        ViewCompat.setBackground(paramView, drawable1);
        paramView.setTag(-16, drawable1);
      } 
    } 
  }
  
  public static void apply(View... paramVarArgs) {
    if (paramVarArgs == null)
      return; 
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++)
      apply(paramVarArgs[b], new Config()); 
  }
  
  public static class Config {
    private static final int SHADOW_COLOR_DEFAULT = 1140850688;
    
    private static final int SHADOW_SIZE = UtilsBridge.dp2px(8.0F);
    
    private boolean isCircle = false;
    
    private int mShadowColorNormal = 1140850688;
    
    private int mShadowColorPressed = 1140850688;
    
    private float mShadowMaxSizeNormal = -1.0F;
    
    private float mShadowMaxSizePressed = -1.0F;
    
    private float mShadowRadius = -1.0F;
    
    private float mShadowSizeNormal = -1.0F;
    
    private float mShadowSizePressed = -1.0F;
    
    private float getShadowMaxSizeNormal() {
      if (this.mShadowMaxSizeNormal == -1.0F)
        this.mShadowMaxSizeNormal = getShadowSizeNormal(); 
      return this.mShadowMaxSizeNormal;
    }
    
    private float getShadowMaxSizePressed() {
      if (this.mShadowMaxSizePressed == -1.0F)
        this.mShadowMaxSizePressed = getShadowSizePressed(); 
      return this.mShadowMaxSizePressed;
    }
    
    private float getShadowRadius() {
      if (this.mShadowRadius < 0.0F)
        this.mShadowRadius = 0.0F; 
      return this.mShadowRadius;
    }
    
    private float getShadowSizeNormal() {
      if (this.mShadowSizeNormal == -1.0F)
        this.mShadowSizeNormal = SHADOW_SIZE; 
      return this.mShadowSizeNormal;
    }
    
    private float getShadowSizePressed() {
      if (this.mShadowSizePressed == -1.0F)
        this.mShadowSizePressed = getShadowSizeNormal(); 
      return this.mShadowSizePressed;
    }
    
    Drawable apply(Drawable param1Drawable) {
      ColorDrawable colorDrawable;
      Drawable drawable = param1Drawable;
      if (param1Drawable == null)
        colorDrawable = new ColorDrawable(0); 
      StateListDrawable stateListDrawable = new StateListDrawable();
      ShadowUtils.ShadowDrawable shadowDrawable = new ShadowUtils.ShadowDrawable((Drawable)colorDrawable, getShadowRadius(), getShadowSizeNormal(), getShadowMaxSizeNormal(), this.mShadowColorPressed, this.isCircle);
      stateListDrawable.addState(new int[] { 16842919 }, shadowDrawable);
      stateListDrawable.addState(StateSet.WILD_CARD, new ShadowUtils.ShadowDrawable((Drawable)colorDrawable, getShadowRadius(), getShadowSizePressed(), getShadowMaxSizePressed(), this.mShadowColorNormal, this.isCircle));
      return (Drawable)stateListDrawable;
    }
    
    public Config setCircle() {
      this.isCircle = true;
      if (this.mShadowRadius == -1.0F)
        return this; 
      throw new IllegalArgumentException("Set circle needn't set radius.");
    }
    
    public Config setShadowColor(int param1Int) {
      return setShadowColor(param1Int, param1Int);
    }
    
    public Config setShadowColor(int param1Int1, int param1Int2) {
      this.mShadowColorNormal = param1Int1;
      this.mShadowColorPressed = param1Int2;
      return this;
    }
    
    public Config setShadowMaxSize(int param1Int) {
      return setShadowMaxSize(param1Int, param1Int);
    }
    
    public Config setShadowMaxSize(int param1Int1, int param1Int2) {
      this.mShadowMaxSizeNormal = param1Int1;
      this.mShadowMaxSizePressed = param1Int2;
      return this;
    }
    
    public Config setShadowRadius(float param1Float) {
      this.mShadowRadius = param1Float;
      if (!this.isCircle)
        return this; 
      throw new IllegalArgumentException("Set circle needn't set radius.");
    }
    
    public Config setShadowSize(int param1Int) {
      return setShadowSize(param1Int, param1Int);
    }
    
    public Config setShadowSize(int param1Int1, int param1Int2) {
      this.mShadowSizeNormal = param1Int1;
      this.mShadowSizePressed = param1Int2;
      return this;
    }
  }
  
  static class DrawableWrapper extends Drawable implements Drawable.Callback {
    private Drawable mDrawable;
    
    public DrawableWrapper(Drawable param1Drawable) {
      setWrappedDrawable(param1Drawable);
    }
    
    public void draw(Canvas param1Canvas) {
      this.mDrawable.draw(param1Canvas);
    }
    
    public int getChangingConfigurations() {
      return this.mDrawable.getChangingConfigurations();
    }
    
    public Drawable getCurrent() {
      return this.mDrawable.getCurrent();
    }
    
    public int getIntrinsicHeight() {
      return this.mDrawable.getIntrinsicHeight();
    }
    
    public int getIntrinsicWidth() {
      return this.mDrawable.getIntrinsicWidth();
    }
    
    public int getMinimumHeight() {
      return this.mDrawable.getMinimumHeight();
    }
    
    public int getMinimumWidth() {
      return this.mDrawable.getMinimumWidth();
    }
    
    public int getOpacity() {
      return this.mDrawable.getOpacity();
    }
    
    public boolean getPadding(Rect param1Rect) {
      return this.mDrawable.getPadding(param1Rect);
    }
    
    public int[] getState() {
      return this.mDrawable.getState();
    }
    
    public Region getTransparentRegion() {
      return this.mDrawable.getTransparentRegion();
    }
    
    public Drawable getWrappedDrawable() {
      return this.mDrawable;
    }
    
    public void invalidateDrawable(Drawable param1Drawable) {
      invalidateSelf();
    }
    
    public boolean isAutoMirrored() {
      return DrawableCompat.isAutoMirrored(this.mDrawable);
    }
    
    public boolean isStateful() {
      return this.mDrawable.isStateful();
    }
    
    public void jumpToCurrentState() {
      DrawableCompat.jumpToCurrentState(this.mDrawable);
    }
    
    protected void onBoundsChange(Rect param1Rect) {
      this.mDrawable.setBounds(param1Rect);
    }
    
    protected boolean onLevelChange(int param1Int) {
      return this.mDrawable.setLevel(param1Int);
    }
    
    public void scheduleDrawable(Drawable param1Drawable, Runnable param1Runnable, long param1Long) {
      scheduleSelf(param1Runnable, param1Long);
    }
    
    public void setAlpha(int param1Int) {
      this.mDrawable.setAlpha(param1Int);
    }
    
    public void setAutoMirrored(boolean param1Boolean) {
      DrawableCompat.setAutoMirrored(this.mDrawable, param1Boolean);
    }
    
    public void setChangingConfigurations(int param1Int) {
      this.mDrawable.setChangingConfigurations(param1Int);
    }
    
    public void setColorFilter(ColorFilter param1ColorFilter) {
      this.mDrawable.setColorFilter(param1ColorFilter);
    }
    
    public void setDither(boolean param1Boolean) {
      this.mDrawable.setDither(param1Boolean);
    }
    
    public void setFilterBitmap(boolean param1Boolean) {
      this.mDrawable.setFilterBitmap(param1Boolean);
    }
    
    public void setHotspot(float param1Float1, float param1Float2) {
      DrawableCompat.setHotspot(this.mDrawable, param1Float1, param1Float2);
    }
    
    public void setHotspotBounds(int param1Int1, int param1Int2, int param1Int3, int param1Int4) {
      DrawableCompat.setHotspotBounds(this.mDrawable, param1Int1, param1Int2, param1Int3, param1Int4);
    }
    
    public boolean setState(int[] param1ArrayOfint) {
      return this.mDrawable.setState(param1ArrayOfint);
    }
    
    public void setTint(int param1Int) {
      DrawableCompat.setTint(this.mDrawable, param1Int);
    }
    
    public void setTintList(ColorStateList param1ColorStateList) {
      DrawableCompat.setTintList(this.mDrawable, param1ColorStateList);
    }
    
    public void setTintMode(PorterDuff.Mode param1Mode) {
      DrawableCompat.setTintMode(this.mDrawable, param1Mode);
    }
    
    public boolean setVisible(boolean param1Boolean1, boolean param1Boolean2) {
      return (super.setVisible(param1Boolean1, param1Boolean2) || this.mDrawable.setVisible(param1Boolean1, param1Boolean2));
    }
    
    public void setWrappedDrawable(Drawable param1Drawable) {
      Drawable drawable = this.mDrawable;
      if (drawable != null) {
        Drawable.Callback callback = (Drawable.Callback)null;
        drawable.setCallback(null);
      } 
      this.mDrawable = param1Drawable;
      if (param1Drawable != null)
        param1Drawable.setCallback(this); 
    }
    
    public void unscheduleDrawable(Drawable param1Drawable, Runnable param1Runnable) {
      unscheduleSelf(param1Runnable);
    }
  }
  
  public static class ShadowDrawable extends DrawableWrapper {
    private static final double COS_45 = Math.cos(Math.toRadians(45.0D));
    
    private boolean isCircle;
    
    private boolean mAddPaddingForCorners = false;
    
    private RectF mContentBounds;
    
    private float mCornerRadius;
    
    private Paint mCornerShadowPaint;
    
    private Path mCornerShadowPath;
    
    private boolean mDirty = true;
    
    private Paint mEdgeShadowPaint;
    
    private float mMaxShadowSize;
    
    private float mRawMaxShadowSize;
    
    private float mRawShadowSize;
    
    private float mRotation;
    
    private float mShadowBottomScale = 1.0F;
    
    private final int mShadowEndColor;
    
    private float mShadowHorizScale = 1.0F;
    
    private float mShadowMultiplier = 1.0F;
    
    private float mShadowSize;
    
    private final int mShadowStartColor;
    
    private float mShadowTopScale = 1.0F;
    
    public ShadowDrawable(Drawable param1Drawable, float param1Float1, float param1Float2, float param1Float3, int param1Int, boolean param1Boolean) {
      super(param1Drawable);
      this.mShadowStartColor = param1Int;
      this.mShadowEndColor = param1Int & 0xFFFFFF;
      this.isCircle = param1Boolean;
      if (param1Boolean) {
        this.mShadowMultiplier = 1.0F;
        this.mShadowTopScale = 1.0F;
        this.mShadowHorizScale = 1.0F;
        this.mShadowBottomScale = 1.0F;
      } 
      Paint paint = new Paint(5);
      this.mCornerShadowPaint = paint;
      paint.setStyle(Paint.Style.FILL);
      this.mCornerRadius = Math.round(param1Float1);
      this.mContentBounds = new RectF();
      paint = new Paint(this.mCornerShadowPaint);
      this.mEdgeShadowPaint = paint;
      paint.setAntiAlias(false);
      setShadowSize(param1Float2, param1Float3);
    }
    
    private void buildComponents(Rect param1Rect) {
      if (this.isCircle)
        this.mCornerRadius = (param1Rect.width() / 2); 
      float f = this.mRawMaxShadowSize * this.mShadowMultiplier;
      this.mContentBounds.set(param1Rect.left + this.mRawMaxShadowSize, param1Rect.top + f, param1Rect.right - this.mRawMaxShadowSize, param1Rect.bottom - f);
      getWrappedDrawable().setBounds((int)this.mContentBounds.left, (int)this.mContentBounds.top, (int)this.mContentBounds.right, (int)this.mContentBounds.bottom);
      buildShadowCorners();
    }
    
    private void buildShadowCorners() {
      if (this.isCircle) {
        float f3 = this.mContentBounds.width() / 2.0F - 1.0F;
        float f4 = -f3;
        RectF rectF3 = new RectF(f4, f4, f3, f3);
        RectF rectF4 = new RectF(rectF3);
        float f5 = this.mShadowSize;
        rectF4.inset(-f5, -f5);
        Path path1 = this.mCornerShadowPath;
        if (path1 == null) {
          this.mCornerShadowPath = new Path();
        } else {
          path1.reset();
        } 
        this.mCornerShadowPath.setFillType(Path.FillType.EVEN_ODD);
        this.mCornerShadowPath.moveTo(f4, 0.0F);
        this.mCornerShadowPath.rLineTo(-this.mShadowSize, 0.0F);
        this.mCornerShadowPath.arcTo(rectF4, 180.0F, 180.0F, false);
        this.mCornerShadowPath.arcTo(rectF4, 0.0F, 180.0F, false);
        this.mCornerShadowPath.arcTo(rectF3, 180.0F, 180.0F, false);
        this.mCornerShadowPath.arcTo(rectF3, 0.0F, 180.0F, false);
        this.mCornerShadowPath.close();
        f4 = -rectF4.top;
        if (f4 > 0.0F) {
          f3 /= f4;
          Paint paint = this.mCornerShadowPaint;
          int i = this.mShadowStartColor;
          int j = this.mShadowEndColor;
          Shader.TileMode tileMode = Shader.TileMode.CLAMP;
          paint.setShader((Shader)new RadialGradient(0.0F, 0.0F, f4, new int[] { 0, i, j }, new float[] { 0.0F, f3, 1.0F }, tileMode));
        } 
        return;
      } 
      float f1 = this.mCornerRadius;
      RectF rectF1 = new RectF(-f1, -f1, f1, f1);
      RectF rectF2 = new RectF(rectF1);
      f1 = this.mShadowSize;
      rectF2.inset(-f1, -f1);
      Path path = this.mCornerShadowPath;
      if (path == null) {
        this.mCornerShadowPath = new Path();
      } else {
        path.reset();
      } 
      this.mCornerShadowPath.setFillType(Path.FillType.EVEN_ODD);
      this.mCornerShadowPath.moveTo(-this.mCornerRadius, 0.0F);
      this.mCornerShadowPath.rLineTo(-this.mShadowSize, 0.0F);
      this.mCornerShadowPath.arcTo(rectF2, 180.0F, 90.0F, false);
      this.mCornerShadowPath.arcTo(rectF1, 270.0F, -90.0F, false);
      this.mCornerShadowPath.close();
      float f2 = -rectF2.top;
      if (f2 > 0.0F) {
        f1 = this.mCornerRadius / f2;
        Paint paint = this.mCornerShadowPaint;
        int j = this.mShadowStartColor;
        int i = this.mShadowEndColor;
        Shader.TileMode tileMode = Shader.TileMode.CLAMP;
        paint.setShader((Shader)new RadialGradient(0.0F, 0.0F, f2, new int[] { 0, j, i }, new float[] { 0.0F, f1, 1.0F }, tileMode));
      } 
      this.mEdgeShadowPaint.setShader((Shader)new LinearGradient(0.0F, rectF1.top, 0.0F, rectF2.top, this.mShadowStartColor, this.mShadowEndColor, Shader.TileMode.CLAMP));
      this.mEdgeShadowPaint.setAntiAlias(false);
    }
    
    private static float calculateHorizontalPadding(float param1Float1, float param1Float2, boolean param1Boolean) {
      float f = param1Float1;
      if (param1Boolean)
        f = (float)(param1Float1 + (1.0D - COS_45) * param1Float2); 
      return f;
    }
    
    private float calculateVerticalPadding(float param1Float1, float param1Float2, boolean param1Boolean) {
      return param1Boolean ? (float)((param1Float1 * this.mShadowMultiplier) + (1.0D - COS_45) * param1Float2) : (param1Float1 * this.mShadowMultiplier);
    }
    
    private void drawShadow(Canvas param1Canvas) {
      boolean bool;
      if (this.isCircle) {
        i = param1Canvas.save();
        param1Canvas.translate(this.mContentBounds.centerX(), this.mContentBounds.centerY());
        param1Canvas.drawPath(this.mCornerShadowPath, this.mCornerShadowPaint);
        param1Canvas.restoreToCount(i);
        return;
      } 
      int j = param1Canvas.save();
      param1Canvas.rotate(this.mRotation, this.mContentBounds.centerX(), this.mContentBounds.centerY());
      float f4 = this.mCornerRadius;
      float f5 = -f4 - this.mShadowSize;
      float f1 = this.mContentBounds.width();
      float f6 = f4 * 2.0F;
      if (f1 - f6 > 0.0F) {
        i = 1;
      } else {
        i = 0;
      } 
      if (this.mContentBounds.height() - f6 > 0.0F) {
        bool = true;
      } else {
        bool = false;
      } 
      float f3 = this.mRawShadowSize;
      float f2 = this.mShadowTopScale;
      f1 = this.mShadowHorizScale;
      float f7 = this.mShadowBottomScale;
      int k = f4 cmp 0.0F;
      if (k == 0) {
        f1 = 1.0F;
      } else {
        f1 = f4 / (f3 - f1 * f3 + f4);
      } 
      if (k == 0) {
        f2 = 1.0F;
      } else {
        f2 = f4 / (f3 - f2 * f3 + f4);
      } 
      if (k == 0) {
        f3 = 1.0F;
      } else {
        f3 = f4 / (f3 - f7 * f3 + f4);
      } 
      k = param1Canvas.save();
      param1Canvas.translate(this.mContentBounds.left + f4, this.mContentBounds.top + f4);
      param1Canvas.scale(f1, f2);
      param1Canvas.drawPath(this.mCornerShadowPath, this.mCornerShadowPaint);
      if (i) {
        param1Canvas.scale(1.0F / f1, 1.0F);
        param1Canvas.drawRect(0.0F, f5, this.mContentBounds.width() - f6, -this.mCornerRadius, this.mEdgeShadowPaint);
      } 
      param1Canvas.restoreToCount(k);
      k = param1Canvas.save();
      param1Canvas.translate(this.mContentBounds.right - f4, this.mContentBounds.bottom - f4);
      param1Canvas.scale(f1, f3);
      param1Canvas.rotate(180.0F);
      param1Canvas.drawPath(this.mCornerShadowPath, this.mCornerShadowPaint);
      if (i) {
        param1Canvas.scale(1.0F / f1, 1.0F);
        param1Canvas.drawRect(0.0F, f5, this.mContentBounds.width() - f6, -this.mCornerRadius, this.mEdgeShadowPaint);
      } 
      param1Canvas.restoreToCount(k);
      int i = param1Canvas.save();
      param1Canvas.translate(this.mContentBounds.left + f4, this.mContentBounds.bottom - f4);
      param1Canvas.scale(f1, f3);
      param1Canvas.rotate(270.0F);
      param1Canvas.drawPath(this.mCornerShadowPath, this.mCornerShadowPaint);
      if (bool) {
        param1Canvas.scale(1.0F / f3, 1.0F);
        param1Canvas.drawRect(0.0F, f5, this.mContentBounds.height() - f6, -this.mCornerRadius, this.mEdgeShadowPaint);
      } 
      param1Canvas.restoreToCount(i);
      i = param1Canvas.save();
      param1Canvas.translate(this.mContentBounds.right - f4, this.mContentBounds.top + f4);
      param1Canvas.scale(f1, f2);
      param1Canvas.rotate(90.0F);
      param1Canvas.drawPath(this.mCornerShadowPath, this.mCornerShadowPaint);
      if (bool) {
        param1Canvas.scale(1.0F / f2, 1.0F);
        param1Canvas.drawRect(0.0F, f5, this.mContentBounds.height() - f6, -this.mCornerRadius, this.mEdgeShadowPaint);
      } 
      param1Canvas.restoreToCount(i);
      param1Canvas.restoreToCount(j);
    }
    
    private static int toEven(float param1Float) {
      int j = Math.round(param1Float);
      int i = j;
      if (j % 2 == 1)
        i = j - 1; 
      return i;
    }
    
    public void draw(Canvas param1Canvas) {
      if (this.mDirty) {
        buildComponents(getBounds());
        this.mDirty = false;
      } 
      drawShadow(param1Canvas);
      super.draw(param1Canvas);
    }
    
    public float getCornerRadius() {
      return this.mCornerRadius;
    }
    
    public float getMaxShadowSize() {
      return this.mRawMaxShadowSize;
    }
    
    public float getMinHeight() {
      float f = this.mRawMaxShadowSize;
      return Math.max(f, this.mCornerRadius + this.mShadowMultiplier * f / 2.0F) * 2.0F + this.mRawMaxShadowSize * this.mShadowMultiplier * 2.0F;
    }
    
    public float getMinWidth() {
      float f = this.mRawMaxShadowSize;
      return Math.max(f, this.mCornerRadius + f / 2.0F) * 2.0F + this.mRawMaxShadowSize * 2.0F;
    }
    
    public int getOpacity() {
      return -3;
    }
    
    public boolean getPadding(Rect param1Rect) {
      int i = (int)Math.ceil(calculateVerticalPadding(this.mRawMaxShadowSize, this.mCornerRadius, this.mAddPaddingForCorners));
      int j = (int)Math.ceil(calculateHorizontalPadding(this.mRawMaxShadowSize, this.mCornerRadius, this.mAddPaddingForCorners));
      param1Rect.set(j, i, j, i);
      return true;
    }
    
    public float getShadowSize() {
      return this.mRawShadowSize;
    }
    
    protected void onBoundsChange(Rect param1Rect) {
      this.mDirty = true;
    }
    
    public void setAddPaddingForCorners(boolean param1Boolean) {
      this.mAddPaddingForCorners = param1Boolean;
      invalidateSelf();
    }
    
    public void setAlpha(int param1Int) {
      super.setAlpha(param1Int);
      this.mCornerShadowPaint.setAlpha(param1Int);
      this.mEdgeShadowPaint.setAlpha(param1Int);
    }
    
    public void setCornerRadius(float param1Float) {
      param1Float = Math.round(param1Float);
      if (this.mCornerRadius == param1Float)
        return; 
      this.mCornerRadius = param1Float;
      this.mDirty = true;
      invalidateSelf();
    }
    
    public void setMaxShadowSize(float param1Float) {
      setShadowSize(this.mRawShadowSize, param1Float);
    }
    
    final void setRotation(float param1Float) {
      if (this.mRotation != param1Float) {
        this.mRotation = param1Float;
        invalidateSelf();
      } 
    }
    
    public void setShadowSize(float param1Float) {
      setShadowSize(param1Float, this.mRawMaxShadowSize);
    }
    
    void setShadowSize(float param1Float1, float param1Float2) {
      if (param1Float1 >= 0.0F && param1Float2 >= 0.0F) {
        float f = toEven(param1Float1);
        param1Float2 = toEven(param1Float2);
        param1Float1 = f;
        if (f > param1Float2)
          param1Float1 = param1Float2; 
        if (this.mRawShadowSize == param1Float1 && this.mRawMaxShadowSize == param1Float2)
          return; 
        this.mRawShadowSize = param1Float1;
        this.mRawMaxShadowSize = param1Float2;
        this.mShadowSize = Math.round(param1Float1 * this.mShadowMultiplier);
        this.mMaxShadowSize = param1Float2;
        this.mDirty = true;
        invalidateSelf();
        return;
      } 
      throw new IllegalArgumentException("invalid shadow size");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ShadowUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */