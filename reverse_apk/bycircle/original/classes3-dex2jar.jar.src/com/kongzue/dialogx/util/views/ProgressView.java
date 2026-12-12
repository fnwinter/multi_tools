package com.kongzue.dialogx.util.views;

import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.os.Handler;
import android.os.Looper;
import android.util.AttributeSet;
import android.view.View;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.Interpolator;
import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.interfaces.ProgressViewInterface;

public class ProgressView extends View implements ProgressViewInterface {
  public static long PROGRESSING_ANIMATOR_DURATION = 1000L;
  
  public static final int STATUS_ERROR = 3;
  
  public static final int STATUS_LOADING = 0;
  
  public static final int STATUS_PROGRESSING = 4;
  
  public static final int STATUS_SUCCESS = 1;
  
  public static final int STATUS_WARNING = 2;
  
  public static long TIP_ANIMATOR_DURATION = 300L;
  
  private int color = -1;
  
  private float currentRotateDegrees;
  
  private ValueAnimator followAnimator;
  
  private float followRotateDegrees;
  
  private float halfSweepA;
  
  private float halfSweepAMaxValue = 180.0F;
  
  private float halfSweepAMinValue = 80.0F;
  
  private Interpolator interpolator;
  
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
  
  private float nowLoadingProgressEndAngle;
  
  private float nowLoadingProgressValue;
  
  private RectF oval;
  
  private ValueAnimator rotateAnimator;
  
  private int status = 0;
  
  private int successStep = 0;
  
  private ValueAnimator tickAnimator;
  
  private float tickAnimatorValue;
  
  private Runnable tickShowRunnable;
  
  Runnable waitArticulationAnimationRunnable;
  
  private int width = dip2px(2.0F);
  
  public ProgressView(Context paramContext) {
    super(paramContext);
    init((AttributeSet)null);
  }
  
  public ProgressView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init(paramAttributeSet);
  }
  
  public ProgressView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init(paramAttributeSet);
  }
  
  private int dip2px(float paramFloat) {
    return (int)(paramFloat * (Resources.getSystem().getDisplayMetrics()).density + 0.5F);
  }
  
  private void drawDoneMark(int paramInt, Canvas paramCanvas) {
    TimeInterpolator timeInterpolator = this.rotateAnimator.getInterpolator();
    Interpolator interpolator = this.interpolator;
    if (timeInterpolator != interpolator)
      this.rotateAnimator.setInterpolator((TimeInterpolator)interpolator); 
    Runnable runnable = this.tickShowRunnable;
    if (runnable != null) {
      runnable.run();
      this.tickShowRunnable = null;
      if (DialogX.useHaptic)
        if (paramInt != 1) {
          if (paramInt != 2) {
            if (paramInt == 3) {
              performHapticFeedback(3);
              (new Handler(Looper.getMainLooper())).postDelayed(new Runnable() {
                    final ProgressView this$0;
                    
                    public void run() {
                      ProgressView.this.performHapticFeedback(3);
                    }
                  },  (long)((float)TIP_ANIMATOR_DURATION * 0.5F));
            } 
          } else {
            (new Handler(Looper.getMainLooper())).postDelayed(new Runnable() {
                  final ProgressView this$0;
                  
                  public void run() {
                    ProgressView.this.performHapticFeedback(0);
                  }
                },  (long)((float)TIP_ANIMATOR_DURATION * 0.8F));
          } 
        } else {
          performHapticFeedback(3);
        }  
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
    //   0: ldc com/kongzue/dialogx/util/views/ProgressView
    //   2: monitorenter
    //   3: aload_0
    //   4: getfield isInited : Z
    //   7: ifeq -> 14
    //   10: ldc com/kongzue/dialogx/util/views/ProgressView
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
    //   204: new com/kongzue/dialogx/util/views/ProgressView$1
    //   207: astore_2
    //   208: aload_2
    //   209: aload_0
    //   210: invokespecial <init> : (Lcom/kongzue/dialogx/util/views/ProgressView;)V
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
    //   252: astore_1
    //   253: new android/view/animation/LinearInterpolator
    //   256: astore_2
    //   257: aload_2
    //   258: invokespecial <init> : ()V
    //   261: aload_1
    //   262: aload_2
    //   263: invokevirtual setInterpolator : (Landroid/animation/TimeInterpolator;)V
    //   266: aload_0
    //   267: getfield followAnimator : Landroid/animation/ValueAnimator;
    //   270: iconst_m1
    //   271: invokevirtual setRepeatCount : (I)V
    //   274: aload_0
    //   275: getfield followAnimator : Landroid/animation/ValueAnimator;
    //   278: astore_1
    //   279: new com/kongzue/dialogx/util/views/ProgressView$2
    //   282: astore_2
    //   283: aload_2
    //   284: aload_0
    //   285: invokespecial <init> : (Lcom/kongzue/dialogx/util/views/ProgressView;)V
    //   288: aload_1
    //   289: aload_2
    //   290: invokevirtual addUpdateListener : (Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    //   293: aload_0
    //   294: getfield followAnimator : Landroid/animation/ValueAnimator;
    //   297: invokevirtual start : ()V
    //   300: aload_0
    //   301: getfield rotateAnimator : Landroid/animation/ValueAnimator;
    //   304: invokevirtual start : ()V
    //   307: ldc com/kongzue/dialogx/util/views/ProgressView
    //   309: monitorexit
    //   310: return
    //   311: astore_1
    //   312: ldc com/kongzue/dialogx/util/views/ProgressView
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
  
  private void initTipAnimator(int paramInt, Interpolator paramInterpolator) {
    this.interpolator = paramInterpolator;
    this.status = paramInt;
    if (this.successStep == 0) {
      this.waitArticulationAnimationRunnable = new Runnable() {
          final ProgressView this$0;
          
          public void run() {
            ProgressView progressView = ProgressView.this;
            progressView.initTipAnimator(progressView.status, ProgressView.this.interpolator);
          }
        };
      return;
    } 
    ValueAnimator valueAnimator = this.tickAnimator;
    if (valueAnimator != null) {
      valueAnimator.cancel();
      this.tickAnimator = null;
    } 
    this.tickAnimatorValue = 0.0F;
    valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
    this.tickAnimator = valueAnimator;
    valueAnimator.setDuration(TIP_ANIMATOR_DURATION);
    this.tickAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final ProgressView this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            ProgressView.access$502(ProgressView.this, ((Float)param1ValueAnimator.getAnimatedValue()).floatValue());
            ProgressView.this.invalidate();
          }
        });
    this.tickAnimator.start();
  }
  
  private void showErrorTick(Canvas paramCanvas) {
    float f2 = this.mCenterY;
    float f1 = this.mRadius;
    int i = (int)(f2 - f1 * 4.0F / 10.0F);
    int j = (int)(this.mCenterX + f1 * 4.0F / 10.0F);
    f1 = this.tickAnimatorValue;
    if (f1 < 0.5F) {
      float f = i;
      f2 = (j - i);
      i = (int)(f1 * 2.0F * f2 + f);
      this.line1X = i;
      j = (int)(f1 * 2.0F * f2 + f);
      this.line1Y = j;
      paramCanvas.drawLine(f, f, i, j, this.mPaint);
    } else {
      f2 = i;
      float f3 = (j - i);
      this.line1X = (int)(f1 * 2.0F * f3 + f2);
      this.line1Y = (int)(f1 * 2.0F * f3 + f2);
      float f4 = j;
      paramCanvas.drawLine(f2, f2, f4, f4, this.mPaint);
      f1 = this.tickAnimatorValue;
      j = (int)(f4 - (f1 - 0.5F) * 2.0F * f3);
      this.line2X = j;
      i = (int)((f1 - 0.5F) * 2.0F * f3 + f2);
      this.line2Y = i;
      paramCanvas.drawLine(f4, f2, j, i, this.mPaint);
    } 
  }
  
  private void showSuccessTick(Canvas paramCanvas) {
    float f2 = this.mRadius;
    int i = (int)(f2 / 20.0F);
    float f3 = this.mCenterX;
    float f1 = f2 / 10.0F;
    float f4 = i;
    int j = (int)(f3 - f1 - f4);
    int m = (int)(f3 - f2 / 2.0F);
    int k = (int)(this.mCenterY + f4);
    i = (int)(f3 + f2 / 2.0F);
    f1 = m;
    i = (int)((i - m) * this.tickAnimatorValue + f1);
    Path path = new Path();
    path.moveTo(f1, k);
    if (i < j) {
      this.line1X = i;
      j = k + i - m;
      this.line1Y = j;
      path.lineTo(i, j);
    } else {
      this.line1X = j;
      k += j - m;
      this.line1Y = k;
      path.lineTo(j, k);
      this.line2X = i;
      j = this.line1Y - i - this.line1X;
      this.line2Y = j;
      path.lineTo(i, j);
    } 
    paramCanvas.drawPath(path, this.mPaint);
  }
  
  private void showWarningTick(Canvas paramCanvas) {
    int j = (int)this.mCenterX;
    float f2 = this.mCenterY;
    float f1 = this.mRadius;
    int i = (int)(f2 - f1 * 1.0F / 2.0F);
    int k = (int)(1.0F * f1 / 8.0F + f2);
    int m = (int)(f2 + f1 * 3.0F / 7.0F);
    f1 = this.tickAnimatorValue;
    if (f1 < 0.9F) {
      float f = j;
      f2 = i;
      paramCanvas.drawLine(f, f2, f, f2 + (k - i) * f1, this.mPaint);
    } else {
      f1 = j;
      paramCanvas.drawLine(f1, i, f1, k, this.mPaint);
      paramCanvas.drawLine(f1, m, f1, (m + 1), this.mPaint);
    } 
  }
  
  public void error() {
    if (this.status == 4) {
      progress(1.0F);
      this.waitArticulationAnimationRunnable = new Runnable() {
          final ProgressView this$0;
          
          public void run() {
            ProgressView.this.initTipAnimator(3, (Interpolator)new DecelerateInterpolator(2.0F));
          }
        };
      return;
    } 
    initTipAnimator(3, (Interpolator)new DecelerateInterpolator(2.0F));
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
    int i = this.status;
    if (i != 0) {
      if (i != 1 && i != 2 && i != 3) {
        if (i == 4) {
          i = this.successStep;
          if (i != 0) {
            if (i == 1) {
              paramCanvas.drawArc(this.oval, 0.0F, 360.0F, false, this.mPaint);
              drawDoneMark(this.status, paramCanvas);
            } 
          } else {
            paramCanvas.drawArc(this.oval, -90.0F, this.currentRotateDegrees, false, this.mPaint);
            if (this.currentRotateDegrees == 365.0F) {
              this.successStep = 1;
              runnable = this.waitArticulationAnimationRunnable;
              if (runnable != null) {
                runnable.run();
                this.waitArticulationAnimationRunnable = null;
              } 
            } 
          } 
        } 
      } else {
        i = this.successStep;
        if (i != 0) {
          if (i == 1) {
            runnable.drawArc(this.oval, 0.0F, 360.0F, false, this.mPaint);
            drawDoneMark(this.status, (Canvas)runnable);
          } 
        } else {
          float f = this.nowLoadingProgressEndAngle + 5.0F;
          this.nowLoadingProgressEndAngle = f;
          runnable.drawArc(this.oval, this.nowLoadingProgressValue, f, false, this.mPaint);
          if (this.nowLoadingProgressEndAngle - 360.0F >= this.nowLoadingProgressValue) {
            this.successStep = 1;
            runnable = this.waitArticulationAnimationRunnable;
            if (runnable != null) {
              runnable.run();
              this.waitArticulationAnimationRunnable = null;
            } 
          } 
        } 
      } 
    } else {
      float f3 = (float)(this.halfSweepA * Math.sin(Math.toRadians(this.followRotateDegrees))) + this.halfSweepA + this.halfSweepAMinValue / 2.0F;
      float f2 = this.currentRotateDegrees;
      float f1 = f2 - f3;
      this.nowLoadingProgressValue = f1;
      if (f1 < 0.0F)
        this.nowLoadingProgressValue = f1 + 360.0F; 
      this.nowLoadingProgressEndAngle = f3;
      runnable.drawArc(this.oval, f2, -f3, false, this.mPaint);
    } 
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    this.mCenterX = paramInt1 * 1.0F / 2.0F;
    this.mCenterY = paramInt2 * 1.0F / 2.0F;
    this.mRadius = (Math.min(getWidth(), getHeight()) / 2 - this.width / 2);
    float f3 = this.mCenterX;
    float f1 = this.mRadius;
    float f2 = this.mCenterY;
    this.oval = new RectF(f3 - f1, f2 - f1, f3 + f1, f2 + f1);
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
    valueAnimator.setDuration(PROGRESSING_ANIMATOR_DURATION);
    this.rotateAnimator.setInterpolator((TimeInterpolator)new DecelerateInterpolator(2.0F));
    this.rotateAnimator.setRepeatCount(0);
    this.rotateAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final ProgressView this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            ProgressView.access$002(ProgressView.this, ((Float)param1ValueAnimator.getAnimatedValue()).floatValue());
            ProgressView.this.invalidate();
          }
        });
    this.rotateAnimator.start();
    this.status = 4;
  }
  
  public ProgressView setColor(int paramInt) {
    this.color = paramInt;
    Paint paint = this.mPaint;
    if (paint != null)
      paint.setColor(paramInt); 
    return this;
  }
  
  public ProgressView setStrokeWidth(int paramInt) {
    this.width = paramInt;
    Paint paint = this.mPaint;
    if (paint != null)
      paint.setStrokeWidth(paramInt); 
    return this;
  }
  
  public void success() {
    if (this.status == 4) {
      progress(1.0F);
      this.waitArticulationAnimationRunnable = new Runnable() {
          final ProgressView this$0;
          
          public void run() {
            ProgressView.this.initTipAnimator(1, (Interpolator)new AccelerateDecelerateInterpolator());
          }
        };
      return;
    } 
    initTipAnimator(1, (Interpolator)new AccelerateDecelerateInterpolator());
  }
  
  public void warning() {
    if (this.status == 4) {
      progress(1.0F);
      this.waitArticulationAnimationRunnable = new Runnable() {
          final ProgressView this$0;
          
          public void run() {
            ProgressView.this.initTipAnimator(2, (Interpolator)new AccelerateInterpolator(2.0F));
          }
        };
      return;
    } 
    initTipAnimator(2, (Interpolator)new AccelerateInterpolator(2.0F));
  }
  
  public ProgressView whenShowTick(Runnable paramRunnable) {
    this.tickShowRunnable = paramRunnable;
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\views\ProgressView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */