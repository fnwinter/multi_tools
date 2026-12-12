package com.contrarywind.view;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.os.Handler;
import android.util.AttributeSet;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import com.contrarywind.adapter.WheelAdapter;
import com.contrarywind.interfaces.IPickerViewData;
import com.contrarywind.listener.LoopViewGestureListener;
import com.contrarywind.listener.OnItemSelectedListener;
import com.contrarywind.timer.InertiaTimerTask;
import com.contrarywind.timer.MessageHandler;
import com.contrarywind.timer.SmoothScrollTimerTask;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;

public class WheelView extends View {
  private static final float SCALE_CONTENT = 0.8F;
  
  private static final String[] TIME_NUM = new String[] { "00", "01", "02", "03", "04", "05", "06", "07", "08", "09" };
  
  private static final int VELOCITY_FLING = 5;
  
  private float CENTER_CONTENT_OFFSET;
  
  private WheelAdapter adapter;
  
  private float centerY;
  
  private Context context;
  
  private int dividerColor;
  
  private DividerType dividerType;
  
  private int dividerWidth;
  
  private int drawCenterContentStart = 0;
  
  private int drawOutContentStart = 0;
  
  private float firstLineY;
  
  private GestureDetector gestureDetector;
  
  private Handler handler;
  
  private int initPosition;
  
  private boolean isAlphaGradient = false;
  
  private boolean isCenterLabel = true;
  
  private boolean isLoop;
  
  private boolean isOptions = false;
  
  private float itemHeight;
  
  private int itemsVisible = 11;
  
  private String label;
  
  private float lineSpacingMultiplier = 1.6F;
  
  private ScheduledExecutorService mExecutor = Executors.newSingleThreadScheduledExecutor();
  
  private ScheduledFuture<?> mFuture;
  
  private int mGravity = 17;
  
  private int mOffset = 0;
  
  private int maxTextHeight;
  
  private int maxTextWidth;
  
  private int measuredHeight;
  
  private int measuredWidth;
  
  private OnItemSelectedListener onItemSelectedListener;
  
  private Paint paintCenterText;
  
  private Paint paintIndicator;
  
  private Paint paintOuterText;
  
  private int preCurrentIndex;
  
  private float previousY = 0.0F;
  
  private int radius;
  
  private float secondLineY;
  
  private int selectedItem;
  
  private long startTime = 0L;
  
  private int textColorCenter;
  
  private int textColorOut;
  
  private int textSize = getResources().getDimensionPixelSize(R.dimen.pickerview_textsize);
  
  private int textXOffset;
  
  private float totalScrollY;
  
  private Typeface typeface = Typeface.MONOSPACE;
  
  private int widthMeasureSpec;
  
  public WheelView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public WheelView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    float f = (getResources().getDisplayMetrics()).density;
    if (f < 1.0F) {
      this.CENTER_CONTENT_OFFSET = 2.4F;
    } else if (1.0F <= f && f < 2.0F) {
      this.CENTER_CONTENT_OFFSET = 4.0F;
    } else if (2.0F <= f && f < 3.0F) {
      this.CENTER_CONTENT_OFFSET = 6.0F;
    } else if (f >= 3.0F) {
      this.CENTER_CONTENT_OFFSET = f * 2.5F;
    } 
    if (paramAttributeSet != null) {
      TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.pickerview, 0, 0);
      this.mGravity = typedArray.getInt(R.styleable.pickerview_wheelview_gravity, 17);
      this.textColorOut = typedArray.getColor(R.styleable.pickerview_wheelview_textColorOut, -5723992);
      this.textColorCenter = typedArray.getColor(R.styleable.pickerview_wheelview_textColorCenter, -14013910);
      this.dividerColor = typedArray.getColor(R.styleable.pickerview_wheelview_dividerColor, -2763307);
      this.dividerWidth = typedArray.getDimensionPixelSize(R.styleable.pickerview_wheelview_dividerWidth, 2);
      this.textSize = typedArray.getDimensionPixelOffset(R.styleable.pickerview_wheelview_textSize, this.textSize);
      this.lineSpacingMultiplier = typedArray.getFloat(R.styleable.pickerview_wheelview_lineSpacingMultiplier, this.lineSpacingMultiplier);
      typedArray.recycle();
    } 
    judgeLineSpace();
    initLoopView(paramContext);
  }
  
  private String getContentText(Object paramObject) {
    return (paramObject == null) ? "" : ((paramObject instanceof IPickerViewData) ? ((IPickerViewData)paramObject).getPickerViewText() : ((paramObject instanceof Integer) ? getFixNum(((Integer)paramObject).intValue()) : paramObject.toString()));
  }
  
  private String getFixNum(int paramInt) {
    String str;
    if (paramInt >= 0 && paramInt < 10) {
      str = TIME_NUM[paramInt];
    } else {
      str = String.valueOf(paramInt);
    } 
    return str;
  }
  
  private int getLoopMappingIndex(int paramInt) {
    int i;
    if (paramInt < 0) {
      i = getLoopMappingIndex(paramInt + this.adapter.getItemsCount());
    } else {
      i = paramInt;
      if (paramInt > this.adapter.getItemsCount() - 1)
        i = getLoopMappingIndex(paramInt - this.adapter.getItemsCount()); 
    } 
    return i;
  }
  
  private void initLoopView(Context paramContext) {
    this.context = paramContext;
    this.handler = (Handler)new MessageHandler(this);
    GestureDetector gestureDetector = new GestureDetector(paramContext, (GestureDetector.OnGestureListener)new LoopViewGestureListener(this));
    this.gestureDetector = gestureDetector;
    gestureDetector.setIsLongpressEnabled(false);
    this.isLoop = true;
    this.totalScrollY = 0.0F;
    this.initPosition = -1;
    initPaints();
  }
  
  private void initPaints() {
    Paint paint = new Paint();
    this.paintOuterText = paint;
    paint.setColor(this.textColorOut);
    this.paintOuterText.setAntiAlias(true);
    this.paintOuterText.setTypeface(this.typeface);
    this.paintOuterText.setTextSize(this.textSize);
    paint = new Paint();
    this.paintCenterText = paint;
    paint.setColor(this.textColorCenter);
    this.paintCenterText.setAntiAlias(true);
    this.paintCenterText.setTextScaleX(1.1F);
    this.paintCenterText.setTypeface(this.typeface);
    this.paintCenterText.setTextSize(this.textSize);
    paint = new Paint();
    this.paintIndicator = paint;
    paint.setColor(this.dividerColor);
    this.paintIndicator.setAntiAlias(true);
    setLayerType(1, null);
  }
  
  private void judgeLineSpace() {
    float f = this.lineSpacingMultiplier;
    if (f < 1.0F) {
      this.lineSpacingMultiplier = 1.0F;
    } else if (f > 4.0F) {
      this.lineSpacingMultiplier = 4.0F;
    } 
  }
  
  private void measureTextWidthHeight() {
    Rect rect = new Rect();
    int i;
    for (i = 0; i < this.adapter.getItemsCount(); i++) {
      String str = getContentText(this.adapter.getItem(i));
      this.paintCenterText.getTextBounds(str, 0, str.length(), rect);
      int j = rect.width();
      if (j > this.maxTextWidth)
        this.maxTextWidth = j; 
    } 
    this.paintCenterText.getTextBounds("星期", 0, 2, rect);
    i = rect.height() + 2;
    this.maxTextHeight = i;
    this.itemHeight = this.lineSpacingMultiplier * i;
  }
  
  private void measuredCenterContentStart(String paramString) {
    Rect rect = new Rect();
    this.paintCenterText.getTextBounds(paramString, 0, paramString.length(), rect);
    int i = this.mGravity;
    if (i != 3) {
      if (i != 5) {
        if (i != 17)
          return; 
        if (!this.isOptions) {
          paramString = this.label;
          if (paramString == null || paramString.equals("") || !this.isCenterLabel) {
            this.drawCenterContentStart = (int)((this.measuredWidth - rect.width()) * 0.5D);
            return;
          } 
          this.drawCenterContentStart = (int)((this.measuredWidth - rect.width()) * 0.25D);
          return;
        } 
      } else {
        this.drawCenterContentStart = this.measuredWidth - rect.width() - (int)this.CENTER_CONTENT_OFFSET;
        return;
      } 
    } else {
      this.drawCenterContentStart = 0;
      return;
    } 
    this.drawCenterContentStart = (int)((this.measuredWidth - rect.width()) * 0.5D);
  }
  
  private void measuredOutContentStart(String paramString) {
    Rect rect = new Rect();
    this.paintOuterText.getTextBounds(paramString, 0, paramString.length(), rect);
    int i = this.mGravity;
    if (i != 3) {
      if (i != 5) {
        if (i != 17)
          return; 
        if (!this.isOptions) {
          paramString = this.label;
          if (paramString == null || paramString.equals("") || !this.isCenterLabel) {
            this.drawOutContentStart = (int)((this.measuredWidth - rect.width()) * 0.5D);
            return;
          } 
          this.drawOutContentStart = (int)((this.measuredWidth - rect.width()) * 0.25D);
          return;
        } 
      } else {
        this.drawOutContentStart = this.measuredWidth - rect.width() - (int)this.CENTER_CONTENT_OFFSET;
        return;
      } 
    } else {
      this.drawOutContentStart = 0;
      return;
    } 
    this.drawOutContentStart = (int)((this.measuredWidth - rect.width()) * 0.5D);
  }
  
  private void reMeasure() {
    if (this.adapter == null)
      return; 
    measureTextWidthHeight();
    int i = (int)(this.itemHeight * (this.itemsVisible - 1));
    this.measuredHeight = (int)((i * 2) / Math.PI);
    this.radius = (int)(i / Math.PI);
    this.measuredWidth = View.MeasureSpec.getSize(this.widthMeasureSpec);
    i = this.measuredHeight;
    float f2 = i;
    float f1 = this.itemHeight;
    this.firstLineY = (f2 - f1) / 2.0F;
    f2 = (i + f1) / 2.0F;
    this.secondLineY = f2;
    this.centerY = f2 - (f1 - this.maxTextHeight) / 2.0F - this.CENTER_CONTENT_OFFSET;
    if (this.initPosition == -1)
      if (this.isLoop) {
        this.initPosition = (this.adapter.getItemsCount() + 1) / 2;
      } else {
        this.initPosition = 0;
      }  
    this.preCurrentIndex = this.initPosition;
  }
  
  private void reMeasureTextSize(String paramString) {
    Rect rect = new Rect();
    this.paintCenterText.getTextBounds(paramString, 0, paramString.length(), rect);
    int j = rect.width();
    int i = this.textSize;
    while (j > this.measuredWidth) {
      this.paintCenterText.setTextSize(--i);
      this.paintCenterText.getTextBounds(paramString, 0, paramString.length(), rect);
      j = rect.width();
    } 
    this.paintOuterText.setTextSize(i);
  }
  
  private void setOutPaintStyle(float paramFloat1, float paramFloat2) {
    int i = this.textXOffset;
    byte b = -1;
    if (i > 0) {
      i = 1;
    } else if (i < 0) {
      i = -1;
    } else {
      i = 0;
    } 
    Paint paint = this.paintOuterText;
    if (paramFloat2 <= 0.0F)
      b = 1; 
    paint.setTextSkewX((i * b) * 0.5F * paramFloat1);
    if (this.isAlphaGradient) {
      i = (int)((90.0F - Math.abs(paramFloat2)) / 90.0F * 255.0F);
    } else {
      i = 255;
    } 
    this.paintOuterText.setAlpha(i);
  }
  
  public void cancelFuture() {
    ScheduledFuture<?> scheduledFuture = this.mFuture;
    if (scheduledFuture != null && !scheduledFuture.isCancelled()) {
      this.mFuture.cancel(true);
      this.mFuture = null;
    } 
  }
  
  public final WheelAdapter getAdapter() {
    return this.adapter;
  }
  
  public final int getCurrentItem() {
    WheelAdapter wheelAdapter = this.adapter;
    if (wheelAdapter == null)
      return 0; 
    if (this.isLoop) {
      int i = this.selectedItem;
      if (i < 0 || i >= wheelAdapter.getItemsCount())
        return Math.max(0, Math.min(Math.abs(Math.abs(this.selectedItem) - this.adapter.getItemsCount()), this.adapter.getItemsCount() - 1)); 
    } 
    return Math.max(0, Math.min(this.selectedItem, this.adapter.getItemsCount() - 1));
  }
  
  public Handler getHandler() {
    return this.handler;
  }
  
  public int getInitPosition() {
    return this.initPosition;
  }
  
  public float getItemHeight() {
    return this.itemHeight;
  }
  
  public int getItemsCount() {
    boolean bool;
    WheelAdapter wheelAdapter = this.adapter;
    if (wheelAdapter != null) {
      bool = wheelAdapter.getItemsCount();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public int getTextWidth(Paint paramPaint, String paramString) {
    int j = 0;
    byte b = 0;
    int i = j;
    if (paramString != null) {
      i = j;
      if (paramString.length() > 0) {
        j = paramString.length();
        float[] arrayOfFloat = new float[j];
        paramPaint.getTextWidths(paramString, arrayOfFloat);
        i = 0;
        while (b < j) {
          i += (int)Math.ceil(arrayOfFloat[b]);
          b++;
        } 
      } 
    } 
    return i;
  }
  
  public float getTotalScrollY() {
    return this.totalScrollY;
  }
  
  public void isCenterLabel(boolean paramBoolean) {
    this.isCenterLabel = paramBoolean;
  }
  
  public boolean isLoop() {
    return this.isLoop;
  }
  
  protected void onDraw(Canvas paramCanvas) {
    // Byte code:
    //   0: aload_0
    //   1: getfield adapter : Lcom/contrarywind/adapter/WheelAdapter;
    //   4: ifnonnull -> 8
    //   7: return
    //   8: aload_0
    //   9: getfield initPosition : I
    //   12: istore #10
    //   14: iconst_0
    //   15: istore #12
    //   17: iconst_0
    //   18: iload #10
    //   20: invokestatic max : (II)I
    //   23: aload_0
    //   24: getfield adapter : Lcom/contrarywind/adapter/WheelAdapter;
    //   27: invokeinterface getItemsCount : ()I
    //   32: iconst_1
    //   33: isub
    //   34: invokestatic min : (II)I
    //   37: istore #11
    //   39: aload_0
    //   40: iload #11
    //   42: putfield initPosition : I
    //   45: aload_0
    //   46: getfield totalScrollY : F
    //   49: aload_0
    //   50: getfield itemHeight : F
    //   53: fdiv
    //   54: f2i
    //   55: istore #10
    //   57: aload_0
    //   58: iload #11
    //   60: iload #10
    //   62: aload_0
    //   63: getfield adapter : Lcom/contrarywind/adapter/WheelAdapter;
    //   66: invokeinterface getItemsCount : ()I
    //   71: irem
    //   72: iadd
    //   73: putfield preCurrentIndex : I
    //   76: goto -> 91
    //   79: astore #13
    //   81: ldc_w 'WheelView'
    //   84: ldc_w '出错了！adapter.getItemsCount() == 0，联动数据不匹配'
    //   87: invokestatic e : (Ljava/lang/String;Ljava/lang/String;)I
    //   90: pop
    //   91: aload_0
    //   92: getfield isLoop : Z
    //   95: ifne -> 146
    //   98: aload_0
    //   99: getfield preCurrentIndex : I
    //   102: ifge -> 110
    //   105: aload_0
    //   106: iconst_0
    //   107: putfield preCurrentIndex : I
    //   110: aload_0
    //   111: getfield preCurrentIndex : I
    //   114: aload_0
    //   115: getfield adapter : Lcom/contrarywind/adapter/WheelAdapter;
    //   118: invokeinterface getItemsCount : ()I
    //   123: iconst_1
    //   124: isub
    //   125: if_icmple -> 207
    //   128: aload_0
    //   129: aload_0
    //   130: getfield adapter : Lcom/contrarywind/adapter/WheelAdapter;
    //   133: invokeinterface getItemsCount : ()I
    //   138: iconst_1
    //   139: isub
    //   140: putfield preCurrentIndex : I
    //   143: goto -> 207
    //   146: aload_0
    //   147: getfield preCurrentIndex : I
    //   150: ifge -> 171
    //   153: aload_0
    //   154: aload_0
    //   155: getfield adapter : Lcom/contrarywind/adapter/WheelAdapter;
    //   158: invokeinterface getItemsCount : ()I
    //   163: aload_0
    //   164: getfield preCurrentIndex : I
    //   167: iadd
    //   168: putfield preCurrentIndex : I
    //   171: aload_0
    //   172: getfield preCurrentIndex : I
    //   175: aload_0
    //   176: getfield adapter : Lcom/contrarywind/adapter/WheelAdapter;
    //   179: invokeinterface getItemsCount : ()I
    //   184: iconst_1
    //   185: isub
    //   186: if_icmple -> 207
    //   189: aload_0
    //   190: aload_0
    //   191: getfield preCurrentIndex : I
    //   194: aload_0
    //   195: getfield adapter : Lcom/contrarywind/adapter/WheelAdapter;
    //   198: invokeinterface getItemsCount : ()I
    //   203: isub
    //   204: putfield preCurrentIndex : I
    //   207: aload_0
    //   208: getfield totalScrollY : F
    //   211: aload_0
    //   212: getfield itemHeight : F
    //   215: frem
    //   216: fstore #5
    //   218: aload_0
    //   219: getfield dividerType : Lcom/contrarywind/view/WheelView$DividerType;
    //   222: astore #13
    //   224: getstatic com/contrarywind/view/WheelView$DividerType.WRAP : Lcom/contrarywind/view/WheelView$DividerType;
    //   227: astore #14
    //   229: ldc_w 10.0
    //   232: fstore #6
    //   234: aload #13
    //   236: aload #14
    //   238: if_acmpne -> 360
    //   241: aload_0
    //   242: getfield label : Ljava/lang/String;
    //   245: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   248: ifeq -> 267
    //   251: aload_0
    //   252: getfield measuredWidth : I
    //   255: aload_0
    //   256: getfield maxTextWidth : I
    //   259: isub
    //   260: iconst_2
    //   261: idiv
    //   262: istore #10
    //   264: goto -> 280
    //   267: aload_0
    //   268: getfield measuredWidth : I
    //   271: aload_0
    //   272: getfield maxTextWidth : I
    //   275: isub
    //   276: iconst_4
    //   277: idiv
    //   278: istore #10
    //   280: iload #10
    //   282: bipush #12
    //   284: isub
    //   285: i2f
    //   286: fstore #4
    //   288: fload #4
    //   290: fconst_0
    //   291: fcmpg
    //   292: ifgt -> 303
    //   295: ldc_w 10.0
    //   298: fstore #4
    //   300: goto -> 303
    //   303: aload_0
    //   304: getfield measuredWidth : I
    //   307: i2f
    //   308: fload #4
    //   310: fsub
    //   311: fstore #6
    //   313: aload_0
    //   314: getfield firstLineY : F
    //   317: fstore #7
    //   319: aload_1
    //   320: fload #4
    //   322: fload #7
    //   324: fload #6
    //   326: fload #7
    //   328: aload_0
    //   329: getfield paintIndicator : Landroid/graphics/Paint;
    //   332: invokevirtual drawLine : (FFFFLandroid/graphics/Paint;)V
    //   335: aload_0
    //   336: getfield secondLineY : F
    //   339: fstore #7
    //   341: aload_1
    //   342: fload #4
    //   344: fload #7
    //   346: fload #6
    //   348: fload #7
    //   350: aload_0
    //   351: getfield paintIndicator : Landroid/graphics/Paint;
    //   354: invokevirtual drawLine : (FFFFLandroid/graphics/Paint;)V
    //   357: goto -> 555
    //   360: aload_0
    //   361: getfield dividerType : Lcom/contrarywind/view/WheelView$DividerType;
    //   364: getstatic com/contrarywind/view/WheelView$DividerType.CIRCLE : Lcom/contrarywind/view/WheelView$DividerType;
    //   367: if_acmpne -> 507
    //   370: aload_0
    //   371: getfield paintIndicator : Landroid/graphics/Paint;
    //   374: getstatic android/graphics/Paint$Style.STROKE : Landroid/graphics/Paint$Style;
    //   377: invokevirtual setStyle : (Landroid/graphics/Paint$Style;)V
    //   380: aload_0
    //   381: getfield paintIndicator : Landroid/graphics/Paint;
    //   384: aload_0
    //   385: getfield dividerWidth : I
    //   388: i2f
    //   389: invokevirtual setStrokeWidth : (F)V
    //   392: aload_0
    //   393: getfield label : Ljava/lang/String;
    //   396: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   399: ifeq -> 419
    //   402: aload_0
    //   403: getfield measuredWidth : I
    //   406: aload_0
    //   407: getfield maxTextWidth : I
    //   410: isub
    //   411: i2f
    //   412: fconst_2
    //   413: fdiv
    //   414: fstore #4
    //   416: goto -> 434
    //   419: aload_0
    //   420: getfield measuredWidth : I
    //   423: aload_0
    //   424: getfield maxTextWidth : I
    //   427: isub
    //   428: i2f
    //   429: ldc 4.0
    //   431: fdiv
    //   432: fstore #4
    //   434: fload #4
    //   436: ldc_w 12.0
    //   439: fsub
    //   440: fstore #4
    //   442: fload #4
    //   444: fconst_0
    //   445: fcmpg
    //   446: ifgt -> 456
    //   449: fload #6
    //   451: fstore #4
    //   453: goto -> 456
    //   456: aload_0
    //   457: getfield measuredWidth : I
    //   460: i2f
    //   461: fload #4
    //   463: fsub
    //   464: fload #4
    //   466: fsub
    //   467: aload_0
    //   468: getfield itemHeight : F
    //   471: invokestatic max : (FF)F
    //   474: ldc_w 1.8
    //   477: fdiv
    //   478: fstore #4
    //   480: aload_1
    //   481: aload_0
    //   482: getfield measuredWidth : I
    //   485: i2f
    //   486: fconst_2
    //   487: fdiv
    //   488: aload_0
    //   489: getfield measuredHeight : I
    //   492: i2f
    //   493: fconst_2
    //   494: fdiv
    //   495: fload #4
    //   497: aload_0
    //   498: getfield paintIndicator : Landroid/graphics/Paint;
    //   501: invokevirtual drawCircle : (FFFLandroid/graphics/Paint;)V
    //   504: goto -> 555
    //   507: aload_0
    //   508: getfield firstLineY : F
    //   511: fstore #4
    //   513: aload_1
    //   514: fconst_0
    //   515: fload #4
    //   517: aload_0
    //   518: getfield measuredWidth : I
    //   521: i2f
    //   522: fload #4
    //   524: aload_0
    //   525: getfield paintIndicator : Landroid/graphics/Paint;
    //   528: invokevirtual drawLine : (FFFFLandroid/graphics/Paint;)V
    //   531: aload_0
    //   532: getfield secondLineY : F
    //   535: fstore #4
    //   537: aload_1
    //   538: fconst_0
    //   539: fload #4
    //   541: aload_0
    //   542: getfield measuredWidth : I
    //   545: i2f
    //   546: fload #4
    //   548: aload_0
    //   549: getfield paintIndicator : Landroid/graphics/Paint;
    //   552: invokevirtual drawLine : (FFFFLandroid/graphics/Paint;)V
    //   555: aload_0
    //   556: getfield label : Ljava/lang/String;
    //   559: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   562: ifne -> 619
    //   565: aload_0
    //   566: getfield isCenterLabel : Z
    //   569: ifeq -> 619
    //   572: aload_0
    //   573: getfield measuredWidth : I
    //   576: istore #10
    //   578: aload_0
    //   579: aload_0
    //   580: getfield paintCenterText : Landroid/graphics/Paint;
    //   583: aload_0
    //   584: getfield label : Ljava/lang/String;
    //   587: invokevirtual getTextWidth : (Landroid/graphics/Paint;Ljava/lang/String;)I
    //   590: istore #11
    //   592: aload_1
    //   593: aload_0
    //   594: getfield label : Ljava/lang/String;
    //   597: iload #10
    //   599: iload #11
    //   601: isub
    //   602: i2f
    //   603: aload_0
    //   604: getfield CENTER_CONTENT_OFFSET : F
    //   607: fsub
    //   608: aload_0
    //   609: getfield centerY : F
    //   612: aload_0
    //   613: getfield paintCenterText : Landroid/graphics/Paint;
    //   616: invokevirtual drawText : (Ljava/lang/String;FFLandroid/graphics/Paint;)V
    //   619: iconst_0
    //   620: istore #10
    //   622: fload #5
    //   624: fstore #4
    //   626: aload_0
    //   627: getfield itemsVisible : I
    //   630: istore #11
    //   632: iload #10
    //   634: iload #11
    //   636: if_icmpge -> 1461
    //   639: aload_0
    //   640: getfield preCurrentIndex : I
    //   643: iload #11
    //   645: iconst_2
    //   646: idiv
    //   647: iload #10
    //   649: isub
    //   650: isub
    //   651: istore #11
    //   653: aload_0
    //   654: getfield isLoop : Z
    //   657: ifeq -> 684
    //   660: aload_0
    //   661: iload #11
    //   663: invokespecial getLoopMappingIndex : (I)I
    //   666: istore #11
    //   668: aload_0
    //   669: getfield adapter : Lcom/contrarywind/adapter/WheelAdapter;
    //   672: iload #11
    //   674: invokeinterface getItem : (I)Ljava/lang/Object;
    //   679: astore #13
    //   681: goto -> 729
    //   684: ldc_w ''
    //   687: astore #13
    //   689: iload #11
    //   691: ifge -> 697
    //   694: goto -> 729
    //   697: iload #11
    //   699: aload_0
    //   700: getfield adapter : Lcom/contrarywind/adapter/WheelAdapter;
    //   703: invokeinterface getItemsCount : ()I
    //   708: iconst_1
    //   709: isub
    //   710: if_icmple -> 716
    //   713: goto -> 729
    //   716: aload_0
    //   717: getfield adapter : Lcom/contrarywind/adapter/WheelAdapter;
    //   720: iload #11
    //   722: invokeinterface getItem : (I)Ljava/lang/Object;
    //   727: astore #13
    //   729: aload_1
    //   730: invokevirtual save : ()I
    //   733: pop
    //   734: aload_0
    //   735: getfield itemHeight : F
    //   738: iload #10
    //   740: i2f
    //   741: fmul
    //   742: fload #4
    //   744: fsub
    //   745: aload_0
    //   746: getfield radius : I
    //   749: i2f
    //   750: fdiv
    //   751: f2d
    //   752: dstore_2
    //   753: ldc2_w 90.0
    //   756: dload_2
    //   757: ldc2_w 3.141592653589793
    //   760: ddiv
    //   761: ldc2_w 180.0
    //   764: dmul
    //   765: dsub
    //   766: d2f
    //   767: fstore #9
    //   769: fload #9
    //   771: ldc_w 90.0
    //   774: fcmpl
    //   775: ifgt -> 1451
    //   778: fload #9
    //   780: ldc_w -90.0
    //   783: fcmpg
    //   784: ifge -> 790
    //   787: goto -> 1451
    //   790: aload_0
    //   791: getfield isCenterLabel : Z
    //   794: ifne -> 850
    //   797: aload_0
    //   798: getfield label : Ljava/lang/String;
    //   801: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   804: ifne -> 850
    //   807: aload_0
    //   808: aload #13
    //   810: invokespecial getContentText : (Ljava/lang/Object;)Ljava/lang/String;
    //   813: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   816: ifne -> 850
    //   819: new java/lang/StringBuilder
    //   822: dup
    //   823: invokespecial <init> : ()V
    //   826: aload_0
    //   827: aload #13
    //   829: invokespecial getContentText : (Ljava/lang/Object;)Ljava/lang/String;
    //   832: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   835: aload_0
    //   836: getfield label : Ljava/lang/String;
    //   839: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   842: invokevirtual toString : ()Ljava/lang/String;
    //   845: astore #13
    //   847: goto -> 858
    //   850: aload_0
    //   851: aload #13
    //   853: invokespecial getContentText : (Ljava/lang/Object;)Ljava/lang/String;
    //   856: astore #13
    //   858: fload #9
    //   860: invokestatic abs : (F)F
    //   863: ldc_w 90.0
    //   866: fdiv
    //   867: f2d
    //   868: ldc2_w 2.2
    //   871: invokestatic pow : (DD)D
    //   874: d2f
    //   875: fstore #5
    //   877: aload_0
    //   878: aload #13
    //   880: invokespecial reMeasureTextSize : (Ljava/lang/String;)V
    //   883: aload_0
    //   884: aload #13
    //   886: invokespecial measuredCenterContentStart : (Ljava/lang/String;)V
    //   889: aload_0
    //   890: aload #13
    //   892: invokespecial measuredOutContentStart : (Ljava/lang/String;)V
    //   895: aload_0
    //   896: getfield radius : I
    //   899: i2d
    //   900: dload_2
    //   901: invokestatic cos : (D)D
    //   904: aload_0
    //   905: getfield radius : I
    //   908: i2d
    //   909: dmul
    //   910: dsub
    //   911: dload_2
    //   912: invokestatic sin : (D)D
    //   915: aload_0
    //   916: getfield maxTextHeight : I
    //   919: i2d
    //   920: dmul
    //   921: ldc2_w 2.0
    //   924: ddiv
    //   925: dsub
    //   926: d2f
    //   927: fstore #7
    //   929: aload_1
    //   930: fconst_0
    //   931: fload #7
    //   933: invokevirtual translate : (FF)V
    //   936: aload_0
    //   937: getfield firstLineY : F
    //   940: fstore #8
    //   942: fload #7
    //   944: fload #8
    //   946: fcmpg
    //   947: ifgt -> 1106
    //   950: aload_0
    //   951: getfield maxTextHeight : I
    //   954: i2f
    //   955: fload #7
    //   957: fadd
    //   958: fload #8
    //   960: fcmpl
    //   961: iflt -> 1106
    //   964: aload_1
    //   965: invokevirtual save : ()I
    //   968: pop
    //   969: aload_1
    //   970: fconst_0
    //   971: fconst_0
    //   972: aload_0
    //   973: getfield measuredWidth : I
    //   976: i2f
    //   977: aload_0
    //   978: getfield firstLineY : F
    //   981: fload #7
    //   983: fsub
    //   984: invokevirtual clipRect : (FFFF)Z
    //   987: pop
    //   988: aload_1
    //   989: fconst_1
    //   990: dload_2
    //   991: invokestatic sin : (D)D
    //   994: d2f
    //   995: ldc 0.8
    //   997: fmul
    //   998: invokevirtual scale : (FF)V
    //   1001: aload_0
    //   1002: fload #5
    //   1004: fload #9
    //   1006: invokespecial setOutPaintStyle : (FF)V
    //   1009: aload_1
    //   1010: aload #13
    //   1012: aload_0
    //   1013: getfield drawOutContentStart : I
    //   1016: i2f
    //   1017: aload_0
    //   1018: getfield maxTextHeight : I
    //   1021: i2f
    //   1022: aload_0
    //   1023: getfield paintOuterText : Landroid/graphics/Paint;
    //   1026: invokevirtual drawText : (Ljava/lang/String;FFLandroid/graphics/Paint;)V
    //   1029: aload_1
    //   1030: invokevirtual restore : ()V
    //   1033: aload_1
    //   1034: invokevirtual save : ()I
    //   1037: pop
    //   1038: aload_1
    //   1039: fconst_0
    //   1040: aload_0
    //   1041: getfield firstLineY : F
    //   1044: fload #7
    //   1046: fsub
    //   1047: aload_0
    //   1048: getfield measuredWidth : I
    //   1051: i2f
    //   1052: aload_0
    //   1053: getfield itemHeight : F
    //   1056: f2i
    //   1057: i2f
    //   1058: invokevirtual clipRect : (FFFF)Z
    //   1061: pop
    //   1062: aload_1
    //   1063: fconst_1
    //   1064: dload_2
    //   1065: invokestatic sin : (D)D
    //   1068: d2f
    //   1069: fconst_1
    //   1070: fmul
    //   1071: invokevirtual scale : (FF)V
    //   1074: aload_1
    //   1075: aload #13
    //   1077: aload_0
    //   1078: getfield drawCenterContentStart : I
    //   1081: i2f
    //   1082: aload_0
    //   1083: getfield maxTextHeight : I
    //   1086: i2f
    //   1087: aload_0
    //   1088: getfield CENTER_CONTENT_OFFSET : F
    //   1091: fsub
    //   1092: aload_0
    //   1093: getfield paintCenterText : Landroid/graphics/Paint;
    //   1096: invokevirtual drawText : (Ljava/lang/String;FFLandroid/graphics/Paint;)V
    //   1099: aload_1
    //   1100: invokevirtual restore : ()V
    //   1103: goto -> 1429
    //   1106: aload_0
    //   1107: getfield secondLineY : F
    //   1110: fstore #6
    //   1112: fload #7
    //   1114: fload #6
    //   1116: fcmpg
    //   1117: ifgt -> 1276
    //   1120: aload_0
    //   1121: getfield maxTextHeight : I
    //   1124: i2f
    //   1125: fload #7
    //   1127: fadd
    //   1128: fload #6
    //   1130: fcmpl
    //   1131: iflt -> 1276
    //   1134: aload_1
    //   1135: invokevirtual save : ()I
    //   1138: pop
    //   1139: aload_1
    //   1140: fconst_0
    //   1141: fconst_0
    //   1142: aload_0
    //   1143: getfield measuredWidth : I
    //   1146: i2f
    //   1147: aload_0
    //   1148: getfield secondLineY : F
    //   1151: fload #7
    //   1153: fsub
    //   1154: invokevirtual clipRect : (FFFF)Z
    //   1157: pop
    //   1158: aload_1
    //   1159: fconst_1
    //   1160: dload_2
    //   1161: invokestatic sin : (D)D
    //   1164: d2f
    //   1165: fconst_1
    //   1166: fmul
    //   1167: invokevirtual scale : (FF)V
    //   1170: aload_1
    //   1171: aload #13
    //   1173: aload_0
    //   1174: getfield drawCenterContentStart : I
    //   1177: i2f
    //   1178: aload_0
    //   1179: getfield maxTextHeight : I
    //   1182: i2f
    //   1183: aload_0
    //   1184: getfield CENTER_CONTENT_OFFSET : F
    //   1187: fsub
    //   1188: aload_0
    //   1189: getfield paintCenterText : Landroid/graphics/Paint;
    //   1192: invokevirtual drawText : (Ljava/lang/String;FFLandroid/graphics/Paint;)V
    //   1195: aload_1
    //   1196: invokevirtual restore : ()V
    //   1199: aload_1
    //   1200: invokevirtual save : ()I
    //   1203: pop
    //   1204: aload_1
    //   1205: fconst_0
    //   1206: aload_0
    //   1207: getfield secondLineY : F
    //   1210: fload #7
    //   1212: fsub
    //   1213: aload_0
    //   1214: getfield measuredWidth : I
    //   1217: i2f
    //   1218: aload_0
    //   1219: getfield itemHeight : F
    //   1222: f2i
    //   1223: i2f
    //   1224: invokevirtual clipRect : (FFFF)Z
    //   1227: pop
    //   1228: aload_1
    //   1229: fconst_1
    //   1230: dload_2
    //   1231: invokestatic sin : (D)D
    //   1234: d2f
    //   1235: ldc 0.8
    //   1237: fmul
    //   1238: invokevirtual scale : (FF)V
    //   1241: aload_0
    //   1242: fload #5
    //   1244: fload #9
    //   1246: invokespecial setOutPaintStyle : (FF)V
    //   1249: aload_1
    //   1250: aload #13
    //   1252: aload_0
    //   1253: getfield drawOutContentStart : I
    //   1256: i2f
    //   1257: aload_0
    //   1258: getfield maxTextHeight : I
    //   1261: i2f
    //   1262: aload_0
    //   1263: getfield paintOuterText : Landroid/graphics/Paint;
    //   1266: invokevirtual drawText : (Ljava/lang/String;FFLandroid/graphics/Paint;)V
    //   1269: aload_1
    //   1270: invokevirtual restore : ()V
    //   1273: goto -> 1103
    //   1276: fload #7
    //   1278: fload #8
    //   1280: fcmpl
    //   1281: iflt -> 1354
    //   1284: aload_0
    //   1285: getfield maxTextHeight : I
    //   1288: istore #11
    //   1290: iload #11
    //   1292: i2f
    //   1293: fload #7
    //   1295: fadd
    //   1296: fload #6
    //   1298: fcmpg
    //   1299: ifgt -> 1354
    //   1302: iload #11
    //   1304: i2f
    //   1305: fstore #6
    //   1307: aload_0
    //   1308: getfield CENTER_CONTENT_OFFSET : F
    //   1311: fstore #5
    //   1313: aload_1
    //   1314: aload #13
    //   1316: aload_0
    //   1317: getfield drawCenterContentStart : I
    //   1320: i2f
    //   1321: fload #6
    //   1323: fload #5
    //   1325: fsub
    //   1326: aload_0
    //   1327: getfield paintCenterText : Landroid/graphics/Paint;
    //   1330: invokevirtual drawText : (Ljava/lang/String;FFLandroid/graphics/Paint;)V
    //   1333: aload_0
    //   1334: aload_0
    //   1335: getfield preCurrentIndex : I
    //   1338: aload_0
    //   1339: getfield itemsVisible : I
    //   1342: iconst_2
    //   1343: idiv
    //   1344: iload #10
    //   1346: isub
    //   1347: isub
    //   1348: putfield selectedItem : I
    //   1351: goto -> 1103
    //   1354: aload_1
    //   1355: invokevirtual save : ()I
    //   1358: pop
    //   1359: aload_1
    //   1360: iconst_0
    //   1361: iconst_0
    //   1362: aload_0
    //   1363: getfield measuredWidth : I
    //   1366: aload_0
    //   1367: getfield itemHeight : F
    //   1370: f2i
    //   1371: invokevirtual clipRect : (IIII)Z
    //   1374: pop
    //   1375: aload_1
    //   1376: fconst_1
    //   1377: dload_2
    //   1378: invokestatic sin : (D)D
    //   1381: d2f
    //   1382: ldc 0.8
    //   1384: fmul
    //   1385: invokevirtual scale : (FF)V
    //   1388: aload_0
    //   1389: fload #5
    //   1391: fload #9
    //   1393: invokespecial setOutPaintStyle : (FF)V
    //   1396: aload_1
    //   1397: aload #13
    //   1399: aload_0
    //   1400: getfield drawOutContentStart : I
    //   1403: i2f
    //   1404: aload_0
    //   1405: getfield textXOffset : I
    //   1408: i2f
    //   1409: fload #5
    //   1411: fmul
    //   1412: fadd
    //   1413: aload_0
    //   1414: getfield maxTextHeight : I
    //   1417: i2f
    //   1418: aload_0
    //   1419: getfield paintOuterText : Landroid/graphics/Paint;
    //   1422: invokevirtual drawText : (Ljava/lang/String;FFLandroid/graphics/Paint;)V
    //   1425: aload_1
    //   1426: invokevirtual restore : ()V
    //   1429: iconst_0
    //   1430: istore #12
    //   1432: aload_1
    //   1433: invokevirtual restore : ()V
    //   1436: aload_0
    //   1437: getfield paintCenterText : Landroid/graphics/Paint;
    //   1440: aload_0
    //   1441: getfield textSize : I
    //   1444: i2f
    //   1445: invokevirtual setTextSize : (F)V
    //   1448: goto -> 1455
    //   1451: aload_1
    //   1452: invokevirtual restore : ()V
    //   1455: iinc #10, 1
    //   1458: goto -> 626
    //   1461: return
    // Exception table:
    //   from	to	target	type
    //   57	76	79	java/lang/ArithmeticException
  }
  
  public final void onItemSelected() {
    if (this.onItemSelectedListener != null)
      postDelayed(new Runnable() {
            final WheelView this$0;
            
            public void run() {
              WheelView.this.onItemSelectedListener.onItemSelected(WheelView.this.getCurrentItem());
            }
          },  200L); 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    this.widthMeasureSpec = paramInt1;
    reMeasure();
    setMeasuredDimension(this.measuredWidth, this.measuredHeight);
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    boolean bool = this.gestureDetector.onTouchEvent(paramMotionEvent);
    float f3 = -this.initPosition;
    float f2 = this.itemHeight;
    float f4 = (this.adapter.getItemsCount() - 1 - this.initPosition);
    float f1 = this.itemHeight;
    int i = paramMotionEvent.getAction();
    if (i != 0) {
      if (i != 2) {
        if (!bool) {
          f1 = paramMotionEvent.getY();
          i = this.radius;
          double d2 = Math.acos(((i - f1) / i));
          double d1 = this.radius;
          f1 = this.itemHeight;
          i = (int)((d2 * d1 + (f1 / 2.0F)) / f1);
          float f = this.totalScrollY;
          this.mOffset = (int)((i - this.itemsVisible / 2) * f1 - (f % f1 + f1) % f1);
          if (System.currentTimeMillis() - this.startTime > 120L) {
            smoothScroll(ACTION.DAGGLE);
          } else {
            smoothScroll(ACTION.CLICK);
          } 
        } 
      } else {
        float f6 = this.previousY - paramMotionEvent.getRawY();
        this.previousY = paramMotionEvent.getRawY();
        float f5 = this.totalScrollY + f6;
        this.totalScrollY = f5;
        if (!this.isLoop) {
          float f = this.itemHeight;
          if ((f5 - f * 0.25F < f3 * f2 && f6 < 0.0F) || (f * 0.25F + f5 > f4 * f1 && f6 > 0.0F)) {
            this.totalScrollY = f5 - f6;
            return true;
          } 
        } 
      } 
    } else {
      this.startTime = System.currentTimeMillis();
      cancelFuture();
      this.previousY = paramMotionEvent.getRawY();
    } 
    if (paramMotionEvent.getAction() != 0)
      invalidate(); 
    return true;
  }
  
  public final void scrollBy(float paramFloat) {
    cancelFuture();
    this.mFuture = this.mExecutor.scheduleWithFixedDelay((Runnable)new InertiaTimerTask(this, paramFloat), 0L, 5L, TimeUnit.MILLISECONDS);
  }
  
  public final void setAdapter(WheelAdapter paramWheelAdapter) {
    this.adapter = paramWheelAdapter;
    reMeasure();
    invalidate();
  }
  
  public void setAlphaGradient(boolean paramBoolean) {
    this.isAlphaGradient = paramBoolean;
  }
  
  public final void setCurrentItem(int paramInt) {
    this.selectedItem = paramInt;
    this.initPosition = paramInt;
    this.totalScrollY = 0.0F;
    invalidate();
  }
  
  public final void setCyclic(boolean paramBoolean) {
    this.isLoop = paramBoolean;
  }
  
  public void setDividerColor(int paramInt) {
    this.dividerColor = paramInt;
    this.paintIndicator.setColor(paramInt);
  }
  
  public void setDividerType(DividerType paramDividerType) {
    this.dividerType = paramDividerType;
  }
  
  public void setDividerWidth(int paramInt) {
    this.dividerWidth = paramInt;
    this.paintIndicator.setStrokeWidth(paramInt);
  }
  
  public void setGravity(int paramInt) {
    this.mGravity = paramInt;
  }
  
  public void setIsOptions(boolean paramBoolean) {
    this.isOptions = paramBoolean;
  }
  
  public void setItemsVisibleCount(int paramInt) {
    int i = paramInt;
    if (paramInt % 2 == 0)
      i = paramInt + 1; 
    this.itemsVisible = i + 2;
  }
  
  public void setLabel(String paramString) {
    this.label = paramString;
  }
  
  public void setLineSpacingMultiplier(float paramFloat) {
    if (paramFloat != 0.0F) {
      this.lineSpacingMultiplier = paramFloat;
      judgeLineSpace();
    } 
  }
  
  public final void setOnItemSelectedListener(OnItemSelectedListener paramOnItemSelectedListener) {
    this.onItemSelectedListener = paramOnItemSelectedListener;
  }
  
  public void setTextColorCenter(int paramInt) {
    this.textColorCenter = paramInt;
    this.paintCenterText.setColor(paramInt);
  }
  
  public void setTextColorOut(int paramInt) {
    this.textColorOut = paramInt;
    this.paintOuterText.setColor(paramInt);
  }
  
  public final void setTextSize(float paramFloat) {
    if (paramFloat > 0.0F) {
      int i = (int)((this.context.getResources().getDisplayMetrics()).density * paramFloat);
      this.textSize = i;
      this.paintOuterText.setTextSize(i);
      this.paintCenterText.setTextSize(this.textSize);
    } 
  }
  
  public void setTextXOffset(int paramInt) {
    this.textXOffset = paramInt;
    if (paramInt != 0)
      this.paintCenterText.setTextScaleX(1.0F); 
  }
  
  public void setTotalScrollY(float paramFloat) {
    this.totalScrollY = paramFloat;
  }
  
  public final void setTypeface(Typeface paramTypeface) {
    this.typeface = paramTypeface;
    this.paintOuterText.setTypeface(paramTypeface);
    this.paintCenterText.setTypeface(this.typeface);
  }
  
  public void smoothScroll(ACTION paramACTION) {
    cancelFuture();
    if (paramACTION == ACTION.FLING || paramACTION == ACTION.DAGGLE) {
      float f1 = this.totalScrollY;
      float f2 = this.itemHeight;
      int i = (int)((f1 % f2 + f2) % f2);
      this.mOffset = i;
      if (i > f2 / 2.0F) {
        this.mOffset = (int)(f2 - i);
      } else {
        this.mOffset = -i;
      } 
    } 
    this.mFuture = this.mExecutor.scheduleWithFixedDelay((Runnable)new SmoothScrollTimerTask(this, this.mOffset), 0L, 10L, TimeUnit.MILLISECONDS);
  }
  
  public enum ACTION {
    CLICK, DAGGLE, FLING;
    
    private static final ACTION[] $VALUES;
    
    static {
      ACTION aCTION2 = new ACTION("CLICK", 0);
      CLICK = aCTION2;
      ACTION aCTION3 = new ACTION("FLING", 1);
      FLING = aCTION3;
      ACTION aCTION1 = new ACTION("DAGGLE", 2);
      DAGGLE = aCTION1;
      $VALUES = new ACTION[] { aCTION2, aCTION3, aCTION1 };
    }
  }
  
  public enum DividerType {
    CIRCLE, FILL, WRAP;
    
    private static final DividerType[] $VALUES;
    
    static {
      DividerType dividerType1 = new DividerType("FILL", 0);
      FILL = dividerType1;
      DividerType dividerType3 = new DividerType("WRAP", 1);
      WRAP = dividerType3;
      DividerType dividerType2 = new DividerType("CIRCLE", 2);
      CIRCLE = dividerType2;
      $VALUES = new DividerType[] { dividerType1, dividerType3, dividerType2 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\contrarywind\view\WheelView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */