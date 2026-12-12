package com.lxj.xpopup.widget;

import android.animation.ArgbEvaluator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.view.View;
import com.lxj.xpopup.util.XPopupUtils;

public class LoadingView extends View {
  private ArgbEvaluator argbEvaluator = new ArgbEvaluator();
  
  float avgAngle = 360.0F / 10;
  
  float centerX;
  
  float centerY;
  
  private int endColor = Color.parseColor("#111111");
  
  float endX;
  
  private Runnable increaseTask = new Runnable() {
      final LoadingView this$0;
      
      public void run() {
        LoadingView loadingView = LoadingView.this;
        loadingView.time++;
        loadingView = LoadingView.this;
        loadingView.postInvalidate(0, 0, loadingView.getMeasuredWidth(), LoadingView.this.getMeasuredHeight());
        loadingView = LoadingView.this;
        loadingView.postDelayed(loadingView.increaseTask, 80L);
      }
    };
  
  int lineCount = 10;
  
  private Paint paint = new Paint(1);
  
  private float radius;
  
  private float radiusOffset;
  
  private int startColor = Color.parseColor("#EEEEEE");
  
  float startX;
  
  private float stokeWidth = 2.0F;
  
  int time = 0;
  
  public LoadingView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public LoadingView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public LoadingView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    float f = XPopupUtils.dp2px(paramContext, this.stokeWidth);
    this.stokeWidth = f;
    this.paint.setStrokeWidth(f);
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    start();
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
    removeCallbacks(this.increaseTask);
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    for (int i = this.lineCount - 1; i >= 0; i--) {
      int j = Math.abs(this.time + i);
      int k = this.lineCount;
      float f1 = (j % k + 1) * 1.0F / k;
      j = ((Integer)this.argbEvaluator.evaluate(f1, Integer.valueOf(this.startColor), Integer.valueOf(this.endColor))).intValue();
      this.paint.setColor(j);
      float f2 = this.startX;
      f1 = this.centerY;
      paramCanvas.drawLine(f2, f1, this.endX, f1, this.paint);
      paramCanvas.drawCircle(this.startX, this.centerY, this.stokeWidth / 2.0F, this.paint);
      paramCanvas.drawCircle(this.endX, this.centerY, this.stokeWidth / 2.0F, this.paint);
      paramCanvas.rotate(this.avgAngle, this.centerX, this.centerY);
    } 
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    float f = getMeasuredWidth() / 2.0F;
    this.radius = f;
    this.radiusOffset = f / 2.5F;
    this.centerX = getMeasuredWidth() / 2.0F;
    this.centerY = getMeasuredHeight() / 2.0F;
    f = XPopupUtils.dp2px(getContext(), 2.0F);
    this.stokeWidth = f;
    this.paint.setStrokeWidth(f);
    f = this.centerX + this.radiusOffset;
    this.startX = f;
    this.endX = f + this.radius / 3.0F;
  }
  
  public void start() {
    removeCallbacks(this.increaseTask);
    postDelayed(this.increaseTask, 80L);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\widget\LoadingView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */