package com.google.android.material.bottomsheet;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.SystemClock;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseIntArray;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.RoundedCorner;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.WindowInsets;
import androidx.activity.BackEventCompat;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.graphics.Insets;
import androidx.core.math.MathUtils;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import androidx.core.view.accessibility.AccessibilityViewCommand;
import androidx.customview.view.AbsSavedState;
import androidx.customview.widget.ViewDragHelper;
import com.google.android.material.R;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.motion.MaterialBackHandler;
import com.google.android.material.motion.MaterialBottomContainerBackHelper;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.ShapeAppearanceModel;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

public class BottomSheetBehavior<V extends View> extends CoordinatorLayout.Behavior<V> implements MaterialBackHandler {
  private static final int CORNER_ANIMATION_DURATION = 500;
  
  static final int DEFAULT_SIGNIFICANT_VEL_THRESHOLD = 500;
  
  private static final int DEF_STYLE_RES = R.style.Widget_Design_BottomSheet_Modal;
  
  private static final float HIDE_FRICTION = 0.1F;
  
  private static final float HIDE_THRESHOLD = 0.5F;
  
  private static final int INVALID_POSITION = -1;
  
  private static final int NO_MAX_SIZE = -1;
  
  public static final int PEEK_HEIGHT_AUTO = -1;
  
  public static final int SAVE_ALL = -1;
  
  public static final int SAVE_FIT_TO_CONTENTS = 2;
  
  public static final int SAVE_HIDEABLE = 4;
  
  public static final int SAVE_NONE = 0;
  
  public static final int SAVE_PEEK_HEIGHT = 1;
  
  public static final int SAVE_SKIP_COLLAPSED = 8;
  
  public static final int STATE_COLLAPSED = 4;
  
  public static final int STATE_DRAGGING = 1;
  
  public static final int STATE_EXPANDED = 3;
  
  public static final int STATE_HALF_EXPANDED = 6;
  
  public static final int STATE_HIDDEN = 5;
  
  public static final int STATE_SETTLING = 2;
  
  private static final String TAG = "BottomSheetBehavior";
  
  static final int VIEW_INDEX_ACCESSIBILITY_DELEGATE_VIEW = 1;
  
  private static final int VIEW_INDEX_BOTTOM_SHEET = 0;
  
  WeakReference<View> accessibilityDelegateViewRef;
  
  int activePointerId;
  
  private ColorStateList backgroundTint;
  
  MaterialBottomContainerBackHelper bottomContainerBackHelper;
  
  private final ArrayList<BottomSheetCallback> callbacks = new ArrayList<>();
  
  private int childHeight;
  
  int collapsedOffset;
  
  private final ViewDragHelper.Callback dragCallback = new ViewDragHelper.Callback() {
      final BottomSheetBehavior this$0;
      
      private long viewCapturedMillis;
      
      private boolean releasedLow(View param1View) {
        boolean bool;
        if (param1View.getTop() > (BottomSheetBehavior.this.parentHeight + BottomSheetBehavior.this.getExpandedOffset()) / 2) {
          bool = true;
        } else {
          bool = false;
        } 
        return bool;
      }
      
      public int clampViewPositionHorizontal(View param1View, int param1Int1, int param1Int2) {
        return param1View.getLeft();
      }
      
      public int clampViewPositionVertical(View param1View, int param1Int1, int param1Int2) {
        return MathUtils.clamp(param1Int1, BottomSheetBehavior.this.getExpandedOffset(), getViewVerticalDragRange(param1View));
      }
      
      public int getViewVerticalDragRange(View param1View) {
        return BottomSheetBehavior.this.canBeHiddenByDragging() ? BottomSheetBehavior.this.parentHeight : BottomSheetBehavior.this.collapsedOffset;
      }
      
      public void onViewDragStateChanged(int param1Int) {
        if (param1Int == 1 && BottomSheetBehavior.this.draggable)
          BottomSheetBehavior.this.setStateInternal(1); 
      }
      
      public void onViewPositionChanged(View param1View, int param1Int1, int param1Int2, int param1Int3, int param1Int4) {
        BottomSheetBehavior.this.dispatchOnSlide(param1Int2);
      }
      
      public void onViewReleased(View param1View, float param1Float1, float param1Float2) {
        // Byte code:
        //   0: bipush #6
        //   2: istore #4
        //   4: fload_3
        //   5: fconst_0
        //   6: fcmpg
        //   7: ifge -> 103
        //   10: aload_0
        //   11: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   14: invokestatic access$1400 : (Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
        //   17: ifeq -> 26
        //   20: iconst_3
        //   21: istore #4
        //   23: goto -> 434
        //   26: aload_1
        //   27: invokevirtual getTop : ()I
        //   30: istore #5
        //   32: invokestatic uptimeMillis : ()J
        //   35: lstore #6
        //   37: aload_0
        //   38: getfield viewCapturedMillis : J
        //   41: lstore #8
        //   43: aload_0
        //   44: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   47: invokevirtual shouldSkipHalfExpandedStateWhenDragging : ()Z
        //   50: ifeq -> 88
        //   53: iload #5
        //   55: i2f
        //   56: ldc 100.0
        //   58: fmul
        //   59: aload_0
        //   60: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   63: getfield parentHeight : I
        //   66: i2f
        //   67: fdiv
        //   68: fstore_2
        //   69: aload_0
        //   70: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   73: lload #6
        //   75: lload #8
        //   77: lsub
        //   78: fload_2
        //   79: invokevirtual shouldExpandOnUpwardDrag : (JF)Z
        //   82: ifeq -> 244
        //   85: goto -> 20
        //   88: iload #5
        //   90: aload_0
        //   91: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   94: getfield halfExpandedOffset : I
        //   97: if_icmple -> 20
        //   100: goto -> 434
        //   103: aload_0
        //   104: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   107: getfield hideable : Z
        //   110: ifeq -> 213
        //   113: aload_0
        //   114: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   117: aload_1
        //   118: fload_3
        //   119: invokevirtual shouldHide : (Landroid/view/View;F)Z
        //   122: ifeq -> 213
        //   125: fload_2
        //   126: invokestatic abs : (F)F
        //   129: fload_3
        //   130: invokestatic abs : (F)F
        //   133: fcmpg
        //   134: ifge -> 150
        //   137: fload_3
        //   138: aload_0
        //   139: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   142: invokestatic access$1500 : (Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)I
        //   145: i2f
        //   146: fcmpl
        //   147: ifgt -> 158
        //   150: aload_0
        //   151: aload_1
        //   152: invokespecial releasedLow : (Landroid/view/View;)Z
        //   155: ifeq -> 164
        //   158: iconst_5
        //   159: istore #4
        //   161: goto -> 434
        //   164: aload_0
        //   165: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   168: invokestatic access$1400 : (Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
        //   171: ifeq -> 177
        //   174: goto -> 20
        //   177: aload_1
        //   178: invokevirtual getTop : ()I
        //   181: aload_0
        //   182: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   185: invokevirtual getExpandedOffset : ()I
        //   188: isub
        //   189: invokestatic abs : (I)I
        //   192: aload_1
        //   193: invokevirtual getTop : ()I
        //   196: aload_0
        //   197: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   200: getfield halfExpandedOffset : I
        //   203: isub
        //   204: invokestatic abs : (I)I
        //   207: if_icmpge -> 434
        //   210: goto -> 20
        //   213: fload_3
        //   214: fconst_0
        //   215: fcmpl
        //   216: ifeq -> 298
        //   219: fload_2
        //   220: invokestatic abs : (F)F
        //   223: fload_3
        //   224: invokestatic abs : (F)F
        //   227: fcmpl
        //   228: ifle -> 234
        //   231: goto -> 298
        //   234: aload_0
        //   235: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   238: invokestatic access$1400 : (Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
        //   241: ifeq -> 250
        //   244: iconst_4
        //   245: istore #4
        //   247: goto -> 434
        //   250: aload_1
        //   251: invokevirtual getTop : ()I
        //   254: istore #5
        //   256: iload #5
        //   258: aload_0
        //   259: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   262: getfield halfExpandedOffset : I
        //   265: isub
        //   266: invokestatic abs : (I)I
        //   269: iload #5
        //   271: aload_0
        //   272: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   275: getfield collapsedOffset : I
        //   278: isub
        //   279: invokestatic abs : (I)I
        //   282: if_icmpge -> 244
        //   285: aload_0
        //   286: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   289: invokevirtual shouldSkipHalfExpandedStateWhenDragging : ()Z
        //   292: ifeq -> 434
        //   295: goto -> 244
        //   298: aload_1
        //   299: invokevirtual getTop : ()I
        //   302: istore #5
        //   304: aload_0
        //   305: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   308: invokestatic access$1400 : (Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
        //   311: ifeq -> 346
        //   314: iload #5
        //   316: aload_0
        //   317: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   320: getfield fitToContentsOffset : I
        //   323: isub
        //   324: invokestatic abs : (I)I
        //   327: iload #5
        //   329: aload_0
        //   330: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   333: getfield collapsedOffset : I
        //   336: isub
        //   337: invokestatic abs : (I)I
        //   340: if_icmpge -> 244
        //   343: goto -> 20
        //   346: iload #5
        //   348: aload_0
        //   349: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   352: getfield halfExpandedOffset : I
        //   355: if_icmpge -> 392
        //   358: iload #5
        //   360: iload #5
        //   362: aload_0
        //   363: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   366: getfield collapsedOffset : I
        //   369: isub
        //   370: invokestatic abs : (I)I
        //   373: if_icmpge -> 379
        //   376: goto -> 20
        //   379: aload_0
        //   380: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   383: invokevirtual shouldSkipHalfExpandedStateWhenDragging : ()Z
        //   386: ifeq -> 434
        //   389: goto -> 244
        //   392: iload #5
        //   394: aload_0
        //   395: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   398: getfield halfExpandedOffset : I
        //   401: isub
        //   402: invokestatic abs : (I)I
        //   405: iload #5
        //   407: aload_0
        //   408: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   411: getfield collapsedOffset : I
        //   414: isub
        //   415: invokestatic abs : (I)I
        //   418: if_icmpge -> 244
        //   421: aload_0
        //   422: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   425: invokevirtual shouldSkipHalfExpandedStateWhenDragging : ()Z
        //   428: ifeq -> 434
        //   431: goto -> 244
        //   434: aload_0
        //   435: getfield this$0 : Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
        //   438: astore #10
        //   440: aload #10
        //   442: aload_1
        //   443: iload #4
        //   445: aload #10
        //   447: invokevirtual shouldSkipSmoothAnimation : ()Z
        //   450: invokestatic access$100 : (Lcom/google/android/material/bottomsheet/BottomSheetBehavior;Landroid/view/View;IZ)V
        //   453: return
      }
      
      public boolean tryCaptureView(View param1View, int param1Int) {
        int i = BottomSheetBehavior.this.state;
        boolean bool2 = false;
        if (i == 1)
          return false; 
        if (BottomSheetBehavior.this.touchingScrollingChild)
          return false; 
        if (BottomSheetBehavior.this.state == 3 && BottomSheetBehavior.this.activePointerId == param1Int) {
          View view;
          if (BottomSheetBehavior.this.nestedScrollingChildRef != null) {
            view = BottomSheetBehavior.this.nestedScrollingChildRef.get();
          } else {
            view = null;
          } 
          if (view != null && view.canScrollVertically(-1))
            return false; 
        } 
        this.viewCapturedMillis = SystemClock.uptimeMillis();
        boolean bool1 = bool2;
        if (BottomSheetBehavior.this.viewRef != null) {
          bool1 = bool2;
          if (BottomSheetBehavior.this.viewRef.get() == param1View)
            bool1 = true; 
        } 
        return bool1;
      }
    };
  
  WeakReference<View> dragHandleViewRef;
  
  private boolean draggable = true;
  
  private boolean draggableOnNestedScroll = true;
  
  private boolean draggableOnNestedScrollLastDragIgnored;
  
  float elevation = -1.0F;
  
  final SparseIntArray expandHalfwayActionIds = new SparseIntArray();
  
  private boolean expandedCornersRemoved;
  
  int expandedOffset;
  
  private boolean fitToContents = true;
  
  int fitToContentsOffset;
  
  private int gestureInsetBottom;
  
  private boolean gestureInsetBottomIgnored;
  
  int halfExpandedOffset;
  
  float halfExpandedRatio = 0.5F;
  
  private float hideFriction = 0.1F;
  
  boolean hideable;
  
  private boolean ignoreEvents;
  
  private Map<View, Integer> importantForAccessibilityMap;
  
  private int initialY = -1;
  
  private int insetBottom;
  
  private int insetTop;
  
  private ValueAnimator interpolatorAnimator;
  
  private int lastNestedScrollDy;
  
  int lastStableState = 4;
  
  private boolean marginLeftSystemWindowInsets;
  
  private boolean marginRightSystemWindowInsets;
  
  private boolean marginTopSystemWindowInsets;
  
  private MaterialShapeDrawable materialShapeDrawable;
  
  private int maxHeight = -1;
  
  private int maxWidth = -1;
  
  private float maximumVelocity;
  
  private boolean nestedScrolled;
  
  WeakReference<View> nestedScrollingChildRef;
  
  private boolean paddingBottomSystemWindowInsets;
  
  private boolean paddingLeftSystemWindowInsets;
  
  private boolean paddingRightSystemWindowInsets;
  
  private boolean paddingTopSystemWindowInsets;
  
  int parentHeight;
  
  int parentWidth;
  
  private int peekHeight;
  
  private boolean peekHeightAuto;
  
  private int peekHeightGestureInsetBuffer;
  
  private int peekHeightMin;
  
  private int saveFlags = 0;
  
  private ShapeAppearanceModel shapeAppearanceModelDefault;
  
  private boolean shouldRemoveExpandedCorners;
  
  private int significantVelocityThreshold;
  
  private boolean skipCollapsed;
  
  int state = 4;
  
  private final StateSettlingTracker stateSettlingTracker = new StateSettlingTracker();
  
  boolean touchingScrollingChild;
  
  private boolean updateImportantForAccessibilityOnSiblings = false;
  
  private VelocityTracker velocityTracker;
  
  ViewDragHelper viewDragHelper;
  
  WeakReference<V> viewRef;
  
  public BottomSheetBehavior() {}
  
  public BottomSheetBehavior(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    this.peekHeightGestureInsetBuffer = paramContext.getResources().getDimensionPixelSize(R.dimen.mtrl_min_touch_target_size);
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.BottomSheetBehavior_Layout);
    if (typedArray.hasValue(R.styleable.BottomSheetBehavior_Layout_backgroundTint))
      this.backgroundTint = MaterialResources.getColorStateList(paramContext, typedArray, R.styleable.BottomSheetBehavior_Layout_backgroundTint); 
    if (typedArray.hasValue(R.styleable.BottomSheetBehavior_Layout_shapeAppearance))
      this.shapeAppearanceModelDefault = ShapeAppearanceModel.builder(paramContext, paramAttributeSet, R.attr.bottomSheetStyle, DEF_STYLE_RES).build(); 
    createMaterialShapeDrawableIfNeeded(paramContext);
    createShapeValueAnimator();
    this.elevation = typedArray.getDimension(R.styleable.BottomSheetBehavior_Layout_android_elevation, -1.0F);
    if (typedArray.hasValue(R.styleable.BottomSheetBehavior_Layout_android_maxWidth))
      setMaxWidth(typedArray.getDimensionPixelSize(R.styleable.BottomSheetBehavior_Layout_android_maxWidth, -1)); 
    if (typedArray.hasValue(R.styleable.BottomSheetBehavior_Layout_android_maxHeight))
      setMaxHeight(typedArray.getDimensionPixelSize(R.styleable.BottomSheetBehavior_Layout_android_maxHeight, -1)); 
    TypedValue typedValue = typedArray.peekValue(R.styleable.BottomSheetBehavior_Layout_behavior_peekHeight);
    if (typedValue != null && typedValue.data == -1) {
      setPeekHeight(typedValue.data);
    } else {
      setPeekHeight(typedArray.getDimensionPixelSize(R.styleable.BottomSheetBehavior_Layout_behavior_peekHeight, -1));
    } 
    setHideable(typedArray.getBoolean(R.styleable.BottomSheetBehavior_Layout_behavior_hideable, false));
    setGestureInsetBottomIgnored(typedArray.getBoolean(R.styleable.BottomSheetBehavior_Layout_gestureInsetBottomIgnored, false));
    setFitToContents(typedArray.getBoolean(R.styleable.BottomSheetBehavior_Layout_behavior_fitToContents, true));
    setSkipCollapsed(typedArray.getBoolean(R.styleable.BottomSheetBehavior_Layout_behavior_skipCollapsed, false));
    setDraggable(typedArray.getBoolean(R.styleable.BottomSheetBehavior_Layout_behavior_draggable, true));
    setDraggableOnNestedScroll(typedArray.getBoolean(R.styleable.BottomSheetBehavior_Layout_behavior_draggableOnNestedScroll, true));
    setSaveFlags(typedArray.getInt(R.styleable.BottomSheetBehavior_Layout_behavior_saveFlags, 0));
    setHalfExpandedRatio(typedArray.getFloat(R.styleable.BottomSheetBehavior_Layout_behavior_halfExpandedRatio, 0.5F));
    typedValue = typedArray.peekValue(R.styleable.BottomSheetBehavior_Layout_behavior_expandedOffset);
    if (typedValue != null && typedValue.type == 16) {
      setExpandedOffset(typedValue.data);
    } else {
      setExpandedOffset(typedArray.getDimensionPixelOffset(R.styleable.BottomSheetBehavior_Layout_behavior_expandedOffset, 0));
    } 
    setSignificantVelocityThreshold(typedArray.getInt(R.styleable.BottomSheetBehavior_Layout_behavior_significantVelocityThreshold, 500));
    this.paddingBottomSystemWindowInsets = typedArray.getBoolean(R.styleable.BottomSheetBehavior_Layout_paddingBottomSystemWindowInsets, false);
    this.paddingLeftSystemWindowInsets = typedArray.getBoolean(R.styleable.BottomSheetBehavior_Layout_paddingLeftSystemWindowInsets, false);
    this.paddingRightSystemWindowInsets = typedArray.getBoolean(R.styleable.BottomSheetBehavior_Layout_paddingRightSystemWindowInsets, false);
    this.paddingTopSystemWindowInsets = typedArray.getBoolean(R.styleable.BottomSheetBehavior_Layout_paddingTopSystemWindowInsets, true);
    this.marginLeftSystemWindowInsets = typedArray.getBoolean(R.styleable.BottomSheetBehavior_Layout_marginLeftSystemWindowInsets, false);
    this.marginRightSystemWindowInsets = typedArray.getBoolean(R.styleable.BottomSheetBehavior_Layout_marginRightSystemWindowInsets, false);
    this.marginTopSystemWindowInsets = typedArray.getBoolean(R.styleable.BottomSheetBehavior_Layout_marginTopSystemWindowInsets, false);
    this.shouldRemoveExpandedCorners = typedArray.getBoolean(R.styleable.BottomSheetBehavior_Layout_shouldRemoveExpandedCorners, true);
    typedArray.recycle();
    this.maximumVelocity = ViewConfiguration.get(paramContext).getScaledMaximumFlingVelocity();
  }
  
  private int addAccessibilityActionForState(View paramView, int paramInt1, int paramInt2) {
    return ViewCompat.addAccessibilityAction(paramView, paramView.getResources().getString(paramInt1), createAccessibilityViewCommandForState(paramInt2));
  }
  
  private void calculateCollapsedOffset() {
    int i = calculatePeekHeight();
    if (this.fitToContents) {
      this.collapsedOffset = Math.max(this.parentHeight - i, this.fitToContentsOffset);
    } else {
      this.collapsedOffset = this.parentHeight - i;
    } 
  }
  
  private float calculateCornerInterpolation(float paramFloat, RoundedCorner paramRoundedCorner) {
    if (paramRoundedCorner != null) {
      float f = paramRoundedCorner.getRadius();
      if (f > 0.0F && paramFloat > 0.0F)
        return f / paramFloat; 
    } 
    return 0.0F;
  }
  
  private void calculateHalfExpandedOffset() {
    this.halfExpandedOffset = (int)(this.parentHeight * (1.0F - this.halfExpandedRatio));
  }
  
  private float calculateInterpolationWithCornersRemoved() {
    if (this.materialShapeDrawable != null) {
      WeakReference<V> weakReference = this.viewRef;
      if (weakReference != null && weakReference.get() != null && Build.VERSION.SDK_INT >= 31) {
        View view = (View)this.viewRef.get();
        if (isAtTopOfScreen()) {
          WindowInsets windowInsets = view.getRootWindowInsets();
          if (windowInsets != null)
            return Math.max(calculateCornerInterpolation(this.materialShapeDrawable.getTopLeftCornerResolvedSize(), windowInsets.getRoundedCorner(0)), calculateCornerInterpolation(this.materialShapeDrawable.getTopRightCornerResolvedSize(), windowInsets.getRoundedCorner(1))); 
        } 
      } 
    } 
    return 0.0F;
  }
  
  private int calculatePeekHeight() {
    if (this.peekHeightAuto)
      return Math.min(Math.max(this.peekHeightMin, this.parentHeight - this.parentWidth * 9 / 16), this.childHeight) + this.insetBottom; 
    if (!this.gestureInsetBottomIgnored && !this.paddingBottomSystemWindowInsets) {
      int i = this.gestureInsetBottom;
      if (i > 0)
        return Math.max(this.peekHeight, i + this.peekHeightGestureInsetBuffer); 
    } 
    return this.peekHeight + this.insetBottom;
  }
  
  private float calculateSlideOffsetWithTop(int paramInt) {
    int i = this.collapsedOffset;
    if (paramInt > i || i == getExpandedOffset()) {
      i = this.collapsedOffset;
      float f3 = (i - paramInt);
      float f4 = (this.parentHeight - i);
      return f3 / f4;
    } 
    i = this.collapsedOffset;
    float f1 = (i - paramInt);
    float f2 = (i - getExpandedOffset());
    return f1 / f2;
  }
  
  private boolean canBeHiddenByDragging() {
    boolean bool;
    if (isHideable() && isHideableWhenDragging()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void clearAccessibilityAction(View paramView, int paramInt) {
    if (paramView == null)
      return; 
    ViewCompat.removeAccessibilityAction(paramView, 524288);
    ViewCompat.removeAccessibilityAction(paramView, 262144);
    ViewCompat.removeAccessibilityAction(paramView, 1048576);
    int i = this.expandHalfwayActionIds.get(paramInt, -1);
    if (i != -1) {
      ViewCompat.removeAccessibilityAction(paramView, i);
      this.expandHalfwayActionIds.delete(paramInt);
    } 
  }
  
  private AccessibilityViewCommand createAccessibilityViewCommandForState(final int state) {
    return new AccessibilityViewCommand() {
        final BottomSheetBehavior this$0;
        
        final int val$state;
        
        public boolean perform(View param1View, AccessibilityViewCommand.CommandArguments param1CommandArguments) {
          BottomSheetBehavior.this.setState(state);
          return true;
        }
      };
  }
  
  private void createMaterialShapeDrawableIfNeeded(Context paramContext) {
    if (this.shapeAppearanceModelDefault == null)
      return; 
    MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable(this.shapeAppearanceModelDefault);
    this.materialShapeDrawable = materialShapeDrawable;
    materialShapeDrawable.initializeElevationOverlay(paramContext);
    ColorStateList colorStateList = this.backgroundTint;
    if (colorStateList != null) {
      this.materialShapeDrawable.setFillColor(colorStateList);
    } else {
      TypedValue typedValue = new TypedValue();
      paramContext.getTheme().resolveAttribute(16842801, typedValue, true);
      this.materialShapeDrawable.setTint(typedValue.data);
    } 
  }
  
  private void createShapeValueAnimator() {
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { calculateInterpolationWithCornersRemoved(), 1.0F });
    this.interpolatorAnimator = valueAnimator;
    valueAnimator.setDuration(500L);
    this.interpolatorAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final BottomSheetBehavior this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            float f = ((Float)param1ValueAnimator.getAnimatedValue()).floatValue();
            if (BottomSheetBehavior.this.materialShapeDrawable != null)
              BottomSheetBehavior.this.materialShapeDrawable.setInterpolation(f); 
          }
        });
  }
  
  public static <V extends View> BottomSheetBehavior<V> from(V paramV) {
    ViewGroup.LayoutParams layoutParams = paramV.getLayoutParams();
    if (layoutParams instanceof CoordinatorLayout.LayoutParams) {
      CoordinatorLayout.Behavior behavior = ((CoordinatorLayout.LayoutParams)layoutParams).getBehavior();
      if (behavior instanceof BottomSheetBehavior)
        return (BottomSheetBehavior<V>)behavior; 
      throw new IllegalArgumentException("The view is not associated with BottomSheetBehavior");
    } 
    throw new IllegalArgumentException("The view is not a child of CoordinatorLayout");
  }
  
  private int getChildMeasureSpec(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    paramInt2 = ViewGroup.getChildMeasureSpec(paramInt1, paramInt2, paramInt4);
    if (paramInt3 == -1)
      return paramInt2; 
    paramInt1 = View.MeasureSpec.getMode(paramInt2);
    paramInt2 = View.MeasureSpec.getSize(paramInt2);
    if (paramInt1 != 1073741824) {
      if (paramInt2 != 0)
        paramInt3 = Math.min(paramInt2, paramInt3); 
      return View.MeasureSpec.makeMeasureSpec(paramInt3, -2147483648);
    } 
    return View.MeasureSpec.makeMeasureSpec(Math.min(paramInt2, paramInt3), 1073741824);
  }
  
  private int getTopOffsetForState(int paramInt) {
    if (paramInt != 3) {
      if (paramInt != 4) {
        if (paramInt != 5) {
          if (paramInt == 6)
            return this.halfExpandedOffset; 
          throw new IllegalArgumentException("Invalid state to get top offset: " + paramInt);
        } 
        return this.parentHeight;
      } 
      return this.collapsedOffset;
    } 
    return getExpandedOffset();
  }
  
  private float getYVelocity() {
    VelocityTracker velocityTracker = this.velocityTracker;
    if (velocityTracker == null)
      return 0.0F; 
    velocityTracker.computeCurrentVelocity(1000, this.maximumVelocity);
    return this.velocityTracker.getYVelocity(this.activePointerId);
  }
  
  private boolean isAtTopOfScreen() {
    WeakReference<V> weakReference = this.viewRef;
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (weakReference != null)
      if (weakReference.get() == null) {
        bool1 = bool2;
      } else {
        int[] arrayOfInt = new int[2];
        ((View)this.viewRef.get()).getLocationOnScreen(arrayOfInt);
        bool1 = bool2;
        if (arrayOfInt[1] == 0)
          bool1 = true; 
      }  
    return bool1;
  }
  
  private boolean isExpandedAndShouldRemoveCorners() {
    boolean bool;
    if (this.state == 3 && (this.shouldRemoveExpandedCorners || isAtTopOfScreen())) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean isLayouting(V paramV) {
    boolean bool;
    ViewParent viewParent = paramV.getParent();
    if (viewParent != null && viewParent.isLayoutRequested() && paramV.isAttachedToWindow()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean isTouchingDragHandle(CoordinatorLayout paramCoordinatorLayout, int paramInt1, int paramInt2) {
    boolean bool;
    WeakReference<View> weakReference = this.dragHandleViewRef;
    if (weakReference != null) {
      View view = weakReference.get();
    } else {
      weakReference = null;
    } 
    if (weakReference != null && paramCoordinatorLayout.isPointInChildBounds((View)weakReference, paramInt1, paramInt2)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean isTouchingScrollingChild(CoordinatorLayout paramCoordinatorLayout, int paramInt1, int paramInt2) {
    boolean bool;
    WeakReference<View> weakReference = this.nestedScrollingChildRef;
    if (weakReference != null) {
      View view = weakReference.get();
    } else {
      weakReference = null;
    } 
    if (weakReference != null && paramCoordinatorLayout.isPointInChildBounds((View)weakReference, paramInt1, paramInt2)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void replaceAccessibilityActionForState(View paramView, AccessibilityNodeInfoCompat.AccessibilityActionCompat paramAccessibilityActionCompat, int paramInt) {
    ViewCompat.replaceAccessibilityAction(paramView, paramAccessibilityActionCompat, null, createAccessibilityViewCommandForState(paramInt));
  }
  
  private void reset() {
    this.activePointerId = -1;
    this.initialY = -1;
    VelocityTracker velocityTracker = this.velocityTracker;
    if (velocityTracker != null) {
      velocityTracker.recycle();
      this.velocityTracker = null;
    } 
  }
  
  private void restoreOptionalState(SavedState paramSavedState) {
    int i = this.saveFlags;
    if (i == 0)
      return; 
    if (i == -1 || (i & 0x1) == 1)
      this.peekHeight = paramSavedState.peekHeight; 
    i = this.saveFlags;
    if (i == -1 || (i & 0x2) == 2)
      this.fitToContents = paramSavedState.fitToContents; 
    i = this.saveFlags;
    if (i == -1 || (i & 0x4) == 4)
      this.hideable = paramSavedState.hideable; 
    i = this.saveFlags;
    if (i == -1 || (i & 0x8) == 8)
      this.skipCollapsed = paramSavedState.skipCollapsed; 
  }
  
  private void runAfterLayout(V paramV, Runnable paramRunnable) {
    if (isLayouting(paramV)) {
      paramV.post(paramRunnable);
    } else {
      paramRunnable.run();
    } 
  }
  
  private void setWindowInsetsListener(View paramView) {
    final boolean shouldHandleGestureInsets;
    if (Build.VERSION.SDK_INT >= 29 && !isGestureInsetBottomIgnored() && !this.peekHeightAuto) {
      bool = true;
    } else {
      bool = false;
    } 
    if (!this.paddingBottomSystemWindowInsets && !this.paddingLeftSystemWindowInsets && !this.paddingRightSystemWindowInsets && !this.marginLeftSystemWindowInsets && !this.marginRightSystemWindowInsets && !this.marginTopSystemWindowInsets && !bool)
      return; 
    ViewUtils.doOnApplyWindowInsets(paramView, new ViewUtils.OnApplyWindowInsetsListener() {
          final BottomSheetBehavior this$0;
          
          final boolean val$shouldHandleGestureInsets;
          
          public WindowInsetsCompat onApplyWindowInsets(View param1View, WindowInsetsCompat param1WindowInsetsCompat, ViewUtils.RelativePadding param1RelativePadding) {
            boolean bool1;
            Insets insets2 = param1WindowInsetsCompat.getInsets(WindowInsetsCompat.Type.systemBars());
            Insets insets1 = param1WindowInsetsCompat.getInsets(WindowInsetsCompat.Type.mandatorySystemGestures());
            BottomSheetBehavior.access$302(BottomSheetBehavior.this, insets2.top);
            boolean bool = ViewUtils.isLayoutRtl(param1View);
            int i = param1View.getPaddingBottom();
            int j = param1View.getPaddingLeft();
            int k = param1View.getPaddingRight();
            if (BottomSheetBehavior.this.paddingBottomSystemWindowInsets) {
              BottomSheetBehavior.access$502(BottomSheetBehavior.this, param1WindowInsetsCompat.getSystemWindowInsetBottom());
              i = param1RelativePadding.bottom + BottomSheetBehavior.this.insetBottom;
            } 
            if (BottomSheetBehavior.this.paddingLeftSystemWindowInsets) {
              if (bool) {
                bool1 = param1RelativePadding.end;
              } else {
                bool1 = param1RelativePadding.start;
              } 
              j = bool1 + insets2.left;
            } 
            if (BottomSheetBehavior.this.paddingRightSystemWindowInsets) {
              if (bool) {
                bool1 = param1RelativePadding.start;
              } else {
                bool1 = param1RelativePadding.end;
              } 
              k = bool1 + insets2.right;
            } 
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)param1View.getLayoutParams();
            bool = BottomSheetBehavior.this.marginLeftSystemWindowInsets;
            boolean bool3 = true;
            if (bool && marginLayoutParams.leftMargin != insets2.left) {
              marginLayoutParams.leftMargin = insets2.left;
              bool1 = true;
            } else {
              bool1 = false;
            } 
            boolean bool2 = bool1;
            if (BottomSheetBehavior.this.marginRightSystemWindowInsets) {
              bool2 = bool1;
              if (marginLayoutParams.rightMargin != insets2.right) {
                marginLayoutParams.rightMargin = insets2.right;
                bool2 = true;
              } 
            } 
            if (BottomSheetBehavior.this.marginTopSystemWindowInsets && marginLayoutParams.topMargin != insets2.top) {
              marginLayoutParams.topMargin = insets2.top;
              bool1 = bool3;
            } else {
              bool1 = bool2;
            } 
            if (bool1)
              param1View.setLayoutParams((ViewGroup.LayoutParams)marginLayoutParams); 
            param1View.setPadding(j, param1View.getPaddingTop(), k, i);
            if (shouldHandleGestureInsets)
              BottomSheetBehavior.access$1102(BottomSheetBehavior.this, insets1.bottom); 
            if (BottomSheetBehavior.this.paddingBottomSystemWindowInsets || shouldHandleGestureInsets)
              BottomSheetBehavior.this.updatePeekHeight(false); 
            return param1WindowInsetsCompat;
          }
        });
  }
  
  private boolean shouldHandleDraggingWithHelper() {
    if (this.viewDragHelper != null) {
      boolean bool = this.draggable;
      boolean bool2 = true;
      boolean bool1 = bool2;
      if (!bool) {
        if (this.state == 1)
          return bool2; 
      } else {
        return bool1;
      } 
    } 
    return false;
  }
  
  private void startSettling(View paramView, int paramInt, boolean paramBoolean) {
    int i = getTopOffsetForState(paramInt);
    ViewDragHelper viewDragHelper = this.viewDragHelper;
    if (viewDragHelper != null && (paramBoolean ? viewDragHelper.settleCapturedViewAt(paramView.getLeft(), i) : viewDragHelper.smoothSlideViewTo(paramView, paramView.getLeft(), i))) {
      setStateInternal(2);
      updateDrawableForTargetState(paramInt, true);
      this.stateSettlingTracker.continueSettlingToState(paramInt);
    } else {
      setStateInternal(paramInt);
    } 
  }
  
  private void updateAccessibilityActions() {
    WeakReference<V> weakReference1 = this.viewRef;
    if (weakReference1 != null)
      updateAccessibilityActions((View)weakReference1.get(), 0); 
    WeakReference<View> weakReference = this.accessibilityDelegateViewRef;
    if (weakReference != null)
      updateAccessibilityActions(weakReference.get(), 1); 
  }
  
  private void updateAccessibilityActions(View paramView, int paramInt) {
    if (paramView == null)
      return; 
    clearAccessibilityAction(paramView, paramInt);
    boolean bool = this.fitToContents;
    byte b = 6;
    if (!bool && this.state != 6)
      this.expandHalfwayActionIds.put(paramInt, addAccessibilityActionForState(paramView, R.string.bottomsheet_action_expand_halfway, 6)); 
    if (this.hideable && isHideableWhenDragging() && this.state != 5)
      replaceAccessibilityActionForState(paramView, AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_DISMISS, 5); 
    paramInt = this.state;
    if (paramInt != 3) {
      if (paramInt != 4) {
        if (paramInt == 6) {
          replaceAccessibilityActionForState(paramView, AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_COLLAPSE, 4);
          replaceAccessibilityActionForState(paramView, AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_EXPAND, 3);
        } 
      } else {
        if (this.fitToContents)
          b = 3; 
        replaceAccessibilityActionForState(paramView, AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_EXPAND, b);
      } 
    } else {
      if (this.fitToContents)
        b = 4; 
      replaceAccessibilityActionForState(paramView, AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_COLLAPSE, b);
    } 
  }
  
  private void updateDrawableForTargetState(int paramInt, boolean paramBoolean) {
    if (paramInt == 2)
      return; 
    boolean bool = isExpandedAndShouldRemoveCorners();
    if (this.expandedCornersRemoved != bool && this.materialShapeDrawable != null) {
      this.expandedCornersRemoved = bool;
      float f = 1.0F;
      if (paramBoolean) {
        ValueAnimator valueAnimator1 = this.interpolatorAnimator;
        if (valueAnimator1 != null) {
          if (valueAnimator1.isRunning()) {
            this.interpolatorAnimator.reverse();
          } else {
            float f1 = this.materialShapeDrawable.getInterpolation();
            if (bool)
              f = calculateInterpolationWithCornersRemoved(); 
            this.interpolatorAnimator.setFloatValues(new float[] { f1, f });
            this.interpolatorAnimator.start();
          } 
          return;
        } 
      } 
      ValueAnimator valueAnimator = this.interpolatorAnimator;
      if (valueAnimator != null && valueAnimator.isRunning())
        this.interpolatorAnimator.cancel(); 
      MaterialShapeDrawable materialShapeDrawable = this.materialShapeDrawable;
      if (this.expandedCornersRemoved)
        f = calculateInterpolationWithCornersRemoved(); 
      materialShapeDrawable.setInterpolation(f);
    } 
  }
  
  private void updateImportantForAccessibility(boolean paramBoolean) {
    WeakReference<V> weakReference = this.viewRef;
    if (weakReference == null)
      return; 
    ViewParent viewParent = ((View)weakReference.get()).getParent();
    if (!(viewParent instanceof CoordinatorLayout))
      return; 
    CoordinatorLayout coordinatorLayout = (CoordinatorLayout)viewParent;
    int i = coordinatorLayout.getChildCount();
    if (paramBoolean)
      if (this.importantForAccessibilityMap == null) {
        this.importantForAccessibilityMap = new HashMap<>(i);
      } else {
        return;
      }  
    for (byte b = 0; b < i; b++) {
      View view = coordinatorLayout.getChildAt(b);
      if (view != this.viewRef.get())
        if (paramBoolean) {
          this.importantForAccessibilityMap.put(view, Integer.valueOf(view.getImportantForAccessibility()));
          if (this.updateImportantForAccessibilityOnSiblings)
            view.setImportantForAccessibility(4); 
        } else if (this.updateImportantForAccessibilityOnSiblings) {
          Map<View, Integer> map = this.importantForAccessibilityMap;
          if (map != null && map.containsKey(view))
            view.setImportantForAccessibility(((Integer)this.importantForAccessibilityMap.get(view)).intValue()); 
        }  
    } 
    if (!paramBoolean) {
      this.importantForAccessibilityMap = null;
    } else if (this.updateImportantForAccessibilityOnSiblings) {
      ((View)this.viewRef.get()).sendAccessibilityEvent(8);
    } 
  }
  
  private void updatePeekHeight(boolean paramBoolean) {
    if (this.viewRef != null) {
      calculateCollapsedOffset();
      if (this.state == 4) {
        View view = (View)this.viewRef.get();
        if (view != null)
          if (paramBoolean) {
            setState(4);
          } else {
            view.requestLayout();
          }  
      } 
    } 
  }
  
  public void addBottomSheetCallback(BottomSheetCallback paramBottomSheetCallback) {
    if (!this.callbacks.contains(paramBottomSheetCallback))
      this.callbacks.add(paramBottomSheetCallback); 
  }
  
  public float calculateSlideOffset() {
    WeakReference<V> weakReference = this.viewRef;
    return (weakReference == null || weakReference.get() == null) ? -1.0F : calculateSlideOffsetWithTop(((View)this.viewRef.get()).getTop());
  }
  
  public void cancelBackProgress() {
    MaterialBottomContainerBackHelper materialBottomContainerBackHelper = this.bottomContainerBackHelper;
    if (materialBottomContainerBackHelper == null)
      return; 
    materialBottomContainerBackHelper.cancelBackProgress();
  }
  
  public void disableShapeAnimations() {
    this.interpolatorAnimator = null;
  }
  
  void dispatchOnSlide(int paramInt) {
    View view = (View)this.viewRef.get();
    if (view != null && !this.callbacks.isEmpty()) {
      float f = calculateSlideOffsetWithTop(paramInt);
      for (paramInt = 0; paramInt < this.callbacks.size(); paramInt++)
        ((BottomSheetCallback)this.callbacks.get(paramInt)).onSlide(view, f); 
    } 
  }
  
  View findScrollingChild(View paramView) {
    if (paramView.getVisibility() != 0)
      return null; 
    if (paramView.isNestedScrollingEnabled())
      return paramView; 
    if (paramView instanceof ViewGroup) {
      ViewGroup viewGroup = (ViewGroup)paramView;
      int i = viewGroup.getChildCount();
      for (byte b = 0; b < i; b++) {
        View view = findScrollingChild(viewGroup.getChildAt(b));
        if (view != null)
          return view; 
      } 
    } 
    return null;
  }
  
  MaterialBottomContainerBackHelper getBackHelper() {
    return this.bottomContainerBackHelper;
  }
  
  public int getExpandedOffset() {
    int i;
    if (this.fitToContents) {
      i = this.fitToContentsOffset;
    } else {
      int j = this.expandedOffset;
      if (this.paddingTopSystemWindowInsets) {
        i = 0;
      } else {
        i = this.insetTop;
      } 
      i = Math.max(j, i);
    } 
    return i;
  }
  
  public float getHalfExpandedRatio() {
    return this.halfExpandedRatio;
  }
  
  public float getHideFriction() {
    return this.hideFriction;
  }
  
  public int getLastStableState() {
    return this.lastStableState;
  }
  
  MaterialShapeDrawable getMaterialShapeDrawable() {
    return this.materialShapeDrawable;
  }
  
  public int getMaxHeight() {
    return this.maxHeight;
  }
  
  public int getMaxWidth() {
    return this.maxWidth;
  }
  
  public int getPeekHeight() {
    int i;
    if (this.peekHeightAuto) {
      i = -1;
    } else {
      i = this.peekHeight;
    } 
    return i;
  }
  
  int getPeekHeightMin() {
    return this.peekHeightMin;
  }
  
  public int getSaveFlags() {
    return this.saveFlags;
  }
  
  public int getSignificantVelocityThreshold() {
    return this.significantVelocityThreshold;
  }
  
  public boolean getSkipCollapsed() {
    return this.skipCollapsed;
  }
  
  public int getState() {
    return this.state;
  }
  
  public void handleBackInvoked() {
    MaterialBottomContainerBackHelper materialBottomContainerBackHelper = this.bottomContainerBackHelper;
    if (materialBottomContainerBackHelper == null)
      return; 
    BackEventCompat backEventCompat = materialBottomContainerBackHelper.onHandleBackInvoked();
    byte b = 4;
    if (backEventCompat == null || Build.VERSION.SDK_INT < 34) {
      if (this.hideable)
        b = 5; 
      setState(b);
      return;
    } 
    if (this.hideable) {
      this.bottomContainerBackHelper.finishBackProgressNotPersistent(backEventCompat, (Animator.AnimatorListener)new AnimatorListenerAdapter() {
            final BottomSheetBehavior this$0;
            
            public void onAnimationEnd(Animator param1Animator) {
              BottomSheetBehavior.this.setStateInternal(5);
              if (BottomSheetBehavior.this.viewRef != null && BottomSheetBehavior.this.viewRef.get() != null)
                ((View)BottomSheetBehavior.this.viewRef.get()).requestLayout(); 
            }
          });
    } else {
      this.bottomContainerBackHelper.finishBackProgressPersistent(backEventCompat, null);
      setState(4);
    } 
  }
  
  public boolean isDraggable() {
    return this.draggable;
  }
  
  public boolean isDraggableOnNestedScroll() {
    return this.draggableOnNestedScroll;
  }
  
  public boolean isFitToContents() {
    return this.fitToContents;
  }
  
  public boolean isGestureInsetBottomIgnored() {
    return this.gestureInsetBottomIgnored;
  }
  
  public boolean isHideable() {
    return this.hideable;
  }
  
  public boolean isHideableWhenDragging() {
    return true;
  }
  
  public boolean isNestedScrollingCheckEnabled() {
    return true;
  }
  
  public boolean isShouldRemoveExpandedCorners() {
    return this.shouldRemoveExpandedCorners;
  }
  
  public void onAttachedToLayoutParams(CoordinatorLayout.LayoutParams paramLayoutParams) {
    super.onAttachedToLayoutParams(paramLayoutParams);
    this.viewRef = null;
    this.viewDragHelper = null;
    this.bottomContainerBackHelper = null;
  }
  
  public void onDetachedFromLayoutParams() {
    super.onDetachedFromLayoutParams();
    this.viewRef = null;
    this.viewDragHelper = null;
    this.bottomContainerBackHelper = null;
  }
  
  public boolean onInterceptTouchEvent(CoordinatorLayout paramCoordinatorLayout, V paramV, MotionEvent paramMotionEvent) {
    boolean bool = paramV.isShown();
    boolean bool1 = false;
    if (!bool || !this.draggable) {
      this.ignoreEvents = true;
      return false;
    } 
    int i = paramMotionEvent.getActionMasked();
    if (i == 0)
      reset(); 
    if (this.velocityTracker == null)
      this.velocityTracker = VelocityTracker.obtain(); 
    this.velocityTracker.addMovement(paramMotionEvent);
    if (i != 0) {
      if (i == 1 || i == 3) {
        this.touchingScrollingChild = false;
        this.activePointerId = -1;
        if (this.ignoreEvents) {
          this.ignoreEvents = false;
          return false;
        } 
      } 
    } else {
      int k = (int)paramMotionEvent.getX();
      int j = (int)paramMotionEvent.getY();
      this.initialY = j;
      if (this.state != 2 && isTouchingScrollingChild(paramCoordinatorLayout, k, j)) {
        this.activePointerId = paramMotionEvent.getPointerId(paramMotionEvent.getActionIndex());
        if (!isTouchingDragHandle(paramCoordinatorLayout, k, this.initialY))
          this.touchingScrollingChild = true; 
      } 
      if (this.activePointerId == -1 && !paramCoordinatorLayout.isPointInChildBounds((View)paramV, k, this.initialY)) {
        bool = true;
      } else {
        bool = false;
      } 
      this.ignoreEvents = bool;
    } 
    if (!this.ignoreEvents) {
      ViewDragHelper viewDragHelper = this.viewDragHelper;
      if (viewDragHelper != null && viewDragHelper.shouldInterceptTouchEvent(paramMotionEvent))
        return true; 
    } 
    WeakReference<View> weakReference = this.nestedScrollingChildRef;
    if (weakReference != null) {
      View view = weakReference.get();
    } else {
      weakReference = null;
    } 
    bool = bool1;
    if (i == 2) {
      bool = bool1;
      if (weakReference != null) {
        bool = bool1;
        if (!this.ignoreEvents) {
          bool = bool1;
          if (this.state != 1) {
            bool = bool1;
            if (!paramCoordinatorLayout.isPointInChildBounds((View)weakReference, (int)paramMotionEvent.getX(), (int)paramMotionEvent.getY())) {
              bool = bool1;
              if (this.viewDragHelper != null) {
                int j = this.initialY;
                bool = bool1;
                if (j != -1) {
                  bool = bool1;
                  if (Math.abs(j - paramMotionEvent.getY()) > this.viewDragHelper.getTouchSlop())
                    bool = true; 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    return bool;
  }
  
  public boolean onLayoutChild(CoordinatorLayout paramCoordinatorLayout, V paramV, int paramInt) {
    if (paramCoordinatorLayout.getFitsSystemWindows() && !paramV.getFitsSystemWindows())
      paramV.setFitsSystemWindows(true); 
    if (this.viewRef == null) {
      this.peekHeightMin = paramCoordinatorLayout.getResources().getDimensionPixelSize(R.dimen.design_bottom_sheet_peek_height_min);
      setWindowInsetsListener((View)paramV);
      ViewCompat.setWindowInsetsAnimationCallback((View)paramV, new InsetsAnimationCallback((View)paramV));
      this.viewRef = new WeakReference<>(paramV);
      this.bottomContainerBackHelper = new MaterialBottomContainerBackHelper((View)paramV);
      MaterialShapeDrawable materialShapeDrawable = this.materialShapeDrawable;
      if (materialShapeDrawable != null) {
        paramV.setBackground((Drawable)materialShapeDrawable);
        materialShapeDrawable = this.materialShapeDrawable;
        float f2 = this.elevation;
        float f1 = f2;
        if (f2 == -1.0F)
          f1 = paramV.getElevation(); 
        materialShapeDrawable.setElevation(f1);
      } else {
        ColorStateList colorStateList = this.backgroundTint;
        if (colorStateList != null)
          ViewCompat.setBackgroundTintList((View)paramV, colorStateList); 
      } 
      updateAccessibilityActions();
      if (paramV.getImportantForAccessibility() == 0)
        paramV.setImportantForAccessibility(1); 
    } 
    if (this.viewDragHelper == null)
      this.viewDragHelper = ViewDragHelper.create((ViewGroup)paramCoordinatorLayout, this.dragCallback); 
    int i = paramV.getTop();
    paramCoordinatorLayout.onLayoutChild((View)paramV, paramInt);
    this.parentWidth = paramCoordinatorLayout.getWidth();
    this.parentHeight = paramCoordinatorLayout.getHeight();
    int k = paramV.getHeight();
    this.childHeight = k;
    paramInt = this.parentHeight;
    int j = this.insetTop;
    if (paramInt - k < j)
      if (this.paddingTopSystemWindowInsets) {
        j = this.maxHeight;
        if (j != -1)
          paramInt = Math.min(paramInt, j); 
        this.childHeight = paramInt;
      } else {
        paramInt -= j;
        j = this.maxHeight;
        if (j != -1)
          paramInt = Math.min(paramInt, j); 
        this.childHeight = paramInt;
      }  
    j = this.parentHeight;
    k = this.childHeight;
    paramInt = 0;
    this.fitToContentsOffset = Math.max(0, j - k);
    calculateHalfExpandedOffset();
    calculateCollapsedOffset();
    j = this.state;
    if (j == 3) {
      ViewCompat.offsetTopAndBottom((View)paramV, getExpandedOffset());
    } else if (j == 6) {
      ViewCompat.offsetTopAndBottom((View)paramV, this.halfExpandedOffset);
    } else if (this.hideable && j == 5) {
      ViewCompat.offsetTopAndBottom((View)paramV, this.parentHeight);
    } else if (j == 4) {
      ViewCompat.offsetTopAndBottom((View)paramV, this.collapsedOffset);
    } else if (j == 1 || j == 2) {
      ViewCompat.offsetTopAndBottom((View)paramV, i - paramV.getTop());
    } 
    updateDrawableForTargetState(this.state, false);
    this.nestedScrollingChildRef = new WeakReference<>(findScrollingChild((View)paramV));
    while (paramInt < this.callbacks.size()) {
      ((BottomSheetCallback)this.callbacks.get(paramInt)).onLayout((View)paramV);
      paramInt++;
    } 
    return true;
  }
  
  public boolean onMeasureChild(CoordinatorLayout paramCoordinatorLayout, V paramV, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)paramV.getLayoutParams();
    paramV.measure(getChildMeasureSpec(paramInt1, paramCoordinatorLayout.getPaddingLeft() + paramCoordinatorLayout.getPaddingRight() + marginLayoutParams.leftMargin + marginLayoutParams.rightMargin + paramInt2, this.maxWidth, marginLayoutParams.width), getChildMeasureSpec(paramInt3, paramCoordinatorLayout.getPaddingTop() + paramCoordinatorLayout.getPaddingBottom() + marginLayoutParams.topMargin + marginLayoutParams.bottomMargin + paramInt4, this.maxHeight, marginLayoutParams.height));
    return true;
  }
  
  public boolean onNestedPreFling(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView, float paramFloat1, float paramFloat2) {
    boolean bool1 = isNestedScrollingCheckEnabled();
    boolean bool = false;
    null = bool;
    if (bool1) {
      WeakReference<View> weakReference = this.nestedScrollingChildRef;
      null = bool;
      if (weakReference != null) {
        null = bool;
        if (paramView == weakReference.get()) {
          if (this.state == 3 || this.draggableOnNestedScrollLastDragIgnored) {
            null = bool;
            return super.onNestedPreFling(paramCoordinatorLayout, (View)paramV, paramView, paramFloat1, paramFloat2) ? true : null;
          } 
        } else {
          return null;
        } 
      } else {
        return null;
      } 
    } else {
      return null;
    } 
    return true;
  }
  
  public void onNestedPreScroll(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView, int paramInt1, int paramInt2, int[] paramArrayOfint, int paramInt3) {
    if (paramInt3 == 1)
      return; 
    WeakReference<View> weakReference = this.nestedScrollingChildRef;
    if (weakReference != null) {
      View view = weakReference.get();
    } else {
      weakReference = null;
    } 
    if (isNestedScrollingCheckEnabled() && paramView != weakReference)
      return; 
    paramInt1 = paramV.getTop();
    paramInt3 = paramInt1 - paramInt2;
    if (paramInt2 > 0) {
      if (!this.nestedScrolled && !this.draggableOnNestedScroll && paramView == weakReference && paramView.canScrollVertically(1)) {
        this.draggableOnNestedScrollLastDragIgnored = true;
        return;
      } 
      if (paramInt3 < getExpandedOffset()) {
        paramInt1 -= getExpandedOffset();
        paramArrayOfint[1] = paramInt1;
        ViewCompat.offsetTopAndBottom((View)paramV, -paramInt1);
        setStateInternal(3);
      } else {
        if (!this.draggable)
          return; 
        paramArrayOfint[1] = paramInt2;
        ViewCompat.offsetTopAndBottom((View)paramV, -paramInt2);
        setStateInternal(1);
      } 
    } else if (paramInt2 < 0) {
      boolean bool = paramView.canScrollVertically(-1);
      if (!this.nestedScrolled && !this.draggableOnNestedScroll && paramView == weakReference && bool) {
        this.draggableOnNestedScrollLastDragIgnored = true;
        return;
      } 
      if (!bool)
        if (paramInt3 <= this.collapsedOffset || canBeHiddenByDragging()) {
          if (!this.draggable)
            return; 
          paramArrayOfint[1] = paramInt2;
          ViewCompat.offsetTopAndBottom((View)paramV, -paramInt2);
          setStateInternal(1);
        } else {
          paramInt1 -= this.collapsedOffset;
          paramArrayOfint[1] = paramInt1;
          ViewCompat.offsetTopAndBottom((View)paramV, -paramInt1);
          setStateInternal(4);
        }  
    } 
    dispatchOnSlide(paramV.getTop());
    this.lastNestedScrollDy = paramInt2;
    this.nestedScrolled = true;
    this.draggableOnNestedScrollLastDragIgnored = false;
  }
  
  public void onNestedScroll(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int[] paramArrayOfint) {}
  
  public void onRestoreInstanceState(CoordinatorLayout paramCoordinatorLayout, V paramV, Parcelable paramParcelable) {
    SavedState savedState = (SavedState)paramParcelable;
    super.onRestoreInstanceState(paramCoordinatorLayout, (View)paramV, savedState.getSuperState());
    restoreOptionalState(savedState);
    if (savedState.state == 1 || savedState.state == 2) {
      this.state = 4;
      this.lastStableState = 4;
      return;
    } 
    int i = savedState.state;
    this.state = i;
    this.lastStableState = i;
  }
  
  public Parcelable onSaveInstanceState(CoordinatorLayout paramCoordinatorLayout, V paramV) {
    return (Parcelable)new SavedState(super.onSaveInstanceState(paramCoordinatorLayout, (View)paramV), this);
  }
  
  public boolean onStartNestedScroll(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView1, View paramView2, int paramInt1, int paramInt2) {
    boolean bool = false;
    this.lastNestedScrollDy = 0;
    this.nestedScrolled = false;
    if ((paramInt1 & 0x2) != 0)
      bool = true; 
    return bool;
  }
  
  public void onStopNestedScroll(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView, int paramInt) {
    // Byte code:
    //   0: aload_2
    //   1: invokevirtual getTop : ()I
    //   4: istore #5
    //   6: aload_0
    //   7: invokevirtual getExpandedOffset : ()I
    //   10: istore #6
    //   12: iconst_3
    //   13: istore #4
    //   15: iload #5
    //   17: iload #6
    //   19: if_icmpne -> 28
    //   22: aload_0
    //   23: iconst_3
    //   24: invokevirtual setStateInternal : (I)V
    //   27: return
    //   28: aload_0
    //   29: invokevirtual isNestedScrollingCheckEnabled : ()Z
    //   32: ifeq -> 60
    //   35: aload_0
    //   36: getfield nestedScrollingChildRef : Ljava/lang/ref/WeakReference;
    //   39: astore_1
    //   40: aload_1
    //   41: ifnull -> 59
    //   44: aload_3
    //   45: aload_1
    //   46: invokevirtual get : ()Ljava/lang/Object;
    //   49: if_acmpne -> 59
    //   52: aload_0
    //   53: getfield nestedScrolled : Z
    //   56: ifne -> 60
    //   59: return
    //   60: aload_0
    //   61: getfield lastNestedScrollDy : I
    //   64: ifle -> 91
    //   67: aload_0
    //   68: getfield fitToContents : Z
    //   71: ifeq -> 77
    //   74: goto -> 273
    //   77: aload_2
    //   78: invokevirtual getTop : ()I
    //   81: aload_0
    //   82: getfield halfExpandedOffset : I
    //   85: if_icmple -> 273
    //   88: goto -> 269
    //   91: aload_0
    //   92: getfield hideable : Z
    //   95: ifeq -> 116
    //   98: aload_0
    //   99: aload_2
    //   100: aload_0
    //   101: invokespecial getYVelocity : ()F
    //   104: invokevirtual shouldHide : (Landroid/view/View;F)Z
    //   107: ifeq -> 116
    //   110: iconst_5
    //   111: istore #4
    //   113: goto -> 273
    //   116: aload_0
    //   117: getfield lastNestedScrollDy : I
    //   120: ifne -> 227
    //   123: aload_2
    //   124: invokevirtual getTop : ()I
    //   127: istore #5
    //   129: aload_0
    //   130: getfield fitToContents : Z
    //   133: ifeq -> 162
    //   136: iload #5
    //   138: aload_0
    //   139: getfield fitToContentsOffset : I
    //   142: isub
    //   143: invokestatic abs : (I)I
    //   146: iload #5
    //   148: aload_0
    //   149: getfield collapsedOffset : I
    //   152: isub
    //   153: invokestatic abs : (I)I
    //   156: if_icmpge -> 234
    //   159: goto -> 273
    //   162: aload_0
    //   163: getfield halfExpandedOffset : I
    //   166: istore #6
    //   168: iload #5
    //   170: iload #6
    //   172: if_icmpge -> 203
    //   175: iload #5
    //   177: iload #5
    //   179: aload_0
    //   180: getfield collapsedOffset : I
    //   183: isub
    //   184: invokestatic abs : (I)I
    //   187: if_icmpge -> 193
    //   190: goto -> 273
    //   193: aload_0
    //   194: invokevirtual shouldSkipHalfExpandedStateWhenDragging : ()Z
    //   197: ifeq -> 269
    //   200: goto -> 234
    //   203: iload #5
    //   205: iload #6
    //   207: isub
    //   208: invokestatic abs : (I)I
    //   211: iload #5
    //   213: aload_0
    //   214: getfield collapsedOffset : I
    //   217: isub
    //   218: invokestatic abs : (I)I
    //   221: if_icmpge -> 234
    //   224: goto -> 269
    //   227: aload_0
    //   228: getfield fitToContents : Z
    //   231: ifeq -> 240
    //   234: iconst_4
    //   235: istore #4
    //   237: goto -> 273
    //   240: aload_2
    //   241: invokevirtual getTop : ()I
    //   244: istore #4
    //   246: iload #4
    //   248: aload_0
    //   249: getfield halfExpandedOffset : I
    //   252: isub
    //   253: invokestatic abs : (I)I
    //   256: iload #4
    //   258: aload_0
    //   259: getfield collapsedOffset : I
    //   262: isub
    //   263: invokestatic abs : (I)I
    //   266: if_icmpge -> 234
    //   269: bipush #6
    //   271: istore #4
    //   273: aload_0
    //   274: aload_2
    //   275: iload #4
    //   277: iconst_0
    //   278: invokespecial startSettling : (Landroid/view/View;IZ)V
    //   281: aload_0
    //   282: iconst_0
    //   283: putfield nestedScrolled : Z
    //   286: return
  }
  
  public boolean onTouchEvent(CoordinatorLayout paramCoordinatorLayout, V paramV, MotionEvent paramMotionEvent) {
    if (!paramV.isShown())
      return false; 
    int i = paramMotionEvent.getActionMasked();
    if (this.state == 1 && i == 0)
      return true; 
    if (shouldHandleDraggingWithHelper())
      this.viewDragHelper.processTouchEvent(paramMotionEvent); 
    if (i == 0)
      reset(); 
    if (this.velocityTracker == null)
      this.velocityTracker = VelocityTracker.obtain(); 
    this.velocityTracker.addMovement(paramMotionEvent);
    if (shouldHandleDraggingWithHelper() && i == 2 && !this.ignoreEvents && Math.abs(this.initialY - paramMotionEvent.getY()) > this.viewDragHelper.getTouchSlop())
      this.viewDragHelper.captureChildView((View)paramV, paramMotionEvent.getPointerId(paramMotionEvent.getActionIndex())); 
    return this.ignoreEvents ^ true;
  }
  
  public void removeBottomSheetCallback(BottomSheetCallback paramBottomSheetCallback) {
    this.callbacks.remove(paramBottomSheetCallback);
  }
  
  void setAccessibilityDelegateView(View paramView) {
    if (paramView == null) {
      WeakReference<View> weakReference = this.accessibilityDelegateViewRef;
      if (weakReference != null) {
        clearAccessibilityAction(weakReference.get(), 1);
        this.accessibilityDelegateViewRef = null;
        return;
      } 
    } 
    this.accessibilityDelegateViewRef = new WeakReference<>(paramView);
    updateAccessibilityActions(paramView, 1);
  }
  
  @Deprecated
  public void setBottomSheetCallback(BottomSheetCallback paramBottomSheetCallback) {
    Log.w("BottomSheetBehavior", "BottomSheetBehavior now supports multiple callbacks. `setBottomSheetCallback()` removes all existing callbacks, including ones set internally by library authors, which may result in unintended behavior. This may change in the future. Please use `addBottomSheetCallback()` and `removeBottomSheetCallback()` instead to set your own callbacks.");
    this.callbacks.clear();
    if (paramBottomSheetCallback != null)
      this.callbacks.add(paramBottomSheetCallback); 
  }
  
  void setDragHandleView(BottomSheetDragHandleView paramBottomSheetDragHandleView) {
    if (paramBottomSheetDragHandleView != null) {
      WeakReference<BottomSheetDragHandleView> weakReference = new WeakReference<>(paramBottomSheetDragHandleView);
    } else {
      paramBottomSheetDragHandleView = null;
    } 
    this.dragHandleViewRef = (WeakReference<View>)paramBottomSheetDragHandleView;
  }
  
  public void setDraggable(boolean paramBoolean) {
    this.draggable = paramBoolean;
  }
  
  public void setDraggableOnNestedScroll(boolean paramBoolean) {
    this.draggableOnNestedScroll = paramBoolean;
  }
  
  public void setExpandedOffset(int paramInt) {
    if (paramInt >= 0) {
      this.expandedOffset = paramInt;
      updateDrawableForTargetState(this.state, true);
      return;
    } 
    throw new IllegalArgumentException("offset must be greater than or equal to 0");
  }
  
  public void setFitToContents(boolean paramBoolean) {
    int i;
    if (this.fitToContents == paramBoolean)
      return; 
    this.fitToContents = paramBoolean;
    if (this.viewRef != null)
      calculateCollapsedOffset(); 
    if (this.fitToContents && this.state == 6) {
      i = 3;
    } else {
      i = this.state;
    } 
    setStateInternal(i);
    updateDrawableForTargetState(this.state, true);
    updateAccessibilityActions();
  }
  
  public void setGestureInsetBottomIgnored(boolean paramBoolean) {
    this.gestureInsetBottomIgnored = paramBoolean;
  }
  
  public void setHalfExpandedRatio(float paramFloat) {
    if (paramFloat > 0.0F && paramFloat < 1.0F) {
      this.halfExpandedRatio = paramFloat;
      if (this.viewRef != null)
        calculateHalfExpandedOffset(); 
      return;
    } 
    throw new IllegalArgumentException("ratio must be a float value between 0 and 1");
  }
  
  public void setHideFriction(float paramFloat) {
    this.hideFriction = paramFloat;
  }
  
  public void setHideable(boolean paramBoolean) {
    if (this.hideable != paramBoolean) {
      this.hideable = paramBoolean;
      if (!paramBoolean && this.state == 5)
        setState(4); 
      updateAccessibilityActions();
    } 
  }
  
  public void setHideableInternal(boolean paramBoolean) {
    this.hideable = paramBoolean;
  }
  
  public void setMaxHeight(int paramInt) {
    this.maxHeight = paramInt;
  }
  
  public void setMaxWidth(int paramInt) {
    this.maxWidth = paramInt;
  }
  
  public void setPeekHeight(int paramInt) {
    setPeekHeight(paramInt, false);
  }
  
  public final void setPeekHeight(int paramInt, boolean paramBoolean) {
    if (paramInt == -1) {
      if (!this.peekHeightAuto) {
        this.peekHeightAuto = true;
      } else {
        return;
      } 
    } else if (this.peekHeightAuto || this.peekHeight != paramInt) {
      this.peekHeightAuto = false;
      this.peekHeight = Math.max(0, paramInt);
    } else {
      return;
    } 
    updatePeekHeight(paramBoolean);
  }
  
  public void setSaveFlags(int paramInt) {
    this.saveFlags = paramInt;
  }
  
  public void setShouldRemoveExpandedCorners(boolean paramBoolean) {
    if (this.shouldRemoveExpandedCorners != paramBoolean) {
      this.shouldRemoveExpandedCorners = paramBoolean;
      updateDrawableForTargetState(getState(), true);
    } 
  }
  
  public void setSignificantVelocityThreshold(int paramInt) {
    this.significantVelocityThreshold = paramInt;
  }
  
  public void setSkipCollapsed(boolean paramBoolean) {
    this.skipCollapsed = paramBoolean;
  }
  
  public void setState(int paramInt) {
    final int finalState;
    if (paramInt == 1 || paramInt == 2) {
      String str;
      StringBuilder stringBuilder = new StringBuilder("STATE_");
      if (paramInt == 1) {
        str = "DRAGGING";
      } else {
        str = "SETTLING";
      } 
      throw new IllegalArgumentException(stringBuilder.append(str).append(" should not be set externally.").toString());
    } 
    if (!this.hideable && paramInt == 5) {
      Log.w("BottomSheetBehavior", "Cannot set state: " + paramInt);
      return;
    } 
    if (paramInt == 6 && this.fitToContents && getTopOffsetForState(paramInt) <= this.fitToContentsOffset) {
      i = 3;
    } else {
      i = paramInt;
    } 
    WeakReference<V> weakReference = this.viewRef;
    if (weakReference == null || weakReference.get() == null) {
      setStateInternal(paramInt);
      return;
    } 
    final View child = (View)this.viewRef.get();
    runAfterLayout((V)view, new Runnable() {
          final BottomSheetBehavior this$0;
          
          final View val$child;
          
          final int val$finalState;
          
          public void run() {
            BottomSheetBehavior.this.startSettling(child, finalState, false);
          }
        });
  }
  
  void setStateInternal(int paramInt) {
    if (this.state == paramInt)
      return; 
    this.state = paramInt;
    if (paramInt == 4 || paramInt == 3 || paramInt == 6 || (this.hideable && paramInt == 5))
      this.lastStableState = paramInt; 
    WeakReference<V> weakReference = this.viewRef;
    if (weakReference == null)
      return; 
    View view = (View)weakReference.get();
    if (view == null)
      return; 
    byte b = 0;
    if (paramInt == 3) {
      updateImportantForAccessibility(true);
    } else if (paramInt == 6 || paramInt == 5 || paramInt == 4) {
      updateImportantForAccessibility(false);
    } 
    updateDrawableForTargetState(paramInt, true);
    while (b < this.callbacks.size()) {
      ((BottomSheetCallback)this.callbacks.get(b)).onStateChanged(view, paramInt);
      b++;
    } 
    updateAccessibilityActions();
  }
  
  public void setUpdateImportantForAccessibilityOnSiblings(boolean paramBoolean) {
    this.updateImportantForAccessibilityOnSiblings = paramBoolean;
  }
  
  public boolean shouldExpandOnUpwardDrag(long paramLong, float paramFloat) {
    return false;
  }
  
  boolean shouldHide(View paramView, float paramFloat) {
    boolean bool1 = this.skipCollapsed;
    boolean bool = true;
    if (bool1)
      return true; 
    if (!isHideableWhenDragging())
      return false; 
    if (paramView.getTop() < this.collapsedOffset)
      return false; 
    int i = calculatePeekHeight();
    if (Math.abs(paramView.getTop() + paramFloat * this.hideFriction - this.collapsedOffset) / i <= 0.5F)
      bool = false; 
    return bool;
  }
  
  public boolean shouldSkipHalfExpandedStateWhenDragging() {
    return false;
  }
  
  public boolean shouldSkipSmoothAnimation() {
    return true;
  }
  
  public void startBackProgress(BackEventCompat paramBackEventCompat) {
    MaterialBottomContainerBackHelper materialBottomContainerBackHelper = this.bottomContainerBackHelper;
    if (materialBottomContainerBackHelper == null)
      return; 
    materialBottomContainerBackHelper.startBackProgress(paramBackEventCompat);
  }
  
  public void updateBackProgress(BackEventCompat paramBackEventCompat) {
    MaterialBottomContainerBackHelper materialBottomContainerBackHelper = this.bottomContainerBackHelper;
    if (materialBottomContainerBackHelper == null)
      return; 
    materialBottomContainerBackHelper.updateBackProgress(paramBackEventCompat);
  }
  
  public static abstract class BottomSheetCallback {
    void onLayout(View param1View) {}
    
    public abstract void onSlide(View param1View, float param1Float);
    
    public abstract void onStateChanged(View param1View, int param1Int);
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface SaveFlags {}
  
  protected static class SavedState extends AbsSavedState {
    public static final Parcelable.Creator<SavedState> CREATOR = (Parcelable.Creator<SavedState>)new Parcelable.ClassLoaderCreator<SavedState>() {
        public BottomSheetBehavior.SavedState createFromParcel(Parcel param2Parcel) {
          return new BottomSheetBehavior.SavedState(param2Parcel, null);
        }
        
        public BottomSheetBehavior.SavedState createFromParcel(Parcel param2Parcel, ClassLoader param2ClassLoader) {
          return new BottomSheetBehavior.SavedState(param2Parcel, param2ClassLoader);
        }
        
        public BottomSheetBehavior.SavedState[] newArray(int param2Int) {
          return new BottomSheetBehavior.SavedState[param2Int];
        }
      };
    
    boolean fitToContents;
    
    boolean hideable;
    
    int peekHeight;
    
    boolean skipCollapsed;
    
    final int state;
    
    public SavedState(Parcel param1Parcel) {
      this(param1Parcel, (ClassLoader)null);
    }
    
    public SavedState(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      super(param1Parcel, param1ClassLoader);
      this.state = param1Parcel.readInt();
      this.peekHeight = param1Parcel.readInt();
      int i = param1Parcel.readInt();
      boolean bool2 = false;
      if (i == 1) {
        bool1 = true;
      } else {
        bool1 = false;
      } 
      this.fitToContents = bool1;
      if (param1Parcel.readInt() == 1) {
        bool1 = true;
      } else {
        bool1 = false;
      } 
      this.hideable = bool1;
      boolean bool1 = bool2;
      if (param1Parcel.readInt() == 1)
        bool1 = true; 
      this.skipCollapsed = bool1;
    }
    
    @Deprecated
    public SavedState(Parcelable param1Parcelable, int param1Int) {
      super(param1Parcelable);
      this.state = param1Int;
    }
    
    public SavedState(Parcelable param1Parcelable, BottomSheetBehavior<?> param1BottomSheetBehavior) {
      super(param1Parcelable);
      this.state = param1BottomSheetBehavior.state;
      this.peekHeight = param1BottomSheetBehavior.peekHeight;
      this.fitToContents = param1BottomSheetBehavior.fitToContents;
      this.hideable = param1BottomSheetBehavior.hideable;
      this.skipCollapsed = param1BottomSheetBehavior.skipCollapsed;
    }
    
    public void writeToParcel(Parcel param1Parcel, int param1Int) {
      super.writeToParcel(param1Parcel, param1Int);
      param1Parcel.writeInt(this.state);
      param1Parcel.writeInt(this.peekHeight);
      param1Parcel.writeInt(this.fitToContents);
      param1Parcel.writeInt(this.hideable);
      param1Parcel.writeInt(this.skipCollapsed);
    }
  }
  
  class null implements Parcelable.ClassLoaderCreator<SavedState> {
    public BottomSheetBehavior.SavedState createFromParcel(Parcel param1Parcel) {
      return new BottomSheetBehavior.SavedState(param1Parcel, null);
    }
    
    public BottomSheetBehavior.SavedState createFromParcel(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      return new BottomSheetBehavior.SavedState(param1Parcel, param1ClassLoader);
    }
    
    public BottomSheetBehavior.SavedState[] newArray(int param1Int) {
      return new BottomSheetBehavior.SavedState[param1Int];
    }
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface StableState {}
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface State {}
  
  private class StateSettlingTracker {
    private final Runnable continueSettlingRunnable = new Runnable() {
        final BottomSheetBehavior.StateSettlingTracker this$1;
        
        public void run() {
          BottomSheetBehavior.StateSettlingTracker.access$1702(BottomSheetBehavior.StateSettlingTracker.this, false);
          if (BottomSheetBehavior.this.viewDragHelper != null && BottomSheetBehavior.this.viewDragHelper.continueSettling(true)) {
            BottomSheetBehavior.StateSettlingTracker stateSettlingTracker = BottomSheetBehavior.StateSettlingTracker.this;
            stateSettlingTracker.continueSettlingToState(stateSettlingTracker.targetState);
          } else if (BottomSheetBehavior.this.state == 2) {
            BottomSheetBehavior.this.setStateInternal(BottomSheetBehavior.StateSettlingTracker.this.targetState);
          } 
        }
      };
    
    private boolean isContinueSettlingRunnablePosted;
    
    private int targetState;
    
    final BottomSheetBehavior this$0;
    
    private StateSettlingTracker() {}
    
    void continueSettlingToState(int param1Int) {
      if (BottomSheetBehavior.this.viewRef != null && BottomSheetBehavior.this.viewRef.get() != null) {
        this.targetState = param1Int;
        if (!this.isContinueSettlingRunnablePosted) {
          ((View)BottomSheetBehavior.this.viewRef.get()).postOnAnimation(this.continueSettlingRunnable);
          this.isContinueSettlingRunnablePosted = true;
        } 
      } 
    }
  }
  
  class null implements Runnable {
    final BottomSheetBehavior.StateSettlingTracker this$1;
    
    public void run() {
      BottomSheetBehavior.StateSettlingTracker.access$1702(this.this$1, false);
      if (BottomSheetBehavior.this.viewDragHelper != null && BottomSheetBehavior.this.viewDragHelper.continueSettling(true)) {
        BottomSheetBehavior.StateSettlingTracker stateSettlingTracker = this.this$1;
        stateSettlingTracker.continueSettlingToState(stateSettlingTracker.targetState);
      } else if (BottomSheetBehavior.this.state == 2) {
        BottomSheetBehavior.this.setStateInternal(this.this$1.targetState);
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\bottomsheet\BottomSheetBehavior.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */