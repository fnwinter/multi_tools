package com.davemorrissey.labs.subscaleview;

import android.content.Context;
import android.content.res.TypedArray;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Handler;
import android.os.Message;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.TypedValue;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewParent;
import androidx.exifinterface.media.ExifInterface;
import com.davemorrissey.labs.subscaleview.decoder.CompatDecoderFactory;
import com.davemorrissey.labs.subscaleview.decoder.DecoderFactory;
import com.davemorrissey.labs.subscaleview.decoder.ImageDecoder;
import com.davemorrissey.labs.subscaleview.decoder.ImageRegionDecoder;
import com.davemorrissey.labs.subscaleview.decoder.SkiaImageDecoder;
import com.davemorrissey.labs.subscaleview.decoder.SkiaImageRegionDecoder;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Executor;
import java.util.concurrent.locks.ReadWriteLock;
import java.util.concurrent.locks.ReentrantReadWriteLock;

public class SubsamplingScaleImageView extends View {
  public static final int EASE_IN_OUT_QUAD = 2;
  
  public static final int EASE_OUT_QUAD = 1;
  
  private static final int MESSAGE_LONG_CLICK = 1;
  
  public static final int ORIENTATION_0 = 0;
  
  public static final int ORIENTATION_180 = 180;
  
  public static final int ORIENTATION_270 = 270;
  
  public static final int ORIENTATION_90 = 90;
  
  public static final int ORIENTATION_USE_EXIF = -1;
  
  public static final int ORIGIN_ANIM = 1;
  
  public static final int ORIGIN_DOUBLE_TAP_ZOOM = 4;
  
  public static final int ORIGIN_FLING = 3;
  
  public static final int ORIGIN_TOUCH = 2;
  
  public static final int PAN_LIMIT_CENTER = 3;
  
  public static final int PAN_LIMIT_INSIDE = 1;
  
  public static final int PAN_LIMIT_OUTSIDE = 2;
  
  public static final int SCALE_TYPE_CENTER_CROP = 2;
  
  public static final int SCALE_TYPE_CENTER_INSIDE = 1;
  
  public static final int SCALE_TYPE_CUSTOM = 3;
  
  public static final int SCALE_TYPE_START = 4;
  
  private static final String TAG = "SubsamplingScaleImageView";
  
  public static final int TILE_SIZE_AUTO = 2147483647;
  
  private static final List<Integer> VALID_EASING_STYLES;
  
  private static final List<Integer> VALID_ORIENTATIONS = Arrays.asList(new Integer[] { Integer.valueOf(0), Integer.valueOf(90), Integer.valueOf(180), Integer.valueOf(270), Integer.valueOf(-1) });
  
  private static final List<Integer> VALID_PAN_LIMITS;
  
  private static final List<Integer> VALID_SCALE_TYPES;
  
  private static final List<Integer> VALID_ZOOM_STYLES;
  
  public static final int ZOOM_FOCUS_CENTER = 2;
  
  public static final int ZOOM_FOCUS_CENTER_IMMEDIATE = 3;
  
  public static final int ZOOM_FOCUS_FIXED = 1;
  
  private static Bitmap.Config preferredBitmapConfig;
  
  private Anim anim;
  
  private Bitmap bitmap;
  
  private DecoderFactory<? extends ImageDecoder> bitmapDecoderFactory = (DecoderFactory<? extends ImageDecoder>)new CompatDecoderFactory(SkiaImageDecoder.class);
  
  private boolean bitmapIsCached;
  
  private boolean bitmapIsPreview;
  
  private Paint bitmapPaint;
  
  private boolean debug;
  
  private Paint debugLinePaint;
  
  private Paint debugTextPaint;
  
  private ImageRegionDecoder decoder;
  
  private final ReadWriteLock decoderLock = new ReentrantReadWriteLock(true);
  
  private final float density = (getResources().getDisplayMetrics()).density;
  
  private GestureDetector detector;
  
  private int doubleTapZoomDuration = 500;
  
  private float doubleTapZoomScale = 1.0F;
  
  private int doubleTapZoomStyle = 1;
  
  private final float[] dstArray = new float[8];
  
  private boolean eagerLoadingEnabled = true;
  
  private Executor executor = AsyncTask.THREAD_POOL_EXECUTOR;
  
  private int fullImageSampleSize;
  
  private final Handler handler;
  
  private boolean imageLoadedSent;
  
  private boolean isPanning;
  
  private boolean isQuickScaling;
  
  private boolean isZooming;
  
  private Matrix matrix;
  
  private float maxScale = 2.0F;
  
  private int maxTileHeight = Integer.MAX_VALUE;
  
  private int maxTileWidth = Integer.MAX_VALUE;
  
  private int maxTouchCount;
  
  private float minScale = minScale();
  
  private int minimumScaleType = 1;
  
  private int minimumTileDpi = -1;
  
  private OnImageEventListener onImageEventListener;
  
  private View.OnLongClickListener onLongClickListener;
  
  private OnStateChangedListener onStateChangedListener;
  
  private int orientation = 0;
  
  private Rect pRegion;
  
  private boolean panEnabled = true;
  
  private int panLimit = 1;
  
  private Float pendingScale;
  
  private boolean quickScaleEnabled = true;
  
  private float quickScaleLastDistance;
  
  private boolean quickScaleMoved;
  
  private PointF quickScaleSCenter;
  
  private final float quickScaleThreshold;
  
  private PointF quickScaleVLastPoint;
  
  private PointF quickScaleVStart;
  
  private boolean readySent;
  
  private DecoderFactory<? extends ImageRegionDecoder> regionDecoderFactory = (DecoderFactory<? extends ImageRegionDecoder>)new CompatDecoderFactory(SkiaImageRegionDecoder.class);
  
  private int sHeight;
  
  private int sOrientation;
  
  private PointF sPendingCenter;
  
  private RectF sRect;
  
  private Rect sRegion;
  
  private PointF sRequestedCenter;
  
  private int sWidth;
  
  private ScaleAndTranslate satTemp;
  
  private float scale;
  
  private float scaleStart;
  
  private GestureDetector singleDetector;
  
  private final float[] srcArray = new float[8];
  
  private Paint tileBgPaint;
  
  private Map<Integer, List<Tile>> tileMap;
  
  private Uri uri;
  
  private PointF vCenterStart;
  
  private float vDistStart;
  
  private PointF vTranslate;
  
  private PointF vTranslateBefore;
  
  private PointF vTranslateStart;
  
  private boolean zoomEnabled = true;
  
  static {
    VALID_ZOOM_STYLES = Arrays.asList(new Integer[] { integer1, integer2, integer3 });
    VALID_EASING_STYLES = Arrays.asList(new Integer[] { integer2, integer1 });
    VALID_PAN_LIMITS = Arrays.asList(new Integer[] { integer1, integer2, integer3 });
    VALID_SCALE_TYPES = Arrays.asList(new Integer[] { integer2, integer1, integer3, Integer.valueOf(4) });
  }
  
  public SubsamplingScaleImageView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public SubsamplingScaleImageView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    setMinimumDpi(160);
    setDoubleTapZoomDpi(160);
    setMinimumTileDpi(320);
    setGestureDetector(paramContext);
    this.handler = new Handler(new Handler.Callback() {
          final SubsamplingScaleImageView this$0;
          
          public boolean handleMessage(Message param1Message) {
            if (param1Message.what == 1 && SubsamplingScaleImageView.this.onLongClickListener != null) {
              SubsamplingScaleImageView.access$102(SubsamplingScaleImageView.this, 0);
              SubsamplingScaleImageView subsamplingScaleImageView = SubsamplingScaleImageView.this;
              subsamplingScaleImageView.setOnLongClickListener(subsamplingScaleImageView.onLongClickListener);
              SubsamplingScaleImageView.this.performLongClick();
              SubsamplingScaleImageView.this.setOnLongClickListener(null);
            } 
            return true;
          }
        });
    if (paramAttributeSet != null) {
      TypedArray typedArray = getContext().obtainStyledAttributes(paramAttributeSet, R.styleable.SubsamplingScaleImageView);
      if (typedArray.hasValue(R.styleable.SubsamplingScaleImageView_assetName)) {
        String str = typedArray.getString(R.styleable.SubsamplingScaleImageView_assetName);
        if (str != null && str.length() > 0)
          setImage(ImageSource.asset(str).tilingEnabled()); 
      } 
      if (typedArray.hasValue(R.styleable.SubsamplingScaleImageView_src)) {
        int i = typedArray.getResourceId(R.styleable.SubsamplingScaleImageView_src, 0);
        if (i > 0)
          setImage(ImageSource.resource(i).tilingEnabled()); 
      } 
      if (typedArray.hasValue(R.styleable.SubsamplingScaleImageView_panEnabled))
        setPanEnabled(typedArray.getBoolean(R.styleable.SubsamplingScaleImageView_panEnabled, true)); 
      if (typedArray.hasValue(R.styleable.SubsamplingScaleImageView_zoomEnabled))
        setZoomEnabled(typedArray.getBoolean(R.styleable.SubsamplingScaleImageView_zoomEnabled, true)); 
      if (typedArray.hasValue(R.styleable.SubsamplingScaleImageView_quickScaleEnabled))
        setQuickScaleEnabled(typedArray.getBoolean(R.styleable.SubsamplingScaleImageView_quickScaleEnabled, true)); 
      if (typedArray.hasValue(R.styleable.SubsamplingScaleImageView_tileBackgroundColor))
        setTileBackgroundColor(typedArray.getColor(R.styleable.SubsamplingScaleImageView_tileBackgroundColor, Color.argb(0, 0, 0, 0))); 
      typedArray.recycle();
    } 
    this.quickScaleThreshold = TypedValue.applyDimension(1, 20.0F, paramContext.getResources().getDisplayMetrics());
  }
  
  private int calculateInSampleSize(float paramFloat) {
    float f = paramFloat;
    if (this.minimumTileDpi > 0) {
      DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
      f = (displayMetrics.xdpi + displayMetrics.ydpi) / 2.0F;
      f = paramFloat * this.minimumTileDpi / f;
    } 
    int k = (int)(sWidth() * f);
    int i = (int)(sHeight() * f);
    if (k == 0 || i == 0)
      return 32; 
    int m = sHeight();
    int j = 1;
    if (m > i || sWidth() > k) {
      i = Math.round(sHeight() / i);
      k = Math.round(sWidth() / k);
      if (i >= k)
        i = k; 
    } else {
      i = 1;
    } 
    while (true) {
      k = j * 2;
      if (k < i) {
        j = k;
        continue;
      } 
      return j;
    } 
  }
  
  private boolean checkImageLoaded() {
    boolean bool = isBaseLayerReady();
    if (!this.imageLoadedSent && bool) {
      preDraw();
      this.imageLoadedSent = true;
      onImageLoaded();
      OnImageEventListener onImageEventListener = this.onImageEventListener;
      if (onImageEventListener != null)
        onImageEventListener.onImageLoaded(); 
    } 
    return bool;
  }
  
  private boolean checkReady() {
    boolean bool;
    if (getWidth() > 0 && getHeight() > 0 && this.sWidth > 0 && this.sHeight > 0 && (this.bitmap != null || isBaseLayerReady())) {
      bool = true;
    } else {
      bool = false;
    } 
    if (!this.readySent && bool) {
      preDraw();
      this.readySent = true;
      onReady();
      OnImageEventListener onImageEventListener = this.onImageEventListener;
      if (onImageEventListener != null)
        onImageEventListener.onReady(); 
    } 
    return bool;
  }
  
  private void createPaints() {
    if (this.bitmapPaint == null) {
      Paint paint = new Paint();
      this.bitmapPaint = paint;
      paint.setAntiAlias(true);
      this.bitmapPaint.setFilterBitmap(true);
      this.bitmapPaint.setDither(true);
    } 
    if ((this.debugTextPaint == null || this.debugLinePaint == null) && this.debug) {
      Paint paint = new Paint();
      this.debugTextPaint = paint;
      paint.setTextSize(px(12));
      this.debugTextPaint.setColor(-65281);
      this.debugTextPaint.setStyle(Paint.Style.FILL);
      paint = new Paint();
      this.debugLinePaint = paint;
      paint.setColor(-65281);
      this.debugLinePaint.setStyle(Paint.Style.STROKE);
      this.debugLinePaint.setStrokeWidth(px(1));
    } 
  }
  
  private void debug(String paramString, Object... paramVarArgs) {
    if (this.debug)
      Log.d(TAG, String.format(paramString, paramVarArgs)); 
  }
  
  private float distance(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    paramFloat1 -= paramFloat2;
    paramFloat2 = paramFloat3 - paramFloat4;
    return (float)Math.sqrt((paramFloat1 * paramFloat1 + paramFloat2 * paramFloat2));
  }
  
  private void doubleTapZoom(PointF paramPointF1, PointF paramPointF2) {
    boolean bool;
    if (!this.panEnabled) {
      PointF pointF = this.sRequestedCenter;
      if (pointF != null) {
        paramPointF1.x = pointF.x;
        paramPointF1.y = this.sRequestedCenter.y;
      } else {
        paramPointF1.x = (sWidth() / 2);
        paramPointF1.y = (sHeight() / 2);
      } 
    } 
    float f1 = Math.min(this.maxScale, this.doubleTapZoomScale);
    float f2 = this.scale;
    if (f2 <= f1 * 0.9D || f2 == this.minScale) {
      bool = true;
    } else {
      bool = false;
    } 
    if (!bool)
      f1 = minScale(); 
    int i = this.doubleTapZoomStyle;
    if (i == 3) {
      setScaleAndCenter(f1, paramPointF1);
    } else if (i == 2 || !bool || !this.panEnabled) {
      (new AnimationBuilder(f1, paramPointF1)).withInterruptible(false).withDuration(this.doubleTapZoomDuration).withOrigin(4).start();
    } else if (i == 1) {
      (new AnimationBuilder(f1, paramPointF1, paramPointF2)).withInterruptible(false).withDuration(this.doubleTapZoomDuration).withOrigin(4).start();
    } 
    invalidate();
  }
  
  private float ease(int paramInt, long paramLong1, float paramFloat1, float paramFloat2, long paramLong2) {
    if (paramInt != 1) {
      if (paramInt == 2)
        return easeInOutQuad(paramLong1, paramFloat1, paramFloat2, paramLong2); 
      throw new IllegalStateException("Unexpected easing type: " + paramInt);
    } 
    return easeOutQuad(paramLong1, paramFloat1, paramFloat2, paramLong2);
  }
  
  private float easeInOutQuad(long paramLong1, float paramFloat1, float paramFloat2, long paramLong2) {
    float f2 = (float)paramLong1 / (float)paramLong2 / 2.0F;
    if (f2 < 1.0F) {
      float f = paramFloat2 / 2.0F * f2;
      paramFloat2 = f2;
      return f * paramFloat2 + paramFloat1;
    } 
    f2--;
    float f1 = -paramFloat2 / 2.0F;
    paramFloat2 = f2 * (f2 - 2.0F) - 1.0F;
    return f1 * paramFloat2 + paramFloat1;
  }
  
  private float easeOutQuad(long paramLong1, float paramFloat1, float paramFloat2, long paramLong2) {
    float f = (float)paramLong1 / (float)paramLong2;
    return -paramFloat2 * f * (f - 2.0F) + paramFloat1;
  }
  
  private void execute(AsyncTask<Void, Void, ?> paramAsyncTask) {
    paramAsyncTask.executeOnExecutor(this.executor, (Object[])new Void[0]);
  }
  
  private void fileSRect(Rect paramRect1, Rect paramRect2) {
    if (getRequiredRotation() == 0) {
      paramRect2.set(paramRect1);
    } else if (getRequiredRotation() == 90) {
      paramRect2.set(paramRect1.top, this.sHeight - paramRect1.right, paramRect1.bottom, this.sHeight - paramRect1.left);
    } else if (getRequiredRotation() == 180) {
      paramRect2.set(this.sWidth - paramRect1.right, this.sHeight - paramRect1.bottom, this.sWidth - paramRect1.left, this.sHeight - paramRect1.top);
    } else {
      paramRect2.set(this.sWidth - paramRect1.bottom, paramRect1.left, this.sWidth - paramRect1.top, paramRect1.right);
    } 
  }
  
  private void fitToBounds(boolean paramBoolean) {
    boolean bool;
    if (this.vTranslate == null) {
      this.vTranslate = new PointF(0.0F, 0.0F);
      bool = true;
    } else {
      bool = false;
    } 
    if (this.satTemp == null)
      this.satTemp = new ScaleAndTranslate(0.0F, new PointF(0.0F, 0.0F)); 
    ScaleAndTranslate.access$4702(this.satTemp, this.scale);
    this.satTemp.vTranslate.set(this.vTranslate);
    fitToBounds(paramBoolean, this.satTemp);
    this.scale = this.satTemp.scale;
    this.vTranslate.set(this.satTemp.vTranslate);
    if (bool && this.minimumScaleType != 4)
      this.vTranslate.set(vTranslateForSCenter((sWidth() / 2), (sHeight() / 2), this.scale)); 
  }
  
  private void fitToBounds(boolean paramBoolean, ScaleAndTranslate paramScaleAndTranslate) {
    float f1;
    boolean bool = paramBoolean;
    if (this.panLimit == 2) {
      bool = paramBoolean;
      if (isReady())
        bool = false; 
    } 
    PointF pointF = paramScaleAndTranslate.vTranslate;
    float f3 = limitedScale(paramScaleAndTranslate.scale);
    float f5 = sWidth() * f3;
    float f4 = sHeight() * f3;
    if (this.panLimit == 3 && isReady()) {
      pointF.x = Math.max(pointF.x, (getWidth() / 2) - f5);
      pointF.y = Math.max(pointF.y, (getHeight() / 2) - f4);
    } else if (bool) {
      pointF.x = Math.max(pointF.x, getWidth() - f5);
      pointF.y = Math.max(pointF.y, getHeight() - f4);
    } else {
      pointF.x = Math.max(pointF.x, -f5);
      pointF.y = Math.max(pointF.y, -f4);
    } 
    int i = getPaddingLeft();
    float f2 = 0.5F;
    if (i > 0 || getPaddingRight() > 0) {
      f1 = getPaddingLeft() / (getPaddingLeft() + getPaddingRight());
    } else {
      f1 = 0.5F;
    } 
    if (getPaddingTop() > 0 || getPaddingBottom() > 0)
      f2 = getPaddingTop() / (getPaddingTop() + getPaddingBottom()); 
    if (this.panLimit == 3 && isReady()) {
      f1 = Math.max(0, getWidth() / 2);
      i = Math.max(0, getHeight() / 2);
    } else {
      if (bool) {
        f1 = Math.max(0.0F, (getWidth() - f5) * f1);
        f2 = Math.max(0.0F, (getHeight() - f4) * f2);
      } else {
        f1 = Math.max(0, getWidth());
        i = Math.max(0, getHeight());
        f2 = i;
      } 
      pointF.x = Math.min(pointF.x, f1);
      pointF.y = Math.min(pointF.y, f2);
      ScaleAndTranslate.access$4702(paramScaleAndTranslate, f3);
      return;
    } 
    f2 = i;
  }
  
  private int getExifOrientation(Context paramContext, String paramString) {
    boolean bool = paramString.startsWith("content");
    boolean bool2 = false;
    boolean bool1 = false;
    int i = 0;
    if (bool) {
      Cursor cursor1 = null;
      Cursor cursor2 = null;
      try {
        Cursor cursor = paramContext.getContentResolver().query(Uri.parse(paramString), new String[] { "orientation" }, null, null, null);
        int j = i;
        if (cursor != null) {
          j = i;
          cursor2 = cursor;
          cursor1 = cursor;
          if (cursor.moveToFirst()) {
            cursor2 = cursor;
            cursor1 = cursor;
            j = cursor.getInt(0);
            cursor2 = cursor;
            cursor1 = cursor;
            if (!VALID_ORIENTATIONS.contains(Integer.valueOf(j)) || j == -1) {
              cursor2 = cursor;
              cursor1 = cursor;
              paramString = TAG;
              cursor2 = cursor;
              cursor1 = cursor;
              StringBuilder stringBuilder = new StringBuilder();
              cursor2 = cursor;
              cursor1 = cursor;
              this("Unsupported orientation: ");
              cursor2 = cursor;
              cursor1 = cursor;
              Log.w(paramString, stringBuilder.append(j).toString());
              j = i;
            } 
          } 
        } 
        i = j;
        if (cursor != null) {
          i = j;
        } else {
          return i;
        } 
        cursor.close();
      } catch (Exception exception) {
        Cursor cursor;
        cursor2 = cursor1;
        Log.w(TAG, "Could not get orientation of image from media store");
        i = bool1;
        if (cursor1 != null) {
          cursor = cursor1;
          i = bool2;
        } else {
          return i;
        } 
        cursor.close();
      } finally {}
    } else {
      i = bool1;
      if (paramString.startsWith("file:///")) {
        i = bool1;
        if (!paramString.startsWith("file:///android_asset/"))
          try {
            ExifInterface exifInterface = new ExifInterface();
            this(paramString.substring("file:///".length() - 1));
            int j = exifInterface.getAttributeInt("Orientation", 1);
            i = bool1;
            if (j != 1)
              if (j == 0) {
                i = bool1;
              } else if (j == 6) {
                i = 90;
              } else if (j == 3) {
                i = 180;
              } else if (j == 8) {
                i = 270;
              } else {
                String str = TAG;
                StringBuilder stringBuilder = new StringBuilder();
                this("Unsupported EXIF orientation: ");
                Log.w(str, stringBuilder.append(j).toString());
                i = bool1;
              }  
          } catch (Exception exception) {
            Log.w(TAG, "Could not get EXIF orientation of image");
            i = bool1;
          }  
      } 
    } 
    return i;
  }
  
  private Point getMaxBitmapDimensions(Canvas paramCanvas) {
    return new Point(Math.min(paramCanvas.getMaximumBitmapWidth(), this.maxTileWidth), Math.min(paramCanvas.getMaximumBitmapHeight(), this.maxTileHeight));
  }
  
  public static Bitmap.Config getPreferredBitmapConfig() {
    return preferredBitmapConfig;
  }
  
  private int getRequiredRotation() {
    int j = this.orientation;
    int i = j;
    if (j == -1)
      i = this.sOrientation; 
    return i;
  }
  
  private void initialiseBaseLayer(Point paramPoint) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: ldc_w 'initialiseBaseLayer maxTileDimensions=%dx%d'
    //   6: iconst_2
    //   7: anewarray java/lang/Object
    //   10: dup
    //   11: iconst_0
    //   12: aload_1
    //   13: getfield x : I
    //   16: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   19: aastore
    //   20: dup
    //   21: iconst_1
    //   22: aload_1
    //   23: getfield y : I
    //   26: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   29: aastore
    //   30: invokespecial debug : (Ljava/lang/String;[Ljava/lang/Object;)V
    //   33: new com/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate
    //   36: astore #4
    //   38: new android/graphics/PointF
    //   41: astore_3
    //   42: aload_3
    //   43: fconst_0
    //   44: fconst_0
    //   45: invokespecial <init> : (FF)V
    //   48: aload #4
    //   50: fconst_0
    //   51: aload_3
    //   52: aconst_null
    //   53: invokespecial <init> : (FLandroid/graphics/PointF;Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$1;)V
    //   56: aload_0
    //   57: aload #4
    //   59: putfield satTemp : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    //   62: aload_0
    //   63: iconst_1
    //   64: aload #4
    //   66: invokespecial fitToBounds : (ZLcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)V
    //   69: aload_0
    //   70: aload_0
    //   71: getfield satTemp : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;
    //   74: invokestatic access$4700 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$ScaleAndTranslate;)F
    //   77: invokespecial calculateInSampleSize : (F)I
    //   80: istore_2
    //   81: aload_0
    //   82: iload_2
    //   83: putfield fullImageSampleSize : I
    //   86: iload_2
    //   87: iconst_1
    //   88: if_icmple -> 98
    //   91: aload_0
    //   92: iload_2
    //   93: iconst_2
    //   94: idiv
    //   95: putfield fullImageSampleSize : I
    //   98: aload_0
    //   99: getfield fullImageSampleSize : I
    //   102: iconst_1
    //   103: if_icmpne -> 179
    //   106: aload_0
    //   107: getfield sRegion : Landroid/graphics/Rect;
    //   110: ifnonnull -> 179
    //   113: aload_0
    //   114: invokespecial sWidth : ()I
    //   117: aload_1
    //   118: getfield x : I
    //   121: if_icmpge -> 179
    //   124: aload_0
    //   125: invokespecial sHeight : ()I
    //   128: aload_1
    //   129: getfield y : I
    //   132: if_icmpge -> 179
    //   135: aload_0
    //   136: getfield decoder : Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;
    //   139: invokeinterface recycle : ()V
    //   144: aload_0
    //   145: aconst_null
    //   146: putfield decoder : Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;
    //   149: new com/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$BitmapLoadTask
    //   152: astore_1
    //   153: aload_1
    //   154: aload_0
    //   155: aload_0
    //   156: invokevirtual getContext : ()Landroid/content/Context;
    //   159: aload_0
    //   160: getfield bitmapDecoderFactory : Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;
    //   163: aload_0
    //   164: getfield uri : Landroid/net/Uri;
    //   167: iconst_0
    //   168: invokespecial <init> : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/content/Context;Lcom/davemorrissey/labs/subscaleview/decoder/DecoderFactory;Landroid/net/Uri;Z)V
    //   171: aload_0
    //   172: aload_1
    //   173: invokespecial execute : (Landroid/os/AsyncTask;)V
    //   176: goto -> 257
    //   179: aload_0
    //   180: aload_1
    //   181: invokespecial initialiseTileMap : (Landroid/graphics/Point;)V
    //   184: aload_0
    //   185: getfield tileMap : Ljava/util/Map;
    //   188: aload_0
    //   189: getfield fullImageSampleSize : I
    //   192: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   195: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   200: checkcast java/util/List
    //   203: invokeinterface iterator : ()Ljava/util/Iterator;
    //   208: astore_1
    //   209: aload_1
    //   210: invokeinterface hasNext : ()Z
    //   215: ifeq -> 252
    //   218: aload_1
    //   219: invokeinterface next : ()Ljava/lang/Object;
    //   224: checkcast com/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile
    //   227: astore #4
    //   229: new com/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$TileLoadTask
    //   232: astore_3
    //   233: aload_3
    //   234: aload_0
    //   235: aload_0
    //   236: getfield decoder : Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;
    //   239: aload #4
    //   241: invokespecial <init> : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)V
    //   244: aload_0
    //   245: aload_3
    //   246: invokespecial execute : (Landroid/os/AsyncTask;)V
    //   249: goto -> 209
    //   252: aload_0
    //   253: iconst_1
    //   254: invokespecial refreshRequiredTiles : (Z)V
    //   257: aload_0
    //   258: monitorexit
    //   259: return
    //   260: astore_1
    //   261: aload_0
    //   262: monitorexit
    //   263: aload_1
    //   264: athrow
    // Exception table:
    //   from	to	target	type
    //   2	86	260	finally
    //   91	98	260	finally
    //   98	176	260	finally
    //   179	209	260	finally
    //   209	249	260	finally
    //   252	257	260	finally
    //   261	263	260	finally
  }
  
  private void initialiseTileMap(Point paramPoint) {
    debug("initialiseTileMap maxTileDimensions=%dx%d", new Object[] { Integer.valueOf(paramPoint.x), Integer.valueOf(paramPoint.y) });
    this.tileMap = new LinkedHashMap<>();
    int i = this.fullImageSampleSize;
    byte b1 = 1;
    byte b2 = 1;
    label49: while (true) {
      int j = sWidth() / b1;
      int m = sHeight() / b2;
      int k = j / i;
      int n = m / i;
      while (true) {
        if (k + b1 + 1 <= paramPoint.x) {
          byte b = b2;
          int i1 = m;
          int i2 = n;
          if (k > getWidth() * 1.25D) {
            b = b2;
            i1 = m;
            i2 = n;
            if (i < this.fullImageSampleSize)
              continue; 
          } 
          while (true) {
            if (i2 + b + 1 > paramPoint.y || (i2 > getHeight() * 1.25D && i < this.fullImageSampleSize)) {
              i1 = sHeight() / ++b;
              i2 = i1 / i;
              continue;
            } 
            ArrayList<Tile> arrayList = new ArrayList(b1 * b);
            for (b2 = 0; b2 < b1; b2++) {
              for (k = 0; k < b; k++) {
                boolean bool;
                Tile tile = new Tile();
                Tile.access$4302(tile, i);
                if (i == this.fullImageSampleSize) {
                  bool = true;
                } else {
                  bool = false;
                } 
                Tile.access$402(tile, bool);
                if (b2 == b1 - 1) {
                  i2 = sWidth();
                } else {
                  i2 = (b2 + 1) * j;
                } 
                if (k == b - 1) {
                  m = sHeight();
                } else {
                  m = (k + 1) * i1;
                } 
                Tile.access$4102(tile, new Rect(b2 * j, k * i1, i2, m));
                Tile.access$4202(tile, new Rect(0, 0, 0, 0));
                Tile.access$5002(tile, new Rect(tile.sRect));
                arrayList.add(tile);
              } 
            } 
            this.tileMap.put(Integer.valueOf(i), arrayList);
            if (i == 1)
              return; 
            i /= 2;
            b2 = b;
            continue label49;
          } 
          break;
        } 
        continue;
        j = sWidth() / ++b1;
        k = j / i;
      } 
      break;
    } 
  }
  
  private boolean isBaseLayerReady() {
    Bitmap bitmap = this.bitmap;
    boolean bool = true;
    if (bitmap != null && !this.bitmapIsPreview)
      return true; 
    Map<Integer, List<Tile>> map = this.tileMap;
    if (map != null) {
      label23: for (Map.Entry<Integer, List<Tile>> entry : map.entrySet()) {
        if (((Integer)entry.getKey()).intValue() == this.fullImageSampleSize) {
          Iterator<Tile> iterator = ((List)entry.getValue()).iterator();
          boolean bool1 = bool;
          while (true) {
            bool = bool1;
            if (iterator.hasNext()) {
              Tile tile = iterator.next();
              if (tile.loading || tile.bitmap == null)
                bool1 = false; 
              continue;
            } 
            continue label23;
          } 
        } 
      } 
      return bool;
    } 
    return false;
  }
  
  private PointF limitedSCenter(float paramFloat1, float paramFloat2, float paramFloat3, PointF paramPointF) {
    PointF pointF = vTranslateForSCenter(paramFloat1, paramFloat2, paramFloat3);
    int i = getPaddingLeft();
    int k = (getWidth() - getPaddingRight() - getPaddingLeft()) / 2;
    int j = getPaddingTop();
    int m = (getHeight() - getPaddingBottom() - getPaddingTop()) / 2;
    paramPointF.set(((i + k) - pointF.x) / paramFloat3, ((j + m) - pointF.y) / paramFloat3);
    return paramPointF;
  }
  
  private float limitedScale(float paramFloat) {
    paramFloat = Math.max(minScale(), paramFloat);
    return Math.min(this.maxScale, paramFloat);
  }
  
  private float minScale() {
    int i = getPaddingBottom() + getPaddingTop();
    int k = getPaddingLeft() + getPaddingRight();
    int j = this.minimumScaleType;
    if (j == 2 || j == 4)
      return Math.max((getWidth() - k) / sWidth(), (getHeight() - i) / sHeight()); 
    if (j == 3) {
      float f = this.minScale;
      if (f > 0.0F)
        return f; 
    } 
    return Math.min((getWidth() - k) / sWidth(), (getHeight() - i) / sHeight());
  }
  
  private void onImageLoaded(Bitmap paramBitmap, int paramInt, boolean paramBoolean) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: ldc_w 'onImageLoaded'
    //   6: iconst_0
    //   7: anewarray java/lang/Object
    //   10: invokespecial debug : (Ljava/lang/String;[Ljava/lang/Object;)V
    //   13: aload_0
    //   14: getfield sWidth : I
    //   17: istore #4
    //   19: iload #4
    //   21: ifle -> 56
    //   24: aload_0
    //   25: getfield sHeight : I
    //   28: ifle -> 56
    //   31: iload #4
    //   33: aload_1
    //   34: invokevirtual getWidth : ()I
    //   37: if_icmpne -> 51
    //   40: aload_0
    //   41: getfield sHeight : I
    //   44: aload_1
    //   45: invokevirtual getHeight : ()I
    //   48: if_icmpeq -> 56
    //   51: aload_0
    //   52: iconst_0
    //   53: invokespecial reset : (Z)V
    //   56: aload_0
    //   57: getfield bitmap : Landroid/graphics/Bitmap;
    //   60: astore #6
    //   62: aload #6
    //   64: ifnull -> 79
    //   67: aload_0
    //   68: getfield bitmapIsCached : Z
    //   71: ifne -> 79
    //   74: aload #6
    //   76: invokevirtual recycle : ()V
    //   79: aload_0
    //   80: getfield bitmap : Landroid/graphics/Bitmap;
    //   83: ifnull -> 111
    //   86: aload_0
    //   87: getfield bitmapIsCached : Z
    //   90: ifeq -> 111
    //   93: aload_0
    //   94: getfield onImageEventListener : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;
    //   97: astore #6
    //   99: aload #6
    //   101: ifnull -> 111
    //   104: aload #6
    //   106: invokeinterface onPreviewReleased : ()V
    //   111: aload_0
    //   112: iconst_0
    //   113: putfield bitmapIsPreview : Z
    //   116: aload_0
    //   117: iload_3
    //   118: putfield bitmapIsCached : Z
    //   121: aload_0
    //   122: aload_1
    //   123: putfield bitmap : Landroid/graphics/Bitmap;
    //   126: aload_0
    //   127: aload_1
    //   128: invokevirtual getWidth : ()I
    //   131: putfield sWidth : I
    //   134: aload_0
    //   135: aload_1
    //   136: invokevirtual getHeight : ()I
    //   139: putfield sHeight : I
    //   142: aload_0
    //   143: iload_2
    //   144: putfield sOrientation : I
    //   147: aload_0
    //   148: invokespecial checkReady : ()Z
    //   151: istore_3
    //   152: aload_0
    //   153: invokespecial checkImageLoaded : ()Z
    //   156: istore #5
    //   158: iload_3
    //   159: ifne -> 167
    //   162: iload #5
    //   164: ifeq -> 175
    //   167: aload_0
    //   168: invokevirtual invalidate : ()V
    //   171: aload_0
    //   172: invokevirtual requestLayout : ()V
    //   175: aload_0
    //   176: monitorexit
    //   177: return
    //   178: astore_1
    //   179: aload_0
    //   180: monitorexit
    //   181: aload_1
    //   182: athrow
    // Exception table:
    //   from	to	target	type
    //   2	19	178	finally
    //   24	51	178	finally
    //   51	56	178	finally
    //   56	62	178	finally
    //   67	79	178	finally
    //   79	99	178	finally
    //   104	111	178	finally
    //   111	158	178	finally
    //   167	175	178	finally
    //   179	181	178	finally
  }
  
  private void onPreviewLoaded(Bitmap paramBitmap) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: ldc_w 'onPreviewLoaded'
    //   6: iconst_0
    //   7: anewarray java/lang/Object
    //   10: invokespecial debug : (Ljava/lang/String;[Ljava/lang/Object;)V
    //   13: aload_0
    //   14: getfield bitmap : Landroid/graphics/Bitmap;
    //   17: ifnonnull -> 103
    //   20: aload_0
    //   21: getfield imageLoadedSent : Z
    //   24: ifeq -> 30
    //   27: goto -> 103
    //   30: aload_0
    //   31: getfield pRegion : Landroid/graphics/Rect;
    //   34: astore_2
    //   35: aload_2
    //   36: ifnull -> 75
    //   39: aload_0
    //   40: aload_1
    //   41: aload_2
    //   42: getfield left : I
    //   45: aload_0
    //   46: getfield pRegion : Landroid/graphics/Rect;
    //   49: getfield top : I
    //   52: aload_0
    //   53: getfield pRegion : Landroid/graphics/Rect;
    //   56: invokevirtual width : ()I
    //   59: aload_0
    //   60: getfield pRegion : Landroid/graphics/Rect;
    //   63: invokevirtual height : ()I
    //   66: invokestatic createBitmap : (Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
    //   69: putfield bitmap : Landroid/graphics/Bitmap;
    //   72: goto -> 80
    //   75: aload_0
    //   76: aload_1
    //   77: putfield bitmap : Landroid/graphics/Bitmap;
    //   80: aload_0
    //   81: iconst_1
    //   82: putfield bitmapIsPreview : Z
    //   85: aload_0
    //   86: invokespecial checkReady : ()Z
    //   89: ifeq -> 100
    //   92: aload_0
    //   93: invokevirtual invalidate : ()V
    //   96: aload_0
    //   97: invokevirtual requestLayout : ()V
    //   100: aload_0
    //   101: monitorexit
    //   102: return
    //   103: aload_1
    //   104: invokevirtual recycle : ()V
    //   107: aload_0
    //   108: monitorexit
    //   109: return
    //   110: astore_1
    //   111: aload_0
    //   112: monitorexit
    //   113: aload_1
    //   114: athrow
    // Exception table:
    //   from	to	target	type
    //   2	27	110	finally
    //   30	35	110	finally
    //   39	72	110	finally
    //   75	80	110	finally
    //   80	100	110	finally
    //   103	107	110	finally
    //   111	113	110	finally
  }
  
  private void onTileLoaded() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: ldc_w 'onTileLoaded'
    //   6: iconst_0
    //   7: anewarray java/lang/Object
    //   10: invokespecial debug : (Ljava/lang/String;[Ljava/lang/Object;)V
    //   13: aload_0
    //   14: invokespecial checkReady : ()Z
    //   17: pop
    //   18: aload_0
    //   19: invokespecial checkImageLoaded : ()Z
    //   22: pop
    //   23: aload_0
    //   24: invokespecial isBaseLayerReady : ()Z
    //   27: ifeq -> 87
    //   30: aload_0
    //   31: getfield bitmap : Landroid/graphics/Bitmap;
    //   34: astore_1
    //   35: aload_1
    //   36: ifnull -> 87
    //   39: aload_0
    //   40: getfield bitmapIsCached : Z
    //   43: ifne -> 50
    //   46: aload_1
    //   47: invokevirtual recycle : ()V
    //   50: aload_0
    //   51: aconst_null
    //   52: putfield bitmap : Landroid/graphics/Bitmap;
    //   55: aload_0
    //   56: getfield onImageEventListener : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;
    //   59: astore_1
    //   60: aload_1
    //   61: ifnull -> 77
    //   64: aload_0
    //   65: getfield bitmapIsCached : Z
    //   68: ifeq -> 77
    //   71: aload_1
    //   72: invokeinterface onPreviewReleased : ()V
    //   77: aload_0
    //   78: iconst_0
    //   79: putfield bitmapIsPreview : Z
    //   82: aload_0
    //   83: iconst_0
    //   84: putfield bitmapIsCached : Z
    //   87: aload_0
    //   88: invokevirtual invalidate : ()V
    //   91: aload_0
    //   92: monitorexit
    //   93: return
    //   94: astore_1
    //   95: aload_0
    //   96: monitorexit
    //   97: aload_1
    //   98: athrow
    // Exception table:
    //   from	to	target	type
    //   2	35	94	finally
    //   39	50	94	finally
    //   50	60	94	finally
    //   64	77	94	finally
    //   77	87	94	finally
    //   87	91	94	finally
    //   95	97	94	finally
  }
  
  private void onTilesInited(ImageRegionDecoder paramImageRegionDecoder, int paramInt1, int paramInt2, int paramInt3) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: ldc_w 'onTilesInited sWidth=%d, sHeight=%d, sOrientation=%d'
    //   6: iconst_3
    //   7: anewarray java/lang/Object
    //   10: dup
    //   11: iconst_0
    //   12: iload_2
    //   13: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   16: aastore
    //   17: dup
    //   18: iconst_1
    //   19: iload_3
    //   20: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   23: aastore
    //   24: dup
    //   25: iconst_2
    //   26: aload_0
    //   27: getfield orientation : I
    //   30: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   33: aastore
    //   34: invokespecial debug : (Ljava/lang/String;[Ljava/lang/Object;)V
    //   37: aload_0
    //   38: getfield sWidth : I
    //   41: istore #5
    //   43: iload #5
    //   45: ifle -> 139
    //   48: aload_0
    //   49: getfield sHeight : I
    //   52: istore #6
    //   54: iload #6
    //   56: ifle -> 139
    //   59: iload #5
    //   61: iload_2
    //   62: if_icmpne -> 71
    //   65: iload #6
    //   67: iload_3
    //   68: if_icmpeq -> 139
    //   71: aload_0
    //   72: iconst_0
    //   73: invokespecial reset : (Z)V
    //   76: aload_0
    //   77: getfield bitmap : Landroid/graphics/Bitmap;
    //   80: astore #7
    //   82: aload #7
    //   84: ifnull -> 139
    //   87: aload_0
    //   88: getfield bitmapIsCached : Z
    //   91: ifne -> 99
    //   94: aload #7
    //   96: invokevirtual recycle : ()V
    //   99: aload_0
    //   100: aconst_null
    //   101: putfield bitmap : Landroid/graphics/Bitmap;
    //   104: aload_0
    //   105: getfield onImageEventListener : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;
    //   108: astore #7
    //   110: aload #7
    //   112: ifnull -> 129
    //   115: aload_0
    //   116: getfield bitmapIsCached : Z
    //   119: ifeq -> 129
    //   122: aload #7
    //   124: invokeinterface onPreviewReleased : ()V
    //   129: aload_0
    //   130: iconst_0
    //   131: putfield bitmapIsPreview : Z
    //   134: aload_0
    //   135: iconst_0
    //   136: putfield bitmapIsCached : Z
    //   139: aload_0
    //   140: aload_1
    //   141: putfield decoder : Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;
    //   144: aload_0
    //   145: iload_2
    //   146: putfield sWidth : I
    //   149: aload_0
    //   150: iload_3
    //   151: putfield sHeight : I
    //   154: aload_0
    //   155: iload #4
    //   157: putfield sOrientation : I
    //   160: aload_0
    //   161: invokespecial checkReady : ()Z
    //   164: pop
    //   165: aload_0
    //   166: invokespecial checkImageLoaded : ()Z
    //   169: ifne -> 237
    //   172: aload_0
    //   173: getfield maxTileWidth : I
    //   176: istore_2
    //   177: iload_2
    //   178: ifle -> 237
    //   181: iload_2
    //   182: ldc 2147483647
    //   184: if_icmpeq -> 237
    //   187: aload_0
    //   188: getfield maxTileHeight : I
    //   191: istore_2
    //   192: iload_2
    //   193: ifle -> 237
    //   196: iload_2
    //   197: ldc 2147483647
    //   199: if_icmpeq -> 237
    //   202: aload_0
    //   203: invokevirtual getWidth : ()I
    //   206: ifle -> 237
    //   209: aload_0
    //   210: invokevirtual getHeight : ()I
    //   213: ifle -> 237
    //   216: new android/graphics/Point
    //   219: astore_1
    //   220: aload_1
    //   221: aload_0
    //   222: getfield maxTileWidth : I
    //   225: aload_0
    //   226: getfield maxTileHeight : I
    //   229: invokespecial <init> : (II)V
    //   232: aload_0
    //   233: aload_1
    //   234: invokespecial initialiseBaseLayer : (Landroid/graphics/Point;)V
    //   237: aload_0
    //   238: invokevirtual invalidate : ()V
    //   241: aload_0
    //   242: invokevirtual requestLayout : ()V
    //   245: aload_0
    //   246: monitorexit
    //   247: return
    //   248: astore_1
    //   249: aload_0
    //   250: monitorexit
    //   251: aload_1
    //   252: athrow
    // Exception table:
    //   from	to	target	type
    //   2	43	248	finally
    //   48	54	248	finally
    //   71	82	248	finally
    //   87	99	248	finally
    //   99	110	248	finally
    //   115	129	248	finally
    //   129	139	248	finally
    //   139	177	248	finally
    //   187	192	248	finally
    //   202	237	248	finally
    //   237	245	248	finally
    //   249	251	248	finally
  }
  
  private boolean onTouchEventInternal(MotionEvent paramMotionEvent) {
    // Byte code:
    //   0: aload_1
    //   1: invokevirtual getPointerCount : ()I
    //   4: istore #15
    //   6: aload_1
    //   7: invokevirtual getAction : ()I
    //   10: istore #16
    //   12: iconst_0
    //   13: istore #14
    //   15: iload #16
    //   17: ifeq -> 1845
    //   20: iload #16
    //   22: iconst_1
    //   23: if_icmpeq -> 1642
    //   26: iload #16
    //   28: iconst_2
    //   29: if_icmpeq -> 64
    //   32: iload #16
    //   34: iconst_5
    //   35: if_icmpeq -> 1845
    //   38: iload #16
    //   40: bipush #6
    //   42: if_icmpeq -> 1642
    //   45: iload #16
    //   47: sipush #261
    //   50: if_icmpeq -> 1845
    //   53: iload #16
    //   55: sipush #262
    //   58: if_icmpeq -> 1642
    //   61: goto -> 1640
    //   64: aload_0
    //   65: getfield maxTouchCount : I
    //   68: ifle -> 1640
    //   71: iload #15
    //   73: iconst_2
    //   74: if_icmplt -> 638
    //   77: aload_0
    //   78: aload_1
    //   79: iconst_0
    //   80: invokevirtual getX : (I)F
    //   83: aload_1
    //   84: iconst_1
    //   85: invokevirtual getX : (I)F
    //   88: aload_1
    //   89: iconst_0
    //   90: invokevirtual getY : (I)F
    //   93: aload_1
    //   94: iconst_1
    //   95: invokevirtual getY : (I)F
    //   98: invokespecial distance : (FFFF)F
    //   101: fstore #6
    //   103: aload_1
    //   104: iconst_0
    //   105: invokevirtual getX : (I)F
    //   108: aload_1
    //   109: iconst_1
    //   110: invokevirtual getX : (I)F
    //   113: fadd
    //   114: fconst_2
    //   115: fdiv
    //   116: fstore #4
    //   118: aload_1
    //   119: iconst_0
    //   120: invokevirtual getY : (I)F
    //   123: aload_1
    //   124: iconst_1
    //   125: invokevirtual getY : (I)F
    //   128: fadd
    //   129: fconst_2
    //   130: fdiv
    //   131: fstore #5
    //   133: aload_0
    //   134: getfield zoomEnabled : Z
    //   137: ifeq -> 1640
    //   140: aload_0
    //   141: aload_0
    //   142: getfield vCenterStart : Landroid/graphics/PointF;
    //   145: getfield x : F
    //   148: fload #4
    //   150: aload_0
    //   151: getfield vCenterStart : Landroid/graphics/PointF;
    //   154: getfield y : F
    //   157: fload #5
    //   159: invokespecial distance : (FFFF)F
    //   162: ldc_w 5.0
    //   165: fcmpl
    //   166: ifgt -> 193
    //   169: fload #6
    //   171: aload_0
    //   172: getfield vDistStart : F
    //   175: fsub
    //   176: invokestatic abs : (F)F
    //   179: ldc_w 5.0
    //   182: fcmpl
    //   183: ifgt -> 193
    //   186: aload_0
    //   187: getfield isPanning : Z
    //   190: ifeq -> 1640
    //   193: aload_0
    //   194: iconst_1
    //   195: putfield isZooming : Z
    //   198: aload_0
    //   199: iconst_1
    //   200: putfield isPanning : Z
    //   203: aload_0
    //   204: getfield scale : F
    //   207: f2d
    //   208: dstore_2
    //   209: aload_0
    //   210: getfield maxScale : F
    //   213: fload #6
    //   215: aload_0
    //   216: getfield vDistStart : F
    //   219: fdiv
    //   220: aload_0
    //   221: getfield scaleStart : F
    //   224: fmul
    //   225: invokestatic min : (FF)F
    //   228: fstore #7
    //   230: aload_0
    //   231: fload #7
    //   233: putfield scale : F
    //   236: fload #7
    //   238: aload_0
    //   239: invokespecial minScale : ()F
    //   242: fcmpg
    //   243: ifgt -> 285
    //   246: aload_0
    //   247: fload #6
    //   249: putfield vDistStart : F
    //   252: aload_0
    //   253: aload_0
    //   254: invokespecial minScale : ()F
    //   257: putfield scaleStart : F
    //   260: aload_0
    //   261: getfield vCenterStart : Landroid/graphics/PointF;
    //   264: fload #4
    //   266: fload #5
    //   268: invokevirtual set : (FF)V
    //   271: aload_0
    //   272: getfield vTranslateStart : Landroid/graphics/PointF;
    //   275: aload_0
    //   276: getfield vTranslate : Landroid/graphics/PointF;
    //   279: invokevirtual set : (Landroid/graphics/PointF;)V
    //   282: goto -> 622
    //   285: aload_0
    //   286: getfield panEnabled : Z
    //   289: ifeq -> 504
    //   292: aload_0
    //   293: getfield vCenterStart : Landroid/graphics/PointF;
    //   296: getfield x : F
    //   299: fstore #11
    //   301: aload_0
    //   302: getfield vTranslateStart : Landroid/graphics/PointF;
    //   305: getfield x : F
    //   308: fstore #8
    //   310: aload_0
    //   311: getfield vCenterStart : Landroid/graphics/PointF;
    //   314: getfield y : F
    //   317: fstore #10
    //   319: aload_0
    //   320: getfield vTranslateStart : Landroid/graphics/PointF;
    //   323: getfield y : F
    //   326: fstore #7
    //   328: aload_0
    //   329: getfield scale : F
    //   332: fstore #12
    //   334: aload_0
    //   335: getfield scaleStart : F
    //   338: fstore #13
    //   340: fload #12
    //   342: fload #13
    //   344: fdiv
    //   345: fstore #9
    //   347: fload #12
    //   349: fload #13
    //   351: fdiv
    //   352: fstore #12
    //   354: aload_0
    //   355: getfield vTranslate : Landroid/graphics/PointF;
    //   358: fload #4
    //   360: fload #11
    //   362: fload #8
    //   364: fsub
    //   365: fload #9
    //   367: fmul
    //   368: fsub
    //   369: putfield x : F
    //   372: aload_0
    //   373: getfield vTranslate : Landroid/graphics/PointF;
    //   376: fload #5
    //   378: fload #10
    //   380: fload #7
    //   382: fsub
    //   383: fload #12
    //   385: fmul
    //   386: fsub
    //   387: putfield y : F
    //   390: aload_0
    //   391: invokespecial sHeight : ()I
    //   394: i2d
    //   395: dload_2
    //   396: dmul
    //   397: aload_0
    //   398: invokevirtual getHeight : ()I
    //   401: i2d
    //   402: dcmpg
    //   403: ifge -> 425
    //   406: aload_0
    //   407: getfield scale : F
    //   410: aload_0
    //   411: invokespecial sHeight : ()I
    //   414: i2f
    //   415: fmul
    //   416: aload_0
    //   417: invokevirtual getHeight : ()I
    //   420: i2f
    //   421: fcmpl
    //   422: ifge -> 460
    //   425: dload_2
    //   426: aload_0
    //   427: invokespecial sWidth : ()I
    //   430: i2d
    //   431: dmul
    //   432: aload_0
    //   433: invokevirtual getWidth : ()I
    //   436: i2d
    //   437: dcmpg
    //   438: ifge -> 622
    //   441: aload_0
    //   442: getfield scale : F
    //   445: aload_0
    //   446: invokespecial sWidth : ()I
    //   449: i2f
    //   450: fmul
    //   451: aload_0
    //   452: invokevirtual getWidth : ()I
    //   455: i2f
    //   456: fcmpl
    //   457: iflt -> 622
    //   460: aload_0
    //   461: iconst_1
    //   462: invokespecial fitToBounds : (Z)V
    //   465: aload_0
    //   466: getfield vCenterStart : Landroid/graphics/PointF;
    //   469: fload #4
    //   471: fload #5
    //   473: invokevirtual set : (FF)V
    //   476: aload_0
    //   477: getfield vTranslateStart : Landroid/graphics/PointF;
    //   480: aload_0
    //   481: getfield vTranslate : Landroid/graphics/PointF;
    //   484: invokevirtual set : (Landroid/graphics/PointF;)V
    //   487: aload_0
    //   488: aload_0
    //   489: getfield scale : F
    //   492: putfield scaleStart : F
    //   495: aload_0
    //   496: fload #6
    //   498: putfield vDistStart : F
    //   501: goto -> 622
    //   504: aload_0
    //   505: getfield sRequestedCenter : Landroid/graphics/PointF;
    //   508: ifnull -> 568
    //   511: aload_0
    //   512: getfield vTranslate : Landroid/graphics/PointF;
    //   515: aload_0
    //   516: invokevirtual getWidth : ()I
    //   519: iconst_2
    //   520: idiv
    //   521: i2f
    //   522: aload_0
    //   523: getfield scale : F
    //   526: aload_0
    //   527: getfield sRequestedCenter : Landroid/graphics/PointF;
    //   530: getfield x : F
    //   533: fmul
    //   534: fsub
    //   535: putfield x : F
    //   538: aload_0
    //   539: getfield vTranslate : Landroid/graphics/PointF;
    //   542: aload_0
    //   543: invokevirtual getHeight : ()I
    //   546: iconst_2
    //   547: idiv
    //   548: i2f
    //   549: aload_0
    //   550: getfield scale : F
    //   553: aload_0
    //   554: getfield sRequestedCenter : Landroid/graphics/PointF;
    //   557: getfield y : F
    //   560: fmul
    //   561: fsub
    //   562: putfield y : F
    //   565: goto -> 622
    //   568: aload_0
    //   569: getfield vTranslate : Landroid/graphics/PointF;
    //   572: aload_0
    //   573: invokevirtual getWidth : ()I
    //   576: iconst_2
    //   577: idiv
    //   578: i2f
    //   579: aload_0
    //   580: getfield scale : F
    //   583: aload_0
    //   584: invokespecial sWidth : ()I
    //   587: iconst_2
    //   588: idiv
    //   589: i2f
    //   590: fmul
    //   591: fsub
    //   592: putfield x : F
    //   595: aload_0
    //   596: getfield vTranslate : Landroid/graphics/PointF;
    //   599: aload_0
    //   600: invokevirtual getHeight : ()I
    //   603: iconst_2
    //   604: idiv
    //   605: i2f
    //   606: aload_0
    //   607: getfield scale : F
    //   610: aload_0
    //   611: invokespecial sHeight : ()I
    //   614: iconst_2
    //   615: idiv
    //   616: i2f
    //   617: fmul
    //   618: fsub
    //   619: putfield y : F
    //   622: aload_0
    //   623: iconst_1
    //   624: invokespecial fitToBounds : (Z)V
    //   627: aload_0
    //   628: aload_0
    //   629: getfield eagerLoadingEnabled : Z
    //   632: invokespecial refreshRequiredTiles : (Z)V
    //   635: goto -> 1626
    //   638: aload_0
    //   639: getfield isQuickScaling : Z
    //   642: ifeq -> 1216
    //   645: aload_0
    //   646: getfield quickScaleVStart : Landroid/graphics/PointF;
    //   649: getfield y : F
    //   652: aload_1
    //   653: invokevirtual getY : ()F
    //   656: fsub
    //   657: invokestatic abs : (F)F
    //   660: fconst_2
    //   661: fmul
    //   662: aload_0
    //   663: getfield quickScaleThreshold : F
    //   666: fadd
    //   667: fstore #5
    //   669: aload_0
    //   670: getfield quickScaleLastDistance : F
    //   673: ldc_w -1.0
    //   676: fcmpl
    //   677: ifne -> 686
    //   680: aload_0
    //   681: fload #5
    //   683: putfield quickScaleLastDistance : F
    //   686: aload_1
    //   687: invokevirtual getY : ()F
    //   690: aload_0
    //   691: getfield quickScaleVLastPoint : Landroid/graphics/PointF;
    //   694: getfield y : F
    //   697: fcmpl
    //   698: ifle -> 704
    //   701: iconst_1
    //   702: istore #14
    //   704: aload_0
    //   705: getfield quickScaleVLastPoint : Landroid/graphics/PointF;
    //   708: fconst_0
    //   709: aload_1
    //   710: invokevirtual getY : ()F
    //   713: invokevirtual set : (FF)V
    //   716: fload #5
    //   718: aload_0
    //   719: getfield quickScaleLastDistance : F
    //   722: fdiv
    //   723: fstore #4
    //   725: fconst_1
    //   726: fstore #6
    //   728: fconst_1
    //   729: fload #4
    //   731: fsub
    //   732: invokestatic abs : (F)F
    //   735: ldc_w 0.5
    //   738: fmul
    //   739: fstore #7
    //   741: fload #7
    //   743: ldc_w 0.03
    //   746: fcmpl
    //   747: ifgt -> 761
    //   750: fload #5
    //   752: fstore #4
    //   754: aload_0
    //   755: getfield quickScaleMoved : Z
    //   758: ifeq -> 1194
    //   761: aload_0
    //   762: iconst_1
    //   763: putfield quickScaleMoved : Z
    //   766: fload #6
    //   768: fstore #4
    //   770: aload_0
    //   771: getfield quickScaleLastDistance : F
    //   774: fconst_0
    //   775: fcmpl
    //   776: ifle -> 799
    //   779: iload #14
    //   781: ifeq -> 793
    //   784: fload #7
    //   786: fconst_1
    //   787: fadd
    //   788: fstore #4
    //   790: goto -> 799
    //   793: fconst_1
    //   794: fload #7
    //   796: fsub
    //   797: fstore #4
    //   799: aload_0
    //   800: getfield scale : F
    //   803: f2d
    //   804: dstore_2
    //   805: aload_0
    //   806: aload_0
    //   807: invokespecial minScale : ()F
    //   810: aload_0
    //   811: getfield maxScale : F
    //   814: aload_0
    //   815: getfield scale : F
    //   818: fload #4
    //   820: fmul
    //   821: invokestatic min : (FF)F
    //   824: invokestatic max : (FF)F
    //   827: putfield scale : F
    //   830: aload_0
    //   831: getfield panEnabled : Z
    //   834: ifeq -> 1068
    //   837: aload_0
    //   838: getfield vCenterStart : Landroid/graphics/PointF;
    //   841: getfield x : F
    //   844: fstore #6
    //   846: aload_0
    //   847: getfield vTranslateStart : Landroid/graphics/PointF;
    //   850: getfield x : F
    //   853: fstore #4
    //   855: aload_0
    //   856: getfield vCenterStart : Landroid/graphics/PointF;
    //   859: getfield y : F
    //   862: fstore #8
    //   864: aload_0
    //   865: getfield vTranslateStart : Landroid/graphics/PointF;
    //   868: getfield y : F
    //   871: fstore #7
    //   873: aload_0
    //   874: getfield scale : F
    //   877: fstore #10
    //   879: aload_0
    //   880: getfield scaleStart : F
    //   883: fstore #11
    //   885: fload #10
    //   887: fload #11
    //   889: fdiv
    //   890: fstore #9
    //   892: fload #10
    //   894: fload #11
    //   896: fdiv
    //   897: fstore #10
    //   899: aload_0
    //   900: getfield vTranslate : Landroid/graphics/PointF;
    //   903: aload_0
    //   904: getfield vCenterStart : Landroid/graphics/PointF;
    //   907: getfield x : F
    //   910: fload #6
    //   912: fload #4
    //   914: fsub
    //   915: fload #9
    //   917: fmul
    //   918: fsub
    //   919: putfield x : F
    //   922: aload_0
    //   923: getfield vTranslate : Landroid/graphics/PointF;
    //   926: aload_0
    //   927: getfield vCenterStart : Landroid/graphics/PointF;
    //   930: getfield y : F
    //   933: fload #8
    //   935: fload #7
    //   937: fsub
    //   938: fload #10
    //   940: fmul
    //   941: fsub
    //   942: putfield y : F
    //   945: aload_0
    //   946: invokespecial sHeight : ()I
    //   949: i2d
    //   950: dload_2
    //   951: dmul
    //   952: aload_0
    //   953: invokevirtual getHeight : ()I
    //   956: i2d
    //   957: dcmpg
    //   958: ifge -> 980
    //   961: aload_0
    //   962: getfield scale : F
    //   965: aload_0
    //   966: invokespecial sHeight : ()I
    //   969: i2f
    //   970: fmul
    //   971: aload_0
    //   972: invokevirtual getHeight : ()I
    //   975: i2f
    //   976: fcmpl
    //   977: ifge -> 1023
    //   980: fload #5
    //   982: fstore #4
    //   984: dload_2
    //   985: aload_0
    //   986: invokespecial sWidth : ()I
    //   989: i2d
    //   990: dmul
    //   991: aload_0
    //   992: invokevirtual getWidth : ()I
    //   995: i2d
    //   996: dcmpg
    //   997: ifge -> 1194
    //   1000: fload #5
    //   1002: fstore #4
    //   1004: aload_0
    //   1005: getfield scale : F
    //   1008: aload_0
    //   1009: invokespecial sWidth : ()I
    //   1012: i2f
    //   1013: fmul
    //   1014: aload_0
    //   1015: invokevirtual getWidth : ()I
    //   1018: i2f
    //   1019: fcmpl
    //   1020: iflt -> 1194
    //   1023: aload_0
    //   1024: iconst_1
    //   1025: invokespecial fitToBounds : (Z)V
    //   1028: aload_0
    //   1029: getfield vCenterStart : Landroid/graphics/PointF;
    //   1032: aload_0
    //   1033: aload_0
    //   1034: getfield quickScaleSCenter : Landroid/graphics/PointF;
    //   1037: invokevirtual sourceToViewCoord : (Landroid/graphics/PointF;)Landroid/graphics/PointF;
    //   1040: invokevirtual set : (Landroid/graphics/PointF;)V
    //   1043: aload_0
    //   1044: getfield vTranslateStart : Landroid/graphics/PointF;
    //   1047: aload_0
    //   1048: getfield vTranslate : Landroid/graphics/PointF;
    //   1051: invokevirtual set : (Landroid/graphics/PointF;)V
    //   1054: aload_0
    //   1055: aload_0
    //   1056: getfield scale : F
    //   1059: putfield scaleStart : F
    //   1062: fconst_0
    //   1063: fstore #4
    //   1065: goto -> 1194
    //   1068: aload_0
    //   1069: getfield sRequestedCenter : Landroid/graphics/PointF;
    //   1072: ifnull -> 1136
    //   1075: aload_0
    //   1076: getfield vTranslate : Landroid/graphics/PointF;
    //   1079: aload_0
    //   1080: invokevirtual getWidth : ()I
    //   1083: iconst_2
    //   1084: idiv
    //   1085: i2f
    //   1086: aload_0
    //   1087: getfield scale : F
    //   1090: aload_0
    //   1091: getfield sRequestedCenter : Landroid/graphics/PointF;
    //   1094: getfield x : F
    //   1097: fmul
    //   1098: fsub
    //   1099: putfield x : F
    //   1102: aload_0
    //   1103: getfield vTranslate : Landroid/graphics/PointF;
    //   1106: aload_0
    //   1107: invokevirtual getHeight : ()I
    //   1110: iconst_2
    //   1111: idiv
    //   1112: i2f
    //   1113: aload_0
    //   1114: getfield scale : F
    //   1117: aload_0
    //   1118: getfield sRequestedCenter : Landroid/graphics/PointF;
    //   1121: getfield y : F
    //   1124: fmul
    //   1125: fsub
    //   1126: putfield y : F
    //   1129: fload #5
    //   1131: fstore #4
    //   1133: goto -> 1194
    //   1136: aload_0
    //   1137: getfield vTranslate : Landroid/graphics/PointF;
    //   1140: aload_0
    //   1141: invokevirtual getWidth : ()I
    //   1144: iconst_2
    //   1145: idiv
    //   1146: i2f
    //   1147: aload_0
    //   1148: getfield scale : F
    //   1151: aload_0
    //   1152: invokespecial sWidth : ()I
    //   1155: iconst_2
    //   1156: idiv
    //   1157: i2f
    //   1158: fmul
    //   1159: fsub
    //   1160: putfield x : F
    //   1163: aload_0
    //   1164: getfield vTranslate : Landroid/graphics/PointF;
    //   1167: aload_0
    //   1168: invokevirtual getHeight : ()I
    //   1171: iconst_2
    //   1172: idiv
    //   1173: i2f
    //   1174: aload_0
    //   1175: getfield scale : F
    //   1178: aload_0
    //   1179: invokespecial sHeight : ()I
    //   1182: iconst_2
    //   1183: idiv
    //   1184: i2f
    //   1185: fmul
    //   1186: fsub
    //   1187: putfield y : F
    //   1190: fload #5
    //   1192: fstore #4
    //   1194: aload_0
    //   1195: fload #4
    //   1197: putfield quickScaleLastDistance : F
    //   1200: aload_0
    //   1201: iconst_1
    //   1202: invokespecial fitToBounds : (Z)V
    //   1205: aload_0
    //   1206: aload_0
    //   1207: getfield eagerLoadingEnabled : Z
    //   1210: invokespecial refreshRequiredTiles : (Z)V
    //   1213: goto -> 1626
    //   1216: aload_0
    //   1217: getfield isZooming : Z
    //   1220: ifne -> 1640
    //   1223: aload_1
    //   1224: invokevirtual getX : ()F
    //   1227: aload_0
    //   1228: getfield vCenterStart : Landroid/graphics/PointF;
    //   1231: getfield x : F
    //   1234: fsub
    //   1235: invokestatic abs : (F)F
    //   1238: fstore #5
    //   1240: aload_1
    //   1241: invokevirtual getY : ()F
    //   1244: aload_0
    //   1245: getfield vCenterStart : Landroid/graphics/PointF;
    //   1248: getfield y : F
    //   1251: fsub
    //   1252: invokestatic abs : (F)F
    //   1255: fstore #7
    //   1257: aload_0
    //   1258: getfield density : F
    //   1261: ldc_w 5.0
    //   1264: fmul
    //   1265: fstore #4
    //   1267: fload #5
    //   1269: fload #4
    //   1271: fcmpl
    //   1272: istore #19
    //   1274: iload #19
    //   1276: ifgt -> 1294
    //   1279: fload #7
    //   1281: fload #4
    //   1283: fcmpl
    //   1284: ifgt -> 1294
    //   1287: aload_0
    //   1288: getfield isPanning : Z
    //   1291: ifeq -> 1640
    //   1294: aload_0
    //   1295: getfield vTranslate : Landroid/graphics/PointF;
    //   1298: aload_0
    //   1299: getfield vTranslateStart : Landroid/graphics/PointF;
    //   1302: getfield x : F
    //   1305: aload_1
    //   1306: invokevirtual getX : ()F
    //   1309: aload_0
    //   1310: getfield vCenterStart : Landroid/graphics/PointF;
    //   1313: getfield x : F
    //   1316: fsub
    //   1317: fadd
    //   1318: putfield x : F
    //   1321: aload_0
    //   1322: getfield vTranslate : Landroid/graphics/PointF;
    //   1325: aload_0
    //   1326: getfield vTranslateStart : Landroid/graphics/PointF;
    //   1329: getfield y : F
    //   1332: aload_1
    //   1333: invokevirtual getY : ()F
    //   1336: aload_0
    //   1337: getfield vCenterStart : Landroid/graphics/PointF;
    //   1340: getfield y : F
    //   1343: fsub
    //   1344: fadd
    //   1345: putfield y : F
    //   1348: aload_0
    //   1349: getfield vTranslate : Landroid/graphics/PointF;
    //   1352: getfield x : F
    //   1355: fstore #8
    //   1357: aload_0
    //   1358: getfield vTranslate : Landroid/graphics/PointF;
    //   1361: getfield y : F
    //   1364: fstore #6
    //   1366: aload_0
    //   1367: iconst_1
    //   1368: invokespecial fitToBounds : (Z)V
    //   1371: fload #8
    //   1373: aload_0
    //   1374: getfield vTranslate : Landroid/graphics/PointF;
    //   1377: getfield x : F
    //   1380: fcmpl
    //   1381: ifeq -> 1390
    //   1384: iconst_1
    //   1385: istore #14
    //   1387: goto -> 1393
    //   1390: iconst_0
    //   1391: istore #14
    //   1393: fload #6
    //   1395: aload_0
    //   1396: getfield vTranslate : Landroid/graphics/PointF;
    //   1399: getfield y : F
    //   1402: fcmpl
    //   1403: ifeq -> 1412
    //   1406: iconst_1
    //   1407: istore #15
    //   1409: goto -> 1415
    //   1412: iconst_0
    //   1413: istore #15
    //   1415: iload #14
    //   1417: ifeq -> 1441
    //   1420: fload #5
    //   1422: fload #7
    //   1424: fcmpl
    //   1425: ifle -> 1441
    //   1428: aload_0
    //   1429: getfield isPanning : Z
    //   1432: ifne -> 1441
    //   1435: iconst_1
    //   1436: istore #16
    //   1438: goto -> 1444
    //   1441: iconst_0
    //   1442: istore #16
    //   1444: iload #15
    //   1446: ifeq -> 1470
    //   1449: fload #7
    //   1451: fload #5
    //   1453: fcmpl
    //   1454: ifle -> 1470
    //   1457: aload_0
    //   1458: getfield isPanning : Z
    //   1461: ifne -> 1470
    //   1464: iconst_1
    //   1465: istore #17
    //   1467: goto -> 1473
    //   1470: iconst_0
    //   1471: istore #17
    //   1473: fload #6
    //   1475: aload_0
    //   1476: getfield vTranslate : Landroid/graphics/PointF;
    //   1479: getfield y : F
    //   1482: fcmpl
    //   1483: ifne -> 1504
    //   1486: fload #7
    //   1488: ldc_w 3.0
    //   1491: fload #4
    //   1493: fmul
    //   1494: fcmpl
    //   1495: ifle -> 1504
    //   1498: iconst_1
    //   1499: istore #18
    //   1501: goto -> 1507
    //   1504: iconst_0
    //   1505: istore #18
    //   1507: iload #16
    //   1509: ifne -> 1547
    //   1512: iload #17
    //   1514: ifne -> 1547
    //   1517: iload #14
    //   1519: ifeq -> 1539
    //   1522: iload #15
    //   1524: ifeq -> 1539
    //   1527: iload #18
    //   1529: ifne -> 1539
    //   1532: aload_0
    //   1533: getfield isPanning : Z
    //   1536: ifeq -> 1547
    //   1539: aload_0
    //   1540: iconst_1
    //   1541: putfield isPanning : Z
    //   1544: goto -> 1578
    //   1547: iload #19
    //   1549: ifgt -> 1560
    //   1552: fload #7
    //   1554: fload #4
    //   1556: fcmpl
    //   1557: ifle -> 1578
    //   1560: aload_0
    //   1561: iconst_0
    //   1562: putfield maxTouchCount : I
    //   1565: aload_0
    //   1566: getfield handler : Landroid/os/Handler;
    //   1569: iconst_1
    //   1570: invokevirtual removeMessages : (I)V
    //   1573: aload_0
    //   1574: iconst_0
    //   1575: invokespecial requestDisallowInterceptTouchEvent : (Z)V
    //   1578: aload_0
    //   1579: getfield panEnabled : Z
    //   1582: ifne -> 1618
    //   1585: aload_0
    //   1586: getfield vTranslate : Landroid/graphics/PointF;
    //   1589: aload_0
    //   1590: getfield vTranslateStart : Landroid/graphics/PointF;
    //   1593: getfield x : F
    //   1596: putfield x : F
    //   1599: aload_0
    //   1600: getfield vTranslate : Landroid/graphics/PointF;
    //   1603: aload_0
    //   1604: getfield vTranslateStart : Landroid/graphics/PointF;
    //   1607: getfield y : F
    //   1610: putfield y : F
    //   1613: aload_0
    //   1614: iconst_0
    //   1615: invokespecial requestDisallowInterceptTouchEvent : (Z)V
    //   1618: aload_0
    //   1619: aload_0
    //   1620: getfield eagerLoadingEnabled : Z
    //   1623: invokespecial refreshRequiredTiles : (Z)V
    //   1626: aload_0
    //   1627: getfield handler : Landroid/os/Handler;
    //   1630: iconst_1
    //   1631: invokevirtual removeMessages : (I)V
    //   1634: aload_0
    //   1635: invokevirtual invalidate : ()V
    //   1638: iconst_1
    //   1639: ireturn
    //   1640: iconst_0
    //   1641: ireturn
    //   1642: aload_0
    //   1643: getfield handler : Landroid/os/Handler;
    //   1646: iconst_1
    //   1647: invokevirtual removeMessages : (I)V
    //   1650: aload_0
    //   1651: getfield isQuickScaling : Z
    //   1654: ifeq -> 1681
    //   1657: aload_0
    //   1658: iconst_0
    //   1659: putfield isQuickScaling : Z
    //   1662: aload_0
    //   1663: getfield quickScaleMoved : Z
    //   1666: ifne -> 1681
    //   1669: aload_0
    //   1670: aload_0
    //   1671: getfield quickScaleSCenter : Landroid/graphics/PointF;
    //   1674: aload_0
    //   1675: getfield vCenterStart : Landroid/graphics/PointF;
    //   1678: invokespecial doubleTapZoom : (Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    //   1681: aload_0
    //   1682: getfield maxTouchCount : I
    //   1685: ifle -> 1822
    //   1688: aload_0
    //   1689: getfield isZooming : Z
    //   1692: istore #20
    //   1694: iload #20
    //   1696: ifne -> 1706
    //   1699: aload_0
    //   1700: getfield isPanning : Z
    //   1703: ifeq -> 1822
    //   1706: iload #20
    //   1708: ifeq -> 1788
    //   1711: iload #15
    //   1713: iconst_2
    //   1714: if_icmpne -> 1788
    //   1717: aload_0
    //   1718: iconst_1
    //   1719: putfield isPanning : Z
    //   1722: aload_0
    //   1723: getfield vTranslateStart : Landroid/graphics/PointF;
    //   1726: aload_0
    //   1727: getfield vTranslate : Landroid/graphics/PointF;
    //   1730: getfield x : F
    //   1733: aload_0
    //   1734: getfield vTranslate : Landroid/graphics/PointF;
    //   1737: getfield y : F
    //   1740: invokevirtual set : (FF)V
    //   1743: aload_1
    //   1744: invokevirtual getActionIndex : ()I
    //   1747: iconst_1
    //   1748: if_icmpne -> 1771
    //   1751: aload_0
    //   1752: getfield vCenterStart : Landroid/graphics/PointF;
    //   1755: aload_1
    //   1756: iconst_0
    //   1757: invokevirtual getX : (I)F
    //   1760: aload_1
    //   1761: iconst_0
    //   1762: invokevirtual getY : (I)F
    //   1765: invokevirtual set : (FF)V
    //   1768: goto -> 1788
    //   1771: aload_0
    //   1772: getfield vCenterStart : Landroid/graphics/PointF;
    //   1775: aload_1
    //   1776: iconst_1
    //   1777: invokevirtual getX : (I)F
    //   1780: aload_1
    //   1781: iconst_1
    //   1782: invokevirtual getY : (I)F
    //   1785: invokevirtual set : (FF)V
    //   1788: iload #15
    //   1790: iconst_3
    //   1791: if_icmpge -> 1799
    //   1794: aload_0
    //   1795: iconst_0
    //   1796: putfield isZooming : Z
    //   1799: iload #15
    //   1801: iconst_2
    //   1802: if_icmpge -> 1815
    //   1805: aload_0
    //   1806: iconst_0
    //   1807: putfield isPanning : Z
    //   1810: aload_0
    //   1811: iconst_0
    //   1812: putfield maxTouchCount : I
    //   1815: aload_0
    //   1816: iconst_1
    //   1817: invokespecial refreshRequiredTiles : (Z)V
    //   1820: iconst_1
    //   1821: ireturn
    //   1822: iload #15
    //   1824: iconst_1
    //   1825: if_icmpne -> 1843
    //   1828: aload_0
    //   1829: iconst_0
    //   1830: putfield isZooming : Z
    //   1833: aload_0
    //   1834: iconst_0
    //   1835: putfield isPanning : Z
    //   1838: aload_0
    //   1839: iconst_0
    //   1840: putfield maxTouchCount : I
    //   1843: iconst_1
    //   1844: ireturn
    //   1845: aload_0
    //   1846: aconst_null
    //   1847: putfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   1850: aload_0
    //   1851: iconst_1
    //   1852: invokespecial requestDisallowInterceptTouchEvent : (Z)V
    //   1855: aload_0
    //   1856: aload_0
    //   1857: getfield maxTouchCount : I
    //   1860: iload #15
    //   1862: invokestatic max : (II)I
    //   1865: putfield maxTouchCount : I
    //   1868: iload #15
    //   1870: iconst_2
    //   1871: if_icmplt -> 1994
    //   1874: aload_0
    //   1875: getfield zoomEnabled : Z
    //   1878: ifeq -> 1978
    //   1881: aload_0
    //   1882: aload_1
    //   1883: iconst_0
    //   1884: invokevirtual getX : (I)F
    //   1887: aload_1
    //   1888: iconst_1
    //   1889: invokevirtual getX : (I)F
    //   1892: aload_1
    //   1893: iconst_0
    //   1894: invokevirtual getY : (I)F
    //   1897: aload_1
    //   1898: iconst_1
    //   1899: invokevirtual getY : (I)F
    //   1902: invokespecial distance : (FFFF)F
    //   1905: fstore #4
    //   1907: aload_0
    //   1908: aload_0
    //   1909: getfield scale : F
    //   1912: putfield scaleStart : F
    //   1915: aload_0
    //   1916: fload #4
    //   1918: putfield vDistStart : F
    //   1921: aload_0
    //   1922: getfield vTranslateStart : Landroid/graphics/PointF;
    //   1925: aload_0
    //   1926: getfield vTranslate : Landroid/graphics/PointF;
    //   1929: getfield x : F
    //   1932: aload_0
    //   1933: getfield vTranslate : Landroid/graphics/PointF;
    //   1936: getfield y : F
    //   1939: invokevirtual set : (FF)V
    //   1942: aload_0
    //   1943: getfield vCenterStart : Landroid/graphics/PointF;
    //   1946: aload_1
    //   1947: iconst_0
    //   1948: invokevirtual getX : (I)F
    //   1951: aload_1
    //   1952: iconst_1
    //   1953: invokevirtual getX : (I)F
    //   1956: fadd
    //   1957: fconst_2
    //   1958: fdiv
    //   1959: aload_1
    //   1960: iconst_0
    //   1961: invokevirtual getY : (I)F
    //   1964: aload_1
    //   1965: iconst_1
    //   1966: invokevirtual getY : (I)F
    //   1969: fadd
    //   1970: fconst_2
    //   1971: fdiv
    //   1972: invokevirtual set : (FF)V
    //   1975: goto -> 1983
    //   1978: aload_0
    //   1979: iconst_0
    //   1980: putfield maxTouchCount : I
    //   1983: aload_0
    //   1984: getfield handler : Landroid/os/Handler;
    //   1987: iconst_1
    //   1988: invokevirtual removeMessages : (I)V
    //   1991: goto -> 2049
    //   1994: aload_0
    //   1995: getfield isQuickScaling : Z
    //   1998: ifne -> 2049
    //   2001: aload_0
    //   2002: getfield vTranslateStart : Landroid/graphics/PointF;
    //   2005: aload_0
    //   2006: getfield vTranslate : Landroid/graphics/PointF;
    //   2009: getfield x : F
    //   2012: aload_0
    //   2013: getfield vTranslate : Landroid/graphics/PointF;
    //   2016: getfield y : F
    //   2019: invokevirtual set : (FF)V
    //   2022: aload_0
    //   2023: getfield vCenterStart : Landroid/graphics/PointF;
    //   2026: aload_1
    //   2027: invokevirtual getX : ()F
    //   2030: aload_1
    //   2031: invokevirtual getY : ()F
    //   2034: invokevirtual set : (FF)V
    //   2037: aload_0
    //   2038: getfield handler : Landroid/os/Handler;
    //   2041: iconst_1
    //   2042: ldc2_w 600
    //   2045: invokevirtual sendEmptyMessageDelayed : (IJ)Z
    //   2048: pop
    //   2049: iconst_1
    //   2050: ireturn
  }
  
  private void preDraw() {
    if (getWidth() != 0 && getHeight() != 0 && this.sWidth > 0 && this.sHeight > 0) {
      if (this.sPendingCenter != null) {
        Float float_ = this.pendingScale;
        if (float_ != null) {
          this.scale = float_.floatValue();
          if (this.vTranslate == null)
            this.vTranslate = new PointF(); 
          this.vTranslate.x = (getWidth() / 2) - this.scale * this.sPendingCenter.x;
          this.vTranslate.y = (getHeight() / 2) - this.scale * this.sPendingCenter.y;
          this.sPendingCenter = null;
          this.pendingScale = null;
          fitToBounds(true);
          refreshRequiredTiles(true);
        } 
      } 
      fitToBounds(false);
    } 
  }
  
  private int px(int paramInt) {
    return (int)(this.density * paramInt);
  }
  
  private void refreshRequiredTiles(boolean paramBoolean) {
    if (this.decoder != null && this.tileMap != null) {
      int i = Math.min(this.fullImageSampleSize, calculateInSampleSize(this.scale));
      Iterator<Map.Entry> iterator = this.tileMap.entrySet().iterator();
      while (iterator.hasNext()) {
        for (Tile tile : ((Map.Entry)iterator.next()).getValue()) {
          if (tile.sampleSize < i || (tile.sampleSize > i && tile.sampleSize != this.fullImageSampleSize)) {
            Tile.access$402(tile, false);
            if (tile.bitmap != null) {
              tile.bitmap.recycle();
              Tile.access$502(tile, null);
            } 
          } 
          if (tile.sampleSize == i) {
            if (tileVisible(tile)) {
              Tile.access$402(tile, true);
              if (!tile.loading && tile.bitmap == null && paramBoolean)
                execute(new TileLoadTask(this, this.decoder, tile)); 
              continue;
            } 
            if (tile.sampleSize != this.fullImageSampleSize) {
              Tile.access$402(tile, false);
              if (tile.bitmap != null) {
                tile.bitmap.recycle();
                Tile.access$502(tile, null);
              } 
            } 
            continue;
          } 
          if (tile.sampleSize == this.fullImageSampleSize)
            Tile.access$402(tile, true); 
        } 
      } 
    } 
  }
  
  private void requestDisallowInterceptTouchEvent(boolean paramBoolean) {
    ViewParent viewParent = getParent();
    if (viewParent != null)
      viewParent.requestDisallowInterceptTouchEvent(paramBoolean); 
  }
  
  private void reset(boolean paramBoolean) {
    debug("reset newImage=" + paramBoolean, new Object[0]);
    this.scale = 0.0F;
    this.scaleStart = 0.0F;
    this.vTranslate = null;
    this.vTranslateStart = null;
    this.vTranslateBefore = null;
    this.pendingScale = Float.valueOf(0.0F);
    this.sPendingCenter = null;
    this.sRequestedCenter = null;
    this.isZooming = false;
    this.isPanning = false;
    this.isQuickScaling = false;
    this.maxTouchCount = 0;
    this.fullImageSampleSize = 0;
    this.vCenterStart = null;
    this.vDistStart = 0.0F;
    this.quickScaleLastDistance = 0.0F;
    this.quickScaleMoved = false;
    this.quickScaleSCenter = null;
    this.quickScaleVLastPoint = null;
    this.quickScaleVStart = null;
    this.anim = null;
    this.satTemp = null;
    this.matrix = null;
    this.sRect = null;
    if (paramBoolean) {
      this.uri = null;
      this.decoderLock.writeLock().lock();
      try {
        ImageRegionDecoder imageRegionDecoder = this.decoder;
        if (imageRegionDecoder != null) {
          imageRegionDecoder.recycle();
          this.decoder = null;
        } 
        this.decoderLock.writeLock().unlock();
        Bitmap bitmap = this.bitmap;
        if (bitmap != null && !this.bitmapIsCached)
          bitmap.recycle(); 
        if (this.bitmap != null && this.bitmapIsCached) {
          OnImageEventListener onImageEventListener = this.onImageEventListener;
          if (onImageEventListener != null)
            onImageEventListener.onPreviewReleased(); 
        } 
        this.sWidth = 0;
        this.sHeight = 0;
        this.sOrientation = 0;
        this.sRegion = null;
        this.pRegion = null;
        this.readySent = false;
        this.imageLoadedSent = false;
        this.bitmap = null;
        this.bitmapIsPreview = false;
      } finally {
        this.decoderLock.writeLock().unlock();
      } 
    } 
    Map<Integer, List<Tile>> map = this.tileMap;
    if (map != null) {
      Iterator<Map.Entry> iterator = map.entrySet().iterator();
      while (iterator.hasNext()) {
        for (Tile tile : ((Map.Entry)iterator.next()).getValue()) {
          Tile.access$402(tile, false);
          if (tile.bitmap != null) {
            tile.bitmap.recycle();
            Tile.access$502(tile, null);
          } 
        } 
      } 
      this.tileMap = null;
    } 
    setGestureDetector(getContext());
  }
  
  private void restoreState(ImageViewState paramImageViewState) {
    if (paramImageViewState != null && VALID_ORIENTATIONS.contains(Integer.valueOf(paramImageViewState.getOrientation()))) {
      this.orientation = paramImageViewState.getOrientation();
      this.pendingScale = Float.valueOf(paramImageViewState.getScale());
      this.sPendingCenter = paramImageViewState.getCenter();
      invalidate();
    } 
  }
  
  private int sHeight() {
    int i = getRequiredRotation();
    return (i == 90 || i == 270) ? this.sWidth : this.sHeight;
  }
  
  private int sWidth() {
    int i = getRequiredRotation();
    return (i == 90 || i == 270) ? this.sHeight : this.sWidth;
  }
  
  private void sendStateChanged(float paramFloat, PointF paramPointF, int paramInt) {
    OnStateChangedListener onStateChangedListener = this.onStateChangedListener;
    if (onStateChangedListener != null) {
      float f = this.scale;
      if (f != paramFloat)
        onStateChangedListener.onScaleChanged(f, paramInt); 
    } 
    if (this.onStateChangedListener != null && !this.vTranslate.equals(paramPointF))
      this.onStateChangedListener.onCenterChanged(getCenter(), paramInt); 
  }
  
  private void setGestureDetector(final Context context) {
    this.detector = new GestureDetector(context, (GestureDetector.OnGestureListener)new GestureDetector.SimpleOnGestureListener() {
          final SubsamplingScaleImageView this$0;
          
          final Context val$context;
          
          public boolean onDoubleTap(MotionEvent param1MotionEvent) {
            if (SubsamplingScaleImageView.this.zoomEnabled && SubsamplingScaleImageView.this.readySent && SubsamplingScaleImageView.this.vTranslate != null) {
              SubsamplingScaleImageView.this.setGestureDetector(context);
              if (SubsamplingScaleImageView.this.quickScaleEnabled) {
                SubsamplingScaleImageView.access$1702(SubsamplingScaleImageView.this, new PointF(param1MotionEvent.getX(), param1MotionEvent.getY()));
                SubsamplingScaleImageView.access$1802(SubsamplingScaleImageView.this, new PointF(SubsamplingScaleImageView.this.vTranslate.x, SubsamplingScaleImageView.this.vTranslate.y));
                SubsamplingScaleImageView subsamplingScaleImageView1 = SubsamplingScaleImageView.this;
                SubsamplingScaleImageView.access$1902(subsamplingScaleImageView1, subsamplingScaleImageView1.scale);
                SubsamplingScaleImageView.access$2002(SubsamplingScaleImageView.this, true);
                SubsamplingScaleImageView.access$902(SubsamplingScaleImageView.this, true);
                SubsamplingScaleImageView.access$2102(SubsamplingScaleImageView.this, -1.0F);
                subsamplingScaleImageView1 = SubsamplingScaleImageView.this;
                SubsamplingScaleImageView.access$2202(subsamplingScaleImageView1, subsamplingScaleImageView1.viewToSourceCoord(subsamplingScaleImageView1.vCenterStart));
                SubsamplingScaleImageView.access$2302(SubsamplingScaleImageView.this, new PointF(param1MotionEvent.getX(), param1MotionEvent.getY()));
                SubsamplingScaleImageView.access$2402(SubsamplingScaleImageView.this, new PointF(SubsamplingScaleImageView.this.quickScaleSCenter.x, SubsamplingScaleImageView.this.quickScaleSCenter.y));
                SubsamplingScaleImageView.access$2502(SubsamplingScaleImageView.this, false);
                return false;
              } 
              SubsamplingScaleImageView subsamplingScaleImageView = SubsamplingScaleImageView.this;
              subsamplingScaleImageView.doubleTapZoom(subsamplingScaleImageView.viewToSourceCoord(new PointF(param1MotionEvent.getX(), param1MotionEvent.getY())), new PointF(param1MotionEvent.getX(), param1MotionEvent.getY()));
              return true;
            } 
            return onDoubleTapEvent(param1MotionEvent);
          }
          
          public boolean onFling(MotionEvent param1MotionEvent1, MotionEvent param1MotionEvent2, float param1Float1, float param1Float2) {
            PointF pointF;
            if (SubsamplingScaleImageView.this.panEnabled && SubsamplingScaleImageView.this.readySent && SubsamplingScaleImageView.this.vTranslate != null && param1MotionEvent1 != null && param1MotionEvent2 != null && (Math.abs(param1MotionEvent1.getX() - param1MotionEvent2.getX()) > 50.0F || Math.abs(param1MotionEvent1.getY() - param1MotionEvent2.getY()) > 50.0F) && (Math.abs(param1Float1) > 500.0F || Math.abs(param1Float2) > 500.0F) && !SubsamplingScaleImageView.this.isZooming) {
              pointF = new PointF(SubsamplingScaleImageView.this.vTranslate.x + param1Float1 * 0.25F, SubsamplingScaleImageView.this.vTranslate.y + param1Float2 * 0.25F);
              param1Float1 = ((SubsamplingScaleImageView.this.getWidth() / 2) - pointF.x) / SubsamplingScaleImageView.this.scale;
              param1Float2 = ((SubsamplingScaleImageView.this.getHeight() / 2) - pointF.y) / SubsamplingScaleImageView.this.scale;
              (new SubsamplingScaleImageView.AnimationBuilder(new PointF(param1Float1, param1Float2))).withEasing(1).withPanLimited(false).withOrigin(3).start();
              return true;
            } 
            return super.onFling((MotionEvent)pointF, param1MotionEvent2, param1Float1, param1Float2);
          }
          
          public boolean onSingleTapConfirmed(MotionEvent param1MotionEvent) {
            SubsamplingScaleImageView.this.performClick();
            return true;
          }
        });
    this.singleDetector = new GestureDetector(context, (GestureDetector.OnGestureListener)new GestureDetector.SimpleOnGestureListener() {
          final SubsamplingScaleImageView this$0;
          
          public boolean onSingleTapConfirmed(MotionEvent param1MotionEvent) {
            SubsamplingScaleImageView.this.performClick();
            return true;
          }
        });
  }
  
  private void setMatrixArray(float[] paramArrayOffloat, float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, float paramFloat5, float paramFloat6, float paramFloat7, float paramFloat8) {
    paramArrayOffloat[0] = paramFloat1;
    paramArrayOffloat[1] = paramFloat2;
    paramArrayOffloat[2] = paramFloat3;
    paramArrayOffloat[3] = paramFloat4;
    paramArrayOffloat[4] = paramFloat5;
    paramArrayOffloat[5] = paramFloat6;
    paramArrayOffloat[6] = paramFloat7;
    paramArrayOffloat[7] = paramFloat8;
  }
  
  public static void setPreferredBitmapConfig(Bitmap.Config paramConfig) {
    preferredBitmapConfig = paramConfig;
  }
  
  private void sourceToViewRect(Rect paramRect1, Rect paramRect2) {
    paramRect2.set((int)sourceToViewX(paramRect1.left), (int)sourceToViewY(paramRect1.top), (int)sourceToViewX(paramRect1.right), (int)sourceToViewY(paramRect1.bottom));
  }
  
  private float sourceToViewX(float paramFloat) {
    PointF pointF = this.vTranslate;
    return (pointF == null) ? Float.NaN : (paramFloat * this.scale + pointF.x);
  }
  
  private float sourceToViewY(float paramFloat) {
    PointF pointF = this.vTranslate;
    return (pointF == null) ? Float.NaN : (paramFloat * this.scale + pointF.y);
  }
  
  private boolean tileVisible(Tile paramTile) {
    boolean bool;
    float f2 = viewToSourceX(0.0F);
    float f1 = viewToSourceX(getWidth());
    float f4 = viewToSourceY(0.0F);
    float f3 = viewToSourceY(getHeight());
    if (f2 <= paramTile.sRect.right && paramTile.sRect.left <= f1 && f4 <= paramTile.sRect.bottom && paramTile.sRect.top <= f3) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private PointF vTranslateForSCenter(float paramFloat1, float paramFloat2, float paramFloat3) {
    int k = getPaddingLeft();
    int m = (getWidth() - getPaddingRight() - getPaddingLeft()) / 2;
    int i = getPaddingTop();
    int j = (getHeight() - getPaddingBottom() - getPaddingTop()) / 2;
    if (this.satTemp == null)
      this.satTemp = new ScaleAndTranslate(0.0F, new PointF(0.0F, 0.0F)); 
    ScaleAndTranslate.access$4702(this.satTemp, paramFloat3);
    this.satTemp.vTranslate.set((k + m) - paramFloat1 * paramFloat3, (i + j) - paramFloat2 * paramFloat3);
    fitToBounds(true, this.satTemp);
    return this.satTemp.vTranslate;
  }
  
  private float viewToSourceX(float paramFloat) {
    PointF pointF = this.vTranslate;
    return (pointF == null) ? Float.NaN : ((paramFloat - pointF.x) / this.scale);
  }
  
  private float viewToSourceY(float paramFloat) {
    PointF pointF = this.vTranslate;
    return (pointF == null) ? Float.NaN : ((paramFloat - pointF.y) / this.scale);
  }
  
  public AnimationBuilder animateCenter(PointF paramPointF) {
    return !isReady() ? null : new AnimationBuilder(paramPointF);
  }
  
  public AnimationBuilder animateScale(float paramFloat) {
    return !isReady() ? null : new AnimationBuilder(paramFloat);
  }
  
  public AnimationBuilder animateScaleAndCenter(float paramFloat, PointF paramPointF) {
    return !isReady() ? null : new AnimationBuilder(paramFloat, paramPointF);
  }
  
  public final int getAppliedOrientation() {
    return getRequiredRotation();
  }
  
  public final PointF getCenter() {
    int i = getWidth() / 2;
    int j = getHeight() / 2;
    return viewToSourceCoord(i, j);
  }
  
  public float getMaxScale() {
    return this.maxScale;
  }
  
  public final float getMinScale() {
    return minScale();
  }
  
  public final int getOrientation() {
    return this.orientation;
  }
  
  public final void getPanRemaining(RectF paramRectF) {
    if (!isReady())
      return; 
    float f2 = this.scale * sWidth();
    float f1 = this.scale * sHeight();
    int i = this.panLimit;
    if (i == 3) {
      paramRectF.top = Math.max(0.0F, -(this.vTranslate.y - (getHeight() / 2)));
      paramRectF.left = Math.max(0.0F, -(this.vTranslate.x - (getWidth() / 2)));
      paramRectF.bottom = Math.max(0.0F, this.vTranslate.y - (getHeight() / 2) - f1);
      paramRectF.right = Math.max(0.0F, this.vTranslate.x - (getWidth() / 2) - f2);
    } else if (i == 2) {
      paramRectF.top = Math.max(0.0F, -(this.vTranslate.y - getHeight()));
      paramRectF.left = Math.max(0.0F, -(this.vTranslate.x - getWidth()));
      paramRectF.bottom = Math.max(0.0F, this.vTranslate.y + f1);
      paramRectF.right = Math.max(0.0F, this.vTranslate.x + f2);
    } else {
      paramRectF.top = Math.max(0.0F, -this.vTranslate.y);
      paramRectF.left = Math.max(0.0F, -this.vTranslate.x);
      paramRectF.bottom = Math.max(0.0F, f1 + this.vTranslate.y - getHeight());
      paramRectF.right = Math.max(0.0F, f2 + this.vTranslate.x - getWidth());
    } 
  }
  
  public final int getSHeight() {
    return this.sHeight;
  }
  
  public final int getSWidth() {
    return this.sWidth;
  }
  
  public final float getScale() {
    return this.scale;
  }
  
  public final ImageViewState getState() {
    return (this.vTranslate != null && this.sWidth > 0 && this.sHeight > 0) ? new ImageViewState(getScale(), getCenter(), getOrientation()) : null;
  }
  
  public boolean hasImage() {
    return (this.uri != null || this.bitmap != null);
  }
  
  public final boolean isImageLoaded() {
    return this.imageLoadedSent;
  }
  
  public final boolean isPanEnabled() {
    return this.panEnabled;
  }
  
  public final boolean isQuickScaleEnabled() {
    return this.quickScaleEnabled;
  }
  
  public final boolean isReady() {
    return this.readySent;
  }
  
  public final boolean isZoomEnabled() {
    return this.zoomEnabled;
  }
  
  protected void onDraw(Canvas paramCanvas) {
    // Byte code:
    //   0: aload_0
    //   1: aload_1
    //   2: invokespecial onDraw : (Landroid/graphics/Canvas;)V
    //   5: aload_0
    //   6: invokespecial createPaints : ()V
    //   9: aload_0
    //   10: getfield sWidth : I
    //   13: ifeq -> 2682
    //   16: aload_0
    //   17: getfield sHeight : I
    //   20: ifeq -> 2682
    //   23: aload_0
    //   24: invokevirtual getWidth : ()I
    //   27: ifeq -> 2682
    //   30: aload_0
    //   31: invokevirtual getHeight : ()I
    //   34: ifne -> 40
    //   37: goto -> 2682
    //   40: aload_0
    //   41: getfield tileMap : Ljava/util/Map;
    //   44: ifnonnull -> 63
    //   47: aload_0
    //   48: getfield decoder : Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;
    //   51: ifnull -> 63
    //   54: aload_0
    //   55: aload_0
    //   56: aload_1
    //   57: invokespecial getMaxBitmapDimensions : (Landroid/graphics/Canvas;)Landroid/graphics/Point;
    //   60: invokespecial initialiseBaseLayer : (Landroid/graphics/Point;)V
    //   63: aload_0
    //   64: invokespecial checkReady : ()Z
    //   67: ifne -> 71
    //   70: return
    //   71: aload_0
    //   72: invokespecial preDraw : ()V
    //   75: aload_0
    //   76: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   79: astore #18
    //   81: aload #18
    //   83: ifnull -> 513
    //   86: aload #18
    //   88: invokestatic access$3100 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    //   91: ifnull -> 513
    //   94: aload_0
    //   95: getfield scale : F
    //   98: fstore_2
    //   99: aload_0
    //   100: getfield vTranslateBefore : Landroid/graphics/PointF;
    //   103: ifnonnull -> 119
    //   106: aload_0
    //   107: new android/graphics/PointF
    //   110: dup
    //   111: fconst_0
    //   112: fconst_0
    //   113: invokespecial <init> : (FF)V
    //   116: putfield vTranslateBefore : Landroid/graphics/PointF;
    //   119: aload_0
    //   120: getfield vTranslateBefore : Landroid/graphics/PointF;
    //   123: aload_0
    //   124: getfield vTranslate : Landroid/graphics/PointF;
    //   127: invokevirtual set : (Landroid/graphics/PointF;)V
    //   130: invokestatic currentTimeMillis : ()J
    //   133: aload_0
    //   134: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   137: invokestatic access$3200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)J
    //   140: lsub
    //   141: lstore #16
    //   143: lload #16
    //   145: aload_0
    //   146: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   149: invokestatic access$3300 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)J
    //   152: lcmp
    //   153: ifle -> 162
    //   156: iconst_1
    //   157: istore #14
    //   159: goto -> 165
    //   162: iconst_0
    //   163: istore #14
    //   165: lload #16
    //   167: aload_0
    //   168: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   171: invokestatic access$3300 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)J
    //   174: invokestatic min : (JJ)J
    //   177: lstore #16
    //   179: aload_0
    //   180: aload_0
    //   181: aload_0
    //   182: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   185: invokestatic access$3400 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)I
    //   188: lload #16
    //   190: aload_0
    //   191: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   194: invokestatic access$3500 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)F
    //   197: aload_0
    //   198: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   201: invokestatic access$3600 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)F
    //   204: aload_0
    //   205: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   208: invokestatic access$3500 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)F
    //   211: fsub
    //   212: aload_0
    //   213: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   216: invokestatic access$3300 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)J
    //   219: invokespecial ease : (IJFFJ)F
    //   222: putfield scale : F
    //   225: aload_0
    //   226: aload_0
    //   227: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   230: invokestatic access$3400 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)I
    //   233: lload #16
    //   235: aload_0
    //   236: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   239: invokestatic access$3100 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    //   242: getfield x : F
    //   245: aload_0
    //   246: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   249: invokestatic access$3700 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    //   252: getfield x : F
    //   255: aload_0
    //   256: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   259: invokestatic access$3100 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    //   262: getfield x : F
    //   265: fsub
    //   266: aload_0
    //   267: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   270: invokestatic access$3300 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)J
    //   273: invokespecial ease : (IJFFJ)F
    //   276: fstore_3
    //   277: aload_0
    //   278: aload_0
    //   279: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   282: invokestatic access$3400 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)I
    //   285: lload #16
    //   287: aload_0
    //   288: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   291: invokestatic access$3100 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    //   294: getfield y : F
    //   297: aload_0
    //   298: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   301: invokestatic access$3700 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    //   304: getfield y : F
    //   307: aload_0
    //   308: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   311: invokestatic access$3100 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    //   314: getfield y : F
    //   317: fsub
    //   318: aload_0
    //   319: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   322: invokestatic access$3300 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)J
    //   325: invokespecial ease : (IJFFJ)F
    //   328: fstore #4
    //   330: aload_0
    //   331: getfield vTranslate : Landroid/graphics/PointF;
    //   334: astore #18
    //   336: aload #18
    //   338: aload #18
    //   340: getfield x : F
    //   343: aload_0
    //   344: aload_0
    //   345: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   348: invokestatic access$3800 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    //   351: getfield x : F
    //   354: invokespecial sourceToViewX : (F)F
    //   357: fload_3
    //   358: fsub
    //   359: fsub
    //   360: putfield x : F
    //   363: aload_0
    //   364: getfield vTranslate : Landroid/graphics/PointF;
    //   367: astore #18
    //   369: aload #18
    //   371: aload #18
    //   373: getfield y : F
    //   376: aload_0
    //   377: aload_0
    //   378: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   381: invokestatic access$3800 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    //   384: getfield y : F
    //   387: invokespecial sourceToViewY : (F)F
    //   390: fload #4
    //   392: fsub
    //   393: fsub
    //   394: putfield y : F
    //   397: iload #14
    //   399: ifne -> 429
    //   402: aload_0
    //   403: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   406: invokestatic access$3500 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)F
    //   409: aload_0
    //   410: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   413: invokestatic access$3600 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)F
    //   416: fcmpl
    //   417: ifne -> 423
    //   420: goto -> 429
    //   423: iconst_0
    //   424: istore #15
    //   426: goto -> 432
    //   429: iconst_1
    //   430: istore #15
    //   432: aload_0
    //   433: iload #15
    //   435: invokespecial fitToBounds : (Z)V
    //   438: aload_0
    //   439: fload_2
    //   440: aload_0
    //   441: getfield vTranslateBefore : Landroid/graphics/PointF;
    //   444: aload_0
    //   445: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   448: invokestatic access$3900 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)I
    //   451: invokespecial sendStateChanged : (FLandroid/graphics/PointF;I)V
    //   454: aload_0
    //   455: iload #14
    //   457: invokespecial refreshRequiredTiles : (Z)V
    //   460: iload #14
    //   462: ifeq -> 509
    //   465: aload_0
    //   466: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   469: invokestatic access$2800 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;
    //   472: ifnull -> 504
    //   475: aload_0
    //   476: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   479: invokestatic access$2800 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnAnimationEventListener;
    //   482: invokeinterface onComplete : ()V
    //   487: goto -> 504
    //   490: astore #18
    //   492: getstatic com/davemorrissey/labs/subscaleview/SubsamplingScaleImageView.TAG : Ljava/lang/String;
    //   495: ldc_w 'Error thrown by animation listener'
    //   498: aload #18
    //   500: invokestatic w : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   503: pop
    //   504: aload_0
    //   505: aconst_null
    //   506: putfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   509: aload_0
    //   510: invokevirtual invalidate : ()V
    //   513: aload_0
    //   514: getfield tileMap : Ljava/util/Map;
    //   517: astore #18
    //   519: bipush #90
    //   521: istore #7
    //   523: sipush #180
    //   526: istore #6
    //   528: bipush #15
    //   530: istore #9
    //   532: aload #18
    //   534: ifnull -> 1617
    //   537: aload_0
    //   538: invokespecial isBaseLayerReady : ()Z
    //   541: ifeq -> 1617
    //   544: aload_0
    //   545: getfield fullImageSampleSize : I
    //   548: aload_0
    //   549: aload_0
    //   550: getfield scale : F
    //   553: invokespecial calculateInSampleSize : (F)I
    //   556: invokestatic min : (II)I
    //   559: istore #13
    //   561: aload_0
    //   562: getfield tileMap : Ljava/util/Map;
    //   565: invokeinterface entrySet : ()Ljava/util/Set;
    //   570: invokeinterface iterator : ()Ljava/util/Iterator;
    //   575: astore #18
    //   577: iconst_0
    //   578: istore #8
    //   580: aload #18
    //   582: invokeinterface hasNext : ()Z
    //   587: ifeq -> 697
    //   590: aload #18
    //   592: invokeinterface next : ()Ljava/lang/Object;
    //   597: checkcast java/util/Map$Entry
    //   600: astore #19
    //   602: aload #19
    //   604: invokeinterface getKey : ()Ljava/lang/Object;
    //   609: checkcast java/lang/Integer
    //   612: invokevirtual intValue : ()I
    //   615: iload #13
    //   617: if_icmpne -> 580
    //   620: aload #19
    //   622: invokeinterface getValue : ()Ljava/lang/Object;
    //   627: checkcast java/util/List
    //   630: invokeinterface iterator : ()Ljava/util/Iterator;
    //   635: astore #19
    //   637: iload #8
    //   639: istore #5
    //   641: iload #5
    //   643: istore #8
    //   645: aload #19
    //   647: invokeinterface hasNext : ()Z
    //   652: ifeq -> 580
    //   655: aload #19
    //   657: invokeinterface next : ()Ljava/lang/Object;
    //   662: checkcast com/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile
    //   665: astore #20
    //   667: aload #20
    //   669: invokestatic access$400 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Z
    //   672: ifeq -> 641
    //   675: aload #20
    //   677: invokestatic access$4000 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Z
    //   680: ifne -> 691
    //   683: aload #20
    //   685: invokestatic access$500 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    //   688: ifnonnull -> 641
    //   691: iconst_1
    //   692: istore #5
    //   694: goto -> 641
    //   697: aload_0
    //   698: getfield tileMap : Ljava/util/Map;
    //   701: invokeinterface entrySet : ()Ljava/util/Set;
    //   706: invokeinterface iterator : ()Ljava/util/Iterator;
    //   711: astore #18
    //   713: iload #9
    //   715: istore #5
    //   717: aload #18
    //   719: invokeinterface hasNext : ()Z
    //   724: ifeq -> 1614
    //   727: aload #18
    //   729: invokeinterface next : ()Ljava/lang/Object;
    //   734: checkcast java/util/Map$Entry
    //   737: astore #19
    //   739: aload #19
    //   741: invokeinterface getKey : ()Ljava/lang/Object;
    //   746: checkcast java/lang/Integer
    //   749: invokevirtual intValue : ()I
    //   752: iload #13
    //   754: if_icmpeq -> 784
    //   757: iload #5
    //   759: istore #12
    //   761: iload #6
    //   763: istore #10
    //   765: iload #7
    //   767: istore #11
    //   769: iload #8
    //   771: istore #9
    //   773: iload #8
    //   775: ifeq -> 781
    //   778: goto -> 784
    //   781: goto -> 1595
    //   784: aload #19
    //   786: invokeinterface getValue : ()Ljava/lang/Object;
    //   791: checkcast java/util/List
    //   794: invokeinterface iterator : ()Ljava/util/Iterator;
    //   799: astore #19
    //   801: iload #5
    //   803: istore #12
    //   805: iload #6
    //   807: istore #10
    //   809: iload #7
    //   811: istore #11
    //   813: iload #8
    //   815: istore #9
    //   817: aload #19
    //   819: invokeinterface hasNext : ()Z
    //   824: ifeq -> 781
    //   827: aload #19
    //   829: invokeinterface next : ()Ljava/lang/Object;
    //   834: checkcast com/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile
    //   837: astore #20
    //   839: aload_0
    //   840: aload #20
    //   842: invokestatic access$4100 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   845: aload #20
    //   847: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   850: invokespecial sourceToViewRect : (Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    //   853: aload #20
    //   855: invokestatic access$4000 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Z
    //   858: ifne -> 1385
    //   861: aload #20
    //   863: invokestatic access$500 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    //   866: ifnull -> 1385
    //   869: aload_0
    //   870: getfield tileBgPaint : Landroid/graphics/Paint;
    //   873: ifnull -> 889
    //   876: aload_1
    //   877: aload #20
    //   879: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   882: aload_0
    //   883: getfield tileBgPaint : Landroid/graphics/Paint;
    //   886: invokevirtual drawRect : (Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    //   889: aload_0
    //   890: getfield matrix : Landroid/graphics/Matrix;
    //   893: ifnonnull -> 907
    //   896: aload_0
    //   897: new android/graphics/Matrix
    //   900: dup
    //   901: invokespecial <init> : ()V
    //   904: putfield matrix : Landroid/graphics/Matrix;
    //   907: aload_0
    //   908: getfield matrix : Landroid/graphics/Matrix;
    //   911: invokevirtual reset : ()V
    //   914: aload_0
    //   915: aload_0
    //   916: getfield srcArray : [F
    //   919: fconst_0
    //   920: fconst_0
    //   921: aload #20
    //   923: invokestatic access$500 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    //   926: invokevirtual getWidth : ()I
    //   929: i2f
    //   930: fconst_0
    //   931: aload #20
    //   933: invokestatic access$500 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    //   936: invokevirtual getWidth : ()I
    //   939: i2f
    //   940: aload #20
    //   942: invokestatic access$500 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    //   945: invokevirtual getHeight : ()I
    //   948: i2f
    //   949: fconst_0
    //   950: aload #20
    //   952: invokestatic access$500 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    //   955: invokevirtual getHeight : ()I
    //   958: i2f
    //   959: invokespecial setMatrixArray : ([FFFFFFFFF)V
    //   962: aload_0
    //   963: invokespecial getRequiredRotation : ()I
    //   966: ifne -> 1052
    //   969: aload_0
    //   970: aload_0
    //   971: getfield dstArray : [F
    //   974: aload #20
    //   976: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   979: getfield left : I
    //   982: i2f
    //   983: aload #20
    //   985: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   988: getfield top : I
    //   991: i2f
    //   992: aload #20
    //   994: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   997: getfield right : I
    //   1000: i2f
    //   1001: aload #20
    //   1003: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1006: getfield top : I
    //   1009: i2f
    //   1010: aload #20
    //   1012: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1015: getfield right : I
    //   1018: i2f
    //   1019: aload #20
    //   1021: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1024: getfield bottom : I
    //   1027: i2f
    //   1028: aload #20
    //   1030: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1033: getfield left : I
    //   1036: i2f
    //   1037: aload #20
    //   1039: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1042: getfield bottom : I
    //   1045: i2f
    //   1046: invokespecial setMatrixArray : ([FFFFFFFFF)V
    //   1049: goto -> 1326
    //   1052: aload_0
    //   1053: invokespecial getRequiredRotation : ()I
    //   1056: iload #7
    //   1058: if_icmpne -> 1144
    //   1061: aload_0
    //   1062: aload_0
    //   1063: getfield dstArray : [F
    //   1066: aload #20
    //   1068: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1071: getfield right : I
    //   1074: i2f
    //   1075: aload #20
    //   1077: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1080: getfield top : I
    //   1083: i2f
    //   1084: aload #20
    //   1086: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1089: getfield right : I
    //   1092: i2f
    //   1093: aload #20
    //   1095: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1098: getfield bottom : I
    //   1101: i2f
    //   1102: aload #20
    //   1104: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1107: getfield left : I
    //   1110: i2f
    //   1111: aload #20
    //   1113: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1116: getfield bottom : I
    //   1119: i2f
    //   1120: aload #20
    //   1122: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1125: getfield left : I
    //   1128: i2f
    //   1129: aload #20
    //   1131: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1134: getfield top : I
    //   1137: i2f
    //   1138: invokespecial setMatrixArray : ([FFFFFFFFF)V
    //   1141: goto -> 1326
    //   1144: aload_0
    //   1145: invokespecial getRequiredRotation : ()I
    //   1148: iload #6
    //   1150: if_icmpne -> 1236
    //   1153: aload_0
    //   1154: aload_0
    //   1155: getfield dstArray : [F
    //   1158: aload #20
    //   1160: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1163: getfield right : I
    //   1166: i2f
    //   1167: aload #20
    //   1169: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1172: getfield bottom : I
    //   1175: i2f
    //   1176: aload #20
    //   1178: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1181: getfield left : I
    //   1184: i2f
    //   1185: aload #20
    //   1187: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1190: getfield bottom : I
    //   1193: i2f
    //   1194: aload #20
    //   1196: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1199: getfield left : I
    //   1202: i2f
    //   1203: aload #20
    //   1205: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1208: getfield top : I
    //   1211: i2f
    //   1212: aload #20
    //   1214: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1217: getfield right : I
    //   1220: i2f
    //   1221: aload #20
    //   1223: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1226: getfield top : I
    //   1229: i2f
    //   1230: invokespecial setMatrixArray : ([FFFFFFFFF)V
    //   1233: goto -> 1326
    //   1236: aload_0
    //   1237: invokespecial getRequiredRotation : ()I
    //   1240: sipush #270
    //   1243: if_icmpne -> 1326
    //   1246: aload_0
    //   1247: aload_0
    //   1248: getfield dstArray : [F
    //   1251: aload #20
    //   1253: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1256: getfield left : I
    //   1259: i2f
    //   1260: aload #20
    //   1262: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1265: getfield bottom : I
    //   1268: i2f
    //   1269: aload #20
    //   1271: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1274: getfield left : I
    //   1277: i2f
    //   1278: aload #20
    //   1280: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1283: getfield top : I
    //   1286: i2f
    //   1287: aload #20
    //   1289: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1292: getfield right : I
    //   1295: i2f
    //   1296: aload #20
    //   1298: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1301: getfield top : I
    //   1304: i2f
    //   1305: aload #20
    //   1307: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1310: getfield right : I
    //   1313: i2f
    //   1314: aload #20
    //   1316: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1319: getfield bottom : I
    //   1322: i2f
    //   1323: invokespecial setMatrixArray : ([FFFFFFFFF)V
    //   1326: aload_0
    //   1327: getfield matrix : Landroid/graphics/Matrix;
    //   1330: aload_0
    //   1331: getfield srcArray : [F
    //   1334: iconst_0
    //   1335: aload_0
    //   1336: getfield dstArray : [F
    //   1339: iconst_0
    //   1340: iconst_4
    //   1341: invokevirtual setPolyToPoly : ([FI[FII)Z
    //   1344: pop
    //   1345: aload_1
    //   1346: aload #20
    //   1348: invokestatic access$500 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Bitmap;
    //   1351: aload_0
    //   1352: getfield matrix : Landroid/graphics/Matrix;
    //   1355: aload_0
    //   1356: getfield bitmapPaint : Landroid/graphics/Paint;
    //   1359: invokevirtual drawBitmap : (Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
    //   1362: aload_0
    //   1363: getfield debug : Z
    //   1366: ifeq -> 1442
    //   1369: aload_1
    //   1370: aload #20
    //   1372: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1375: aload_0
    //   1376: getfield debugLinePaint : Landroid/graphics/Paint;
    //   1379: invokevirtual drawRect : (Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    //   1382: goto -> 1442
    //   1385: aload #20
    //   1387: invokestatic access$4000 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Z
    //   1390: ifeq -> 1442
    //   1393: aload_0
    //   1394: getfield debug : Z
    //   1397: ifeq -> 1442
    //   1400: aload_1
    //   1401: ldc_w 'LOADING'
    //   1404: aload #20
    //   1406: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1409: getfield left : I
    //   1412: aload_0
    //   1413: iconst_5
    //   1414: invokespecial px : (I)I
    //   1417: iadd
    //   1418: i2f
    //   1419: aload #20
    //   1421: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1424: getfield top : I
    //   1427: aload_0
    //   1428: bipush #35
    //   1430: invokespecial px : (I)I
    //   1433: iadd
    //   1434: i2f
    //   1435: aload_0
    //   1436: getfield debugTextPaint : Landroid/graphics/Paint;
    //   1439: invokevirtual drawText : (Ljava/lang/String;FFLandroid/graphics/Paint;)V
    //   1442: aload #20
    //   1444: invokestatic access$400 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Z
    //   1447: ifeq -> 1588
    //   1450: aload_0
    //   1451: getfield debug : Z
    //   1454: ifeq -> 1588
    //   1457: aload_1
    //   1458: new java/lang/StringBuilder
    //   1461: dup
    //   1462: ldc_w 'ISS '
    //   1465: invokespecial <init> : (Ljava/lang/String;)V
    //   1468: aload #20
    //   1470: invokestatic access$4300 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)I
    //   1473: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   1476: ldc_w ' RECT '
    //   1479: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   1482: aload #20
    //   1484: invokestatic access$4100 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1487: getfield top : I
    //   1490: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   1493: ldc_w ','
    //   1496: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   1499: aload #20
    //   1501: invokestatic access$4100 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1504: getfield left : I
    //   1507: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   1510: ldc_w ','
    //   1513: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   1516: aload #20
    //   1518: invokestatic access$4100 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1521: getfield bottom : I
    //   1524: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   1527: ldc_w ','
    //   1530: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   1533: aload #20
    //   1535: invokestatic access$4100 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1538: getfield right : I
    //   1541: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   1544: invokevirtual toString : ()Ljava/lang/String;
    //   1547: aload #20
    //   1549: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1552: getfield left : I
    //   1555: aload_0
    //   1556: iconst_5
    //   1557: invokespecial px : (I)I
    //   1560: iadd
    //   1561: i2f
    //   1562: aload #20
    //   1564: invokestatic access$4200 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Tile;)Landroid/graphics/Rect;
    //   1567: getfield top : I
    //   1570: aload_0
    //   1571: bipush #15
    //   1573: invokespecial px : (I)I
    //   1576: iadd
    //   1577: i2f
    //   1578: aload_0
    //   1579: getfield debugTextPaint : Landroid/graphics/Paint;
    //   1582: invokevirtual drawText : (Ljava/lang/String;FFLandroid/graphics/Paint;)V
    //   1585: goto -> 1588
    //   1588: bipush #15
    //   1590: istore #5
    //   1592: goto -> 801
    //   1595: iload #12
    //   1597: istore #5
    //   1599: iload #11
    //   1601: istore #7
    //   1603: iload #10
    //   1605: istore #6
    //   1607: iload #9
    //   1609: istore #8
    //   1611: goto -> 717
    //   1614: goto -> 2002
    //   1617: bipush #15
    //   1619: istore #6
    //   1621: aload_0
    //   1622: getfield bitmap : Landroid/graphics/Bitmap;
    //   1625: astore #18
    //   1627: iload #6
    //   1629: istore #5
    //   1631: aload #18
    //   1633: ifnull -> 2002
    //   1636: aload_0
    //   1637: getfield scale : F
    //   1640: fstore_3
    //   1641: aload_0
    //   1642: getfield bitmapIsPreview : Z
    //   1645: ifeq -> 1686
    //   1648: fload_3
    //   1649: aload_0
    //   1650: getfield sWidth : I
    //   1653: i2f
    //   1654: aload #18
    //   1656: invokevirtual getWidth : ()I
    //   1659: i2f
    //   1660: fdiv
    //   1661: fmul
    //   1662: fstore_3
    //   1663: aload_0
    //   1664: getfield scale : F
    //   1667: aload_0
    //   1668: getfield sHeight : I
    //   1671: i2f
    //   1672: aload_0
    //   1673: getfield bitmap : Landroid/graphics/Bitmap;
    //   1676: invokevirtual getHeight : ()I
    //   1679: i2f
    //   1680: fdiv
    //   1681: fmul
    //   1682: fstore_2
    //   1683: goto -> 1688
    //   1686: fload_3
    //   1687: fstore_2
    //   1688: aload_0
    //   1689: getfield matrix : Landroid/graphics/Matrix;
    //   1692: ifnonnull -> 1706
    //   1695: aload_0
    //   1696: new android/graphics/Matrix
    //   1699: dup
    //   1700: invokespecial <init> : ()V
    //   1703: putfield matrix : Landroid/graphics/Matrix;
    //   1706: aload_0
    //   1707: getfield matrix : Landroid/graphics/Matrix;
    //   1710: invokevirtual reset : ()V
    //   1713: aload_0
    //   1714: getfield matrix : Landroid/graphics/Matrix;
    //   1717: fload_3
    //   1718: fload_2
    //   1719: invokevirtual postScale : (FF)Z
    //   1722: pop
    //   1723: aload_0
    //   1724: getfield matrix : Landroid/graphics/Matrix;
    //   1727: aload_0
    //   1728: invokespecial getRequiredRotation : ()I
    //   1731: i2f
    //   1732: invokevirtual postRotate : (F)Z
    //   1735: pop
    //   1736: aload_0
    //   1737: getfield matrix : Landroid/graphics/Matrix;
    //   1740: aload_0
    //   1741: getfield vTranslate : Landroid/graphics/PointF;
    //   1744: getfield x : F
    //   1747: aload_0
    //   1748: getfield vTranslate : Landroid/graphics/PointF;
    //   1751: getfield y : F
    //   1754: invokevirtual postTranslate : (FF)Z
    //   1757: pop
    //   1758: aload_0
    //   1759: invokespecial getRequiredRotation : ()I
    //   1762: sipush #180
    //   1765: if_icmpne -> 1802
    //   1768: aload_0
    //   1769: getfield matrix : Landroid/graphics/Matrix;
    //   1772: astore #18
    //   1774: aload_0
    //   1775: getfield scale : F
    //   1778: fstore_2
    //   1779: aload #18
    //   1781: aload_0
    //   1782: getfield sWidth : I
    //   1785: i2f
    //   1786: fload_2
    //   1787: fmul
    //   1788: fload_2
    //   1789: aload_0
    //   1790: getfield sHeight : I
    //   1793: i2f
    //   1794: fmul
    //   1795: invokevirtual postTranslate : (FF)Z
    //   1798: pop
    //   1799: goto -> 1862
    //   1802: aload_0
    //   1803: invokespecial getRequiredRotation : ()I
    //   1806: bipush #90
    //   1808: if_icmpne -> 1833
    //   1811: aload_0
    //   1812: getfield matrix : Landroid/graphics/Matrix;
    //   1815: aload_0
    //   1816: getfield scale : F
    //   1819: aload_0
    //   1820: getfield sHeight : I
    //   1823: i2f
    //   1824: fmul
    //   1825: fconst_0
    //   1826: invokevirtual postTranslate : (FF)Z
    //   1829: pop
    //   1830: goto -> 1862
    //   1833: aload_0
    //   1834: invokespecial getRequiredRotation : ()I
    //   1837: sipush #270
    //   1840: if_icmpne -> 1862
    //   1843: aload_0
    //   1844: getfield matrix : Landroid/graphics/Matrix;
    //   1847: fconst_0
    //   1848: aload_0
    //   1849: getfield scale : F
    //   1852: aload_0
    //   1853: getfield sWidth : I
    //   1856: i2f
    //   1857: fmul
    //   1858: invokevirtual postTranslate : (FF)Z
    //   1861: pop
    //   1862: aload_0
    //   1863: getfield tileBgPaint : Landroid/graphics/Paint;
    //   1866: ifnull -> 1982
    //   1869: aload_0
    //   1870: getfield sRect : Landroid/graphics/RectF;
    //   1873: ifnonnull -> 1887
    //   1876: aload_0
    //   1877: new android/graphics/RectF
    //   1880: dup
    //   1881: invokespecial <init> : ()V
    //   1884: putfield sRect : Landroid/graphics/RectF;
    //   1887: aload_0
    //   1888: getfield sRect : Landroid/graphics/RectF;
    //   1891: astore #18
    //   1893: aload_0
    //   1894: getfield bitmapIsPreview : Z
    //   1897: ifeq -> 1912
    //   1900: aload_0
    //   1901: getfield bitmap : Landroid/graphics/Bitmap;
    //   1904: invokevirtual getWidth : ()I
    //   1907: istore #5
    //   1909: goto -> 1918
    //   1912: aload_0
    //   1913: getfield sWidth : I
    //   1916: istore #5
    //   1918: iload #5
    //   1920: i2f
    //   1921: fstore_2
    //   1922: aload_0
    //   1923: getfield bitmapIsPreview : Z
    //   1926: ifeq -> 1941
    //   1929: aload_0
    //   1930: getfield bitmap : Landroid/graphics/Bitmap;
    //   1933: invokevirtual getHeight : ()I
    //   1936: istore #5
    //   1938: goto -> 1947
    //   1941: aload_0
    //   1942: getfield sHeight : I
    //   1945: istore #5
    //   1947: aload #18
    //   1949: fconst_0
    //   1950: fconst_0
    //   1951: fload_2
    //   1952: iload #5
    //   1954: i2f
    //   1955: invokevirtual set : (FFFF)V
    //   1958: aload_0
    //   1959: getfield matrix : Landroid/graphics/Matrix;
    //   1962: aload_0
    //   1963: getfield sRect : Landroid/graphics/RectF;
    //   1966: invokevirtual mapRect : (Landroid/graphics/RectF;)Z
    //   1969: pop
    //   1970: aload_1
    //   1971: aload_0
    //   1972: getfield sRect : Landroid/graphics/RectF;
    //   1975: aload_0
    //   1976: getfield tileBgPaint : Landroid/graphics/Paint;
    //   1979: invokevirtual drawRect : (Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    //   1982: aload_1
    //   1983: aload_0
    //   1984: getfield bitmap : Landroid/graphics/Bitmap;
    //   1987: aload_0
    //   1988: getfield matrix : Landroid/graphics/Matrix;
    //   1991: aload_0
    //   1992: getfield bitmapPaint : Landroid/graphics/Paint;
    //   1995: invokevirtual drawBitmap : (Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
    //   1998: iload #6
    //   2000: istore #5
    //   2002: aload_0
    //   2003: getfield debug : Z
    //   2006: ifeq -> 2682
    //   2009: aload_1
    //   2010: new java/lang/StringBuilder
    //   2013: dup
    //   2014: ldc_w 'Scale: '
    //   2017: invokespecial <init> : (Ljava/lang/String;)V
    //   2020: getstatic java/util/Locale.ENGLISH : Ljava/util/Locale;
    //   2023: ldc_w '%.2f'
    //   2026: iconst_1
    //   2027: anewarray java/lang/Object
    //   2030: dup
    //   2031: iconst_0
    //   2032: aload_0
    //   2033: getfield scale : F
    //   2036: invokestatic valueOf : (F)Ljava/lang/Float;
    //   2039: aastore
    //   2040: invokestatic format : (Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    //   2043: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   2046: ldc_w ' ('
    //   2049: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   2052: getstatic java/util/Locale.ENGLISH : Ljava/util/Locale;
    //   2055: ldc_w '%.2f'
    //   2058: iconst_1
    //   2059: anewarray java/lang/Object
    //   2062: dup
    //   2063: iconst_0
    //   2064: aload_0
    //   2065: invokespecial minScale : ()F
    //   2068: invokestatic valueOf : (F)Ljava/lang/Float;
    //   2071: aastore
    //   2072: invokestatic format : (Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    //   2075: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   2078: ldc_w ' - '
    //   2081: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   2084: getstatic java/util/Locale.ENGLISH : Ljava/util/Locale;
    //   2087: ldc_w '%.2f'
    //   2090: iconst_1
    //   2091: anewarray java/lang/Object
    //   2094: dup
    //   2095: iconst_0
    //   2096: aload_0
    //   2097: getfield maxScale : F
    //   2100: invokestatic valueOf : (F)Ljava/lang/Float;
    //   2103: aastore
    //   2104: invokestatic format : (Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    //   2107: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   2110: ldc_w ')'
    //   2113: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   2116: invokevirtual toString : ()Ljava/lang/String;
    //   2119: aload_0
    //   2120: iconst_5
    //   2121: invokespecial px : (I)I
    //   2124: i2f
    //   2125: aload_0
    //   2126: iload #5
    //   2128: invokespecial px : (I)I
    //   2131: i2f
    //   2132: aload_0
    //   2133: getfield debugTextPaint : Landroid/graphics/Paint;
    //   2136: invokevirtual drawText : (Ljava/lang/String;FFLandroid/graphics/Paint;)V
    //   2139: aload_1
    //   2140: new java/lang/StringBuilder
    //   2143: dup
    //   2144: ldc_w 'Translate: '
    //   2147: invokespecial <init> : (Ljava/lang/String;)V
    //   2150: getstatic java/util/Locale.ENGLISH : Ljava/util/Locale;
    //   2153: ldc_w '%.2f'
    //   2156: iconst_1
    //   2157: anewarray java/lang/Object
    //   2160: dup
    //   2161: iconst_0
    //   2162: aload_0
    //   2163: getfield vTranslate : Landroid/graphics/PointF;
    //   2166: getfield x : F
    //   2169: invokestatic valueOf : (F)Ljava/lang/Float;
    //   2172: aastore
    //   2173: invokestatic format : (Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    //   2176: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   2179: ldc_w ':'
    //   2182: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   2185: getstatic java/util/Locale.ENGLISH : Ljava/util/Locale;
    //   2188: ldc_w '%.2f'
    //   2191: iconst_1
    //   2192: anewarray java/lang/Object
    //   2195: dup
    //   2196: iconst_0
    //   2197: aload_0
    //   2198: getfield vTranslate : Landroid/graphics/PointF;
    //   2201: getfield y : F
    //   2204: invokestatic valueOf : (F)Ljava/lang/Float;
    //   2207: aastore
    //   2208: invokestatic format : (Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    //   2211: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   2214: invokevirtual toString : ()Ljava/lang/String;
    //   2217: aload_0
    //   2218: iconst_5
    //   2219: invokespecial px : (I)I
    //   2222: i2f
    //   2223: aload_0
    //   2224: bipush #30
    //   2226: invokespecial px : (I)I
    //   2229: i2f
    //   2230: aload_0
    //   2231: getfield debugTextPaint : Landroid/graphics/Paint;
    //   2234: invokevirtual drawText : (Ljava/lang/String;FFLandroid/graphics/Paint;)V
    //   2237: aload_0
    //   2238: invokevirtual getCenter : ()Landroid/graphics/PointF;
    //   2241: astore #18
    //   2243: aload_1
    //   2244: new java/lang/StringBuilder
    //   2247: dup
    //   2248: ldc_w 'Source center: '
    //   2251: invokespecial <init> : (Ljava/lang/String;)V
    //   2254: getstatic java/util/Locale.ENGLISH : Ljava/util/Locale;
    //   2257: ldc_w '%.2f'
    //   2260: iconst_1
    //   2261: anewarray java/lang/Object
    //   2264: dup
    //   2265: iconst_0
    //   2266: aload #18
    //   2268: getfield x : F
    //   2271: invokestatic valueOf : (F)Ljava/lang/Float;
    //   2274: aastore
    //   2275: invokestatic format : (Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    //   2278: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   2281: ldc_w ':'
    //   2284: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   2287: getstatic java/util/Locale.ENGLISH : Ljava/util/Locale;
    //   2290: ldc_w '%.2f'
    //   2293: iconst_1
    //   2294: anewarray java/lang/Object
    //   2297: dup
    //   2298: iconst_0
    //   2299: aload #18
    //   2301: getfield y : F
    //   2304: invokestatic valueOf : (F)Ljava/lang/Float;
    //   2307: aastore
    //   2308: invokestatic format : (Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    //   2311: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   2314: invokevirtual toString : ()Ljava/lang/String;
    //   2317: aload_0
    //   2318: iconst_5
    //   2319: invokespecial px : (I)I
    //   2322: i2f
    //   2323: aload_0
    //   2324: bipush #45
    //   2326: invokespecial px : (I)I
    //   2329: i2f
    //   2330: aload_0
    //   2331: getfield debugTextPaint : Landroid/graphics/Paint;
    //   2334: invokevirtual drawText : (Ljava/lang/String;FFLandroid/graphics/Paint;)V
    //   2337: aload_0
    //   2338: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   2341: astore #18
    //   2343: aload #18
    //   2345: ifnull -> 2519
    //   2348: aload_0
    //   2349: aload #18
    //   2351: invokestatic access$4400 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    //   2354: invokevirtual sourceToViewCoord : (Landroid/graphics/PointF;)Landroid/graphics/PointF;
    //   2357: astore #18
    //   2359: aload_0
    //   2360: aload_0
    //   2361: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   2364: invokestatic access$4500 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    //   2367: invokevirtual sourceToViewCoord : (Landroid/graphics/PointF;)Landroid/graphics/PointF;
    //   2370: astore #20
    //   2372: aload_0
    //   2373: aload_0
    //   2374: getfield anim : Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;
    //   2377: invokestatic access$3800 : (Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$Anim;)Landroid/graphics/PointF;
    //   2380: invokevirtual sourceToViewCoord : (Landroid/graphics/PointF;)Landroid/graphics/PointF;
    //   2383: astore #19
    //   2385: aload_1
    //   2386: aload #18
    //   2388: getfield x : F
    //   2391: aload #18
    //   2393: getfield y : F
    //   2396: aload_0
    //   2397: bipush #10
    //   2399: invokespecial px : (I)I
    //   2402: i2f
    //   2403: aload_0
    //   2404: getfield debugLinePaint : Landroid/graphics/Paint;
    //   2407: invokevirtual drawCircle : (FFFLandroid/graphics/Paint;)V
    //   2410: aload_0
    //   2411: getfield debugLinePaint : Landroid/graphics/Paint;
    //   2414: ldc_w -65536
    //   2417: invokevirtual setColor : (I)V
    //   2420: aload_1
    //   2421: aload #20
    //   2423: getfield x : F
    //   2426: aload #20
    //   2428: getfield y : F
    //   2431: aload_0
    //   2432: bipush #20
    //   2434: invokespecial px : (I)I
    //   2437: i2f
    //   2438: aload_0
    //   2439: getfield debugLinePaint : Landroid/graphics/Paint;
    //   2442: invokevirtual drawCircle : (FFFLandroid/graphics/Paint;)V
    //   2445: aload_0
    //   2446: getfield debugLinePaint : Landroid/graphics/Paint;
    //   2449: ldc_w -16776961
    //   2452: invokevirtual setColor : (I)V
    //   2455: aload_1
    //   2456: aload #19
    //   2458: getfield x : F
    //   2461: aload #19
    //   2463: getfield y : F
    //   2466: aload_0
    //   2467: bipush #25
    //   2469: invokespecial px : (I)I
    //   2472: i2f
    //   2473: aload_0
    //   2474: getfield debugLinePaint : Landroid/graphics/Paint;
    //   2477: invokevirtual drawCircle : (FFFLandroid/graphics/Paint;)V
    //   2480: aload_0
    //   2481: getfield debugLinePaint : Landroid/graphics/Paint;
    //   2484: ldc_w -16711681
    //   2487: invokevirtual setColor : (I)V
    //   2490: aload_1
    //   2491: aload_0
    //   2492: invokevirtual getWidth : ()I
    //   2495: iconst_2
    //   2496: idiv
    //   2497: i2f
    //   2498: aload_0
    //   2499: invokevirtual getHeight : ()I
    //   2502: iconst_2
    //   2503: idiv
    //   2504: i2f
    //   2505: aload_0
    //   2506: bipush #30
    //   2508: invokespecial px : (I)I
    //   2511: i2f
    //   2512: aload_0
    //   2513: getfield debugLinePaint : Landroid/graphics/Paint;
    //   2516: invokevirtual drawCircle : (FFFLandroid/graphics/Paint;)V
    //   2519: aload_0
    //   2520: getfield vCenterStart : Landroid/graphics/PointF;
    //   2523: ifnull -> 2565
    //   2526: aload_0
    //   2527: getfield debugLinePaint : Landroid/graphics/Paint;
    //   2530: ldc_w -65536
    //   2533: invokevirtual setColor : (I)V
    //   2536: aload_1
    //   2537: aload_0
    //   2538: getfield vCenterStart : Landroid/graphics/PointF;
    //   2541: getfield x : F
    //   2544: aload_0
    //   2545: getfield vCenterStart : Landroid/graphics/PointF;
    //   2548: getfield y : F
    //   2551: aload_0
    //   2552: bipush #20
    //   2554: invokespecial px : (I)I
    //   2557: i2f
    //   2558: aload_0
    //   2559: getfield debugLinePaint : Landroid/graphics/Paint;
    //   2562: invokevirtual drawCircle : (FFFLandroid/graphics/Paint;)V
    //   2565: aload_0
    //   2566: getfield quickScaleSCenter : Landroid/graphics/PointF;
    //   2569: ifnull -> 2619
    //   2572: aload_0
    //   2573: getfield debugLinePaint : Landroid/graphics/Paint;
    //   2576: ldc_w -16776961
    //   2579: invokevirtual setColor : (I)V
    //   2582: aload_1
    //   2583: aload_0
    //   2584: aload_0
    //   2585: getfield quickScaleSCenter : Landroid/graphics/PointF;
    //   2588: getfield x : F
    //   2591: invokespecial sourceToViewX : (F)F
    //   2594: aload_0
    //   2595: aload_0
    //   2596: getfield quickScaleSCenter : Landroid/graphics/PointF;
    //   2599: getfield y : F
    //   2602: invokespecial sourceToViewY : (F)F
    //   2605: aload_0
    //   2606: bipush #35
    //   2608: invokespecial px : (I)I
    //   2611: i2f
    //   2612: aload_0
    //   2613: getfield debugLinePaint : Landroid/graphics/Paint;
    //   2616: invokevirtual drawCircle : (FFFLandroid/graphics/Paint;)V
    //   2619: aload_0
    //   2620: getfield quickScaleVStart : Landroid/graphics/PointF;
    //   2623: ifnull -> 2672
    //   2626: aload_0
    //   2627: getfield isQuickScaling : Z
    //   2630: ifeq -> 2672
    //   2633: aload_0
    //   2634: getfield debugLinePaint : Landroid/graphics/Paint;
    //   2637: ldc_w -16711681
    //   2640: invokevirtual setColor : (I)V
    //   2643: aload_1
    //   2644: aload_0
    //   2645: getfield quickScaleVStart : Landroid/graphics/PointF;
    //   2648: getfield x : F
    //   2651: aload_0
    //   2652: getfield quickScaleVStart : Landroid/graphics/PointF;
    //   2655: getfield y : F
    //   2658: aload_0
    //   2659: bipush #30
    //   2661: invokespecial px : (I)I
    //   2664: i2f
    //   2665: aload_0
    //   2666: getfield debugLinePaint : Landroid/graphics/Paint;
    //   2669: invokevirtual drawCircle : (FFFLandroid/graphics/Paint;)V
    //   2672: aload_0
    //   2673: getfield debugLinePaint : Landroid/graphics/Paint;
    //   2676: ldc_w -65281
    //   2679: invokevirtual setColor : (I)V
    //   2682: return
    // Exception table:
    //   from	to	target	type
    //   475	487	490	java/lang/Exception
  }
  
  protected void onImageLoaded() {}
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    int i = View.MeasureSpec.getMode(paramInt1);
    int m = View.MeasureSpec.getMode(paramInt2);
    int j = View.MeasureSpec.getSize(paramInt1);
    int k = View.MeasureSpec.getSize(paramInt2);
    boolean bool = true;
    if (i != 1073741824) {
      i = 1;
    } else {
      i = 0;
    } 
    if (m == 1073741824)
      bool = false; 
    paramInt1 = j;
    paramInt2 = k;
    if (this.sWidth > 0) {
      paramInt1 = j;
      paramInt2 = k;
      if (this.sHeight > 0)
        if (i != 0 && bool) {
          paramInt1 = sWidth();
          paramInt2 = sHeight();
        } else if (bool) {
          paramInt2 = (int)(sHeight() / sWidth() * j);
          paramInt1 = j;
        } else {
          paramInt1 = j;
          paramInt2 = k;
          if (i != 0) {
            paramInt1 = (int)(sWidth() / sHeight() * k);
            paramInt2 = k;
          } 
        }  
    } 
    setMeasuredDimension(Math.max(paramInt1, getSuggestedMinimumWidth()), Math.max(paramInt2, getSuggestedMinimumHeight()));
  }
  
  protected void onReady() {}
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    debug("onSizeChanged %dx%d -> %dx%d", new Object[] { Integer.valueOf(paramInt3), Integer.valueOf(paramInt4), Integer.valueOf(paramInt1), Integer.valueOf(paramInt2) });
    PointF pointF = getCenter();
    if (this.readySent && pointF != null) {
      this.anim = null;
      this.pendingScale = Float.valueOf(this.scale);
      this.sPendingCenter = pointF;
    } 
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    Anim anim = this.anim;
    boolean bool2 = true;
    if (anim != null && !anim.interruptible) {
      requestDisallowInterceptTouchEvent(true);
      return true;
    } 
    anim = this.anim;
    if (anim != null && anim.listener != null)
      try {
        this.anim.listener.onInterruptedByUser();
      } catch (Exception exception) {
        Log.w(TAG, "Error thrown by animation listener", exception);
      }  
    this.anim = null;
    if (this.vTranslate == null) {
      GestureDetector gestureDetector = this.singleDetector;
      if (gestureDetector != null)
        gestureDetector.onTouchEvent(paramMotionEvent); 
      return true;
    } 
    if (!this.isQuickScaling) {
      GestureDetector gestureDetector = this.detector;
      if (gestureDetector == null || gestureDetector.onTouchEvent(paramMotionEvent)) {
        this.isZooming = false;
        this.isPanning = false;
        this.maxTouchCount = 0;
        return true;
      } 
    } 
    if (this.vTranslateStart == null)
      this.vTranslateStart = new PointF(0.0F, 0.0F); 
    if (this.vTranslateBefore == null)
      this.vTranslateBefore = new PointF(0.0F, 0.0F); 
    if (this.vCenterStart == null)
      this.vCenterStart = new PointF(0.0F, 0.0F); 
    float f = this.scale;
    this.vTranslateBefore.set(this.vTranslate);
    boolean bool = onTouchEventInternal(paramMotionEvent);
    sendStateChanged(f, this.vTranslateBefore, 2);
    boolean bool1 = bool2;
    if (!bool)
      if (super.onTouchEvent(paramMotionEvent)) {
        bool1 = bool2;
      } else {
        bool1 = false;
      }  
    return bool1;
  }
  
  public void recycle() {
    reset(true);
    this.bitmapPaint = null;
    this.debugTextPaint = null;
    this.debugLinePaint = null;
    this.tileBgPaint = null;
  }
  
  public final void resetScaleAndCenter() {
    this.anim = null;
    this.pendingScale = Float.valueOf(limitedScale(0.0F));
    if (isReady()) {
      this.sPendingCenter = new PointF((sWidth() / 2), (sHeight() / 2));
    } else {
      this.sPendingCenter = new PointF(0.0F, 0.0F);
    } 
    invalidate();
  }
  
  public final void setBitmapDecoderClass(Class<? extends ImageDecoder> paramClass) {
    if (paramClass != null) {
      this.bitmapDecoderFactory = (DecoderFactory<? extends ImageDecoder>)new CompatDecoderFactory(paramClass);
      return;
    } 
    throw new IllegalArgumentException("Decoder class cannot be set to null");
  }
  
  public final void setBitmapDecoderFactory(DecoderFactory<? extends ImageDecoder> paramDecoderFactory) {
    if (paramDecoderFactory != null) {
      this.bitmapDecoderFactory = paramDecoderFactory;
      return;
    } 
    throw new IllegalArgumentException("Decoder factory cannot be set to null");
  }
  
  public final void setDebug(boolean paramBoolean) {
    this.debug = paramBoolean;
  }
  
  public final void setDoubleTapZoomDpi(int paramInt) {
    DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
    setDoubleTapZoomScale((displayMetrics.xdpi + displayMetrics.ydpi) / 2.0F / paramInt);
  }
  
  public final void setDoubleTapZoomDuration(int paramInt) {
    this.doubleTapZoomDuration = Math.max(0, paramInt);
  }
  
  public final void setDoubleTapZoomScale(float paramFloat) {
    this.doubleTapZoomScale = paramFloat;
  }
  
  public final void setDoubleTapZoomStyle(int paramInt) {
    if (VALID_ZOOM_STYLES.contains(Integer.valueOf(paramInt))) {
      this.doubleTapZoomStyle = paramInt;
      return;
    } 
    throw new IllegalArgumentException("Invalid zoom style: " + paramInt);
  }
  
  public void setEagerLoadingEnabled(boolean paramBoolean) {
    this.eagerLoadingEnabled = paramBoolean;
  }
  
  public void setExecutor(Executor paramExecutor) {
    if (paramExecutor != null) {
      this.executor = paramExecutor;
      return;
    } 
    throw new NullPointerException("Executor must not be null");
  }
  
  public final void setImage(ImageSource paramImageSource) {
    setImage(paramImageSource, (ImageSource)null, (ImageViewState)null);
  }
  
  public final void setImage(ImageSource paramImageSource1, ImageSource paramImageSource2) {
    setImage(paramImageSource1, paramImageSource2, (ImageViewState)null);
  }
  
  public final void setImage(ImageSource paramImageSource1, ImageSource paramImageSource2, ImageViewState paramImageViewState) {
    if (paramImageSource1 != null) {
      reset(true);
      if (paramImageViewState != null)
        restoreState(paramImageViewState); 
      if (paramImageSource2 != null)
        if (paramImageSource1.getBitmap() == null) {
          if (paramImageSource1.getSWidth() > 0 && paramImageSource1.getSHeight() > 0) {
            this.sWidth = paramImageSource1.getSWidth();
            this.sHeight = paramImageSource1.getSHeight();
            this.pRegion = paramImageSource2.getSRegion();
            if (paramImageSource2.getBitmap() != null) {
              this.bitmapIsCached = paramImageSource2.isCached();
              onPreviewLoaded(paramImageSource2.getBitmap());
            } else {
              Uri uri2 = paramImageSource2.getUri();
              Uri uri1 = uri2;
              if (uri2 == null) {
                uri1 = uri2;
                if (paramImageSource2.getResource() != null)
                  uri1 = Uri.parse("android.resource://" + getContext().getPackageName() + "/" + paramImageSource2.getResource()); 
              } 
              execute(new BitmapLoadTask(this, getContext(), this.bitmapDecoderFactory, uri1, true));
            } 
          } else {
            throw new IllegalArgumentException("Preview image cannot be used unless dimensions are provided for the main image");
          } 
        } else {
          throw new IllegalArgumentException("Preview image cannot be used when a bitmap is provided for the main image");
        }  
      if (paramImageSource1.getBitmap() != null && paramImageSource1.getSRegion() != null) {
        onImageLoaded(Bitmap.createBitmap(paramImageSource1.getBitmap(), (paramImageSource1.getSRegion()).left, (paramImageSource1.getSRegion()).top, paramImageSource1.getSRegion().width(), paramImageSource1.getSRegion().height()), 0, false);
      } else if (paramImageSource1.getBitmap() != null) {
        onImageLoaded(paramImageSource1.getBitmap(), 0, paramImageSource1.isCached());
      } else {
        this.sRegion = paramImageSource1.getSRegion();
        Uri uri = paramImageSource1.getUri();
        this.uri = uri;
        if (uri == null && paramImageSource1.getResource() != null)
          this.uri = Uri.parse("android.resource://" + getContext().getPackageName() + "/" + paramImageSource1.getResource()); 
        if (paramImageSource1.getTile() || this.sRegion != null) {
          execute(new TilesInitTask(this, getContext(), this.regionDecoderFactory, this.uri));
          return;
        } 
        execute(new BitmapLoadTask(this, getContext(), this.bitmapDecoderFactory, this.uri, false));
      } 
      return;
    } 
    throw new NullPointerException("imageSource must not be null");
  }
  
  public final void setImage(ImageSource paramImageSource, ImageViewState paramImageViewState) {
    setImage(paramImageSource, (ImageSource)null, paramImageViewState);
  }
  
  public final void setMaxScale(float paramFloat) {
    this.maxScale = paramFloat;
  }
  
  public void setMaxTileSize(int paramInt) {
    this.maxTileWidth = paramInt;
    this.maxTileHeight = paramInt;
  }
  
  public void setMaxTileSize(int paramInt1, int paramInt2) {
    this.maxTileWidth = paramInt1;
    this.maxTileHeight = paramInt2;
  }
  
  public final void setMaximumDpi(int paramInt) {
    DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
    setMinScale((displayMetrics.xdpi + displayMetrics.ydpi) / 2.0F / paramInt);
  }
  
  public final void setMinScale(float paramFloat) {
    this.minScale = paramFloat;
  }
  
  public final void setMinimumDpi(int paramInt) {
    DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
    setMaxScale((displayMetrics.xdpi + displayMetrics.ydpi) / 2.0F / paramInt);
  }
  
  public final void setMinimumScaleType(int paramInt) {
    if (VALID_SCALE_TYPES.contains(Integer.valueOf(paramInt))) {
      this.minimumScaleType = paramInt;
      if (isReady()) {
        fitToBounds(true);
        invalidate();
      } 
      return;
    } 
    throw new IllegalArgumentException("Invalid scale type: " + paramInt);
  }
  
  public void setMinimumTileDpi(int paramInt) {
    DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
    this.minimumTileDpi = (int)Math.min((displayMetrics.xdpi + displayMetrics.ydpi) / 2.0F, paramInt);
    if (isReady()) {
      reset(false);
      invalidate();
    } 
  }
  
  public void setOnImageEventListener(OnImageEventListener paramOnImageEventListener) {
    this.onImageEventListener = paramOnImageEventListener;
  }
  
  public void setOnLongClickListener(View.OnLongClickListener paramOnLongClickListener) {
    this.onLongClickListener = paramOnLongClickListener;
  }
  
  public void setOnStateChangedListener(OnStateChangedListener paramOnStateChangedListener) {
    this.onStateChangedListener = paramOnStateChangedListener;
  }
  
  public final void setOrientation(int paramInt) {
    if (VALID_ORIENTATIONS.contains(Integer.valueOf(paramInt))) {
      this.orientation = paramInt;
      reset(false);
      invalidate();
      requestLayout();
      return;
    } 
    throw new IllegalArgumentException("Invalid orientation: " + paramInt);
  }
  
  public final void setPanEnabled(boolean paramBoolean) {
    this.panEnabled = paramBoolean;
    if (!paramBoolean) {
      PointF pointF = this.vTranslate;
      if (pointF != null) {
        pointF.x = (getWidth() / 2) - this.scale * (sWidth() / 2);
        this.vTranslate.y = (getHeight() / 2) - this.scale * (sHeight() / 2);
        if (isReady()) {
          refreshRequiredTiles(true);
          invalidate();
        } 
      } 
    } 
  }
  
  public final void setPanLimit(int paramInt) {
    if (VALID_PAN_LIMITS.contains(Integer.valueOf(paramInt))) {
      this.panLimit = paramInt;
      if (isReady()) {
        fitToBounds(true);
        invalidate();
      } 
      return;
    } 
    throw new IllegalArgumentException("Invalid pan limit: " + paramInt);
  }
  
  public final void setQuickScaleEnabled(boolean paramBoolean) {
    this.quickScaleEnabled = paramBoolean;
  }
  
  public final void setRegionDecoderClass(Class<? extends ImageRegionDecoder> paramClass) {
    if (paramClass != null) {
      this.regionDecoderFactory = (DecoderFactory<? extends ImageRegionDecoder>)new CompatDecoderFactory(paramClass);
      return;
    } 
    throw new IllegalArgumentException("Decoder class cannot be set to null");
  }
  
  public final void setRegionDecoderFactory(DecoderFactory<? extends ImageRegionDecoder> paramDecoderFactory) {
    if (paramDecoderFactory != null) {
      this.regionDecoderFactory = paramDecoderFactory;
      return;
    } 
    throw new IllegalArgumentException("Decoder factory cannot be set to null");
  }
  
  public final void setScaleAndCenter(float paramFloat, PointF paramPointF) {
    this.anim = null;
    this.pendingScale = Float.valueOf(paramFloat);
    this.sPendingCenter = paramPointF;
    this.sRequestedCenter = paramPointF;
    invalidate();
  }
  
  public final void setTileBackgroundColor(int paramInt) {
    if (Color.alpha(paramInt) == 0) {
      this.tileBgPaint = null;
    } else {
      Paint paint = new Paint();
      this.tileBgPaint = paint;
      paint.setStyle(Paint.Style.FILL);
      this.tileBgPaint.setColor(paramInt);
    } 
    invalidate();
  }
  
  public final void setZoomEnabled(boolean paramBoolean) {
    this.zoomEnabled = paramBoolean;
  }
  
  public final PointF sourceToViewCoord(float paramFloat1, float paramFloat2) {
    return sourceToViewCoord(paramFloat1, paramFloat2, new PointF());
  }
  
  public final PointF sourceToViewCoord(float paramFloat1, float paramFloat2, PointF paramPointF) {
    if (this.vTranslate == null)
      return null; 
    paramPointF.set(sourceToViewX(paramFloat1), sourceToViewY(paramFloat2));
    return paramPointF;
  }
  
  public final PointF sourceToViewCoord(PointF paramPointF) {
    return sourceToViewCoord(paramPointF.x, paramPointF.y, new PointF());
  }
  
  public final PointF sourceToViewCoord(PointF paramPointF1, PointF paramPointF2) {
    return sourceToViewCoord(paramPointF1.x, paramPointF1.y, paramPointF2);
  }
  
  public void viewToFileRect(Rect paramRect1, Rect paramRect2) {
    if (this.vTranslate != null && this.readySent) {
      paramRect2.set((int)viewToSourceX(paramRect1.left), (int)viewToSourceY(paramRect1.top), (int)viewToSourceX(paramRect1.right), (int)viewToSourceY(paramRect1.bottom));
      fileSRect(paramRect2, paramRect2);
      paramRect2.set(Math.max(0, paramRect2.left), Math.max(0, paramRect2.top), Math.min(this.sWidth, paramRect2.right), Math.min(this.sHeight, paramRect2.bottom));
      paramRect1 = this.sRegion;
      if (paramRect1 != null)
        paramRect2.offset(paramRect1.left, this.sRegion.top); 
    } 
  }
  
  public final PointF viewToSourceCoord(float paramFloat1, float paramFloat2) {
    return viewToSourceCoord(paramFloat1, paramFloat2, new PointF());
  }
  
  public final PointF viewToSourceCoord(float paramFloat1, float paramFloat2, PointF paramPointF) {
    if (this.vTranslate == null)
      return null; 
    paramPointF.set(viewToSourceX(paramFloat1), viewToSourceY(paramFloat2));
    return paramPointF;
  }
  
  public final PointF viewToSourceCoord(PointF paramPointF) {
    return viewToSourceCoord(paramPointF.x, paramPointF.y, new PointF());
  }
  
  public final PointF viewToSourceCoord(PointF paramPointF1, PointF paramPointF2) {
    return viewToSourceCoord(paramPointF1.x, paramPointF1.y, paramPointF2);
  }
  
  public void visibleFileRect(Rect paramRect) {
    if (this.vTranslate != null && this.readySent) {
      paramRect.set(0, 0, getWidth(), getHeight());
      viewToFileRect(paramRect, paramRect);
    } 
  }
  
  static {
    Integer integer1 = Integer.valueOf(1);
    Integer integer2 = Integer.valueOf(2);
    Integer integer3 = Integer.valueOf(3);
  }
  
  private static class Anim {
    private long duration = 500L;
    
    private int easing = 2;
    
    private boolean interruptible = true;
    
    private SubsamplingScaleImageView.OnAnimationEventListener listener;
    
    private int origin = 1;
    
    private PointF sCenterEnd;
    
    private PointF sCenterEndRequested;
    
    private PointF sCenterStart;
    
    private float scaleEnd;
    
    private float scaleStart;
    
    private long time = System.currentTimeMillis();
    
    private PointF vFocusEnd;
    
    private PointF vFocusStart;
    
    private Anim() {}
  }
  
  public final class AnimationBuilder {
    private long duration = 500L;
    
    private int easing = 2;
    
    private boolean interruptible = true;
    
    private SubsamplingScaleImageView.OnAnimationEventListener listener;
    
    private int origin = 1;
    
    private boolean panLimited = true;
    
    private final PointF targetSCenter;
    
    private final float targetScale;
    
    final SubsamplingScaleImageView this$0;
    
    private final PointF vFocus;
    
    private AnimationBuilder(float param1Float) {
      this.targetScale = param1Float;
      this.targetSCenter = SubsamplingScaleImageView.this.getCenter();
      this.vFocus = null;
    }
    
    private AnimationBuilder(float param1Float, PointF param1PointF) {
      this.targetScale = param1Float;
      this.targetSCenter = param1PointF;
      this.vFocus = null;
    }
    
    private AnimationBuilder(float param1Float, PointF param1PointF1, PointF param1PointF2) {
      this.targetScale = param1Float;
      this.targetSCenter = param1PointF1;
      this.vFocus = param1PointF2;
    }
    
    private AnimationBuilder(PointF param1PointF) {
      this.targetScale = SubsamplingScaleImageView.this.scale;
      this.targetSCenter = param1PointF;
      this.vFocus = null;
    }
    
    private AnimationBuilder withOrigin(int param1Int) {
      this.origin = param1Int;
      return this;
    }
    
    private AnimationBuilder withPanLimited(boolean param1Boolean) {
      this.panLimited = param1Boolean;
      return this;
    }
    
    public void start() {
      if (SubsamplingScaleImageView.this.anim != null && SubsamplingScaleImageView.this.anim.listener != null)
        try {
          SubsamplingScaleImageView.this.anim.listener.onInterruptedByNewAnim();
        } catch (Exception exception) {
          Log.w(SubsamplingScaleImageView.TAG, "Error thrown by animation listener", exception);
        }  
      int m = SubsamplingScaleImageView.this.getPaddingLeft();
      int i = (SubsamplingScaleImageView.this.getWidth() - SubsamplingScaleImageView.this.getPaddingRight() - SubsamplingScaleImageView.this.getPaddingLeft()) / 2;
      int k = SubsamplingScaleImageView.this.getPaddingTop();
      int j = (SubsamplingScaleImageView.this.getHeight() - SubsamplingScaleImageView.this.getPaddingBottom() - SubsamplingScaleImageView.this.getPaddingTop()) / 2;
      float f = SubsamplingScaleImageView.this.limitedScale(this.targetScale);
      if (this.panLimited) {
        pointF = SubsamplingScaleImageView.this.limitedSCenter(this.targetSCenter.x, this.targetSCenter.y, f, new PointF());
      } else {
        pointF = this.targetSCenter;
      } 
      SubsamplingScaleImageView.access$6402(SubsamplingScaleImageView.this, new SubsamplingScaleImageView.Anim());
      SubsamplingScaleImageView.Anim.access$3502(SubsamplingScaleImageView.this.anim, SubsamplingScaleImageView.this.scale);
      SubsamplingScaleImageView.Anim.access$3602(SubsamplingScaleImageView.this.anim, f);
      SubsamplingScaleImageView.Anim.access$3202(SubsamplingScaleImageView.this.anim, System.currentTimeMillis());
      SubsamplingScaleImageView.Anim.access$4502(SubsamplingScaleImageView.this.anim, pointF);
      SubsamplingScaleImageView.Anim.access$4402(SubsamplingScaleImageView.this.anim, SubsamplingScaleImageView.this.getCenter());
      SubsamplingScaleImageView.Anim.access$3802(SubsamplingScaleImageView.this.anim, pointF);
      SubsamplingScaleImageView.Anim.access$3102(SubsamplingScaleImageView.this.anim, SubsamplingScaleImageView.this.sourceToViewCoord(pointF));
      SubsamplingScaleImageView.Anim.access$3702(SubsamplingScaleImageView.this.anim, new PointF((m + i), (k + j)));
      SubsamplingScaleImageView.Anim.access$3302(SubsamplingScaleImageView.this.anim, this.duration);
      SubsamplingScaleImageView.Anim.access$2702(SubsamplingScaleImageView.this.anim, this.interruptible);
      SubsamplingScaleImageView.Anim.access$3402(SubsamplingScaleImageView.this.anim, this.easing);
      SubsamplingScaleImageView.Anim.access$3902(SubsamplingScaleImageView.this.anim, this.origin);
      SubsamplingScaleImageView.Anim.access$3202(SubsamplingScaleImageView.this.anim, System.currentTimeMillis());
      SubsamplingScaleImageView.Anim.access$2802(SubsamplingScaleImageView.this.anim, this.listener);
      PointF pointF = this.vFocus;
      if (pointF != null) {
        float f2 = pointF.x - SubsamplingScaleImageView.this.anim.sCenterStart.x * f;
        float f1 = this.vFocus.y - SubsamplingScaleImageView.this.anim.sCenterStart.y * f;
        SubsamplingScaleImageView.ScaleAndTranslate scaleAndTranslate = new SubsamplingScaleImageView.ScaleAndTranslate(f, new PointF(f2, f1));
        SubsamplingScaleImageView.this.fitToBounds(true, scaleAndTranslate);
        SubsamplingScaleImageView.Anim.access$3702(SubsamplingScaleImageView.this.anim, new PointF(this.vFocus.x + scaleAndTranslate.vTranslate.x - f2, this.vFocus.y + scaleAndTranslate.vTranslate.y - f1));
      } 
      SubsamplingScaleImageView.this.invalidate();
    }
    
    public AnimationBuilder withDuration(long param1Long) {
      this.duration = param1Long;
      return this;
    }
    
    public AnimationBuilder withEasing(int param1Int) {
      if (SubsamplingScaleImageView.VALID_EASING_STYLES.contains(Integer.valueOf(param1Int))) {
        this.easing = param1Int;
        return this;
      } 
      throw new IllegalArgumentException("Unknown easing type: " + param1Int);
    }
    
    public AnimationBuilder withInterruptible(boolean param1Boolean) {
      this.interruptible = param1Boolean;
      return this;
    }
    
    public AnimationBuilder withOnAnimationEventListener(SubsamplingScaleImageView.OnAnimationEventListener param1OnAnimationEventListener) {
      this.listener = param1OnAnimationEventListener;
      return this;
    }
  }
  
  private static class BitmapLoadTask extends AsyncTask<Void, Void, Integer> {
    private Bitmap bitmap;
    
    private final WeakReference<Context> contextRef;
    
    private final WeakReference<DecoderFactory<? extends ImageDecoder>> decoderFactoryRef;
    
    private Exception exception;
    
    private final boolean preview;
    
    private final Uri source;
    
    private final WeakReference<SubsamplingScaleImageView> viewRef;
    
    BitmapLoadTask(SubsamplingScaleImageView param1SubsamplingScaleImageView, Context param1Context, DecoderFactory<? extends ImageDecoder> param1DecoderFactory, Uri param1Uri, boolean param1Boolean) {
      this.viewRef = new WeakReference<>(param1SubsamplingScaleImageView);
      this.contextRef = new WeakReference<>(param1Context);
      this.decoderFactoryRef = new WeakReference<>(param1DecoderFactory);
      this.source = param1Uri;
      this.preview = param1Boolean;
    }
    
    protected Integer doInBackground(Void... param1VarArgs) {
      try {
        String str = this.source.toString();
        Context context = this.contextRef.get();
        DecoderFactory decoderFactory = this.decoderFactoryRef.get();
        SubsamplingScaleImageView subsamplingScaleImageView = this.viewRef.get();
        if (context != null && decoderFactory != null && subsamplingScaleImageView != null) {
          subsamplingScaleImageView.debug("BitmapLoadTask.doInBackground", new Object[0]);
          this.bitmap = ((ImageDecoder)decoderFactory.make()).decode(context, this.source);
          int i = subsamplingScaleImageView.getExifOrientation(context, str);
          return Integer.valueOf(i);
        } 
      } catch (Exception exception) {
        Log.e(SubsamplingScaleImageView.TAG, "Failed to load bitmap", exception);
        this.exception = exception;
      } catch (OutOfMemoryError outOfMemoryError) {
        Log.e(SubsamplingScaleImageView.TAG, "Failed to load bitmap - OutOfMemoryError", outOfMemoryError);
        this.exception = new RuntimeException(outOfMemoryError);
      } 
      return null;
    }
    
    protected void onPostExecute(Integer param1Integer) {
      SubsamplingScaleImageView subsamplingScaleImageView = this.viewRef.get();
      if (subsamplingScaleImageView != null) {
        Bitmap bitmap = this.bitmap;
        if (bitmap != null && param1Integer != null) {
          if (this.preview) {
            subsamplingScaleImageView.onPreviewLoaded(bitmap);
          } else {
            subsamplingScaleImageView.onImageLoaded(bitmap, param1Integer.intValue(), false);
          } 
        } else if (this.exception != null && subsamplingScaleImageView.onImageEventListener != null) {
          if (this.preview) {
            subsamplingScaleImageView.onImageEventListener.onPreviewLoadError(this.exception);
          } else {
            subsamplingScaleImageView.onImageEventListener.onImageLoadError(this.exception);
          } 
        } 
      } 
    }
  }
  
  public static class DefaultOnAnimationEventListener implements OnAnimationEventListener {
    public void onComplete() {}
    
    public void onInterruptedByNewAnim() {}
    
    public void onInterruptedByUser() {}
  }
  
  public static class DefaultOnImageEventListener implements OnImageEventListener {
    public void onImageLoadError(Exception param1Exception) {}
    
    public void onImageLoaded() {}
    
    public void onPreviewLoadError(Exception param1Exception) {}
    
    public void onPreviewReleased() {}
    
    public void onReady() {}
    
    public void onTileLoadError(Exception param1Exception) {}
  }
  
  public static class DefaultOnStateChangedListener implements OnStateChangedListener {
    public void onCenterChanged(PointF param1PointF, int param1Int) {}
    
    public void onScaleChanged(float param1Float, int param1Int) {}
  }
  
  public static interface OnAnimationEventListener {
    void onComplete();
    
    void onInterruptedByNewAnim();
    
    void onInterruptedByUser();
  }
  
  public static interface OnImageEventListener {
    void onImageLoadError(Exception param1Exception);
    
    void onImageLoaded();
    
    void onPreviewLoadError(Exception param1Exception);
    
    void onPreviewReleased();
    
    void onReady();
    
    void onTileLoadError(Exception param1Exception);
  }
  
  public static interface OnStateChangedListener {
    void onCenterChanged(PointF param1PointF, int param1Int);
    
    void onScaleChanged(float param1Float, int param1Int);
  }
  
  private static class ScaleAndTranslate {
    private float scale;
    
    private final PointF vTranslate;
    
    private ScaleAndTranslate(float param1Float, PointF param1PointF) {
      this.scale = param1Float;
      this.vTranslate = param1PointF;
    }
  }
  
  private static class Tile {
    private Bitmap bitmap;
    
    private Rect fileSRect;
    
    private boolean loading;
    
    private Rect sRect;
    
    private int sampleSize;
    
    private Rect vRect;
    
    private boolean visible;
    
    private Tile() {}
  }
  
  private static class TileLoadTask extends AsyncTask<Void, Void, Bitmap> {
    private final WeakReference<ImageRegionDecoder> decoderRef;
    
    private Exception exception;
    
    private final WeakReference<SubsamplingScaleImageView.Tile> tileRef;
    
    private final WeakReference<SubsamplingScaleImageView> viewRef;
    
    TileLoadTask(SubsamplingScaleImageView param1SubsamplingScaleImageView, ImageRegionDecoder param1ImageRegionDecoder, SubsamplingScaleImageView.Tile param1Tile) {
      this.viewRef = new WeakReference<>(param1SubsamplingScaleImageView);
      this.decoderRef = new WeakReference<>(param1ImageRegionDecoder);
      this.tileRef = new WeakReference<>(param1Tile);
      SubsamplingScaleImageView.Tile.access$4002(param1Tile, true);
    }
    
    protected Bitmap doInBackground(Void... param1VarArgs) {
      try {
        SubsamplingScaleImageView subsamplingScaleImageView = this.viewRef.get();
        ImageRegionDecoder imageRegionDecoder = this.decoderRef.get();
        SubsamplingScaleImageView.Tile tile = this.tileRef.get();
        if (imageRegionDecoder != null && tile != null && subsamplingScaleImageView != null && imageRegionDecoder.isReady() && tile.visible) {
          subsamplingScaleImageView.debug("TileLoadTask.doInBackground, tile.sRect=%s, tile.sampleSize=%d", new Object[] { SubsamplingScaleImageView.Tile.access$4100(tile), Integer.valueOf(SubsamplingScaleImageView.Tile.access$4300(tile)) });
          subsamplingScaleImageView.decoderLock.readLock().lock();
          try {
            Bitmap bitmap;
            if (imageRegionDecoder.isReady()) {
              subsamplingScaleImageView.fileSRect(tile.sRect, tile.fileSRect);
              if (subsamplingScaleImageView.sRegion != null)
                tile.fileSRect.offset(subsamplingScaleImageView.sRegion.left, subsamplingScaleImageView.sRegion.top); 
              bitmap = imageRegionDecoder.decodeRegion(tile.fileSRect, tile.sampleSize);
              return bitmap;
            } 
            SubsamplingScaleImageView.Tile.access$4002((SubsamplingScaleImageView.Tile)bitmap, false);
          } finally {
            subsamplingScaleImageView.decoderLock.readLock().unlock();
          } 
        } else if (tile != null) {
          SubsamplingScaleImageView.Tile.access$4002(tile, false);
        } 
      } catch (Exception exception) {
        Log.e(SubsamplingScaleImageView.TAG, "Failed to decode tile", exception);
        this.exception = exception;
      } catch (OutOfMemoryError outOfMemoryError) {
        Log.e(SubsamplingScaleImageView.TAG, "Failed to decode tile - OutOfMemoryError", outOfMemoryError);
        this.exception = new RuntimeException(outOfMemoryError);
      } 
      return null;
    }
    
    protected void onPostExecute(Bitmap param1Bitmap) {
      SubsamplingScaleImageView subsamplingScaleImageView = this.viewRef.get();
      SubsamplingScaleImageView.Tile tile = this.tileRef.get();
      if (subsamplingScaleImageView != null && tile != null)
        if (param1Bitmap != null) {
          SubsamplingScaleImageView.Tile.access$502(tile, param1Bitmap);
          SubsamplingScaleImageView.Tile.access$4002(tile, false);
          subsamplingScaleImageView.onTileLoaded();
        } else if (this.exception != null && subsamplingScaleImageView.onImageEventListener != null) {
          subsamplingScaleImageView.onImageEventListener.onTileLoadError(this.exception);
        }  
    }
  }
  
  private static class TilesInitTask extends AsyncTask<Void, Void, int[]> {
    private final WeakReference<Context> contextRef;
    
    private ImageRegionDecoder decoder;
    
    private final WeakReference<DecoderFactory<? extends ImageRegionDecoder>> decoderFactoryRef;
    
    private Exception exception;
    
    private final Uri source;
    
    private final WeakReference<SubsamplingScaleImageView> viewRef;
    
    TilesInitTask(SubsamplingScaleImageView param1SubsamplingScaleImageView, Context param1Context, DecoderFactory<? extends ImageRegionDecoder> param1DecoderFactory, Uri param1Uri) {
      this.viewRef = new WeakReference<>(param1SubsamplingScaleImageView);
      this.contextRef = new WeakReference<>(param1Context);
      this.decoderFactoryRef = new WeakReference<>(param1DecoderFactory);
      this.source = param1Uri;
    }
    
    protected int[] doInBackground(Void... param1VarArgs) {
      try {
        String str = this.source.toString();
        Context context = this.contextRef.get();
        DecoderFactory decoderFactory = this.decoderFactoryRef.get();
        SubsamplingScaleImageView subsamplingScaleImageView = this.viewRef.get();
        if (context != null && decoderFactory != null && subsamplingScaleImageView != null) {
          subsamplingScaleImageView.debug("TilesInitTask.doInBackground", new Object[0]);
          ImageRegionDecoder imageRegionDecoder = (ImageRegionDecoder)decoderFactory.make();
          this.decoder = imageRegionDecoder;
          Point point = imageRegionDecoder.init(context, this.source);
          int m = point.x;
          int k = point.y;
          int n = subsamplingScaleImageView.getExifOrientation(context, str);
          int j = k;
          int i = m;
          if (subsamplingScaleImageView.sRegion != null) {
            subsamplingScaleImageView.sRegion.left = Math.max(0, subsamplingScaleImageView.sRegion.left);
            subsamplingScaleImageView.sRegion.top = Math.max(0, subsamplingScaleImageView.sRegion.top);
            subsamplingScaleImageView.sRegion.right = Math.min(m, subsamplingScaleImageView.sRegion.right);
            subsamplingScaleImageView.sRegion.bottom = Math.min(k, subsamplingScaleImageView.sRegion.bottom);
            i = subsamplingScaleImageView.sRegion.width();
            j = subsamplingScaleImageView.sRegion.height();
          } 
          return new int[] { i, j, n };
        } 
      } catch (Exception exception) {
        Log.e(SubsamplingScaleImageView.TAG, "Failed to initialise bitmap decoder", exception);
        this.exception = exception;
      } 
      return null;
    }
    
    protected void onPostExecute(int[] param1ArrayOfint) {
      SubsamplingScaleImageView subsamplingScaleImageView = this.viewRef.get();
      if (subsamplingScaleImageView != null) {
        ImageRegionDecoder imageRegionDecoder = this.decoder;
        if (imageRegionDecoder != null && param1ArrayOfint != null && param1ArrayOfint.length == 3) {
          subsamplingScaleImageView.onTilesInited(imageRegionDecoder, param1ArrayOfint[0], param1ArrayOfint[1], param1ArrayOfint[2]);
        } else if (this.exception != null && subsamplingScaleImageView.onImageEventListener != null) {
          subsamplingScaleImageView.onImageEventListener.onImageLoadError(this.exception);
        } 
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\davemorrissey\labs\subscaleview\SubsamplingScaleImageView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */