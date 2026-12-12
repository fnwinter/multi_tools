package com.kongzue.dialogx.util.views;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import com.kongzue.dialogx.impl.ActivityLifecycleImpl;
import com.kongzue.dialogx.interfaces.BaseDialog;
import com.kongzue.dialogx.util.DialogXFloatingWindowActivity;
import java.lang.ref.WeakReference;

public class ActivityScreenShotImageView extends ImageView {
  public static boolean hideContentView = false;
  
  private WeakReference<View> contentView;
  
  float height;
  
  private boolean inited = false;
  
  private boolean isScreenshotSuccess;
  
  float mRadius;
  
  private int screenHeight;
  
  private int screenWidth;
  
  float width;
  
  public ActivityScreenShotImageView(Context paramContext) {
    super(paramContext);
    init((AttributeSet)null);
  }
  
  public ActivityScreenShotImageView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init(paramAttributeSet);
  }
  
  public ActivityScreenShotImageView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init(paramAttributeSet);
  }
  
  private void doScreenshotActivityAndZoom() {
    final View contentView = getContentView();
    if (view == null)
      return; 
    if (!this.inited)
      drawViewImage(view); 
    view.post(new Runnable() {
          final ActivityScreenShotImageView this$0;
          
          final View val$contentView;
          
          public void run() {
            ActivityScreenShotImageView.this.drawViewImage(contentView);
            ActivityScreenShotImageView.access$102(ActivityScreenShotImageView.this, true);
          }
        });
  }
  
  private void drawViewImage(View paramView) {
    if (paramView.getWidth() != 0 && paramView.getHeight() != 0) {
      paramView.buildDrawingCache();
      paramView.getWindowVisibleDisplayFrame(new Rect());
      paramView.setDrawingCacheEnabled(true);
      setImageBitmap(Bitmap.createBitmap(paramView.getDrawingCache(), 0, 0, paramView.getWidth(), paramView.getHeight()));
      paramView.destroyDrawingCache();
      if (hideContentView) {
        WeakReference<View> weakReference = this.contentView;
        if (weakReference != null && weakReference.get() != null)
          ((View)this.contentView.get()).setVisibility(0); 
        paramView = ((ViewGroup)paramView).getChildAt(0);
        paramView.setVisibility(8);
        this.contentView = new WeakReference<>(paramView);
      } 
      this.isScreenshotSuccess = true;
    } 
  }
  
  private View getContentView() {
    Activity activity = ActivityLifecycleImpl.getTopActivity();
    if (activity == null)
      return null; 
    if (activity instanceof DialogXFloatingWindowActivity) {
      DialogXFloatingWindowActivity dialogXFloatingWindowActivity = (DialogXFloatingWindowActivity)activity;
      if (dialogXFloatingWindowActivity.isScreenshot())
        return activity.getWindow().getDecorView(); 
      dialogXFloatingWindowActivity.setScreenshot(true);
      return (View)BaseDialog.getRootFrameLayout();
    } 
    return (View)BaseDialog.getRootFrameLayout();
  }
  
  private void init(AttributeSet paramAttributeSet) {
    setLayerType(2, null);
  }
  
  private void refreshImage() {
    if (this.screenWidth != getMeasuredWidth() || this.screenHeight != getMeasuredHeight()) {
      this.screenWidth = getMeasuredWidth();
      this.screenHeight = getMeasuredHeight();
      doScreenshotActivityAndZoom();
    } 
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
    WeakReference<View> weakReference = this.contentView;
    if (weakReference != null && weakReference.get() != null && hideContentView) {
      ((View)this.contentView.get()).setVisibility(0);
      this.contentView.clear();
    } 
  }
  
  protected void onDraw(Canvas paramCanvas) {
    float f2 = this.width;
    float f1 = this.mRadius;
    if (f2 >= f1 && this.height > f1) {
      if (this.isScreenshotSuccess)
        paramCanvas.drawColor(-16777216); 
      Path path = new Path();
      path.moveTo(this.mRadius, 0.0F);
      path.lineTo(this.width - this.mRadius, 0.0F);
      f1 = this.width;
      path.quadTo(f1, 0.0F, f1, this.mRadius);
      path.lineTo(this.width, this.height - this.mRadius);
      f2 = this.width;
      f1 = this.height;
      path.quadTo(f2, f1, f2 - this.mRadius, f1);
      path.lineTo(this.mRadius, this.height);
      f1 = this.height;
      path.quadTo(0.0F, f1, 0.0F, f1 - this.mRadius);
      path.lineTo(0.0F, this.mRadius);
      path.quadTo(0.0F, 0.0F, this.mRadius, 0.0F);
      paramCanvas.clipPath(path);
    } 
    try {
      paramCanvas.drawColor(-1);
      super.onDraw(paramCanvas);
    } catch (Exception exception) {}
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onLayout(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    this.width = getWidth();
    this.height = getHeight();
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    super.onMeasure(paramInt1, paramInt2);
    if (isAttachedToWindow() && !this.isScreenshotSuccess)
      refreshImage(); 
  }
  
  public void setRadius(float paramFloat) {
    this.mRadius = paramFloat;
    invalidate();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\views\ActivityScreenShotImageView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */