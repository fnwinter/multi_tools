package com.dinuscxj.progressbar;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.MaskFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;

public class CircleProgressBar extends View {
  private static final String COLOR_FFD3D3D5 = "#ffe3e3e5";
  
  private static final String COLOR_FFF2A670 = "#fff2a670";
  
  private static final int DEFAULT_LINE_COUNT = 45;
  
  private static final float DEFAULT_LINE_WIDTH = 4.0F;
  
  private static final int DEFAULT_MAX = 100;
  
  private static final float DEFAULT_PROGRESS_STROKE_WIDTH = 1.0F;
  
  private static final float DEFAULT_PROGRESS_TEXT_SIZE = 11.0F;
  
  private static final int DEFAULT_START_DEGREE = -90;
  
  public static final int LINE = 0;
  
  public static final int LINEAR = 0;
  
  private static final float LINEAR_START_DEGREE = 90.0F;
  
  private static final float MAX_DEGREE = 360.0F;
  
  public static final int RADIAL = 1;
  
  public static final int SOLID = 1;
  
  public static final int SOLID_LINE = 2;
  
  public static final int SWEEP = 2;
  
  private int mBlurRadius;
  
  private BlurMaskFilter.Blur mBlurStyle;
  
  private final RectF mBoundsRectF = new RectF();
  
  private Paint.Cap mCap;
  
  private float mCenterX;
  
  private float mCenterY;
  
  private boolean mDrawBackgroundOutsideProgress;
  
  private int mLineCount;
  
  private float mLineWidth;
  
  private int mMax = 100;
  
  private int mProgress;
  
  private int mProgressBackgroundColor;
  
  private final Paint mProgressBackgroundPaint = new Paint(1);
  
  private int mProgressEndColor;
  
  private ProgressFormatter mProgressFormatter = new DefaultProgressFormatter();
  
  private final Paint mProgressPaint = new Paint(1);
  
  private final RectF mProgressRectF = new RectF();
  
  private int mProgressStartColor;
  
  private float mProgressStrokeWidth;
  
  private int mProgressTextColor;
  
  private final Paint mProgressTextPaint = (Paint)new TextPaint(1);
  
  private final Rect mProgressTextRect = new Rect();
  
  private float mProgressTextSize;
  
  private float mRadius;
  
  private int mShader;
  
  private int mStartDegree;
  
  private int mStyle;
  
  public CircleProgressBar(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public CircleProgressBar(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    initFromAttributes(paramContext, paramAttributeSet);
    initPaint();
  }
  
  private static int dip2px(Context paramContext, float paramFloat) {
    return (int)(paramFloat * (paramContext.getResources().getDisplayMetrics()).density + 0.5F);
  }
  
  private void drawLineProgress(Canvas paramCanvas) {
    int i = this.mLineCount;
    float f2 = (float)(6.283185307179586D / i);
    float f3 = this.mRadius;
    float f1 = f3 - this.mLineWidth;
    int j = (int)(this.mProgress / this.mMax * i);
    for (i = 0; i < this.mLineCount; i++) {
      float f4 = i;
      float f6 = -f2;
      float f5 = this.mCenterX;
      double d = (f4 * f6);
      f5 = (float)Math.cos(d) * f1 + f5;
      f4 = this.mCenterY - (float)Math.sin(d) * f1;
      float f7 = this.mCenterX + (float)Math.cos(d) * f3;
      f6 = this.mCenterY - (float)Math.sin(d) * f3;
      if (this.mDrawBackgroundOutsideProgress) {
        if (i >= j)
          paramCanvas.drawLine(f5, f4, f7, f6, this.mProgressBackgroundPaint); 
      } else {
        paramCanvas.drawLine(f5, f4, f7, f6, this.mProgressBackgroundPaint);
      } 
      if (i < j)
        paramCanvas.drawLine(f5, f4, f7, f6, this.mProgressPaint); 
    } 
  }
  
  private void drawProgress(Canvas paramCanvas) {
    int i = this.mStyle;
    if (i != 1) {
      if (i != 2) {
        drawLineProgress(paramCanvas);
      } else {
        drawSolidLineProgress(paramCanvas);
      } 
    } else {
      drawSolidProgress(paramCanvas);
    } 
  }
  
  private void drawProgressText(Canvas paramCanvas) {
    ProgressFormatter progressFormatter = this.mProgressFormatter;
    if (progressFormatter == null)
      return; 
    CharSequence charSequence = progressFormatter.format(this.mProgress, this.mMax);
    if (TextUtils.isEmpty(charSequence))
      return; 
    this.mProgressTextPaint.setTextSize(this.mProgressTextSize);
    this.mProgressTextPaint.setColor(this.mProgressTextColor);
    this.mProgressTextPaint.getTextBounds(String.valueOf(charSequence), 0, charSequence.length(), this.mProgressTextRect);
    paramCanvas.drawText(charSequence, 0, charSequence.length(), this.mCenterX, this.mCenterY + (this.mProgressTextRect.height() / 2), this.mProgressTextPaint);
  }
  
  private void drawSolidLineProgress(Canvas paramCanvas) {
    if (this.mDrawBackgroundOutsideProgress) {
      float f = this.mProgress * 360.0F / this.mMax;
      paramCanvas.drawArc(this.mProgressRectF, f, 360.0F - f, false, this.mProgressBackgroundPaint);
    } else {
      paramCanvas.drawArc(this.mProgressRectF, 0.0F, 360.0F, false, this.mProgressBackgroundPaint);
    } 
    paramCanvas.drawArc(this.mProgressRectF, 0.0F, this.mProgress * 360.0F / this.mMax, false, this.mProgressPaint);
  }
  
  private void drawSolidProgress(Canvas paramCanvas) {
    if (this.mDrawBackgroundOutsideProgress) {
      float f = this.mProgress * 360.0F / this.mMax;
      paramCanvas.drawArc(this.mProgressRectF, f, 360.0F - f, true, this.mProgressBackgroundPaint);
    } else {
      paramCanvas.drawArc(this.mProgressRectF, 0.0F, 360.0F, true, this.mProgressBackgroundPaint);
    } 
    paramCanvas.drawArc(this.mProgressRectF, 0.0F, this.mProgress * 360.0F / this.mMax, true, this.mProgressPaint);
  }
  
  private void initFromAttributes(Context paramContext, AttributeSet paramAttributeSet) {
    Paint.Cap cap;
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.CircleProgressBar);
    this.mLineCount = typedArray.getInt(R.styleable.CircleProgressBar_line_count, 45);
    this.mStyle = typedArray.getInt(R.styleable.CircleProgressBar_progress_style, 0);
    this.mShader = typedArray.getInt(R.styleable.CircleProgressBar_progress_shader, 0);
    if (typedArray.hasValue(R.styleable.CircleProgressBar_progress_stroke_cap)) {
      cap = Paint.Cap.values()[typedArray.getInt(R.styleable.CircleProgressBar_progress_stroke_cap, 0)];
    } else {
      cap = Paint.Cap.BUTT;
    } 
    this.mCap = cap;
    this.mLineWidth = typedArray.getDimensionPixelSize(R.styleable.CircleProgressBar_line_width, dip2px(getContext(), 4.0F));
    this.mProgressTextSize = typedArray.getDimensionPixelSize(R.styleable.CircleProgressBar_progress_text_size, dip2px(getContext(), 11.0F));
    this.mProgressStrokeWidth = typedArray.getDimensionPixelSize(R.styleable.CircleProgressBar_progress_stroke_width, dip2px(getContext(), 1.0F));
    this.mProgressStartColor = typedArray.getColor(R.styleable.CircleProgressBar_progress_start_color, Color.parseColor("#fff2a670"));
    this.mProgressEndColor = typedArray.getColor(R.styleable.CircleProgressBar_progress_end_color, Color.parseColor("#fff2a670"));
    this.mProgressTextColor = typedArray.getColor(R.styleable.CircleProgressBar_progress_text_color, Color.parseColor("#fff2a670"));
    this.mProgressBackgroundColor = typedArray.getColor(R.styleable.CircleProgressBar_progress_background_color, Color.parseColor("#ffe3e3e5"));
    this.mStartDegree = typedArray.getInt(R.styleable.CircleProgressBar_progress_start_degree, -90);
    this.mDrawBackgroundOutsideProgress = typedArray.getBoolean(R.styleable.CircleProgressBar_drawBackgroundOutsideProgress, false);
    this.mBlurRadius = typedArray.getDimensionPixelSize(R.styleable.CircleProgressBar_progress_blur_radius, 0);
    int i = typedArray.getInt(R.styleable.CircleProgressBar_progress_blur_style, 0);
    if (i != 1) {
      if (i != 2) {
        if (i != 3) {
          this.mBlurStyle = BlurMaskFilter.Blur.NORMAL;
        } else {
          this.mBlurStyle = BlurMaskFilter.Blur.INNER;
        } 
      } else {
        this.mBlurStyle = BlurMaskFilter.Blur.OUTER;
      } 
    } else {
      this.mBlurStyle = BlurMaskFilter.Blur.SOLID;
    } 
    typedArray.recycle();
  }
  
  private void initPaint() {
    Paint.Style style;
    this.mProgressTextPaint.setTextAlign(Paint.Align.CENTER);
    this.mProgressTextPaint.setTextSize(this.mProgressTextSize);
    Paint paint = this.mProgressPaint;
    if (this.mStyle == 1) {
      style = Paint.Style.FILL;
    } else {
      style = Paint.Style.STROKE;
    } 
    paint.setStyle(style);
    this.mProgressPaint.setStrokeWidth(this.mProgressStrokeWidth);
    this.mProgressPaint.setColor(this.mProgressStartColor);
    this.mProgressPaint.setStrokeCap(this.mCap);
    updateMaskBlurFilter();
    paint = this.mProgressBackgroundPaint;
    if (this.mStyle == 1) {
      style = Paint.Style.FILL;
    } else {
      style = Paint.Style.STROKE;
    } 
    paint.setStyle(style);
    this.mProgressBackgroundPaint.setStrokeWidth(this.mProgressStrokeWidth);
    this.mProgressBackgroundPaint.setColor(this.mProgressBackgroundColor);
    this.mProgressBackgroundPaint.setStrokeCap(this.mCap);
  }
  
  private void updateMaskBlurFilter() {
    if (this.mBlurStyle != null && this.mBlurRadius > 0) {
      setLayerType(1, this.mProgressPaint);
      this.mProgressPaint.setMaskFilter((MaskFilter)new BlurMaskFilter(this.mBlurRadius, this.mBlurStyle));
    } else {
      this.mProgressPaint.setMaskFilter(null);
    } 
  }
  
  private void updateProgressShader() {
    int i = this.mProgressStartColor;
    int j = this.mProgressEndColor;
    SweepGradient sweepGradient = null;
    if (i != j) {
      LinearGradient linearGradient;
      i = this.mShader;
      if (i != 0) {
        if (i != 1) {
          if (i == 2) {
            double d;
            float f = (float)(this.mProgressStrokeWidth / Math.PI * 2.0D / this.mRadius);
            if (this.mCap == Paint.Cap.BUTT && this.mStyle == 2) {
              d = 0.0D;
            } else {
              d = Math.toDegrees(f);
            } 
            f = (float)-d;
            sweepGradient = new SweepGradient(this.mCenterX, this.mCenterY, new int[] { this.mProgressStartColor, this.mProgressEndColor }, new float[] { 0.0F, 1.0F });
            Matrix matrix = new Matrix();
            matrix.setRotate(f, this.mCenterX, this.mCenterY);
            sweepGradient.setLocalMatrix(matrix);
          } 
        } else {
          RadialGradient radialGradient = new RadialGradient(this.mCenterX, this.mCenterY, this.mRadius, this.mProgressStartColor, this.mProgressEndColor, Shader.TileMode.CLAMP);
        } 
      } else {
        linearGradient = new LinearGradient(this.mProgressRectF.left, this.mProgressRectF.top, this.mProgressRectF.left, this.mProgressRectF.bottom, this.mProgressStartColor, this.mProgressEndColor, Shader.TileMode.CLAMP);
        Matrix matrix = new Matrix();
        matrix.setRotate(90.0F, this.mCenterX, this.mCenterY);
        linearGradient.setLocalMatrix(matrix);
      } 
      this.mProgressPaint.setShader((Shader)linearGradient);
    } else {
      this.mProgressPaint.setShader(null);
      this.mProgressPaint.setColor(this.mProgressStartColor);
    } 
  }
  
  public int getMax() {
    return this.mMax;
  }
  
  public int getProgress() {
    return this.mProgress;
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    paramCanvas.save();
    paramCanvas.rotate(this.mStartDegree, this.mCenterX, this.mCenterY);
    drawProgress(paramCanvas);
    paramCanvas.restore();
    drawProgressText(paramCanvas);
  }
  
  public void onRestoreInstanceState(Parcelable paramParcelable) {
    SavedState savedState = (SavedState)paramParcelable;
    super.onRestoreInstanceState(savedState.getSuperState());
    setProgress(savedState.progress);
  }
  
  public Parcelable onSaveInstanceState() {
    SavedState savedState = new SavedState(super.onSaveInstanceState());
    savedState.progress = this.mProgress;
    return (Parcelable)savedState;
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    this.mBoundsRectF.left = getPaddingLeft();
    this.mBoundsRectF.top = getPaddingTop();
    this.mBoundsRectF.right = (paramInt1 - getPaddingRight());
    this.mBoundsRectF.bottom = (paramInt2 - getPaddingBottom());
    this.mCenterX = this.mBoundsRectF.centerX();
    this.mCenterY = this.mBoundsRectF.centerY();
    this.mRadius = Math.min(this.mBoundsRectF.width(), this.mBoundsRectF.height()) / 2.0F;
    this.mProgressRectF.set(this.mBoundsRectF);
    updateProgressShader();
    RectF rectF = this.mProgressRectF;
    float f = this.mProgressStrokeWidth;
    rectF.inset(f / 2.0F, f / 2.0F);
  }
  
  public void setBlurRadius(int paramInt) {
    this.mBlurRadius = paramInt;
    updateMaskBlurFilter();
    invalidate();
  }
  
  public void setBlurStyle(BlurMaskFilter.Blur paramBlur) {
    this.mBlurStyle = paramBlur;
    updateMaskBlurFilter();
    invalidate();
  }
  
  public void setCap(Paint.Cap paramCap) {
    this.mCap = paramCap;
    this.mProgressPaint.setStrokeCap(paramCap);
    this.mProgressBackgroundPaint.setStrokeCap(paramCap);
    invalidate();
  }
  
  public void setDrawBackgroundOutsideProgress(boolean paramBoolean) {
    this.mDrawBackgroundOutsideProgress = paramBoolean;
    invalidate();
  }
  
  public void setLineCount(int paramInt) {
    this.mLineCount = paramInt;
    invalidate();
  }
  
  public void setLineWidth(float paramFloat) {
    this.mLineWidth = paramFloat;
    invalidate();
  }
  
  public void setMax(int paramInt) {
    this.mMax = paramInt;
    invalidate();
  }
  
  public void setProgress(int paramInt) {
    this.mProgress = paramInt;
    invalidate();
  }
  
  public void setProgressBackgroundColor(int paramInt) {
    this.mProgressBackgroundColor = paramInt;
    this.mProgressBackgroundPaint.setColor(paramInt);
    invalidate();
  }
  
  public void setProgressEndColor(int paramInt) {
    this.mProgressEndColor = paramInt;
    updateProgressShader();
    invalidate();
  }
  
  public void setProgressFormatter(ProgressFormatter paramProgressFormatter) {
    this.mProgressFormatter = paramProgressFormatter;
    invalidate();
  }
  
  public void setProgressStartColor(int paramInt) {
    this.mProgressStartColor = paramInt;
    updateProgressShader();
    invalidate();
  }
  
  public void setProgressStrokeWidth(float paramFloat) {
    this.mProgressStrokeWidth = paramFloat;
    this.mProgressRectF.set(this.mBoundsRectF);
    updateProgressShader();
    RectF rectF = this.mProgressRectF;
    paramFloat = this.mProgressStrokeWidth;
    rectF.inset(paramFloat / 2.0F, paramFloat / 2.0F);
    invalidate();
  }
  
  public void setProgressTextColor(int paramInt) {
    this.mProgressTextColor = paramInt;
    invalidate();
  }
  
  public void setProgressTextSize(float paramFloat) {
    this.mProgressTextSize = paramFloat;
    invalidate();
  }
  
  public void setShader(int paramInt) {
    this.mShader = paramInt;
    updateProgressShader();
    invalidate();
  }
  
  public void setStartDegree(int paramInt) {
    this.mStartDegree = paramInt;
    invalidate();
  }
  
  public void setStyle(int paramInt) {
    Paint.Style style;
    this.mStyle = paramInt;
    Paint paint = this.mProgressPaint;
    if (paramInt == 1) {
      style = Paint.Style.FILL;
    } else {
      style = Paint.Style.STROKE;
    } 
    paint.setStyle(style);
    paint = this.mProgressBackgroundPaint;
    if (this.mStyle == 1) {
      style = Paint.Style.FILL;
    } else {
      style = Paint.Style.STROKE;
    } 
    paint.setStyle(style);
    invalidate();
  }
  
  private static final class DefaultProgressFormatter implements ProgressFormatter {
    private static final String DEFAULT_PATTERN = "%d%%";
    
    private DefaultProgressFormatter() {}
    
    public CharSequence format(int param1Int1, int param1Int2) {
      return String.format("%d%%", new Object[] { Integer.valueOf((int)(param1Int1 / param1Int2 * 100.0F)) });
    }
  }
  
  public static interface ProgressFormatter {
    CharSequence format(int param1Int1, int param1Int2);
  }
  
  private static final class SavedState extends View.BaseSavedState {
    public static final Parcelable.Creator<SavedState> CREATOR = new Parcelable.Creator<SavedState>() {
        public CircleProgressBar.SavedState createFromParcel(Parcel param2Parcel) {
          return new CircleProgressBar.SavedState(param2Parcel);
        }
        
        public CircleProgressBar.SavedState[] newArray(int param2Int) {
          return new CircleProgressBar.SavedState[param2Int];
        }
      };
    
    int progress;
    
    private SavedState(Parcel param1Parcel) {
      super(param1Parcel);
      this.progress = param1Parcel.readInt();
    }
    
    SavedState(Parcelable param1Parcelable) {
      super(param1Parcelable);
    }
    
    public void writeToParcel(Parcel param1Parcel, int param1Int) {
      super.writeToParcel(param1Parcel, param1Int);
      param1Parcel.writeInt(this.progress);
    }
  }
  
  static final class null implements Parcelable.Creator<SavedState> {
    public CircleProgressBar.SavedState createFromParcel(Parcel param1Parcel) {
      return new CircleProgressBar.SavedState(param1Parcel);
    }
    
    public CircleProgressBar.SavedState[] newArray(int param1Int) {
      return new CircleProgressBar.SavedState[param1Int];
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\dinuscxj\progressbar\CircleProgressBar.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */