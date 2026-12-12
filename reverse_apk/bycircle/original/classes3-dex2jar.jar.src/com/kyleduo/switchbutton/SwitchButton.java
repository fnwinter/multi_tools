package com.kyleduo.switchbutton;

import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewParent;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.widget.CompoundButton;

public class SwitchButton extends CompoundButton {
  private static final int[] CHECKED_PRESSED_STATE = new int[] { 16842912, 16842910, 16842919 };
  
  public static final int DEFAULT_ANIMATION_DURATION = 250;
  
  public static final int DEFAULT_THUMB_MARGIN_DP = 2;
  
  public static final float DEFAULT_THUMB_RANGE_RATIO = 1.8F;
  
  public static final int DEFAULT_THUMB_SIZE_DP = 20;
  
  public static final int DEFAULT_TINT_COLOR = 3309506;
  
  private static final int[] UNCHECKED_PRESSED_STATE = new int[] { -16842912, 16842910, 16842919 };
  
  private long mAnimationDuration;
  
  private ColorStateList mBackColor;
  
  private Drawable mBackDrawable;
  
  private int mBackHeight;
  
  private float mBackRadius;
  
  private RectF mBackRectF;
  
  private int mBackWidth;
  
  private boolean mCatch = false;
  
  private CompoundButton.OnCheckedChangeListener mChildOnCheckedChangeListener;
  
  private int mClickTimeout;
  
  private int mCurrBackColor;
  
  private int mCurrThumbColor;
  
  private Drawable mCurrentBackDrawable;
  
  private boolean mDrawDebugRect = false;
  
  private boolean mFadeBack;
  
  private boolean mIsBackUseDrawable;
  
  private boolean mIsThumbUseDrawable;
  
  private float mLastX;
  
  private int mNextBackColor;
  
  private Drawable mNextBackDrawable;
  
  private Layout mOffLayout;
  
  private int mOffTextColor;
  
  private Layout mOnLayout;
  
  private int mOnTextColor;
  
  private Paint mPaint;
  
  private RectF mPresentThumbRectF;
  
  private float mProgress;
  
  private ValueAnimator mProgressAnimator;
  
  private boolean mReady = false;
  
  private Paint mRectPaint;
  
  private boolean mRestoring = false;
  
  private RectF mSafeRectF;
  
  private float mStartX;
  
  private float mStartY;
  
  private int mTextAdjust;
  
  private int mTextExtra;
  
  private float mTextHeight;
  
  private CharSequence mTextOff;
  
  private RectF mTextOffRectF;
  
  private CharSequence mTextOn;
  
  private RectF mTextOnRectF;
  
  private TextPaint mTextPaint;
  
  private int mTextThumbInset;
  
  private float mTextWidth;
  
  private ColorStateList mThumbColor;
  
  private Drawable mThumbDrawable;
  
  private int mThumbHeight;
  
  private RectF mThumbMargin;
  
  private float mThumbRadius;
  
  private float mThumbRangeRatio;
  
  private RectF mThumbRectF;
  
  private int mThumbWidth;
  
  private int mTintColor;
  
  private int mTouchSlop;
  
  private UnsetPressedState mUnsetPressedState;
  
  public SwitchButton(Context paramContext) {
    super(paramContext);
    init((AttributeSet)null);
  }
  
  public SwitchButton(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init(paramAttributeSet);
  }
  
  public SwitchButton(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init(paramAttributeSet);
  }
  
  private void catchView() {
    ViewParent viewParent = getParent();
    if (viewParent != null)
      viewParent.requestDisallowInterceptTouchEvent(true); 
    this.mCatch = true;
  }
  
  private int ceil(double paramDouble) {
    return (int)Math.ceil(paramDouble);
  }
  
  private ColorStateList getColorStateListCompat(Context paramContext, int paramInt) {
    return paramContext.getColorStateList(paramInt);
  }
  
  private Drawable getDrawableCompat(Context paramContext, int paramInt) {
    return paramContext.getDrawable(paramInt);
  }
  
  private float getProgress() {
    return this.mProgress;
  }
  
  private boolean getStatusBasedOnPos() {
    boolean bool;
    if (getProgress() > 0.5F) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static int getThemeAccentColorOrDefault(Context paramContext, int paramInt) {
    TypedValue typedValue = new TypedValue();
    if (paramContext.getTheme().resolveAttribute(16843829, typedValue, true))
      paramInt = typedValue.data; 
    return paramInt;
  }
  
  private void init(AttributeSet paramAttributeSet) {
    TypedArray typedArray1;
    float f2;
    float f3;
    float f4;
    float f5;
    float f6;
    float f7;
    float f8;
    float f9;
    char c;
    int i;
    boolean bool1;
    boolean bool2;
    boolean bool3;
    boolean bool4;
    boolean bool5;
    TypedArray typedArray2;
    ColorStateList colorStateList1;
    CharSequence charSequence1;
    CharSequence charSequence2;
    ColorStateList colorStateList2;
    Drawable drawable;
    this.mTouchSlop = ViewConfiguration.get(getContext()).getScaledTouchSlop();
    this.mClickTimeout = ViewConfiguration.getPressedStateDuration() + ViewConfiguration.getTapTimeout();
    this.mPaint = new Paint(1);
    Paint paint = new Paint(1);
    this.mRectPaint = paint;
    paint.setStyle(Paint.Style.STROKE);
    this.mRectPaint.setStrokeWidth((getResources().getDisplayMetrics()).density);
    this.mTextPaint = getPaint();
    this.mThumbRectF = new RectF();
    this.mBackRectF = new RectF();
    this.mSafeRectF = new RectF();
    this.mThumbMargin = new RectF();
    this.mTextOnRectF = new RectF();
    this.mTextOffRectF = new RectF();
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 0.0F }).setDuration(250L);
    this.mProgressAnimator = valueAnimator;
    valueAnimator.setInterpolator((TimeInterpolator)new AccelerateDecelerateInterpolator());
    this.mProgressAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final SwitchButton this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            SwitchButton.this.setProgress(((Float)param1ValueAnimator.getAnimatedValue()).floatValue());
          }
        });
    this.mPresentThumbRectF = new RectF();
    float f1 = (getResources().getDisplayMetrics()).density;
    if (paramAttributeSet == null) {
      valueAnimator = null;
    } else {
      typedArray2 = getContext().obtainStyledAttributes(paramAttributeSet, R.styleable.SwitchButton);
    } 
    if (typedArray2 != null) {
      drawable = typedArray2.getDrawable(R.styleable.SwitchButton_kswThumbDrawable);
      colorStateList2 = typedArray2.getColorStateList(R.styleable.SwitchButton_kswThumbColor);
      f1 = typedArray2.getDimension(R.styleable.SwitchButton_kswThumbMargin, f1 * 2.0F);
      f7 = typedArray2.getDimension(R.styleable.SwitchButton_kswThumbMarginLeft, f1);
      f2 = typedArray2.getDimension(R.styleable.SwitchButton_kswThumbMarginRight, f1);
      f3 = typedArray2.getDimension(R.styleable.SwitchButton_kswThumbMarginTop, f1);
      f6 = typedArray2.getDimension(R.styleable.SwitchButton_kswThumbMarginBottom, f1);
      f8 = typedArray2.getDimension(R.styleable.SwitchButton_kswThumbWidth, 0.0F);
      f9 = typedArray2.getDimension(R.styleable.SwitchButton_kswThumbHeight, 0.0F);
      f5 = typedArray2.getDimension(R.styleable.SwitchButton_kswThumbRadius, -1.0F);
      f4 = typedArray2.getDimension(R.styleable.SwitchButton_kswBackRadius, -1.0F);
      Drawable drawable2 = typedArray2.getDrawable(R.styleable.SwitchButton_kswBackDrawable);
      colorStateList1 = typedArray2.getColorStateList(R.styleable.SwitchButton_kswBackColor);
      f1 = typedArray2.getFloat(R.styleable.SwitchButton_kswThumbRangeRatio, 1.8F);
      c = typedArray2.getInteger(R.styleable.SwitchButton_kswAnimationDuration, 250);
      bool4 = typedArray2.getBoolean(R.styleable.SwitchButton_kswFadeBack, true);
      i = typedArray2.getColor(R.styleable.SwitchButton_kswTintColor, 0);
      charSequence1 = typedArray2.getString(R.styleable.SwitchButton_kswTextOn);
      charSequence2 = typedArray2.getString(R.styleable.SwitchButton_kswTextOff);
      bool1 = typedArray2.getDimensionPixelSize(R.styleable.SwitchButton_kswTextThumbInset, 0);
      bool3 = typedArray2.getDimensionPixelSize(R.styleable.SwitchButton_kswTextExtra, 0);
      bool2 = typedArray2.getDimensionPixelSize(R.styleable.SwitchButton_kswTextAdjust, 0);
      typedArray2.recycle();
      Drawable drawable1 = drawable2;
    } else {
      c = 'ú';
      f4 = -1.0F;
      f5 = -1.0F;
      f1 = 1.8F;
      charSequence2 = null;
      f6 = 0.0F;
      f9 = 0.0F;
      charSequence1 = null;
      bool1 = false;
      bool3 = false;
      bool2 = false;
      i = 0;
      typedArray2 = null;
      f8 = 0.0F;
      colorStateList2 = null;
      drawable = null;
      f7 = 0.0F;
      colorStateList1 = null;
      bool4 = true;
      f2 = 0.0F;
      f3 = 0.0F;
    } 
    if (paramAttributeSet == null) {
      paramAttributeSet = null;
    } else {
      typedArray1 = getContext().obtainStyledAttributes(paramAttributeSet, new int[] { 16842970, 16842981 });
    } 
    if (typedArray1 != null) {
      bool5 = typedArray1.getBoolean(0, true);
      boolean bool = typedArray1.getBoolean(1, bool5);
      setFocusable(bool5);
      setClickable(bool);
      typedArray1.recycle();
    } else {
      setFocusable(true);
      setClickable(true);
    } 
    boolean bool6 = true;
    this.mTextOn = charSequence1;
    this.mTextOff = charSequence2;
    this.mTextThumbInset = bool1;
    this.mTextExtra = bool3;
    this.mTextAdjust = bool2;
    this.mThumbDrawable = drawable;
    this.mThumbColor = colorStateList2;
    if (drawable != null) {
      bool5 = true;
    } else {
      bool5 = false;
    } 
    this.mIsThumbUseDrawable = bool5;
    this.mTintColor = i;
    if (!i)
      this.mTintColor = getThemeAccentColorOrDefault(getContext(), 3309506); 
    if (!this.mIsThumbUseDrawable && this.mThumbColor == null) {
      ColorStateList colorStateList = ColorUtils.generateThumbColorWithTintColor(this.mTintColor);
      this.mThumbColor = colorStateList;
      this.mCurrThumbColor = colorStateList.getDefaultColor();
    } 
    this.mThumbWidth = ceil(f8);
    this.mThumbHeight = ceil(f9);
    this.mBackDrawable = (Drawable)typedArray2;
    this.mBackColor = colorStateList1;
    if (typedArray2 != null) {
      bool5 = bool6;
    } else {
      bool5 = false;
    } 
    this.mIsBackUseDrawable = bool5;
    if (!bool5 && colorStateList1 == null) {
      ColorStateList colorStateList = ColorUtils.generateBackColorWithTintColor(this.mTintColor);
      this.mBackColor = colorStateList;
      i = colorStateList.getDefaultColor();
      this.mCurrBackColor = i;
      this.mNextBackColor = this.mBackColor.getColorForState(CHECKED_PRESSED_STATE, i);
    } 
    this.mThumbMargin.set(f7, f3, f2, f6);
    if (this.mThumbMargin.width() >= 0.0F)
      f1 = Math.max(f1, 1.0F); 
    this.mThumbRangeRatio = f1;
    this.mThumbRadius = f5;
    this.mBackRadius = f4;
    long l = c;
    this.mAnimationDuration = l;
    this.mFadeBack = bool4;
    this.mProgressAnimator.setDuration(l);
    if (isChecked())
      setProgress(1.0F); 
  }
  
  private Layout makeLayout(CharSequence paramCharSequence) {
    TextPaint textPaint = this.mTextPaint;
    return (Layout)new StaticLayout(paramCharSequence, textPaint, (int)Math.ceil(Layout.getDesiredWidth(paramCharSequence, textPaint)), Layout.Alignment.ALIGN_CENTER, 1.0F, 0.0F, false);
  }
  
  private int measureHeight(int paramInt) {
    int i = View.MeasureSpec.getSize(paramInt);
    paramInt = View.MeasureSpec.getMode(paramInt);
    if (this.mThumbHeight == 0 && this.mIsThumbUseDrawable)
      this.mThumbHeight = this.mThumbDrawable.getIntrinsicHeight(); 
    if (paramInt == 1073741824) {
      paramInt = this.mThumbHeight;
      if (paramInt != 0) {
        paramInt = ceil((paramInt + this.mThumbMargin.top + this.mThumbMargin.bottom));
        this.mBackHeight = paramInt;
        paramInt = ceil(Math.max(paramInt, this.mTextHeight));
        this.mBackHeight = paramInt;
        if ((paramInt + getPaddingTop() + getPaddingBottom()) - Math.min(0.0F, this.mThumbMargin.top) - Math.min(0.0F, this.mThumbMargin.bottom) > i)
          this.mThumbHeight = 0; 
      } 
      if (this.mThumbHeight == 0) {
        paramInt = ceil(((i - getPaddingTop() - getPaddingBottom()) + Math.min(0.0F, this.mThumbMargin.top) + Math.min(0.0F, this.mThumbMargin.bottom)));
        this.mBackHeight = paramInt;
        if (paramInt < 0) {
          this.mBackHeight = 0;
          this.mThumbHeight = 0;
          return i;
        } 
        this.mThumbHeight = ceil((paramInt - this.mThumbMargin.top - this.mThumbMargin.bottom));
      } 
      paramInt = i;
      if (this.mThumbHeight < 0) {
        this.mBackHeight = 0;
        this.mThumbHeight = 0;
        return i;
      } 
    } else {
      if (this.mThumbHeight == 0)
        this.mThumbHeight = ceil(((getResources().getDisplayMetrics()).density * 20.0F)); 
      paramInt = ceil((this.mThumbHeight + this.mThumbMargin.top + this.mThumbMargin.bottom));
      this.mBackHeight = paramInt;
      if (paramInt < 0) {
        this.mBackHeight = 0;
        this.mThumbHeight = 0;
        return i;
      } 
      paramInt = ceil((this.mTextHeight - paramInt));
      if (paramInt > 0) {
        this.mBackHeight += paramInt;
        this.mThumbHeight += paramInt;
      } 
      paramInt = Math.max(this.mThumbHeight, this.mBackHeight);
      paramInt = Math.max(Math.max(paramInt, getPaddingTop() + paramInt + getPaddingBottom()), getSuggestedMinimumHeight());
    } 
    return paramInt;
  }
  
  private int measureWidth(int paramInt) {
    int i = View.MeasureSpec.getSize(paramInt);
    paramInt = View.MeasureSpec.getMode(paramInt);
    if (this.mThumbWidth == 0 && this.mIsThumbUseDrawable)
      this.mThumbWidth = this.mThumbDrawable.getIntrinsicWidth(); 
    int j = ceil(this.mTextWidth);
    if (this.mThumbRangeRatio == 0.0F)
      this.mThumbRangeRatio = 1.8F; 
    if (paramInt == 1073741824) {
      int k = getPaddingLeft();
      paramInt = getPaddingRight();
      int m = this.mThumbWidth;
      if (m != 0) {
        int n = ceil((m * this.mThumbRangeRatio));
        m = this.mTextExtra + j - n - this.mThumbWidth + ceil(Math.max(this.mThumbMargin.left, this.mThumbMargin.right));
        float f = n;
        n = ceil((this.mThumbMargin.left + f + this.mThumbMargin.right + Math.max(m, 0)));
        this.mBackWidth = n;
        if (n < 0)
          this.mThumbWidth = 0; 
        if (f + Math.max(this.mThumbMargin.left, 0.0F) + Math.max(this.mThumbMargin.right, 0.0F) + Math.max(m, 0) > (i - k - paramInt))
          this.mThumbWidth = 0; 
      } 
      paramInt = i;
      if (this.mThumbWidth == 0) {
        paramInt = ceil(((i - getPaddingLeft() - getPaddingRight()) - Math.max(this.mThumbMargin.left, 0.0F) - Math.max(this.mThumbMargin.right, 0.0F)));
        if (paramInt < 0) {
          this.mThumbWidth = 0;
          this.mBackWidth = 0;
          return i;
        } 
        float f = paramInt;
        this.mThumbWidth = ceil((f / this.mThumbRangeRatio));
        k = ceil((f + this.mThumbMargin.left + this.mThumbMargin.right));
        this.mBackWidth = k;
        if (k < 0) {
          this.mThumbWidth = 0;
          this.mBackWidth = 0;
          return i;
        } 
        paramInt = j + this.mTextExtra - paramInt - this.mThumbWidth + ceil(Math.max(this.mThumbMargin.left, this.mThumbMargin.right));
        if (paramInt > 0)
          this.mThumbWidth -= paramInt; 
        paramInt = i;
        if (this.mThumbWidth < 0) {
          this.mThumbWidth = 0;
          this.mBackWidth = 0;
          return i;
        } 
      } 
    } else {
      if (this.mThumbWidth == 0)
        this.mThumbWidth = ceil(((getResources().getDisplayMetrics()).density * 20.0F)); 
      if (this.mThumbRangeRatio == 0.0F)
        this.mThumbRangeRatio = 1.8F; 
      int k = ceil((this.mThumbWidth * this.mThumbRangeRatio));
      paramInt = ceil(((j + this.mTextExtra) - (k - this.mThumbWidth) + Math.max(this.mThumbMargin.left, this.mThumbMargin.right) + this.mTextThumbInset));
      float f = k;
      j = ceil((this.mThumbMargin.left + f + this.mThumbMargin.right + Math.max(0, paramInt)));
      this.mBackWidth = j;
      if (j < 0) {
        this.mThumbWidth = 0;
        this.mBackWidth = 0;
        return i;
      } 
      paramInt = ceil((f + Math.max(0.0F, this.mThumbMargin.left) + Math.max(0.0F, this.mThumbMargin.right) + Math.max(0, paramInt)));
      paramInt = Math.max(paramInt, getPaddingLeft() + paramInt + getPaddingRight());
    } 
    return paramInt;
  }
  
  private void setDrawableState(Drawable paramDrawable) {
    if (paramDrawable != null) {
      paramDrawable.setState(getDrawableState());
      invalidate();
    } 
  }
  
  private void setProgress(float paramFloat) {
    // Byte code:
    //   0: fconst_1
    //   1: fstore_2
    //   2: fload_1
    //   3: fconst_1
    //   4: fcmpl
    //   5: ifle -> 15
    //   8: fload_2
    //   9: fstore_1
    //   10: fload_1
    //   11: fstore_2
    //   12: goto -> 30
    //   15: fconst_0
    //   16: fstore_3
    //   17: fload_1
    //   18: fstore_2
    //   19: fload_1
    //   20: fconst_0
    //   21: fcmpg
    //   22: ifge -> 30
    //   25: fload_3
    //   26: fstore_1
    //   27: goto -> 10
    //   30: aload_0
    //   31: fload_2
    //   32: putfield mProgress : F
    //   35: aload_0
    //   36: invokevirtual invalidate : ()V
    //   39: return
  }
  
  private void setup() {
    int i = this.mThumbWidth;
    if (i != 0) {
      int j = this.mThumbHeight;
      if (j != 0 && this.mBackWidth != 0 && this.mBackHeight != 0) {
        float f2;
        if (this.mThumbRadius == -1.0F)
          this.mThumbRadius = Math.min(i, j) / 2.0F; 
        if (this.mBackRadius == -1.0F)
          this.mBackRadius = Math.min(this.mBackWidth, this.mBackHeight) / 2.0F; 
        int m = getMeasuredWidth() - getPaddingLeft() - getPaddingRight();
        int k = getMeasuredHeight() - getPaddingTop() - getPaddingBottom();
        i = ceil((this.mBackWidth - Math.min(0.0F, this.mThumbMargin.left) - Math.min(0.0F, this.mThumbMargin.right)));
        j = ceil((this.mBackHeight - Math.min(0.0F, this.mThumbMargin.top) - Math.min(0.0F, this.mThumbMargin.bottom)));
        if (k <= j) {
          f1 = getPaddingTop() + Math.max(0.0F, this.mThumbMargin.top);
        } else {
          f1 = getPaddingTop();
          f2 = Math.max(0.0F, this.mThumbMargin.top);
          f1 = (k - j + 1) / 2.0F + f1 + f2;
        } 
        if (m <= this.mBackWidth) {
          f2 = getPaddingLeft() + Math.max(0.0F, this.mThumbMargin.left);
        } else {
          f2 = getPaddingLeft();
          float f = Math.max(0.0F, this.mThumbMargin.left);
          f2 = (m - i + 1) / 2.0F + f2 + f;
        } 
        this.mThumbRectF.set(f2, f1, this.mThumbWidth + f2, this.mThumbHeight + f1);
        float f1 = this.mThumbRectF.left - this.mThumbMargin.left;
        this.mBackRectF.set(f1, this.mThumbRectF.top - this.mThumbMargin.top, this.mBackWidth + f1, this.mThumbRectF.top - this.mThumbMargin.top + this.mBackHeight);
        this.mSafeRectF.set(this.mThumbRectF.left, 0.0F, this.mBackRectF.right - this.mThumbMargin.right - this.mThumbRectF.width(), 0.0F);
        this.mBackRadius = Math.min(Math.min(this.mBackRectF.width(), this.mBackRectF.height()) / 2.0F, this.mBackRadius);
        Drawable drawable = this.mBackDrawable;
        if (drawable != null)
          drawable.setBounds((int)this.mBackRectF.left, (int)this.mBackRectF.top, ceil(this.mBackRectF.right), ceil(this.mBackRectF.bottom)); 
        if (this.mOnLayout != null) {
          f1 = this.mBackRectF.left + (this.mBackRectF.width() + this.mTextThumbInset - this.mThumbWidth - this.mThumbMargin.right - this.mOnLayout.getWidth()) / 2.0F - this.mTextAdjust;
          f2 = this.mBackRectF.top + (this.mBackRectF.height() - this.mOnLayout.getHeight()) / 2.0F;
          this.mTextOnRectF.set(f1, f2, this.mOnLayout.getWidth() + f1, this.mOnLayout.getHeight() + f2);
        } 
        if (this.mOffLayout != null) {
          f1 = this.mBackRectF.right - (this.mBackRectF.width() + this.mTextThumbInset - this.mThumbWidth - this.mThumbMargin.left - this.mOffLayout.getWidth()) / 2.0F - this.mOffLayout.getWidth() + this.mTextAdjust;
          f2 = this.mBackRectF.top + (this.mBackRectF.height() - this.mOffLayout.getHeight()) / 2.0F;
          this.mTextOffRectF.set(f1, f2, this.mOffLayout.getWidth() + f1, this.mOffLayout.getHeight() + f2);
        } 
        this.mReady = true;
      } 
    } 
  }
  
  protected void animateToState(boolean paramBoolean) {
    ValueAnimator valueAnimator = this.mProgressAnimator;
    if (valueAnimator == null)
      return; 
    if (valueAnimator.isRunning())
      this.mProgressAnimator.cancel(); 
    this.mProgressAnimator.setDuration(this.mAnimationDuration);
    if (paramBoolean) {
      this.mProgressAnimator.setFloatValues(new float[] { this.mProgress, 1.0F });
    } else {
      this.mProgressAnimator.setFloatValues(new float[] { this.mProgress, 0.0F });
    } 
    this.mProgressAnimator.start();
  }
  
  protected void drawableStateChanged() {
    // Byte code:
    //   0: aload_0
    //   1: invokespecial drawableStateChanged : ()V
    //   4: aload_0
    //   5: getfield mIsThumbUseDrawable : Z
    //   8: ifne -> 39
    //   11: aload_0
    //   12: getfield mThumbColor : Landroid/content/res/ColorStateList;
    //   15: astore_2
    //   16: aload_2
    //   17: ifnull -> 39
    //   20: aload_0
    //   21: aload_2
    //   22: aload_0
    //   23: invokevirtual getDrawableState : ()[I
    //   26: aload_0
    //   27: getfield mCurrThumbColor : I
    //   30: invokevirtual getColorForState : ([II)I
    //   33: putfield mCurrThumbColor : I
    //   36: goto -> 47
    //   39: aload_0
    //   40: aload_0
    //   41: getfield mThumbDrawable : Landroid/graphics/drawable/Drawable;
    //   44: invokespecial setDrawableState : (Landroid/graphics/drawable/Drawable;)V
    //   47: aload_0
    //   48: invokevirtual isChecked : ()Z
    //   51: ifeq -> 61
    //   54: getstatic com/kyleduo/switchbutton/SwitchButton.UNCHECKED_PRESSED_STATE : [I
    //   57: astore_2
    //   58: goto -> 65
    //   61: getstatic com/kyleduo/switchbutton/SwitchButton.CHECKED_PRESSED_STATE : [I
    //   64: astore_2
    //   65: aload_0
    //   66: invokevirtual getTextColors : ()Landroid/content/res/ColorStateList;
    //   69: astore_3
    //   70: aload_3
    //   71: ifnull -> 103
    //   74: aload_3
    //   75: invokevirtual getDefaultColor : ()I
    //   78: istore_1
    //   79: aload_0
    //   80: aload_3
    //   81: getstatic com/kyleduo/switchbutton/SwitchButton.CHECKED_PRESSED_STATE : [I
    //   84: iload_1
    //   85: invokevirtual getColorForState : ([II)I
    //   88: putfield mOnTextColor : I
    //   91: aload_0
    //   92: aload_3
    //   93: getstatic com/kyleduo/switchbutton/SwitchButton.UNCHECKED_PRESSED_STATE : [I
    //   96: iload_1
    //   97: invokevirtual getColorForState : ([II)I
    //   100: putfield mOffTextColor : I
    //   103: aload_0
    //   104: getfield mIsBackUseDrawable : Z
    //   107: ifne -> 153
    //   110: aload_0
    //   111: getfield mBackColor : Landroid/content/res/ColorStateList;
    //   114: astore_3
    //   115: aload_3
    //   116: ifnull -> 153
    //   119: aload_3
    //   120: aload_0
    //   121: invokevirtual getDrawableState : ()[I
    //   124: aload_0
    //   125: getfield mCurrBackColor : I
    //   128: invokevirtual getColorForState : ([II)I
    //   131: istore_1
    //   132: aload_0
    //   133: iload_1
    //   134: putfield mCurrBackColor : I
    //   137: aload_0
    //   138: aload_0
    //   139: getfield mBackColor : Landroid/content/res/ColorStateList;
    //   142: aload_2
    //   143: iload_1
    //   144: invokevirtual getColorForState : ([II)I
    //   147: putfield mNextBackColor : I
    //   150: goto -> 228
    //   153: aload_0
    //   154: getfield mBackDrawable : Landroid/graphics/drawable/Drawable;
    //   157: astore_3
    //   158: aload_3
    //   159: instanceof android/graphics/drawable/StateListDrawable
    //   162: ifeq -> 195
    //   165: aload_0
    //   166: getfield mFadeBack : Z
    //   169: ifeq -> 195
    //   172: aload_3
    //   173: aload_2
    //   174: invokevirtual setState : ([I)Z
    //   177: pop
    //   178: aload_0
    //   179: aload_0
    //   180: getfield mBackDrawable : Landroid/graphics/drawable/Drawable;
    //   183: invokevirtual getCurrent : ()Landroid/graphics/drawable/Drawable;
    //   186: invokevirtual mutate : ()Landroid/graphics/drawable/Drawable;
    //   189: putfield mNextBackDrawable : Landroid/graphics/drawable/Drawable;
    //   192: goto -> 200
    //   195: aload_0
    //   196: aconst_null
    //   197: putfield mNextBackDrawable : Landroid/graphics/drawable/Drawable;
    //   200: aload_0
    //   201: aload_0
    //   202: getfield mBackDrawable : Landroid/graphics/drawable/Drawable;
    //   205: invokespecial setDrawableState : (Landroid/graphics/drawable/Drawable;)V
    //   208: aload_0
    //   209: getfield mBackDrawable : Landroid/graphics/drawable/Drawable;
    //   212: astore_2
    //   213: aload_2
    //   214: ifnull -> 228
    //   217: aload_0
    //   218: aload_2
    //   219: invokevirtual getCurrent : ()Landroid/graphics/drawable/Drawable;
    //   222: invokevirtual mutate : ()Landroid/graphics/drawable/Drawable;
    //   225: putfield mCurrentBackDrawable : Landroid/graphics/drawable/Drawable;
    //   228: return
  }
  
  public long getAnimationDuration() {
    return this.mAnimationDuration;
  }
  
  public ColorStateList getBackColor() {
    return this.mBackColor;
  }
  
  public Drawable getBackDrawable() {
    return this.mBackDrawable;
  }
  
  public float getBackRadius() {
    return this.mBackRadius;
  }
  
  public PointF getBackSizeF() {
    return new PointF(this.mBackRectF.width(), this.mBackRectF.height());
  }
  
  public CharSequence getTextOff() {
    return this.mTextOff;
  }
  
  public CharSequence getTextOn() {
    return this.mTextOn;
  }
  
  public ColorStateList getThumbColor() {
    return this.mThumbColor;
  }
  
  public Drawable getThumbDrawable() {
    return this.mThumbDrawable;
  }
  
  public float getThumbHeight() {
    return this.mThumbHeight;
  }
  
  public RectF getThumbMargin() {
    return this.mThumbMargin;
  }
  
  public float getThumbRadius() {
    return this.mThumbRadius;
  }
  
  public float getThumbRangeRatio() {
    return this.mThumbRangeRatio;
  }
  
  public float getThumbWidth() {
    return this.mThumbWidth;
  }
  
  public int getTintColor() {
    return this.mTintColor;
  }
  
  public boolean isDrawDebugRect() {
    return this.mDrawDebugRect;
  }
  
  public boolean isFadeBack() {
    return this.mFadeBack;
  }
  
  protected void onDraw(Canvas paramCanvas) {
    Layout layout;
    RectF rectF;
    super.onDraw(paramCanvas);
    if (!this.mReady)
      setup(); 
    if (!this.mReady)
      return; 
    if (this.mIsBackUseDrawable) {
      if (this.mFadeBack && this.mCurrentBackDrawable != null && this.mNextBackDrawable != null) {
        Drawable drawable1;
        Drawable drawable2;
        if (isChecked()) {
          drawable1 = this.mCurrentBackDrawable;
        } else {
          drawable1 = this.mNextBackDrawable;
        } 
        if (isChecked()) {
          drawable2 = this.mNextBackDrawable;
        } else {
          drawable2 = this.mCurrentBackDrawable;
        } 
        int i = (int)(getProgress() * 255.0F);
        drawable1.setAlpha(i);
        drawable1.draw(paramCanvas);
        drawable2.setAlpha(255 - i);
        drawable2.draw(paramCanvas);
      } else {
        this.mBackDrawable.setAlpha(255);
        this.mBackDrawable.draw(paramCanvas);
      } 
    } else if (this.mFadeBack) {
      int j;
      if (isChecked()) {
        i = this.mCurrBackColor;
      } else {
        i = this.mNextBackColor;
      } 
      if (isChecked()) {
        j = this.mNextBackColor;
      } else {
        j = this.mCurrBackColor;
      } 
      int k = (int)(getProgress() * 255.0F);
      int m = Color.alpha(i) * k / 255;
      this.mPaint.setARGB(m, Color.red(i), Color.green(i), Color.blue(i));
      RectF rectF1 = this.mBackRectF;
      float f = this.mBackRadius;
      paramCanvas.drawRoundRect(rectF1, f, f, this.mPaint);
      int i = Color.alpha(j) * (255 - k) / 255;
      this.mPaint.setARGB(i, Color.red(j), Color.green(j), Color.blue(j));
      rectF1 = this.mBackRectF;
      f = this.mBackRadius;
      paramCanvas.drawRoundRect(rectF1, f, f, this.mPaint);
      this.mPaint.setAlpha(255);
    } else {
      this.mPaint.setColor(this.mCurrBackColor);
      RectF rectF1 = this.mBackRectF;
      float f = this.mBackRadius;
      paramCanvas.drawRoundRect(rectF1, f, f, this.mPaint);
    } 
    if (getProgress() > 0.5D) {
      layout = this.mOnLayout;
    } else {
      layout = this.mOffLayout;
    } 
    if (getProgress() > 0.5D) {
      rectF = this.mTextOnRectF;
    } else {
      rectF = this.mTextOffRectF;
    } 
    if (layout != null && rectF != null) {
      float f;
      int i;
      if (getProgress() >= 0.75D) {
        f = getProgress() * 4.0F - 3.0F;
      } else if (getProgress() < 0.25D) {
        f = 1.0F - getProgress() * 4.0F;
      } else {
        f = 0.0F;
      } 
      int j = (int)(f * 255.0F);
      if (getProgress() > 0.5D) {
        i = this.mOnTextColor;
      } else {
        i = this.mOffTextColor;
      } 
      j = Color.alpha(i) * j / 255;
      layout.getPaint().setARGB(j, Color.red(i), Color.green(i), Color.blue(i));
      paramCanvas.save();
      paramCanvas.translate(rectF.left, rectF.top);
      layout.draw(paramCanvas);
      paramCanvas.restore();
    } 
    this.mPresentThumbRectF.set(this.mThumbRectF);
    this.mPresentThumbRectF.offset(this.mProgress * this.mSafeRectF.width(), 0.0F);
    if (this.mIsThumbUseDrawable) {
      this.mThumbDrawable.setBounds((int)this.mPresentThumbRectF.left, (int)this.mPresentThumbRectF.top, ceil(this.mPresentThumbRectF.right), ceil(this.mPresentThumbRectF.bottom));
      this.mThumbDrawable.draw(paramCanvas);
    } else {
      this.mPaint.setColor(this.mCurrThumbColor);
      RectF rectF1 = this.mPresentThumbRectF;
      float f = this.mThumbRadius;
      paramCanvas.drawRoundRect(rectF1, f, f, this.mPaint);
    } 
    if (this.mDrawDebugRect) {
      RectF rectF1;
      this.mRectPaint.setColor(Color.parseColor("#AA0000"));
      paramCanvas.drawRect(this.mBackRectF, this.mRectPaint);
      this.mRectPaint.setColor(Color.parseColor("#0000FF"));
      paramCanvas.drawRect(this.mPresentThumbRectF, this.mRectPaint);
      this.mRectPaint.setColor(Color.parseColor("#000000"));
      paramCanvas.drawLine(this.mSafeRectF.left, this.mThumbRectF.top, this.mSafeRectF.right, this.mThumbRectF.top, this.mRectPaint);
      this.mRectPaint.setColor(Color.parseColor("#00CC00"));
      if (getProgress() > 0.5D) {
        rectF1 = this.mTextOnRectF;
      } else {
        rectF1 = this.mTextOffRectF;
      } 
      paramCanvas.drawRect(rectF1, this.mRectPaint);
    } 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    float f1;
    float f2;
    if (this.mOnLayout == null && !TextUtils.isEmpty(this.mTextOn))
      this.mOnLayout = makeLayout(this.mTextOn); 
    if (this.mOffLayout == null && !TextUtils.isEmpty(this.mTextOff))
      this.mOffLayout = makeLayout(this.mTextOff); 
    Layout layout = this.mOnLayout;
    if (layout != null) {
      f1 = layout.getWidth();
    } else {
      f1 = 0.0F;
    } 
    layout = this.mOffLayout;
    if (layout != null) {
      f2 = layout.getWidth();
    } else {
      f2 = 0.0F;
    } 
    if (f1 != 0.0F || f2 != 0.0F) {
      this.mTextWidth = Math.max(f1, f2);
    } else {
      this.mTextWidth = 0.0F;
    } 
    layout = this.mOnLayout;
    if (layout != null) {
      f1 = layout.getHeight();
    } else {
      f1 = 0.0F;
    } 
    layout = this.mOffLayout;
    if (layout != null) {
      f2 = layout.getHeight();
    } else {
      f2 = 0.0F;
    } 
    if (f1 != 0.0F || f2 != 0.0F) {
      this.mTextHeight = Math.max(f1, f2);
    } else {
      this.mTextHeight = 0.0F;
    } 
    setMeasuredDimension(measureWidth(paramInt1), measureHeight(paramInt2));
  }
  
  public void onRestoreInstanceState(Parcelable paramParcelable) {
    SavedState savedState = (SavedState)paramParcelable;
    setText(savedState.onText, savedState.offText);
    this.mRestoring = true;
    super.onRestoreInstanceState(savedState.getSuperState());
    this.mRestoring = false;
  }
  
  public Parcelable onSaveInstanceState() {
    SavedState savedState = new SavedState(super.onSaveInstanceState());
    savedState.onText = this.mTextOn;
    savedState.offText = this.mTextOff;
    return (Parcelable)savedState;
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    if (paramInt1 != paramInt3 || paramInt2 != paramInt4)
      setup(); 
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    if (!isEnabled() || !isClickable() || !isFocusable() || !this.mReady)
      return false; 
    int i = paramMotionEvent.getAction();
    float f2 = paramMotionEvent.getX() - this.mStartX;
    float f1 = paramMotionEvent.getY() - this.mStartY;
    if (i != 0) {
      if (i != 1)
        if (i != 2) {
          if (i != 3)
            return true; 
        } else {
          float f3 = paramMotionEvent.getX();
          setProgress(getProgress() + (f3 - this.mLastX) / this.mSafeRectF.width());
          this.mLastX = f3;
          if (!this.mCatch && (Math.abs(f2) > this.mTouchSlop / 2.0F || Math.abs(f1) > this.mTouchSlop / 2.0F)) {
            if (f1 == 0.0F || Math.abs(f2) > Math.abs(f1)) {
              catchView();
              return true;
            } 
            if (Math.abs(f1) > Math.abs(f2))
              return false; 
          } 
          return true;
        }  
      this.mCatch = false;
      float f = (float)(paramMotionEvent.getEventTime() - paramMotionEvent.getDownTime());
      if (Math.abs(f2) < this.mTouchSlop && Math.abs(f1) < this.mTouchSlop && f < this.mClickTimeout) {
        performClick();
      } else {
        boolean bool = getStatusBasedOnPos();
        if (bool != isChecked()) {
          playSoundEffect(0);
          setChecked(bool);
        } else {
          animateToState(bool);
        } 
      } 
      if (isPressed()) {
        if (this.mUnsetPressedState == null)
          this.mUnsetPressedState = new UnsetPressedState(); 
        if (!post(this.mUnsetPressedState))
          this.mUnsetPressedState.run(); 
      } 
    } else {
      this.mStartX = paramMotionEvent.getX();
      this.mStartY = paramMotionEvent.getY();
      this.mLastX = this.mStartX;
      setPressed(true);
    } 
    return true;
  }
  
  public boolean performClick() {
    return super.performClick();
  }
  
  public void setAnimationDuration(long paramLong) {
    this.mAnimationDuration = paramLong;
  }
  
  public void setBackColor(ColorStateList paramColorStateList) {
    this.mBackColor = paramColorStateList;
    if (paramColorStateList != null)
      setBackDrawable((Drawable)null); 
    invalidate();
  }
  
  public void setBackColorRes(int paramInt) {
    setBackColor(getColorStateListCompat(getContext(), paramInt));
  }
  
  public void setBackDrawable(Drawable paramDrawable) {
    boolean bool;
    this.mBackDrawable = paramDrawable;
    if (paramDrawable != null) {
      bool = true;
    } else {
      bool = false;
    } 
    this.mIsBackUseDrawable = bool;
    refreshDrawableState();
    this.mReady = false;
    requestLayout();
    invalidate();
  }
  
  public void setBackDrawableRes(int paramInt) {
    setBackDrawable(getDrawableCompat(getContext(), paramInt));
  }
  
  public void setBackRadius(float paramFloat) {
    this.mBackRadius = paramFloat;
    if (!this.mIsBackUseDrawable)
      invalidate(); 
  }
  
  public void setChecked(boolean paramBoolean) {
    if (isChecked() != paramBoolean)
      animateToState(paramBoolean); 
    if (this.mRestoring) {
      setCheckedImmediatelyNoEvent(paramBoolean);
    } else {
      super.setChecked(paramBoolean);
    } 
  }
  
  public void setCheckedImmediately(boolean paramBoolean) {
    float f;
    super.setChecked(paramBoolean);
    ValueAnimator valueAnimator = this.mProgressAnimator;
    if (valueAnimator != null && valueAnimator.isRunning())
      this.mProgressAnimator.cancel(); 
    if (paramBoolean) {
      f = 1.0F;
    } else {
      f = 0.0F;
    } 
    setProgress(f);
    invalidate();
  }
  
  public void setCheckedImmediatelyNoEvent(boolean paramBoolean) {
    if (this.mChildOnCheckedChangeListener == null) {
      setCheckedImmediately(paramBoolean);
    } else {
      super.setOnCheckedChangeListener(null);
      setCheckedImmediately(paramBoolean);
      super.setOnCheckedChangeListener(this.mChildOnCheckedChangeListener);
    } 
  }
  
  public void setCheckedNoEvent(boolean paramBoolean) {
    if (this.mChildOnCheckedChangeListener == null) {
      setChecked(paramBoolean);
    } else {
      super.setOnCheckedChangeListener(null);
      setChecked(paramBoolean);
      super.setOnCheckedChangeListener(this.mChildOnCheckedChangeListener);
    } 
  }
  
  public void setDrawDebugRect(boolean paramBoolean) {
    this.mDrawDebugRect = paramBoolean;
    invalidate();
  }
  
  public void setFadeBack(boolean paramBoolean) {
    this.mFadeBack = paramBoolean;
  }
  
  public void setOnCheckedChangeListener(CompoundButton.OnCheckedChangeListener paramOnCheckedChangeListener) {
    super.setOnCheckedChangeListener(paramOnCheckedChangeListener);
    this.mChildOnCheckedChangeListener = paramOnCheckedChangeListener;
  }
  
  public void setText(CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    this.mTextOn = paramCharSequence1;
    this.mTextOff = paramCharSequence2;
    this.mOnLayout = null;
    this.mOffLayout = null;
    this.mReady = false;
    requestLayout();
    invalidate();
  }
  
  public void setTextAdjust(int paramInt) {
    this.mTextAdjust = paramInt;
    this.mReady = false;
    requestLayout();
    invalidate();
  }
  
  public void setTextExtra(int paramInt) {
    this.mTextExtra = paramInt;
    this.mReady = false;
    requestLayout();
    invalidate();
  }
  
  public void setTextThumbInset(int paramInt) {
    this.mTextThumbInset = paramInt;
    this.mReady = false;
    requestLayout();
    invalidate();
  }
  
  public void setThumbColor(ColorStateList paramColorStateList) {
    this.mThumbColor = paramColorStateList;
    if (paramColorStateList != null)
      setThumbDrawable((Drawable)null); 
    invalidate();
  }
  
  public void setThumbColorRes(int paramInt) {
    setThumbColor(getColorStateListCompat(getContext(), paramInt));
  }
  
  public void setThumbDrawable(Drawable paramDrawable) {
    boolean bool;
    this.mThumbDrawable = paramDrawable;
    if (paramDrawable != null) {
      bool = true;
    } else {
      bool = false;
    } 
    this.mIsThumbUseDrawable = bool;
    refreshDrawableState();
    this.mReady = false;
    requestLayout();
    invalidate();
  }
  
  public void setThumbDrawableRes(int paramInt) {
    setThumbDrawable(getDrawableCompat(getContext(), paramInt));
  }
  
  public void setThumbMargin(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    this.mThumbMargin.set(paramFloat1, paramFloat2, paramFloat3, paramFloat4);
    this.mReady = false;
    requestLayout();
  }
  
  public void setThumbMargin(RectF paramRectF) {
    if (paramRectF == null) {
      setThumbMargin(0.0F, 0.0F, 0.0F, 0.0F);
    } else {
      setThumbMargin(paramRectF.left, paramRectF.top, paramRectF.right, paramRectF.bottom);
    } 
  }
  
  public void setThumbRadius(float paramFloat) {
    this.mThumbRadius = paramFloat;
    if (!this.mIsThumbUseDrawable)
      invalidate(); 
  }
  
  public void setThumbRangeRatio(float paramFloat) {
    this.mThumbRangeRatio = paramFloat;
    this.mReady = false;
    requestLayout();
  }
  
  public void setThumbSize(int paramInt1, int paramInt2) {
    this.mThumbWidth = paramInt1;
    this.mThumbHeight = paramInt2;
    this.mReady = false;
    requestLayout();
  }
  
  public void setTintColor(int paramInt) {
    this.mTintColor = paramInt;
    this.mThumbColor = ColorUtils.generateThumbColorWithTintColor(paramInt);
    this.mBackColor = ColorUtils.generateBackColorWithTintColor(this.mTintColor);
    this.mIsBackUseDrawable = false;
    this.mIsThumbUseDrawable = false;
    refreshDrawableState();
    invalidate();
  }
  
  public void toggleImmediately() {
    setCheckedImmediately(isChecked() ^ true);
  }
  
  public void toggleImmediatelyNoEvent() {
    if (this.mChildOnCheckedChangeListener == null) {
      toggleImmediately();
    } else {
      super.setOnCheckedChangeListener(null);
      toggleImmediately();
      super.setOnCheckedChangeListener(this.mChildOnCheckedChangeListener);
    } 
  }
  
  public void toggleNoEvent() {
    if (this.mChildOnCheckedChangeListener == null) {
      toggle();
    } else {
      super.setOnCheckedChangeListener(null);
      toggle();
      super.setOnCheckedChangeListener(this.mChildOnCheckedChangeListener);
    } 
  }
  
  static class SavedState extends View.BaseSavedState {
    public static final Parcelable.Creator<SavedState> CREATOR = new Parcelable.Creator<SavedState>() {
        public SwitchButton.SavedState createFromParcel(Parcel param2Parcel) {
          return new SwitchButton.SavedState(param2Parcel);
        }
        
        public SwitchButton.SavedState[] newArray(int param2Int) {
          return new SwitchButton.SavedState[param2Int];
        }
      };
    
    CharSequence offText;
    
    CharSequence onText;
    
    private SavedState(Parcel param1Parcel) {
      super(param1Parcel);
      this.onText = (CharSequence)TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(param1Parcel);
      this.offText = (CharSequence)TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(param1Parcel);
    }
    
    SavedState(Parcelable param1Parcelable) {
      super(param1Parcelable);
    }
    
    public void writeToParcel(Parcel param1Parcel, int param1Int) {
      super.writeToParcel(param1Parcel, param1Int);
      TextUtils.writeToParcel(this.onText, param1Parcel, param1Int);
      TextUtils.writeToParcel(this.offText, param1Parcel, param1Int);
    }
  }
  
  static final class null implements Parcelable.Creator<SavedState> {
    public SwitchButton.SavedState createFromParcel(Parcel param1Parcel) {
      return new SwitchButton.SavedState(param1Parcel);
    }
    
    public SwitchButton.SavedState[] newArray(int param1Int) {
      return new SwitchButton.SavedState[param1Int];
    }
  }
  
  private final class UnsetPressedState implements Runnable {
    final SwitchButton this$0;
    
    private UnsetPressedState() {}
    
    public void run() {
      SwitchButton.this.setPressed(false);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kyleduo\switchbutton\SwitchButton.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */