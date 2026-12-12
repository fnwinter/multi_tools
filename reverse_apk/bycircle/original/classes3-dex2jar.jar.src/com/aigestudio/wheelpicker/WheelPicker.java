package com.aigestudio.wheelpicker;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Camera;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Region;
import android.graphics.Typeface;
import android.os.Handler;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.Scroller;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

public class WheelPicker extends View implements IDebug, IWheelPicker, Runnable {
  public static final int ALIGN_CENTER = 0;
  
  public static final int ALIGN_LEFT = 1;
  
  public static final int ALIGN_RIGHT = 2;
  
  public static final int SCROLL_STATE_DRAGGING = 1;
  
  public static final int SCROLL_STATE_IDLE = 0;
  
  public static final int SCROLL_STATE_SCROLLING = 2;
  
  private static final String TAG = "WheelPicker";
  
  private String fontPath;
  
  private boolean hasAtmospheric;
  
  private boolean hasCurtain;
  
  private boolean hasIndicator;
  
  private boolean hasSameWidth;
  
  private boolean isClick;
  
  private boolean isCurved;
  
  private boolean isCyclic;
  
  private boolean isDebug;
  
  private boolean isForceFinishScroll;
  
  private boolean isTouchTriggered;
  
  private Camera mCamera;
  
  private int mCurrentItemPosition;
  
  private int mCurtainColor;
  
  private List mData;
  
  private int mDownPointY;
  
  private int mDrawnCenterX;
  
  private int mDrawnCenterY;
  
  private int mDrawnItemCount;
  
  private int mHalfDrawnItemCount;
  
  private int mHalfItemHeight;
  
  private int mHalfWheelHeight;
  
  private final Handler mHandler = new Handler();
  
  private int mIndicatorColor;
  
  private int mIndicatorSize;
  
  private int mItemAlign;
  
  private int mItemHeight;
  
  private int mItemSpace;
  
  private int mItemTextColor;
  
  private int mItemTextSize;
  
  private int mLastPointY;
  
  private Matrix mMatrixDepth;
  
  private Matrix mMatrixRotate;
  
  private int mMaxFlingY;
  
  private String mMaxWidthText;
  
  private int mMaximumVelocity = 8000;
  
  private int mMinFlingY;
  
  private int mMinimumVelocity = 50;
  
  private OnItemSelectedListener mOnItemSelectedListener;
  
  private OnWheelChangeListener mOnWheelChangeListener;
  
  private Paint mPaint;
  
  private Rect mRectCurrentItem;
  
  private Rect mRectDrawn;
  
  private Rect mRectIndicatorFoot;
  
  private Rect mRectIndicatorHead;
  
  private int mScrollOffsetY;
  
  private Scroller mScroller;
  
  private int mSelectedItemPosition;
  
  private int mSelectedItemTextColor;
  
  private int mTextMaxHeight;
  
  private int mTextMaxWidth;
  
  private int mTextMaxWidthPosition;
  
  private int mTouchSlop = 8;
  
  private VelocityTracker mTracker;
  
  private int mVisibleItemCount;
  
  private int mWheelCenterX;
  
  private int mWheelCenterY;
  
  public WheelPicker(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public WheelPicker(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.WheelPicker);
    int j = typedArray.getResourceId(R.styleable.WheelPicker_wheel_data, 0);
    Resources resources = getResources();
    int i = j;
    if (j == 0)
      i = R.array.WheelArrayDefault; 
    this.mData = Arrays.asList(resources.getStringArray(i));
    this.mItemTextSize = typedArray.getDimensionPixelSize(R.styleable.WheelPicker_wheel_item_text_size, getResources().getDimensionPixelSize(R.dimen.WheelItemTextSize));
    this.mVisibleItemCount = typedArray.getInt(R.styleable.WheelPicker_wheel_visible_item_count, 7);
    this.mSelectedItemPosition = typedArray.getInt(R.styleable.WheelPicker_wheel_selected_item_position, 0);
    this.hasSameWidth = typedArray.getBoolean(R.styleable.WheelPicker_wheel_same_width, false);
    this.mTextMaxWidthPosition = typedArray.getInt(R.styleable.WheelPicker_wheel_maximum_width_text_position, -1);
    this.mMaxWidthText = typedArray.getString(R.styleable.WheelPicker_wheel_maximum_width_text);
    this.mSelectedItemTextColor = typedArray.getColor(R.styleable.WheelPicker_wheel_selected_item_text_color, -1);
    this.mItemTextColor = typedArray.getColor(R.styleable.WheelPicker_wheel_item_text_color, -7829368);
    this.mItemSpace = typedArray.getDimensionPixelSize(R.styleable.WheelPicker_wheel_item_space, getResources().getDimensionPixelSize(R.dimen.WheelItemSpace));
    this.isCyclic = typedArray.getBoolean(R.styleable.WheelPicker_wheel_cyclic, false);
    this.hasIndicator = typedArray.getBoolean(R.styleable.WheelPicker_wheel_indicator, false);
    this.mIndicatorColor = typedArray.getColor(R.styleable.WheelPicker_wheel_indicator_color, -1166541);
    this.mIndicatorSize = typedArray.getDimensionPixelSize(R.styleable.WheelPicker_wheel_indicator_size, getResources().getDimensionPixelSize(R.dimen.WheelIndicatorSize));
    this.hasCurtain = typedArray.getBoolean(R.styleable.WheelPicker_wheel_curtain, false);
    this.mCurtainColor = typedArray.getColor(R.styleable.WheelPicker_wheel_curtain_color, -1996488705);
    this.hasAtmospheric = typedArray.getBoolean(R.styleable.WheelPicker_wheel_atmospheric, false);
    this.isCurved = typedArray.getBoolean(R.styleable.WheelPicker_wheel_curved, false);
    this.mItemAlign = typedArray.getInt(R.styleable.WheelPicker_wheel_item_align, 0);
    this.fontPath = typedArray.getString(R.styleable.WheelPicker_wheel_font_path);
    typedArray.recycle();
    updateVisibleItemCount();
    Paint paint = new Paint(69);
    this.mPaint = paint;
    paint.setTextSize(this.mItemTextSize);
    if (this.fontPath != null)
      setTypeface(Typeface.createFromAsset(paramContext.getAssets(), this.fontPath)); 
    updateItemTextAlign();
    computeTextSize();
    this.mScroller = new Scroller(getContext());
    ViewConfiguration viewConfiguration = ViewConfiguration.get(getContext());
    this.mMinimumVelocity = viewConfiguration.getScaledMinimumFlingVelocity();
    this.mMaximumVelocity = viewConfiguration.getScaledMaximumFlingVelocity();
    this.mTouchSlop = viewConfiguration.getScaledTouchSlop();
    this.mRectDrawn = new Rect();
    this.mRectIndicatorHead = new Rect();
    this.mRectIndicatorFoot = new Rect();
    this.mRectCurrentItem = new Rect();
    this.mCamera = new Camera();
    this.mMatrixRotate = new Matrix();
    this.mMatrixDepth = new Matrix();
  }
  
  private void computeCurrentItemRect() {
    if (!this.hasCurtain && this.mSelectedItemTextColor == -1)
      return; 
    this.mRectCurrentItem.set(this.mRectDrawn.left, this.mWheelCenterY - this.mHalfItemHeight, this.mRectDrawn.right, this.mWheelCenterY + this.mHalfItemHeight);
  }
  
  private int computeDepth(int paramInt) {
    return (int)(this.mHalfWheelHeight - Math.cos(Math.toRadians(paramInt)) * this.mHalfWheelHeight);
  }
  
  private int computeDistanceToEndPoint(int paramInt) {
    if (Math.abs(paramInt) > this.mHalfItemHeight) {
      if (this.mScrollOffsetY < 0) {
        int j = -this.mItemHeight;
        return j - paramInt;
      } 
      int i = this.mItemHeight;
      return i - paramInt;
    } 
    return -paramInt;
  }
  
  private void computeDrawnCenter() {
    int i = this.mItemAlign;
    if (i != 1) {
      if (i != 2) {
        this.mDrawnCenterX = this.mWheelCenterX;
      } else {
        this.mDrawnCenterX = this.mRectDrawn.right;
      } 
    } else {
      this.mDrawnCenterX = this.mRectDrawn.left;
    } 
    this.mDrawnCenterY = (int)(this.mWheelCenterY - (this.mPaint.ascent() + this.mPaint.descent()) / 2.0F);
  }
  
  private void computeFlingLimitY() {
    int j = this.mSelectedItemPosition;
    int i = this.mItemHeight;
    j *= i;
    if (this.isCyclic) {
      i = Integer.MIN_VALUE;
    } else {
      i = -i * (this.mData.size() - 1) + j;
    } 
    this.mMinFlingY = i;
    i = j;
    if (this.isCyclic)
      i = Integer.MAX_VALUE; 
    this.mMaxFlingY = i;
  }
  
  private void computeIndicatorRect() {
    if (!this.hasIndicator)
      return; 
    int j = this.mIndicatorSize / 2;
    int k = this.mWheelCenterY;
    int m = this.mHalfItemHeight;
    int i = k + m;
    k -= m;
    this.mRectIndicatorHead.set(this.mRectDrawn.left, i - j, this.mRectDrawn.right, i + j);
    this.mRectIndicatorFoot.set(this.mRectDrawn.left, k - j, this.mRectDrawn.right, k + j);
  }
  
  private int computeSpace(int paramInt) {
    return (int)(Math.sin(Math.toRadians(paramInt)) * this.mHalfWheelHeight);
  }
  
  private void computeTextSize() {
    this.mTextMaxHeight = 0;
    this.mTextMaxWidth = 0;
    if (this.hasSameWidth) {
      this.mTextMaxWidth = (int)this.mPaint.measureText(String.valueOf(this.mData.get(0)));
    } else if (isPosInRang(this.mTextMaxWidthPosition)) {
      this.mTextMaxWidth = (int)this.mPaint.measureText(String.valueOf(this.mData.get(this.mTextMaxWidthPosition)));
    } else if (!TextUtils.isEmpty(this.mMaxWidthText)) {
      this.mTextMaxWidth = (int)this.mPaint.measureText(this.mMaxWidthText);
    } else {
      Iterator iterator = this.mData.iterator();
      while (iterator.hasNext()) {
        String str = String.valueOf(iterator.next());
        int i = (int)this.mPaint.measureText(str);
        this.mTextMaxWidth = Math.max(this.mTextMaxWidth, i);
      } 
    } 
    Paint.FontMetrics fontMetrics = this.mPaint.getFontMetrics();
    this.mTextMaxHeight = (int)(fontMetrics.bottom - fontMetrics.top);
  }
  
  private boolean isPosInRang(int paramInt) {
    boolean bool;
    if (paramInt >= 0 && paramInt < this.mData.size()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private int measureSize(int paramInt1, int paramInt2, int paramInt3) {
    if (paramInt1 != 1073741824)
      if (paramInt1 == Integer.MIN_VALUE) {
        paramInt2 = Math.min(paramInt3, paramInt2);
      } else {
        paramInt2 = paramInt3;
      }  
    return paramInt2;
  }
  
  private void updateItemTextAlign() {
    int i = this.mItemAlign;
    if (i != 1) {
      if (i != 2) {
        this.mPaint.setTextAlign(Paint.Align.CENTER);
      } else {
        this.mPaint.setTextAlign(Paint.Align.RIGHT);
      } 
    } else {
      this.mPaint.setTextAlign(Paint.Align.LEFT);
    } 
  }
  
  private void updateVisibleItemCount() {
    int i = this.mVisibleItemCount;
    if (i >= 2) {
      if (i % 2 == 0)
        this.mVisibleItemCount = i + 1; 
      i = this.mVisibleItemCount + 2;
      this.mDrawnItemCount = i;
      this.mHalfDrawnItemCount = i / 2;
      return;
    } 
    throw new ArithmeticException("Wheel's visible item count can not be less than 2!");
  }
  
  public int getCurrentItemPosition() {
    return this.mCurrentItemPosition;
  }
  
  public int getCurtainColor() {
    return this.mCurtainColor;
  }
  
  public List getData() {
    return this.mData;
  }
  
  public int getIndicatorColor() {
    return this.mIndicatorColor;
  }
  
  public int getIndicatorSize() {
    return this.mIndicatorSize;
  }
  
  public int getItemAlign() {
    return this.mItemAlign;
  }
  
  public int getItemSpace() {
    return this.mItemSpace;
  }
  
  public int getItemTextColor() {
    return this.mItemTextColor;
  }
  
  public int getItemTextSize() {
    return this.mItemTextSize;
  }
  
  public String getMaximumWidthText() {
    return this.mMaxWidthText;
  }
  
  public int getMaximumWidthTextPosition() {
    return this.mTextMaxWidthPosition;
  }
  
  public int getSelectedItemPosition() {
    return this.mSelectedItemPosition;
  }
  
  public int getSelectedItemTextColor() {
    return this.mSelectedItemTextColor;
  }
  
  public Typeface getTypeface() {
    Paint paint = this.mPaint;
    return (paint != null) ? paint.getTypeface() : null;
  }
  
  public int getVisibleItemCount() {
    return this.mVisibleItemCount;
  }
  
  public boolean hasAtmospheric() {
    return this.hasAtmospheric;
  }
  
  public boolean hasCurtain() {
    return this.hasCurtain;
  }
  
  public boolean hasIndicator() {
    return this.hasIndicator;
  }
  
  public boolean hasSameWidth() {
    return this.hasSameWidth;
  }
  
  public boolean isCurved() {
    return this.isCurved;
  }
  
  public boolean isCyclic() {
    return this.isCyclic;
  }
  
  protected void onDraw(Canvas paramCanvas) {
    OnWheelChangeListener onWheelChangeListener = this.mOnWheelChangeListener;
    if (onWheelChangeListener != null)
      onWheelChangeListener.onWheelScrolled(this.mScrollOffsetY); 
    if (this.mData.size() == 0)
      return; 
    int j = -this.mScrollOffsetY / this.mItemHeight;
    int i = this.mHalfDrawnItemCount;
    int m = j - i;
    int k = this.mSelectedItemPosition;
    j = -i;
    k += m;
    while (k < this.mSelectedItemPosition + m + this.mDrawnItemCount) {
      String str;
      if (this.isCyclic) {
        int i2 = k % this.mData.size();
        i = i2;
        if (i2 < 0)
          i = i2 + this.mData.size(); 
        str = String.valueOf(this.mData.get(i));
      } else if (isPosInRang(k)) {
        str = String.valueOf(this.mData.get(k));
      } else {
        str = "";
      } 
      this.mPaint.setColor(this.mItemTextColor);
      this.mPaint.setStyle(Paint.Style.FILL);
      i = this.mDrawnCenterY;
      int n = this.mItemHeight;
      int i1 = j * n + i + this.mScrollOffsetY % n;
      if (this.isCurved) {
        float f1 = (i - Math.abs(i - i1) - this.mRectDrawn.top) * 1.0F / (this.mDrawnCenterY - this.mRectDrawn.top);
        i = this.mDrawnCenterY;
        if (i1 > i) {
          i = 1;
        } else if (i1 < i) {
          i = -1;
        } else {
          i = 0;
        } 
        f1 = -(1.0F - f1);
        float f2 = 90.0F;
        float f3 = f1 * 90.0F * i;
        f1 = f3;
        if (f3 < -90.0F)
          f1 = -90.0F; 
        if (f1 > 90.0F)
          f1 = f2; 
        int i2 = (int)f1;
        n = computeSpace(i2);
        i = this.mWheelCenterX;
        int i3 = this.mItemAlign;
        if (i3 != 1) {
          if (i3 == 2)
            i = this.mRectDrawn.right; 
        } else {
          i = this.mRectDrawn.left;
        } 
        i3 = this.mWheelCenterY - n;
        this.mCamera.save();
        this.mCamera.rotateX(f1);
        this.mCamera.getMatrix(this.mMatrixRotate);
        this.mCamera.restore();
        Matrix matrix = this.mMatrixRotate;
        f2 = -i;
        f3 = -i3;
        matrix.preTranslate(f2, f3);
        matrix = this.mMatrixRotate;
        f1 = i;
        float f4 = i3;
        matrix.postTranslate(f1, f4);
        this.mCamera.save();
        this.mCamera.translate(0.0F, 0.0F, computeDepth(i2));
        this.mCamera.getMatrix(this.mMatrixDepth);
        this.mCamera.restore();
        this.mMatrixDepth.preTranslate(f2, f3);
        this.mMatrixDepth.postTranslate(f1, f4);
        this.mMatrixRotate.postConcat(this.mMatrixDepth);
        i = n;
      } else {
        i = 0;
      } 
      if (this.hasAtmospheric) {
        n = this.mDrawnCenterY;
        n = (int)((n - Math.abs(n - i1)) * 1.0F / this.mDrawnCenterY * 255.0F);
        if (n < 0)
          n = 0; 
        this.mPaint.setAlpha(n);
      } 
      n = i1;
      if (this.isCurved)
        n = this.mDrawnCenterY - i; 
      if (this.mSelectedItemTextColor != -1) {
        paramCanvas.save();
        if (this.isCurved)
          paramCanvas.concat(this.mMatrixRotate); 
        paramCanvas.clipRect(this.mRectCurrentItem, Region.Op.DIFFERENCE);
        float f2 = this.mDrawnCenterX;
        float f1 = n;
        paramCanvas.drawText(str, f2, f1, this.mPaint);
        paramCanvas.restore();
        this.mPaint.setColor(this.mSelectedItemTextColor);
        paramCanvas.save();
        if (this.isCurved)
          paramCanvas.concat(this.mMatrixRotate); 
        paramCanvas.clipRect(this.mRectCurrentItem);
        paramCanvas.drawText(str, this.mDrawnCenterX, f1, this.mPaint);
        paramCanvas.restore();
      } else {
        paramCanvas.save();
        paramCanvas.clipRect(this.mRectDrawn);
        if (this.isCurved)
          paramCanvas.concat(this.mMatrixRotate); 
        paramCanvas.drawText(str, this.mDrawnCenterX, n, this.mPaint);
        paramCanvas.restore();
      } 
      if (this.isDebug) {
        paramCanvas.save();
        paramCanvas.clipRect(this.mRectDrawn);
        this.mPaint.setColor(-1166541);
        i = this.mWheelCenterY + this.mItemHeight * j;
        float f1 = this.mRectDrawn.left;
        float f2 = i;
        paramCanvas.drawLine(f1, f2, this.mRectDrawn.right, f2, this.mPaint);
        this.mPaint.setColor(-13421586);
        this.mPaint.setStyle(Paint.Style.STROKE);
        i -= this.mHalfItemHeight;
        paramCanvas.drawRect(this.mRectDrawn.left, i, this.mRectDrawn.right, (i + this.mItemHeight), this.mPaint);
        paramCanvas.restore();
      } 
      k++;
      j++;
    } 
    if (this.hasCurtain) {
      this.mPaint.setColor(this.mCurtainColor);
      this.mPaint.setStyle(Paint.Style.FILL);
      paramCanvas.drawRect(this.mRectCurrentItem, this.mPaint);
    } 
    if (this.hasIndicator) {
      this.mPaint.setColor(this.mIndicatorColor);
      this.mPaint.setStyle(Paint.Style.FILL);
      paramCanvas.drawRect(this.mRectIndicatorHead, this.mPaint);
      paramCanvas.drawRect(this.mRectIndicatorFoot, this.mPaint);
    } 
    if (this.isDebug) {
      this.mPaint.setColor(1144254003);
      this.mPaint.setStyle(Paint.Style.FILL);
      paramCanvas.drawRect(0.0F, 0.0F, getPaddingLeft(), getHeight(), this.mPaint);
      paramCanvas.drawRect(0.0F, 0.0F, getWidth(), getPaddingTop(), this.mPaint);
      paramCanvas.drawRect((getWidth() - getPaddingRight()), 0.0F, getWidth(), getHeight(), this.mPaint);
      paramCanvas.drawRect(0.0F, (getHeight() - getPaddingBottom()), getWidth(), getHeight(), this.mPaint);
    } 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    int j = View.MeasureSpec.getMode(paramInt1);
    int i = View.MeasureSpec.getMode(paramInt2);
    int k = View.MeasureSpec.getSize(paramInt1);
    int m = View.MeasureSpec.getSize(paramInt2);
    int n = this.mTextMaxWidth;
    paramInt2 = this.mTextMaxHeight;
    paramInt1 = this.mVisibleItemCount;
    paramInt2 = paramInt2 * paramInt1 + this.mItemSpace * (paramInt1 - 1);
    paramInt1 = paramInt2;
    if (this.isCurved)
      paramInt1 = (int)((paramInt2 * 2) / Math.PI); 
    if (this.isDebug)
      Log.i(TAG, "Wheel's content size is (" + n + ":" + paramInt1 + ")"); 
    paramInt2 = n + getPaddingLeft() + getPaddingRight();
    paramInt1 += getPaddingTop() + getPaddingBottom();
    if (this.isDebug)
      Log.i(TAG, "Wheel's size is (" + paramInt2 + ":" + paramInt1 + ")"); 
    setMeasuredDimension(measureSize(j, k, paramInt2), measureSize(i, m, paramInt1));
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    this.mRectDrawn.set(getPaddingLeft(), getPaddingTop(), getWidth() - getPaddingRight(), getHeight() - getPaddingBottom());
    if (this.isDebug)
      Log.i(TAG, "Wheel's drawn rect size is (" + this.mRectDrawn.width() + ":" + this.mRectDrawn.height() + ") and location is (" + this.mRectDrawn.left + ":" + this.mRectDrawn.top + ")"); 
    this.mWheelCenterX = this.mRectDrawn.centerX();
    this.mWheelCenterY = this.mRectDrawn.centerY();
    computeDrawnCenter();
    this.mHalfWheelHeight = this.mRectDrawn.height() / 2;
    paramInt1 = this.mRectDrawn.height() / this.mVisibleItemCount;
    this.mItemHeight = paramInt1;
    this.mHalfItemHeight = paramInt1 / 2;
    computeFlingLimitY();
    computeIndicatorRect();
    computeCurrentItemRect();
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    VelocityTracker velocityTracker;
    int i = paramMotionEvent.getAction();
    if (i != 0) {
      if (i != 1) {
        if (i != 2) {
          if (i == 3) {
            if (getParent() != null)
              getParent().requestDisallowInterceptTouchEvent(false); 
            velocityTracker = this.mTracker;
            if (velocityTracker != null) {
              velocityTracker.recycle();
              this.mTracker = null;
            } 
          } 
        } else if (Math.abs(this.mDownPointY - velocityTracker.getY()) < this.mTouchSlop) {
          this.isClick = true;
        } else {
          this.isClick = false;
          this.mTracker.addMovement((MotionEvent)velocityTracker);
          OnWheelChangeListener onWheelChangeListener = this.mOnWheelChangeListener;
          if (onWheelChangeListener != null)
            onWheelChangeListener.onWheelScrollStateChanged(1); 
          float f = velocityTracker.getY() - this.mLastPointY;
          if (Math.abs(f) >= 1.0F) {
            this.mScrollOffsetY = (int)(this.mScrollOffsetY + f);
            this.mLastPointY = (int)velocityTracker.getY();
            invalidate();
          } 
        } 
      } else {
        if (getParent() != null)
          getParent().requestDisallowInterceptTouchEvent(false); 
        if (!this.isClick || this.isForceFinishScroll) {
          this.mTracker.addMovement((MotionEvent)velocityTracker);
          this.mTracker.computeCurrentVelocity(1000, this.mMaximumVelocity);
          this.isForceFinishScroll = false;
          i = (int)this.mTracker.getYVelocity();
          if (Math.abs(i) > this.mMinimumVelocity) {
            this.mScroller.fling(0, this.mScrollOffsetY, 0, i, 0, 0, this.mMinFlingY, this.mMaxFlingY);
            Scroller scroller = this.mScroller;
            scroller.setFinalY(scroller.getFinalY() + computeDistanceToEndPoint(this.mScroller.getFinalY() % this.mItemHeight));
          } else {
            Scroller scroller = this.mScroller;
            i = this.mScrollOffsetY;
            scroller.startScroll(0, i, 0, computeDistanceToEndPoint(i % this.mItemHeight));
          } 
          if (!this.isCyclic) {
            int j = this.mScroller.getFinalY();
            i = this.mMaxFlingY;
            if (j > i) {
              this.mScroller.setFinalY(i);
            } else {
              i = this.mScroller.getFinalY();
              j = this.mMinFlingY;
              if (i < j)
                this.mScroller.setFinalY(j); 
            } 
          } 
          this.mHandler.post(this);
          velocityTracker = this.mTracker;
          if (velocityTracker != null) {
            velocityTracker.recycle();
            this.mTracker = null;
          } 
        } 
      } 
    } else {
      this.isTouchTriggered = true;
      if (getParent() != null)
        getParent().requestDisallowInterceptTouchEvent(true); 
      VelocityTracker velocityTracker1 = this.mTracker;
      if (velocityTracker1 == null) {
        this.mTracker = VelocityTracker.obtain();
      } else {
        velocityTracker1.clear();
      } 
      this.mTracker.addMovement((MotionEvent)velocityTracker);
      if (!this.mScroller.isFinished()) {
        this.mScroller.abortAnimation();
        this.isForceFinishScroll = true;
      } 
      i = (int)velocityTracker.getY();
      this.mLastPointY = i;
      this.mDownPointY = i;
    } 
    return true;
  }
  
  public void run() {
    List list = this.mData;
    if (list != null && list.size() != 0) {
      if (this.mScroller.isFinished() && !this.isForceFinishScroll) {
        int i = this.mItemHeight;
        if (i == 0)
          return; 
        int j = (-this.mScrollOffsetY / i + this.mSelectedItemPosition) % this.mData.size();
        i = j;
        if (j < 0)
          i = j + this.mData.size(); 
        if (this.isDebug)
          Log.i(TAG, i + ":" + this.mData.get(i) + ":" + this.mScrollOffsetY); 
        this.mCurrentItemPosition = i;
        OnItemSelectedListener onItemSelectedListener = this.mOnItemSelectedListener;
        if (onItemSelectedListener != null && this.isTouchTriggered)
          onItemSelectedListener.onItemSelected(this, this.mData.get(i), i); 
        OnWheelChangeListener onWheelChangeListener = this.mOnWheelChangeListener;
        if (onWheelChangeListener != null && this.isTouchTriggered) {
          onWheelChangeListener.onWheelSelected(i);
          this.mOnWheelChangeListener.onWheelScrollStateChanged(0);
        } 
      } 
      if (this.mScroller.computeScrollOffset()) {
        OnWheelChangeListener onWheelChangeListener = this.mOnWheelChangeListener;
        if (onWheelChangeListener != null)
          onWheelChangeListener.onWheelScrollStateChanged(2); 
        this.mScrollOffsetY = this.mScroller.getCurrY();
        postInvalidate();
        this.mHandler.postDelayed(this, 16L);
      } 
    } 
  }
  
  public void setAtmospheric(boolean paramBoolean) {
    this.hasAtmospheric = paramBoolean;
    invalidate();
  }
  
  public void setCurtain(boolean paramBoolean) {
    this.hasCurtain = paramBoolean;
    computeCurrentItemRect();
    invalidate();
  }
  
  public void setCurtainColor(int paramInt) {
    this.mCurtainColor = paramInt;
    invalidate();
  }
  
  public void setCurved(boolean paramBoolean) {
    this.isCurved = paramBoolean;
    requestLayout();
    invalidate();
  }
  
  public void setCyclic(boolean paramBoolean) {
    this.isCyclic = paramBoolean;
    computeFlingLimitY();
    invalidate();
  }
  
  public void setData(List paramList) {
    if (paramList != null) {
      this.mData = paramList;
      if (this.mSelectedItemPosition > paramList.size() - 1 || this.mCurrentItemPosition > paramList.size() - 1) {
        int i = paramList.size() - 1;
        this.mCurrentItemPosition = i;
        this.mSelectedItemPosition = i;
      } else {
        this.mSelectedItemPosition = this.mCurrentItemPosition;
      } 
      this.mScrollOffsetY = 0;
      computeTextSize();
      computeFlingLimitY();
      requestLayout();
      invalidate();
      return;
    } 
    throw new NullPointerException("WheelPicker's data can not be null!");
  }
  
  public void setDebug(boolean paramBoolean) {
    this.isDebug = paramBoolean;
  }
  
  public void setIndicator(boolean paramBoolean) {
    this.hasIndicator = paramBoolean;
    computeIndicatorRect();
    invalidate();
  }
  
  public void setIndicatorColor(int paramInt) {
    this.mIndicatorColor = paramInt;
    invalidate();
  }
  
  public void setIndicatorSize(int paramInt) {
    this.mIndicatorSize = paramInt;
    computeIndicatorRect();
    invalidate();
  }
  
  public void setItemAlign(int paramInt) {
    this.mItemAlign = paramInt;
    updateItemTextAlign();
    computeDrawnCenter();
    invalidate();
  }
  
  public void setItemSpace(int paramInt) {
    this.mItemSpace = paramInt;
    requestLayout();
    invalidate();
  }
  
  public void setItemTextColor(int paramInt) {
    this.mItemTextColor = paramInt;
    invalidate();
  }
  
  public void setItemTextSize(int paramInt) {
    this.mItemTextSize = paramInt;
    this.mPaint.setTextSize(paramInt);
    computeTextSize();
    requestLayout();
    invalidate();
  }
  
  public void setMaximumWidthText(String paramString) {
    if (paramString != null) {
      this.mMaxWidthText = paramString;
      computeTextSize();
      requestLayout();
      invalidate();
      return;
    } 
    throw new NullPointerException("Maximum width text can not be null!");
  }
  
  public void setMaximumWidthTextPosition(int paramInt) {
    if (isPosInRang(paramInt)) {
      this.mTextMaxWidthPosition = paramInt;
      computeTextSize();
      requestLayout();
      invalidate();
      return;
    } 
    throw new ArrayIndexOutOfBoundsException("Maximum width text Position must in [0, " + this.mData.size() + "), but current is " + paramInt);
  }
  
  public void setOnItemSelectedListener(OnItemSelectedListener paramOnItemSelectedListener) {
    this.mOnItemSelectedListener = paramOnItemSelectedListener;
  }
  
  public void setOnWheelChangeListener(OnWheelChangeListener paramOnWheelChangeListener) {
    this.mOnWheelChangeListener = paramOnWheelChangeListener;
  }
  
  public void setSameWidth(boolean paramBoolean) {
    this.hasSameWidth = paramBoolean;
    computeTextSize();
    requestLayout();
    invalidate();
  }
  
  public void setSelectedItemPosition(int paramInt) {
    setSelectedItemPosition(paramInt, true);
  }
  
  public void setSelectedItemPosition(int paramInt, boolean paramBoolean) {
    this.isTouchTriggered = false;
    if (paramBoolean && this.mScroller.isFinished()) {
      int i = getData().size();
      int j = paramInt - this.mCurrentItemPosition;
      if (j == 0)
        return; 
      paramInt = j;
      if (this.isCyclic) {
        paramInt = j;
        if (Math.abs(j) > i / 2) {
          paramInt = i;
          if (j > 0)
            paramInt = -i; 
          paramInt = j + paramInt;
        } 
      } 
      Scroller scroller = this.mScroller;
      scroller.startScroll(0, scroller.getCurrY(), 0, -paramInt * this.mItemHeight);
      this.mHandler.post(this);
    } else {
      if (!this.mScroller.isFinished())
        this.mScroller.abortAnimation(); 
      paramInt = Math.max(Math.min(paramInt, this.mData.size() - 1), 0);
      this.mSelectedItemPosition = paramInt;
      this.mCurrentItemPosition = paramInt;
      this.mScrollOffsetY = 0;
      computeFlingLimitY();
      requestLayout();
      invalidate();
    } 
  }
  
  public void setSelectedItemTextColor(int paramInt) {
    this.mSelectedItemTextColor = paramInt;
    computeCurrentItemRect();
    invalidate();
  }
  
  public void setTypeface(Typeface paramTypeface) {
    Paint paint = this.mPaint;
    if (paint != null)
      paint.setTypeface(paramTypeface); 
    computeTextSize();
    requestLayout();
    invalidate();
  }
  
  public void setVisibleItemCount(int paramInt) {
    this.mVisibleItemCount = paramInt;
    updateVisibleItemCount();
    requestLayout();
  }
  
  public static interface OnItemSelectedListener {
    void onItemSelected(WheelPicker param1WheelPicker, Object param1Object, int param1Int);
  }
  
  public static interface OnWheelChangeListener {
    void onWheelScrollStateChanged(int param1Int);
    
    void onWheelScrolled(int param1Int);
    
    void onWheelSelected(int param1Int);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\aigestudio\wheelpicker\WheelPicker.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */