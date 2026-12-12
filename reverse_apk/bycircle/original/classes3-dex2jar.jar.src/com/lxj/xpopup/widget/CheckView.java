package com.lxj.xpopup.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.util.AttributeSet;
import android.view.View;
import com.lxj.xpopup.util.XPopupUtils;

public class CheckView extends View {
  int color = 0;
  
  Paint paint;
  
  Path path = new Path();
  
  public CheckView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public CheckView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public CheckView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    Paint paint = new Paint(1);
    this.paint = paint;
    paint.setStrokeWidth(XPopupUtils.dp2px(paramContext, 2.0F));
    this.paint.setStyle(Paint.Style.STROKE);
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    if (this.color == 0)
      return; 
    this.path.moveTo(getMeasuredWidth() / 4.0F, getMeasuredHeight() / 2.0F);
    this.path.lineTo(getMeasuredWidth() / 2.0F, (getMeasuredHeight() * 3) / 4.0F);
    this.path.lineTo(getMeasuredWidth(), getMeasuredHeight() / 4.0F);
    paramCanvas.drawPath(this.path, this.paint);
  }
  
  public void setColor(int paramInt) {
    this.color = paramInt;
    this.paint.setColor(paramInt);
    postInvalidate();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\widget\CheckView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */