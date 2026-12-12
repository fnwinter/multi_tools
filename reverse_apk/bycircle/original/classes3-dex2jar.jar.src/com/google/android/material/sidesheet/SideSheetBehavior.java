package com.google.android.material.sidesheet;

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
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import androidx.activity.BackEventCompat;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.math.MathUtils;
import androidx.core.view.ViewCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import androidx.core.view.accessibility.AccessibilityViewCommand;
import androidx.customview.view.AbsSavedState;
import androidx.customview.widget.ViewDragHelper;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.motion.MaterialSideContainerBackHelper;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.ShapeAppearanceModel;
import java.lang.ref.WeakReference;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Set;

public class SideSheetBehavior<V extends View> extends CoordinatorLayout.Behavior<V> implements Sheet<SideSheetCallback> {
  private static final int DEFAULT_ACCESSIBILITY_PANE_TITLE = R.string.side_sheet_accessibility_pane_title;
  
  private static final int DEF_STYLE_RES = R.style.Widget_Material3_SideSheet;
  
  private static final float HIDE_FRICTION = 0.1F;
  
  private static final float HIDE_THRESHOLD = 0.5F;
  
  private static final int NO_MAX_SIZE = -1;
  
  static final int SIGNIFICANT_VEL_THRESHOLD = 500;
  
  private ColorStateList backgroundTint;
  
  private final Set<SideSheetCallback> callbacks = new LinkedHashSet<>();
  
  private int childWidth;
  
  private int coplanarSiblingViewId = -1;
  
  private WeakReference<View> coplanarSiblingViewRef;
  
  private final ViewDragHelper.Callback dragCallback = new ViewDragHelper.Callback() {
      final SideSheetBehavior this$0;
      
      public int clampViewPositionHorizontal(View param1View, int param1Int1, int param1Int2) {
        return MathUtils.clamp(param1Int1, SideSheetBehavior.this.sheetDelegate.getMinViewPositionHorizontal(), SideSheetBehavior.this.sheetDelegate.getMaxViewPositionHorizontal());
      }
      
      public int clampViewPositionVertical(View param1View, int param1Int1, int param1Int2) {
        return param1View.getTop();
      }
      
      public int getViewHorizontalDragRange(View param1View) {
        return SideSheetBehavior.this.childWidth + SideSheetBehavior.this.getInnerMargin();
      }
      
      public void onViewDragStateChanged(int param1Int) {
        if (param1Int == 1 && SideSheetBehavior.this.draggable)
          SideSheetBehavior.this.setStateInternal(1); 
      }
      
      public void onViewPositionChanged(View param1View, int param1Int1, int param1Int2, int param1Int3, int param1Int4) {
        View view = SideSheetBehavior.this.getCoplanarSiblingView();
        if (view != null) {
          ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)view.getLayoutParams();
          if (marginLayoutParams != null) {
            SideSheetBehavior.this.sheetDelegate.updateCoplanarSiblingLayoutParams(marginLayoutParams, param1View.getLeft(), param1View.getRight());
            view.setLayoutParams((ViewGroup.LayoutParams)marginLayoutParams);
          } 
        } 
        SideSheetBehavior.this.dispatchOnSlide(param1View, param1Int1);
      }
      
      public void onViewReleased(View param1View, float param1Float1, float param1Float2) {
        int i = SideSheetBehavior.this.calculateTargetStateOnViewReleased(param1View, param1Float1, param1Float2);
        SideSheetBehavior sideSheetBehavior = SideSheetBehavior.this;
        sideSheetBehavior.startSettling(param1View, i, sideSheetBehavior.shouldSkipSmoothAnimation());
      }
      
      public boolean tryCaptureView(View param1View, int param1Int) {
        param1Int = SideSheetBehavior.this.state;
        boolean bool2 = false;
        if (param1Int == 1)
          return false; 
        boolean bool1 = bool2;
        if (SideSheetBehavior.this.viewRef != null) {
          bool1 = bool2;
          if (SideSheetBehavior.this.viewRef.get() == param1View)
            bool1 = true; 
        } 
        return bool1;
      }
    };
  
  private boolean draggable = true;
  
  private float elevation;
  
  private float hideFriction = 0.1F;
  
  private boolean ignoreEvents;
  
  private int initialX;
  
  private int innerMargin;
  
  private int lastStableState = 5;
  
  private MaterialShapeDrawable materialShapeDrawable;
  
  private float maximumVelocity;
  
  private int parentInnerEdge;
  
  private int parentWidth;
  
  private ShapeAppearanceModel shapeAppearanceModel;
  
  private SheetDelegate sheetDelegate;
  
  private MaterialSideContainerBackHelper sideContainerBackHelper;
  
  private int state = 5;
  
  private final StateSettlingTracker stateSettlingTracker = new StateSettlingTracker();
  
  private VelocityTracker velocityTracker;
  
  private ViewDragHelper viewDragHelper;
  
  private WeakReference<V> viewRef;
  
  public SideSheetBehavior() {}
  
  public SideSheetBehavior(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.SideSheetBehavior_Layout);
    if (typedArray.hasValue(R.styleable.SideSheetBehavior_Layout_backgroundTint))
      this.backgroundTint = MaterialResources.getColorStateList(paramContext, typedArray, R.styleable.SideSheetBehavior_Layout_backgroundTint); 
    if (typedArray.hasValue(R.styleable.SideSheetBehavior_Layout_shapeAppearance))
      this.shapeAppearanceModel = ShapeAppearanceModel.builder(paramContext, paramAttributeSet, 0, DEF_STYLE_RES).build(); 
    if (typedArray.hasValue(R.styleable.SideSheetBehavior_Layout_coplanarSiblingViewId))
      setCoplanarSiblingViewId(typedArray.getResourceId(R.styleable.SideSheetBehavior_Layout_coplanarSiblingViewId, -1)); 
    createMaterialShapeDrawableIfNeeded(paramContext);
    this.elevation = typedArray.getDimension(R.styleable.SideSheetBehavior_Layout_android_elevation, -1.0F);
    setDraggable(typedArray.getBoolean(R.styleable.SideSheetBehavior_Layout_behavior_draggable, true));
    typedArray.recycle();
    this.maximumVelocity = ViewConfiguration.get(paramContext).getScaledMaximumFlingVelocity();
  }
  
  private int calculateCurrentOffset(int paramInt, V paramV) {
    int i = this.state;
    if (i != 1 && i != 2) {
      if (i != 3) {
        if (i == 5) {
          paramInt = this.sheetDelegate.getHiddenOffset();
        } else {
          throw new IllegalStateException("Unexpected value: " + this.state);
        } 
      } else {
        paramInt = 0;
      } 
    } else {
      paramInt -= this.sheetDelegate.<V>getOuterEdge(paramV);
    } 
    return paramInt;
  }
  
  private float calculateDragDistance(float paramFloat1, float paramFloat2) {
    return Math.abs(paramFloat1 - paramFloat2);
  }
  
  private int calculateTargetStateOnViewReleased(View paramView, float paramFloat1, float paramFloat2) {
    boolean bool = isExpandingOutwards(paramFloat1);
    byte b = 3;
    if (!bool)
      if (shouldHide(paramView, paramFloat1)) {
        if (this.sheetDelegate.isSwipeSignificant(paramFloat1, paramFloat2) || this.sheetDelegate.isReleasedCloseToInnerEdge(paramView))
          b = 5; 
      } else {
        if (paramFloat1 == 0.0F || !SheetUtils.isSwipeMostlyHorizontal(paramFloat1, paramFloat2)) {
          int i = paramView.getLeft();
          if (Math.abs(i - getExpandedOffset()) < Math.abs(i - this.sheetDelegate.getHiddenOffset()))
            return b; 
        } 
        b = 5;
      }  
    return b;
  }
  
  private void clearCoplanarSiblingView() {
    WeakReference<View> weakReference = this.coplanarSiblingViewRef;
    if (weakReference != null)
      weakReference.clear(); 
    this.coplanarSiblingViewRef = null;
  }
  
  private AccessibilityViewCommand createAccessibilityViewCommandForState(int paramInt) {
    return new SideSheetBehavior$$ExternalSyntheticLambda1(this, paramInt);
  }
  
  private void createMaterialShapeDrawableIfNeeded(Context paramContext) {
    if (this.shapeAppearanceModel == null)
      return; 
    MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable(this.shapeAppearanceModel);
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
  
  private void dispatchOnSlide(View paramView, int paramInt) {
    if (!this.callbacks.isEmpty()) {
      float f = this.sheetDelegate.calculateSlideOffset(paramInt);
      Iterator<SideSheetCallback> iterator = this.callbacks.iterator();
      while (iterator.hasNext())
        ((SheetCallback)iterator.next()).onSlide(paramView, f); 
    } 
  }
  
  private void ensureAccessibilityPaneTitleIsSet(View paramView) {
    if (ViewCompat.getAccessibilityPaneTitle(paramView) == null)
      ViewCompat.setAccessibilityPaneTitle(paramView, paramView.getResources().getString(DEFAULT_ACCESSIBILITY_PANE_TITLE)); 
  }
  
  public static <V extends View> SideSheetBehavior<V> from(V paramV) {
    ViewGroup.LayoutParams layoutParams = paramV.getLayoutParams();
    if (layoutParams instanceof CoordinatorLayout.LayoutParams) {
      CoordinatorLayout.Behavior behavior = ((CoordinatorLayout.LayoutParams)layoutParams).getBehavior();
      if (behavior instanceof SideSheetBehavior)
        return (SideSheetBehavior<V>)behavior; 
      throw new IllegalArgumentException("The view is not associated with SideSheetBehavior");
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
  
  private ValueAnimator.AnimatorUpdateListener getCoplanarFinishAnimatorUpdateListener() {
    View view = getCoplanarSiblingView();
    if (view == null)
      return null; 
    ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)view.getLayoutParams();
    return (marginLayoutParams == null) ? null : new SideSheetBehavior$$ExternalSyntheticLambda2(this, marginLayoutParams, this.sheetDelegate.getCoplanarSiblingAdjacentMargin(marginLayoutParams), view);
  }
  
  private int getGravityFromSheetEdge() {
    SheetDelegate sheetDelegate = this.sheetDelegate;
    byte b2 = 5;
    byte b1 = b2;
    if (sheetDelegate != null)
      if (sheetDelegate.getSheetEdge() == 0) {
        b1 = b2;
      } else {
        b1 = 3;
      }  
    return b1;
  }
  
  private CoordinatorLayout.LayoutParams getViewLayoutParams() {
    WeakReference<V> weakReference = this.viewRef;
    if (weakReference != null) {
      View view = (View)weakReference.get();
      if (view != null && view.getLayoutParams() instanceof CoordinatorLayout.LayoutParams)
        return (CoordinatorLayout.LayoutParams)view.getLayoutParams(); 
    } 
    return null;
  }
  
  private boolean hasLeftMargin() {
    boolean bool;
    CoordinatorLayout.LayoutParams layoutParams = getViewLayoutParams();
    if (layoutParams != null && layoutParams.leftMargin > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean hasRightMargin() {
    boolean bool;
    CoordinatorLayout.LayoutParams layoutParams = getViewLayoutParams();
    if (layoutParams != null && layoutParams.rightMargin > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean isDraggedFarEnough(MotionEvent paramMotionEvent) {
    boolean bool1 = shouldHandleDraggingWithHelper();
    boolean bool = false;
    if (!bool1)
      return false; 
    if (calculateDragDistance(this.initialX, paramMotionEvent.getX()) > this.viewDragHelper.getTouchSlop())
      bool = true; 
    return bool;
  }
  
  private boolean isExpandingOutwards(float paramFloat) {
    return this.sheetDelegate.isExpandingOutwards(paramFloat);
  }
  
  private boolean isLayingOut(V paramV) {
    boolean bool;
    ViewParent viewParent = paramV.getParent();
    if (viewParent != null && viewParent.isLayoutRequested() && paramV.isAttachedToWindow()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean isSettling(View paramView, int paramInt, boolean paramBoolean) {
    paramInt = getOuterEdgeOffsetForState(paramInt);
    ViewDragHelper viewDragHelper = getViewDragHelper();
    if (viewDragHelper != null && (paramBoolean ? viewDragHelper.settleCapturedViewAt(paramInt, paramView.getTop()) : viewDragHelper.smoothSlideViewTo(paramView, paramInt, paramView.getTop()))) {
      paramBoolean = true;
    } else {
      paramBoolean = false;
    } 
    return paramBoolean;
  }
  
  private void maybeAssignCoplanarSiblingViewBasedId(CoordinatorLayout paramCoordinatorLayout) {
    if (this.coplanarSiblingViewRef == null) {
      int i = this.coplanarSiblingViewId;
      if (i != -1) {
        View view = paramCoordinatorLayout.findViewById(i);
        if (view != null)
          this.coplanarSiblingViewRef = new WeakReference<>(view); 
      } 
    } 
  }
  
  private void replaceAccessibilityActionForState(V paramV, AccessibilityNodeInfoCompat.AccessibilityActionCompat paramAccessibilityActionCompat, int paramInt) {
    ViewCompat.replaceAccessibilityAction((View)paramV, paramAccessibilityActionCompat, null, createAccessibilityViewCommandForState(paramInt));
  }
  
  private void resetVelocity() {
    VelocityTracker velocityTracker = this.velocityTracker;
    if (velocityTracker != null) {
      velocityTracker.recycle();
      this.velocityTracker = null;
    } 
  }
  
  private void runAfterLayout(V paramV, Runnable paramRunnable) {
    if (isLayingOut(paramV)) {
      paramV.post(paramRunnable);
    } else {
      paramRunnable.run();
    } 
  }
  
  private void setSheetEdge(int paramInt) {
    SheetDelegate sheetDelegate = this.sheetDelegate;
    if (sheetDelegate == null || sheetDelegate.getSheetEdge() != paramInt) {
      if (paramInt == 0) {
        this.sheetDelegate = new RightSheetDelegate(this);
        if (this.shapeAppearanceModel != null && !hasRightMargin()) {
          ShapeAppearanceModel.Builder builder = this.shapeAppearanceModel.toBuilder();
          builder.setTopRightCornerSize(0.0F).setBottomRightCornerSize(0.0F);
          updateMaterialShapeDrawable(builder.build());
        } 
        return;
      } 
      if (paramInt == 1) {
        this.sheetDelegate = new LeftSheetDelegate(this);
        if (this.shapeAppearanceModel != null && !hasLeftMargin()) {
          ShapeAppearanceModel.Builder builder = this.shapeAppearanceModel.toBuilder();
          builder.setTopLeftCornerSize(0.0F).setBottomLeftCornerSize(0.0F);
          updateMaterialShapeDrawable(builder.build());
        } 
        return;
      } 
      throw new IllegalArgumentException("Invalid sheet edge position value: " + paramInt + ". Must be 0 or 1.");
    } 
  }
  
  private void setSheetEdge(V paramV, int paramInt) {
    if (Gravity.getAbsoluteGravity(((CoordinatorLayout.LayoutParams)paramV.getLayoutParams()).gravity, paramInt) == 3) {
      paramInt = 1;
    } else {
      paramInt = 0;
    } 
    setSheetEdge(paramInt);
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
  
  private boolean shouldInterceptTouchEvent(V paramV) {
    boolean bool;
    if ((paramV.isShown() || ViewCompat.getAccessibilityPaneTitle((View)paramV) != null) && this.draggable) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void startSettling(View paramView, int paramInt, boolean paramBoolean) {
    if (isSettling(paramView, paramInt, paramBoolean)) {
      setStateInternal(2);
      this.stateSettlingTracker.continueSettlingToState(paramInt);
    } else {
      setStateInternal(paramInt);
    } 
  }
  
  private void updateAccessibilityActions() {
    WeakReference<V> weakReference = this.viewRef;
    if (weakReference == null)
      return; 
    View view = (View)weakReference.get();
    if (view == null)
      return; 
    ViewCompat.removeAccessibilityAction(view, 262144);
    ViewCompat.removeAccessibilityAction(view, 1048576);
    if (this.state != 5)
      replaceAccessibilityActionForState((V)view, AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_DISMISS, 5); 
    if (this.state != 3)
      replaceAccessibilityActionForState((V)view, AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_EXPAND, 3); 
  }
  
  private void updateCoplanarSiblingBackProgress() {
    WeakReference<V> weakReference = this.viewRef;
    if (weakReference != null && weakReference.get() != null) {
      View view1 = (View)this.viewRef.get();
      View view2 = getCoplanarSiblingView();
      if (view2 == null)
        return; 
      ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)view2.getLayoutParams();
      if (marginLayoutParams == null)
        return; 
      int i = (int)(this.childWidth * view1.getScaleX() + this.innerMargin);
      this.sheetDelegate.updateCoplanarSiblingAdjacentMargin(marginLayoutParams, i);
      view2.requestLayout();
    } 
  }
  
  private void updateMaterialShapeDrawable(ShapeAppearanceModel paramShapeAppearanceModel) {
    MaterialShapeDrawable materialShapeDrawable = this.materialShapeDrawable;
    if (materialShapeDrawable != null)
      materialShapeDrawable.setShapeAppearanceModel(paramShapeAppearanceModel); 
  }
  
  private void updateSheetVisibility(View paramView) {
    boolean bool;
    if (this.state == 5) {
      bool = true;
    } else {
      bool = false;
    } 
    if (paramView.getVisibility() != bool)
      paramView.setVisibility(bool); 
  }
  
  public void addCallback(SideSheetCallback paramSideSheetCallback) {
    this.callbacks.add(paramSideSheetCallback);
  }
  
  public void cancelBackProgress() {
    MaterialSideContainerBackHelper materialSideContainerBackHelper = this.sideContainerBackHelper;
    if (materialSideContainerBackHelper == null)
      return; 
    materialSideContainerBackHelper.cancelBackProgress();
  }
  
  public void expand() {
    setState(3);
  }
  
  MaterialSideContainerBackHelper getBackHelper() {
    return this.sideContainerBackHelper;
  }
  
  int getChildWidth() {
    return this.childWidth;
  }
  
  public View getCoplanarSiblingView() {
    WeakReference<View> weakReference = this.coplanarSiblingViewRef;
    if (weakReference != null) {
      View view = weakReference.get();
    } else {
      weakReference = null;
    } 
    return (View)weakReference;
  }
  
  public int getExpandedOffset() {
    return this.sheetDelegate.getExpandedOffset();
  }
  
  public float getHideFriction() {
    return this.hideFriction;
  }
  
  float getHideThreshold() {
    return 0.5F;
  }
  
  int getInnerMargin() {
    return this.innerMargin;
  }
  
  public int getLastStableState() {
    return this.lastStableState;
  }
  
  int getOuterEdgeOffsetForState(int paramInt) {
    if (paramInt != 3) {
      if (paramInt == 5)
        return this.sheetDelegate.getHiddenOffset(); 
      throw new IllegalArgumentException("Invalid state to get outer edge offset: " + paramInt);
    } 
    return getExpandedOffset();
  }
  
  int getParentInnerEdge() {
    return this.parentInnerEdge;
  }
  
  int getParentWidth() {
    return this.parentWidth;
  }
  
  int getSignificantVelocityThreshold() {
    return 500;
  }
  
  public int getState() {
    return this.state;
  }
  
  ViewDragHelper getViewDragHelper() {
    return this.viewDragHelper;
  }
  
  float getXVelocity() {
    VelocityTracker velocityTracker = this.velocityTracker;
    if (velocityTracker == null)
      return 0.0F; 
    velocityTracker.computeCurrentVelocity(1000, this.maximumVelocity);
    return this.velocityTracker.getXVelocity();
  }
  
  public void handleBackInvoked() {
    MaterialSideContainerBackHelper materialSideContainerBackHelper = this.sideContainerBackHelper;
    if (materialSideContainerBackHelper == null)
      return; 
    BackEventCompat backEventCompat = materialSideContainerBackHelper.onHandleBackInvoked();
    if (backEventCompat == null || Build.VERSION.SDK_INT < 34) {
      setState(5);
      return;
    } 
    this.sideContainerBackHelper.finishBackProgress(backEventCompat, getGravityFromSheetEdge(), (Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final SideSheetBehavior this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            SideSheetBehavior.this.setStateInternal(5);
            if (SideSheetBehavior.this.viewRef != null && SideSheetBehavior.this.viewRef.get() != null)
              ((View)SideSheetBehavior.this.viewRef.get()).requestLayout(); 
          }
        },  getCoplanarFinishAnimatorUpdateListener());
  }
  
  public void hide() {
    setState(5);
  }
  
  public boolean isDraggable() {
    return this.draggable;
  }
  
  public void onAttachedToLayoutParams(CoordinatorLayout.LayoutParams paramLayoutParams) {
    super.onAttachedToLayoutParams(paramLayoutParams);
    this.viewRef = null;
    this.viewDragHelper = null;
    this.sideContainerBackHelper = null;
  }
  
  public void onDetachedFromLayoutParams() {
    super.onDetachedFromLayoutParams();
    this.viewRef = null;
    this.viewDragHelper = null;
    this.sideContainerBackHelper = null;
  }
  
  public boolean onInterceptTouchEvent(CoordinatorLayout paramCoordinatorLayout, V paramV, MotionEvent paramMotionEvent) {
    boolean bool = shouldInterceptTouchEvent(paramV);
    null = true;
    if (!bool) {
      this.ignoreEvents = true;
      return false;
    } 
    int i = paramMotionEvent.getActionMasked();
    if (i == 0)
      resetVelocity(); 
    if (this.velocityTracker == null)
      this.velocityTracker = VelocityTracker.obtain(); 
    this.velocityTracker.addMovement(paramMotionEvent);
    if (i != 0) {
      if ((i == 1 || i == 3) && this.ignoreEvents) {
        this.ignoreEvents = false;
        return false;
      } 
    } else {
      this.initialX = (int)paramMotionEvent.getX();
    } 
    if (!this.ignoreEvents) {
      ViewDragHelper viewDragHelper = this.viewDragHelper;
      if (viewDragHelper != null && viewDragHelper.shouldInterceptTouchEvent(paramMotionEvent))
        return null; 
    } 
    return false;
  }
  
  public boolean onLayoutChild(CoordinatorLayout paramCoordinatorLayout, V paramV, int paramInt) {
    if (paramCoordinatorLayout.getFitsSystemWindows() && !paramV.getFitsSystemWindows())
      paramV.setFitsSystemWindows(true); 
    if (this.viewRef == null) {
      this.viewRef = new WeakReference<>(paramV);
      this.sideContainerBackHelper = new MaterialSideContainerBackHelper((View)paramV);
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
      updateSheetVisibility((View)paramV);
      updateAccessibilityActions();
      if (paramV.getImportantForAccessibility() == 0)
        paramV.setImportantForAccessibility(1); 
      ensureAccessibilityPaneTitleIsSet((View)paramV);
    } 
    setSheetEdge(paramV, paramInt);
    if (this.viewDragHelper == null)
      this.viewDragHelper = ViewDragHelper.create((ViewGroup)paramCoordinatorLayout, this.dragCallback); 
    int i = this.sheetDelegate.getOuterEdge(paramV);
    paramCoordinatorLayout.onLayoutChild((View)paramV, paramInt);
    this.parentWidth = paramCoordinatorLayout.getWidth();
    this.parentInnerEdge = this.sheetDelegate.getParentInnerEdge(paramCoordinatorLayout);
    this.childWidth = paramV.getWidth();
    ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)paramV.getLayoutParams();
    if (marginLayoutParams != null) {
      paramInt = this.sheetDelegate.calculateInnerMargin(marginLayoutParams);
    } else {
      paramInt = 0;
    } 
    this.innerMargin = paramInt;
    ViewCompat.offsetLeftAndRight((View)paramV, calculateCurrentOffset(i, paramV));
    maybeAssignCoplanarSiblingViewBasedId(paramCoordinatorLayout);
    for (SheetCallback sheetCallback : this.callbacks) {
      if (sheetCallback instanceof SideSheetCallback)
        ((SideSheetCallback)sheetCallback).onLayout((View)paramV); 
    } 
    return true;
  }
  
  public boolean onMeasureChild(CoordinatorLayout paramCoordinatorLayout, V paramV, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)paramV.getLayoutParams();
    paramV.measure(getChildMeasureSpec(paramInt1, paramCoordinatorLayout.getPaddingLeft() + paramCoordinatorLayout.getPaddingRight() + marginLayoutParams.leftMargin + marginLayoutParams.rightMargin + paramInt2, -1, marginLayoutParams.width), getChildMeasureSpec(paramInt3, paramCoordinatorLayout.getPaddingTop() + paramCoordinatorLayout.getPaddingBottom() + marginLayoutParams.topMargin + marginLayoutParams.bottomMargin + paramInt4, -1, marginLayoutParams.height));
    return true;
  }
  
  public void onRestoreInstanceState(CoordinatorLayout paramCoordinatorLayout, V paramV, Parcelable paramParcelable) {
    int i;
    SavedState savedState = (SavedState)paramParcelable;
    if (savedState.getSuperState() != null)
      super.onRestoreInstanceState(paramCoordinatorLayout, (View)paramV, savedState.getSuperState()); 
    if (savedState.state == 1 || savedState.state == 2) {
      i = 5;
    } else {
      i = savedState.state;
    } 
    this.state = i;
    this.lastStableState = i;
  }
  
  public Parcelable onSaveInstanceState(CoordinatorLayout paramCoordinatorLayout, V paramV) {
    return (Parcelable)new SavedState(super.onSaveInstanceState(paramCoordinatorLayout, (View)paramV), this);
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
      resetVelocity(); 
    if (this.velocityTracker == null)
      this.velocityTracker = VelocityTracker.obtain(); 
    this.velocityTracker.addMovement(paramMotionEvent);
    if (shouldHandleDraggingWithHelper() && i == 2 && !this.ignoreEvents && isDraggedFarEnough(paramMotionEvent))
      this.viewDragHelper.captureChildView((View)paramV, paramMotionEvent.getPointerId(paramMotionEvent.getActionIndex())); 
    return this.ignoreEvents ^ true;
  }
  
  public void removeCallback(SideSheetCallback paramSideSheetCallback) {
    this.callbacks.remove(paramSideSheetCallback);
  }
  
  public void setCoplanarSiblingView(View paramView) {
    this.coplanarSiblingViewId = -1;
    if (paramView == null) {
      clearCoplanarSiblingView();
    } else {
      this.coplanarSiblingViewRef = new WeakReference<>(paramView);
      WeakReference<V> weakReference = this.viewRef;
      if (weakReference != null) {
        View view = (View)weakReference.get();
        if (view.isLaidOut())
          view.requestLayout(); 
      } 
    } 
  }
  
  public void setCoplanarSiblingViewId(int paramInt) {
    this.coplanarSiblingViewId = paramInt;
    clearCoplanarSiblingView();
    WeakReference<V> weakReference = this.viewRef;
    if (weakReference != null) {
      View view = (View)weakReference.get();
      if (paramInt != -1 && view.isLaidOut())
        view.requestLayout(); 
    } 
  }
  
  public void setDraggable(boolean paramBoolean) {
    this.draggable = paramBoolean;
  }
  
  public void setHideFriction(float paramFloat) {
    this.hideFriction = paramFloat;
  }
  
  public void setState(int paramInt) {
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
    WeakReference<V> weakReference = this.viewRef;
    if (weakReference == null || weakReference.get() == null) {
      setStateInternal(paramInt);
      return;
    } 
    runAfterLayout(this.viewRef.get(), new SideSheetBehavior$$ExternalSyntheticLambda0(this, paramInt));
  }
  
  void setStateInternal(int paramInt) {
    if (this.state == paramInt)
      return; 
    this.state = paramInt;
    if (paramInt == 3 || paramInt == 5)
      this.lastStableState = paramInt; 
    WeakReference<V> weakReference = this.viewRef;
    if (weakReference == null)
      return; 
    View view = (View)weakReference.get();
    if (view == null)
      return; 
    updateSheetVisibility(view);
    Iterator<SideSheetCallback> iterator = this.callbacks.iterator();
    while (iterator.hasNext())
      ((SheetCallback)iterator.next()).onStateChanged(view, paramInt); 
    updateAccessibilityActions();
  }
  
  boolean shouldHide(View paramView, float paramFloat) {
    return this.sheetDelegate.shouldHide(paramView, paramFloat);
  }
  
  public boolean shouldSkipSmoothAnimation() {
    return true;
  }
  
  public void startBackProgress(BackEventCompat paramBackEventCompat) {
    MaterialSideContainerBackHelper materialSideContainerBackHelper = this.sideContainerBackHelper;
    if (materialSideContainerBackHelper == null)
      return; 
    materialSideContainerBackHelper.startBackProgress(paramBackEventCompat);
  }
  
  public void updateBackProgress(BackEventCompat paramBackEventCompat) {
    MaterialSideContainerBackHelper materialSideContainerBackHelper = this.sideContainerBackHelper;
    if (materialSideContainerBackHelper == null)
      return; 
    materialSideContainerBackHelper.updateBackProgress(paramBackEventCompat, getGravityFromSheetEdge());
    updateCoplanarSiblingBackProgress();
  }
  
  protected static class SavedState extends AbsSavedState {
    public static final Parcelable.Creator<SavedState> CREATOR = (Parcelable.Creator<SavedState>)new Parcelable.ClassLoaderCreator<SavedState>() {
        public SideSheetBehavior.SavedState createFromParcel(Parcel param2Parcel) {
          return new SideSheetBehavior.SavedState(param2Parcel, null);
        }
        
        public SideSheetBehavior.SavedState createFromParcel(Parcel param2Parcel, ClassLoader param2ClassLoader) {
          return new SideSheetBehavior.SavedState(param2Parcel, param2ClassLoader);
        }
        
        public SideSheetBehavior.SavedState[] newArray(int param2Int) {
          return new SideSheetBehavior.SavedState[param2Int];
        }
      };
    
    final int state;
    
    public SavedState(Parcel param1Parcel) {
      this(param1Parcel, (ClassLoader)null);
    }
    
    public SavedState(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      super(param1Parcel, param1ClassLoader);
      this.state = param1Parcel.readInt();
    }
    
    public SavedState(Parcelable param1Parcelable, SideSheetBehavior<?> param1SideSheetBehavior) {
      super(param1Parcelable);
      this.state = param1SideSheetBehavior.state;
    }
    
    public void writeToParcel(Parcel param1Parcel, int param1Int) {
      super.writeToParcel(param1Parcel, param1Int);
      param1Parcel.writeInt(this.state);
    }
  }
  
  class null implements Parcelable.ClassLoaderCreator<SavedState> {
    public SideSheetBehavior.SavedState createFromParcel(Parcel param1Parcel) {
      return new SideSheetBehavior.SavedState(param1Parcel, null);
    }
    
    public SideSheetBehavior.SavedState createFromParcel(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      return new SideSheetBehavior.SavedState(param1Parcel, param1ClassLoader);
    }
    
    public SideSheetBehavior.SavedState[] newArray(int param1Int) {
      return new SideSheetBehavior.SavedState[param1Int];
    }
  }
  
  class StateSettlingTracker {
    private final Runnable continueSettlingRunnable = new SideSheetBehavior$StateSettlingTracker$$ExternalSyntheticLambda0(this);
    
    private boolean isContinueSettlingRunnablePosted;
    
    private int targetState;
    
    final SideSheetBehavior this$0;
    
    void continueSettlingToState(int param1Int) {
      if (SideSheetBehavior.this.viewRef != null && SideSheetBehavior.this.viewRef.get() != null) {
        this.targetState = param1Int;
        if (!this.isContinueSettlingRunnablePosted) {
          ((View)SideSheetBehavior.this.viewRef.get()).postOnAnimation(this.continueSettlingRunnable);
          this.isContinueSettlingRunnablePosted = true;
        } 
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\sidesheet\SideSheetBehavior.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */