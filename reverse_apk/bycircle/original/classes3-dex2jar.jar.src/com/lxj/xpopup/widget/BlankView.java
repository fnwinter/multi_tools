package com.lxj.xpopup.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.View;

public class BlankView extends View {
  public int color = -1;
  
  private Paint paint = new Paint();
  
  public int radius = 0;
  
  private RectF rect = null;
  
  public int strokeColor = Color.parseColor("#DDDDDD");
  
  public BlankView(Context paramContext) {
    super(paramContext);
  }
  
  public BlankView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init();
  }
  
  public BlankView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init();
  }
  
  private void init() {
    this.paint.setAntiAlias(true);
    this.paint.setStrokeWidth(1.0F);
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    this.paint.setColor(this.color);
    RectF rectF = this.rect;
    int i = this.radius;
    paramCanvas.drawRoundRect(rectF, i, i, this.paint);
    this.paint.setStyle(Paint.Style.STROKE);
    this.paint.setColor(this.strokeColor);
    rectF = this.rect;
    i = this.radius;
    paramCanvas.drawRoundRect(rectF, i, i, this.paint);
    this.paint.setStyle(Paint.Style.FILL);
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    this.rect = new RectF(0.0F, 0.0F, getMeasuredWidth(), getMeasuredHeight());
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\widget\BlankView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */