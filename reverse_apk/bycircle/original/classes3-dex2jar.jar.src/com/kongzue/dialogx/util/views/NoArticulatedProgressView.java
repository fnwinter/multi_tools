package com.kongzue.dialogx.util.views;

import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.View;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.interfaces.ProgressViewInterface;

public class NoArticulatedProgressView extends View implements ProgressViewInterface {
  public static final int STATUS_ERROR = 3;
  
  public static final int STATUS_LOADING = 0;
  
  public static final int STATUS_PROGRESSING = 4;
  
  public static final int STATUS_SUCCESS = 1;
  
  public static final int STATUS_WARNING = 2;
  
  private int color = -1;
  
  private float currentRotateDegrees;
  
  private ValueAnimator followAnimator;
  
  private float followRotateDegrees;
  
  private float halfSweepA;
  
  private float halfSweepAMaxValue = 180.0F;
  
  private float halfSweepAMinValue = 80.0F;
  
  private TimeInterpolator interpolator;
  
  private boolean isInited = false;
  
  private int line1X = 0;
  
  private int line1Y = 0;
  
  private int line2X = 0;
  
  private int line2Y = 0;
  
  private float mCenterX;
  
  private float mCenterY;
  
  Paint mPaint = new Paint();
  
  private float mRadius = 100.0F;
  
  private boolean noShowLoading;
  
  protected float oldAnimAngle;
  
  private RectF oval;
  
  private ValueAnimator rotateAnimator;
  
  private int status = 0;
  
  private int successStep = 0;
  
  private Runnable tickShowRunnable;
  
  private int tickStep = 0;
  
  private Runnable waitProgressingRunnable;
  
  private int width = dip2px(2.0F);
  
  public NoArticulatedProgressView(Context paramContext) {
    super(paramContext);
    init((AttributeSet)null);
  }
  
  public NoArticulatedProgressView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init(paramAttributeSet);
  }
  
  public NoArticulatedProgressView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init(paramAttributeSet);
  }
  
  public NoArticulatedProgressView(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    super(paramContext, paramAttributeSet, paramInt1, paramInt2);
    init(paramAttributeSet);
  }
  
  private int dip2px(float paramFloat) {
    return (int)(paramFloat * (Resources.getSystem().getDisplayMetrics()).density + 0.5F);
  }
  
  private void drawDoneMark(int paramInt, Canvas paramCanvas) {
    TimeInterpolator timeInterpolator1 = this.rotateAnimator.getInterpolator();
    TimeInterpolator timeInterpolator2 = this.interpolator;
    if (timeInterpolator1 != timeInterpolator2)
      this.rotateAnimator.setInterpolator(timeInterpolator2); 
    Runnable runnable = this.tickShowRunnable;
    if (runnable != null) {
      runnable.run();
      if (DialogX.useHaptic)
        performHapticFeedback(0); 
      this.tickShowRunnable = null;
    } 
    if (paramInt != 1) {
      if (paramInt != 2) {
        if (paramInt == 3)
          showErrorTick(paramCanvas); 
      } else {
        showWarningTick(paramCanvas);
      } 
    } else {
      showSuccessTick(paramCanvas);
    } 
  }
  
  private void init(AttributeSet paramAttributeSet) {
    // Byte code:
    //   0: ldc com/kongzue/dialogx/util/views/NoArticulatedProgressView
    //   2: monitorenter
    //   3: aload_0
    //   4: getfield isInited : Z
    //   7: ifeq -> 14
    //   10: ldc com/kongzue/dialogx/util/views/NoArticulatedProgressView
    //   12: monitorexit
    //   13: return
    //   14: aload_0
    //   15: iconst_1
    //   16: putfield isInited : Z
    //   19: aload_1
    //   20: ifnull -> 70
    //   23: aload_0
    //   24: invokevirtual getContext : ()Landroid/content/Context;
    //   27: aload_1
    //   28: getstatic com/kongzue/dialogx/R$styleable.ProgressView : [I
    //   31: invokevirtual obtainStyledAttributes : (Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    //   34: astore_1
    //   35: aload_0
    //   36: aload_1
    //   37: getstatic com/kongzue/dialogx/R$styleable.ProgressView_progressStrokeWidth : I
    //   40: aload_0
    //   41: fconst_2
    //   42: invokespecial dip2px : (F)I
    //   45: invokevirtual getDimensionPixelSize : (II)I
    //   48: putfield width : I
    //   51: aload_0
    //   52: aload_1
    //   53: getstatic com/kongzue/dialogx/R$styleable.ProgressView_progressStrokeColor : I
    //   56: aload_0
    //   57: getfield color : I
    //   60: invokevirtual getDimensionPixelSize : (II)I
    //   63: putfield color : I
    //   66: aload_1
    //   67: invokevirtual recycle : ()V
    //   70: aload_0
    //   71: getfield mPaint : Landroid/graphics/Paint;
    //   74: iconst_1
    //   75: invokevirtual setAntiAlias : (Z)V
    //   78: aload_0
    //   79: getfield mPaint : Landroid/graphics/Paint;
    //   82: getstatic android/graphics/Paint$Style.STROKE : Landroid/graphics/Paint$Style;
    //   85: invokevirtual setStyle : (Landroid/graphics/Paint$Style;)V
    //   88: aload_0
    //   89: getfield mPaint : Landroid/graphics/Paint;
    //   92: aload_0
    //   93: getfield width : I
    //   96: i2f
    //   97: invokevirtual setStrokeWidth : (F)V
    //   100: aload_0
    //   101: getfield mPaint : Landroid/graphics/Paint;
    //   104: getstatic android/graphics/Paint$Cap.ROUND : Landroid/graphics/Paint$Cap;
    //   107: invokevirtual setStrokeCap : (Landroid/graphics/Paint$Cap;)V
    //   110: aload_0
    //   111: getfield mPaint : Landroid/graphics/Paint;
    //   114: aload_0
    //   115: getfield color : I
    //   118: invokevirtual setColor : (I)V
    //   121: aload_0
    //   122: invokevirtual isInEditMode : ()Z
    //   125: ifne -> 307
    //   128: aload_0
    //   129: aload_0
    //   130: getfield halfSweepAMaxValue : F
    //   133: aload_0
    //   134: getfield halfSweepAMinValue : F
    //   137: fsub
    //   138: fconst_2
    //   139: fdiv
    //   140: putfield halfSweepA : F
    //   143: iconst_2
    //   144: newarray float
    //   146: dup
    //   147: iconst_0
    //   148: fconst_0
    //   149: fastore
    //   150: dup
    //   151: iconst_1
    //   152: ldc_w 365.0
    //   155: fastore
    //   156: invokestatic ofFloat : ([F)Landroid/animation/ValueAnimator;
    //   159: astore_1
    //   160: aload_0
    //   161: aload_1
    //   162: putfield rotateAnimator : Landroid/animation/ValueAnimator;
    //   165: aload_1
    //   166: ldc2_w 1000
    //   169: invokevirtual setDuration : (J)Landroid/animation/ValueAnimator;
    //   172: pop
    //   173: aload_0
    //   174: getfield rotateAnimator : Landroid/animation/ValueAnimator;
    //   177: astore_1
    //   178: new android/view/animation/LinearInterpolator
    //   181: astore_2
    //   182: aload_2
    //   183: invokespecial <init> : ()V
    //   186: aload_1
    //   187: aload_2
    //   188: invokevirtual setInterpolator : (Landroid/animation/TimeInterpolator;)V
    //   191: aload_0
    //   192: getfield rotateAnimator : Landroid/animation/ValueAnimator;
    //   195: iconst_m1
    //   196: invokevirtual setRepeatCount : (I)V
    //   199: aload_0
    //   200: getfield rotateAnimator : Landroid/animation/ValueAnimator;
    //   203: astore_1
    //   204: new com/kongzue/dialogx/util/views/NoArticulatedProgressView$1
    //   207: astore_2
    //   208: aload_2
    //   209: aload_0
    //   210: invokespecial <init> : (Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;)V
    //   213: aload_1
    //   214: aload_2
    //   215: invokevirtual addUpdateListener : (Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    //   218: iconst_2
    //   219: newarray float
    //   221: dup
    //   222: iconst_0
    //   223: fconst_0
    //   224: fastore
    //   225: dup
    //   226: iconst_1
    //   227: ldc_w 365.0
    //   230: fastore
    //   231: invokestatic ofFloat : ([F)Landroid/animation/ValueAnimator;
    //   234: astore_1
    //   235: aload_0
    //   236: aload_1
    //   237: putfield followAnimator : Landroid/animation/ValueAnimator;
    //   240: aload_1
    //   241: ldc2_w 1500
    //   244: invokevirtual setDuration : (J)Landroid/animation/ValueAnimator;
    //   247: pop
    //   248: aload_0
    //   249: getfield followAnimator : Landroid/animation/ValueAnimator;
    //   252: astore_2
    //   253: new android/view/animation/LinearInterpolator
    //   256: astore_1
    //   257: aload_1
    //   258: invokespecial <init> : ()V
    //   261: aload_2
    //   262: aload_1
    //   263: invokevirtual setInterpolator : (Landroid/animation/TimeInterpolator;)V
    //   266: aload_0
    //   267: getfield followAnimator : Landroid/animation/ValueAnimator;
    //   270: iconst_m1
    //   271: invokevirtual setRepeatCount : (I)V
    //   274: aload_0
    //   275: getfield followAnimator : Landroid/animation/ValueAnimator;
    //   278: astore_2
    //   279: new com/kongzue/dialogx/util/views/NoArticulatedProgressView$2
    //   282: astore_1
    //   283: aload_1
    //   284: aload_0
    //   285: invokespecial <init> : (Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;)V
    //   288: aload_2
    //   289: aload_1
    //   290: invokevirtual addUpdateListener : (Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    //   293: aload_0
    //   294: getfield followAnimator : Landroid/animation/ValueAnimator;
    //   297: invokevirtual start : ()V
    //   300: aload_0
    //   301: getfield rotateAnimator : Landroid/animation/ValueAnimator;
    //   304: invokevirtual start : ()V
    //   307: ldc com/kongzue/dialogx/util/views/NoArticulatedProgressView
    //   309: monitorexit
    //   310: return
    //   311: astore_1
    //   312: ldc com/kongzue/dialogx/util/views/NoArticulatedProgressView
    //   314: monitorexit
    //   315: aload_1
    //   316: athrow
    // Exception table:
    //   from	to	target	type
    //   3	13	311	finally
    //   14	19	311	finally
    //   23	70	311	finally
    //   70	307	311	finally
    //   307	310	311	finally
    //   312	315	311	finally
  }
  
  private void showErrorTick(Canvas paramCanvas) {
    float f2 = this.mCenterX;
    float f1 = this.mRadius;
    int j = (int)(f2 - f1 * 4.0F / 10.0F);
    int i = (int)(f2 + f1 * 4.0F / 10.0F);
    int k = (int)(this.mCenterY - f1 * 4.0F / 10.0F);
    int m = this.tickStep;
    if (m != 0) {
      if (m == 1) {
        m = this.line2X;
        if (j + m < i) {
          this.line2X = m + 4;
          this.line2Y += 4;
        } 
        paramCanvas.drawLine(j, k, (j + this.line2X), (this.line2Y + k), this.mPaint);
      } 
    } else {
      m = this.line1X;
      if (i - m > j) {
        this.line1X = m + 4;
        this.line1Y += 4;
      } else {
        this.tickStep = 1;
        paramCanvas.drawLine(i, k, (i - m), (k + this.line1Y), this.mPaint);
        postInvalidateDelayed(150L);
        return;
      } 
    } 
    paramCanvas.drawLine(i, k, (i - this.line1X), (k + this.line1Y), this.mPaint);
    postInvalidateDelayed(1L);
  }
  
  private void showSuccessTick(Canvas paramCanvas) {
    float f1 = this.mCenterX;
    float f2 = this.mRadius;
    int i = (int)(f1 - 1.0F * f2 / 2.0F);
    int j = (int)(f1 - f2 / 10.0F);
    int k = (int)(f2 * 0.99F);
    int m = this.tickStep;
    if (m != 0) {
      if (m == 1) {
        j = this.line2X;
        if (j < k) {
          this.line2X = j + 4;
          this.line2Y -= 5;
        } 
      } 
    } else {
      k = this.line1X;
      if (i + k < j) {
        this.line1X = k + 2;
        this.line1Y += 2;
      } else {
        this.line2X = k;
        this.line2Y = this.line1Y;
        this.tickStep = 1;
      } 
    } 
    f1 = i;
    f2 = this.mCenterY;
    paramCanvas.drawLine(f1, f2, (this.line1X + i), f2 + this.line1Y, this.mPaint);
    f1 = (this.line1X + i);
    f2 = this.mCenterY;
    paramCanvas.drawLine(f1, f2 + this.line1Y, (i + this.line2X), f2 + this.line2Y, this.mPaint);
    postInvalidateDelayed(1L);
  }
  
  private void showWarningTick(Canvas paramCanvas) {
    long l;
    int i = (int)this.mCenterX;
    float f1 = this.mCenterY;
    float f2 = this.mRadius;
    int j = (int)(f1 - f2 * 1.0F / 2.0F);
    int k = (int)(1.0F * f2 / 8.0F + f1);
    int n = (int)(f1 + f2 * 3.0F / 7.0F);
    int m = this.tickStep;
    if (m != 0) {
      if (m == 1 && this.line2Y != n) {
        f1 = i;
        paramCanvas.drawLine(f1, n, f1, (n + 1), this.mPaint);
      } 
    } else {
      m = this.line1Y;
      k -= j;
      if (m < k) {
        this.line1Y = m + 4;
      } else {
        this.line1Y = k;
        this.tickStep = 1;
      } 
    } 
    f1 = i;
    paramCanvas.drawLine(f1, j, f1, (j + this.line1Y), this.mPaint);
    if (this.tickStep == 1) {
      l = 100L;
    } else {
      l = 1L;
    } 
    postInvalidateDelayed(l);
  }
  
  public void error() {
    if (this.status == 4) {
      progress(1.0F);
      this.waitProgressingRunnable = new Runnable() {
          final NoArticulatedProgressView this$0;
          
          public void run() {
            NoArticulatedProgressView.access$202(NoArticulatedProgressView.this, 0);
            NoArticulatedProgressView.access$302(NoArticulatedProgressView.this, 2);
            NoArticulatedProgressView.access$402(NoArticulatedProgressView.this, (TimeInterpolator)new DecelerateInterpolator(2.0F));
            NoArticulatedProgressView.access$502(NoArticulatedProgressView.this, 3);
          }
        };
      return;
    } 
    this.tickStep = 0;
    this.interpolator = (TimeInterpolator)new DecelerateInterpolator(2.0F);
    this.status = 3;
    invalidate();
  }
  
  public int getColor() {
    return this.color;
  }
  
  public int getStatus() {
    return this.status;
  }
  
  public int getStrokeWidth() {
    return this.width;
  }
  
  public void loading() {
    this.noShowLoading = false;
    this.oldAnimAngle = 0.0F;
    this.successStep = 0;
    this.line1X = 0;
    this.line1Y = 0;
    this.line2X = 0;
    this.line2Y = 0;
    this.status = 0;
    ValueAnimator valueAnimator = this.rotateAnimator;
    if (valueAnimator != null)
      valueAnimator.cancel(); 
    valueAnimator = this.followAnimator;
    if (valueAnimator != null)
      valueAnimator.cancel(); 
    this.isInited = false;
    init((AttributeSet)null);
  }
  
  public void noLoading() {
    this.noShowLoading = true;
  }
  
  protected void onDetachedFromWindow() {
    ValueAnimator valueAnimator = this.rotateAnimator;
    if (valueAnimator != null)
      valueAnimator.cancel(); 
    valueAnimator = this.followAnimator;
    if (valueAnimator != null)
      valueAnimator.cancel(); 
    super.onDetachedFromWindow();
  }
  
  protected void onDraw(Canvas paramCanvas) {
    Runnable runnable;
    if (isInEditMode()) {
      paramCanvas.drawArc(this.oval, 0.0F, 365.0F, false, this.mPaint);
      return;
    } 
    if (this.noShowLoading) {
      paramCanvas.drawArc(this.oval, 0.0F, 365.0F, false, this.mPaint);
      this.successStep = 2;
      drawDoneMark(this.status, paramCanvas);
      return;
    } 
    float f3 = (float)(this.halfSweepA * Math.sin(Math.toRadians(this.followRotateDegrees)));
    float f1 = this.halfSweepA;
    float f2 = this.halfSweepAMinValue / 2.0F;
    int i = this.status;
    if (i != 0) {
      if (i != 1 && i != 2 && i != 3) {
        if (i == 4) {
          paramCanvas.drawArc(this.oval, -90.0F, this.currentRotateDegrees, false, this.mPaint);
          runnable = this.waitProgressingRunnable;
          if (runnable != null) {
            runnable.run();
            this.waitProgressingRunnable = null;
          } 
        } 
      } else {
        runnable.drawArc(this.oval, 0.0F, 360.0F, false, this.mPaint);
        drawDoneMark(this.status, (Canvas)runnable);
      } 
    } else {
      runnable.drawArc(this.oval, this.currentRotateDegrees, -(f3 + f1 + f2), false, this.mPaint);
    } 
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    this.mCenterX = paramInt1 * 1.0F / 2.0F;
    this.mCenterY = paramInt2 * 1.0F / 2.0F;
    this.mRadius = (Math.min(getWidth(), getHeight()) / 2 - this.width / 2);
    float f3 = this.mCenterX;
    float f2 = this.mRadius;
    float f1 = this.mCenterY;
    this.oval = new RectF(f3 - f2, f1 - f2, f3 + f2, f1 + f2);
  }
  
  public void progress(float paramFloat) {
    ValueAnimator valueAnimator = this.rotateAnimator;
    if (valueAnimator != null)
      valueAnimator.cancel(); 
    valueAnimator = this.followAnimator;
    if (valueAnimator != null)
      valueAnimator.cancel(); 
    if (this.status != 4)
      this.currentRotateDegrees = 0.0F; 
    valueAnimator = ValueAnimator.ofFloat(new float[] { this.currentRotateDegrees, paramFloat * 365.0F });
    this.rotateAnimator = valueAnimator;
    valueAnimator.setDuration(1000L);
    this.rotateAnimator.setInterpolator((TimeInterpolator)new DecelerateInterpolator(2.0F));
    this.rotateAnimator.setRepeatCount(0);
    this.rotateAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final NoArticulatedProgressView this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            NoArticulatedProgressView.access$002(NoArticulatedProgressView.this, ((Float)param1ValueAnimator.getAnimatedValue()).floatValue());
            NoArticulatedProgressView.this.invalidate();
          }
        });
    this.rotateAnimator.start();
    this.status = 4;
  }
  
  public NoArticulatedProgressView setColor(int paramInt) {
    this.color = paramInt;
    Paint paint = this.mPaint;
    if (paint != null)
      paint.setColor(paramInt); 
    return this;
  }
  
  public NoArticulatedProgressView setStrokeWidth(int paramInt) {
    this.width = paramInt;
    Paint paint = this.mPaint;
    if (paint != null)
      paint.setStrokeWidth(paramInt); 
    return this;
  }
  
  public void success() {
    if (this.status == 4) {
      progress(1.0F);
      this.waitProgressingRunnable = new Runnable() {
          final NoArticulatedProgressView this$0;
          
          public void run() {
            NoArticulatedProgressView.access$202(NoArticulatedProgressView.this, 0);
            NoArticulatedProgressView.access$302(NoArticulatedProgressView.this, 2);
            NoArticulatedProgressView.access$402(NoArticulatedProgressView.this, (TimeInterpolator)new AccelerateDecelerateInterpolator());
            NoArticulatedProgressView.access$502(NoArticulatedProgressView.this, 1);
          }
        };
      return;
    } 
    this.tickStep = 0;
    this.interpolator = (TimeInterpolator)new AccelerateDecelerateInterpolator();
    this.status = 1;
    invalidate();
  }
  
  public void warning() {
    if (this.status == 4) {
      progress(1.0F);
      this.waitProgressingRunnable = new Runnable() {
          final NoArticulatedProgressView this$0;
          
          public void run() {
            NoArticulatedProgressView.access$202(NoArticulatedProgressView.this, 0);
            NoArticulatedProgressView.access$302(NoArticulatedProgressView.this, 2);
            NoArticulatedProgressView.access$402(NoArticulatedProgressView.this, (TimeInterpolator)new DecelerateInterpolator(2.0F));
            NoArticulatedProgressView.access$502(NoArticulatedProgressView.this, 2);
          }
        };
      return;
    } 
    this.tickStep = 0;
    this.interpolator = (TimeInterpolator)new DecelerateInterpolator(2.0F);
    this.status = 2;
    invalidate();
  }
  
  public NoArticulatedProgressView whenShowTick(Runnable paramRunnable) {
    this.tickShowRunnable = paramRunnable;
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\views\NoArticulatedProgressView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */