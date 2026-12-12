package com.kongzue.dialogx.util.views;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewOutlineProvider;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import androidx.renderscript.Allocation;
import androidx.renderscript.RenderScript;
import androidx.renderscript.ScriptIntrinsicBlur;
import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.R;
import com.kongzue.dialogx.interfaces.BaseDialog;

public class BlurView extends View {
  public static boolean DEBUGMODE = false;
  
  private static int RENDERING_COUNT = 0;
  
  private static boolean supportRenderScript = false;
  
  Paint cutPaint;
  
  private boolean isInit = false;
  
  private Bitmap mBitmapToBlur;
  
  private Allocation mBlurInput;
  
  private Allocation mBlurOutput;
  
  private float mBlurRadius = 35.0F;
  
  private ScriptIntrinsicBlur mBlurScript;
  
  private Bitmap mBlurredBitmap;
  
  private Canvas mBlurringCanvas;
  
  private Path mBoundPath = null;
  
  private View mDecorView;
  
  private boolean mDifferentRoot;
  
  private boolean mDirty;
  
  private float mDownsampleFactor = 4.0F;
  
  private boolean mIsRendering;
  
  private int mOverlayColor = -1;
  
  private Paint mPaint;
  
  private float mRadius = 0.0F;
  
  private final Rect mRectDst = new Rect();
  
  private RectF mRectF;
  
  private final Rect mRectSrc = new Rect();
  
  private RenderScript mRenderScript;
  
  private Bitmap mRoundBitmap;
  
  private Canvas mTmpCanvas;
  
  Paint overlayPaint;
  
  private final ViewTreeObserver.OnPreDrawListener preDrawListener = new ViewTreeObserver.OnPreDrawListener() {
      final BlurView this$0;
      
      public boolean onPreDraw() {
        int[] arrayOfInt = new int[2];
        Bitmap bitmap = BlurView.this.mBlurredBitmap;
        View view = BlurView.this.mDecorView;
        if (view != null && BlurView.this.isShown() && BlurView.this.prepare()) {
          boolean bool;
          if (BlurView.this.mBlurredBitmap != bitmap) {
            bool = true;
          } else {
            bool = false;
          } 
          view.getLocationOnScreen(arrayOfInt);
          int m = -arrayOfInt[0];
          int k = -arrayOfInt[1];
          BlurView.this.getLocationOnScreen(arrayOfInt);
          int n = arrayOfInt[0];
          int j = arrayOfInt[1];
          BlurView.this.mBitmapToBlur.eraseColor(BlurView.this.mOverlayColor & 0xFFFFFF);
          int i = BlurView.this.mBlurringCanvas.save();
          BlurView.access$602(BlurView.this, true);
          BlurView.access$708();
          try {
            BlurView.this.mBlurringCanvas.scale(BlurView.this.mBitmapToBlur.getWidth() * 1.0F / BlurView.this.getWidth(), BlurView.this.mBitmapToBlur.getHeight() * 1.0F / BlurView.this.getHeight());
            BlurView.this.mBlurringCanvas.translate(-(m + n), -(k + j));
            if (view.getBackground() != null)
              view.getBackground().draw(BlurView.this.mBlurringCanvas); 
            view.draw(BlurView.this.mBlurringCanvas);
          } catch (Exception exception) {
            if (BlurView.isDebug())
              exception.printStackTrace(); 
          } finally {}
          BlurView.access$602(BlurView.this, false);
          BlurView.access$710();
          BlurView.this.mBlurringCanvas.restoreToCount(i);
          view = BlurView.this;
          view.blur(((BlurView)view).mBitmapToBlur, BlurView.this.mBlurredBitmap);
          if (bool || BlurView.this.mDifferentRoot)
            BlurView.this.invalidate(); 
        } 
        return true;
      }
    };
  
  private boolean useBlur = true;
  
  public BlurView(Context paramContext) {
    super(paramContext);
    init(paramContext, (AttributeSet)null);
  }
  
  public BlurView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init(paramContext, paramAttributeSet);
  }
  
  public BlurView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init(paramContext, paramAttributeSet);
  }
  
  private void drawBlurredBitmapCompat(Canvas paramCanvas) {
    if (this.mBlurredBitmap != null) {
      this.mRectDst.right = getWidth();
      this.mRectDst.bottom = getHeight();
      if (getWidth() > 0 && getHeight() > 0) {
        Bitmap bitmap = getRoundedCornerBitmap(resizeImage(this.mBlurredBitmap, getWidth(), getHeight()), this.mRectDst);
        if (bitmap != null) {
          paramCanvas.drawBitmap(bitmap, 0.0F, 0.0F, null);
        } else {
          bitmap = drawOverlyColor(Bitmap.createBitmap(getWidth(), getHeight(), Bitmap.Config.ARGB_8888));
          if (bitmap != null)
            paramCanvas.drawBitmap(bitmap, 0.0F, 0.0F, null); 
        } 
      } 
    } else {
      Bitmap bitmap = drawOverlyColor(Bitmap.createBitmap(getWidth(), getHeight(), Bitmap.Config.ARGB_8888));
      if (bitmap != null)
        paramCanvas.drawBitmap(bitmap, 0.0F, 0.0F, null); 
    } 
  }
  
  private Bitmap drawOverlyColor(Bitmap paramBitmap) {
    if (paramBitmap != null) {
      int i;
      Bitmap bitmap = Bitmap.createBitmap(paramBitmap.getWidth(), paramBitmap.getHeight(), Bitmap.Config.ARGB_8888);
      Canvas canvas = new Canvas(bitmap);
      Rect rect = new Rect();
      rect.set(0, 0, paramBitmap.getWidth(), paramBitmap.getHeight());
      canvas.drawBitmap(paramBitmap, rect, rect, this.overlayPaint);
      if (supportRenderScript && this.useBlur) {
        i = this.mOverlayColor;
      } else {
        i = removeAlphaColor(this.mOverlayColor);
      } 
      canvas.drawColor(i);
      return bitmap;
    } 
    return null;
  }
  
  public static void error(Object paramObject) {
    if (isDebug())
      Log.e(">>>", paramObject.toString()); 
  }
  
  private Bitmap getRoundedCornerBitmap(Bitmap paramBitmap, Rect paramRect) {
    Bitmap bitmap2 = drawOverlyColor(resizeImage(paramBitmap, paramRect.width(), paramRect.height()));
    if (bitmap2 == null)
      return null; 
    Bitmap bitmap1 = Bitmap.createBitmap(bitmap2.getWidth(), bitmap2.getHeight(), Bitmap.Config.ARGB_8888);
    Canvas canvas = new Canvas(bitmap1);
    BitmapShader bitmapShader = new BitmapShader(bitmap2, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
    Paint paint = new Paint();
    paint.setAntiAlias(true);
    paint.setShader((Shader)bitmapShader);
    RectF rectF = new RectF(paramRect);
    float f = this.mRadius;
    canvas.drawRoundRect(rectF, f, f, paint);
    return bitmap1;
  }
  
  private void init(Context paramContext, AttributeSet paramAttributeSet) {
    if (!this.isInit) {
      TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.RealtimeBlurView);
      this.mBlurRadius = typedArray.getDimension(R.styleable.RealtimeBlurView_realtimeBlurRadius, TypedValue.applyDimension(1, 35.0F, paramContext.getResources().getDisplayMetrics()));
      this.mDownsampleFactor = typedArray.getFloat(R.styleable.RealtimeBlurView_realtimeDownsampleFactor, 4.0F);
      this.mOverlayColor = typedArray.getColor(R.styleable.RealtimeBlurView_realtimeOverlayColor, 16777215);
      Paint paint = new Paint();
      this.mPaint = paint;
      paint.setAntiAlias(true);
      this.mRectF = new RectF();
      paint = new Paint();
      this.cutPaint = paint;
      paint.setAntiAlias(true);
      this.cutPaint.setColor(this.mOverlayColor);
      paint = new Paint();
      this.overlayPaint = paint;
      paint.setAntiAlias(true);
      this.mRadius = typedArray.getDimension(R.styleable.RealtimeBlurView_radius, TypedValue.applyDimension(1, 15.0F, paramContext.getResources().getDisplayMetrics()));
      typedArray.recycle();
      this.isInit = true;
      if (!isCompatMode()) {
        setOutlineProvider(new ViewOutlineProvider() {
              final BlurView this$0;
              
              public void getOutline(View param1View, Outline param1Outline) {
                param1Outline.setRoundRect(0, 0, param1View.getWidth(), param1View.getHeight(), BlurView.this.mRadius);
              }
            });
        setClipToOutline(true);
      } 
    } 
  }
  
  private boolean isCompatMode() {
    return false;
  }
  
  static boolean isDebug() {
    boolean bool;
    if (DEBUGMODE && DialogX.DEBUGMODE) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static void log(Object paramObject) {
    if (isDebug())
      Log.i(">>>", paramObject.toString()); 
  }
  
  private void releaseBitmap() {
    Allocation allocation = this.mBlurInput;
    if (allocation != null) {
      allocation.destroy();
      this.mBlurInput = null;
    } 
    allocation = this.mBlurOutput;
    if (allocation != null) {
      allocation.destroy();
      this.mBlurOutput = null;
    } 
    Bitmap bitmap = this.mBitmapToBlur;
    if (bitmap != null) {
      bitmap.recycle();
      this.mBitmapToBlur = null;
    } 
    bitmap = this.mBlurredBitmap;
    if (bitmap != null) {
      bitmap.recycle();
      this.mBlurredBitmap = null;
    } 
  }
  
  private void releaseScript() {
    RenderScript renderScript = this.mRenderScript;
    if (renderScript != null) {
      renderScript.destroy();
      this.mRenderScript = null;
    } 
    ScriptIntrinsicBlur scriptIntrinsicBlur = this.mBlurScript;
    if (scriptIntrinsicBlur != null) {
      scriptIntrinsicBlur.destroy();
      this.mBlurScript = null;
    } 
  }
  
  private static int removeAlphaColor(int paramInt) {
    return Color.argb(255, Color.red(paramInt), Color.green(paramInt), Color.blue(paramInt));
  }
  
  private static int replaceAlphaColor(int paramInt1, int paramInt2) {
    return Color.argb(paramInt2, Color.red(paramInt1), Color.green(paramInt1), Color.blue(paramInt1));
  }
  
  private Bitmap resizeImage(Bitmap paramBitmap, int paramInt1, int paramInt2) {
    if (paramBitmap != null) {
      int i = paramBitmap.getWidth();
      int j = paramBitmap.getHeight();
      float f2 = paramInt1 / i;
      float f1 = paramInt2 / j;
      Matrix matrix = new Matrix();
      matrix.postScale(f2, f1);
      return Bitmap.createBitmap(paramBitmap, 0, 0, i, j, matrix, true);
    } 
    return null;
  }
  
  protected void blur(Bitmap paramBitmap1, Bitmap paramBitmap2) {
    this.mBlurInput.copyFrom(paramBitmap1);
    this.mBlurScript.setInput(this.mBlurInput);
    this.mBlurScript.forEach(this.mBlurOutput);
    this.mBlurOutput.copyTo(paramBitmap2);
  }
  
  public void draw(Canvas paramCanvas) {
    if (!this.useBlur || !supportRenderScript) {
      int i;
      this.mRectF.right = getWidth();
      this.mRectF.bottom = getHeight();
      Paint paint = this.overlayPaint;
      if (supportRenderScript && this.useBlur) {
        i = this.mOverlayColor;
      } else {
        i = removeAlphaColor(this.mOverlayColor);
      } 
      paint.setColor(i);
      RectF rectF = this.mRectF;
      float f = this.mRadius;
      paramCanvas.drawRoundRect(rectF, f, f, this.overlayPaint);
      return;
    } 
    if (!this.mIsRendering && RENDERING_COUNT <= 0)
      super.draw(paramCanvas); 
  }
  
  protected void drawBlurredBitmap(Canvas paramCanvas, Bitmap paramBitmap) {
    if (paramBitmap != null) {
      int i;
      this.mRectSrc.right = paramBitmap.getWidth();
      this.mRectSrc.bottom = paramBitmap.getHeight();
      this.mRectDst.right = getWidth();
      this.mRectDst.bottom = getHeight();
      paramCanvas.drawBitmap(paramBitmap, this.mRectSrc, this.mRectDst, null);
      if (supportRenderScript && this.useBlur) {
        i = this.mOverlayColor;
      } else {
        i = removeAlphaColor(this.mOverlayColor);
      } 
      paramCanvas.drawColor(i);
    } else {
      paramBitmap = drawOverlyColor(Bitmap.createBitmap(getWidth(), getHeight(), Bitmap.Config.ARGB_8888));
      if (paramBitmap != null)
        paramCanvas.drawBitmap(paramBitmap, 0.0F, 0.0F, null); 
    } 
  }
  
  public boolean isUseBlur() {
    return this.useBlur;
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    FrameLayout frameLayout = BaseDialog.getRootFrameLayout();
    boolean bool = true;
    if (frameLayout != null && BaseDialog.getRootFrameLayout().getChildCount() >= 1)
      this.mDecorView = BaseDialog.getRootFrameLayout().getChildAt(0); 
    if (this.mDecorView != null) {
      log("mDecorView is ok.");
      this.mDecorView.getViewTreeObserver().addOnPreDrawListener(this.preDrawListener);
      if (this.mDecorView.getRootView() == getRootView())
        bool = false; 
      this.mDifferentRoot = bool;
      if (bool)
        this.mDecorView.postInvalidate(); 
    } else {
      log("mDecorView is NULL.");
      this.mDifferentRoot = false;
    } 
  }
  
  protected void onDetachedFromWindow() {
    View view = this.mDecorView;
    if (view != null)
      view.getViewTreeObserver().removeOnPreDrawListener(this.preDrawListener); 
    release();
    super.onDetachedFromWindow();
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    if (isCompatMode()) {
      drawBlurredBitmapCompat(paramCanvas);
    } else {
      drawBlurredBitmap(paramCanvas, this.mBlurredBitmap);
    } 
  }
  
  protected boolean prepare() {
    // Byte code:
    //   0: aload_0
    //   1: getfield mBlurRadius : F
    //   4: fconst_0
    //   5: fcmpl
    //   6: ifne -> 15
    //   9: aload_0
    //   10: invokevirtual release : ()V
    //   13: iconst_0
    //   14: ireturn
    //   15: aload_0
    //   16: getfield mDownsampleFactor : F
    //   19: fstore_3
    //   20: aload_0
    //   21: getfield mDirty : Z
    //   24: ifne -> 37
    //   27: fload_3
    //   28: fstore #4
    //   30: aload_0
    //   31: getfield mRenderScript : Landroidx/renderscript/RenderScript;
    //   34: ifnonnull -> 175
    //   37: fload_3
    //   38: fstore #4
    //   40: getstatic com/kongzue/dialogx/util/views/BlurView.supportRenderScript : Z
    //   43: ifeq -> 175
    //   46: fload_3
    //   47: fstore #4
    //   49: aload_0
    //   50: getfield useBlur : Z
    //   53: ifeq -> 175
    //   56: aload_0
    //   57: getfield mRenderScript : Landroidx/renderscript/RenderScript;
    //   60: ifnonnull -> 112
    //   63: aload_0
    //   64: invokevirtual getContext : ()Landroid/content/Context;
    //   67: invokestatic create : (Landroid/content/Context;)Landroidx/renderscript/RenderScript;
    //   70: astore #7
    //   72: aload_0
    //   73: aload #7
    //   75: putfield mRenderScript : Landroidx/renderscript/RenderScript;
    //   78: aload_0
    //   79: aload #7
    //   81: aload #7
    //   83: invokestatic U8_4 : (Landroidx/renderscript/RenderScript;)Landroidx/renderscript/Element;
    //   86: invokestatic create : (Landroidx/renderscript/RenderScript;Landroidx/renderscript/Element;)Landroidx/renderscript/ScriptIntrinsicBlur;
    //   89: putfield mBlurScript : Landroidx/renderscript/ScriptIntrinsicBlur;
    //   92: goto -> 112
    //   95: astore #7
    //   97: iconst_0
    //   98: putstatic com/kongzue/dialogx/util/views/BlurView.supportRenderScript : Z
    //   101: invokestatic isDebug : ()Z
    //   104: ifeq -> 112
    //   107: aload #7
    //   109: invokevirtual printStackTrace : ()V
    //   112: aload_0
    //   113: iconst_0
    //   114: putfield mDirty : Z
    //   117: aload_0
    //   118: getfield mBlurRadius : F
    //   121: fload_3
    //   122: fdiv
    //   123: fstore #4
    //   125: fload_3
    //   126: fstore_1
    //   127: fload #4
    //   129: fstore_2
    //   130: fload #4
    //   132: ldc_w 25.0
    //   135: fcmpl
    //   136: ifle -> 152
    //   139: fload_3
    //   140: fload #4
    //   142: fmul
    //   143: ldc_w 25.0
    //   146: fdiv
    //   147: fstore_1
    //   148: ldc_w 25.0
    //   151: fstore_2
    //   152: aload_0
    //   153: getfield mBlurScript : Landroidx/renderscript/ScriptIntrinsicBlur;
    //   156: astore #7
    //   158: fload_1
    //   159: fstore #4
    //   161: aload #7
    //   163: ifnull -> 175
    //   166: aload #7
    //   168: fload_2
    //   169: invokevirtual setRadius : (F)V
    //   172: fload_1
    //   173: fstore #4
    //   175: aload_0
    //   176: invokevirtual getWidth : ()I
    //   179: istore #6
    //   181: aload_0
    //   182: invokevirtual getHeight : ()I
    //   185: istore #5
    //   187: iconst_1
    //   188: iload #6
    //   190: i2f
    //   191: fload #4
    //   193: fdiv
    //   194: f2i
    //   195: invokestatic max : (II)I
    //   198: istore #6
    //   200: iconst_1
    //   201: iload #5
    //   203: i2f
    //   204: fload #4
    //   206: fdiv
    //   207: f2i
    //   208: invokestatic max : (II)I
    //   211: istore #5
    //   213: aload_0
    //   214: getfield mBlurringCanvas : Landroid/graphics/Canvas;
    //   217: ifnull -> 253
    //   220: aload_0
    //   221: getfield mBlurredBitmap : Landroid/graphics/Bitmap;
    //   224: astore #7
    //   226: aload #7
    //   228: ifnull -> 253
    //   231: aload #7
    //   233: invokevirtual getWidth : ()I
    //   236: iload #6
    //   238: if_icmpne -> 253
    //   241: aload_0
    //   242: getfield mBlurredBitmap : Landroid/graphics/Bitmap;
    //   245: invokevirtual getHeight : ()I
    //   248: iload #5
    //   250: if_icmpeq -> 390
    //   253: aload_0
    //   254: invokespecial releaseBitmap : ()V
    //   257: iload #6
    //   259: iload #5
    //   261: getstatic android/graphics/Bitmap$Config.ARGB_8888 : Landroid/graphics/Bitmap$Config;
    //   264: invokestatic createBitmap : (IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    //   267: astore #7
    //   269: aload_0
    //   270: aload #7
    //   272: putfield mBitmapToBlur : Landroid/graphics/Bitmap;
    //   275: aload #7
    //   277: ifnonnull -> 286
    //   280: aload_0
    //   281: invokespecial releaseBitmap : ()V
    //   284: iconst_0
    //   285: ireturn
    //   286: new android/graphics/Canvas
    //   289: astore #7
    //   291: aload #7
    //   293: aload_0
    //   294: getfield mBitmapToBlur : Landroid/graphics/Bitmap;
    //   297: invokespecial <init> : (Landroid/graphics/Bitmap;)V
    //   300: aload_0
    //   301: aload #7
    //   303: putfield mBlurringCanvas : Landroid/graphics/Canvas;
    //   306: getstatic com/kongzue/dialogx/util/views/BlurView.supportRenderScript : Z
    //   309: ifeq -> 392
    //   312: aload_0
    //   313: getfield useBlur : Z
    //   316: ifne -> 322
    //   319: goto -> 392
    //   322: aload_0
    //   323: getfield mRenderScript : Landroidx/renderscript/RenderScript;
    //   326: aload_0
    //   327: getfield mBitmapToBlur : Landroid/graphics/Bitmap;
    //   330: getstatic androidx/renderscript/Allocation$MipmapControl.MIPMAP_NONE : Landroidx/renderscript/Allocation$MipmapControl;
    //   333: iconst_1
    //   334: invokestatic createFromBitmap : (Landroidx/renderscript/RenderScript;Landroid/graphics/Bitmap;Landroidx/renderscript/Allocation$MipmapControl;I)Landroidx/renderscript/Allocation;
    //   337: astore #7
    //   339: aload_0
    //   340: aload #7
    //   342: putfield mBlurInput : Landroidx/renderscript/Allocation;
    //   345: aload_0
    //   346: aload_0
    //   347: getfield mRenderScript : Landroidx/renderscript/RenderScript;
    //   350: aload #7
    //   352: invokevirtual getType : ()Landroidx/renderscript/Type;
    //   355: invokestatic createTyped : (Landroidx/renderscript/RenderScript;Landroidx/renderscript/Type;)Landroidx/renderscript/Allocation;
    //   358: putfield mBlurOutput : Landroidx/renderscript/Allocation;
    //   361: iload #6
    //   363: iload #5
    //   365: getstatic android/graphics/Bitmap$Config.ARGB_8888 : Landroid/graphics/Bitmap$Config;
    //   368: invokestatic createBitmap : (IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    //   371: astore #7
    //   373: aload_0
    //   374: aload #7
    //   376: putfield mBlurredBitmap : Landroid/graphics/Bitmap;
    //   379: aload #7
    //   381: ifnonnull -> 390
    //   384: aload_0
    //   385: invokespecial releaseBitmap : ()V
    //   388: iconst_0
    //   389: ireturn
    //   390: iconst_1
    //   391: ireturn
    //   392: aload_0
    //   393: invokespecial releaseBitmap : ()V
    //   396: iconst_0
    //   397: ireturn
    //   398: astore #7
    //   400: invokestatic isDebug : ()Z
    //   403: ifeq -> 411
    //   406: aload #7
    //   408: invokevirtual printStackTrace : ()V
    //   411: aload_0
    //   412: invokespecial releaseBitmap : ()V
    //   415: iconst_0
    //   416: ireturn
    //   417: astore #7
    //   419: aload_0
    //   420: invokespecial releaseBitmap : ()V
    //   423: iconst_0
    //   424: ireturn
    // Exception table:
    //   from	to	target	type
    //   63	92	95	java/lang/Exception
    //   257	275	398	java/lang/Exception
    //   257	275	417	finally
    //   286	319	398	java/lang/Exception
    //   286	319	417	finally
    //   322	379	398	java/lang/Exception
    //   322	379	417	finally
    //   400	411	417	finally
  }
  
  protected void release() {
    releaseBitmap();
    releaseScript();
  }
  
  public void setBlurRadius(float paramFloat) {
    if (this.mBlurRadius != paramFloat) {
      this.mBlurRadius = paramFloat;
      this.mDirty = true;
      invalidate();
    } 
  }
  
  public void setDownsampleFactor(float paramFloat) {
    if (paramFloat > 0.0F) {
      if (this.mDownsampleFactor != paramFloat) {
        this.mDownsampleFactor = paramFloat;
        this.mDirty = true;
        releaseBitmap();
        invalidate();
      } 
      return;
    } 
    throw new IllegalArgumentException("Downsample factor must be greater than 0.");
  }
  
  public void setOverlayColor(int paramInt) {
    if (this.mOverlayColor != paramInt) {
      this.mOverlayColor = paramInt;
      invalidate();
    } 
  }
  
  public void setRadiusPx(float paramFloat) {
    if (this.mRadius != paramFloat) {
      this.mRadius = paramFloat;
      this.mDirty = true;
      invalidate();
    } 
  }
  
  public BlurView setUseBlur(boolean paramBoolean) {
    this.useBlur = paramBoolean;
    invalidate();
    return this;
  }
  
  static {
    (new Thread() {
        public void run() {
          try {
            BlurView.class.getClassLoader().loadClass(RenderScript.class.getCanonicalName());
            BlurView.access$902(true);
          } finally {
            Exception exception = null;
            if (BlurView.isDebug())
              exception.printStackTrace(); 
          } 
        }
      }).start();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\views\BlurView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */