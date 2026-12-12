package com.google.android.material.carousel;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.FrameLayout;
import androidx.core.math.MathUtils;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.shape.AbsoluteCornerSize;
import com.google.android.material.shape.ClampedCornerSize;
import com.google.android.material.shape.CornerSize;
import com.google.android.material.shape.ShapeAppearanceModel;
import com.google.android.material.shape.Shapeable;
import com.google.android.material.shape.ShapeableDelegate;

public class MaskableFrameLayout extends FrameLayout implements Maskable, Shapeable {
  private static final int NOT_SET = -1;
  
  private View.OnHoverListener hoverListener;
  
  private boolean isHovered = false;
  
  private final RectF maskRect = new RectF();
  
  private float maskXPercentage = -1.0F;
  
  private OnMaskChangedListener onMaskChangedListener;
  
  private Boolean savedForceCompatClippingEnabled = null;
  
  private final Rect screenBoundsRect = new Rect();
  
  private ShapeAppearanceModel shapeAppearanceModel;
  
  private final ShapeableDelegate shapeableDelegate = ShapeableDelegate.create((View)this);
  
  public MaskableFrameLayout(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public MaskableFrameLayout(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public MaskableFrameLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    setShapeAppearanceModel(ShapeAppearanceModel.builder(paramContext, paramAttributeSet, paramInt, 0, 0).build());
  }
  
  private void onMaskChanged() {
    this.shapeableDelegate.onMaskChanged((View)this, this.maskRect);
    OnMaskChangedListener onMaskChangedListener = this.onMaskChangedListener;
    if (onMaskChangedListener != null)
      onMaskChangedListener.onMaskChanged(this.maskRect); 
  }
  
  private void updateMaskRectForMaskXPercentage() {
    if (this.maskXPercentage != -1.0F) {
      float f = AnimationUtils.lerp(0.0F, getWidth() / 2.0F, 0.0F, 1.0F, this.maskXPercentage);
      setMaskRectF(new RectF(f, 0.0F, getWidth() - f, getHeight()));
    } 
  }
  
  protected void dispatchDraw(Canvas paramCanvas) {
    this.shapeableDelegate.maybeClip(paramCanvas, new MaskableFrameLayout$$ExternalSyntheticLambda1(this));
  }
  
  public void getFocusedRect(Rect paramRect) {
    paramRect.set((int)this.maskRect.left, (int)this.maskRect.top, (int)this.maskRect.right, (int)this.maskRect.bottom);
  }
  
  public RectF getMaskRectF() {
    return this.maskRect;
  }
  
  @Deprecated
  public float getMaskXPercentage() {
    return this.maskXPercentage;
  }
  
  public ShapeAppearanceModel getShapeAppearanceModel() {
    return this.shapeAppearanceModel;
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    Boolean bool = this.savedForceCompatClippingEnabled;
    if (bool != null)
      this.shapeableDelegate.setForceCompatClippingEnabled((View)this, bool.booleanValue()); 
  }
  
  protected void onDetachedFromWindow() {
    this.savedForceCompatClippingEnabled = Boolean.valueOf(this.shapeableDelegate.isForceCompatClippingEnabled());
    this.shapeableDelegate.setForceCompatClippingEnabled((View)this, true);
    super.onDetachedFromWindow();
  }
  
  public boolean onHoverEvent(MotionEvent paramMotionEvent) {
    int i = paramMotionEvent.getAction();
    if (!this.maskRect.isEmpty() && (i == 9 || i == 10 || i == 7)) {
      float f1 = paramMotionEvent.getX();
      float f2 = paramMotionEvent.getY();
      if (!this.maskRect.contains(f1, f2)) {
        if (this.isHovered && this.hoverListener != null) {
          paramMotionEvent.setAction(10);
          this.hoverListener.onHover((View)this, paramMotionEvent);
        } 
        this.isHovered = false;
        return false;
      } 
    } 
    if (this.hoverListener != null) {
      if (!this.isHovered && i == 7) {
        paramMotionEvent.setAction(9);
        this.isHovered = true;
      } 
      if (i == 7 || i == 9)
        this.isHovered = true; 
      this.hoverListener.onHover((View)this, paramMotionEvent);
    } 
    return super.onHoverEvent(paramMotionEvent);
  }
  
  public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo paramAccessibilityNodeInfo) {
    super.onInitializeAccessibilityNodeInfo(paramAccessibilityNodeInfo);
    paramAccessibilityNodeInfo.getBoundsInScreen(this.screenBoundsRect);
    if (getX() > 0.0F) {
      Rect rect1 = this.screenBoundsRect;
      rect1.left = (int)(rect1.left + this.maskRect.left);
    } 
    if (getY() > 0.0F) {
      Rect rect1 = this.screenBoundsRect;
      rect1.top = (int)(rect1.top + this.maskRect.top);
    } 
    Rect rect = this.screenBoundsRect;
    rect.right = rect.left + Math.round(this.maskRect.width());
    rect = this.screenBoundsRect;
    rect.bottom = rect.top + Math.round(this.maskRect.height());
    paramAccessibilityNodeInfo.setBoundsInScreen(this.screenBoundsRect);
  }
  
  public boolean onInterceptTouchEvent(MotionEvent paramMotionEvent) {
    if (!this.maskRect.isEmpty()) {
      float f1 = paramMotionEvent.getX();
      float f2 = paramMotionEvent.getY();
      if (!this.maskRect.contains(f1, f2))
        return true; 
    } 
    return super.onInterceptTouchEvent(paramMotionEvent);
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    if (this.maskXPercentage != -1.0F)
      updateMaskRectForMaskXPercentage(); 
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    if (!this.maskRect.isEmpty() && paramMotionEvent.getAction() == 0) {
      float f2 = paramMotionEvent.getX();
      float f1 = paramMotionEvent.getY();
      if (!this.maskRect.contains(f2, f1))
        return false; 
    } 
    return super.onTouchEvent(paramMotionEvent);
  }
  
  public void setForceCompatClipping(boolean paramBoolean) {
    this.shapeableDelegate.setForceCompatClippingEnabled((View)this, paramBoolean);
  }
  
  public void setMaskRectF(RectF paramRectF) {
    this.maskRect.set(paramRectF);
    onMaskChanged();
  }
  
  @Deprecated
  public void setMaskXPercentage(float paramFloat) {
    paramFloat = MathUtils.clamp(paramFloat, 0.0F, 1.0F);
    if (this.maskXPercentage != paramFloat) {
      this.maskXPercentage = paramFloat;
      updateMaskRectForMaskXPercentage();
    } 
  }
  
  public void setOnHoverListener(View.OnHoverListener paramOnHoverListener) {
    this.hoverListener = paramOnHoverListener;
  }
  
  public void setOnMaskChangedListener(OnMaskChangedListener paramOnMaskChangedListener) {
    this.onMaskChangedListener = paramOnMaskChangedListener;
  }
  
  public void setShapeAppearanceModel(ShapeAppearanceModel paramShapeAppearanceModel) {
    paramShapeAppearanceModel = paramShapeAppearanceModel.withTransformedCornerSizes(new MaskableFrameLayout$$ExternalSyntheticLambda0());
    this.shapeAppearanceModel = paramShapeAppearanceModel;
    this.shapeableDelegate.onShapeAppearanceChanged((View)this, paramShapeAppearanceModel);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\carousel\MaskableFrameLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */