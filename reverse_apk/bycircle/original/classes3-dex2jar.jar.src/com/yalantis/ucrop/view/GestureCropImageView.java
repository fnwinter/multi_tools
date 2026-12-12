package com.yalantis.ucrop.view;

import android.content.Context;
import android.util.AttributeSet;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import com.yalantis.ucrop.util.RotationGestureDetector;

public class GestureCropImageView extends CropImageView {
  private static final int DOUBLE_TAP_ZOOM_DURATION = 200;
  
  private int mDoubleTapScaleSteps = 5;
  
  private GestureDetector mGestureDetector;
  
  private boolean mIsGestureEnabled = true;
  
  private boolean mIsRotateEnabled = true;
  
  private boolean mIsScaleEnabled = true;
  
  private float mMidPntX;
  
  private float mMidPntY;
  
  private RotationGestureDetector mRotateDetector;
  
  private ScaleGestureDetector mScaleDetector;
  
  public GestureCropImageView(Context paramContext) {
    super(paramContext);
  }
  
  public GestureCropImageView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public GestureCropImageView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  private void setupGestureListeners() {
    this.mGestureDetector = new GestureDetector(getContext(), (GestureDetector.OnGestureListener)new GestureListener(), null, true);
    this.mScaleDetector = new ScaleGestureDetector(getContext(), (ScaleGestureDetector.OnScaleGestureListener)new ScaleListener());
    this.mRotateDetector = new RotationGestureDetector((RotationGestureDetector.OnRotationGestureListener)new RotateListener());
  }
  
  public int getDoubleTapScaleSteps() {
    return this.mDoubleTapScaleSteps;
  }
  
  protected float getDoubleTapTargetScale() {
    return getCurrentScale() * (float)Math.pow((getMaxScale() / getMinScale()), (1.0F / this.mDoubleTapScaleSteps));
  }
  
  protected void init() {
    super.init();
    setupGestureListeners();
  }
  
  public boolean isGestureEnabled() {
    return this.mIsGestureEnabled;
  }
  
  public boolean isRotateEnabled() {
    return this.mIsRotateEnabled;
  }
  
  public boolean isScaleEnabled() {
    return this.mIsScaleEnabled;
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    if ((paramMotionEvent.getAction() & 0xFF) == 0)
      cancelAllAnimations(); 
    if (paramMotionEvent.getPointerCount() > 1) {
      this.mMidPntX = (paramMotionEvent.getX(0) + paramMotionEvent.getX(1)) / 2.0F;
      this.mMidPntY = (paramMotionEvent.getY(0) + paramMotionEvent.getY(1)) / 2.0F;
    } 
    if (this.mIsGestureEnabled)
      this.mGestureDetector.onTouchEvent(paramMotionEvent); 
    if (this.mIsScaleEnabled)
      this.mScaleDetector.onTouchEvent(paramMotionEvent); 
    if (this.mIsRotateEnabled)
      this.mRotateDetector.onTouchEvent(paramMotionEvent); 
    if ((paramMotionEvent.getAction() & 0xFF) == 1)
      setImageToWrapCropBounds(); 
    return true;
  }
  
  public void setDoubleTapScaleSteps(int paramInt) {
    this.mDoubleTapScaleSteps = paramInt;
  }
  
  public void setGestureEnabled(boolean paramBoolean) {
    this.mIsGestureEnabled = paramBoolean;
  }
  
  public void setRotateEnabled(boolean paramBoolean) {
    this.mIsRotateEnabled = paramBoolean;
  }
  
  public void setScaleEnabled(boolean paramBoolean) {
    this.mIsScaleEnabled = paramBoolean;
  }
  
  private class GestureListener extends GestureDetector.SimpleOnGestureListener {
    final GestureCropImageView this$0;
    
    private GestureListener() {}
    
    public boolean onDoubleTap(MotionEvent param1MotionEvent) {
      GestureCropImageView gestureCropImageView = GestureCropImageView.this;
      gestureCropImageView.zoomImageToPosition(gestureCropImageView.getDoubleTapTargetScale(), param1MotionEvent.getX(), param1MotionEvent.getY(), 200L);
      return super.onDoubleTap(param1MotionEvent);
    }
    
    public boolean onScroll(MotionEvent param1MotionEvent1, MotionEvent param1MotionEvent2, float param1Float1, float param1Float2) {
      GestureCropImageView.this.postTranslate(-param1Float1, -param1Float2);
      return true;
    }
  }
  
  private class RotateListener extends RotationGestureDetector.SimpleOnRotationGestureListener {
    final GestureCropImageView this$0;
    
    private RotateListener() {}
    
    public boolean onRotation(RotationGestureDetector param1RotationGestureDetector) {
      GestureCropImageView.this.postRotate(param1RotationGestureDetector.getAngle(), GestureCropImageView.this.mMidPntX, GestureCropImageView.this.mMidPntY);
      return true;
    }
  }
  
  private class ScaleListener extends ScaleGestureDetector.SimpleOnScaleGestureListener {
    final GestureCropImageView this$0;
    
    private ScaleListener() {}
    
    public boolean onScale(ScaleGestureDetector param1ScaleGestureDetector) {
      GestureCropImageView.this.postScale(param1ScaleGestureDetector.getScaleFactor(), GestureCropImageView.this.mMidPntX, GestureCropImageView.this.mMidPntY);
      return true;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\view\GestureCropImageView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */