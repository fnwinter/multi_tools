package com.google.android.material.slider;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Region;
import android.graphics.Xfermode;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewOverlay;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.view.accessibility.AccessibilityManager;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.SeekBar;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.core.math.MathUtils;
import androidx.core.view.AccessibilityDelegateCompat;
import androidx.core.view.ViewCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import androidx.customview.widget.ExploreByTouchHelper;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.drawable.DrawableUtils;
import com.google.android.material.internal.DescendantOffsetUtils;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.motion.MotionUtils;
import com.google.android.material.resources.MaterialAttributes;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.ShapeAppearanceModel;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;
import com.google.android.material.tooltip.TooltipDrawable;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.math.BigDecimal;
import java.math.MathContext;
import java.text.NumberFormat;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;

abstract class BaseSlider<S extends BaseSlider<S, L, T>, L extends BaseOnChangeListener<S>, T extends BaseOnSliderTouchListener<S>> extends View {
  private static final int DEFAULT_LABEL_ANIMATION_ENTER_DURATION = 83;
  
  private static final int DEFAULT_LABEL_ANIMATION_EXIT_DURATION = 117;
  
  static final int DEF_STYLE_RES = R.style.Widget_MaterialComponents_Slider;
  
  private static final String EXCEPTION_ILLEGAL_DISCRETE_VALUE = "Value(%s) must be equal to valueFrom(%s) plus a multiple of stepSize(%s) when using stepSize(%s)";
  
  private static final String EXCEPTION_ILLEGAL_MIN_SEPARATION = "minSeparation(%s) must be greater or equal to 0";
  
  private static final String EXCEPTION_ILLEGAL_MIN_SEPARATION_STEP_SIZE = "minSeparation(%s) must be greater or equal and a multiple of stepSize(%s) when using stepSize(%s)";
  
  private static final String EXCEPTION_ILLEGAL_MIN_SEPARATION_STEP_SIZE_UNIT = "minSeparation(%s) cannot be set as a dimension when using stepSize(%s)";
  
  private static final String EXCEPTION_ILLEGAL_STEP_SIZE = "The stepSize(%s) must be 0, or a factor of the valueFrom(%s)-valueTo(%s) range";
  
  private static final String EXCEPTION_ILLEGAL_VALUE = "Slider value(%s) must be greater or equal to valueFrom(%s), and lower or equal to valueTo(%s)";
  
  private static final String EXCEPTION_ILLEGAL_VALUE_FROM = "valueFrom(%s) must be smaller than valueTo(%s)";
  
  private static final int HALO_ALPHA = 63;
  
  private static final int LABEL_ANIMATION_ENTER_DURATION_ATTR = R.attr.motionDurationMedium4;
  
  private static final int LABEL_ANIMATION_ENTER_EASING_ATTR;
  
  private static final int LABEL_ANIMATION_EXIT_DURATION_ATTR = R.attr.motionDurationShort3;
  
  private static final int LABEL_ANIMATION_EXIT_EASING_ATTR;
  
  private static final float LEFT_LABEL_PIVOT_X = 1.2F;
  
  private static final float LEFT_LABEL_PIVOT_Y = 0.5F;
  
  private static final int MAX_TIMEOUT_TOOLTIP_WITH_ACCESSIBILITY = 120000;
  
  private static final int MIN_TIMEOUT_TOOLTIP_WITH_ACCESSIBILITY = 10000;
  
  private static final float RIGHT_LABEL_PIVOT_X = -0.2F;
  
  private static final float RIGHT_LABEL_PIVOT_Y = 0.5F;
  
  private static final String TAG = "BaseSlider";
  
  private static final double THRESHOLD = 1.0E-4D;
  
  private static final float THUMB_WIDTH_PRESSED_RATIO = 0.5F;
  
  private static final int TIMEOUT_SEND_ACCESSIBILITY_EVENT = 200;
  
  private static final float TOP_LABEL_PIVOT_X = 0.5F;
  
  private static final float TOP_LABEL_PIVOT_Y = 1.2F;
  
  private static final float TOUCH_SLOP_RATIO = 0.8F;
  
  private static final int TRACK_CORNER_SIZE_UNSET = -1;
  
  static final int UNIT_PX = 0;
  
  static final int UNIT_VALUE = 1;
  
  private static final String WARNING_FLOATING_POINT_ERROR = "Floating point value used for %s(%s). Using floats can have rounding errors which may result in incorrect values. Instead, consider using integers with a custom LabelFormatter to display the value correctly.";
  
  private static final String WARNING_PARSE_ERROR = "Error parsing value(%s), valueFrom(%s), and valueTo(%s) into a float.";
  
  private AccessibilityEventSender accessibilityEventSender;
  
  private final AccessibilityHelper accessibilityHelper;
  
  private final AccessibilityManager accessibilityManager;
  
  private int activeThumbIdx = -1;
  
  private final Paint activeTicksPaint;
  
  private final Paint activeTrackPaint;
  
  private final RectF activeTrackRect = new RectF();
  
  private boolean centered = false;
  
  private final List<L> changeListeners = new ArrayList<>();
  
  private final RectF cornerRect = new RectF();
  
  private Drawable customThumbDrawable;
  
  private List<Drawable> customThumbDrawablesForValues;
  
  private final MaterialShapeDrawable defaultThumbDrawable;
  
  private int defaultThumbRadius;
  
  private int defaultThumbTrackGapSize = -1;
  
  private int defaultThumbWidth = -1;
  
  private int defaultTickActiveRadius;
  
  private int defaultTickInactiveRadius;
  
  private int defaultTrackThickness;
  
  private boolean dirtyConfig;
  
  private int focusedThumbIdx = -1;
  
  private boolean forceDrawCompatHalo;
  
  private LabelFormatter formatter;
  
  private ColorStateList haloColor;
  
  private final Paint haloPaint;
  
  private int haloRadius;
  
  private final Rect iconRect = new Rect();
  
  private final RectF iconRectF = new RectF();
  
  private final Paint inactiveTicksPaint;
  
  private final RectF inactiveTrackLeftRect = new RectF();
  
  private final Paint inactiveTrackPaint;
  
  private final RectF inactiveTrackRightRect = new RectF();
  
  private boolean isLongPress = false;
  
  private int labelBehavior;
  
  private int labelPadding;
  
  private final Rect labelRect = new Rect();
  
  private int labelStyle;
  
  private final List<TooltipDrawable> labels = new ArrayList<>();
  
  private boolean labelsAreAnimatedIn = false;
  
  private ValueAnimator labelsInAnimator;
  
  private ValueAnimator labelsOutAnimator;
  
  private MotionEvent lastEvent;
  
  private int minTickSpacing;
  
  private int minTouchTargetSize;
  
  private int minTrackSidePadding;
  
  private int minWidgetThickness;
  
  private final ViewTreeObserver.OnGlobalLayoutListener onGlobalLayoutListener;
  
  private final ViewTreeObserver.OnScrollChangedListener onScrollChangedListener;
  
  private final Runnable resetActiveThumbIndex;
  
  private final Matrix rotationMatrix = new Matrix();
  
  private final int scaledTouchSlop;
  
  private int separationUnit;
  
  private float stepSize = 0.0F;
  
  private final Paint stopIndicatorPaint;
  
  private boolean thisAndAncestorsVisible;
  
  private int thumbHeight;
  
  private boolean thumbIsPressed = false;
  
  private final Paint thumbPaint;
  
  private int thumbTrackGapSize;
  
  private int thumbWidth;
  
  private int tickActiveRadius;
  
  private ColorStateList tickColorActive;
  
  private ColorStateList tickColorInactive;
  
  private int tickInactiveRadius;
  
  private int tickVisibilityMode;
  
  private float[] ticksCoordinates;
  
  private final int tooltipTimeoutMillis;
  
  private float touchDownAxis1;
  
  private float touchDownAxis2;
  
  private final List<T> touchListeners = new ArrayList<>();
  
  private float touchPosition;
  
  private ColorStateList trackColorActive;
  
  private ColorStateList trackColorInactive;
  
  private int trackCornerSize;
  
  private ColorStateList trackIconActiveColor;
  
  private Drawable trackIconActiveEnd;
  
  private boolean trackIconActiveEndMutated = false;
  
  private Drawable trackIconActiveStart;
  
  private boolean trackIconActiveStartMutated = false;
  
  private ColorStateList trackIconInactiveColor;
  
  private Drawable trackIconInactiveEnd;
  
  private boolean trackIconInactiveEndMutated = false;
  
  private Drawable trackIconInactiveStart;
  
  private boolean trackIconInactiveStartMutated = false;
  
  private int trackIconPadding;
  
  private int trackIconSize;
  
  private int trackInsideCornerSize;
  
  private final Path trackPath = new Path();
  
  private int trackSidePadding;
  
  private int trackStopIndicatorSize;
  
  private int trackThickness;
  
  private int trackWidth;
  
  private float valueFrom;
  
  private float valueTo;
  
  private ArrayList<Float> values = new ArrayList<>();
  
  private int widgetOrientation;
  
  private int widgetThickness;
  
  static {
    LABEL_ANIMATION_ENTER_EASING_ATTR = R.attr.motionEasingEmphasizedInterpolator;
    LABEL_ANIMATION_EXIT_EASING_ATTR = R.attr.motionEasingEmphasizedAccelerateInterpolator;
  }
  
  public BaseSlider(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public BaseSlider(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.sliderStyle);
  }
  
  public BaseSlider(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, DEF_STYLE_RES), paramAttributeSet, paramInt);
    MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable();
    this.defaultThumbDrawable = materialShapeDrawable;
    this.customThumbDrawablesForValues = Collections.emptyList();
    this.separationUnit = 0;
    this.onScrollChangedListener = new BaseSlider$$ExternalSyntheticLambda1(this);
    this.onGlobalLayoutListener = new BaseSlider$$ExternalSyntheticLambda2(this);
    this.resetActiveThumbIndex = new BaseSlider$$ExternalSyntheticLambda3(this);
    paramContext = getContext();
    this.thisAndAncestorsVisible = isShown();
    this.inactiveTrackPaint = new Paint();
    this.activeTrackPaint = new Paint();
    Paint paint = new Paint(1);
    this.thumbPaint = paint;
    paint.setStyle(Paint.Style.FILL);
    paint.setXfermode((Xfermode)new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
    paint = new Paint(1);
    this.haloPaint = paint;
    paint.setStyle(Paint.Style.FILL);
    paint = new Paint();
    this.inactiveTicksPaint = paint;
    paint.setStyle(Paint.Style.STROKE);
    paint.setStrokeCap(Paint.Cap.ROUND);
    paint = new Paint();
    this.activeTicksPaint = paint;
    paint.setStyle(Paint.Style.STROKE);
    paint.setStrokeCap(Paint.Cap.ROUND);
    paint = new Paint();
    this.stopIndicatorPaint = paint;
    paint.setStyle(Paint.Style.FILL);
    paint.setStrokeCap(Paint.Cap.ROUND);
    loadResources(paramContext.getResources());
    processAttributes(paramContext, paramAttributeSet, paramInt);
    setFocusable(true);
    setClickable(true);
    materialShapeDrawable.setShadowCompatibilityMode(2);
    this.scaledTouchSlop = ViewConfiguration.get(paramContext).getScaledTouchSlop();
    AccessibilityHelper accessibilityHelper = new AccessibilityHelper(this);
    this.accessibilityHelper = accessibilityHelper;
    ViewCompat.setAccessibilityDelegate(this, (AccessibilityDelegateCompat)accessibilityHelper);
    AccessibilityManager accessibilityManager = (AccessibilityManager)getContext().getSystemService("accessibility");
    this.accessibilityManager = accessibilityManager;
    if (Build.VERSION.SDK_INT >= 29) {
      this.tooltipTimeoutMillis = accessibilityManager.getRecommendedTimeoutMillis(10000, 6);
    } else {
      this.tooltipTimeoutMillis = 120000;
    } 
  }
  
  private void adjustCustomThumbDrawableBounds(Drawable paramDrawable) {
    int i = paramDrawable.getIntrinsicWidth();
    int j = paramDrawable.getIntrinsicHeight();
    if (i == -1 && j == -1) {
      paramDrawable.setBounds(0, 0, this.thumbWidth, this.thumbHeight);
    } else {
      float f = Math.max(this.thumbWidth, this.thumbHeight) / Math.max(i, j);
      paramDrawable.setBounds(0, 0, (int)(i * f), (int)(j * f));
    } 
  }
  
  private void attachLabelToContentView(TooltipDrawable paramTooltipDrawable) {
    paramTooltipDrawable.setRelativeToView((View)ViewUtils.getContentView(this));
  }
  
  private void calculateBoundsAndDrawTrackIcon(Canvas paramCanvas, RectF paramRectF, Drawable paramDrawable, boolean paramBoolean) {
    if (paramDrawable != null) {
      calculateTrackIconBounds(paramRectF, this.iconRectF, this.trackIconSize, this.trackIconPadding, paramBoolean);
      if (!this.iconRectF.isEmpty())
        drawTrackIcon(paramCanvas, this.iconRectF, paramDrawable); 
    } 
  }
  
  private float calculateEndTrackCornerSize(float paramFloat) {
    float f = paramFloat;
    if (!this.values.isEmpty())
      if (!hasGapBetweenThumbAndTrack()) {
        f = paramFloat;
      } else {
        if (isRtl() || isVertical()) {
          i = 0;
        } else {
          i = this.values.size() - 1;
        } 
        float f1 = valueToX(((Float)this.values.get(i)).floatValue()) - this.trackSidePadding;
        int i = this.trackWidth;
        f = paramFloat;
        if (f1 > i - paramFloat)
          f = Math.max(i - f1, this.trackInsideCornerSize); 
      }  
    return f;
  }
  
  private Float calculateIncrementForKey(int paramInt) {
    float f;
    if (this.isLongPress) {
      f = calculateStepIncrement(20);
    } else {
      f = calculateStepIncrement();
    } 
    if (paramInt != 69) {
      if (paramInt != 70 && paramInt != 81) {
        float f1;
        Float float_1 = null;
        Float float_2 = null;
        switch (paramInt) {
          default:
            return null;
          case 22:
            f1 = f;
            if (isRtl())
              f1 = -f; 
            return Float.valueOf(f1);
          case 21:
            if (!isRtl())
              f = -f; 
            return Float.valueOf(f);
          case 20:
            float_1 = float_2;
            if (isVertical())
              float_1 = Float.valueOf(-f); 
            return float_1;
          case 19:
            break;
        } 
        if (isVertical())
          float_1 = Float.valueOf(f); 
        return float_1;
      } 
      return Float.valueOf(f);
    } 
    return Float.valueOf(-f);
  }
  
  private void calculateLabelBounds(TooltipDrawable paramTooltipDrawable, float paramFloat) {
    int i;
    int j;
    int k;
    if (isVertical()) {
      i = this.trackSidePadding + (int)(normalizeValue(paramFloat) * this.trackWidth) - paramTooltipDrawable.getIntrinsicHeight() / 2;
      k = paramTooltipDrawable.getIntrinsicHeight() + i;
      if (isRtl()) {
        j = calculateTrackCenter() - this.labelPadding + this.thumbHeight / 2;
        m = paramTooltipDrawable.getIntrinsicWidth();
      } else {
        m = calculateTrackCenter() + this.labelPadding + this.thumbHeight / 2;
        j = paramTooltipDrawable.getIntrinsicWidth() + m;
        this.labelRect.set(i, m, k, j);
      } 
    } else {
      i = this.trackSidePadding + (int)(normalizeValue(paramFloat) * this.trackWidth) - paramTooltipDrawable.getIntrinsicWidth() / 2;
      k = paramTooltipDrawable.getIntrinsicWidth() + i;
      j = calculateTrackCenter() - this.labelPadding + this.thumbHeight / 2;
      m = paramTooltipDrawable.getIntrinsicHeight();
    } 
    int m = j - m;
    this.labelRect.set(i, m, k, j);
  }
  
  private float calculateStartTrackCornerSize(float paramFloat) {
    float f = paramFloat;
    if (!this.values.isEmpty())
      if (!hasGapBetweenThumbAndTrack()) {
        f = paramFloat;
      } else {
        boolean bool;
        if (isRtl() || isVertical()) {
          bool = this.values.size() - 1;
        } else {
          bool = false;
        } 
        float f1 = valueToX(((Float)this.values.get(bool)).floatValue()) - this.trackSidePadding;
        f = paramFloat;
        if (f1 < paramFloat)
          f = Math.max(f1, this.trackInsideCornerSize); 
      }  
    return f;
  }
  
  private float calculateStepIncrement() {
    float f2 = this.stepSize;
    float f1 = f2;
    if (f2 == 0.0F)
      f1 = 1.0F; 
    return f1;
  }
  
  private float calculateStepIncrement(int paramInt) {
    float f1 = calculateStepIncrement();
    float f2 = (this.valueTo - this.valueFrom) / f1;
    float f3 = paramInt;
    return (f2 <= f3) ? f1 : (Math.round(f2 / f3) * f1);
  }
  
  private int calculateTrackCenter() {
    int j = this.widgetThickness / 2;
    int k = this.labelBehavior;
    int i = 0;
    if (k == 1 || shouldAlwaysShowLabel())
      i = ((TooltipDrawable)this.labels.get(0)).getIntrinsicHeight(); 
    return j + i;
  }
  
  private void calculateTrackIconBounds(RectF paramRectF1, RectF paramRectF2, int paramInt1, int paramInt2, boolean paramBoolean) {
    if (paramRectF1.right - paramRectF1.left >= (paramInt2 * 2 + paramInt1)) {
      float f1;
      boolean bool;
      if (isRtl() || isVertical()) {
        bool = true;
      } else {
        bool = false;
      } 
      if (paramBoolean ^ bool) {
        f1 = paramRectF1.left + paramInt2;
      } else {
        f1 = paramRectF1.right - paramInt2 - paramInt1;
      } 
      float f3 = calculateTrackCenter();
      float f2 = paramInt1;
      f3 -= f2 / 2.0F;
      paramRectF2.set(f1, f3, f1 + f2, f2 + f3);
    } else {
      paramRectF2.setEmpty();
    } 
  }
  
  private int convertToTickVisibilityMode(boolean paramBoolean) {
    byte b;
    if (paramBoolean) {
      b = 0;
    } else {
      b = 2;
    } 
    return b;
  }
  
  private ValueAnimator createLabelAnimator(boolean paramBoolean) {
    int i;
    ValueAnimator valueAnimator1;
    TimeInterpolator timeInterpolator;
    float f2 = 0.0F;
    if (paramBoolean) {
      f1 = 0.0F;
    } else {
      f1 = 1.0F;
    } 
    if (paramBoolean) {
      valueAnimator1 = this.labelsOutAnimator;
    } else {
      valueAnimator1 = this.labelsInAnimator;
    } 
    float f3 = getAnimatorCurrentValueOrDefault(valueAnimator1, f1);
    float f1 = f2;
    if (paramBoolean)
      f1 = 1.0F; 
    ValueAnimator valueAnimator2 = ValueAnimator.ofFloat(new float[] { f3, f1 });
    if (paramBoolean) {
      i = MotionUtils.resolveThemeDuration(getContext(), LABEL_ANIMATION_ENTER_DURATION_ATTR, 83);
      timeInterpolator = MotionUtils.resolveThemeInterpolator(getContext(), LABEL_ANIMATION_ENTER_EASING_ATTR, AnimationUtils.DECELERATE_INTERPOLATOR);
    } else {
      i = MotionUtils.resolveThemeDuration(getContext(), LABEL_ANIMATION_EXIT_DURATION_ATTR, 117);
      timeInterpolator = MotionUtils.resolveThemeInterpolator(getContext(), LABEL_ANIMATION_EXIT_EASING_ATTR, AnimationUtils.FAST_OUT_LINEAR_IN_INTERPOLATOR);
    } 
    valueAnimator2.setDuration(i);
    valueAnimator2.setInterpolator(timeInterpolator);
    valueAnimator2.addUpdateListener(new BaseSlider$$ExternalSyntheticLambda0(this));
    return valueAnimator2;
  }
  
  private void createLabelPool() {
    if (this.labels.size() > this.values.size()) {
      List<TooltipDrawable> list = this.labels.subList(this.values.size(), this.labels.size());
      for (TooltipDrawable tooltipDrawable : list) {
        if (isAttachedToWindow())
          detachLabelFromContentView(tooltipDrawable); 
      } 
      list.clear();
    } 
    while (true) {
      int j = this.labels.size();
      int i = this.values.size();
      boolean bool = false;
      if (j < i) {
        TooltipDrawable tooltipDrawable = TooltipDrawable.createFromAttributes(getContext(), null, 0, this.labelStyle);
        this.labels.add(tooltipDrawable);
        if (isAttachedToWindow())
          attachLabelToContentView(tooltipDrawable); 
        continue;
      } 
      if (this.labels.size() != 1)
        bool = true; 
      Iterator<TooltipDrawable> iterator = this.labels.iterator();
      while (iterator.hasNext())
        ((TooltipDrawable)iterator.next()).setStrokeWidth(bool); 
      return;
    } 
  }
  
  private void detachLabelFromContentView(TooltipDrawable paramTooltipDrawable) {
    ViewGroup viewGroup = ViewUtils.getContentView(this);
    if (viewGroup == null)
      return; 
    viewGroup.getOverlay().remove((Drawable)paramTooltipDrawable);
    paramTooltipDrawable.detachView((View)viewGroup);
  }
  
  private float dimenToValue(float paramFloat) {
    if (paramFloat == 0.0F)
      return 0.0F; 
    float f = (paramFloat - this.trackSidePadding) / this.trackWidth;
    paramFloat = this.valueFrom;
    return f * (paramFloat - this.valueTo) + paramFloat;
  }
  
  private void dispatchOnChangedFromUser(int paramInt) {
    Iterator<L> iterator = this.changeListeners.iterator();
    while (iterator.hasNext())
      ((BaseOnChangeListener<BaseSlider>)iterator.next()).onValueChange(this, ((Float)this.values.get(paramInt)).floatValue(), true); 
    AccessibilityManager accessibilityManager = this.accessibilityManager;
    if (accessibilityManager != null && accessibilityManager.isEnabled())
      scheduleAccessibilityEventSender(paramInt); 
  }
  
  private void dispatchOnChangedProgrammatically() {
    for (BaseOnChangeListener<BaseSlider> baseOnChangeListener : this.changeListeners) {
      Iterator<Float> iterator = this.values.iterator();
      while (iterator.hasNext())
        baseOnChangeListener.onValueChange(this, ((Float)iterator.next()).floatValue(), false); 
    } 
  }
  
  private void drawActiveTracks(Canvas paramCanvas, int paramInt1, int paramInt2) {
    // Byte code:
    //   0: aload_0
    //   1: invokespecial getActiveRange : ()[F
    //   4: astore #12
    //   6: aload_0
    //   7: getfield trackSidePadding : I
    //   10: istore #8
    //   12: iload #8
    //   14: i2f
    //   15: fstore #6
    //   17: aload #12
    //   19: iconst_1
    //   20: faload
    //   21: fstore #5
    //   23: iload_2
    //   24: i2f
    //   25: fstore #4
    //   27: fload #6
    //   29: fload #5
    //   31: fload #4
    //   33: fmul
    //   34: fadd
    //   35: fstore #6
    //   37: iload #8
    //   39: i2f
    //   40: aload #12
    //   42: iconst_0
    //   43: faload
    //   44: fload #4
    //   46: fmul
    //   47: fadd
    //   48: fstore #5
    //   50: fload #5
    //   52: fload #6
    //   54: fcmpl
    //   55: iflt -> 66
    //   58: aload_0
    //   59: getfield activeTrackRect : Landroid/graphics/RectF;
    //   62: invokevirtual setEmpty : ()V
    //   65: return
    //   66: getstatic com/google/android/material/slider/BaseSlider$FullCornerDirection.NONE : Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    //   69: astore #11
    //   71: aload #11
    //   73: astore #10
    //   75: aload_0
    //   76: getfield values : Ljava/util/ArrayList;
    //   79: invokevirtual size : ()I
    //   82: iconst_1
    //   83: if_icmpne -> 127
    //   86: aload #11
    //   88: astore #10
    //   90: aload_0
    //   91: invokevirtual isCentered : ()Z
    //   94: ifne -> 127
    //   97: aload_0
    //   98: invokevirtual isRtl : ()Z
    //   101: ifne -> 122
    //   104: aload_0
    //   105: invokevirtual isVertical : ()Z
    //   108: ifeq -> 114
    //   111: goto -> 122
    //   114: getstatic com/google/android/material/slider/BaseSlider$FullCornerDirection.LEFT : Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    //   117: astore #10
    //   119: goto -> 127
    //   122: getstatic com/google/android/material/slider/BaseSlider$FullCornerDirection.RIGHT : Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    //   125: astore #10
    //   127: iconst_0
    //   128: istore #8
    //   130: iload #8
    //   132: aload_0
    //   133: getfield values : Ljava/util/ArrayList;
    //   136: invokevirtual size : ()I
    //   139: if_icmpge -> 484
    //   142: fload #5
    //   144: fstore #4
    //   146: aload_0
    //   147: getfield values : Ljava/util/ArrayList;
    //   150: invokevirtual size : ()I
    //   153: iconst_1
    //   154: if_icmple -> 236
    //   157: iload #8
    //   159: ifle -> 185
    //   162: aload_0
    //   163: aload_0
    //   164: getfield values : Ljava/util/ArrayList;
    //   167: iload #8
    //   169: iconst_1
    //   170: isub
    //   171: invokevirtual get : (I)Ljava/lang/Object;
    //   174: checkcast java/lang/Float
    //   177: invokevirtual floatValue : ()F
    //   180: invokespecial valueToX : (F)F
    //   183: fstore #5
    //   185: aload_0
    //   186: aload_0
    //   187: getfield values : Ljava/util/ArrayList;
    //   190: iload #8
    //   192: invokevirtual get : (I)Ljava/lang/Object;
    //   195: checkcast java/lang/Float
    //   198: invokevirtual floatValue : ()F
    //   201: invokespecial valueToX : (F)F
    //   204: fstore #7
    //   206: aload_0
    //   207: invokevirtual isRtl : ()Z
    //   210: ifne -> 228
    //   213: fload #5
    //   215: fstore #4
    //   217: fload #7
    //   219: fstore #6
    //   221: aload_0
    //   222: invokevirtual isVertical : ()Z
    //   225: ifeq -> 236
    //   228: fload #7
    //   230: fstore #4
    //   232: fload #5
    //   234: fstore #6
    //   236: aload_0
    //   237: invokevirtual getTrackCornerSize : ()I
    //   240: istore #9
    //   242: aload #10
    //   244: invokevirtual ordinal : ()I
    //   247: istore_2
    //   248: iload_2
    //   249: iconst_1
    //   250: if_icmpeq -> 373
    //   253: iload_2
    //   254: iconst_2
    //   255: if_icmpeq -> 352
    //   258: iload_2
    //   259: iconst_3
    //   260: if_icmpeq -> 274
    //   263: fload #4
    //   265: fstore #5
    //   267: fload #6
    //   269: fstore #7
    //   271: goto -> 349
    //   274: aload_0
    //   275: invokevirtual isCentered : ()Z
    //   278: ifne -> 296
    //   281: aload_0
    //   282: getfield thumbTrackGapSize : I
    //   285: istore_2
    //   286: fload #4
    //   288: iload_2
    //   289: i2f
    //   290: fadd
    //   291: fstore #4
    //   293: goto -> 386
    //   296: aload #12
    //   298: iconst_1
    //   299: faload
    //   300: ldc 0.5
    //   302: fcmpl
    //   303: ifne -> 323
    //   306: fload #4
    //   308: aload_0
    //   309: getfield thumbTrackGapSize : I
    //   312: i2f
    //   313: fadd
    //   314: fstore #5
    //   316: fload #6
    //   318: fstore #7
    //   320: goto -> 349
    //   323: fload #4
    //   325: fstore #5
    //   327: fload #6
    //   329: fstore #7
    //   331: aload #12
    //   333: iconst_0
    //   334: faload
    //   335: ldc 0.5
    //   337: fcmpl
    //   338: ifne -> 349
    //   341: aload_0
    //   342: getfield thumbTrackGapSize : I
    //   345: istore_2
    //   346: goto -> 386
    //   349: goto -> 400
    //   352: fload #4
    //   354: aload_0
    //   355: getfield thumbTrackGapSize : I
    //   358: i2f
    //   359: fadd
    //   360: fstore #5
    //   362: fload #6
    //   364: iload #9
    //   366: i2f
    //   367: fadd
    //   368: fstore #7
    //   370: goto -> 349
    //   373: fload #4
    //   375: iload #9
    //   377: i2f
    //   378: fsub
    //   379: fstore #4
    //   381: aload_0
    //   382: getfield thumbTrackGapSize : I
    //   385: istore_2
    //   386: fload #6
    //   388: iload_2
    //   389: i2f
    //   390: fsub
    //   391: fstore #7
    //   393: fload #4
    //   395: fstore #5
    //   397: goto -> 349
    //   400: fload #5
    //   402: fload #7
    //   404: fcmpl
    //   405: iflt -> 418
    //   408: aload_0
    //   409: getfield activeTrackRect : Landroid/graphics/RectF;
    //   412: invokevirtual setEmpty : ()V
    //   415: goto -> 474
    //   418: aload_0
    //   419: getfield activeTrackRect : Landroid/graphics/RectF;
    //   422: astore #11
    //   424: iload_3
    //   425: i2f
    //   426: fstore #4
    //   428: aload_0
    //   429: getfield trackThickness : I
    //   432: istore_2
    //   433: aload #11
    //   435: fload #5
    //   437: fload #4
    //   439: iload_2
    //   440: i2f
    //   441: fconst_2
    //   442: fdiv
    //   443: fsub
    //   444: fload #7
    //   446: fload #4
    //   448: iload_2
    //   449: i2f
    //   450: fconst_2
    //   451: fdiv
    //   452: fadd
    //   453: invokevirtual set : (FFFF)V
    //   456: aload_0
    //   457: aload_1
    //   458: aload_0
    //   459: getfield activeTrackPaint : Landroid/graphics/Paint;
    //   462: aload_0
    //   463: getfield activeTrackRect : Landroid/graphics/RectF;
    //   466: iload #9
    //   468: i2f
    //   469: aload #10
    //   471: invokespecial updateTrack : (Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FLcom/google/android/material/slider/BaseSlider$FullCornerDirection;)V
    //   474: iinc #8, 1
    //   477: fload #7
    //   479: fstore #6
    //   481: goto -> 130
    //   484: return
  }
  
  private void drawInactiveTrackSection(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, Canvas paramCanvas, RectF paramRectF, FullCornerDirection paramFullCornerDirection) {
    if (paramFloat2 - paramFloat1 > (getTrackCornerSize() - this.thumbTrackGapSize)) {
      paramRectF.set(paramFloat1, paramFloat3, paramFloat2, paramFloat4);
    } else {
      paramRectF.setEmpty();
    } 
    updateTrack(paramCanvas, this.inactiveTrackPaint, paramRectF, getTrackCornerSize(), paramFullCornerDirection);
  }
  
  private void drawInactiveTracks(Canvas paramCanvas, int paramInt1, int paramInt2) {
    float[] arrayOfFloat = getActiveRange();
    float f2 = paramInt2;
    paramInt2 = this.trackThickness;
    float f1 = f2 - paramInt2 / 2.0F;
    float f3 = f2 + paramInt2 / 2.0F;
    float f4 = (this.trackSidePadding - getTrackCornerSize());
    f2 = this.trackSidePadding;
    float f6 = arrayOfFloat[0];
    float f5 = paramInt1;
    drawInactiveTrackSection(f4, f2 + f6 * f5 - this.thumbTrackGapSize, f1, f3, paramCanvas, this.inactiveTrackLeftRect, FullCornerDirection.LEFT);
    paramInt2 = this.trackSidePadding;
    drawInactiveTrackSection(paramInt2 + arrayOfFloat[1] * f5 + this.thumbTrackGapSize, (paramInt2 + paramInt1 + getTrackCornerSize()), f1, f3, paramCanvas, this.inactiveTrackRightRect, FullCornerDirection.RIGHT);
  }
  
  private void drawStopIndicator(Canvas paramCanvas, float paramFloat1, float paramFloat2) {
    Iterator<Float> iterator = this.values.iterator();
    while (iterator.hasNext()) {
      float f2 = valueToX(((Float)iterator.next()).floatValue());
      float f1 = this.thumbTrackGapSize + this.thumbWidth / 2.0F;
      if (paramFloat1 >= f2 - f1 && paramFloat1 <= f2 + f1)
        return; 
    } 
    if (isVertical()) {
      paramCanvas.drawPoint(paramFloat2, paramFloat1, this.stopIndicatorPaint);
    } else {
      paramCanvas.drawPoint(paramFloat1, paramFloat2, this.stopIndicatorPaint);
    } 
  }
  
  private void drawThumbDrawable(Canvas paramCanvas, int paramInt1, int paramInt2, float paramFloat, Drawable paramDrawable) {
    paramCanvas.save();
    if (isVertical())
      paramCanvas.concat(this.rotationMatrix); 
    paramCanvas.translate((this.trackSidePadding + (int)(normalizeValue(paramFloat) * paramInt1)) - paramDrawable.getBounds().width() / 2.0F, paramInt2 - paramDrawable.getBounds().height() / 2.0F);
    paramDrawable.draw(paramCanvas);
    paramCanvas.restore();
  }
  
  private void drawThumbs(Canvas paramCanvas, int paramInt1, int paramInt2) {
    for (byte b = 0; b < this.values.size(); b++) {
      float f = ((Float)this.values.get(b)).floatValue();
      Drawable drawable = this.customThumbDrawable;
      if (drawable != null) {
        drawThumbDrawable(paramCanvas, paramInt1, paramInt2, f, drawable);
      } else if (b < this.customThumbDrawablesForValues.size()) {
        drawThumbDrawable(paramCanvas, paramInt1, paramInt2, f, this.customThumbDrawablesForValues.get(b));
      } else {
        if (!isEnabled())
          paramCanvas.drawCircle(this.trackSidePadding + normalizeValue(f) * paramInt1, paramInt2, getThumbRadius(), this.thumbPaint); 
        drawThumbDrawable(paramCanvas, paramInt1, paramInt2, f, (Drawable)this.defaultThumbDrawable);
      } 
    } 
  }
  
  private void drawTicks(int paramInt1, int paramInt2, Canvas paramCanvas, Paint paramPaint) {
    while (paramInt1 < paramInt2) {
      float f;
      if (isVertical()) {
        f = this.ticksCoordinates[paramInt1 + 1];
      } else {
        f = this.ticksCoordinates[paramInt1];
      } 
      if (!isOverlappingThumb(f) && (!isCentered() || !isOverlappingCenterGap(f))) {
        float[] arrayOfFloat = this.ticksCoordinates;
        paramCanvas.drawPoint(arrayOfFloat[paramInt1], arrayOfFloat[paramInt1 + 1], paramPaint);
      } 
      paramInt1 += 2;
    } 
  }
  
  private void drawTrackIcon(Canvas paramCanvas, RectF paramRectF, Drawable paramDrawable) {
    if (isVertical())
      this.rotationMatrix.mapRect(paramRectF); 
    paramRectF.round(this.iconRect);
    paramDrawable.setBounds(this.iconRect);
    paramDrawable.draw(paramCanvas);
  }
  
  private void drawTrackIcons(Canvas paramCanvas, RectF paramRectF1, RectF paramRectF2) {
    if (!hasTrackIcons())
      return; 
    if (this.values.size() > 1)
      Log.w(TAG, "Track icons can only be used when only 1 thumb is present."); 
    calculateBoundsAndDrawTrackIcon(paramCanvas, paramRectF1, this.trackIconActiveStart, true);
    calculateBoundsAndDrawTrackIcon(paramCanvas, paramRectF2, this.trackIconInactiveStart, true);
    calculateBoundsAndDrawTrackIcon(paramCanvas, paramRectF1, this.trackIconActiveEnd, false);
    calculateBoundsAndDrawTrackIcon(paramCanvas, paramRectF2, this.trackIconInactiveEnd, false);
  }
  
  private void ensureLabelsAdded() {
    if (!this.labelsAreAnimatedIn) {
      this.labelsAreAnimatedIn = true;
      ValueAnimator valueAnimator = createLabelAnimator(true);
      this.labelsInAnimator = valueAnimator;
      this.labelsOutAnimator = null;
      valueAnimator.start();
    } 
    Iterator<TooltipDrawable> iterator = this.labels.iterator();
    for (byte b = 0; b < this.values.size() && iterator.hasNext(); b++) {
      if (b != this.focusedThumbIdx)
        setValueForLabel(iterator.next(), ((Float)this.values.get(b)).floatValue()); 
    } 
    if (iterator.hasNext()) {
      setValueForLabel(iterator.next(), ((Float)this.values.get(this.focusedThumbIdx)).floatValue());
      return;
    } 
    throw new IllegalStateException(String.format("Not enough labels(%d) to display all the values(%d)", new Object[] { Integer.valueOf(this.labels.size()), Integer.valueOf(this.values.size()) }));
  }
  
  private void ensureLabelsRemoved() {
    if (this.labelsAreAnimatedIn) {
      this.labelsAreAnimatedIn = false;
      ValueAnimator valueAnimator = createLabelAnimator(false);
      this.labelsOutAnimator = valueAnimator;
      this.labelsInAnimator = null;
      valueAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
            final BaseSlider this$0;
            
            public void onAnimationEnd(Animator param1Animator) {
              super.onAnimationEnd(param1Animator);
              ViewOverlay viewOverlay = BaseSlider.this.getContentViewOverlay();
              if (viewOverlay == null)
                return; 
              Iterator<TooltipDrawable> iterator = BaseSlider.this.labels.iterator();
              while (iterator.hasNext())
                viewOverlay.remove((Drawable)iterator.next()); 
            }
          });
      this.labelsOutAnimator.start();
    } 
  }
  
  private void focusThumbOnFocusGained(int paramInt) {
    if (paramInt != 1) {
      if (paramInt != 2) {
        if (paramInt != 17) {
          if (paramInt == 66)
            moveFocusInAbsoluteDirection(-2147483648); 
        } else {
          moveFocusInAbsoluteDirection(2147483647);
        } 
      } else {
        moveFocus(-2147483648);
      } 
    } else {
      moveFocus(2147483647);
    } 
  }
  
  private String formatValue(float paramFloat) {
    String str;
    if (hasLabelFormatter())
      return this.formatter.getFormattedValue(paramFloat); 
    if ((int)paramFloat == paramFloat) {
      str = "%.0f";
    } else {
      str = "%.2f";
    } 
    return String.format(str, new Object[] { Float.valueOf(paramFloat) });
  }
  
  private float[] getActiveRange() {
    float[] arrayOfFloat;
    float f1 = ((Float)this.values.get(0)).floatValue();
    ArrayList<Float> arrayList = this.values;
    float f3 = ((Float)arrayList.get(arrayList.size() - 1)).floatValue();
    if (this.values.size() == 1)
      f1 = this.valueFrom; 
    float f2 = normalizeValue(f1);
    f3 = normalizeValue(f3);
    f1 = f3;
    if (isCentered()) {
      f2 = Math.min(0.5F, f3);
      f1 = Math.max(0.5F, f3);
    } 
    if (!isCentered() && (isRtl() || isVertical())) {
      arrayOfFloat = new float[2];
      arrayOfFloat[0] = f1;
      arrayOfFloat[1] = f2;
    } else {
      arrayOfFloat = new float[2];
      arrayOfFloat[0] = f2;
      arrayOfFloat[1] = f1;
    } 
    return arrayOfFloat;
  }
  
  private static float getAnimatorCurrentValueOrDefault(ValueAnimator paramValueAnimator, float paramFloat) {
    float f = paramFloat;
    if (paramValueAnimator != null) {
      f = paramFloat;
      if (paramValueAnimator.isRunning()) {
        f = ((Float)paramValueAnimator.getAnimatedValue()).floatValue();
        paramValueAnimator.cancel();
      } 
    } 
    return f;
  }
  
  private float getClampedValue(int paramInt, float paramFloat) {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual getMinSeparation : ()F
    //   4: fstore #4
    //   6: fload #4
    //   8: fstore_3
    //   9: aload_0
    //   10: getfield separationUnit : I
    //   13: ifne -> 23
    //   16: aload_0
    //   17: fload #4
    //   19: invokespecial dimenToValue : (F)F
    //   22: fstore_3
    //   23: aload_0
    //   24: invokevirtual isRtl : ()Z
    //   27: ifne -> 40
    //   30: fload_3
    //   31: fstore #4
    //   33: aload_0
    //   34: invokevirtual isVertical : ()Z
    //   37: ifeq -> 44
    //   40: fload_3
    //   41: fneg
    //   42: fstore #4
    //   44: iload_1
    //   45: iconst_1
    //   46: iadd
    //   47: istore #5
    //   49: iload #5
    //   51: aload_0
    //   52: getfield values : Ljava/util/ArrayList;
    //   55: invokevirtual size : ()I
    //   58: if_icmplt -> 69
    //   61: aload_0
    //   62: getfield valueTo : F
    //   65: fstore_3
    //   66: goto -> 88
    //   69: aload_0
    //   70: getfield values : Ljava/util/ArrayList;
    //   73: iload #5
    //   75: invokevirtual get : (I)Ljava/lang/Object;
    //   78: checkcast java/lang/Float
    //   81: invokevirtual floatValue : ()F
    //   84: fload #4
    //   86: fsub
    //   87: fstore_3
    //   88: iinc #1, -1
    //   91: iload_1
    //   92: ifge -> 104
    //   95: aload_0
    //   96: getfield valueFrom : F
    //   99: fstore #4
    //   101: goto -> 123
    //   104: aload_0
    //   105: getfield values : Ljava/util/ArrayList;
    //   108: iload_1
    //   109: invokevirtual get : (I)Ljava/lang/Object;
    //   112: checkcast java/lang/Float
    //   115: invokevirtual floatValue : ()F
    //   118: fload #4
    //   120: fadd
    //   121: fstore #4
    //   123: fload_2
    //   124: fload #4
    //   126: fload_3
    //   127: invokestatic clamp : (FFF)F
    //   130: freturn
  }
  
  private int getColorForState(ColorStateList paramColorStateList) {
    return paramColorStateList.getColorForState(getDrawableState(), paramColorStateList.getDefaultColor());
  }
  
  private ViewOverlay getContentViewOverlay() {
    ViewOverlay viewOverlay;
    ViewGroup viewGroup = ViewUtils.getContentView(this);
    if (viewGroup == null) {
      viewGroup = null;
    } else {
      viewOverlay = viewGroup.getOverlay();
    } 
    return viewOverlay;
  }
  
  private float[] getCornerRadii(float paramFloat1, float paramFloat2) {
    return isVertical() ? new float[] { paramFloat1, paramFloat1, paramFloat1, paramFloat1, paramFloat2, paramFloat2, paramFloat2, paramFloat2 } : new float[] { paramFloat1, paramFloat1, paramFloat2, paramFloat2, paramFloat2, paramFloat2, paramFloat1, paramFloat1 };
  }
  
  private int getDesiredTickCount() {
    return (int)((this.valueTo - this.valueFrom) / this.stepSize + 1.0F);
  }
  
  private int getMaxTickCount() {
    return this.trackWidth / this.minTickSpacing + 1;
  }
  
  private float getValueOfTouchPosition() {
    double d2 = snapPosition(this.touchPosition);
    if (!isRtl()) {
      double d = d2;
      if (isVertical()) {
        d = 1.0D - d2;
        float f6 = this.valueTo;
        float f5 = this.valueFrom;
        return (float)(d * (f6 - f5) + f5);
      } 
      float f4 = this.valueTo;
      float f3 = this.valueFrom;
      return (float)(d * (f4 - f3) + f3);
    } 
    double d1 = 1.0D - d2;
    float f2 = this.valueTo;
    float f1 = this.valueFrom;
    return (float)(d1 * (f2 - f1) + f1);
  }
  
  private float getValueOfTouchPositionAbsolute() {
    float f2 = this.touchPosition;
    if (!isRtl()) {
      float f4 = f2;
      if (isVertical()) {
        f4 = 1.0F - f2;
        f2 = this.valueTo;
        float f = this.valueFrom;
        return f4 * (f2 - f) + f;
      } 
      f2 = this.valueTo;
      float f5 = this.valueFrom;
      return f4 * (f2 - f5) + f5;
    } 
    float f1 = 1.0F - f2;
    f2 = this.valueTo;
    float f3 = this.valueFrom;
    return f1 * (f2 - f3) + f3;
  }
  
  private boolean hasGapBetweenThumbAndTrack() {
    boolean bool;
    if (this.thumbTrackGapSize > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean hasTrackIcons() {
    return (this.trackIconActiveStart != null || this.trackIconActiveEnd != null || this.trackIconInactiveStart != null || this.trackIconInactiveEnd != null);
  }
  
  private Drawable initializeCustomThumbDrawable(Drawable paramDrawable) {
    paramDrawable = paramDrawable.mutate().getConstantState().newDrawable();
    adjustCustomThumbDrawableBounds(paramDrawable);
    return paramDrawable;
  }
  
  private void invalidateTrack() {
    this.inactiveTrackPaint.setStrokeWidth(this.trackThickness);
    this.activeTrackPaint.setStrokeWidth(this.trackThickness);
  }
  
  private boolean isInHorizontalScrollingContainer() {
    for (ViewParent viewParent = getParent(); viewParent instanceof ViewGroup; viewParent = viewParent.getParent()) {
      ViewGroup viewGroup = (ViewGroup)viewParent;
      if ((viewGroup.canScrollHorizontally(1) || viewGroup.canScrollHorizontally(-1)) && viewGroup.shouldDelayChildPressedState())
        return true; 
    } 
    return false;
  }
  
  private boolean isInVerticalScrollingContainer() {
    for (ViewParent viewParent = getParent(); viewParent instanceof ViewGroup; viewParent = viewParent.getParent()) {
      ViewGroup viewGroup = (ViewGroup)viewParent;
      if ((viewGroup.canScrollVertically(1) || viewGroup.canScrollVertically(-1)) && viewGroup.shouldDelayChildPressedState())
        return true; 
    } 
    return false;
  }
  
  private static boolean isMouseEvent(MotionEvent paramMotionEvent) {
    boolean bool = false;
    if (paramMotionEvent.getToolType(0) == 3)
      bool = true; 
    return bool;
  }
  
  private boolean isMultipleOfStepSize(double paramDouble) {
    boolean bool;
    paramDouble = (new BigDecimal(Double.toString(paramDouble))).divide(new BigDecimal(Float.toString(this.stepSize)), MathContext.DECIMAL64).doubleValue();
    if (Math.abs(Math.round(paramDouble) - paramDouble) < 1.0E-4D) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean isOverlappingCenterGap(float paramFloat) {
    boolean bool;
    float f1 = this.thumbTrackGapSize + this.thumbWidth / 2.0F;
    float f2 = (this.trackWidth + this.trackSidePadding * 2) / 2.0F;
    if (paramFloat >= f2 - f1 && paramFloat <= f2 + f1) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean isOverlappingThumb(float paramFloat) {
    float f = this.thumbTrackGapSize + this.thumbWidth / 2.0F;
    Iterator<Float> iterator = this.values.iterator();
    boolean bool = iterator.hasNext();
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (bool) {
      float f1 = valueToX(((Float)iterator.next()).floatValue());
      bool1 = bool2;
      if (paramFloat >= f1 - f) {
        bool1 = bool2;
        if (paramFloat <= f1 + f)
          bool1 = true; 
      } 
    } 
    return bool1;
  }
  
  private boolean isPotentialHorizontalScroll(MotionEvent paramMotionEvent) {
    boolean bool;
    if (!isMouseEvent(paramMotionEvent) && isInHorizontalScrollingContainer()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean isPotentialVerticalScroll(MotionEvent paramMotionEvent) {
    boolean bool;
    if (!isMouseEvent(paramMotionEvent) && isInVerticalScrollingContainer()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean isSliderVisibleOnScreen() {
    boolean bool;
    Rect rect = new Rect();
    ViewUtils.getContentView(this).getHitRect(rect);
    if (getLocalVisibleRect(rect) && isThisAndAncestorsVisible()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean isThisAndAncestorsVisible() {
    return this.thisAndAncestorsVisible;
  }
  
  private void loadResources(Resources paramResources) {
    this.minWidgetThickness = paramResources.getDimensionPixelSize(R.dimen.mtrl_slider_widget_height);
    int i = paramResources.getDimensionPixelOffset(R.dimen.mtrl_slider_track_side_padding);
    this.minTrackSidePadding = i;
    this.trackSidePadding = i;
    this.defaultThumbRadius = paramResources.getDimensionPixelSize(R.dimen.mtrl_slider_thumb_radius);
    this.defaultTrackThickness = paramResources.getDimensionPixelSize(R.dimen.mtrl_slider_track_height);
    this.defaultTickActiveRadius = paramResources.getDimensionPixelSize(R.dimen.mtrl_slider_tick_radius);
    this.defaultTickInactiveRadius = paramResources.getDimensionPixelSize(R.dimen.mtrl_slider_tick_radius);
    this.minTickSpacing = paramResources.getDimensionPixelSize(R.dimen.mtrl_slider_tick_min_spacing);
    this.labelPadding = paramResources.getDimensionPixelSize(R.dimen.mtrl_slider_label_padding);
    this.trackIconPadding = paramResources.getDimensionPixelOffset(R.dimen.m3_slider_track_icon_padding);
  }
  
  private void maybeDrawCompatHalo(Canvas paramCanvas, int paramInt1, int paramInt2) {
    if (shouldDrawCompatHalo()) {
      float f1 = this.trackSidePadding;
      float f2 = normalizeValue(((Float)this.values.get(this.focusedThumbIdx)).floatValue());
      float f4 = paramInt1;
      float f3 = paramInt2;
      float[] arrayOfFloat = new float[2];
      arrayOfFloat[0] = f1 + f2 * f4;
      arrayOfFloat[1] = f3;
      if (isVertical())
        this.rotationMatrix.mapPoints(arrayOfFloat); 
      if (Build.VERSION.SDK_INT < 28) {
        f1 = arrayOfFloat[0];
        paramInt1 = this.haloRadius;
        f2 = paramInt1;
        f3 = arrayOfFloat[1];
        paramCanvas.clipRect(f1 - f2, f3 - paramInt1, f1 + paramInt1, f3 + paramInt1, Region.Op.UNION);
      } 
      paramCanvas.drawCircle(arrayOfFloat[0], arrayOfFloat[1], this.haloRadius, this.haloPaint);
    } 
  }
  
  private void maybeDrawStopIndicator(Canvas paramCanvas, int paramInt) {
    if (this.trackStopIndicatorSize > 0 && !this.values.isEmpty()) {
      ArrayList<Float> arrayList = this.values;
      float f2 = ((Float)arrayList.get(arrayList.size() - 1)).floatValue();
      float f1 = this.valueTo;
      if (f2 < f1)
        drawStopIndicator(paramCanvas, valueToX(f1), paramInt); 
      if (isCentered() || (this.values.size() > 1 && ((Float)this.values.get(0)).floatValue() > this.valueFrom))
        drawStopIndicator(paramCanvas, valueToX(this.valueFrom), paramInt); 
    } 
  }
  
  private void maybeDrawTicks(Canvas paramCanvas) {
    float[] arrayOfFloat = this.ticksCoordinates;
    if (arrayOfFloat != null && arrayOfFloat.length != 0) {
      arrayOfFloat = getActiveRange();
      int j = (int)Math.ceil((arrayOfFloat[0] * (this.ticksCoordinates.length / 2.0F - 1.0F)));
      int i = (int)Math.floor((arrayOfFloat[1] * (this.ticksCoordinates.length / 2.0F - 1.0F)));
      if (j > 0)
        drawTicks(0, j * 2, paramCanvas, this.inactiveTicksPaint); 
      if (j <= i)
        drawTicks(j * 2, (i + 1) * 2, paramCanvas, this.activeTicksPaint); 
      i = (i + 1) * 2;
      arrayOfFloat = this.ticksCoordinates;
      if (i < arrayOfFloat.length)
        drawTicks(i, arrayOfFloat.length, paramCanvas, this.inactiveTicksPaint); 
    } 
  }
  
  private boolean maybeIncreaseTrackSidePadding() {
    int j = Math.max(this.thumbWidth / 2 - this.defaultThumbRadius, 0);
    int m = Math.max((this.trackThickness - this.defaultTrackThickness) / 2, 0);
    int k = Math.max(this.tickActiveRadius - this.defaultTickActiveRadius, 0);
    int i = Math.max(this.tickInactiveRadius - this.defaultTickInactiveRadius, 0);
    i = this.minTrackSidePadding + Math.max(Math.max(j, m), Math.max(k, i));
    if (this.trackSidePadding == i)
      return false; 
    this.trackSidePadding = i;
    if (isLaidOut()) {
      if (isVertical()) {
        i = getHeight();
      } else {
        i = getWidth();
      } 
      updateTrackWidth(i);
    } 
    return true;
  }
  
  private boolean maybeIncreaseWidgetThickness() {
    int j;
    if (isVertical()) {
      j = getPaddingLeft();
      i = getPaddingRight();
    } else {
      j = getPaddingTop();
      i = getPaddingBottom();
    } 
    j += i;
    int i = this.trackThickness;
    int k = this.thumbHeight;
    i = Math.max(this.minWidgetThickness, Math.max(i + j, k + j));
    if (i == this.widgetThickness)
      return false; 
    this.widgetThickness = i;
    return true;
  }
  
  private boolean moveFocus(int paramInt) {
    int i = this.focusedThumbIdx;
    paramInt = (int)MathUtils.clamp(i + paramInt, 0L, (this.values.size() - 1));
    this.focusedThumbIdx = paramInt;
    if (paramInt == i)
      return false; 
    if (this.activeThumbIdx != -1)
      this.activeThumbIdx = paramInt; 
    updateHaloHotspot();
    postInvalidate();
    return true;
  }
  
  private boolean moveFocusInAbsoluteDirection(int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual isRtl : ()Z
    //   4: ifne -> 16
    //   7: iload_1
    //   8: istore_2
    //   9: aload_0
    //   10: invokevirtual isVertical : ()Z
    //   13: ifeq -> 33
    //   16: iload_1
    //   17: ldc_w -2147483648
    //   20: if_icmpne -> 30
    //   23: ldc_w 2147483647
    //   26: istore_2
    //   27: goto -> 33
    //   30: iload_1
    //   31: ineg
    //   32: istore_2
    //   33: aload_0
    //   34: iload_2
    //   35: invokespecial moveFocus : (I)Z
    //   38: ireturn
  }
  
  private float normalizeValue(float paramFloat) {
    float f = this.valueFrom;
    paramFloat = (paramFloat - f) / (this.valueTo - f);
    return (isRtl() || isVertical()) ? (1.0F - paramFloat) : paramFloat;
  }
  
  private Boolean onKeyDownNoActiveThumb(int paramInt, KeyEvent paramKeyEvent) {
    if (paramInt != 61) {
      if (paramInt != 66)
        if (paramInt != 81) {
          if (paramInt != 69) {
            if (paramInt != 70) {
              switch (paramInt) {
                default:
                  return null;
                case 22:
                  moveFocusInAbsoluteDirection(1);
                  return Boolean.valueOf(true);
                case 21:
                  moveFocusInAbsoluteDirection(-1);
                  return Boolean.valueOf(true);
                case 23:
                  break;
              } 
            } else {
              moveFocus(1);
              return Boolean.valueOf(true);
            } 
          } else {
            moveFocus(-1);
            return Boolean.valueOf(true);
          } 
        } else {
          moveFocus(1);
          return Boolean.valueOf(true);
        }  
      this.activeThumbIdx = this.focusedThumbIdx;
      postInvalidate();
      return Boolean.valueOf(true);
    } 
    return paramKeyEvent.hasNoModifiers() ? Boolean.valueOf(moveFocus(1)) : (paramKeyEvent.isShiftPressed() ? Boolean.valueOf(moveFocus(-1)) : Boolean.valueOf(false));
  }
  
  private void onStartTrackingTouch() {
    Iterator<T> iterator = this.touchListeners.iterator();
    while (iterator.hasNext())
      ((BaseOnSliderTouchListener<BaseSlider>)iterator.next()).onStartTrackingTouch(this); 
  }
  
  private void onStopTrackingTouch() {
    Iterator<T> iterator = this.touchListeners.iterator();
    while (iterator.hasNext())
      ((BaseOnSliderTouchListener<BaseSlider>)iterator.next()).onStopTrackingTouch(this); 
  }
  
  private void positionLabel(TooltipDrawable paramTooltipDrawable, float paramFloat) {
    calculateLabelBounds(paramTooltipDrawable, paramFloat);
    if (isVertical()) {
      RectF rectF = new RectF(this.labelRect);
      this.rotationMatrix.mapRect(rectF);
      rectF.round(this.labelRect);
    } 
    DescendantOffsetUtils.offsetDescendantRect(ViewUtils.getContentView(this), this, this.labelRect);
    paramTooltipDrawable.setBounds(this.labelRect);
  }
  
  private void processAttributes(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(paramContext, paramAttributeSet, R.styleable.Slider, paramInt, DEF_STYLE_RES, new int[0]);
    setOrientation(typedArray.getInt(R.styleable.Slider_android_orientation, 0));
    this.labelStyle = typedArray.getResourceId(R.styleable.Slider_labelStyle, R.style.Widget_MaterialComponents_Tooltip);
    this.valueFrom = typedArray.getFloat(R.styleable.Slider_android_valueFrom, 0.0F);
    this.valueTo = typedArray.getFloat(R.styleable.Slider_android_valueTo, 1.0F);
    setValues(new Float[] { Float.valueOf(this.valueFrom) });
    setCentered(typedArray.getBoolean(R.styleable.Slider_centered, false));
    this.stepSize = typedArray.getFloat(R.styleable.Slider_android_stepSize, 0.0F);
    float f = MaterialAttributes.resolveMinimumAccessibleTouchTarget(paramContext);
    this.minTouchTargetSize = (int)Math.ceil(typedArray.getDimension(R.styleable.Slider_minTouchTargetSize, f));
    boolean bool = typedArray.hasValue(R.styleable.Slider_trackColor);
    if (bool) {
      paramInt = R.styleable.Slider_trackColor;
    } else {
      paramInt = R.styleable.Slider_trackColorInactive;
    } 
    if (bool) {
      i = R.styleable.Slider_trackColor;
    } else {
      i = R.styleable.Slider_trackColorActive;
    } 
    ColorStateList colorStateList = MaterialResources.getColorStateList(paramContext, typedArray, paramInt);
    if (colorStateList == null)
      colorStateList = AppCompatResources.getColorStateList(paramContext, R.color.material_slider_inactive_track_color); 
    setTrackInactiveTintList(colorStateList);
    colorStateList = MaterialResources.getColorStateList(paramContext, typedArray, i);
    if (colorStateList == null)
      colorStateList = AppCompatResources.getColorStateList(paramContext, R.color.material_slider_active_track_color); 
    setTrackActiveTintList(colorStateList);
    colorStateList = MaterialResources.getColorStateList(paramContext, typedArray, R.styleable.Slider_thumbColor);
    this.defaultThumbDrawable.setFillColor(colorStateList);
    if (typedArray.hasValue(R.styleable.Slider_thumbStrokeColor))
      setThumbStrokeColor(MaterialResources.getColorStateList(paramContext, typedArray, R.styleable.Slider_thumbStrokeColor)); 
    setThumbStrokeWidth(typedArray.getDimension(R.styleable.Slider_thumbStrokeWidth, 0.0F));
    colorStateList = MaterialResources.getColorStateList(paramContext, typedArray, R.styleable.Slider_haloColor);
    if (colorStateList == null)
      colorStateList = AppCompatResources.getColorStateList(paramContext, R.color.material_slider_halo_color); 
    setHaloTintList(colorStateList);
    if (typedArray.hasValue(R.styleable.Slider_tickVisibilityMode)) {
      paramInt = typedArray.getInt(R.styleable.Slider_tickVisibilityMode, -1);
    } else {
      paramInt = convertToTickVisibilityMode(typedArray.getBoolean(R.styleable.Slider_tickVisible, true));
    } 
    this.tickVisibilityMode = paramInt;
    bool = typedArray.hasValue(R.styleable.Slider_tickColor);
    if (bool) {
      paramInt = R.styleable.Slider_tickColor;
    } else {
      paramInt = R.styleable.Slider_tickColorInactive;
    } 
    if (bool) {
      i = R.styleable.Slider_tickColor;
    } else {
      i = R.styleable.Slider_tickColorActive;
    } 
    colorStateList = MaterialResources.getColorStateList(paramContext, typedArray, paramInt);
    if (colorStateList == null)
      colorStateList = AppCompatResources.getColorStateList(paramContext, R.color.material_slider_inactive_tick_marks_color); 
    setTickInactiveTintList(colorStateList);
    colorStateList = MaterialResources.getColorStateList(paramContext, typedArray, i);
    if (colorStateList == null)
      colorStateList = AppCompatResources.getColorStateList(paramContext, R.color.material_slider_active_tick_marks_color); 
    setTickActiveTintList(colorStateList);
    setThumbTrackGapSize(typedArray.getDimensionPixelSize(R.styleable.Slider_thumbTrackGapSize, 0));
    setTrackStopIndicatorSize(typedArray.getDimensionPixelSize(R.styleable.Slider_trackStopIndicatorSize, 0));
    setTrackCornerSize(typedArray.getDimensionPixelSize(R.styleable.Slider_trackCornerSize, -1));
    setTrackInsideCornerSize(typedArray.getDimensionPixelSize(R.styleable.Slider_trackInsideCornerSize, 0));
    setTrackIconActiveStart(MaterialResources.getDrawable(paramContext, typedArray, R.styleable.Slider_trackIconActiveStart));
    setTrackIconActiveEnd(MaterialResources.getDrawable(paramContext, typedArray, R.styleable.Slider_trackIconActiveEnd));
    setTrackIconActiveColor(MaterialResources.getColorStateList(paramContext, typedArray, R.styleable.Slider_trackIconActiveColor));
    setTrackIconInactiveStart(MaterialResources.getDrawable(paramContext, typedArray, R.styleable.Slider_trackIconInactiveStart));
    setTrackIconInactiveEnd(MaterialResources.getDrawable(paramContext, typedArray, R.styleable.Slider_trackIconInactiveEnd));
    setTrackIconInactiveColor(MaterialResources.getColorStateList(paramContext, typedArray, R.styleable.Slider_trackIconInactiveColor));
    setTrackIconSize(typedArray.getDimensionPixelSize(R.styleable.Slider_trackIconSize, 0));
    int i = typedArray.getDimensionPixelSize(R.styleable.Slider_thumbRadius, 0);
    paramInt = R.styleable.Slider_thumbWidth;
    i *= 2;
    paramInt = typedArray.getDimensionPixelSize(paramInt, i);
    i = typedArray.getDimensionPixelSize(R.styleable.Slider_thumbHeight, i);
    setThumbWidth(paramInt);
    setThumbHeight(i);
    setHaloRadius(typedArray.getDimensionPixelSize(R.styleable.Slider_haloRadius, 0));
    setThumbElevation(typedArray.getDimension(R.styleable.Slider_thumbElevation, 0.0F));
    setTrackHeight(typedArray.getDimensionPixelSize(R.styleable.Slider_trackHeight, 0));
    setTickActiveRadius(typedArray.getDimensionPixelSize(R.styleable.Slider_tickRadiusActive, this.trackStopIndicatorSize / 2));
    setTickInactiveRadius(typedArray.getDimensionPixelSize(R.styleable.Slider_tickRadiusInactive, this.trackStopIndicatorSize / 2));
    setLabelBehavior(typedArray.getInt(R.styleable.Slider_labelBehavior, 0));
    if (!typedArray.getBoolean(R.styleable.Slider_android_enabled, true))
      setEnabled(false); 
    typedArray.recycle();
  }
  
  private void scheduleAccessibilityEventSender(int paramInt) {
    AccessibilityEventSender accessibilityEventSender = this.accessibilityEventSender;
    if (accessibilityEventSender == null) {
      this.accessibilityEventSender = new AccessibilityEventSender();
    } else {
      removeCallbacks(accessibilityEventSender);
    } 
    this.accessibilityEventSender.setVirtualViewId(paramInt);
    postDelayed(this.accessibilityEventSender, 200L);
  }
  
  private void setValueForLabel(TooltipDrawable paramTooltipDrawable, float paramFloat) {
    paramTooltipDrawable.setText(formatValue(paramFloat));
    positionLabel(paramTooltipDrawable, paramFloat);
    ViewOverlay viewOverlay = getContentViewOverlay();
    if (viewOverlay == null)
      return; 
    viewOverlay.add((Drawable)paramTooltipDrawable);
  }
  
  private void setValuesInternal(ArrayList<Float> paramArrayList) {
    if (!paramArrayList.isEmpty()) {
      Collections.sort(paramArrayList);
      if (this.values.size() == paramArrayList.size() && this.values.equals(paramArrayList))
        return; 
      this.values = paramArrayList;
      this.dirtyConfig = true;
      this.focusedThumbIdx = 0;
      updateHaloHotspot();
      createLabelPool();
      dispatchOnChangedProgrammatically();
      postInvalidate();
      return;
    } 
    throw new IllegalArgumentException("At least one value must be set");
  }
  
  private boolean shouldAlwaysShowLabel() {
    boolean bool;
    if (this.labelBehavior == 3) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean shouldDrawCompatHalo() {
    return (this.forceDrawCompatHalo || !(getBackground() instanceof RippleDrawable));
  }
  
  private boolean snapActiveThumbToValue(float paramFloat) {
    return snapThumbToValue(this.activeThumbIdx, paramFloat);
  }
  
  private double snapPosition(float paramFloat) {
    float f = this.stepSize;
    if (f > 0.0F) {
      int i = (int)((this.valueTo - this.valueFrom) / f);
      return Math.round(paramFloat * i) / i;
    } 
    return paramFloat;
  }
  
  private boolean snapThumbToValue(int paramInt, float paramFloat) {
    this.focusedThumbIdx = paramInt;
    if (Math.abs(paramFloat - ((Float)this.values.get(paramInt)).floatValue()) < 1.0E-4D)
      return false; 
    paramFloat = getClampedValue(paramInt, paramFloat);
    this.values.set(paramInt, Float.valueOf(paramFloat));
    dispatchOnChangedFromUser(paramInt);
    return true;
  }
  
  private boolean snapTouchPosition() {
    return snapActiveThumbToValue(getValueOfTouchPosition());
  }
  
  private void updateHaloHotspot() {
    if (!shouldDrawCompatHalo() && getMeasuredWidth() > 0) {
      Drawable drawable = getBackground();
      if (drawable instanceof RippleDrawable) {
        float f4 = normalizeValue(((Float)this.values.get(this.focusedThumbIdx)).floatValue()) * this.trackWidth + this.trackSidePadding;
        int j = calculateTrackCenter();
        int i = this.haloRadius;
        float f3 = i;
        float f2 = (j - i);
        float f5 = i;
        float f1 = (j + i);
        float[] arrayOfFloat = new float[4];
        arrayOfFloat[0] = f4 - f3;
        arrayOfFloat[1] = f2;
        arrayOfFloat[2] = f4 + f5;
        arrayOfFloat[3] = f1;
        if (isVertical())
          this.rotationMatrix.mapPoints(arrayOfFloat); 
        drawable.setHotspotBounds((int)arrayOfFloat[0], (int)arrayOfFloat[1], (int)arrayOfFloat[2], (int)arrayOfFloat[3]);
      } 
    } 
  }
  
  private void updateLabelPivots() {
    float f1;
    boolean bool1 = isVertical();
    boolean bool2 = isRtl();
    float f2 = 0.5F;
    if (bool1 && bool2) {
      f1 = 0.5F;
      f2 = -0.2F;
    } else {
      f1 = 1.2F;
      if (bool1) {
        f2 = 1.2F;
        f1 = 0.5F;
      } 
    } 
    Iterator<TooltipDrawable> iterator = this.labels.iterator();
    while (iterator.hasNext())
      ((TooltipDrawable)iterator.next()).setPivots(f2, f1); 
  }
  
  private void updateLabels() {
    updateLabelPivots();
    int i = this.labelBehavior;
    if (i != 0 && i != 1) {
      if (i != 2) {
        if (i == 3) {
          if (isEnabled() && isSliderVisibleOnScreen()) {
            ensureLabelsAdded();
          } else {
            ensureLabelsRemoved();
          } 
        } else {
          throw new IllegalArgumentException("Unexpected labelBehavior: " + this.labelBehavior);
        } 
      } else {
        ensureLabelsRemoved();
      } 
    } else if (this.activeThumbIdx != -1 && isEnabled()) {
      ensureLabelsAdded();
    } else {
      ensureLabelsRemoved();
    } 
  }
  
  private void updateRotationMatrix() {
    float f = calculateTrackCenter();
    this.rotationMatrix.reset();
    this.rotationMatrix.setRotate(90.0F, f, f);
  }
  
  private void updateThumbWidthWhenPressed() {
    if (hasGapBetweenThumbAndTrack()) {
      int i = this.thumbWidth;
      this.defaultThumbWidth = i;
      this.defaultThumbTrackGapSize = this.thumbTrackGapSize;
      int j = Math.round(i * 0.5F);
      i = this.thumbWidth;
      setThumbWidth(j);
      setThumbTrackGapSize(this.thumbTrackGapSize - (i - j) / 2);
    } 
  }
  
  private void updateTicksCoordinates() {
    validateConfigurationIfDirty();
    float f = this.stepSize;
    int i = 0;
    if (f <= 0.0F) {
      updateTicksCoordinates(0);
      return;
    } 
    int j = this.tickVisibilityMode;
    if (j != 0) {
      if (j != 1) {
        if (j != 2)
          throw new IllegalStateException("Unexpected tickVisibilityMode: " + this.tickVisibilityMode); 
      } else {
        j = getDesiredTickCount();
        if (j <= getMaxTickCount())
          i = j; 
      } 
    } else {
      i = Math.min(getDesiredTickCount(), getMaxTickCount());
    } 
    updateTicksCoordinates(i);
  }
  
  private void updateTicksCoordinates(int paramInt) {
    if (paramInt == 0) {
      this.ticksCoordinates = null;
      return;
    } 
    float[] arrayOfFloat = this.ticksCoordinates;
    if (arrayOfFloat == null || arrayOfFloat.length != paramInt * 2)
      this.ticksCoordinates = new float[paramInt * 2]; 
    float f1 = this.trackWidth / (paramInt - 1);
    float f2 = calculateTrackCenter();
    for (byte b = 0; b < paramInt * 2; b += 2) {
      arrayOfFloat = this.ticksCoordinates;
      arrayOfFloat[b] = this.trackSidePadding + b / 2.0F * f1;
      arrayOfFloat[b + 1] = f2;
    } 
    if (isVertical())
      this.rotationMatrix.mapPoints(this.ticksCoordinates); 
  }
  
  private void updateTrack(Canvas paramCanvas, Paint paramPaint, RectF paramRectF, float paramFloat, FullCornerDirection paramFullCornerDirection) {
    if (paramRectF.isEmpty())
      return; 
    float f1 = calculateStartTrackCornerSize(paramFloat);
    float f2 = calculateEndTrackCornerSize(paramFloat);
    int i = paramFullCornerDirection.ordinal();
    if (i != 1) {
      if (i != 2) {
        if (i != 3) {
          paramFloat = f1;
          f1 = f2;
        } else {
          i = this.trackInsideCornerSize;
          paramFloat = i;
          f1 = i;
        } 
      } else {
        paramFloat = this.trackInsideCornerSize;
        f1 = f2;
      } 
    } else {
      i = this.trackInsideCornerSize;
      paramFloat = f1;
      f1 = i;
    } 
    paramPaint.setStyle(Paint.Style.FILL);
    paramPaint.setStrokeCap(Paint.Cap.BUTT);
    if (hasGapBetweenThumbAndTrack())
      paramPaint.setAntiAlias(true); 
    RectF rectF = new RectF(paramRectF);
    if (isVertical())
      this.rotationMatrix.mapRect(rectF); 
    this.trackPath.reset();
    if (paramRectF.width() >= paramFloat + f1) {
      this.trackPath.addRoundRect(rectF, getCornerRadii(paramFloat, f1), Path.Direction.CW);
      paramCanvas.drawPath(this.trackPath, paramPaint);
    } else {
      f2 = Math.min(paramFloat, f1);
      paramFloat = Math.max(paramFloat, f1);
      paramCanvas.save();
      this.trackPath.addRoundRect(rectF, f2, f2, Path.Direction.CW);
      paramCanvas.clipPath(this.trackPath);
      i = paramFullCornerDirection.ordinal();
      if (i != 1) {
        if (i != 2) {
          this.cornerRect.set(paramRectF.centerX() - paramFloat, paramRectF.top, paramRectF.centerX() + paramFloat, paramRectF.bottom);
        } else {
          this.cornerRect.set(paramRectF.right - 2.0F * paramFloat, paramRectF.top, paramRectF.right, paramRectF.bottom);
        } 
      } else {
        this.cornerRect.set(paramRectF.left, paramRectF.top, paramRectF.left + 2.0F * paramFloat, paramRectF.bottom);
      } 
      if (isVertical())
        this.rotationMatrix.mapRect(this.cornerRect); 
      paramCanvas.drawRoundRect(this.cornerRect, paramFloat, paramFloat, paramPaint);
      paramCanvas.restore();
    } 
  }
  
  private void updateTrackIconActiveEnd() {
    Drawable drawable = this.trackIconActiveEnd;
    if (drawable != null) {
      if (!this.trackIconActiveEndMutated && this.trackIconActiveColor != null) {
        this.trackIconActiveEnd = DrawableCompat.wrap(drawable).mutate();
        this.trackIconActiveEndMutated = true;
      } 
      if (this.trackIconActiveEndMutated)
        this.trackIconActiveEnd.setTintList(this.trackIconActiveColor); 
    } 
  }
  
  private void updateTrackIconActiveStart() {
    Drawable drawable = this.trackIconActiveStart;
    if (drawable != null) {
      if (!this.trackIconActiveStartMutated && this.trackIconActiveColor != null) {
        this.trackIconActiveStart = DrawableCompat.wrap(drawable).mutate();
        this.trackIconActiveStartMutated = true;
      } 
      if (this.trackIconActiveStartMutated)
        this.trackIconActiveStart.setTintList(this.trackIconActiveColor); 
    } 
  }
  
  private void updateTrackIconInactiveEnd() {
    Drawable drawable = this.trackIconInactiveEnd;
    if (drawable != null) {
      if (!this.trackIconInactiveEndMutated && this.trackIconInactiveColor != null) {
        this.trackIconInactiveEnd = DrawableCompat.wrap(drawable).mutate();
        this.trackIconInactiveEndMutated = true;
      } 
      if (this.trackIconInactiveEndMutated)
        this.trackIconInactiveEnd.setTintList(this.trackIconInactiveColor); 
    } 
  }
  
  private void updateTrackIconInactiveStart() {
    Drawable drawable = this.trackIconInactiveStart;
    if (drawable != null) {
      if (!this.trackIconInactiveStartMutated && this.trackIconInactiveColor != null) {
        this.trackIconInactiveStart = DrawableCompat.wrap(drawable).mutate();
        this.trackIconInactiveStartMutated = true;
      } 
      if (this.trackIconInactiveStartMutated)
        this.trackIconInactiveStart.setTintList(this.trackIconInactiveColor); 
    } 
  }
  
  private void updateTrackWidth(int paramInt) {
    this.trackWidth = Math.max(paramInt - this.trackSidePadding * 2, 0);
    updateTicksCoordinates();
  }
  
  private void updateWidgetLayout(boolean paramBoolean) {
    boolean bool2 = maybeIncreaseWidgetThickness();
    boolean bool1 = maybeIncreaseTrackSidePadding();
    if (isVertical())
      updateRotationMatrix(); 
    if (bool2 || paramBoolean) {
      requestLayout();
      return;
    } 
    if (bool1)
      postInvalidate(); 
  }
  
  private void validateConfigurationIfDirty() {
    if (this.dirtyConfig) {
      validateValues();
      validateStepSize();
      validateMinSeparation();
      warnAboutFloatingPointError();
      this.dirtyConfig = false;
    } 
  }
  
  private void validateMinSeparation() {
    float f = getMinSeparation();
    if (f >= 0.0F) {
      float f1 = this.stepSize;
      if (f1 > 0.0F && f > 0.0F)
        if (this.separationUnit == 1) {
          if (f < f1 || !isMultipleOfStepSize(f))
            throw new IllegalStateException(String.format("minSeparation(%s) must be greater or equal and a multiple of stepSize(%s) when using stepSize(%s)", new Object[] { Float.valueOf(f), Float.valueOf(this.stepSize), Float.valueOf(this.stepSize) })); 
        } else {
          throw new IllegalStateException(String.format("minSeparation(%s) cannot be set as a dimension when using stepSize(%s)", new Object[] { Float.valueOf(f), Float.valueOf(this.stepSize) }));
        }  
      return;
    } 
    throw new IllegalStateException(String.format("minSeparation(%s) must be greater or equal to 0", new Object[] { Float.valueOf(f) }));
  }
  
  private void validateStepSize() {
    if (this.stepSize <= 0.0F || valueLandsOnTick(this.valueTo))
      return; 
    throw new IllegalStateException(String.format("The stepSize(%s) must be 0, or a factor of the valueFrom(%s)-valueTo(%s) range", new Object[] { Float.valueOf(this.stepSize), Float.valueOf(this.valueFrom), Float.valueOf(this.valueTo) }));
  }
  
  private void validateValues() {
    if (this.valueFrom < this.valueTo) {
      for (Float float_ : this.values) {
        if (float_.floatValue() >= this.valueFrom && float_.floatValue() <= this.valueTo) {
          if (this.stepSize <= 0.0F || valueLandsOnTick(float_.floatValue()))
            continue; 
          throw new IllegalStateException(String.format("Value(%s) must be equal to valueFrom(%s) plus a multiple of stepSize(%s) when using stepSize(%s)", new Object[] { float_, Float.valueOf(this.valueFrom), Float.valueOf(this.stepSize), Float.valueOf(this.stepSize) }));
        } 
        throw new IllegalStateException(String.format("Slider value(%s) must be greater or equal to valueFrom(%s), and lower or equal to valueTo(%s)", new Object[] { float_, Float.valueOf(this.valueFrom), Float.valueOf(this.valueTo) }));
      } 
      return;
    } 
    throw new IllegalStateException(String.format("valueFrom(%s) must be smaller than valueTo(%s)", new Object[] { Float.valueOf(this.valueFrom), Float.valueOf(this.valueTo) }));
  }
  
  private boolean valueLandsOnTick(float paramFloat) {
    return isMultipleOfStepSize((new BigDecimal(Float.toString(paramFloat))).subtract(new BigDecimal(Float.toString(this.valueFrom)), MathContext.DECIMAL64).doubleValue());
  }
  
  private float valueToX(float paramFloat) {
    return normalizeValue(paramFloat) * this.trackWidth + this.trackSidePadding;
  }
  
  private void warnAboutFloatingPointError() {
    float f = this.stepSize;
    if (f == 0.0F)
      return; 
    if ((int)f != f)
      Log.w(TAG, String.format("Floating point value used for %s(%s). Using floats can have rounding errors which may result in incorrect values. Instead, consider using integers with a custom LabelFormatter to display the value correctly.", new Object[] { "stepSize", Float.valueOf(f) })); 
    f = this.valueFrom;
    if ((int)f != f)
      Log.w(TAG, String.format("Floating point value used for %s(%s). Using floats can have rounding errors which may result in incorrect values. Instead, consider using integers with a custom LabelFormatter to display the value correctly.", new Object[] { "valueFrom", Float.valueOf(f) })); 
    f = this.valueTo;
    if ((int)f != f)
      Log.w(TAG, String.format("Floating point value used for %s(%s). Using floats can have rounding errors which may result in incorrect values. Instead, consider using integers with a custom LabelFormatter to display the value correctly.", new Object[] { "valueTo", Float.valueOf(f) })); 
  }
  
  public void addOnChangeListener(L paramL) {
    this.changeListeners.add(paramL);
  }
  
  public void addOnSliderTouchListener(T paramT) {
    this.touchListeners.add(paramT);
  }
  
  public void clearOnChangeListeners() {
    this.changeListeners.clear();
  }
  
  public void clearOnSliderTouchListeners() {
    this.touchListeners.clear();
  }
  
  public boolean dispatchHoverEvent(MotionEvent paramMotionEvent) {
    return (this.accessibilityHelper.dispatchHoverEvent(paramMotionEvent) || super.dispatchHoverEvent(paramMotionEvent));
  }
  
  public boolean dispatchKeyEvent(KeyEvent paramKeyEvent) {
    return super.dispatchKeyEvent(paramKeyEvent);
  }
  
  protected void drawableStateChanged() {
    super.drawableStateChanged();
    this.inactiveTrackPaint.setColor(getColorForState(this.trackColorInactive));
    this.activeTrackPaint.setColor(getColorForState(this.trackColorActive));
    this.inactiveTicksPaint.setColor(getColorForState(this.tickColorInactive));
    this.activeTicksPaint.setColor(getColorForState(this.tickColorActive));
    this.stopIndicatorPaint.setColor(getColorForState(this.tickColorInactive));
    for (TooltipDrawable tooltipDrawable : this.labels) {
      if (tooltipDrawable.isStateful())
        tooltipDrawable.setState(getDrawableState()); 
    } 
    if (this.defaultThumbDrawable.isStateful())
      this.defaultThumbDrawable.setState(getDrawableState()); 
    this.haloPaint.setColor(getColorForState(this.haloColor));
    this.haloPaint.setAlpha(63);
  }
  
  void forceDrawCompatHalo(boolean paramBoolean) {
    this.forceDrawCompatHalo = paramBoolean;
  }
  
  public CharSequence getAccessibilityClassName() {
    return SeekBar.class.getName();
  }
  
  final int getAccessibilityFocusedVirtualViewId() {
    return this.accessibilityHelper.getAccessibilityFocusedVirtualViewId();
  }
  
  public int getActiveThumbIndex() {
    return this.activeThumbIdx;
  }
  
  public int getFocusedThumbIndex() {
    return this.focusedThumbIdx;
  }
  
  public int getHaloRadius() {
    return this.haloRadius;
  }
  
  public ColorStateList getHaloTintList() {
    return this.haloColor;
  }
  
  public int getLabelBehavior() {
    return this.labelBehavior;
  }
  
  protected float getMinSeparation() {
    return 0.0F;
  }
  
  public float getStepSize() {
    return this.stepSize;
  }
  
  public float getThumbElevation() {
    return this.defaultThumbDrawable.getElevation();
  }
  
  public int getThumbHeight() {
    return this.thumbHeight;
  }
  
  public int getThumbRadius() {
    return this.thumbWidth / 2;
  }
  
  public ColorStateList getThumbStrokeColor() {
    return this.defaultThumbDrawable.getStrokeColor();
  }
  
  public float getThumbStrokeWidth() {
    return this.defaultThumbDrawable.getStrokeWidth();
  }
  
  public ColorStateList getThumbTintList() {
    return this.defaultThumbDrawable.getFillColor();
  }
  
  public int getThumbTrackGapSize() {
    return this.thumbTrackGapSize;
  }
  
  public int getThumbWidth() {
    return this.thumbWidth;
  }
  
  public int getTickActiveRadius() {
    return this.tickActiveRadius;
  }
  
  public ColorStateList getTickActiveTintList() {
    return this.tickColorActive;
  }
  
  public int getTickInactiveRadius() {
    return this.tickInactiveRadius;
  }
  
  public ColorStateList getTickInactiveTintList() {
    return this.tickColorInactive;
  }
  
  public ColorStateList getTickTintList() {
    if (this.tickColorInactive.equals(this.tickColorActive))
      return this.tickColorActive; 
    throw new IllegalStateException("The inactive and active ticks are different colors. Use the getTickColorInactive() and getTickColorActive() methods instead.");
  }
  
  public int getTickVisibilityMode() {
    return this.tickVisibilityMode;
  }
  
  public ColorStateList getTrackActiveTintList() {
    return this.trackColorActive;
  }
  
  public int getTrackCornerSize() {
    int j = this.trackCornerSize;
    int i = j;
    if (j == -1)
      i = this.trackThickness / 2; 
    return i;
  }
  
  public int getTrackHeight() {
    return this.trackThickness;
  }
  
  public ColorStateList getTrackIconActiveColor() {
    return this.trackIconActiveColor;
  }
  
  public Drawable getTrackIconActiveEnd() {
    return this.trackIconActiveEnd;
  }
  
  public Drawable getTrackIconActiveStart() {
    return this.trackIconActiveStart;
  }
  
  public ColorStateList getTrackIconInactiveColor() {
    return this.trackIconInactiveColor;
  }
  
  public Drawable getTrackIconInactiveEnd() {
    return this.trackIconInactiveEnd;
  }
  
  public Drawable getTrackIconInactiveStart() {
    return this.trackIconInactiveStart;
  }
  
  public int getTrackIconSize() {
    return this.trackIconSize;
  }
  
  public ColorStateList getTrackInactiveTintList() {
    return this.trackColorInactive;
  }
  
  public int getTrackInsideCornerSize() {
    return this.trackInsideCornerSize;
  }
  
  public int getTrackSidePadding() {
    return this.trackSidePadding;
  }
  
  public int getTrackStopIndicatorSize() {
    return this.trackStopIndicatorSize;
  }
  
  public ColorStateList getTrackTintList() {
    if (this.trackColorInactive.equals(this.trackColorActive))
      return this.trackColorActive; 
    throw new IllegalStateException("The inactive and active parts of the track are different colors. Use the getInactiveTrackColor() and getActiveTrackColor() methods instead.");
  }
  
  public int getTrackWidth() {
    return this.trackWidth;
  }
  
  public float getValueFrom() {
    return this.valueFrom;
  }
  
  public float getValueTo() {
    return this.valueTo;
  }
  
  List<Float> getValues() {
    return new ArrayList<>(this.values);
  }
  
  public boolean hasLabelFormatter() {
    boolean bool;
    if (this.formatter != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isCentered() {
    return this.centered;
  }
  
  final boolean isRtl() {
    int i = getLayoutDirection();
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  public boolean isTickVisible() {
    int i = this.tickVisibilityMode;
    boolean bool2 = true;
    boolean bool1 = bool2;
    if (i != 0) {
      if (i != 1) {
        if (i == 2)
          return false; 
        throw new IllegalStateException("Unexpected tickVisibilityMode: " + this.tickVisibilityMode);
      } 
      if (getDesiredTickCount() <= getMaxTickCount()) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
    } 
    return bool1;
  }
  
  public boolean isVertical() {
    int i = this.widgetOrientation;
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    this.thisAndAncestorsVisible = isShown();
    getViewTreeObserver().addOnScrollChangedListener(this.onScrollChangedListener);
    getViewTreeObserver().addOnGlobalLayoutListener(this.onGlobalLayoutListener);
    Iterator<TooltipDrawable> iterator = this.labels.iterator();
    while (iterator.hasNext())
      attachLabelToContentView(iterator.next()); 
  }
  
  protected void onDetachedFromWindow() {
    AccessibilityEventSender accessibilityEventSender = this.accessibilityEventSender;
    if (accessibilityEventSender != null)
      removeCallbacks(accessibilityEventSender); 
    this.labelsAreAnimatedIn = false;
    Iterator<TooltipDrawable> iterator = this.labels.iterator();
    while (iterator.hasNext())
      detachLabelFromContentView(iterator.next()); 
    getViewTreeObserver().removeOnScrollChangedListener(this.onScrollChangedListener);
    getViewTreeObserver().removeOnGlobalLayoutListener(this.onGlobalLayoutListener);
    super.onDetachedFromWindow();
  }
  
  protected void onDraw(Canvas paramCanvas) {
    if (this.dirtyConfig) {
      validateConfigurationIfDirty();
      updateTicksCoordinates();
    } 
    super.onDraw(paramCanvas);
    int i = calculateTrackCenter();
    drawInactiveTracks(paramCanvas, this.trackWidth, i);
    drawActiveTracks(paramCanvas, this.trackWidth, i);
    if (isRtl() || isVertical()) {
      drawTrackIcons(paramCanvas, this.activeTrackRect, this.inactiveTrackLeftRect);
    } else {
      drawTrackIcons(paramCanvas, this.activeTrackRect, this.inactiveTrackRightRect);
    } 
    maybeDrawTicks(paramCanvas);
    maybeDrawStopIndicator(paramCanvas, i);
    if ((this.thumbIsPressed || isFocused()) && isEnabled())
      maybeDrawCompatHalo(paramCanvas, this.trackWidth, i); 
    updateLabels();
    drawThumbs(paramCanvas, this.trackWidth, i);
  }
  
  protected void onFocusChanged(boolean paramBoolean, int paramInt, Rect paramRect) {
    super.onFocusChanged(paramBoolean, paramInt, paramRect);
    if (!paramBoolean) {
      this.activeThumbIdx = -1;
      this.accessibilityHelper.clearKeyboardFocusForVirtualView(this.focusedThumbIdx);
    } else {
      focusThumbOnFocusGained(paramInt);
      this.accessibilityHelper.requestKeyboardFocusForVirtualView(this.focusedThumbIdx);
    } 
  }
  
  public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo paramAccessibilityNodeInfo) {
    super.onInitializeAccessibilityNodeInfo(paramAccessibilityNodeInfo);
    paramAccessibilityNodeInfo.setVisibleToUser(false);
  }
  
  public boolean onKeyDown(int paramInt, KeyEvent paramKeyEvent) {
    if (!isEnabled())
      return super.onKeyDown(paramInt, paramKeyEvent); 
    if (this.values.size() == 1)
      this.activeThumbIdx = 0; 
    if (this.activeThumbIdx == -1) {
      boolean bool;
      Boolean bool1 = onKeyDownNoActiveThumb(paramInt, paramKeyEvent);
      if (bool1 != null) {
        bool = bool1.booleanValue();
      } else {
        bool = super.onKeyDown(paramInt, paramKeyEvent);
      } 
      return bool;
    } 
    this.isLongPress |= paramKeyEvent.isLongPress();
    Float float_ = calculateIncrementForKey(paramInt);
    if (float_ != null) {
      if (snapActiveThumbToValue(((Float)this.values.get(this.activeThumbIdx)).floatValue() + float_.floatValue())) {
        updateHaloHotspot();
        postInvalidate();
      } 
      return true;
    } 
    if (paramInt != 23)
      if (paramInt != 61) {
        if (paramInt != 66)
          return super.onKeyDown(paramInt, paramKeyEvent); 
      } else {
        return paramKeyEvent.hasNoModifiers() ? moveFocus(1) : (paramKeyEvent.isShiftPressed() ? moveFocus(-1) : false);
      }  
    this.activeThumbIdx = -1;
    postInvalidate();
    return true;
  }
  
  public boolean onKeyUp(int paramInt, KeyEvent paramKeyEvent) {
    this.isLongPress = false;
    return super.onKeyUp(paramInt, paramKeyEvent);
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    int j = this.labelBehavior;
    int i = 0;
    if (j == 1 || shouldAlwaysShowLabel())
      i = ((TooltipDrawable)this.labels.get(0)).getIntrinsicHeight(); 
    i = View.MeasureSpec.makeMeasureSpec(this.widgetThickness + i, 1073741824);
    if (isVertical()) {
      super.onMeasure(i, paramInt2);
    } else {
      super.onMeasure(paramInt1, i);
    } 
  }
  
  protected void onRestoreInstanceState(Parcelable paramParcelable) {
    SliderState sliderState = (SliderState)paramParcelable;
    super.onRestoreInstanceState(sliderState.getSuperState());
    this.valueFrom = sliderState.valueFrom;
    this.valueTo = sliderState.valueTo;
    setValuesInternal(sliderState.values);
    this.stepSize = sliderState.stepSize;
    if (sliderState.hasFocus)
      requestFocus(); 
  }
  
  protected Parcelable onSaveInstanceState() {
    SliderState sliderState = new SliderState(super.onSaveInstanceState());
    sliderState.valueFrom = this.valueFrom;
    sliderState.valueTo = this.valueTo;
    sliderState.values = new ArrayList<>(this.values);
    sliderState.stepSize = this.stepSize;
    sliderState.hasFocus = hasFocus();
    return (Parcelable)sliderState;
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    if (isVertical())
      paramInt1 = paramInt2; 
    updateTrackWidth(paramInt1);
    updateHaloHotspot();
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    float f1;
    float f2;
    if (!isEnabled())
      return false; 
    if (isVertical()) {
      f1 = paramMotionEvent.getY();
    } else {
      f1 = paramMotionEvent.getX();
    } 
    if (isVertical()) {
      f2 = paramMotionEvent.getX();
    } else {
      f2 = paramMotionEvent.getY();
    } 
    float f3 = (f1 - this.trackSidePadding) / this.trackWidth;
    this.touchPosition = f3;
    f3 = Math.max(0.0F, f3);
    this.touchPosition = f3;
    this.touchPosition = Math.min(1.0F, f3);
    int i = paramMotionEvent.getActionMasked();
    if (i != 0) {
      if (i != 1)
        if (i != 2) {
          if (i != 3) {
            setPressed(this.thumbIsPressed);
            this.lastEvent = MotionEvent.obtain(paramMotionEvent);
            return true;
          } 
        } else {
          if (!this.thumbIsPressed) {
            if (!isVertical() && isPotentialVerticalScroll(paramMotionEvent) && Math.abs(f1 - this.touchDownAxis1) < this.scaledTouchSlop)
              return false; 
            if (isVertical() && isPotentialHorizontalScroll(paramMotionEvent) && Math.abs(f2 - this.touchDownAxis2) < this.scaledTouchSlop * 0.8F)
              return false; 
            getParent().requestDisallowInterceptTouchEvent(true);
            if (!pickActiveThumb()) {
              setPressed(this.thumbIsPressed);
              this.lastEvent = MotionEvent.obtain(paramMotionEvent);
              return true;
            } 
            this.thumbIsPressed = true;
            updateThumbWidthWhenPressed();
            onStartTrackingTouch();
          } 
          snapTouchPosition();
          updateHaloHotspot();
          invalidate();
          setPressed(this.thumbIsPressed);
          this.lastEvent = MotionEvent.obtain(paramMotionEvent);
          return true;
        }  
      this.thumbIsPressed = false;
      MotionEvent motionEvent = this.lastEvent;
      if (motionEvent != null && motionEvent.getActionMasked() == 0 && Math.abs(this.lastEvent.getX() - paramMotionEvent.getX()) <= this.scaledTouchSlop && Math.abs(this.lastEvent.getY() - paramMotionEvent.getY()) <= this.scaledTouchSlop && pickActiveThumb())
        onStartTrackingTouch(); 
      if (this.activeThumbIdx != -1) {
        snapTouchPosition();
        updateHaloHotspot();
        if (hasGapBetweenThumbAndTrack()) {
          i = this.defaultThumbWidth;
          if (i != -1 && this.defaultThumbTrackGapSize != -1) {
            setThumbWidth(i);
            setThumbTrackGapSize(this.defaultThumbTrackGapSize);
          } 
        } 
        this.activeThumbIdx = -1;
        onStopTrackingTouch();
      } 
      invalidate();
    } else {
      this.touchDownAxis1 = f1;
      this.touchDownAxis2 = f2;
      if ((isVertical() || !isPotentialVerticalScroll(paramMotionEvent)) && (!isVertical() || !isPotentialHorizontalScroll(paramMotionEvent))) {
        getParent().requestDisallowInterceptTouchEvent(true);
        if (pickActiveThumb()) {
          requestFocus();
          this.thumbIsPressed = true;
          updateThumbWidthWhenPressed();
          onStartTrackingTouch();
          snapTouchPosition();
          updateHaloHotspot();
          invalidate();
        } 
      } 
    } 
    setPressed(this.thumbIsPressed);
    this.lastEvent = MotionEvent.obtain(paramMotionEvent);
    return true;
  }
  
  public void onVisibilityAggregated(boolean paramBoolean) {
    super.onVisibilityAggregated(paramBoolean);
    this.thisAndAncestorsVisible = paramBoolean;
  }
  
  protected void onVisibilityChanged(View paramView, int paramInt) {
    super.onVisibilityChanged(paramView, paramInt);
    if (paramInt != 0) {
      ViewOverlay viewOverlay = getContentViewOverlay();
      if (viewOverlay == null)
        return; 
      Iterator<TooltipDrawable> iterator = this.labels.iterator();
      while (iterator.hasNext())
        viewOverlay.remove((Drawable)iterator.next()); 
    } 
  }
  
  protected boolean pickActiveThumb() {
    Object object;
    int i = this.activeThumbIdx;
    boolean bool = true;
    if (i != -1)
      return true; 
    float f2 = getValueOfTouchPositionAbsolute();
    float f3 = valueToX(f2);
    this.activeThumbIdx = 0;
    float f1 = Math.abs(((Float)this.values.get(0)).floatValue() - f2);
    i = 1;
    while (i < this.values.size()) {
      boolean bool1;
      float f5 = Math.abs(((Float)this.values.get(i)).floatValue() - f2);
      float f6 = valueToX(((Float)this.values.get(i)).floatValue());
      if (Float.compare(f5, object) > 0)
        break; 
      if (isVertical() ? (f6 - f3 > 0.0F) : (f6 - f3 < 0.0F)) {
        bool1 = true;
      } else {
        bool1 = false;
      } 
      if (Float.compare(f5, object) < 0) {
        this.activeThumbIdx = i;
      } else {
        Object object1 = object;
        if (Float.compare(f5, object) == 0) {
          if (Math.abs(f6 - f3) < this.scaledTouchSlop) {
            this.activeThumbIdx = -1;
            return false;
          } 
          object1 = object;
          if (bool1) {
            this.activeThumbIdx = i;
          } else {
            continue;
          } 
        } else {
          continue;
        } 
      } 
      float f4 = f5;
      continue;
      i++;
      object = SYNTHETIC_LOCAL_VARIABLE_1;
    } 
    if (this.activeThumbIdx == -1)
      bool = false; 
    return bool;
  }
  
  public void removeOnChangeListener(L paramL) {
    this.changeListeners.remove(paramL);
  }
  
  public void removeOnSliderTouchListener(T paramT) {
    this.touchListeners.remove(paramT);
  }
  
  public void scheduleTooltipTimeout() {
    removeCallbacks(this.resetActiveThumbIndex);
    postDelayed(this.resetActiveThumbIndex, this.tooltipTimeoutMillis);
  }
  
  protected void setActiveThumbIndex(int paramInt) {
    this.activeThumbIdx = paramInt;
  }
  
  public void setCentered(boolean paramBoolean) {
    if (this.centered == paramBoolean)
      return; 
    this.centered = paramBoolean;
    if (paramBoolean) {
      setValues(new Float[] { Float.valueOf((this.valueFrom + this.valueTo) / 2.0F) });
    } else {
      setValues(new Float[] { Float.valueOf(this.valueFrom) });
    } 
    updateWidgetLayout(true);
  }
  
  void setCustomThumbDrawable(int paramInt) {
    setCustomThumbDrawable(getResources().getDrawable(paramInt));
  }
  
  void setCustomThumbDrawable(Drawable paramDrawable) {
    this.customThumbDrawable = initializeCustomThumbDrawable(paramDrawable);
    this.customThumbDrawablesForValues.clear();
    postInvalidate();
  }
  
  void setCustomThumbDrawablesForValues(int... paramVarArgs) {
    Drawable[] arrayOfDrawable = new Drawable[paramVarArgs.length];
    for (byte b = 0; b < paramVarArgs.length; b++)
      arrayOfDrawable[b] = getResources().getDrawable(paramVarArgs[b]); 
    setCustomThumbDrawablesForValues(arrayOfDrawable);
  }
  
  void setCustomThumbDrawablesForValues(Drawable... paramVarArgs) {
    this.customThumbDrawable = null;
    this.customThumbDrawablesForValues = new ArrayList<>();
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++) {
      Drawable drawable = paramVarArgs[b];
      this.customThumbDrawablesForValues.add(initializeCustomThumbDrawable(drawable));
    } 
    postInvalidate();
  }
  
  public void setEnabled(boolean paramBoolean) {
    byte b;
    super.setEnabled(paramBoolean);
    if (paramBoolean) {
      b = 0;
    } else {
      b = 2;
    } 
    setLayerType(b, null);
  }
  
  public void setFocusedThumbIndex(int paramInt) {
    if (paramInt >= 0 && paramInt < this.values.size()) {
      this.focusedThumbIdx = paramInt;
      this.accessibilityHelper.requestKeyboardFocusForVirtualView(paramInt);
      postInvalidate();
      return;
    } 
    throw new IllegalArgumentException("index out of range");
  }
  
  public void setHaloRadius(int paramInt) {
    if (paramInt == this.haloRadius)
      return; 
    this.haloRadius = paramInt;
    Drawable drawable = getBackground();
    if (!shouldDrawCompatHalo() && drawable instanceof RippleDrawable) {
      DrawableUtils.setRippleDrawableRadius((RippleDrawable)drawable, this.haloRadius);
      return;
    } 
    postInvalidate();
  }
  
  public void setHaloRadiusResource(int paramInt) {
    setHaloRadius(getResources().getDimensionPixelSize(paramInt));
  }
  
  public void setHaloTintList(ColorStateList paramColorStateList) {
    if (paramColorStateList.equals(this.haloColor))
      return; 
    this.haloColor = paramColorStateList;
    Drawable drawable = getBackground();
    if (!shouldDrawCompatHalo() && drawable instanceof RippleDrawable) {
      ((RippleDrawable)drawable).setColor(paramColorStateList);
      return;
    } 
    this.haloPaint.setColor(getColorForState(paramColorStateList));
    this.haloPaint.setAlpha(63);
    invalidate();
  }
  
  public void setLabelBehavior(int paramInt) {
    if (this.labelBehavior != paramInt) {
      this.labelBehavior = paramInt;
      updateWidgetLayout(true);
    } 
  }
  
  public void setLabelFormatter(LabelFormatter paramLabelFormatter) {
    this.formatter = paramLabelFormatter;
  }
  
  public void setOrientation(int paramInt) {
    if (this.widgetOrientation == paramInt)
      return; 
    this.widgetOrientation = paramInt;
    updateWidgetLayout(true);
  }
  
  protected void setSeparationUnit(int paramInt) {
    this.separationUnit = paramInt;
    this.dirtyConfig = true;
    postInvalidate();
  }
  
  public void setStepSize(float paramFloat) {
    if (paramFloat >= 0.0F) {
      if (this.stepSize != paramFloat) {
        this.stepSize = paramFloat;
        this.dirtyConfig = true;
        postInvalidate();
      } 
      return;
    } 
    throw new IllegalArgumentException(String.format("The stepSize(%s) must be 0, or a factor of the valueFrom(%s)-valueTo(%s) range", new Object[] { Float.valueOf(paramFloat), Float.valueOf(this.valueFrom), Float.valueOf(this.valueTo) }));
  }
  
  public void setThumbElevation(float paramFloat) {
    this.defaultThumbDrawable.setElevation(paramFloat);
  }
  
  public void setThumbElevationResource(int paramInt) {
    setThumbElevation(getResources().getDimension(paramInt));
  }
  
  public void setThumbHeight(int paramInt) {
    if (paramInt == this.thumbHeight)
      return; 
    this.thumbHeight = paramInt;
    this.defaultThumbDrawable.setBounds(0, 0, this.thumbWidth, paramInt);
    Drawable drawable = this.customThumbDrawable;
    if (drawable != null)
      adjustCustomThumbDrawableBounds(drawable); 
    Iterator<Drawable> iterator = this.customThumbDrawablesForValues.iterator();
    while (iterator.hasNext())
      adjustCustomThumbDrawableBounds(iterator.next()); 
    updateWidgetLayout(false);
  }
  
  public void setThumbHeightResource(int paramInt) {
    setThumbHeight(getResources().getDimensionPixelSize(paramInt));
  }
  
  public void setThumbRadius(int paramInt) {
    paramInt *= 2;
    setThumbWidth(paramInt);
    setThumbHeight(paramInt);
  }
  
  public void setThumbRadiusResource(int paramInt) {
    setThumbRadius(getResources().getDimensionPixelSize(paramInt));
  }
  
  public void setThumbStrokeColor(ColorStateList paramColorStateList) {
    this.defaultThumbDrawable.setStrokeColor(paramColorStateList);
    postInvalidate();
  }
  
  public void setThumbStrokeColorResource(int paramInt) {
    if (paramInt != 0)
      setThumbStrokeColor(AppCompatResources.getColorStateList(getContext(), paramInt)); 
  }
  
  public void setThumbStrokeWidth(float paramFloat) {
    this.defaultThumbDrawable.setStrokeWidth(paramFloat);
    postInvalidate();
  }
  
  public void setThumbStrokeWidthResource(int paramInt) {
    if (paramInt != 0)
      setThumbStrokeWidth(getResources().getDimension(paramInt)); 
  }
  
  public void setThumbTintList(ColorStateList paramColorStateList) {
    if (paramColorStateList.equals(this.defaultThumbDrawable.getFillColor()))
      return; 
    this.defaultThumbDrawable.setFillColor(paramColorStateList);
    invalidate();
  }
  
  public void setThumbTrackGapSize(int paramInt) {
    if (this.thumbTrackGapSize == paramInt)
      return; 
    this.thumbTrackGapSize = paramInt;
    invalidate();
  }
  
  public void setThumbWidth(int paramInt) {
    if (paramInt == this.thumbWidth)
      return; 
    this.thumbWidth = paramInt;
    this.defaultThumbDrawable.setShapeAppearanceModel(ShapeAppearanceModel.builder().setAllCorners(0, this.thumbWidth / 2.0F).build());
    this.defaultThumbDrawable.setBounds(0, 0, this.thumbWidth, this.thumbHeight);
    Drawable drawable = this.customThumbDrawable;
    if (drawable != null)
      adjustCustomThumbDrawableBounds(drawable); 
    Iterator<Drawable> iterator = this.customThumbDrawablesForValues.iterator();
    while (iterator.hasNext())
      adjustCustomThumbDrawableBounds(iterator.next()); 
    updateWidgetLayout(false);
  }
  
  public void setThumbWidthResource(int paramInt) {
    setThumbWidth(getResources().getDimensionPixelSize(paramInt));
  }
  
  public void setTickActiveRadius(int paramInt) {
    if (this.tickActiveRadius != paramInt) {
      this.tickActiveRadius = paramInt;
      this.activeTicksPaint.setStrokeWidth((paramInt * 2));
      updateWidgetLayout(false);
    } 
  }
  
  public void setTickActiveTintList(ColorStateList paramColorStateList) {
    if (paramColorStateList.equals(this.tickColorActive))
      return; 
    this.tickColorActive = paramColorStateList;
    this.activeTicksPaint.setColor(getColorForState(paramColorStateList));
    invalidate();
  }
  
  public void setTickInactiveRadius(int paramInt) {
    if (this.tickInactiveRadius != paramInt) {
      this.tickInactiveRadius = paramInt;
      this.inactiveTicksPaint.setStrokeWidth((paramInt * 2));
      updateWidgetLayout(false);
    } 
  }
  
  public void setTickInactiveTintList(ColorStateList paramColorStateList) {
    if (paramColorStateList.equals(this.tickColorInactive))
      return; 
    this.tickColorInactive = paramColorStateList;
    this.inactiveTicksPaint.setColor(getColorForState(paramColorStateList));
    invalidate();
  }
  
  public void setTickTintList(ColorStateList paramColorStateList) {
    setTickInactiveTintList(paramColorStateList);
    setTickActiveTintList(paramColorStateList);
  }
  
  public void setTickVisibilityMode(int paramInt) {
    if (this.tickVisibilityMode != paramInt) {
      this.tickVisibilityMode = paramInt;
      postInvalidate();
    } 
  }
  
  @Deprecated
  public void setTickVisible(boolean paramBoolean) {
    setTickVisibilityMode(convertToTickVisibilityMode(paramBoolean));
  }
  
  public void setTrackActiveTintList(ColorStateList paramColorStateList) {
    if (paramColorStateList.equals(this.trackColorActive))
      return; 
    this.trackColorActive = paramColorStateList;
    this.activeTrackPaint.setColor(getColorForState(paramColorStateList));
    invalidate();
  }
  
  public void setTrackCornerSize(int paramInt) {
    if (this.trackCornerSize == paramInt)
      return; 
    this.trackCornerSize = paramInt;
    invalidate();
  }
  
  public void setTrackHeight(int paramInt) {
    if (this.trackThickness != paramInt) {
      this.trackThickness = paramInt;
      invalidateTrack();
      updateWidgetLayout(false);
    } 
  }
  
  public void setTrackIconActiveColor(ColorStateList paramColorStateList) {
    if (paramColorStateList == this.trackIconActiveColor)
      return; 
    this.trackIconActiveColor = paramColorStateList;
    updateTrackIconActiveStart();
    updateTrackIconActiveEnd();
    invalidate();
  }
  
  public void setTrackIconActiveEnd(int paramInt) {
    Drawable drawable;
    if (paramInt != 0) {
      drawable = AppCompatResources.getDrawable(getContext(), paramInt);
    } else {
      drawable = null;
    } 
    setTrackIconActiveEnd(drawable);
  }
  
  public void setTrackIconActiveEnd(Drawable paramDrawable) {
    if (paramDrawable == this.trackIconActiveEnd)
      return; 
    this.trackIconActiveEnd = paramDrawable;
    this.trackIconActiveEndMutated = false;
    updateTrackIconActiveEnd();
    invalidate();
  }
  
  public void setTrackIconActiveStart(int paramInt) {
    Drawable drawable;
    if (paramInt != 0) {
      drawable = AppCompatResources.getDrawable(getContext(), paramInt);
    } else {
      drawable = null;
    } 
    setTrackIconActiveStart(drawable);
  }
  
  public void setTrackIconActiveStart(Drawable paramDrawable) {
    if (paramDrawable == this.trackIconActiveStart)
      return; 
    this.trackIconActiveStart = paramDrawable;
    this.trackIconActiveStartMutated = false;
    updateTrackIconActiveStart();
    invalidate();
  }
  
  public void setTrackIconInactiveColor(ColorStateList paramColorStateList) {
    if (paramColorStateList == this.trackIconInactiveColor)
      return; 
    this.trackIconInactiveColor = paramColorStateList;
    updateTrackIconInactiveStart();
    updateTrackIconInactiveEnd();
    invalidate();
  }
  
  public void setTrackIconInactiveEnd(int paramInt) {
    Drawable drawable;
    if (paramInt != 0) {
      drawable = AppCompatResources.getDrawable(getContext(), paramInt);
    } else {
      drawable = null;
    } 
    setTrackIconInactiveEnd(drawable);
  }
  
  public void setTrackIconInactiveEnd(Drawable paramDrawable) {
    if (paramDrawable == this.trackIconInactiveEnd)
      return; 
    this.trackIconInactiveEnd = paramDrawable;
    this.trackIconInactiveEndMutated = false;
    updateTrackIconInactiveEnd();
    invalidate();
  }
  
  public void setTrackIconInactiveStart(int paramInt) {
    Drawable drawable;
    if (paramInt != 0) {
      drawable = AppCompatResources.getDrawable(getContext(), paramInt);
    } else {
      drawable = null;
    } 
    setTrackIconInactiveStart(drawable);
  }
  
  public void setTrackIconInactiveStart(Drawable paramDrawable) {
    if (paramDrawable == this.trackIconInactiveStart)
      return; 
    this.trackIconInactiveStart = paramDrawable;
    this.trackIconInactiveStartMutated = false;
    updateTrackIconInactiveStart();
    invalidate();
  }
  
  public void setTrackIconSize(int paramInt) {
    if (this.trackIconSize == paramInt)
      return; 
    this.trackIconSize = paramInt;
    invalidate();
  }
  
  public void setTrackInactiveTintList(ColorStateList paramColorStateList) {
    if (paramColorStateList.equals(this.trackColorInactive))
      return; 
    this.trackColorInactive = paramColorStateList;
    this.inactiveTrackPaint.setColor(getColorForState(paramColorStateList));
    invalidate();
  }
  
  public void setTrackInsideCornerSize(int paramInt) {
    if (this.trackInsideCornerSize == paramInt)
      return; 
    this.trackInsideCornerSize = paramInt;
    invalidate();
  }
  
  public void setTrackStopIndicatorSize(int paramInt) {
    if (this.trackStopIndicatorSize == paramInt)
      return; 
    this.trackStopIndicatorSize = paramInt;
    this.stopIndicatorPaint.setStrokeWidth(paramInt);
    invalidate();
  }
  
  public void setTrackTintList(ColorStateList paramColorStateList) {
    setTrackInactiveTintList(paramColorStateList);
    setTrackActiveTintList(paramColorStateList);
  }
  
  public void setValueFrom(float paramFloat) {
    this.valueFrom = paramFloat;
    this.dirtyConfig = true;
    postInvalidate();
  }
  
  public void setValueTo(float paramFloat) {
    this.valueTo = paramFloat;
    this.dirtyConfig = true;
    postInvalidate();
  }
  
  void setValues(List<Float> paramList) {
    setValuesInternal(new ArrayList<>(paramList));
  }
  
  void setValues(Float... paramVarArgs) {
    ArrayList<? super Float> arrayList = new ArrayList();
    Collections.addAll(arrayList, paramVarArgs);
    setValuesInternal((ArrayList)arrayList);
  }
  
  void updateBoundsForVirtualViewId(int paramInt, Rect paramRect) {
    int j = this.trackSidePadding + (int)(normalizeValue(((Float)getValues().get(paramInt)).floatValue()) * this.trackWidth);
    int k = calculateTrackCenter();
    paramInt = Math.max(this.thumbWidth / 2, this.minTouchTargetSize / 2);
    int i = Math.max(this.thumbHeight / 2, this.minTouchTargetSize / 2);
    RectF rectF = new RectF((j - paramInt), (k - i), (j + paramInt), (k + i));
    if (isVertical())
      this.rotationMatrix.mapRect(rectF); 
    paramRect.set((int)rectF.left, (int)rectF.top, (int)rectF.right, (int)rectF.bottom);
  }
  
  private class AccessibilityEventSender implements Runnable {
    final BaseSlider this$0;
    
    int virtualViewId = -1;
    
    private AccessibilityEventSender() {}
    
    public void run() {
      BaseSlider.this.accessibilityHelper.sendEventForVirtualView(this.virtualViewId, 4);
    }
    
    void setVirtualViewId(int param1Int) {
      this.virtualViewId = param1Int;
    }
  }
  
  public static class AccessibilityHelper extends ExploreByTouchHelper {
    private final BaseSlider<?, ?, ?> slider;
    
    final Rect virtualViewBounds = new Rect();
    
    AccessibilityHelper(BaseSlider<?, ?, ?> param1BaseSlider) {
      super(param1BaseSlider);
      this.slider = param1BaseSlider;
    }
    
    private String startOrEndDescription(int param1Int) {
      return (param1Int == this.slider.getValues().size() - 1) ? this.slider.getContext().getString(R.string.material_slider_range_end) : ((param1Int == 0) ? this.slider.getContext().getString(R.string.material_slider_range_start) : "");
    }
    
    protected int getVirtualViewAt(float param1Float1, float param1Float2) {
      for (byte b = 0; b < this.slider.getValues().size(); b++) {
        this.slider.updateBoundsForVirtualViewId(b, this.virtualViewBounds);
        if (this.virtualViewBounds.contains((int)param1Float1, (int)param1Float2))
          return b; 
      } 
      return -1;
    }
    
    protected void getVisibleVirtualViews(List<Integer> param1List) {
      for (byte b = 0; b < this.slider.getValues().size(); b++)
        param1List.add(Integer.valueOf(b)); 
    }
    
    protected boolean onPerformActionForVirtualView(int param1Int1, int param1Int2, Bundle param1Bundle) {
      if (!this.slider.isEnabled())
        return false; 
      if (param1Int2 != 4096 && param1Int2 != 8192) {
        if (param1Int2 != 16908349)
          return false; 
        if (param1Bundle != null && param1Bundle.containsKey("android.view.accessibility.action.ARGUMENT_PROGRESS_VALUE")) {
          float f = param1Bundle.getFloat("android.view.accessibility.action.ARGUMENT_PROGRESS_VALUE");
          if (this.slider.snapThumbToValue(param1Int1, f)) {
            this.slider.updateHaloHotspot();
            this.slider.postInvalidate();
            invalidateVirtualView(param1Int1);
            return true;
          } 
        } 
        return false;
      } 
      float f2 = this.slider.calculateStepIncrement(20);
      float f1 = f2;
      if (param1Int2 == 8192)
        f1 = -f2; 
      f2 = f1;
      if (this.slider.isRtl())
        f2 = -f1; 
      f1 = MathUtils.clamp(((Float)this.slider.getValues().get(param1Int1)).floatValue() + f2, this.slider.getValueFrom(), this.slider.getValueTo());
      if (this.slider.snapThumbToValue(param1Int1, f1)) {
        this.slider.setActiveThumbIndex(param1Int1);
        this.slider.scheduleTooltipTimeout();
        this.slider.updateHaloHotspot();
        this.slider.postInvalidate();
        invalidateVirtualView(param1Int1);
        return true;
      } 
      return false;
    }
    
    protected void onPopulateNodeForVirtualView(int param1Int, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
      param1AccessibilityNodeInfoCompat.addAction(AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_SET_PROGRESS);
      List<Float> list = this.slider.getValues();
      float f4 = ((Float)list.get(param1Int)).floatValue();
      float f1 = this.slider.getValueFrom();
      float f3 = this.slider.getValueTo();
      if (this.slider.isEnabled()) {
        if (f4 > f1)
          param1AccessibilityNodeInfoCompat.addAction(8192); 
        if (f4 < f3)
          param1AccessibilityNodeInfoCompat.addAction(4096); 
      } 
      NumberFormat numberFormat = NumberFormat.getNumberInstance();
      numberFormat.setMaximumFractionDigits(2);
      double d = f1;
      float f2 = f3;
      try {
        float f5 = numberFormat.parse(numberFormat.format(d)).floatValue();
        f1 = f5;
        f2 = f3;
        f3 = numberFormat.parse(numberFormat.format(f3)).floatValue();
        f1 = f5;
        f2 = f3;
        float f6 = numberFormat.parse(numberFormat.format(f4)).floatValue();
        f4 = f6;
        f1 = f5;
        f2 = f3;
      } catch (ParseException parseException) {
        Log.w(BaseSlider.TAG, String.format("Error parsing value(%s), valueFrom(%s), and valueTo(%s) into a float.", new Object[] { Float.valueOf(f4), Float.valueOf(f1), Float.valueOf(f2) }));
      } 
      param1AccessibilityNodeInfoCompat.setRangeInfo(AccessibilityNodeInfoCompat.RangeInfoCompat.obtain(1, f1, f2, f4));
      param1AccessibilityNodeInfoCompat.setClassName(SeekBar.class.getName());
      StringBuilder stringBuilder = new StringBuilder();
      if (this.slider.getContentDescription() != null)
        stringBuilder.append(this.slider.getContentDescription()).append(","); 
      String str2 = this.slider.formatValue(f4);
      String str1 = this.slider.getContext().getString(R.string.material_slider_value);
      if (list.size() > 1)
        str1 = startOrEndDescription(param1Int); 
      CharSequence charSequence = ViewCompat.getStateDescription(this.slider);
      if (!TextUtils.isEmpty(charSequence)) {
        param1AccessibilityNodeInfoCompat.setStateDescription(charSequence);
      } else {
        stringBuilder.append(String.format(Locale.getDefault(), "%s, %s", new Object[] { str1, str2 }));
      } 
      param1AccessibilityNodeInfoCompat.setContentDescription(stringBuilder.toString());
      this.slider.updateBoundsForVirtualViewId(param1Int, this.virtualViewBounds);
      param1AccessibilityNodeInfoCompat.setBoundsInParent(this.virtualViewBounds);
    }
  }
  
  private enum FullCornerDirection {
    BOTH, LEFT, NONE, RIGHT;
    
    private static final FullCornerDirection[] $VALUES;
    
    static {
      $VALUES = $values();
    }
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface Orientation {}
  
  static class SliderState extends View.BaseSavedState {
    public static final Parcelable.Creator<SliderState> CREATOR = new Parcelable.Creator<SliderState>() {
        public BaseSlider.SliderState createFromParcel(Parcel param2Parcel) {
          return new BaseSlider.SliderState(param2Parcel);
        }
        
        public BaseSlider.SliderState[] newArray(int param2Int) {
          return new BaseSlider.SliderState[param2Int];
        }
      };
    
    boolean hasFocus;
    
    float stepSize;
    
    float valueFrom;
    
    float valueTo;
    
    ArrayList<Float> values;
    
    private SliderState(Parcel param1Parcel) {
      super(param1Parcel);
      this.valueFrom = param1Parcel.readFloat();
      this.valueTo = param1Parcel.readFloat();
      ArrayList<Float> arrayList = new ArrayList();
      this.values = arrayList;
      param1Parcel.readList(arrayList, Float.class.getClassLoader());
      this.stepSize = param1Parcel.readFloat();
      this.hasFocus = param1Parcel.createBooleanArray()[0];
    }
    
    SliderState(Parcelable param1Parcelable) {
      super(param1Parcelable);
    }
    
    public void writeToParcel(Parcel param1Parcel, int param1Int) {
      super.writeToParcel(param1Parcel, param1Int);
      param1Parcel.writeFloat(this.valueFrom);
      param1Parcel.writeFloat(this.valueTo);
      param1Parcel.writeList(this.values);
      param1Parcel.writeFloat(this.stepSize);
      param1Parcel.writeBooleanArray(new boolean[] { this.hasFocus });
    }
  }
  
  class null implements Parcelable.Creator<SliderState> {
    public BaseSlider.SliderState createFromParcel(Parcel param1Parcel) {
      return new BaseSlider.SliderState(param1Parcel);
    }
    
    public BaseSlider.SliderState[] newArray(int param1Int) {
      return new BaseSlider.SliderState[param1Int];
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\slider\BaseSlider.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */