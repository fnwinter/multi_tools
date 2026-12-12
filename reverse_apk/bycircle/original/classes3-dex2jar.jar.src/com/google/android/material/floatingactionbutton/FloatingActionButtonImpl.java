package com.google.android.material.floatingactionbutton;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.FloatEvaluator;
import android.animation.ObjectAnimator;
import android.animation.StateListAnimator;
import android.animation.TimeInterpolator;
import android.animation.TypeEvaluator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Matrix;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.util.Property;
import android.view.View;
import android.view.ViewTreeObserver;
import androidx.core.content.ContextCompat;
import androidx.core.util.Preconditions;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.animation.AnimatorSetCompat;
import com.google.android.material.animation.ImageMatrixProperty;
import com.google.android.material.animation.MatrixEvaluator;
import com.google.android.material.animation.MotionSpec;
import com.google.android.material.motion.MotionUtils;
import com.google.android.material.ripple.RippleUtils;
import com.google.android.material.shadow.ShadowViewDelegate;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.MaterialShapeUtils;
import com.google.android.material.shape.ShapeAppearanceModel;
import com.google.android.material.shape.Shapeable;
import java.util.ArrayList;
import java.util.Iterator;

class FloatingActionButtonImpl {
  static final int ANIM_STATE_HIDING = 1;
  
  static final int ANIM_STATE_NONE = 0;
  
  static final int ANIM_STATE_SHOWING = 2;
  
  static final long ELEVATION_ANIM_DELAY = 100L;
  
  static final long ELEVATION_ANIM_DURATION = 100L;
  
  static final TimeInterpolator ELEVATION_ANIM_INTERPOLATOR = AnimationUtils.FAST_OUT_LINEAR_IN_INTERPOLATOR;
  
  static final int[] EMPTY_STATE_SET;
  
  static final int[] ENABLED_STATE_SET;
  
  static final int[] FOCUSED_ENABLED_STATE_SET;
  
  private static final int HIDE_ANIM_DURATION_ATTR;
  
  private static final int HIDE_ANIM_EASING_ATTR;
  
  private static final float HIDE_ICON_SCALE = 0.4F;
  
  private static final float HIDE_OPACITY = 0.0F;
  
  private static final float HIDE_SCALE = 0.4F;
  
  static final int[] HOVERED_ENABLED_STATE_SET;
  
  static final int[] HOVERED_FOCUSED_ENABLED_STATE_SET;
  
  static final int[] PRESSED_ENABLED_STATE_SET;
  
  static final float SHADOW_MULTIPLIER = 1.5F;
  
  private static final int SHOW_ANIM_DURATION_ATTR = R.attr.motionDurationLong2;
  
  private static final int SHOW_ANIM_EASING_ATTR = R.attr.motionEasingEmphasizedInterpolator;
  
  private static final float SHOW_ICON_SCALE = 1.0F;
  
  private static final float SHOW_OPACITY = 1.0F;
  
  private static final float SHOW_SCALE = 1.0F;
  
  private static final float SPEC_HIDE_ICON_SCALE = 0.0F;
  
  private static final float SPEC_HIDE_SCALE = 0.0F;
  
  private int animState = 0;
  
  BorderDrawable borderDrawable;
  
  Drawable contentBackground;
  
  private Animator currentAnimator;
  
  float elevation;
  
  boolean ensureMinTouchTargetSize;
  
  private ArrayList<Animator.AnimatorListener> hideListeners;
  
  private MotionSpec hideMotionSpec;
  
  float hoveredFocusedTranslationZ;
  
  private float imageMatrixScale = 1.0F;
  
  private int maxImageSize;
  
  int minTouchTargetSize;
  
  private ViewTreeObserver.OnPreDrawListener preDrawListener;
  
  float pressedTranslationZ;
  
  Drawable rippleDrawable;
  
  boolean shadowPaddingEnabled = true;
  
  final ShadowViewDelegate shadowViewDelegate;
  
  ShapeAppearanceModel shapeAppearance;
  
  MaterialShapeDrawable shapeDrawable;
  
  private ArrayList<Animator.AnimatorListener> showListeners;
  
  private MotionSpec showMotionSpec;
  
  private StateListAnimator stateListAnimator;
  
  private final Matrix tmpMatrix = new Matrix();
  
  private final Rect tmpRect = new Rect();
  
  private final RectF tmpRectF1 = new RectF();
  
  private final RectF tmpRectF2 = new RectF();
  
  private ArrayList<InternalTransformationCallback> transformationCallbacks;
  
  final FloatingActionButton view;
  
  static {
    HIDE_ANIM_DURATION_ATTR = R.attr.motionDurationMedium1;
    HIDE_ANIM_EASING_ATTR = R.attr.motionEasingEmphasizedAccelerateInterpolator;
    PRESSED_ENABLED_STATE_SET = new int[] { 16842919, 16842910 };
    HOVERED_FOCUSED_ENABLED_STATE_SET = new int[] { 16843623, 16842908, 16842910 };
    FOCUSED_ENABLED_STATE_SET = new int[] { 16842908, 16842910 };
    HOVERED_ENABLED_STATE_SET = new int[] { 16843623, 16842910 };
    ENABLED_STATE_SET = new int[] { 16842910 };
    EMPTY_STATE_SET = new int[0];
  }
  
  FloatingActionButtonImpl(FloatingActionButton paramFloatingActionButton, ShadowViewDelegate paramShadowViewDelegate) {
    this.view = paramFloatingActionButton;
    this.shadowViewDelegate = paramShadowViewDelegate;
  }
  
  private void calculateImageMatrixFromScale(float paramFloat, Matrix paramMatrix) {
    paramMatrix.reset();
    Drawable drawable = this.view.getDrawable();
    if (drawable != null && this.maxImageSize != 0) {
      RectF rectF1 = this.tmpRectF1;
      RectF rectF2 = this.tmpRectF2;
      rectF1.set(0.0F, 0.0F, drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight());
      int i = this.maxImageSize;
      rectF2.set(0.0F, 0.0F, i, i);
      paramMatrix.setRectToRect(rectF1, rectF2, Matrix.ScaleToFit.CENTER);
      i = this.maxImageSize;
      paramMatrix.postScale(paramFloat, paramFloat, i / 2.0F, i / 2.0F);
    } 
  }
  
  private AnimatorSet createAnimator(MotionSpec paramMotionSpec, float paramFloat1, float paramFloat2, float paramFloat3) {
    ArrayList<ObjectAnimator> arrayList = new ArrayList();
    ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(this.view, View.ALPHA, new float[] { paramFloat1 });
    paramMotionSpec.getTiming("opacity").apply((Animator)objectAnimator);
    arrayList.add(objectAnimator);
    objectAnimator = ObjectAnimator.ofFloat(this.view, View.SCALE_X, new float[] { paramFloat2 });
    paramMotionSpec.getTiming("scale").apply((Animator)objectAnimator);
    workAroundOreoBug(objectAnimator);
    arrayList.add(objectAnimator);
    objectAnimator = ObjectAnimator.ofFloat(this.view, View.SCALE_Y, new float[] { paramFloat2 });
    paramMotionSpec.getTiming("scale").apply((Animator)objectAnimator);
    workAroundOreoBug(objectAnimator);
    arrayList.add(objectAnimator);
    calculateImageMatrixFromScale(paramFloat3, this.tmpMatrix);
    objectAnimator = ObjectAnimator.ofObject(this.view, (Property)new ImageMatrixProperty(), (TypeEvaluator)new MatrixEvaluator() {
          final FloatingActionButtonImpl this$0;
          
          public Matrix evaluate(float param1Float, Matrix param1Matrix1, Matrix param1Matrix2) {
            FloatingActionButtonImpl.access$202(FloatingActionButtonImpl.this, param1Float);
            return super.evaluate(param1Float, param1Matrix1, param1Matrix2);
          }
        }(Object[])new Matrix[] { new Matrix(this.tmpMatrix) });
    paramMotionSpec.getTiming("iconScale").apply((Animator)objectAnimator);
    arrayList.add(objectAnimator);
    AnimatorSet animatorSet = new AnimatorSet();
    AnimatorSetCompat.playTogether(animatorSet, arrayList);
    return animatorSet;
  }
  
  private AnimatorSet createDefaultAnimator(float paramFloat1, float paramFloat2, float paramFloat3, int paramInt1, int paramInt2) {
    AnimatorSet animatorSet = new AnimatorSet();
    ArrayList<ValueAnimator> arrayList = new ArrayList();
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
    valueAnimator.addUpdateListener(new FloatingActionButtonImpl$$ExternalSyntheticLambda0(this, this.view.getAlpha(), paramFloat1, this.view.getScaleX(), paramFloat2, this.view.getScaleY(), this.imageMatrixScale, paramFloat3, new Matrix(this.tmpMatrix)));
    arrayList.add(valueAnimator);
    AnimatorSetCompat.playTogether(animatorSet, arrayList);
    animatorSet.setDuration(MotionUtils.resolveThemeDuration(this.view.getContext(), paramInt1, this.view.getContext().getResources().getInteger(R.integer.material_motion_duration_long_1)));
    animatorSet.setInterpolator(MotionUtils.resolveThemeInterpolator(this.view.getContext(), paramInt2, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR));
    return animatorSet;
  }
  
  private StateListAnimator createDefaultStateListAnimator(float paramFloat1, float paramFloat2, float paramFloat3) {
    StateListAnimator stateListAnimator = new StateListAnimator();
    stateListAnimator.addState(PRESSED_ENABLED_STATE_SET, createElevationAnimator(paramFloat1, paramFloat3));
    stateListAnimator.addState(HOVERED_FOCUSED_ENABLED_STATE_SET, createElevationAnimator(paramFloat1, paramFloat2));
    stateListAnimator.addState(FOCUSED_ENABLED_STATE_SET, createElevationAnimator(paramFloat1, paramFloat2));
    stateListAnimator.addState(HOVERED_ENABLED_STATE_SET, createElevationAnimator(paramFloat1, paramFloat2));
    AnimatorSet animatorSet = new AnimatorSet();
    ArrayList<ObjectAnimator> arrayList = new ArrayList();
    arrayList.add(ObjectAnimator.ofFloat(this.view, "elevation", new float[] { paramFloat1 }).setDuration(0L));
    arrayList.add(ObjectAnimator.ofFloat(this.view, View.TRANSLATION_Z, new float[] { 0.0F }).setDuration(100L));
    animatorSet.playSequentially(arrayList.<Animator>toArray(new Animator[0]));
    animatorSet.setInterpolator(ELEVATION_ANIM_INTERPOLATOR);
    stateListAnimator.addState(ENABLED_STATE_SET, (Animator)animatorSet);
    stateListAnimator.addState(EMPTY_STATE_SET, createElevationAnimator(0.0F, 0.0F));
    return stateListAnimator;
  }
  
  private Animator createElevationAnimator(float paramFloat1, float paramFloat2) {
    AnimatorSet animatorSet = new AnimatorSet();
    animatorSet.play((Animator)ObjectAnimator.ofFloat(this.view, "elevation", new float[] { paramFloat1 }).setDuration(0L)).with((Animator)ObjectAnimator.ofFloat(this.view, View.TRANSLATION_Z, new float[] { paramFloat2 }).setDuration(100L));
    animatorSet.setInterpolator(ELEVATION_ANIM_INTERPOLATOR);
    return (Animator)animatorSet;
  }
  
  private boolean shouldAnimateVisibilityChange() {
    boolean bool;
    if (this.view.isLaidOut() && !this.view.isInEditMode()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void workAroundOreoBug(ObjectAnimator paramObjectAnimator) {
    if (Build.VERSION.SDK_INT != 26)
      return; 
    paramObjectAnimator.setEvaluator(new TypeEvaluator<Float>() {
          final FloatEvaluator floatEvaluator = new FloatEvaluator();
          
          final FloatingActionButtonImpl this$0;
          
          public Float evaluate(float param1Float, Float param1Float1, Float param1Float2) {
            float f = this.floatEvaluator.evaluate(param1Float, param1Float1, param1Float2).floatValue();
            param1Float = f;
            if (f < 0.1F)
              param1Float = 0.0F; 
            return Float.valueOf(param1Float);
          }
        });
  }
  
  public void addOnHideAnimationListener(Animator.AnimatorListener paramAnimatorListener) {
    if (this.hideListeners == null)
      this.hideListeners = new ArrayList<>(); 
    this.hideListeners.add(paramAnimatorListener);
  }
  
  void addOnShowAnimationListener(Animator.AnimatorListener paramAnimatorListener) {
    if (this.showListeners == null)
      this.showListeners = new ArrayList<>(); 
    this.showListeners.add(paramAnimatorListener);
  }
  
  void addTransformationCallback(InternalTransformationCallback paramInternalTransformationCallback) {
    if (this.transformationCallbacks == null)
      this.transformationCallbacks = new ArrayList<>(); 
    this.transformationCallbacks.add(paramInternalTransformationCallback);
  }
  
  BorderDrawable createBorderDrawable(int paramInt, ColorStateList paramColorStateList) {
    Context context = this.view.getContext();
    BorderDrawable borderDrawable = new BorderDrawable((ShapeAppearanceModel)Preconditions.checkNotNull(this.shapeAppearance));
    borderDrawable.setGradientColors(ContextCompat.getColor(context, R.color.design_fab_stroke_top_outer_color), ContextCompat.getColor(context, R.color.design_fab_stroke_top_inner_color), ContextCompat.getColor(context, R.color.design_fab_stroke_end_inner_color), ContextCompat.getColor(context, R.color.design_fab_stroke_end_outer_color));
    borderDrawable.setBorderWidth(paramInt);
    borderDrawable.setBorderTint(paramColorStateList);
    return borderDrawable;
  }
  
  MaterialShapeDrawable createShapeDrawable() {
    return new AlwaysStatefulMaterialShapeDrawable((ShapeAppearanceModel)Preconditions.checkNotNull(this.shapeAppearance));
  }
  
  final Drawable getContentBackground() {
    return this.contentBackground;
  }
  
  float getElevation() {
    return this.view.getElevation();
  }
  
  boolean getEnsureMinTouchTargetSize() {
    return this.ensureMinTouchTargetSize;
  }
  
  final MotionSpec getHideMotionSpec() {
    return this.hideMotionSpec;
  }
  
  float getHoveredFocusedTranslationZ() {
    return this.hoveredFocusedTranslationZ;
  }
  
  void getPadding(Rect paramRect) {
    if (this.shadowViewDelegate.isCompatPaddingEnabled()) {
      float f;
      int j = getTouchTargetPadding();
      if (this.shadowPaddingEnabled) {
        f = getElevation() + this.pressedTranslationZ;
      } else {
        f = 0.0F;
      } 
      int i = Math.max(j, (int)Math.ceil(f));
      j = Math.max(j, (int)Math.ceil((f * 1.5F)));
      paramRect.set(i, j, i, j);
    } else if (ignoreExpandBoundsForA11y()) {
      int i = (this.minTouchTargetSize - this.view.getSizeDimension()) / 2;
      paramRect.set(i, i, i, i);
    } else {
      paramRect.set(0, 0, 0, 0);
    } 
  }
  
  float getPressedTranslationZ() {
    return this.pressedTranslationZ;
  }
  
  final ShapeAppearanceModel getShapeAppearance() {
    return this.shapeAppearance;
  }
  
  final MotionSpec getShowMotionSpec() {
    return this.showMotionSpec;
  }
  
  int getTouchTargetPadding() {
    boolean bool = this.ensureMinTouchTargetSize;
    int i = 0;
    if (bool)
      i = Math.max((this.minTouchTargetSize - this.view.getSizeDimension()) / 2, 0); 
    return i;
  }
  
  void hide(final InternalVisibilityChangedListener listener, final boolean fromUser) {
    Iterator<Animator.AnimatorListener> iterator;
    if (isOrWillBeHidden())
      return; 
    Animator animator = this.currentAnimator;
    if (animator != null)
      animator.cancel(); 
    if (shouldAnimateVisibilityChange()) {
      AnimatorSet animatorSet;
      MotionSpec motionSpec = this.hideMotionSpec;
      if (motionSpec != null) {
        animatorSet = createAnimator(motionSpec, 0.0F, 0.0F, 0.0F);
      } else {
        animatorSet = createDefaultAnimator(0.0F, 0.4F, 0.4F, HIDE_ANIM_DURATION_ATTR, HIDE_ANIM_EASING_ATTR);
      } 
      animatorSet.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
            private boolean cancelled;
            
            final FloatingActionButtonImpl this$0;
            
            final boolean val$fromUser;
            
            final FloatingActionButtonImpl.InternalVisibilityChangedListener val$listener;
            
            public void onAnimationCancel(Animator param1Animator) {
              this.cancelled = true;
            }
            
            public void onAnimationEnd(Animator param1Animator) {
              FloatingActionButtonImpl.access$002(FloatingActionButtonImpl.this, 0);
              FloatingActionButtonImpl.access$102(FloatingActionButtonImpl.this, null);
              if (!this.cancelled) {
                byte b;
                FloatingActionButton floatingActionButton = FloatingActionButtonImpl.this.view;
                boolean bool = fromUser;
                if (bool) {
                  b = 8;
                } else {
                  b = 4;
                } 
                floatingActionButton.internalSetVisibility(b, bool);
                FloatingActionButtonImpl.InternalVisibilityChangedListener internalVisibilityChangedListener = listener;
                if (internalVisibilityChangedListener != null)
                  internalVisibilityChangedListener.onHidden(); 
              } 
            }
            
            public void onAnimationStart(Animator param1Animator) {
              FloatingActionButtonImpl.this.view.internalSetVisibility(0, fromUser);
              FloatingActionButtonImpl.access$002(FloatingActionButtonImpl.this, 1);
              FloatingActionButtonImpl.access$102(FloatingActionButtonImpl.this, param1Animator);
              this.cancelled = false;
            }
          });
      ArrayList<Animator.AnimatorListener> arrayList = this.hideListeners;
      if (arrayList != null) {
        iterator = arrayList.iterator();
        while (iterator.hasNext())
          animatorSet.addListener(iterator.next()); 
      } 
      animatorSet.start();
    } else {
      byte b;
      FloatingActionButton floatingActionButton = this.view;
      if (fromUser) {
        b = 8;
      } else {
        b = 4;
      } 
      floatingActionButton.internalSetVisibility(b, fromUser);
      if (iterator != null)
        iterator.onHidden(); 
    } 
  }
  
  final boolean ignoreExpandBoundsForA11y() {
    boolean bool;
    if (this.ensureMinTouchTargetSize && this.view.getSizeDimension() < this.minTouchTargetSize) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  void initializeBackgroundDrawable(ColorStateList paramColorStateList1, PorterDuff.Mode paramMode, ColorStateList paramColorStateList2, int paramInt) {
    MaterialShapeDrawable materialShapeDrawable1;
    MaterialShapeDrawable materialShapeDrawable2 = createShapeDrawable();
    this.shapeDrawable = materialShapeDrawable2;
    materialShapeDrawable2.setTintList(paramColorStateList1);
    if (paramMode != null)
      this.shapeDrawable.setTintMode(paramMode); 
    this.shapeDrawable.initializeElevationOverlay(this.view.getContext());
    if (paramInt > 0) {
      this.borderDrawable = createBorderDrawable(paramInt, paramColorStateList1);
      LayerDrawable layerDrawable = new LayerDrawable(new Drawable[] { (Drawable)Preconditions.checkNotNull(this.borderDrawable), (Drawable)Preconditions.checkNotNull(this.shapeDrawable) });
    } else {
      this.borderDrawable = null;
      materialShapeDrawable1 = this.shapeDrawable;
    } 
    RippleDrawable rippleDrawable = new RippleDrawable(RippleUtils.sanitizeRippleDrawableColor(paramColorStateList2), (Drawable)materialShapeDrawable1, null);
    this.rippleDrawable = (Drawable)rippleDrawable;
    this.contentBackground = (Drawable)rippleDrawable;
  }
  
  boolean isOrWillBeHidden() {
    int i = this.view.getVisibility();
    boolean bool2 = false;
    boolean bool1 = false;
    if (i == 0) {
      if (this.animState == 1)
        bool1 = true; 
      return bool1;
    } 
    bool1 = bool2;
    if (this.animState != 2)
      bool1 = true; 
    return bool1;
  }
  
  boolean isOrWillBeShown() {
    int i = this.view.getVisibility();
    boolean bool2 = false;
    boolean bool1 = false;
    if (i != 0) {
      if (this.animState == 2)
        bool1 = true; 
      return bool1;
    } 
    bool1 = bool2;
    if (this.animState != 1)
      bool1 = true; 
    return bool1;
  }
  
  void onAttachedToWindow() {
    MaterialShapeDrawable materialShapeDrawable = this.shapeDrawable;
    if (materialShapeDrawable != null)
      MaterialShapeUtils.setParentAbsoluteElevation((View)this.view, materialShapeDrawable); 
  }
  
  void onCompatShadowChanged() {
    updatePadding();
  }
  
  void onDetachedFromWindow() {
    ViewTreeObserver viewTreeObserver = this.view.getViewTreeObserver();
    ViewTreeObserver.OnPreDrawListener onPreDrawListener = this.preDrawListener;
    if (onPreDrawListener != null) {
      viewTreeObserver.removeOnPreDrawListener(onPreDrawListener);
      this.preDrawListener = null;
    } 
  }
  
  void onDrawableStateChangedForLollipop() {
    if (this.view.isEnabled()) {
      this.view.setElevation(this.elevation);
      if (this.view.isPressed()) {
        this.view.setTranslationZ(this.pressedTranslationZ);
      } else {
        if (this.view.isFocused() || this.view.isHovered()) {
          this.view.setTranslationZ(this.hoveredFocusedTranslationZ);
          return;
        } 
        this.view.setTranslationZ(0.0F);
      } 
    } else {
      this.view.setElevation(0.0F);
      this.view.setTranslationZ(0.0F);
    } 
  }
  
  void onElevationsChanged(float paramFloat1, float paramFloat2, float paramFloat3) {
    if (this.view.getStateListAnimator() == this.stateListAnimator) {
      StateListAnimator stateListAnimator = createDefaultStateListAnimator(paramFloat1, paramFloat2, paramFloat3);
      this.stateListAnimator = stateListAnimator;
      this.view.setStateListAnimator(stateListAnimator);
    } 
    if (shouldAddPadding())
      updatePadding(); 
  }
  
  void onPaddingUpdated(Rect paramRect) {
    Preconditions.checkNotNull(this.contentBackground, "Didn't initialize content background");
    if (shouldAddPadding()) {
      InsetDrawable insetDrawable = new InsetDrawable(this.contentBackground, paramRect.left, paramRect.top, paramRect.right, paramRect.bottom);
      this.shadowViewDelegate.setBackgroundDrawable((Drawable)insetDrawable);
    } else {
      this.shadowViewDelegate.setBackgroundDrawable(this.contentBackground);
    } 
  }
  
  void onScaleChanged() {
    ArrayList<InternalTransformationCallback> arrayList = this.transformationCallbacks;
    if (arrayList != null) {
      Iterator<InternalTransformationCallback> iterator = arrayList.iterator();
      while (iterator.hasNext())
        ((InternalTransformationCallback)iterator.next()).onScaleChanged(); 
    } 
  }
  
  void onTranslationChanged() {
    ArrayList<InternalTransformationCallback> arrayList = this.transformationCallbacks;
    if (arrayList != null) {
      Iterator<InternalTransformationCallback> iterator = arrayList.iterator();
      while (iterator.hasNext())
        ((InternalTransformationCallback)iterator.next()).onTranslationChanged(); 
    } 
  }
  
  public void removeOnHideAnimationListener(Animator.AnimatorListener paramAnimatorListener) {
    ArrayList<Animator.AnimatorListener> arrayList = this.hideListeners;
    if (arrayList == null)
      return; 
    arrayList.remove(paramAnimatorListener);
  }
  
  void removeOnShowAnimationListener(Animator.AnimatorListener paramAnimatorListener) {
    ArrayList<Animator.AnimatorListener> arrayList = this.showListeners;
    if (arrayList == null)
      return; 
    arrayList.remove(paramAnimatorListener);
  }
  
  void removeTransformationCallback(InternalTransformationCallback paramInternalTransformationCallback) {
    ArrayList<InternalTransformationCallback> arrayList = this.transformationCallbacks;
    if (arrayList == null)
      return; 
    arrayList.remove(paramInternalTransformationCallback);
  }
  
  void setBackgroundTintList(ColorStateList paramColorStateList) {
    MaterialShapeDrawable materialShapeDrawable = this.shapeDrawable;
    if (materialShapeDrawable != null)
      materialShapeDrawable.setTintList(paramColorStateList); 
    BorderDrawable borderDrawable = this.borderDrawable;
    if (borderDrawable != null)
      borderDrawable.setBorderTint(paramColorStateList); 
  }
  
  void setBackgroundTintMode(PorterDuff.Mode paramMode) {
    MaterialShapeDrawable materialShapeDrawable = this.shapeDrawable;
    if (materialShapeDrawable != null)
      materialShapeDrawable.setTintMode(paramMode); 
  }
  
  final void setElevation(float paramFloat) {
    if (this.elevation != paramFloat) {
      this.elevation = paramFloat;
      onElevationsChanged(paramFloat, this.hoveredFocusedTranslationZ, this.pressedTranslationZ);
    } 
  }
  
  void setEnsureMinTouchTargetSize(boolean paramBoolean) {
    this.ensureMinTouchTargetSize = paramBoolean;
  }
  
  final void setHideMotionSpec(MotionSpec paramMotionSpec) {
    this.hideMotionSpec = paramMotionSpec;
  }
  
  final void setHoveredFocusedTranslationZ(float paramFloat) {
    if (this.hoveredFocusedTranslationZ != paramFloat) {
      this.hoveredFocusedTranslationZ = paramFloat;
      onElevationsChanged(this.elevation, paramFloat, this.pressedTranslationZ);
    } 
  }
  
  final void setImageMatrixScale(float paramFloat) {
    this.imageMatrixScale = paramFloat;
    Matrix matrix = this.tmpMatrix;
    calculateImageMatrixFromScale(paramFloat, matrix);
    this.view.setImageMatrix(matrix);
  }
  
  final void setMaxImageSize(int paramInt) {
    if (this.maxImageSize != paramInt) {
      this.maxImageSize = paramInt;
      updateImageMatrixScale();
    } 
  }
  
  void setMinTouchTargetSize(int paramInt) {
    this.minTouchTargetSize = paramInt;
  }
  
  final void setPressedTranslationZ(float paramFloat) {
    if (this.pressedTranslationZ != paramFloat) {
      this.pressedTranslationZ = paramFloat;
      onElevationsChanged(this.elevation, this.hoveredFocusedTranslationZ, paramFloat);
    } 
  }
  
  void setRippleColor(ColorStateList paramColorStateList) {
    Drawable drawable = this.rippleDrawable;
    if (drawable instanceof RippleDrawable) {
      ((RippleDrawable)drawable).setColor(RippleUtils.sanitizeRippleDrawableColor(paramColorStateList));
    } else if (drawable != null) {
      drawable.setTintList(RippleUtils.sanitizeRippleDrawableColor(paramColorStateList));
    } 
  }
  
  void setShadowPaddingEnabled(boolean paramBoolean) {
    this.shadowPaddingEnabled = paramBoolean;
    updatePadding();
  }
  
  final void setShapeAppearance(ShapeAppearanceModel paramShapeAppearanceModel) {
    this.shapeAppearance = paramShapeAppearanceModel;
    MaterialShapeDrawable materialShapeDrawable = this.shapeDrawable;
    if (materialShapeDrawable != null)
      materialShapeDrawable.setShapeAppearanceModel(paramShapeAppearanceModel); 
    Drawable drawable = this.rippleDrawable;
    if (drawable instanceof Shapeable)
      ((Shapeable)drawable).setShapeAppearanceModel(paramShapeAppearanceModel); 
    drawable = this.borderDrawable;
    if (drawable != null)
      drawable.setShapeAppearanceModel(paramShapeAppearanceModel); 
  }
  
  final void setShowMotionSpec(MotionSpec paramMotionSpec) {
    this.showMotionSpec = paramMotionSpec;
  }
  
  boolean shouldAddPadding() {
    return (this.shadowViewDelegate.isCompatPaddingEnabled() || ignoreExpandBoundsForA11y());
  }
  
  void show(final InternalVisibilityChangedListener listener, final boolean fromUser) {
    Iterator<Animator.AnimatorListener> iterator;
    boolean bool;
    if (isOrWillBeShown())
      return; 
    Animator animator = this.currentAnimator;
    if (animator != null)
      animator.cancel(); 
    if (this.showMotionSpec == null) {
      bool = true;
    } else {
      bool = false;
    } 
    if (shouldAnimateVisibilityChange()) {
      AnimatorSet animatorSet;
      if (this.view.getVisibility() != 0) {
        FloatingActionButton floatingActionButton = this.view;
        float f2 = 0.0F;
        floatingActionButton.setAlpha(0.0F);
        floatingActionButton = this.view;
        if (bool) {
          f1 = 0.4F;
        } else {
          f1 = 0.0F;
        } 
        floatingActionButton.setScaleY(f1);
        floatingActionButton = this.view;
        if (bool) {
          f1 = 0.4F;
        } else {
          f1 = 0.0F;
        } 
        floatingActionButton.setScaleX(f1);
        float f1 = f2;
        if (bool)
          f1 = 0.4F; 
        setImageMatrixScale(f1);
      } 
      MotionSpec motionSpec = this.showMotionSpec;
      if (motionSpec != null) {
        animatorSet = createAnimator(motionSpec, 1.0F, 1.0F, 1.0F);
      } else {
        animatorSet = createDefaultAnimator(1.0F, 1.0F, 1.0F, SHOW_ANIM_DURATION_ATTR, SHOW_ANIM_EASING_ATTR);
      } 
      animatorSet.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
            final FloatingActionButtonImpl this$0;
            
            final boolean val$fromUser;
            
            final FloatingActionButtonImpl.InternalVisibilityChangedListener val$listener;
            
            public void onAnimationEnd(Animator param1Animator) {
              FloatingActionButtonImpl.access$002(FloatingActionButtonImpl.this, 0);
              FloatingActionButtonImpl.access$102(FloatingActionButtonImpl.this, null);
              FloatingActionButtonImpl.InternalVisibilityChangedListener internalVisibilityChangedListener = listener;
              if (internalVisibilityChangedListener != null)
                internalVisibilityChangedListener.onShown(); 
            }
            
            public void onAnimationStart(Animator param1Animator) {
              FloatingActionButtonImpl.this.view.internalSetVisibility(0, fromUser);
              FloatingActionButtonImpl.access$002(FloatingActionButtonImpl.this, 2);
              FloatingActionButtonImpl.access$102(FloatingActionButtonImpl.this, param1Animator);
            }
          });
      ArrayList<Animator.AnimatorListener> arrayList = this.showListeners;
      if (arrayList != null) {
        iterator = arrayList.iterator();
        while (iterator.hasNext())
          animatorSet.addListener(iterator.next()); 
      } 
      animatorSet.start();
    } else {
      this.view.internalSetVisibility(0, fromUser);
      this.view.setAlpha(1.0F);
      this.view.setScaleY(1.0F);
      this.view.setScaleX(1.0F);
      setImageMatrixScale(1.0F);
      if (iterator != null)
        iterator.onShown(); 
    } 
  }
  
  final void updateImageMatrixScale() {
    setImageMatrixScale(this.imageMatrixScale);
  }
  
  final void updatePadding() {
    Rect rect = this.tmpRect;
    getPadding(rect);
    onPaddingUpdated(rect);
    this.shadowViewDelegate.setShadowPadding(rect.left, rect.top, rect.right, rect.bottom);
  }
  
  void updateShapeElevation(float paramFloat) {
    MaterialShapeDrawable materialShapeDrawable = this.shapeDrawable;
    if (materialShapeDrawable != null)
      materialShapeDrawable.setElevation(paramFloat); 
  }
  
  static class AlwaysStatefulMaterialShapeDrawable extends MaterialShapeDrawable {
    AlwaysStatefulMaterialShapeDrawable(ShapeAppearanceModel param1ShapeAppearanceModel) {
      super(param1ShapeAppearanceModel);
    }
    
    public boolean isStateful() {
      return true;
    }
  }
  
  static interface InternalTransformationCallback {
    void onScaleChanged();
    
    void onTranslationChanged();
  }
  
  static interface InternalVisibilityChangedListener {
    void onHidden();
    
    void onShown();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\floatingactionbutton\FloatingActionButtonImpl.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */