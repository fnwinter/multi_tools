package com.yalantis.ucrop.view.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.text.TextUtils;
import android.util.AttributeSet;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.core.content.ContextCompat;
import com.yalantis.ucrop.R;
import com.yalantis.ucrop.model.AspectRatio;
import java.util.Locale;

public class AspectRatioTextView extends AppCompatTextView {
  private final float MARGIN_MULTIPLIER = 1.5F;
  
  private float mAspectRatio;
  
  private String mAspectRatioTitle;
  
  private float mAspectRatioX;
  
  private float mAspectRatioY;
  
  private final Rect mCanvasClipBounds = new Rect();
  
  private Paint mDotPaint;
  
  private int mDotSize;
  
  public AspectRatioTextView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public AspectRatioTextView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public AspectRatioTextView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init(paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.ucrop_AspectRatioTextView));
  }
  
  public AspectRatioTextView(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    super(paramContext, paramAttributeSet, paramInt1);
    init(paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.ucrop_AspectRatioTextView));
  }
  
  private void applyActiveColor(int paramInt) {
    Paint paint = this.mDotPaint;
    if (paint != null)
      paint.setColor(paramInt); 
    int[] arrayOfInt1 = { 16842913 };
    int[] arrayOfInt2 = { 0 };
    int i = ContextCompat.getColor(getContext(), R.color.ucrop_color_widget);
    setTextColor(new ColorStateList(new int[][] { arrayOfInt1, arrayOfInt2 }, new int[] { paramInt, i }));
  }
  
  private void init(TypedArray paramTypedArray) {
    setGravity(1);
    this.mAspectRatioTitle = paramTypedArray.getString(R.styleable.ucrop_AspectRatioTextView_ucrop_artv_ratio_title);
    this.mAspectRatioX = paramTypedArray.getFloat(R.styleable.ucrop_AspectRatioTextView_ucrop_artv_ratio_x, 0.0F);
    float f1 = paramTypedArray.getFloat(R.styleable.ucrop_AspectRatioTextView_ucrop_artv_ratio_y, 0.0F);
    this.mAspectRatioY = f1;
    float f2 = this.mAspectRatioX;
    if (f2 == 0.0F || f1 == 0.0F) {
      this.mAspectRatio = 0.0F;
    } else {
      this.mAspectRatio = f2 / f1;
    } 
    this.mDotSize = getContext().getResources().getDimensionPixelSize(R.dimen.ucrop_size_dot_scale_text_view);
    Paint paint = new Paint(1);
    this.mDotPaint = paint;
    paint.setStyle(Paint.Style.FILL);
    setTitle();
    applyActiveColor(getResources().getColor(R.color.ucrop_color_widget_active));
    paramTypedArray.recycle();
  }
  
  private void setTitle() {
    if (!TextUtils.isEmpty(this.mAspectRatioTitle)) {
      setText(this.mAspectRatioTitle);
    } else {
      setText(String.format(Locale.US, "%d:%d", new Object[] { Integer.valueOf((int)this.mAspectRatioX), Integer.valueOf((int)this.mAspectRatioY) }));
    } 
  }
  
  private void toggleAspectRatio() {
    if (this.mAspectRatio != 0.0F) {
      float f1 = this.mAspectRatioX;
      float f2 = this.mAspectRatioY;
      this.mAspectRatioX = f2;
      this.mAspectRatioY = f1;
      this.mAspectRatio = f2 / f1;
    } 
  }
  
  public float getAspectRatio(boolean paramBoolean) {
    if (paramBoolean) {
      toggleAspectRatio();
      setTitle();
    } 
    return this.mAspectRatio;
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    if (isSelected()) {
      paramCanvas.getClipBounds(this.mCanvasClipBounds);
      float f3 = (this.mCanvasClipBounds.right - this.mCanvasClipBounds.left) / 2.0F;
      float f1 = this.mCanvasClipBounds.bottom;
      float f2 = this.mCanvasClipBounds.top / 2.0F;
      int i = this.mDotSize;
      paramCanvas.drawCircle(f3, f1 - f2 - i * 1.5F, i / 2.0F, this.mDotPaint);
    } 
  }
  
  public void setActiveColor(int paramInt) {
    applyActiveColor(paramInt);
    invalidate();
  }
  
  public void setAspectRatio(AspectRatio paramAspectRatio) {
    this.mAspectRatioTitle = paramAspectRatio.getAspectRatioTitle();
    this.mAspectRatioX = paramAspectRatio.getAspectRatioX();
    float f1 = paramAspectRatio.getAspectRatioY();
    this.mAspectRatioY = f1;
    float f2 = this.mAspectRatioX;
    if (f2 == 0.0F || f1 == 0.0F) {
      this.mAspectRatio = 0.0F;
    } else {
      this.mAspectRatio = f2 / f1;
    } 
    setTitle();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\view\widget\AspectRatioTextView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */