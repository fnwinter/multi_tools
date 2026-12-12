package com.king.view.viewfinderview;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.Iterator;
import java.util.List;

public class ViewfinderView extends View {
  private static final float DEFAULT_RANGE_RATIO = 1.2F;
  
  private static final float MAX_ZOOM_RATIO = 1.2F;
  
  private static final int POINT_ANIMATION_INTERVAL = 3000;
  
  private float currentZoomRatio = 1.0F;
  
  private RectF frame;
  
  private Bitmap frameBitmap;
  
  private int frameColor;
  
  private int frameCornerColor;
  
  private float frameCornerRadius;
  
  private float frameCornerSize;
  
  private float frameCornerStrokeWidth;
  
  private FrameGravity frameGravity;
  
  private int frameHeight;
  
  private float frameLineStrokeWidth;
  
  private float framePaddingBottom;
  
  private float framePaddingLeft;
  
  private float framePaddingRight;
  
  private float framePaddingTop;
  
  private float frameRatio;
  
  private int frameWidth;
  
  private boolean fullRefresh;
  
  private GestureDetector gestureDetector;
  
  private boolean isPointAnimation = true;
  
  private boolean isShowPoints = false;
  
  private String labelText;
  
  private int labelTextColor;
  
  private TextLocation labelTextLocation;
  
  private float labelTextPadding;
  
  private float labelTextSize;
  
  private int labelTextWidth;
  
  private int laserAnimationInterval;
  
  private Bitmap laserBitmap;
  
  private float laserBitmapRatio;
  
  private float laserBitmapWidth;
  
  private int laserColor;
  
  private int laserGridColumn;
  
  private float laserGridHeight;
  
  private float laserGridStrokeWidth;
  
  private float laserLineHeight;
  
  private float laserMovementSpeed;
  
  private LaserStyle laserStyle;
  
  private float lastZoomRatio;
  
  private int maskColor;
  
  private int minDimension;
  
  private OnItemClickListener onItemClickListener;
  
  private Paint paint;
  
  private int pointAnimationInterval;
  
  private Bitmap pointBitmap;
  
  private int pointColor;
  
  private List<Point> pointList;
  
  private float pointRadius;
  
  private float pointRangeRadius;
  
  private int pointStrokeColor;
  
  private float pointStrokeRadius;
  
  private float pointStrokeRatio;
  
  private float scannerEnd;
  
  private float scannerStart;
  
  private TextPaint textPaint;
  
  private int viewfinderStyle = 0;
  
  private int zoomCount;
  
  private float zoomSpeed = 0.02F;
  
  public ViewfinderView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public ViewfinderView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public ViewfinderView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init(paramContext, paramAttributeSet);
  }
  
  private void calcPointZoomAnimation() {
    long l;
    float f = this.currentZoomRatio;
    if (f <= 1.0F) {
      this.lastZoomRatio = f;
      this.currentZoomRatio = f + this.zoomSpeed;
      int i = this.zoomCount;
      if (i < 2) {
        this.zoomCount = i + 1;
      } else {
        this.zoomCount = 0;
      } 
    } else if (f >= 1.2F) {
      this.lastZoomRatio = f;
      this.currentZoomRatio = f - this.zoomSpeed;
    } else if (this.lastZoomRatio > f) {
      this.lastZoomRatio = f;
      this.currentZoomRatio = f - this.zoomSpeed;
    } else {
      this.lastZoomRatio = f;
      this.currentZoomRatio = f + this.zoomSpeed;
    } 
    if (this.zoomCount == 0 && this.lastZoomRatio == 1.0F) {
      l = this.pointAnimationInterval;
    } else {
      l = this.laserAnimationInterval * 2L;
    } 
    postInvalidateDelayed(l);
  }
  
  private boolean checkSingleTap(float paramFloat1, float paramFloat2) {
    if (this.pointList != null)
      for (byte b = 0; b < this.pointList.size(); b++) {
        Point point = this.pointList.get(b);
        if (getDistance(paramFloat1, paramFloat2, point.x, point.y) <= this.pointRangeRadius) {
          OnItemClickListener onItemClickListener = this.onItemClickListener;
          if (onItemClickListener != null)
            onItemClickListener.onItemClick(b); 
          return true;
        } 
      }  
    return false;
  }
  
  private void drawExterior(Canvas paramCanvas, RectF paramRectF, int paramInt1, int paramInt2) {
    int i = this.maskColor;
    if (i == 0)
      return; 
    this.paint.setColor(i);
    this.paint.setStyle(Paint.Style.FILL);
    Path path2 = new Path();
    path2.addRect(0.0F, 0.0F, paramInt1, paramInt2, Path.Direction.CW);
    Path path1 = new Path();
    float f = this.frameCornerRadius;
    path1.addRoundRect(paramRectF, f, f, Path.Direction.CW);
    path2.op(path1, Path.Op.DIFFERENCE);
    paramCanvas.drawPath(path2, this.paint);
  }
  
  private void drawFrame(Canvas paramCanvas, RectF paramRectF) {
    this.paint.setColor(this.frameColor);
    this.paint.setStyle(Paint.Style.STROKE);
    Bitmap bitmap = this.frameBitmap;
    if (bitmap != null) {
      paramCanvas.drawBitmap(bitmap, null, paramRectF, this.paint);
    } else {
      this.paint.setStrokeWidth(this.frameLineStrokeWidth);
      float f = this.frameCornerRadius;
      paramCanvas.drawRoundRect(paramRectF, f, f, this.paint);
      drawFrameCorner(paramCanvas, paramRectF);
    } 
  }
  
  private void drawFrameCorner(Canvas paramCanvas, RectF paramRectF) {
    this.paint.setColor(this.frameCornerColor);
    this.paint.setStyle(Paint.Style.STROKE);
    this.paint.setStrokeWidth(this.frameCornerStrokeWidth);
    float f1 = (this.frameCornerStrokeWidth - this.frameLineStrokeWidth) / 2.0F;
    paramRectF = new RectF(paramRectF.left + f1, paramRectF.top + f1, paramRectF.right - f1, paramRectF.bottom - f1);
    float f2 = this.frameCornerRadius;
    if (f2 > 0.0F) {
      f2 *= 2.0F;
      paramCanvas.drawArc(new RectF(paramRectF.left, paramRectF.top, paramRectF.left + f2, paramRectF.top + f2), 180.0F, 90.0F, false, this.paint);
      paramCanvas.drawArc(new RectF(paramRectF.right - f2, paramRectF.top, paramRectF.right, paramRectF.top + f2), 270.0F, 90.0F, false, this.paint);
      paramCanvas.drawArc(new RectF(paramRectF.right - f2, paramRectF.bottom - f2, paramRectF.right, paramRectF.bottom), 0.0F, 90.0F, false, this.paint);
      paramCanvas.drawArc(new RectF(paramRectF.left, paramRectF.bottom - f2, paramRectF.left + f2, paramRectF.bottom), 90.0F, 90.0F, false, this.paint);
    } 
    if (this.frameCornerSize - this.frameCornerRadius > 0.0F) {
      paramCanvas.drawLine(paramRectF.left - f1 + this.frameCornerRadius, paramRectF.top, paramRectF.left + this.frameCornerSize, paramRectF.top, this.paint);
      paramCanvas.drawLine(paramRectF.left, paramRectF.top - f1 + this.frameCornerRadius, paramRectF.left, paramRectF.top + this.frameCornerSize, this.paint);
      paramCanvas.drawLine(paramRectF.right - this.frameCornerSize, paramRectF.top, paramRectF.right + f1 - this.frameCornerRadius, paramRectF.top, this.paint);
      paramCanvas.drawLine(paramRectF.right, paramRectF.top - f1 + this.frameCornerRadius, paramRectF.right, paramRectF.top + this.frameCornerSize, this.paint);
      paramCanvas.drawLine(paramRectF.right + f1 - this.frameCornerRadius, paramRectF.bottom, paramRectF.right - this.frameCornerSize, paramRectF.bottom, this.paint);
      paramCanvas.drawLine(paramRectF.right, paramRectF.bottom + f1 - this.frameCornerRadius, paramRectF.right, paramRectF.bottom - this.frameCornerSize, this.paint);
      paramCanvas.drawLine(paramRectF.left + this.frameCornerSize, paramRectF.bottom, paramRectF.left - f1 + this.frameCornerRadius, paramRectF.bottom, this.paint);
      paramCanvas.drawLine(paramRectF.left, paramRectF.bottom + f1 - this.frameCornerRadius, paramRectF.left, paramRectF.bottom - this.frameCornerSize, this.paint);
    } 
  }
  
  private void drawGridScanner(Canvas paramCanvas, RectF paramRectF) {
    // Byte code:
    //   0: aload_0
    //   1: getfield paint : Landroid/graphics/Paint;
    //   4: aload_0
    //   5: getfield laserGridStrokeWidth : F
    //   8: invokevirtual setStrokeWidth : (F)V
    //   11: aload_0
    //   12: getfield paint : Landroid/graphics/Paint;
    //   15: getstatic android/graphics/Paint$Style.STROKE : Landroid/graphics/Paint$Style;
    //   18: invokevirtual setStyle : (Landroid/graphics/Paint$Style;)V
    //   21: aload_0
    //   22: getfield laserGridHeight : F
    //   25: fconst_0
    //   26: fcmpl
    //   27: ifle -> 68
    //   30: aload_0
    //   31: getfield scannerStart : F
    //   34: fstore_3
    //   35: aload_2
    //   36: getfield top : F
    //   39: fstore #5
    //   41: aload_0
    //   42: getfield laserGridHeight : F
    //   45: fstore #4
    //   47: fload_3
    //   48: fload #5
    //   50: fsub
    //   51: fload #4
    //   53: fcmpl
    //   54: ifle -> 68
    //   57: aload_0
    //   58: getfield scannerStart : F
    //   61: fload #4
    //   63: fsub
    //   64: fstore_3
    //   65: goto -> 73
    //   68: aload_2
    //   69: getfield top : F
    //   72: fstore_3
    //   73: aload_2
    //   74: invokevirtual centerX : ()F
    //   77: fstore #4
    //   79: aload_2
    //   80: invokevirtual centerX : ()F
    //   83: fstore #5
    //   85: aload_0
    //   86: getfield scannerStart : F
    //   89: fstore #6
    //   91: aload_0
    //   92: getfield laserColor : I
    //   95: invokestatic shadeColor : (I)I
    //   98: istore #7
    //   100: aload_0
    //   101: getfield laserColor : I
    //   104: istore #8
    //   106: getstatic android/graphics/Shader$TileMode.CLAMP : Landroid/graphics/Shader$TileMode;
    //   109: astore #9
    //   111: new android/graphics/LinearGradient
    //   114: dup
    //   115: fload #4
    //   117: fload_3
    //   118: fload #5
    //   120: fload #6
    //   122: iconst_2
    //   123: newarray int
    //   125: dup
    //   126: iconst_0
    //   127: iload #7
    //   129: iastore
    //   130: dup
    //   131: iconst_1
    //   132: iload #8
    //   134: iastore
    //   135: aconst_null
    //   136: aload #9
    //   138: invokespecial <init> : (FFFF[I[FLandroid/graphics/Shader$TileMode;)V
    //   141: astore #9
    //   143: aload_0
    //   144: getfield paint : Landroid/graphics/Paint;
    //   147: aload #9
    //   149: invokevirtual setShader : (Landroid/graphics/Shader;)Landroid/graphics/Shader;
    //   152: pop
    //   153: aload_2
    //   154: invokevirtual width : ()F
    //   157: aload_0
    //   158: getfield laserGridColumn : I
    //   161: i2f
    //   162: fdiv
    //   163: fstore #4
    //   165: new android/graphics/Path
    //   168: dup
    //   169: invokespecial <init> : ()V
    //   172: astore #9
    //   174: iconst_1
    //   175: istore #7
    //   177: iload #7
    //   179: aload_0
    //   180: getfield laserGridColumn : I
    //   183: if_icmpge -> 224
    //   186: aload_2
    //   187: getfield left : F
    //   190: iload #7
    //   192: i2f
    //   193: fload #4
    //   195: fmul
    //   196: fadd
    //   197: fstore #5
    //   199: aload #9
    //   201: fload #5
    //   203: fload_3
    //   204: invokevirtual moveTo : (FF)V
    //   207: aload #9
    //   209: fload #5
    //   211: aload_0
    //   212: getfield scannerStart : F
    //   215: invokevirtual lineTo : (FF)V
    //   218: iinc #7, 1
    //   221: goto -> 177
    //   224: aload_0
    //   225: getfield scannerStart : F
    //   228: fload_3
    //   229: fsub
    //   230: fload #4
    //   232: fdiv
    //   233: f2d
    //   234: invokestatic ceil : (D)D
    //   237: d2i
    //   238: istore #8
    //   240: aload_0
    //   241: getfield frameLineStrokeWidth : F
    //   244: fconst_2
    //   245: fdiv
    //   246: fstore_3
    //   247: iconst_0
    //   248: istore #7
    //   250: iload #7
    //   252: iload #8
    //   254: if_icmpgt -> 302
    //   257: aload_0
    //   258: getfield scannerStart : F
    //   261: iload #7
    //   263: i2f
    //   264: fload #4
    //   266: fmul
    //   267: fsub
    //   268: fstore #5
    //   270: aload #9
    //   272: aload_2
    //   273: getfield left : F
    //   276: fload_3
    //   277: fadd
    //   278: fload #5
    //   280: invokevirtual moveTo : (FF)V
    //   283: aload #9
    //   285: aload_2
    //   286: getfield right : F
    //   289: fload_3
    //   290: fsub
    //   291: fload #5
    //   293: invokevirtual lineTo : (FF)V
    //   296: iinc #7, 1
    //   299: goto -> 250
    //   302: aload_1
    //   303: aload #9
    //   305: aload_0
    //   306: getfield paint : Landroid/graphics/Paint;
    //   309: invokevirtual drawPath : (Landroid/graphics/Path;Landroid/graphics/Paint;)V
    //   312: return
  }
  
  private void drawImageScanner(Canvas paramCanvas, RectF paramRectF) {
    Bitmap bitmap = this.laserBitmap;
    if (bitmap != null) {
      paramCanvas.drawBitmap(bitmap, (getWidth() - this.laserBitmap.getWidth()) / 2.0F, this.scannerStart, this.paint);
    } else {
      drawLineScanner(paramCanvas, paramRectF);
    } 
  }
  
  private void drawLaserScanner(Canvas paramCanvas, RectF paramRectF) {
    if (this.laserStyle == null)
      return; 
    this.paint.setStyle(Paint.Style.FILL);
    this.paint.setColor(this.laserColor);
    int i = null.$SwitchMap$com$king$view$viewfinderview$ViewfinderView$LaserStyle[this.laserStyle.ordinal()];
    if (i != 1) {
      if (i != 2) {
        if (i == 3)
          drawImageScanner(paramCanvas, paramRectF); 
      } else {
        drawGridScanner(paramCanvas, paramRectF);
      } 
    } else {
      drawLineScanner(paramCanvas, paramRectF);
    } 
    float f = this.scannerStart;
    if (f < this.scannerEnd) {
      this.scannerStart = f + this.laserMovementSpeed;
    } else {
      this.scannerStart = paramRectF.top;
    } 
    this.paint.setShader(null);
  }
  
  private void drawLineScanner(Canvas paramCanvas, RectF paramRectF) {
    float f1 = paramRectF.centerX();
    float f4 = this.scannerStart;
    float f3 = paramRectF.centerX();
    float f5 = this.scannerStart;
    float f2 = this.laserLineHeight;
    int i = shadeColor(this.laserColor);
    int j = this.laserColor;
    Shader.TileMode tileMode = Shader.TileMode.CLAMP;
    LinearGradient linearGradient = new LinearGradient(f1, f4, f3, f2 + f5, new int[] { i, j }, null, tileMode);
    this.paint.setShader((Shader)linearGradient);
    paramCanvas.drawOval(new RectF(paramRectF.left + this.frameCornerSize, this.scannerStart, paramRectF.right - this.frameCornerSize, this.scannerStart + this.laserLineHeight), this.paint);
  }
  
  private void drawMask(Canvas paramCanvas, int paramInt1, int paramInt2) {
    if (this.maskColor != 0) {
      this.paint.setStyle(Paint.Style.FILL);
      this.paint.setColor(this.maskColor);
      paramCanvas.drawRect(0.0F, 0.0F, paramInt1, paramInt2, this.paint);
    } 
  }
  
  private void drawResultPoint(Canvas paramCanvas, Point paramPoint, float paramFloat) {
    Rect rect;
    if (this.pointBitmap != null) {
      float f4 = paramPoint.x;
      float f3 = this.pointBitmap.getWidth() / 2.0F;
      float f1 = paramPoint.y;
      float f2 = this.pointBitmap.getHeight() / 2.0F;
      if (this.isPointAnimation) {
        int j = Math.round(this.pointBitmap.getWidth() * paramFloat);
        int k = Math.round(this.pointBitmap.getHeight() * paramFloat);
        int i = paramPoint.x - Math.round(j / 2.0F);
        int m = paramPoint.y - Math.round(k / 2.0F);
        rect = new Rect(i, m, j + i, k + m);
        paramCanvas.drawBitmap(this.pointBitmap, null, rect, this.paint);
      } else {
        paramCanvas.drawBitmap(this.pointBitmap, f4 - f3, f1 - f2, this.paint);
      } 
    } else {
      this.paint.setColor(this.pointStrokeColor);
      paramCanvas.drawCircle(((Point)rect).x, ((Point)rect).y, this.pointStrokeRadius * paramFloat, this.paint);
      this.paint.setColor(this.pointColor);
      paramCanvas.drawCircle(((Point)rect).x, ((Point)rect).y, this.pointRadius * paramFloat, this.paint);
    } 
  }
  
  private void drawResultPoints(Canvas paramCanvas, List<Point> paramList) {
    this.paint.setColor(-1);
    this.paint.setStyle(Paint.Style.FILL);
    if (paramList != null) {
      Iterator<Point> iterator = paramList.iterator();
      while (iterator.hasNext())
        drawResultPoint(paramCanvas, iterator.next(), this.currentZoomRatio); 
    } 
  }
  
  private void drawTextInfo(Canvas paramCanvas, RectF paramRectF) {
    if (!TextUtils.isEmpty(this.labelText)) {
      this.textPaint.setColor(this.labelTextColor);
      this.textPaint.setTextSize(this.labelTextSize);
      this.textPaint.setTextAlign(Paint.Align.CENTER);
      StaticLayout staticLayout = new StaticLayout(this.labelText, this.textPaint, this.labelTextWidth, Layout.Alignment.ALIGN_NORMAL, 1.2F, 0.0F, true);
      int i = paramCanvas.save();
      try {
        if (this.labelTextLocation == TextLocation.BOTTOM) {
          paramCanvas.translate(paramRectF.centerX(), paramRectF.bottom + this.labelTextPadding);
        } else {
          paramCanvas.translate(paramRectF.centerX(), paramRectF.top - this.labelTextPadding - staticLayout.getHeight());
        } 
        staticLayout.draw(paramCanvas);
      } finally {
        paramCanvas.restoreToCount(i);
      } 
    } 
  }
  
  private Bitmap getBitmapFormDrawable(Drawable paramDrawable) {
    Bitmap.Config config;
    int j = paramDrawable.getIntrinsicWidth();
    int i = paramDrawable.getIntrinsicHeight();
    if (paramDrawable.getOpacity() != -1) {
      config = Bitmap.Config.ARGB_8888;
    } else {
      config = Bitmap.Config.RGB_565;
    } 
    Bitmap bitmap = Bitmap.createBitmap(j, i, config);
    Canvas canvas = new Canvas(bitmap);
    paramDrawable.setBounds(0, 0, bitmap.getWidth(), bitmap.getHeight());
    paramDrawable.draw(canvas);
    return bitmap;
  }
  
  private int getColor(Context paramContext, int paramInt) {
    return paramContext.getColor(paramInt);
  }
  
  private float getDistance(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    return (float)Math.sqrt(Math.pow((paramFloat1 - paramFloat3), 2.0D) + Math.pow((paramFloat2 - paramFloat4), 2.0D));
  }
  
  private void init(Context paramContext, AttributeSet paramAttributeSet) {
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.ViewfinderView);
    DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
    this.viewfinderStyle = typedArray.getInt(R.styleable.ViewfinderView_vvViewfinderStyle, 0);
    this.maskColor = typedArray.getColor(R.styleable.ViewfinderView_vvMaskColor, getColor(paramContext, R.color.viewfinder_mask));
    this.frameColor = typedArray.getColor(R.styleable.ViewfinderView_vvFrameColor, getColor(paramContext, R.color.viewfinder_frame));
    this.frameWidth = typedArray.getDimensionPixelSize(R.styleable.ViewfinderView_vvFrameWidth, 0);
    this.frameHeight = typedArray.getDimensionPixelSize(R.styleable.ViewfinderView_vvFrameHeight, 0);
    this.frameRatio = typedArray.getFloat(R.styleable.ViewfinderView_vvFrameRatio, 0.625F);
    this.frameLineStrokeWidth = typedArray.getDimension(R.styleable.ViewfinderView_vvFrameLineStrokeWidth, TypedValue.applyDimension(1, 1.0F, displayMetrics));
    this.framePaddingLeft = typedArray.getDimension(R.styleable.ViewfinderView_vvFramePaddingLeft, 0.0F);
    this.framePaddingTop = typedArray.getDimension(R.styleable.ViewfinderView_vvFramePaddingTop, 0.0F);
    this.framePaddingRight = typedArray.getDimension(R.styleable.ViewfinderView_vvFramePaddingRight, 0.0F);
    this.framePaddingBottom = typedArray.getDimension(R.styleable.ViewfinderView_vvFramePaddingBottom, 0.0F);
    this.frameGravity = FrameGravity.getFromInt(typedArray.getInt(R.styleable.ViewfinderView_vvFrameGravity, FrameGravity.CENTER.mValue));
    this.frameCornerColor = typedArray.getColor(R.styleable.ViewfinderView_vvFrameCornerColor, getColor(paramContext, R.color.viewfinder_corner));
    this.frameCornerSize = typedArray.getDimension(R.styleable.ViewfinderView_vvFrameCornerSize, TypedValue.applyDimension(1, 16.0F, displayMetrics));
    this.frameCornerStrokeWidth = typedArray.getDimension(R.styleable.ViewfinderView_vvFrameCornerStrokeWidth, TypedValue.applyDimension(1, 4.0F, displayMetrics));
    this.frameCornerRadius = typedArray.getDimension(R.styleable.ViewfinderView_vvFrameCornerRadius, 0.0F);
    Drawable drawable2 = typedArray.getDrawable(R.styleable.ViewfinderView_vvFrameDrawable);
    this.laserLineHeight = typedArray.getDimension(R.styleable.ViewfinderView_vvLaserLineHeight, TypedValue.applyDimension(1, 5.0F, displayMetrics));
    this.laserMovementSpeed = typedArray.getDimension(R.styleable.ViewfinderView_vvLaserMovementSpeed, TypedValue.applyDimension(1, 2.0F, displayMetrics));
    this.laserAnimationInterval = typedArray.getInteger(R.styleable.ViewfinderView_vvLaserAnimationInterval, 20);
    this.laserGridColumn = typedArray.getInt(R.styleable.ViewfinderView_vvLaserGridColumn, 20);
    this.laserGridHeight = typedArray.getDimension(R.styleable.ViewfinderView_vvLaserGridHeight, TypedValue.applyDimension(1, 40.0F, displayMetrics));
    this.laserGridStrokeWidth = typedArray.getDimension(R.styleable.ViewfinderView_vvLaserGridStrokeWidth, TypedValue.applyDimension(1, 1.0F, displayMetrics));
    this.laserColor = typedArray.getColor(R.styleable.ViewfinderView_vvLaserColor, getColor(paramContext, R.color.viewfinder_laser));
    this.laserStyle = LaserStyle.getFromInt(typedArray.getInt(R.styleable.ViewfinderView_vvLaserStyle, LaserStyle.LINE.mValue));
    this.laserBitmapRatio = typedArray.getFloat(R.styleable.ViewfinderView_vvLaserDrawableRatio, 0.625F);
    Drawable drawable1 = typedArray.getDrawable(R.styleable.ViewfinderView_vvLaserDrawable);
    this.labelText = typedArray.getString(R.styleable.ViewfinderView_vvLabelText);
    this.labelTextColor = typedArray.getColor(R.styleable.ViewfinderView_vvLabelTextColor, getColor(paramContext, R.color.viewfinder_label_text));
    this.labelTextSize = typedArray.getDimension(R.styleable.ViewfinderView_vvLabelTextSize, TypedValue.applyDimension(2, 14.0F, displayMetrics));
    this.labelTextPadding = typedArray.getDimension(R.styleable.ViewfinderView_vvLabelTextPadding, TypedValue.applyDimension(1, 24.0F, displayMetrics));
    this.labelTextWidth = typedArray.getDimensionPixelSize(R.styleable.ViewfinderView_vvLabelTextWidth, 0);
    this.labelTextLocation = TextLocation.getFromInt(typedArray.getInt(R.styleable.ViewfinderView_vvLabelTextLocation, 1));
    this.pointColor = typedArray.getColor(R.styleable.ViewfinderView_vvPointColor, getColor(paramContext, R.color.viewfinder_point));
    this.pointStrokeColor = typedArray.getColor(R.styleable.ViewfinderView_vvPointStrokeColor, getColor(paramContext, R.color.viewfinder_point_stroke));
    this.pointRadius = typedArray.getDimension(R.styleable.ViewfinderView_vvPointRadius, TypedValue.applyDimension(1, 15.0F, displayMetrics));
    this.pointStrokeRatio = typedArray.getFloat(R.styleable.ViewfinderView_vvPointStrokeRatio, 1.2F);
    Drawable drawable3 = typedArray.getDrawable(R.styleable.ViewfinderView_vvPointDrawable);
    this.isPointAnimation = typedArray.getBoolean(R.styleable.ViewfinderView_vvPointAnimation, true);
    this.pointAnimationInterval = typedArray.getInt(R.styleable.ViewfinderView_vvPointAnimationInterval, 3000);
    this.fullRefresh = typedArray.getBoolean(R.styleable.ViewfinderView_vvFullRefresh, false);
    typedArray.recycle();
    if (drawable2 != null)
      this.frameBitmap = getBitmapFormDrawable(drawable2); 
    if (drawable1 != null)
      this.laserBitmap = getBitmapFormDrawable(drawable1); 
    if (drawable3 != null) {
      Bitmap bitmap = getBitmapFormDrawable(drawable3);
      this.pointBitmap = bitmap;
      this.pointRangeRadius = (bitmap.getWidth() + this.pointBitmap.getHeight()) / 4.0F * 1.2F;
    } else {
      float f = this.pointRadius * this.pointStrokeRatio;
      this.pointStrokeRadius = f;
      this.pointRangeRadius = f * 1.2F;
    } 
    Paint paint = new Paint(1);
    this.paint = paint;
    paint.setAntiAlias(true);
    TextPaint textPaint = new TextPaint(1);
    this.textPaint = textPaint;
    textPaint.setAntiAlias(true);
    this.gestureDetector = new GestureDetector(paramContext, (GestureDetector.OnGestureListener)new GestureDetector.SimpleOnGestureListener() {
          final ViewfinderView this$0;
          
          public boolean onSingleTapUp(MotionEvent param1MotionEvent) {
            return (ViewfinderView.this.isShowPoints && ViewfinderView.this.checkSingleTap(param1MotionEvent.getX(), param1MotionEvent.getY())) ? true : super.onSingleTapUp(param1MotionEvent);
          }
        });
  }
  
  private void initFrame(int paramInt1, int paramInt2) {
    int j = Math.min(paramInt1, paramInt2);
    this.minDimension = j;
    int i = (int)(j * this.frameRatio);
    if (this.laserBitmapWidth <= 0.0F) {
      this.laserBitmapWidth = j * this.laserBitmapRatio;
      scaleLaserBitmap();
    } 
    j = this.frameWidth;
    if (j <= 0 || j > paramInt1)
      this.frameWidth = i; 
    j = this.frameHeight;
    if (j <= 0 || j > paramInt2)
      this.frameHeight = i; 
    if (this.labelTextWidth <= 0)
      this.labelTextWidth = paramInt1 - getPaddingLeft() - getPaddingRight(); 
    float f1 = (paramInt1 - this.frameWidth) / 2.0F + this.framePaddingLeft - this.framePaddingRight;
    float f2 = (paramInt2 - this.frameHeight) / 2.0F + this.framePaddingTop - this.framePaddingBottom;
    i = null.$SwitchMap$com$king$view$viewfinderview$ViewfinderView$FrameGravity[this.frameGravity.ordinal()];
    if (i != 1) {
      if (i != 2) {
        if (i != 3) {
          if (i == 4)
            f2 = (paramInt2 - this.frameHeight) + this.framePaddingBottom; 
        } else {
          f1 = (paramInt1 - this.frameWidth) + this.framePaddingRight;
        } 
      } else {
        f2 = this.framePaddingTop;
      } 
    } else {
      f1 = this.framePaddingLeft;
    } 
    this.frame = new RectF(f1, f2, this.frameWidth + f1, this.frameHeight + f2);
  }
  
  private void scaleLaserBitmap() {
    Bitmap bitmap = this.laserBitmap;
    if (bitmap != null) {
      float f = this.laserBitmapWidth;
      if (f > 0.0F) {
        f /= bitmap.getWidth();
        Matrix matrix = new Matrix();
        matrix.postScale(f, f);
        int j = this.laserBitmap.getWidth();
        int i = this.laserBitmap.getHeight();
        this.laserBitmap = Bitmap.createBitmap(this.laserBitmap, 0, 0, j, i, matrix, true);
      } 
    } 
  }
  
  private static int shadeColor(int paramInt) {
    return paramInt & 0xFFFFFF | 0x1000000;
  }
  
  public boolean isShowPoints() {
    return this.isShowPoints;
  }
  
  public void onDraw(Canvas paramCanvas) {
    if (this.isShowPoints) {
      drawMask(paramCanvas, getWidth(), getHeight());
      drawResultPoints(paramCanvas, this.pointList);
      if (this.isPointAnimation)
        calcPointZoomAnimation(); 
      return;
    } 
    RectF rectF = this.frame;
    if (rectF == null)
      return; 
    if (this.scannerStart == 0.0F)
      this.scannerStart = rectF.top; 
    this.scannerEnd = this.frame.bottom - this.laserLineHeight;
    int i = this.viewfinderStyle;
    if (i == 0) {
      drawExterior(paramCanvas, this.frame, getWidth(), getHeight());
      drawLaserScanner(paramCanvas, this.frame);
      drawFrame(paramCanvas, this.frame);
      drawTextInfo(paramCanvas, this.frame);
      if (this.fullRefresh) {
        postInvalidateDelayed(this.laserAnimationInterval);
      } else {
        postInvalidateDelayed(this.laserAnimationInterval, (int)this.frame.left, (int)this.frame.top, (int)this.frame.right, (int)this.frame.bottom);
      } 
    } else if (i == 1) {
      drawLaserScanner(paramCanvas, this.frame);
      drawTextInfo(paramCanvas, this.frame);
      postInvalidateDelayed(this.laserAnimationInterval);
    } 
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onLayout(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    initFrame(getWidth(), getHeight());
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    this.gestureDetector.onTouchEvent(paramMotionEvent);
    return (this.isShowPoints || super.onTouchEvent(paramMotionEvent));
  }
  
  public void setFrameBitmap(Bitmap paramBitmap) {
    this.frameBitmap = paramBitmap;
  }
  
  public void setFrameColor(int paramInt) {
    this.frameColor = paramInt;
  }
  
  public void setFrameCornerColor(int paramInt) {
    this.frameCornerColor = paramInt;
  }
  
  public void setFrameCornerRadius(int paramInt) {
    this.frameCornerRadius = paramInt;
  }
  
  public void setFrameCornerRadius(int paramInt1, int paramInt2) {
    this.frameCornerRadius = TypedValue.applyDimension(paramInt2, paramInt1, getResources().getDisplayMetrics());
  }
  
  public void setFrameCornerSize(int paramInt) {
    this.frameCornerSize = paramInt;
  }
  
  public void setFrameCornerSize(int paramInt1, int paramInt2) {
    this.frameCornerSize = TypedValue.applyDimension(paramInt2, paramInt1, getResources().getDisplayMetrics());
  }
  
  public void setFrameCornerStrokeWidth(int paramInt) {
    this.frameCornerStrokeWidth = paramInt;
  }
  
  public void setFrameDrawable(int paramInt) {
    setFrameBitmap(BitmapFactory.decodeResource(getResources(), paramInt));
  }
  
  public void setFrameGravity(FrameGravity paramFrameGravity) {
    this.frameGravity = paramFrameGravity;
  }
  
  public void setFrameHeight(int paramInt) {
    this.frameHeight = paramInt;
  }
  
  public void setFrameLineStrokeWidth(int paramInt) {
    this.frameLineStrokeWidth = paramInt;
  }
  
  public void setFramePadding(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    this.framePaddingLeft = paramFloat1;
    this.framePaddingTop = paramFloat2;
    this.framePaddingRight = paramFloat3;
    this.framePaddingBottom = paramFloat4;
  }
  
  public void setFramePaddingBottom(float paramFloat) {
    this.framePaddingBottom = paramFloat;
  }
  
  public void setFramePaddingLeft(float paramFloat) {
    this.framePaddingLeft = paramFloat;
  }
  
  public void setFramePaddingRight(float paramFloat) {
    this.framePaddingRight = paramFloat;
  }
  
  public void setFramePaddingTop(float paramFloat) {
    this.framePaddingTop = paramFloat;
  }
  
  public void setFrameRatio(float paramFloat) {
    this.frameRatio = paramFloat;
  }
  
  public void setFrameWidth(int paramInt) {
    this.frameWidth = paramInt;
  }
  
  public void setFullRefresh(boolean paramBoolean) {
    this.fullRefresh = paramBoolean;
  }
  
  public void setLabelText(String paramString) {
    this.labelText = paramString;
  }
  
  public void setLabelTextColor(int paramInt) {
    this.labelTextColor = paramInt;
  }
  
  public void setLabelTextColorResource(int paramInt) {
    this.labelTextColor = getColor(getContext(), paramInt);
  }
  
  public void setLabelTextLocation(TextLocation paramTextLocation) {
    this.labelTextLocation = paramTextLocation;
  }
  
  public void setLabelTextPadding(float paramFloat) {
    this.labelTextPadding = paramFloat;
  }
  
  public void setLabelTextPadding(float paramFloat, int paramInt) {
    this.labelTextPadding = TypedValue.applyDimension(paramInt, paramFloat, getResources().getDisplayMetrics());
  }
  
  public void setLabelTextSize(float paramFloat) {
    this.labelTextSize = paramFloat;
  }
  
  public void setLabelTextSize(float paramFloat, int paramInt) {
    this.labelTextSize = TypedValue.applyDimension(paramInt, paramFloat, getResources().getDisplayMetrics());
  }
  
  public void setLabelTextWidth(int paramInt) {
    this.labelTextWidth = paramInt;
  }
  
  public void setLaserAnimationInterval(int paramInt) {
    this.laserAnimationInterval = paramInt;
  }
  
  public void setLaserBitmap(Bitmap paramBitmap) {
    this.laserBitmap = paramBitmap;
    scaleLaserBitmap();
  }
  
  public void setLaserBitmapRatio(float paramFloat) {
    this.laserBitmapRatio = paramFloat;
    int i = this.minDimension;
    if (i > 0) {
      this.laserBitmapWidth = i * paramFloat;
      scaleLaserBitmap();
    } 
  }
  
  public void setLaserBitmapWidth(float paramFloat) {
    this.laserBitmapWidth = paramFloat;
    scaleLaserBitmap();
  }
  
  public void setLaserColor(int paramInt) {
    this.laserColor = paramInt;
  }
  
  public void setLaserDrawable(int paramInt) {
    setLaserBitmap(BitmapFactory.decodeResource(getResources(), paramInt));
  }
  
  public void setLaserGridColumn(int paramInt) {
    this.laserGridColumn = paramInt;
  }
  
  public void setLaserGridHeight(int paramInt) {
    this.laserGridHeight = paramInt;
  }
  
  public void setLaserLineHeight(int paramInt) {
    this.laserLineHeight = paramInt;
  }
  
  public void setLaserMovementSpeed(int paramInt) {
    this.laserMovementSpeed = paramInt;
  }
  
  public void setLaserStyle(LaserStyle paramLaserStyle) {
    this.laserStyle = paramLaserStyle;
  }
  
  public void setMaskColor(int paramInt) {
    this.maskColor = paramInt;
  }
  
  public void setOnItemClickListener(OnItemClickListener paramOnItemClickListener) {
    this.onItemClickListener = paramOnItemClickListener;
  }
  
  public void setPointAnimation(boolean paramBoolean) {
    this.isPointAnimation = paramBoolean;
  }
  
  public void setPointAnimationInterval(int paramInt) {
    this.pointAnimationInterval = paramInt;
  }
  
  public void setPointBitmap(Bitmap paramBitmap) {
    this.pointBitmap = paramBitmap;
    this.pointRangeRadius = (paramBitmap.getWidth() + this.pointBitmap.getHeight()) / 4.0F * 1.2F;
  }
  
  public void setPointColor(int paramInt) {
    this.pointColor = paramInt;
  }
  
  public void setPointDrawable(int paramInt) {
    setPointBitmap(BitmapFactory.decodeResource(getResources(), paramInt));
  }
  
  public void setPointRadius(float paramFloat) {
    this.pointRadius = paramFloat;
  }
  
  public void setPointRadius(float paramFloat, int paramInt) {
    this.pointRadius = TypedValue.applyDimension(paramInt, paramFloat, getResources().getDisplayMetrics());
  }
  
  public void setPointRangeRadius(float paramFloat) {
    this.pointRangeRadius = paramFloat;
  }
  
  public void setPointStrokeColor(int paramInt) {
    this.pointStrokeColor = paramInt;
  }
  
  public void setPointStrokeRadius(float paramFloat) {
    this.pointStrokeRadius = paramFloat;
  }
  
  public void setViewfinderStyle(int paramInt) {
    this.viewfinderStyle = paramInt;
  }
  
  public void setZoomSpeed(float paramFloat) {
    this.zoomSpeed = paramFloat;
  }
  
  public void showResultPoints(List<Point> paramList) {
    this.pointList = paramList;
    this.isShowPoints = true;
    this.zoomCount = 0;
    this.lastZoomRatio = 0.0F;
    this.currentZoomRatio = 1.0F;
    invalidate();
  }
  
  public void showScanner() {
    this.isShowPoints = false;
    invalidate();
  }
  
  public enum FrameGravity {
    BOTTOM,
    CENTER(0),
    LEFT(1),
    RIGHT(1),
    TOP(2);
    
    private static final FrameGravity[] $VALUES;
    
    private final int mValue;
    
    static {
      BOTTOM = new FrameGravity("BOTTOM", 4, 4);
      $VALUES = $values();
    }
    
    FrameGravity(int param1Int1) {
      this.mValue = param1Int1;
    }
    
    private static FrameGravity getFromInt(int param1Int) {
      for (FrameGravity frameGravity : values()) {
        if (frameGravity.mValue == param1Int)
          return frameGravity; 
      } 
      return CENTER;
    }
  }
  
  public enum LaserStyle {
    NONE(0),
    GRID(2),
    IMAGE(2),
    LINE(2);
    
    private static final LaserStyle[] $VALUES;
    
    private final int mValue;
    
    static {
      GRID = new LaserStyle("GRID", 2, 2);
      IMAGE = new LaserStyle("IMAGE", 3, 3);
      $VALUES = $values();
    }
    
    LaserStyle(int param1Int1) {
      this.mValue = param1Int1;
    }
    
    private static LaserStyle getFromInt(int param1Int) {
      for (LaserStyle laserStyle : values()) {
        if (laserStyle.mValue == param1Int)
          return laserStyle; 
      } 
      return LINE;
    }
  }
  
  public static interface OnItemClickListener {
    void onItemClick(int param1Int);
  }
  
  public enum TextLocation {
    BOTTOM(0),
    TOP(0);
    
    private static final TextLocation[] $VALUES;
    
    private final int mValue;
    
    static {
      $VALUES = $values();
    }
    
    TextLocation(int param1Int1) {
      this.mValue = param1Int1;
    }
    
    private static TextLocation getFromInt(int param1Int) {
      for (TextLocation textLocation : values()) {
        if (textLocation.mValue == param1Int)
          return textLocation; 
      } 
      return TOP;
    }
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface ViewfinderStyle {
    public static final int CLASSIC = 0;
    
    public static final int POPULAR = 1;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\view\viewfinderview\ViewfinderView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */