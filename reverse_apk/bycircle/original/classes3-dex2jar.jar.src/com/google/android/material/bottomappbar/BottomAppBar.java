package com.google.android.material.bottomappbar;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.ActionMenuView;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.customview.view.AbsSavedState;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.animation.TransformationCallback;
import com.google.android.material.behavior.HideBottomViewOnScrollBehavior;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.motion.MotionUtils;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.MaterialShapeUtils;
import com.google.android.material.shape.ShapeAppearanceModel;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

public class BottomAppBar extends Toolbar implements CoordinatorLayout.AttachedBehavior {
  private static final int DEF_STYLE_RES = R.style.Widget_MaterialComponents_BottomAppBar;
  
  private static final int FAB_ALIGNMENT_ANIM_DURATION_ATTR = R.attr.motionDurationLong2;
  
  private static final int FAB_ALIGNMENT_ANIM_DURATION_DEFAULT = 300;
  
  private static final int FAB_ALIGNMENT_ANIM_EASING_ATTR = R.attr.motionEasingEmphasizedInterpolator;
  
  private static final float FAB_ALIGNMENT_ANIM_EASING_MIDPOINT = 0.2F;
  
  public static final int FAB_ALIGNMENT_MODE_CENTER = 0;
  
  public static final int FAB_ALIGNMENT_MODE_END = 1;
  
  public static final int FAB_ANCHOR_MODE_CRADLE = 1;
  
  public static final int FAB_ANCHOR_MODE_EMBED = 0;
  
  public static final int FAB_ANIMATION_MODE_SCALE = 0;
  
  public static final int FAB_ANIMATION_MODE_SLIDE = 1;
  
  public static final int MENU_ALIGNMENT_MODE_AUTO = 0;
  
  public static final int MENU_ALIGNMENT_MODE_START = 1;
  
  private static final int NO_FAB_END_MARGIN = -1;
  
  private static final int NO_MENU_RES_ID = 0;
  
  private int animatingModeChangeCounter;
  
  private ArrayList<AnimationListener> animationListeners;
  
  private Behavior behavior;
  
  private int bottomInset;
  
  private int fabAlignmentMode;
  
  private int fabAlignmentModeEndMargin;
  
  private int fabAnchorMode;
  
  AnimatorListenerAdapter fabAnimationListener;
  
  private int fabAnimationMode;
  
  private boolean fabAttached;
  
  private final int fabOffsetEndMode;
  
  TransformationCallback<FloatingActionButton> fabTransformationCallback;
  
  private boolean hideOnScroll;
  
  private int leftInset;
  
  private final MaterialShapeDrawable materialShapeDrawable;
  
  private int menuAlignmentMode;
  
  private boolean menuAnimatingWithFabAlignmentMode;
  
  private Animator menuAnimator;
  
  private Animator modeAnimator;
  
  private Integer navigationIconTint;
  
  private final boolean paddingBottomSystemWindowInsets;
  
  private final boolean paddingLeftSystemWindowInsets;
  
  private final boolean paddingRightSystemWindowInsets;
  
  private int pendingMenuResId;
  
  private final boolean removeEmbeddedFabElevation;
  
  private int rightInset;
  
  public BottomAppBar(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public BottomAppBar(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.bottomAppBarStyle);
  }
  
  public BottomAppBar(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, i), paramAttributeSet, paramInt);
    MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable();
    this.materialShapeDrawable = materialShapeDrawable;
    this.animatingModeChangeCounter = 0;
    this.pendingMenuResId = 0;
    this.menuAnimatingWithFabAlignmentMode = false;
    this.fabAttached = true;
    this.fabAnimationListener = new AnimatorListenerAdapter() {
        final BottomAppBar this$0;
        
        public void onAnimationStart(Animator param1Animator) {
          if (!BottomAppBar.this.menuAnimatingWithFabAlignmentMode) {
            BottomAppBar bottomAppBar = BottomAppBar.this;
            bottomAppBar.maybeAnimateMenuView(bottomAppBar.fabAlignmentMode, BottomAppBar.this.fabAttached);
          } 
        }
      };
    this.fabTransformationCallback = new TransformationCallback<FloatingActionButton>() {
        final BottomAppBar this$0;
        
        public void onScaleChanged(FloatingActionButton param1FloatingActionButton) {
          float f;
          MaterialShapeDrawable materialShapeDrawable = BottomAppBar.this.materialShapeDrawable;
          if (param1FloatingActionButton.getVisibility() == 0 && BottomAppBar.this.fabAnchorMode == 1) {
            f = param1FloatingActionButton.getScaleY();
          } else {
            f = 0.0F;
          } 
          materialShapeDrawable.setInterpolation(f);
        }
        
        public void onTranslationChanged(FloatingActionButton param1FloatingActionButton) {
          if (BottomAppBar.this.fabAnchorMode != 1)
            return; 
          float f1 = param1FloatingActionButton.getTranslationX();
          if (BottomAppBar.this.getTopEdgeTreatment().getHorizontalOffset() != f1) {
            BottomAppBar.this.getTopEdgeTreatment().setHorizontalOffset(f1);
            BottomAppBar.this.materialShapeDrawable.invalidateSelf();
          } 
          float f2 = -param1FloatingActionButton.getTranslationY();
          f1 = 0.0F;
          f2 = Math.max(0.0F, f2);
          if (BottomAppBar.this.getTopEdgeTreatment().getCradleVerticalOffset() != f2) {
            BottomAppBar.this.getTopEdgeTreatment().setCradleVerticalOffset(f2);
            BottomAppBar.this.materialShapeDrawable.invalidateSelf();
          } 
          MaterialShapeDrawable materialShapeDrawable = BottomAppBar.this.materialShapeDrawable;
          if (param1FloatingActionButton.getVisibility() == 0)
            f1 = param1FloatingActionButton.getScaleY(); 
          materialShapeDrawable.setInterpolation(f1);
        }
      };
    Context context = getContext();
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(context, paramAttributeSet, R.styleable.BottomAppBar, paramInt, i, new int[0]);
    ColorStateList colorStateList = MaterialResources.getColorStateList(context, typedArray, R.styleable.BottomAppBar_backgroundTint);
    if (typedArray.hasValue(R.styleable.BottomAppBar_navigationIconTint))
      setNavigationIconTint(typedArray.getColor(R.styleable.BottomAppBar_navigationIconTint, -1)); 
    int j = typedArray.getDimensionPixelSize(R.styleable.BottomAppBar_elevation, 0);
    float f2 = typedArray.getDimensionPixelOffset(R.styleable.BottomAppBar_fabCradleMargin, 0);
    float f3 = typedArray.getDimensionPixelOffset(R.styleable.BottomAppBar_fabCradleRoundedCornerRadius, 0);
    float f1 = typedArray.getDimensionPixelOffset(R.styleable.BottomAppBar_fabCradleVerticalOffset, 0);
    this.fabAlignmentMode = typedArray.getInt(R.styleable.BottomAppBar_fabAlignmentMode, 0);
    this.fabAnimationMode = typedArray.getInt(R.styleable.BottomAppBar_fabAnimationMode, 0);
    this.fabAnchorMode = typedArray.getInt(R.styleable.BottomAppBar_fabAnchorMode, 1);
    this.removeEmbeddedFabElevation = typedArray.getBoolean(R.styleable.BottomAppBar_removeEmbeddedFabElevation, true);
    this.menuAlignmentMode = typedArray.getInt(R.styleable.BottomAppBar_menuAlignmentMode, 0);
    this.hideOnScroll = typedArray.getBoolean(R.styleable.BottomAppBar_hideOnScroll, false);
    this.paddingBottomSystemWindowInsets = typedArray.getBoolean(R.styleable.BottomAppBar_paddingBottomSystemWindowInsets, false);
    this.paddingLeftSystemWindowInsets = typedArray.getBoolean(R.styleable.BottomAppBar_paddingLeftSystemWindowInsets, false);
    this.paddingRightSystemWindowInsets = typedArray.getBoolean(R.styleable.BottomAppBar_paddingRightSystemWindowInsets, false);
    this.fabAlignmentModeEndMargin = typedArray.getDimensionPixelOffset(R.styleable.BottomAppBar_fabAlignmentModeEndMargin, -1);
    boolean bool = typedArray.getBoolean(R.styleable.BottomAppBar_addElevationShadow, true);
    typedArray.recycle();
    this.fabOffsetEndMode = getResources().getDimensionPixelOffset(R.dimen.mtrl_bottomappbar_fabOffsetEndMode);
    BottomAppBarTopEdgeTreatment bottomAppBarTopEdgeTreatment = new BottomAppBarTopEdgeTreatment(f2, f3, f1);
    materialShapeDrawable.setShapeAppearanceModel(ShapeAppearanceModel.builder().setTopEdge(bottomAppBarTopEdgeTreatment).build());
    if (bool) {
      materialShapeDrawable.setShadowCompatibilityMode(2);
    } else {
      materialShapeDrawable.setShadowCompatibilityMode(1);
      if (Build.VERSION.SDK_INT >= 28) {
        setOutlineAmbientShadowColor(0);
        setOutlineSpotShadowColor(0);
      } 
    } 
    materialShapeDrawable.setPaintStyle(Paint.Style.FILL);
    materialShapeDrawable.initializeElevationOverlay(context);
    materialShapeDrawable.setTintList(colorStateList);
    setElevation(j);
    setBackground((Drawable)materialShapeDrawable);
    ViewUtils.doOnApplyWindowInsets((View)this, paramAttributeSet, paramInt, i, new ViewUtils.OnApplyWindowInsetsListener() {
          final BottomAppBar this$0;
          
          public WindowInsetsCompat onApplyWindowInsets(View param1View, WindowInsetsCompat param1WindowInsetsCompat, ViewUtils.RelativePadding param1RelativePadding) {
            boolean bool2;
            if (BottomAppBar.this.paddingBottomSystemWindowInsets)
              BottomAppBar.access$802(BottomAppBar.this, param1WindowInsetsCompat.getSystemWindowInsetBottom()); 
            boolean bool = BottomAppBar.this.paddingLeftSystemWindowInsets;
            boolean bool3 = true;
            boolean bool4 = false;
            if (bool) {
              boolean bool5;
              if (BottomAppBar.this.leftInset != param1WindowInsetsCompat.getSystemWindowInsetLeft()) {
                bool5 = true;
              } else {
                bool5 = false;
              } 
              BottomAppBar.access$1002(BottomAppBar.this, param1WindowInsetsCompat.getSystemWindowInsetLeft());
              bool2 = bool5;
            } else {
              bool2 = false;
            } 
            boolean bool1 = bool4;
            if (BottomAppBar.this.paddingRightSystemWindowInsets) {
              if (BottomAppBar.this.rightInset != param1WindowInsetsCompat.getSystemWindowInsetRight()) {
                bool1 = bool3;
              } else {
                bool1 = false;
              } 
              BottomAppBar.access$1202(BottomAppBar.this, param1WindowInsetsCompat.getSystemWindowInsetRight());
            } 
            if (bool2 || bool1) {
              BottomAppBar.this.cancelAnimations();
              BottomAppBar.this.setCutoutStateAndTranslateFab();
              BottomAppBar.this.setActionMenuViewPosition();
            } 
            return param1WindowInsetsCompat;
          }
        });
  }
  
  private void addFabAnimationListeners(FloatingActionButton paramFloatingActionButton) {
    paramFloatingActionButton.addOnHideAnimationListener((Animator.AnimatorListener)this.fabAnimationListener);
    paramFloatingActionButton.addOnShowAnimationListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final BottomAppBar this$0;
          
          public void onAnimationStart(Animator param1Animator) {
            BottomAppBar.this.fabAnimationListener.onAnimationStart(param1Animator);
            FloatingActionButton floatingActionButton = BottomAppBar.this.findDependentFab();
            if (floatingActionButton != null)
              floatingActionButton.setTranslationX(BottomAppBar.this.getFabTranslationX()); 
          }
        });
    paramFloatingActionButton.addTransformationCallback(this.fabTransformationCallback);
  }
  
  private void cancelAnimations() {
    Animator animator = this.menuAnimator;
    if (animator != null)
      animator.cancel(); 
    animator = this.modeAnimator;
    if (animator != null)
      animator.cancel(); 
  }
  
  private void createFabTranslationXAnimation(int paramInt, List<Animator> paramList) {
    ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(findDependentFab(), "translationX", new float[] { getFabTranslationX(paramInt) });
    objectAnimator.setDuration(getFabAlignmentAnimationDuration());
    paramList.add(objectAnimator);
  }
  
  private void createMenuViewTranslationAnimation(final int targetMode, final boolean targetAttached, List<Animator> paramList) {
    AnimatorSet animatorSet;
    final ActionMenuView actionMenuView = getActionMenuView();
    if (actionMenuView == null)
      return; 
    float f = getFabAlignmentAnimationDuration();
    ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(actionMenuView, "alpha", new float[] { 1.0F });
    objectAnimator.setDuration((long)(0.8F * f));
    if (Math.abs(actionMenuView.getTranslationX() - getActionMenuViewTranslationX(actionMenuView, targetMode, targetAttached)) > 1.0F) {
      ObjectAnimator objectAnimator1 = ObjectAnimator.ofFloat(actionMenuView, "alpha", new float[] { 0.0F });
      objectAnimator1.setDuration((long)(f * 0.2F));
      objectAnimator1.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
            public boolean cancelled;
            
            final BottomAppBar this$0;
            
            final ActionMenuView val$actionMenuView;
            
            final boolean val$targetAttached;
            
            final int val$targetMode;
            
            public void onAnimationCancel(Animator param1Animator) {
              this.cancelled = true;
            }
            
            public void onAnimationEnd(Animator param1Animator) {
              if (!this.cancelled) {
                boolean bool;
                if (BottomAppBar.this.pendingMenuResId != 0) {
                  bool = true;
                } else {
                  bool = false;
                } 
                BottomAppBar bottomAppBar = BottomAppBar.this;
                bottomAppBar.replaceMenu(bottomAppBar.pendingMenuResId);
                BottomAppBar.this.translateActionMenuView(actionMenuView, targetMode, targetAttached, bool);
              } 
            }
          });
      animatorSet = new AnimatorSet();
      animatorSet.playSequentially(new Animator[] { (Animator)objectAnimator1, (Animator)objectAnimator });
      paramList.add(animatorSet);
    } else if (animatorSet.getAlpha() < 1.0F) {
      paramList.add(objectAnimator);
    } 
  }
  
  private void dispatchAnimationEnd() {
    int i = this.animatingModeChangeCounter - 1;
    this.animatingModeChangeCounter = i;
    if (i == 0) {
      ArrayList<AnimationListener> arrayList = this.animationListeners;
      if (arrayList != null) {
        Iterator<AnimationListener> iterator = arrayList.iterator();
        while (iterator.hasNext())
          ((AnimationListener)iterator.next()).onAnimationEnd(this); 
      } 
    } 
  }
  
  private void dispatchAnimationStart() {
    int i = this.animatingModeChangeCounter;
    this.animatingModeChangeCounter = i + 1;
    if (i == 0) {
      ArrayList<AnimationListener> arrayList = this.animationListeners;
      if (arrayList != null) {
        Iterator<AnimationListener> iterator = arrayList.iterator();
        while (iterator.hasNext())
          ((AnimationListener)iterator.next()).onAnimationStart(this); 
      } 
    } 
  }
  
  private FloatingActionButton findDependentFab() {
    View view = findDependentView();
    if (view instanceof FloatingActionButton) {
      FloatingActionButton floatingActionButton = (FloatingActionButton)view;
    } else {
      view = null;
    } 
    return (FloatingActionButton)view;
  }
  
  private View findDependentView() {
    if (!(getParent() instanceof CoordinatorLayout))
      return null; 
    for (View view : ((CoordinatorLayout)getParent()).getDependents((View)this)) {
      if (view instanceof FloatingActionButton || view instanceof com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton)
        return view; 
    } 
    return null;
  }
  
  private ActionMenuView getActionMenuView() {
    for (byte b = 0; b < getChildCount(); b++) {
      View view = getChildAt(b);
      if (view instanceof ActionMenuView)
        return (ActionMenuView)view; 
    } 
    return null;
  }
  
  private int getBottomInset() {
    return this.bottomInset;
  }
  
  private int getFabAlignmentAnimationDuration() {
    return MotionUtils.resolveThemeDuration(getContext(), FAB_ALIGNMENT_ANIM_DURATION_ATTR, 300);
  }
  
  private float getFabTranslationX() {
    return getFabTranslationX(this.fabAlignmentMode);
  }
  
  private float getFabTranslationX(int paramInt) {
    boolean bool = ViewUtils.isLayoutRtl((View)this);
    byte b = 1;
    if (paramInt == 1) {
      int i;
      View view = findDependentView();
      if (bool) {
        paramInt = this.leftInset;
      } else {
        paramInt = this.rightInset;
      } 
      if (this.fabAlignmentModeEndMargin != -1 && view != null) {
        i = view.getMeasuredWidth() / 2 + this.fabAlignmentModeEndMargin;
      } else {
        i = this.fabOffsetEndMode;
      } 
      int j = getMeasuredWidth() / 2;
      if (bool)
        b = -1; 
      return ((j - paramInt + i) * b);
    } 
    return 0.0F;
  }
  
  private float getFabTranslationY() {
    boolean bool;
    if (this.fabAnchorMode == 1)
      return -getTopEdgeTreatment().getCradleVerticalOffset(); 
    View view = findDependentView();
    if (view != null) {
      bool = -(getMeasuredHeight() + getBottomInset() - view.getMeasuredHeight()) / 2;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private int getLeftInset() {
    return this.leftInset;
  }
  
  private int getRightInset() {
    return this.rightInset;
  }
  
  private BottomAppBarTopEdgeTreatment getTopEdgeTreatment() {
    return (BottomAppBarTopEdgeTreatment)this.materialShapeDrawable.getShapeAppearanceModel().getTopEdge();
  }
  
  private boolean isFabVisibleOrWillBeShown() {
    boolean bool;
    FloatingActionButton floatingActionButton = findDependentFab();
    if (floatingActionButton != null && floatingActionButton.isOrWillBeShown()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void maybeAnimateMenuView(int paramInt, boolean paramBoolean) {
    if (!isLaidOut()) {
      this.menuAnimatingWithFabAlignmentMode = false;
      replaceMenu(this.pendingMenuResId);
      return;
    } 
    Animator animator = this.menuAnimator;
    if (animator != null)
      animator.cancel(); 
    ArrayList<Animator> arrayList = new ArrayList();
    if (!isFabVisibleOrWillBeShown()) {
      paramInt = 0;
      paramBoolean = false;
    } 
    createMenuViewTranslationAnimation(paramInt, paramBoolean, arrayList);
    AnimatorSet animatorSet = new AnimatorSet();
    animatorSet.playTogether(arrayList);
    this.menuAnimator = (Animator)animatorSet;
    animatorSet.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final BottomAppBar this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            BottomAppBar.this.dispatchAnimationEnd();
            BottomAppBar.access$002(BottomAppBar.this, false);
            BottomAppBar.access$2002(BottomAppBar.this, (Animator)null);
          }
          
          public void onAnimationStart(Animator param1Animator) {
            BottomAppBar.this.dispatchAnimationStart();
          }
        });
    this.menuAnimator.start();
  }
  
  private void maybeAnimateModeChange(int paramInt) {
    if (this.fabAlignmentMode != paramInt && isLaidOut()) {
      Animator animator = this.modeAnimator;
      if (animator != null)
        animator.cancel(); 
      ArrayList<Animator> arrayList = new ArrayList();
      if (this.fabAnimationMode == 1) {
        createFabTranslationXAnimation(paramInt, arrayList);
      } else {
        createFabDefaultXAnimation(paramInt, arrayList);
      } 
      AnimatorSet animatorSet = new AnimatorSet();
      animatorSet.playTogether(arrayList);
      animatorSet.setInterpolator(MotionUtils.resolveThemeInterpolator(getContext(), FAB_ALIGNMENT_ANIM_EASING_ATTR, AnimationUtils.LINEAR_INTERPOLATOR));
      this.modeAnimator = (Animator)animatorSet;
      animatorSet.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
            final BottomAppBar this$0;
            
            public void onAnimationEnd(Animator param1Animator) {
              BottomAppBar.this.dispatchAnimationEnd();
              BottomAppBar.access$1802(BottomAppBar.this, (Animator)null);
            }
            
            public void onAnimationStart(Animator param1Animator) {
              BottomAppBar.this.dispatchAnimationStart();
            }
          });
      this.modeAnimator.start();
    } 
  }
  
  private Drawable maybeTintNavigationIcon(Drawable paramDrawable) {
    Drawable drawable = paramDrawable;
    if (paramDrawable != null) {
      drawable = paramDrawable;
      if (this.navigationIconTint != null) {
        drawable = DrawableCompat.wrap(paramDrawable.mutate());
        drawable.setTint(this.navigationIconTint.intValue());
      } 
    } 
    return drawable;
  }
  
  private void setActionMenuViewPosition() {
    ActionMenuView actionMenuView = getActionMenuView();
    if (actionMenuView != null && this.menuAnimator == null) {
      actionMenuView.setAlpha(1.0F);
      if (!isFabVisibleOrWillBeShown()) {
        translateActionMenuView(actionMenuView, 0, false);
      } else {
        translateActionMenuView(actionMenuView, this.fabAlignmentMode, this.fabAttached);
      } 
    } 
  }
  
  private void setCutoutStateAndTranslateFab() {
    float f;
    getTopEdgeTreatment().setHorizontalOffset(getFabTranslationX());
    MaterialShapeDrawable materialShapeDrawable = this.materialShapeDrawable;
    if (this.fabAttached && isFabVisibleOrWillBeShown() && this.fabAnchorMode == 1) {
      f = 1.0F;
    } else {
      f = 0.0F;
    } 
    materialShapeDrawable.setInterpolation(f);
    View view = findDependentView();
    if (view != null) {
      view.setTranslationY(getFabTranslationY());
      view.setTranslationX(getFabTranslationX());
    } 
  }
  
  private void translateActionMenuView(ActionMenuView paramActionMenuView, int paramInt, boolean paramBoolean) {
    translateActionMenuView(paramActionMenuView, paramInt, paramBoolean, false);
  }
  
  private void translateActionMenuView(final ActionMenuView actionMenuView, final int fabAlignmentMode, final boolean fabAttached, boolean paramBoolean2) {
    Runnable runnable = new Runnable() {
        final BottomAppBar this$0;
        
        final ActionMenuView val$actionMenuView;
        
        final int val$fabAlignmentMode;
        
        final boolean val$fabAttached;
        
        public void run() {
          ActionMenuView actionMenuView = actionMenuView;
          actionMenuView.setTranslationX(BottomAppBar.this.getActionMenuViewTranslationX(actionMenuView, fabAlignmentMode, fabAttached));
        }
      };
    if (paramBoolean2) {
      actionMenuView.post(runnable);
    } else {
      runnable.run();
    } 
  }
  
  private static void updateFabAnchorGravity(BottomAppBar paramBottomAppBar, View paramView) {
    CoordinatorLayout.LayoutParams layoutParams = (CoordinatorLayout.LayoutParams)paramView.getLayoutParams();
    layoutParams.anchorGravity = 17;
    if (paramBottomAppBar.fabAnchorMode == 1)
      layoutParams.anchorGravity |= 0x30; 
    if (paramBottomAppBar.fabAnchorMode == 0)
      layoutParams.anchorGravity |= 0x50; 
  }
  
  void addAnimationListener(AnimationListener paramAnimationListener) {
    if (this.animationListeners == null)
      this.animationListeners = new ArrayList<>(); 
    this.animationListeners.add(paramAnimationListener);
  }
  
  public void addOnScrollStateChangedListener(HideBottomViewOnScrollBehavior.OnScrollStateChangedListener paramOnScrollStateChangedListener) {
    getBehavior().addOnScrollStateChangedListener(paramOnScrollStateChangedListener);
  }
  
  public void clearOnScrollStateChangedListeners() {
    getBehavior().clearOnScrollStateChangedListeners();
  }
  
  protected void createFabDefaultXAnimation(final int targetMode, List<Animator> paramList) {
    FloatingActionButton floatingActionButton = findDependentFab();
    if (floatingActionButton != null && !floatingActionButton.isOrWillBeHidden()) {
      dispatchAnimationStart();
      floatingActionButton.hide(new FloatingActionButton.OnVisibilityChangedListener() {
            final BottomAppBar this$0;
            
            final int val$targetMode;
            
            public void onHidden(FloatingActionButton param1FloatingActionButton) {
              param1FloatingActionButton.setTranslationX(BottomAppBar.this.getFabTranslationX(targetMode));
              param1FloatingActionButton.show(new FloatingActionButton.OnVisibilityChangedListener() {
                    final BottomAppBar.null this$1;
                    
                    public void onShown(FloatingActionButton param2FloatingActionButton) {
                      BottomAppBar.this.dispatchAnimationEnd();
                    }
                  });
            }
          });
    } 
  }
  
  protected int getActionMenuViewTranslationX(ActionMenuView paramActionMenuView, int paramInt, boolean paramBoolean) {
    int k;
    int i = this.menuAlignmentMode;
    boolean bool = false;
    if (i != 1 && (paramInt != 1 || !paramBoolean))
      return 0; 
    paramBoolean = ViewUtils.isLayoutRtl((View)this);
    if (paramBoolean) {
      paramInt = getMeasuredWidth();
    } else {
      paramInt = 0;
    } 
    int j = 0;
    for (i = paramInt; j < getChildCount(); i = paramInt) {
      View view = getChildAt(j);
      paramInt = i;
      if (view.getLayoutParams() instanceof Toolbar.LayoutParams) {
        paramInt = i;
        if ((((Toolbar.LayoutParams)view.getLayoutParams()).gravity & 0x800007) == 8388611)
          if (paramBoolean) {
            paramInt = Math.min(i, view.getLeft());
          } else {
            paramInt = Math.max(i, view.getRight());
          }  
      } 
      j++;
    } 
    if (paramBoolean) {
      j = paramActionMenuView.getRight();
    } else {
      j = paramActionMenuView.getLeft();
    } 
    if (paramBoolean) {
      k = this.rightInset;
    } else {
      k = -this.leftInset;
    } 
    paramInt = bool;
    if (getNavigationIcon() == null) {
      paramInt = getResources().getDimensionPixelOffset(R.dimen.m3_bottomappbar_horizontal_padding);
      if (!paramBoolean)
        paramInt = -paramInt; 
    } 
    return i - j + k + paramInt;
  }
  
  public ColorStateList getBackgroundTint() {
    return this.materialShapeDrawable.getTintList();
  }
  
  public Behavior getBehavior() {
    if (this.behavior == null)
      this.behavior = new Behavior(); 
    return this.behavior;
  }
  
  public float getCradleVerticalOffset() {
    return getTopEdgeTreatment().getCradleVerticalOffset();
  }
  
  public int getFabAlignmentMode() {
    return this.fabAlignmentMode;
  }
  
  public int getFabAlignmentModeEndMargin() {
    return this.fabAlignmentModeEndMargin;
  }
  
  public int getFabAnchorMode() {
    return this.fabAnchorMode;
  }
  
  public int getFabAnimationMode() {
    return this.fabAnimationMode;
  }
  
  public float getFabCradleMargin() {
    return getTopEdgeTreatment().getFabCradleMargin();
  }
  
  public float getFabCradleRoundedCornerRadius() {
    return getTopEdgeTreatment().getFabCradleRoundedCornerRadius();
  }
  
  public boolean getHideOnScroll() {
    return this.hideOnScroll;
  }
  
  public int getMenuAlignmentMode() {
    return this.menuAlignmentMode;
  }
  
  public boolean isScrolledDown() {
    return getBehavior().isScrolledDown();
  }
  
  public boolean isScrolledUp() {
    return getBehavior().isScrolledUp();
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    MaterialShapeUtils.setParentAbsoluteElevation((View)this, this.materialShapeDrawable);
    if (getParent() instanceof ViewGroup)
      ((ViewGroup)getParent()).setClipChildren(false); 
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onLayout(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    if (paramBoolean) {
      cancelAnimations();
      setCutoutStateAndTranslateFab();
      View view = findDependentView();
      if (view != null && view.isLaidOut())
        view.post(new BottomAppBar$$ExternalSyntheticLambda0(view)); 
    } 
    setActionMenuViewPosition();
  }
  
  protected void onRestoreInstanceState(Parcelable paramParcelable) {
    if (!(paramParcelable instanceof SavedState)) {
      super.onRestoreInstanceState(paramParcelable);
      return;
    } 
    SavedState savedState = (SavedState)paramParcelable;
    super.onRestoreInstanceState(savedState.getSuperState());
    this.fabAlignmentMode = savedState.fabAlignmentMode;
    this.fabAttached = savedState.fabAttached;
  }
  
  protected Parcelable onSaveInstanceState() {
    SavedState savedState = new SavedState(super.onSaveInstanceState());
    savedState.fabAlignmentMode = this.fabAlignmentMode;
    savedState.fabAttached = this.fabAttached;
    return (Parcelable)savedState;
  }
  
  public void performHide() {
    performHide(true);
  }
  
  public void performHide(boolean paramBoolean) {
    getBehavior().slideDown((View)this, paramBoolean);
  }
  
  public void performShow() {
    performShow(true);
  }
  
  public void performShow(boolean paramBoolean) {
    getBehavior().slideUp((View)this, paramBoolean);
  }
  
  void removeAnimationListener(AnimationListener paramAnimationListener) {
    ArrayList<AnimationListener> arrayList = this.animationListeners;
    if (arrayList == null)
      return; 
    arrayList.remove(paramAnimationListener);
  }
  
  public void removeOnScrollStateChangedListener(HideBottomViewOnScrollBehavior.OnScrollStateChangedListener paramOnScrollStateChangedListener) {
    getBehavior().removeOnScrollStateChangedListener(paramOnScrollStateChangedListener);
  }
  
  public void replaceMenu(int paramInt) {
    if (paramInt != 0) {
      this.pendingMenuResId = 0;
      getMenu().clear();
      inflateMenu(paramInt);
    } 
  }
  
  public void setBackgroundTint(ColorStateList paramColorStateList) {
    this.materialShapeDrawable.setTintList(paramColorStateList);
  }
  
  public void setCradleVerticalOffset(float paramFloat) {
    if (paramFloat != getCradleVerticalOffset()) {
      getTopEdgeTreatment().setCradleVerticalOffset(paramFloat);
      this.materialShapeDrawable.invalidateSelf();
      setCutoutStateAndTranslateFab();
    } 
  }
  
  public void setElevation(float paramFloat) {
    this.materialShapeDrawable.setElevation(paramFloat);
    int j = this.materialShapeDrawable.getShadowRadius();
    int i = this.materialShapeDrawable.getShadowOffsetY();
    getBehavior().setAdditionalHiddenOffsetY((View)this, j - i);
  }
  
  public void setFabAlignmentMode(int paramInt) {
    setFabAlignmentModeAndReplaceMenu(paramInt, 0);
  }
  
  public void setFabAlignmentModeAndReplaceMenu(int paramInt1, int paramInt2) {
    this.pendingMenuResId = paramInt2;
    this.menuAnimatingWithFabAlignmentMode = true;
    maybeAnimateMenuView(paramInt1, this.fabAttached);
    maybeAnimateModeChange(paramInt1);
    this.fabAlignmentMode = paramInt1;
  }
  
  public void setFabAlignmentModeEndMargin(int paramInt) {
    if (this.fabAlignmentModeEndMargin != paramInt) {
      this.fabAlignmentModeEndMargin = paramInt;
      setCutoutStateAndTranslateFab();
    } 
  }
  
  public void setFabAnchorMode(int paramInt) {
    this.fabAnchorMode = paramInt;
    setCutoutStateAndTranslateFab();
    View view = findDependentView();
    if (view != null) {
      updateFabAnchorGravity(this, view);
      view.requestLayout();
      this.materialShapeDrawable.invalidateSelf();
    } 
  }
  
  public void setFabAnimationMode(int paramInt) {
    this.fabAnimationMode = paramInt;
  }
  
  void setFabCornerSize(float paramFloat) {
    if (paramFloat != getTopEdgeTreatment().getFabCornerRadius()) {
      getTopEdgeTreatment().setFabCornerSize(paramFloat);
      this.materialShapeDrawable.invalidateSelf();
    } 
  }
  
  public void setFabCradleMargin(float paramFloat) {
    if (paramFloat != getFabCradleMargin()) {
      getTopEdgeTreatment().setFabCradleMargin(paramFloat);
      this.materialShapeDrawable.invalidateSelf();
    } 
  }
  
  public void setFabCradleRoundedCornerRadius(float paramFloat) {
    if (paramFloat != getFabCradleRoundedCornerRadius()) {
      getTopEdgeTreatment().setFabCradleRoundedCornerRadius(paramFloat);
      this.materialShapeDrawable.invalidateSelf();
    } 
  }
  
  boolean setFabDiameter(int paramInt) {
    float f = paramInt;
    if (f != getTopEdgeTreatment().getFabDiameter()) {
      getTopEdgeTreatment().setFabDiameter(f);
      this.materialShapeDrawable.invalidateSelf();
      return true;
    } 
    return false;
  }
  
  public void setHideOnScroll(boolean paramBoolean) {
    this.hideOnScroll = paramBoolean;
  }
  
  public void setMenuAlignmentMode(int paramInt) {
    if (this.menuAlignmentMode != paramInt) {
      this.menuAlignmentMode = paramInt;
      ActionMenuView actionMenuView = getActionMenuView();
      if (actionMenuView != null)
        translateActionMenuView(actionMenuView, this.fabAlignmentMode, isFabVisibleOrWillBeShown()); 
    } 
  }
  
  public void setNavigationIcon(Drawable paramDrawable) {
    super.setNavigationIcon(maybeTintNavigationIcon(paramDrawable));
  }
  
  public void setNavigationIconTint(int paramInt) {
    this.navigationIconTint = Integer.valueOf(paramInt);
    Drawable drawable = getNavigationIcon();
    if (drawable != null)
      setNavigationIcon(drawable); 
  }
  
  public void setSubtitle(CharSequence paramCharSequence) {}
  
  public void setTitle(CharSequence paramCharSequence) {}
  
  static interface AnimationListener {
    void onAnimationEnd(BottomAppBar param1BottomAppBar);
    
    void onAnimationStart(BottomAppBar param1BottomAppBar);
  }
  
  public static class Behavior extends HideBottomViewOnScrollBehavior<BottomAppBar> {
    private final Rect fabContentRect = new Rect();
    
    private final View.OnLayoutChangeListener fabLayoutListener = new View.OnLayoutChangeListener() {
        final BottomAppBar.Behavior this$0;
        
        public void onLayoutChange(View param2View, int param2Int1, int param2Int2, int param2Int3, int param2Int4, int param2Int5, int param2Int6, int param2Int7, int param2Int8) {
          BottomAppBar bottomAppBar = BottomAppBar.Behavior.this.viewRef.get();
          if (bottomAppBar != null) {
            boolean bool = param2View instanceof FloatingActionButton;
            if (bool || param2View instanceof com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton) {
              param2Int1 = param2View.getHeight();
              if (bool) {
                FloatingActionButton floatingActionButton = (FloatingActionButton)param2View;
                floatingActionButton.getMeasuredContentRect(BottomAppBar.Behavior.this.fabContentRect);
                param2Int1 = BottomAppBar.Behavior.this.fabContentRect.height();
                bottomAppBar.setFabDiameter(param2Int1);
                bottomAppBar.setFabCornerSize(floatingActionButton.getShapeAppearanceModel().getTopLeftCornerSize().getCornerSize(new RectF(BottomAppBar.Behavior.this.fabContentRect)));
              } 
              CoordinatorLayout.LayoutParams layoutParams = (CoordinatorLayout.LayoutParams)param2View.getLayoutParams();
              if (BottomAppBar.Behavior.this.originalBottomMargin == 0) {
                if (bottomAppBar.fabAnchorMode == 1) {
                  param2Int1 = (param2View.getMeasuredHeight() - param2Int1) / 2;
                  param2Int2 = bottomAppBar.getResources().getDimensionPixelOffset(R.dimen.mtrl_bottomappbar_fab_bottom_margin);
                  layoutParams.bottomMargin = bottomAppBar.getBottomInset() + param2Int2 - param2Int1;
                } 
                layoutParams.leftMargin = bottomAppBar.getLeftInset();
                layoutParams.rightMargin = bottomAppBar.getRightInset();
                if (ViewUtils.isLayoutRtl(param2View)) {
                  layoutParams.leftMargin += bottomAppBar.fabOffsetEndMode;
                } else {
                  layoutParams.rightMargin += bottomAppBar.fabOffsetEndMode;
                } 
              } 
              bottomAppBar.setCutoutStateAndTranslateFab();
              return;
            } 
          } 
          param2View.removeOnLayoutChangeListener(this);
        }
      };
    
    private int originalBottomMargin;
    
    private WeakReference<BottomAppBar> viewRef;
    
    public Behavior() {}
    
    public Behavior(Context param1Context, AttributeSet param1AttributeSet) {
      super(param1Context, param1AttributeSet);
    }
    
    public boolean onLayoutChild(CoordinatorLayout param1CoordinatorLayout, BottomAppBar param1BottomAppBar, int param1Int) {
      this.viewRef = new WeakReference<>(param1BottomAppBar);
      View view = param1BottomAppBar.findDependentView();
      if (view != null && !view.isLaidOut()) {
        BottomAppBar.updateFabAnchorGravity(param1BottomAppBar, view);
        this.originalBottomMargin = ((CoordinatorLayout.LayoutParams)view.getLayoutParams()).bottomMargin;
        if (view instanceof FloatingActionButton) {
          FloatingActionButton floatingActionButton = (FloatingActionButton)view;
          if (param1BottomAppBar.fabAnchorMode == 0 && param1BottomAppBar.removeEmbeddedFabElevation) {
            floatingActionButton.setElevation(0.0F);
            floatingActionButton.setCompatElevation(0.0F);
          } 
          if (floatingActionButton.getShowMotionSpec() == null)
            floatingActionButton.setShowMotionSpecResource(R.animator.mtrl_fab_show_motion_spec); 
          if (floatingActionButton.getHideMotionSpec() == null)
            floatingActionButton.setHideMotionSpecResource(R.animator.mtrl_fab_hide_motion_spec); 
          param1BottomAppBar.addFabAnimationListeners(floatingActionButton);
        } 
        view.addOnLayoutChangeListener(this.fabLayoutListener);
        param1BottomAppBar.setCutoutStateAndTranslateFab();
      } 
      param1CoordinatorLayout.onLayoutChild((View)param1BottomAppBar, param1Int);
      return super.onLayoutChild(param1CoordinatorLayout, (View)param1BottomAppBar, param1Int);
    }
    
    public boolean onStartNestedScroll(CoordinatorLayout param1CoordinatorLayout, BottomAppBar param1BottomAppBar, View param1View1, View param1View2, int param1Int1, int param1Int2) {
      boolean bool;
      if (param1BottomAppBar.getHideOnScroll() && super.onStartNestedScroll(param1CoordinatorLayout, (View)param1BottomAppBar, param1View1, param1View2, param1Int1, param1Int2)) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
  }
  
  class null implements View.OnLayoutChangeListener {
    final BottomAppBar.Behavior this$0;
    
    public void onLayoutChange(View param1View, int param1Int1, int param1Int2, int param1Int3, int param1Int4, int param1Int5, int param1Int6, int param1Int7, int param1Int8) {
      BottomAppBar bottomAppBar = this.this$0.viewRef.get();
      if (bottomAppBar != null) {
        boolean bool = param1View instanceof FloatingActionButton;
        if (bool || param1View instanceof com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton) {
          param1Int1 = param1View.getHeight();
          if (bool) {
            FloatingActionButton floatingActionButton = (FloatingActionButton)param1View;
            floatingActionButton.getMeasuredContentRect(this.this$0.fabContentRect);
            param1Int1 = this.this$0.fabContentRect.height();
            bottomAppBar.setFabDiameter(param1Int1);
            bottomAppBar.setFabCornerSize(floatingActionButton.getShapeAppearanceModel().getTopLeftCornerSize().getCornerSize(new RectF(this.this$0.fabContentRect)));
          } 
          CoordinatorLayout.LayoutParams layoutParams = (CoordinatorLayout.LayoutParams)param1View.getLayoutParams();
          if (this.this$0.originalBottomMargin == 0) {
            if (bottomAppBar.fabAnchorMode == 1) {
              param1Int1 = (param1View.getMeasuredHeight() - param1Int1) / 2;
              param1Int2 = bottomAppBar.getResources().getDimensionPixelOffset(R.dimen.mtrl_bottomappbar_fab_bottom_margin);
              layoutParams.bottomMargin = bottomAppBar.getBottomInset() + param1Int2 - param1Int1;
            } 
            layoutParams.leftMargin = bottomAppBar.getLeftInset();
            layoutParams.rightMargin = bottomAppBar.getRightInset();
            if (ViewUtils.isLayoutRtl(param1View)) {
              layoutParams.leftMargin += bottomAppBar.fabOffsetEndMode;
            } else {
              layoutParams.rightMargin += bottomAppBar.fabOffsetEndMode;
            } 
          } 
          bottomAppBar.setCutoutStateAndTranslateFab();
          return;
        } 
      } 
      param1View.removeOnLayoutChangeListener(this);
    }
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface FabAlignmentMode {}
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface FabAnchorMode {}
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface FabAnimationMode {}
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface MenuAlignmentMode {}
  
  static class SavedState extends AbsSavedState {
    public static final Parcelable.Creator<SavedState> CREATOR = (Parcelable.Creator<SavedState>)new Parcelable.ClassLoaderCreator<SavedState>() {
        public BottomAppBar.SavedState createFromParcel(Parcel param2Parcel) {
          return new BottomAppBar.SavedState(param2Parcel, null);
        }
        
        public BottomAppBar.SavedState createFromParcel(Parcel param2Parcel, ClassLoader param2ClassLoader) {
          return new BottomAppBar.SavedState(param2Parcel, param2ClassLoader);
        }
        
        public BottomAppBar.SavedState[] newArray(int param2Int) {
          return new BottomAppBar.SavedState[param2Int];
        }
      };
    
    int fabAlignmentMode;
    
    boolean fabAttached;
    
    public SavedState(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      super(param1Parcel, param1ClassLoader);
      boolean bool;
      this.fabAlignmentMode = param1Parcel.readInt();
      if (param1Parcel.readInt() != 0) {
        bool = true;
      } else {
        bool = false;
      } 
      this.fabAttached = bool;
    }
    
    public SavedState(Parcelable param1Parcelable) {
      super(param1Parcelable);
    }
    
    public void writeToParcel(Parcel param1Parcel, int param1Int) {
      super.writeToParcel(param1Parcel, param1Int);
      param1Parcel.writeInt(this.fabAlignmentMode);
      param1Parcel.writeInt(this.fabAttached);
    }
  }
  
  class null implements Parcelable.ClassLoaderCreator<SavedState> {
    public BottomAppBar.SavedState createFromParcel(Parcel param1Parcel) {
      return new BottomAppBar.SavedState(param1Parcel, null);
    }
    
    public BottomAppBar.SavedState createFromParcel(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      return new BottomAppBar.SavedState(param1Parcel, param1ClassLoader);
    }
    
    public BottomAppBar.SavedState[] newArray(int param1Int) {
      return new BottomAppBar.SavedState[param1Int];
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\bottomappbar\BottomAppBar.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */