package com.yalantis.ucrop.view.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import androidx.core.content.ContextCompat;
import com.yalantis.ucrop.R;

public class HorizontalProgressWheelView extends View {
  private final Rect mCanvasClipBounds = new Rect();
  
  private float mLastTouchedPosition;
  
  private int mMiddleLineColor;
  
  private int mProgressLineHeight;
  
  private int mProgressLineMargin;
  
  private Paint mProgressLinePaint;
  
  private int mProgressLineWidth;
  
  private Paint mProgressMiddleLinePaint;
  
  private boolean mScrollStarted;
  
  private ScrollingListener mScrollingListener;
  
  private float mTotalScrollDistance;
  
  public HorizontalProgressWheelView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public HorizontalProgressWheelView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public HorizontalProgressWheelView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init();
  }
  
  public HorizontalProgressWheelView(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    super(paramContext, paramAttributeSet, paramInt1, paramInt2);
  }
  
  private void init() {
    this.mMiddleLineColor = ContextCompat.getColor(getContext(), R.color.ucrop_color_widget_rotate_mid_line);
    this.mProgressLineWidth = getContext().getResources().getDimensionPixelSize(R.dimen.ucrop_width_horizontal_wheel_progress_line);
    this.mProgressLineHeight = getContext().getResources().getDimensionPixelSize(R.dimen.ucrop_height_horizontal_wheel_progress_line);
    this.mProgressLineMargin = getContext().getResources().getDimensionPixelSize(R.dimen.ucrop_margin_horizontal_wheel_progress_line);
    Paint paint = new Paint(1);
    this.mProgressLinePaint = paint;
    paint.setStyle(Paint.Style.STROKE);
    this.mProgressLinePaint.setStrokeWidth(this.mProgressLineWidth);
    this.mProgressLinePaint.setColor(getResources().getColor(R.color.ucrop_color_progress_wheel_line));
    paint = new Paint(this.mProgressLinePaint);
    this.mProgressMiddleLinePaint = paint;
    paint.setColor(this.mMiddleLineColor);
    this.mProgressMiddleLinePaint.setStrokeCap(Paint.Cap.ROUND);
    this.mProgressMiddleLinePaint.setStrokeWidth(getContext().getResources().getDimensionPixelSize(R.dimen.ucrop_width_middle_wheel_progress_line));
  }
  
  private void onScrollEvent(MotionEvent paramMotionEvent, float paramFloat) {
    this.mTotalScrollDistance -= paramFloat;
    postInvalidate();
    this.mLastTouchedPosition = paramMotionEvent.getX();
    ScrollingListener scrollingListener = this.mScrollingListener;
    if (scrollingListener != null)
      scrollingListener.onScroll(-paramFloat, this.mTotalScrollDistance); 
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    paramCanvas.getClipBounds(this.mCanvasClipBounds);
    int j = this.mCanvasClipBounds.width();
    int k = this.mProgressLineWidth;
    int i = this.mProgressLineMargin;
    j /= k + i;
    float f2 = this.mTotalScrollDistance;
    float f3 = (i + k);
    for (i = 0; i < j; i++) {
      k = j / 4;
      if (i < k) {
        this.mProgressLinePaint.setAlpha((int)(i / k * 255.0F));
      } else if (i > j * 3 / 4) {
        this.mProgressLinePaint.setAlpha((int)((j - i) / k * 255.0F));
      } else {
        this.mProgressLinePaint.setAlpha(255);
      } 
      float f = -(f2 % f3);
      paramCanvas.drawLine(this.mCanvasClipBounds.left + f + ((this.mProgressLineWidth + this.mProgressLineMargin) * i), this.mCanvasClipBounds.centerY() - this.mProgressLineHeight / 4.0F, f + this.mCanvasClipBounds.left + ((this.mProgressLineWidth + this.mProgressLineMargin) * i), this.mCanvasClipBounds.centerY() + this.mProgressLineHeight / 4.0F, this.mProgressLinePaint);
    } 
    float f4 = this.mCanvasClipBounds.centerX();
    f3 = this.mCanvasClipBounds.centerY();
    float f5 = this.mProgressLineHeight / 2.0F;
    f2 = this.mCanvasClipBounds.centerX();
    float f1 = this.mCanvasClipBounds.centerY();
    paramCanvas.drawLine(f4, f3 - f5, f2, this.mProgressLineHeight / 2.0F + f1, this.mProgressMiddleLinePaint);
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    ScrollingListener scrollingListener;
    int i = paramMotionEvent.getAction();
    if (i != 0) {
      if (i != 1) {
        if (i == 2) {
          float f = paramMotionEvent.getX() - this.mLastTouchedPosition;
          if (f != 0.0F) {
            if (!this.mScrollStarted) {
              this.mScrollStarted = true;
              ScrollingListener scrollingListener1 = this.mScrollingListener;
              if (scrollingListener1 != null)
                scrollingListener1.onScrollStart(); 
            } 
            onScrollEvent(paramMotionEvent, f);
          } 
        } 
      } else {
        scrollingListener = this.mScrollingListener;
        if (scrollingListener != null) {
          this.mScrollStarted = false;
          scrollingListener.onScrollEnd();
        } 
      } 
    } else {
      this.mLastTouchedPosition = scrollingListener.getX();
    } 
    return true;
  }
  
  public void setMiddleLineColor(int paramInt) {
    this.mMiddleLineColor = paramInt;
    this.mProgressMiddleLinePaint.setColor(paramInt);
    invalidate();
  }
  
  public void setScrollingListener(ScrollingListener paramScrollingListener) {
    this.mScrollingListener = paramScrollingListener;
  }
  
  public static interface ScrollingListener {
    void onScroll(float param1Float1, float param1Float2);
    
    void onScrollEnd();
    
    void onScrollStart();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\view\widget\HorizontalProgressWheelView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */