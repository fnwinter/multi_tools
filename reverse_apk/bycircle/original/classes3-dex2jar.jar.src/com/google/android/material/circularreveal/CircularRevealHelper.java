package com.google.android.material.circularreveal;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.View;
import com.google.android.material.math.MathUtils;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

public class CircularRevealHelper {
  public static final int BITMAP_SHADER = 0;
  
  public static final int CLIP_PATH = 1;
  
  private static final boolean DEBUG = false;
  
  public static final int REVEAL_ANIMATOR = 2;
  
  public static final int STRATEGY = 2;
  
  private boolean buildingCircularRevealCache;
  
  private Paint debugPaint;
  
  private final Delegate delegate;
  
  private boolean hasCircularRevealCache;
  
  private Drawable overlayDrawable;
  
  private CircularRevealWidget.RevealInfo revealInfo;
  
  private final Paint revealPaint;
  
  private final Path revealPath;
  
  private final Paint scrimPaint;
  
  private final View view;
  
  public CircularRevealHelper(Delegate paramDelegate) {
    this.delegate = paramDelegate;
    View view = (View)paramDelegate;
    this.view = view;
    view.setWillNotDraw(false);
    this.revealPath = new Path();
    this.revealPaint = new Paint(7);
    Paint paint = new Paint(1);
    this.scrimPaint = paint;
    paint.setColor(0);
  }
  
  private void drawDebugCircle(Canvas paramCanvas, int paramInt, float paramFloat) {
    this.debugPaint.setColor(paramInt);
    this.debugPaint.setStrokeWidth(paramFloat);
    paramCanvas.drawCircle(this.revealInfo.centerX, this.revealInfo.centerY, this.revealInfo.radius - paramFloat / 2.0F, this.debugPaint);
  }
  
  private void drawDebugMode(Canvas paramCanvas) {
    this.delegate.actualDraw(paramCanvas);
    if (shouldDrawScrim())
      paramCanvas.drawCircle(this.revealInfo.centerX, this.revealInfo.centerY, this.revealInfo.radius, this.scrimPaint); 
    if (shouldDrawCircularReveal()) {
      drawDebugCircle(paramCanvas, -16777216, 10.0F);
      drawDebugCircle(paramCanvas, -65536, 5.0F);
    } 
    drawOverlayDrawable(paramCanvas);
  }
  
  private void drawOverlayDrawable(Canvas paramCanvas) {
    if (shouldDrawOverlayDrawable()) {
      Rect rect = this.overlayDrawable.getBounds();
      float f2 = this.revealInfo.centerX - rect.width() / 2.0F;
      float f1 = this.revealInfo.centerY - rect.height() / 2.0F;
      paramCanvas.translate(f2, f1);
      this.overlayDrawable.draw(paramCanvas);
      paramCanvas.translate(-f2, -f1);
    } 
  }
  
  private float getDistanceToFurthestCorner(CircularRevealWidget.RevealInfo paramRevealInfo) {
    return MathUtils.distanceToFurthestCorner(paramRevealInfo.centerX, paramRevealInfo.centerY, 0.0F, 0.0F, this.view.getWidth(), this.view.getHeight());
  }
  
  private void invalidateRevealInfo() {
    this.view.invalidate();
  }
  
  private boolean shouldDrawCircularReveal() {
    CircularRevealWidget.RevealInfo revealInfo = this.revealInfo;
    if (revealInfo == null || revealInfo.isInvalid()) {
      boolean bool1 = true;
      return bool1 ^ true;
    } 
    boolean bool = false;
    return bool ^ true;
  }
  
  private boolean shouldDrawOverlayDrawable() {
    boolean bool;
    if (!this.buildingCircularRevealCache && this.overlayDrawable != null && this.revealInfo != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean shouldDrawScrim() {
    boolean bool;
    if (!this.buildingCircularRevealCache && Color.alpha(this.scrimPaint.getColor()) != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void buildCircularRevealCache() {}
  
  public void destroyCircularRevealCache() {}
  
  public void draw(Canvas paramCanvas) {
    if (shouldDrawCircularReveal()) {
      this.delegate.actualDraw(paramCanvas);
      if (shouldDrawScrim())
        paramCanvas.drawRect(0.0F, 0.0F, this.view.getWidth(), this.view.getHeight(), this.scrimPaint); 
    } else {
      this.delegate.actualDraw(paramCanvas);
      if (shouldDrawScrim())
        paramCanvas.drawRect(0.0F, 0.0F, this.view.getWidth(), this.view.getHeight(), this.scrimPaint); 
    } 
    drawOverlayDrawable(paramCanvas);
  }
  
  public Drawable getCircularRevealOverlayDrawable() {
    return this.overlayDrawable;
  }
  
  public int getCircularRevealScrimColor() {
    return this.scrimPaint.getColor();
  }
  
  public CircularRevealWidget.RevealInfo getRevealInfo() {
    if (this.revealInfo == null)
      return null; 
    CircularRevealWidget.RevealInfo revealInfo = new CircularRevealWidget.RevealInfo(this.revealInfo);
    if (revealInfo.isInvalid())
      revealInfo.radius = getDistanceToFurthestCorner(revealInfo); 
    return revealInfo;
  }
  
  public boolean isOpaque() {
    boolean bool;
    if (this.delegate.actualIsOpaque() && !shouldDrawCircularReveal()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void setCircularRevealOverlayDrawable(Drawable paramDrawable) {
    this.overlayDrawable = paramDrawable;
    this.view.invalidate();
  }
  
  public void setCircularRevealScrimColor(int paramInt) {
    this.scrimPaint.setColor(paramInt);
    this.view.invalidate();
  }
  
  public void setRevealInfo(CircularRevealWidget.RevealInfo paramRevealInfo) {
    if (paramRevealInfo == null) {
      this.revealInfo = null;
    } else {
      CircularRevealWidget.RevealInfo revealInfo = this.revealInfo;
      if (revealInfo == null) {
        this.revealInfo = new CircularRevealWidget.RevealInfo(paramRevealInfo);
      } else {
        revealInfo.set(paramRevealInfo);
      } 
      if (MathUtils.geq(paramRevealInfo.radius, getDistanceToFurthestCorner(paramRevealInfo), 1.0E-4F))
        this.revealInfo.radius = Float.MAX_VALUE; 
    } 
    invalidateRevealInfo();
  }
  
  public static interface Delegate {
    void actualDraw(Canvas param1Canvas);
    
    boolean actualIsOpaque();
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface Strategy {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\circularreveal\CircularRevealHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */