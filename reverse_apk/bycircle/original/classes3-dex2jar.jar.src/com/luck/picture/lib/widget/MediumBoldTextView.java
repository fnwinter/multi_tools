package com.luck.picture.lib.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.text.TextPaint;
import android.util.AttributeSet;
import androidx.appcompat.widget.AppCompatTextView;
import com.luck.picture.lib.R;

public class MediumBoldTextView extends AppCompatTextView {
  private float mStrokeWidth = 0.6F;
  
  public MediumBoldTextView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public MediumBoldTextView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public MediumBoldTextView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    TypedArray typedArray = paramContext.getTheme().obtainStyledAttributes(paramAttributeSet, R.styleable.PictureMediumBoldTextView, paramInt, 0);
    this.mStrokeWidth = typedArray.getFloat(R.styleable.PictureMediumBoldTextView_stroke_Width, this.mStrokeWidth);
    typedArray.recycle();
  }
  
  protected void onDraw(Canvas paramCanvas) {
    TextPaint textPaint = getPaint();
    float f2 = textPaint.getStrokeWidth();
    float f1 = this.mStrokeWidth;
    if (f2 != f1) {
      textPaint.setStrokeWidth(f1);
      textPaint.setStyle(Paint.Style.FILL_AND_STROKE);
    } 
    super.onDraw(paramCanvas);
  }
  
  public void setStrokeWidth(float paramFloat) {
    this.mStrokeWidth = paramFloat;
    invalidate();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\widget\MediumBoldTextView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */