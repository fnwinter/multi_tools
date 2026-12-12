package com.google.android.material.transition.platform;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.PointF;
import android.graphics.RectF;
import android.graphics.Region;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.transition.PathMotion;
import android.transition.Transition;
import android.transition.TransitionValues;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.canvas.CanvasCompat;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.ShapeAppearanceModel;
import com.google.android.material.shape.Shapeable;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

public final class MaterialContainerTransform extends Transition {
  private static final ProgressThresholdsGroup DEFAULT_ENTER_THRESHOLDS;
  
  private static final ProgressThresholdsGroup DEFAULT_ENTER_THRESHOLDS_ARC;
  
  private static final ProgressThresholdsGroup DEFAULT_RETURN_THRESHOLDS;
  
  private static final ProgressThresholdsGroup DEFAULT_RETURN_THRESHOLDS_ARC;
  
  private static final float ELEVATION_NOT_SET = -1.0F;
  
  public static final int FADE_MODE_CROSS = 2;
  
  public static final int FADE_MODE_IN = 0;
  
  public static final int FADE_MODE_OUT = 1;
  
  public static final int FADE_MODE_THROUGH = 3;
  
  public static final int FIT_MODE_AUTO = 0;
  
  public static final int FIT_MODE_HEIGHT = 2;
  
  public static final int FIT_MODE_WIDTH = 1;
  
  private static final String PROP_BOUNDS = "materialContainerTransition:bounds";
  
  private static final String PROP_SHAPE_APPEARANCE = "materialContainerTransition:shapeAppearance";
  
  private static final String TAG = "MaterialContainerTransform";
  
  public static final int TRANSITION_DIRECTION_AUTO = 0;
  
  public static final int TRANSITION_DIRECTION_ENTER = 1;
  
  public static final int TRANSITION_DIRECTION_RETURN = 2;
  
  private static final String[] TRANSITION_PROPS = new String[] { "materialContainerTransition:bounds", "materialContainerTransition:shapeAppearance" };
  
  private boolean appliedThemeValues;
  
  private int containerColor;
  
  private boolean drawDebugEnabled;
  
  private int drawingViewId;
  
  private boolean elevationShadowEnabled;
  
  private int endContainerColor;
  
  private float endElevation;
  
  private ShapeAppearanceModel endShapeAppearanceModel;
  
  private View endView;
  
  private int endViewId;
  
  private int fadeMode;
  
  private ProgressThresholds fadeProgressThresholds;
  
  private int fitMode;
  
  private boolean holdAtEndEnabled;
  
  private boolean pathMotionCustom;
  
  private ProgressThresholds scaleMaskProgressThresholds;
  
  private ProgressThresholds scaleProgressThresholds;
  
  private int scrimColor;
  
  private ProgressThresholds shapeMaskProgressThresholds;
  
  private int startContainerColor;
  
  private float startElevation;
  
  private ShapeAppearanceModel startShapeAppearanceModel;
  
  private View startView;
  
  private int startViewId;
  
  private int transitionDirection;
  
  static {
    DEFAULT_ENTER_THRESHOLDS = new ProgressThresholdsGroup(new ProgressThresholds(0.0F, 0.25F), new ProgressThresholds(0.0F, 1.0F), new ProgressThresholds(0.0F, 1.0F), new ProgressThresholds(0.0F, 0.75F));
    DEFAULT_RETURN_THRESHOLDS = new ProgressThresholdsGroup(new ProgressThresholds(0.6F, 0.9F), new ProgressThresholds(0.0F, 1.0F), new ProgressThresholds(0.0F, 0.9F), new ProgressThresholds(0.3F, 0.9F));
    DEFAULT_ENTER_THRESHOLDS_ARC = new ProgressThresholdsGroup(new ProgressThresholds(0.1F, 0.4F), new ProgressThresholds(0.1F, 1.0F), new ProgressThresholds(0.1F, 1.0F), new ProgressThresholds(0.1F, 0.9F));
    DEFAULT_RETURN_THRESHOLDS_ARC = new ProgressThresholdsGroup(new ProgressThresholds(0.6F, 0.9F), new ProgressThresholds(0.0F, 0.9F), new ProgressThresholds(0.0F, 0.9F), new ProgressThresholds(0.2F, 0.9F));
  }
  
  public MaterialContainerTransform() {
    boolean bool = false;
    this.drawDebugEnabled = false;
    this.holdAtEndEnabled = false;
    this.pathMotionCustom = false;
    this.appliedThemeValues = false;
    this.drawingViewId = 16908290;
    this.startViewId = -1;
    this.endViewId = -1;
    this.containerColor = 0;
    this.startContainerColor = 0;
    this.endContainerColor = 0;
    this.scrimColor = 1375731712;
    this.transitionDirection = 0;
    this.fadeMode = 0;
    this.fitMode = 0;
    if (Build.VERSION.SDK_INT >= 28)
      bool = true; 
    this.elevationShadowEnabled = bool;
    this.startElevation = -1.0F;
    this.endElevation = -1.0F;
  }
  
  public MaterialContainerTransform(Context paramContext, boolean paramBoolean) {
    boolean bool = false;
    this.drawDebugEnabled = false;
    this.holdAtEndEnabled = false;
    this.pathMotionCustom = false;
    this.appliedThemeValues = false;
    this.drawingViewId = 16908290;
    this.startViewId = -1;
    this.endViewId = -1;
    this.containerColor = 0;
    this.startContainerColor = 0;
    this.endContainerColor = 0;
    this.scrimColor = 1375731712;
    this.transitionDirection = 0;
    this.fadeMode = 0;
    this.fitMode = 0;
    if (Build.VERSION.SDK_INT >= 28)
      bool = true; 
    this.elevationShadowEnabled = bool;
    this.startElevation = -1.0F;
    this.endElevation = -1.0F;
    maybeApplyThemeValues(paramContext, paramBoolean);
    this.appliedThemeValues = true;
  }
  
  private ProgressThresholdsGroup buildThresholdsGroup(boolean paramBoolean) {
    PathMotion pathMotion = getPathMotion();
    return (pathMotion instanceof android.transition.ArcMotion || pathMotion instanceof MaterialArcMotion) ? getThresholdsOrDefault(paramBoolean, DEFAULT_ENTER_THRESHOLDS_ARC, DEFAULT_RETURN_THRESHOLDS_ARC) : getThresholdsOrDefault(paramBoolean, DEFAULT_ENTER_THRESHOLDS, DEFAULT_RETURN_THRESHOLDS);
  }
  
  private static RectF calculateDrawableBounds(View paramView1, View paramView2, float paramFloat1, float paramFloat2) {
    RectF rectF;
    if (paramView2 != null) {
      rectF = TransitionUtils.getLocationInWindow(paramView2);
      rectF.offset(paramFloat1, paramFloat2);
      return rectF;
    } 
    return new RectF(0.0F, 0.0F, rectF.getWidth(), rectF.getHeight());
  }
  
  private static ShapeAppearanceModel captureShapeAppearance(View paramView, RectF paramRectF, ShapeAppearanceModel paramShapeAppearanceModel) {
    return TransitionUtils.convertToRelativeCornerSizes(getShapeAppearance(paramView, paramShapeAppearanceModel), paramRectF);
  }
  
  private static void captureValues(TransitionValues paramTransitionValues, View paramView, int paramInt, ShapeAppearanceModel paramShapeAppearanceModel) {
    if (paramInt != -1) {
      paramTransitionValues.view = TransitionUtils.findDescendantOrAncestorById(paramTransitionValues.view, paramInt);
    } else if (paramView != null) {
      paramTransitionValues.view = paramView;
    } else if (paramTransitionValues.view.getTag(R.id.mtrl_motion_snapshot_view) instanceof View) {
      paramView = (View)paramTransitionValues.view.getTag(R.id.mtrl_motion_snapshot_view);
      paramTransitionValues.view.setTag(R.id.mtrl_motion_snapshot_view, null);
      paramTransitionValues.view = paramView;
    } 
    View view = paramTransitionValues.view;
    if (view.isLaidOut() || view.getWidth() != 0 || view.getHeight() != 0) {
      RectF rectF;
      if (view.getParent() == null) {
        rectF = TransitionUtils.getRelativeBounds(view);
      } else {
        rectF = TransitionUtils.getLocationInWindow(view);
      } 
      paramTransitionValues.values.put("materialContainerTransition:bounds", rectF);
      paramTransitionValues.values.put("materialContainerTransition:shapeAppearance", captureShapeAppearance(view, rectF, paramShapeAppearanceModel));
    } 
  }
  
  private static float getElevationOrDefault(float paramFloat, View paramView) {
    if (paramFloat == -1.0F)
      paramFloat = paramView.getElevation(); 
    return paramFloat;
  }
  
  private static ShapeAppearanceModel getShapeAppearance(View paramView, ShapeAppearanceModel paramShapeAppearanceModel) {
    if (paramShapeAppearanceModel != null)
      return paramShapeAppearanceModel; 
    if (paramView.getTag(R.id.mtrl_motion_snapshot_view) instanceof ShapeAppearanceModel)
      return (ShapeAppearanceModel)paramView.getTag(R.id.mtrl_motion_snapshot_view); 
    Context context = paramView.getContext();
    int i = getTransitionShapeAppearanceResId(context);
    return (i != -1) ? ShapeAppearanceModel.builder(context, i, 0).build() : ((paramView instanceof Shapeable) ? ((Shapeable)paramView).getShapeAppearanceModel() : ShapeAppearanceModel.builder().build());
  }
  
  private ProgressThresholdsGroup getThresholdsOrDefault(boolean paramBoolean, ProgressThresholdsGroup paramProgressThresholdsGroup1, ProgressThresholdsGroup paramProgressThresholdsGroup2) {
    if (!paramBoolean)
      paramProgressThresholdsGroup1 = paramProgressThresholdsGroup2; 
    return new ProgressThresholdsGroup(TransitionUtils.<ProgressThresholds>defaultIfNull(this.fadeProgressThresholds, paramProgressThresholdsGroup1.fade), TransitionUtils.<ProgressThresholds>defaultIfNull(this.scaleProgressThresholds, paramProgressThresholdsGroup1.scale), TransitionUtils.<ProgressThresholds>defaultIfNull(this.scaleMaskProgressThresholds, paramProgressThresholdsGroup1.scaleMask), TransitionUtils.<ProgressThresholds>defaultIfNull(this.shapeMaskProgressThresholds, paramProgressThresholdsGroup1.shapeMask));
  }
  
  private static int getTransitionShapeAppearanceResId(Context paramContext) {
    TypedArray typedArray = paramContext.obtainStyledAttributes(new int[] { R.attr.transitionShapeAppearance });
    int i = typedArray.getResourceId(0, -1);
    typedArray.recycle();
    return i;
  }
  
  private boolean isEntering(RectF paramRectF1, RectF paramRectF2) {
    int i = this.transitionDirection;
    boolean bool = false;
    if (i != 0) {
      if (i != 1) {
        if (i == 2)
          return false; 
        throw new IllegalArgumentException("Invalid transition direction: " + this.transitionDirection);
      } 
      return true;
    } 
    if (TransitionUtils.calculateArea(paramRectF2) > TransitionUtils.calculateArea(paramRectF1))
      bool = true; 
    return bool;
  }
  
  private void maybeApplyThemeValues(Context paramContext, boolean paramBoolean) {
    int i;
    TransitionUtils.maybeApplyThemeInterpolator(this, paramContext, R.attr.motionEasingEmphasizedInterpolator, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR);
    if (paramBoolean) {
      i = R.attr.motionDurationLong2;
    } else {
      i = R.attr.motionDurationMedium4;
    } 
    TransitionUtils.maybeApplyThemeDuration(this, paramContext, i);
    if (!this.pathMotionCustom)
      TransitionUtils.maybeApplyThemePath(this, paramContext, R.attr.motionPath); 
  }
  
  public void captureEndValues(TransitionValues paramTransitionValues) {
    captureValues(paramTransitionValues, this.endView, this.endViewId, this.endShapeAppearanceModel);
  }
  
  public void captureStartValues(TransitionValues paramTransitionValues) {
    captureValues(paramTransitionValues, this.startView, this.startViewId, this.startShapeAppearanceModel);
  }
  
  public Animator createAnimator(ViewGroup paramViewGroup, TransitionValues paramTransitionValues1, TransitionValues paramTransitionValues2) {
    if (paramTransitionValues1 != null && paramTransitionValues2 != null) {
      View view1;
      final View drawingView;
      RectF rectF3 = (RectF)paramTransitionValues1.values.get("materialContainerTransition:bounds");
      ShapeAppearanceModel shapeAppearanceModel1 = (ShapeAppearanceModel)paramTransitionValues1.values.get("materialContainerTransition:shapeAppearance");
      if (rectF3 == null || shapeAppearanceModel1 == null) {
        Log.w(TAG, "Skipping due to null start bounds. Ensure start view is laid out and measured.");
        return null;
      } 
      RectF rectF2 = (RectF)paramTransitionValues2.values.get("materialContainerTransition:bounds");
      ShapeAppearanceModel shapeAppearanceModel2 = (ShapeAppearanceModel)paramTransitionValues2.values.get("materialContainerTransition:shapeAppearance");
      if (rectF2 == null || shapeAppearanceModel2 == null) {
        Log.w(TAG, "Skipping due to null end bounds. Ensure end view is laid out and measured.");
        return null;
      } 
      final View startView = paramTransitionValues1.view;
      final View endView = paramTransitionValues2.view;
      if (view4.getParent() != null) {
        view1 = view4;
      } else {
        view1 = view3;
      } 
      if (this.drawingViewId == view1.getId()) {
        view2 = (View)view1.getParent();
        View view = view1;
      } else {
        view2 = TransitionUtils.findAncestorById(view1, this.drawingViewId);
        paramTransitionValues2 = null;
      } 
      RectF rectF4 = TransitionUtils.getLocationInWindow(view2);
      float f1 = -rectF4.left;
      float f2 = -rectF4.top;
      RectF rectF1 = calculateDrawableBounds(view2, (View)paramTransitionValues2, f1, f2);
      rectF3.offset(f1, f2);
      rectF2.offset(f1, f2);
      boolean bool = isEntering(rectF3, rectF2);
      if (!this.appliedThemeValues)
        maybeApplyThemeValues(view1.getContext(), bool); 
      final TransitionDrawable transitionDrawable = new TransitionDrawable(getPathMotion(), view3, rectF3, shapeAppearanceModel1, getElevationOrDefault(this.startElevation, view3), view4, rectF2, shapeAppearanceModel2, getElevationOrDefault(this.endElevation, view4), this.containerColor, this.startContainerColor, this.endContainerColor, this.scrimColor, bool, this.elevationShadowEnabled, FadeModeEvaluators.get(this.fadeMode, bool), FitModeEvaluators.get(this.fitMode, bool, rectF3, rectF2), buildThresholdsGroup(bool), this.drawDebugEnabled);
      transitionDrawable.setBounds(Math.round(rectF1.left), Math.round(rectF1.top), Math.round(rectF1.right), Math.round(rectF1.bottom));
      ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
      valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final MaterialContainerTransform this$0;
            
            final MaterialContainerTransform.TransitionDrawable val$transitionDrawable;
            
            public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
              transitionDrawable.setProgress(param1ValueAnimator.getAnimatedFraction());
            }
          });
      addListener(new TransitionListenerAdapter() {
            final MaterialContainerTransform this$0;
            
            final View val$drawingView;
            
            final View val$endView;
            
            final View val$startView;
            
            final MaterialContainerTransform.TransitionDrawable val$transitionDrawable;
            
            public void onTransitionEnd(Transition param1Transition) {
              MaterialContainerTransform.this.removeListener(this);
              if (MaterialContainerTransform.this.holdAtEndEnabled)
                return; 
              startView.setAlpha(1.0F);
              endView.setAlpha(1.0F);
              drawingView.getOverlay().remove(transitionDrawable);
            }
            
            public void onTransitionStart(Transition param1Transition) {
              drawingView.getOverlay().add(transitionDrawable);
              startView.setAlpha(0.0F);
              endView.setAlpha(0.0F);
            }
          });
      return (Animator)valueAnimator;
    } 
    return null;
  }
  
  public int getContainerColor() {
    return this.containerColor;
  }
  
  public int getDrawingViewId() {
    return this.drawingViewId;
  }
  
  public int getEndContainerColor() {
    return this.endContainerColor;
  }
  
  public float getEndElevation() {
    return this.endElevation;
  }
  
  public ShapeAppearanceModel getEndShapeAppearanceModel() {
    return this.endShapeAppearanceModel;
  }
  
  public View getEndView() {
    return this.endView;
  }
  
  public int getEndViewId() {
    return this.endViewId;
  }
  
  public int getFadeMode() {
    return this.fadeMode;
  }
  
  public ProgressThresholds getFadeProgressThresholds() {
    return this.fadeProgressThresholds;
  }
  
  public int getFitMode() {
    return this.fitMode;
  }
  
  public ProgressThresholds getScaleMaskProgressThresholds() {
    return this.scaleMaskProgressThresholds;
  }
  
  public ProgressThresholds getScaleProgressThresholds() {
    return this.scaleProgressThresholds;
  }
  
  public int getScrimColor() {
    return this.scrimColor;
  }
  
  public ProgressThresholds getShapeMaskProgressThresholds() {
    return this.shapeMaskProgressThresholds;
  }
  
  public int getStartContainerColor() {
    return this.startContainerColor;
  }
  
  public float getStartElevation() {
    return this.startElevation;
  }
  
  public ShapeAppearanceModel getStartShapeAppearanceModel() {
    return this.startShapeAppearanceModel;
  }
  
  public View getStartView() {
    return this.startView;
  }
  
  public int getStartViewId() {
    return this.startViewId;
  }
  
  public int getTransitionDirection() {
    return this.transitionDirection;
  }
  
  public String[] getTransitionProperties() {
    return TRANSITION_PROPS;
  }
  
  public boolean isDrawDebugEnabled() {
    return this.drawDebugEnabled;
  }
  
  public boolean isElevationShadowEnabled() {
    return this.elevationShadowEnabled;
  }
  
  public boolean isHoldAtEndEnabled() {
    return this.holdAtEndEnabled;
  }
  
  public void setAllContainerColors(int paramInt) {
    this.containerColor = paramInt;
    this.startContainerColor = paramInt;
    this.endContainerColor = paramInt;
  }
  
  public void setContainerColor(int paramInt) {
    this.containerColor = paramInt;
  }
  
  public void setDrawDebugEnabled(boolean paramBoolean) {
    this.drawDebugEnabled = paramBoolean;
  }
  
  public void setDrawingViewId(int paramInt) {
    this.drawingViewId = paramInt;
  }
  
  public void setElevationShadowEnabled(boolean paramBoolean) {
    this.elevationShadowEnabled = paramBoolean;
  }
  
  public void setEndContainerColor(int paramInt) {
    this.endContainerColor = paramInt;
  }
  
  public void setEndElevation(float paramFloat) {
    this.endElevation = paramFloat;
  }
  
  public void setEndShapeAppearanceModel(ShapeAppearanceModel paramShapeAppearanceModel) {
    this.endShapeAppearanceModel = paramShapeAppearanceModel;
  }
  
  public void setEndView(View paramView) {
    this.endView = paramView;
  }
  
  public void setEndViewId(int paramInt) {
    this.endViewId = paramInt;
  }
  
  public void setFadeMode(int paramInt) {
    this.fadeMode = paramInt;
  }
  
  public void setFadeProgressThresholds(ProgressThresholds paramProgressThresholds) {
    this.fadeProgressThresholds = paramProgressThresholds;
  }
  
  public void setFitMode(int paramInt) {
    this.fitMode = paramInt;
  }
  
  public void setHoldAtEndEnabled(boolean paramBoolean) {
    this.holdAtEndEnabled = paramBoolean;
  }
  
  public void setPathMotion(PathMotion paramPathMotion) {
    super.setPathMotion(paramPathMotion);
    this.pathMotionCustom = true;
  }
  
  public void setScaleMaskProgressThresholds(ProgressThresholds paramProgressThresholds) {
    this.scaleMaskProgressThresholds = paramProgressThresholds;
  }
  
  public void setScaleProgressThresholds(ProgressThresholds paramProgressThresholds) {
    this.scaleProgressThresholds = paramProgressThresholds;
  }
  
  public void setScrimColor(int paramInt) {
    this.scrimColor = paramInt;
  }
  
  public void setShapeMaskProgressThresholds(ProgressThresholds paramProgressThresholds) {
    this.shapeMaskProgressThresholds = paramProgressThresholds;
  }
  
  public void setStartContainerColor(int paramInt) {
    this.startContainerColor = paramInt;
  }
  
  public void setStartElevation(float paramFloat) {
    this.startElevation = paramFloat;
  }
  
  public void setStartShapeAppearanceModel(ShapeAppearanceModel paramShapeAppearanceModel) {
    this.startShapeAppearanceModel = paramShapeAppearanceModel;
  }
  
  public void setStartView(View paramView) {
    this.startView = paramView;
  }
  
  public void setStartViewId(int paramInt) {
    this.startViewId = paramInt;
  }
  
  public void setTransitionDirection(int paramInt) {
    this.transitionDirection = paramInt;
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface FadeMode {}
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface FitMode {}
  
  public static class ProgressThresholds {
    private final float end;
    
    private final float start;
    
    public ProgressThresholds(float param1Float1, float param1Float2) {
      this.start = param1Float1;
      this.end = param1Float2;
    }
    
    public float getEnd() {
      return this.end;
    }
    
    public float getStart() {
      return this.start;
    }
  }
  
  private static class ProgressThresholdsGroup {
    private final MaterialContainerTransform.ProgressThresholds fade;
    
    private final MaterialContainerTransform.ProgressThresholds scale;
    
    private final MaterialContainerTransform.ProgressThresholds scaleMask;
    
    private final MaterialContainerTransform.ProgressThresholds shapeMask;
    
    private ProgressThresholdsGroup(MaterialContainerTransform.ProgressThresholds param1ProgressThresholds1, MaterialContainerTransform.ProgressThresholds param1ProgressThresholds2, MaterialContainerTransform.ProgressThresholds param1ProgressThresholds3, MaterialContainerTransform.ProgressThresholds param1ProgressThresholds4) {
      this.fade = param1ProgressThresholds1;
      this.scale = param1ProgressThresholds2;
      this.scaleMask = param1ProgressThresholds3;
      this.shapeMask = param1ProgressThresholds4;
    }
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface TransitionDirection {}
  
  private static final class TransitionDrawable extends Drawable {
    private static final int COMPAT_SHADOW_COLOR = -7829368;
    
    private static final int SHADOW_COLOR = 754974720;
    
    private static final float SHADOW_DX_MULTIPLIER_ADJUSTMENT = 0.3F;
    
    private static final float SHADOW_DY_MULTIPLIER_ADJUSTMENT = 1.5F;
    
    private final MaterialShapeDrawable compatShadowDrawable;
    
    private final Paint containerPaint;
    
    private float currentElevation;
    
    private float currentElevationDy;
    
    private final RectF currentEndBounds;
    
    private final RectF currentEndBoundsMasked;
    
    private RectF currentMaskBounds;
    
    private final RectF currentStartBounds;
    
    private final RectF currentStartBoundsMasked;
    
    private final Paint debugPaint;
    
    private final Path debugPath;
    
    private final float displayHeight;
    
    private final float displayWidth;
    
    private final boolean drawDebugEnabled;
    
    private final boolean elevationShadowEnabled;
    
    private final RectF endBounds;
    
    private final Paint endContainerPaint;
    
    private final float endElevation;
    
    private final ShapeAppearanceModel endShapeAppearanceModel;
    
    private final View endView;
    
    private final boolean entering;
    
    private final FadeModeEvaluator fadeModeEvaluator;
    
    private FadeModeResult fadeModeResult;
    
    private final FitModeEvaluator fitModeEvaluator;
    
    private FitModeResult fitModeResult;
    
    private final MaskEvaluator maskEvaluator;
    
    private final float motionPathLength;
    
    private final PathMeasure motionPathMeasure;
    
    private final float[] motionPathPosition;
    
    private float progress;
    
    private final MaterialContainerTransform.ProgressThresholdsGroup progressThresholds;
    
    private final Paint scrimPaint;
    
    private final Paint shadowPaint;
    
    private final RectF startBounds;
    
    private final Paint startContainerPaint;
    
    private final float startElevation;
    
    private final ShapeAppearanceModel startShapeAppearanceModel;
    
    private final View startView;
    
    private TransitionDrawable(PathMotion param1PathMotion, View param1View1, RectF param1RectF1, ShapeAppearanceModel param1ShapeAppearanceModel1, float param1Float1, View param1View2, RectF param1RectF2, ShapeAppearanceModel param1ShapeAppearanceModel2, float param1Float2, int param1Int1, int param1Int2, int param1Int3, int param1Int4, boolean param1Boolean1, boolean param1Boolean2, FadeModeEvaluator param1FadeModeEvaluator, FitModeEvaluator param1FitModeEvaluator, MaterialContainerTransform.ProgressThresholdsGroup param1ProgressThresholdsGroup, boolean param1Boolean3) {
      Paint paint4 = new Paint();
      this.containerPaint = paint4;
      Paint paint5 = new Paint();
      this.startContainerPaint = paint5;
      Paint paint3 = new Paint();
      this.endContainerPaint = paint3;
      this.shadowPaint = new Paint();
      Paint paint1 = new Paint();
      this.scrimPaint = paint1;
      this.maskEvaluator = new MaskEvaluator();
      float[] arrayOfFloat = new float[2];
      this.motionPathPosition = arrayOfFloat;
      MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable();
      this.compatShadowDrawable = materialShapeDrawable;
      Paint paint2 = new Paint();
      this.debugPaint = paint2;
      this.debugPath = new Path();
      this.startView = param1View1;
      this.startBounds = param1RectF1;
      this.startShapeAppearanceModel = param1ShapeAppearanceModel1;
      this.startElevation = param1Float1;
      this.endView = param1View2;
      this.endBounds = param1RectF2;
      this.endShapeAppearanceModel = param1ShapeAppearanceModel2;
      this.endElevation = param1Float2;
      this.entering = param1Boolean1;
      this.elevationShadowEnabled = param1Boolean2;
      this.fadeModeEvaluator = param1FadeModeEvaluator;
      this.fitModeEvaluator = param1FitModeEvaluator;
      this.progressThresholds = param1ProgressThresholdsGroup;
      this.drawDebugEnabled = param1Boolean3;
      WindowManager windowManager = (WindowManager)param1View1.getContext().getSystemService("window");
      DisplayMetrics displayMetrics = new DisplayMetrics();
      windowManager.getDefaultDisplay().getMetrics(displayMetrics);
      this.displayWidth = displayMetrics.widthPixels;
      this.displayHeight = displayMetrics.heightPixels;
      paint4.setColor(param1Int1);
      paint5.setColor(param1Int2);
      paint3.setColor(param1Int3);
      materialShapeDrawable.setFillColor(ColorStateList.valueOf(0));
      materialShapeDrawable.setShadowCompatibilityMode(2);
      materialShapeDrawable.setShadowBitmapDrawingEnable(false);
      materialShapeDrawable.setShadowColor(-7829368);
      RectF rectF = new RectF(param1RectF1);
      this.currentStartBounds = rectF;
      this.currentStartBoundsMasked = new RectF(rectF);
      rectF = new RectF(rectF);
      this.currentEndBounds = rectF;
      this.currentEndBoundsMasked = new RectF(rectF);
      PointF pointF1 = getMotionPathPoint(param1RectF1);
      PointF pointF2 = getMotionPathPoint(param1RectF2);
      PathMeasure pathMeasure = new PathMeasure(param1PathMotion.getPath(pointF1.x, pointF1.y, pointF2.x, pointF2.y), false);
      this.motionPathMeasure = pathMeasure;
      this.motionPathLength = pathMeasure.getLength();
      arrayOfFloat[0] = param1RectF1.centerX();
      arrayOfFloat[1] = param1RectF1.top;
      paint1.setStyle(Paint.Style.FILL);
      paint1.setShader(TransitionUtils.createColorShader(param1Int4));
      paint2.setStyle(Paint.Style.STROKE);
      paint2.setStrokeWidth(10.0F);
      updateProgress(0.0F);
    }
    
    private static float calculateElevationDxMultiplier(RectF param1RectF, float param1Float) {
      return (param1RectF.centerX() / param1Float / 2.0F - 1.0F) * 0.3F;
    }
    
    private static float calculateElevationDyMultiplier(RectF param1RectF, float param1Float) {
      return param1RectF.centerY() / param1Float * 1.5F;
    }
    
    private void drawDebugCumulativePath(Canvas param1Canvas, RectF param1RectF, Path param1Path, int param1Int) {
      PointF pointF = getMotionPathPoint(param1RectF);
      if (this.progress == 0.0F) {
        param1Path.reset();
        param1Path.moveTo(pointF.x, pointF.y);
      } else {
        param1Path.lineTo(pointF.x, pointF.y);
        this.debugPaint.setColor(param1Int);
        param1Canvas.drawPath(param1Path, this.debugPaint);
      } 
    }
    
    private void drawDebugRect(Canvas param1Canvas, RectF param1RectF, int param1Int) {
      this.debugPaint.setColor(param1Int);
      param1Canvas.drawRect(param1RectF, this.debugPaint);
    }
    
    private void drawElevationShadow(Canvas param1Canvas) {
      param1Canvas.save();
      param1Canvas.clipPath(this.maskEvaluator.getPath(), Region.Op.DIFFERENCE);
      if (Build.VERSION.SDK_INT > 28) {
        drawElevationShadowWithPaintShadowLayer(param1Canvas);
      } else {
        drawElevationShadowWithMaterialShapeDrawable(param1Canvas);
      } 
      param1Canvas.restore();
    }
    
    private void drawElevationShadowWithMaterialShapeDrawable(Canvas param1Canvas) {
      this.compatShadowDrawable.setBounds((int)this.currentMaskBounds.left, (int)this.currentMaskBounds.top, (int)this.currentMaskBounds.right, (int)this.currentMaskBounds.bottom);
      this.compatShadowDrawable.setElevation(this.currentElevation);
      this.compatShadowDrawable.setShadowVerticalOffset((int)this.currentElevationDy);
      this.compatShadowDrawable.setShapeAppearanceModel(this.maskEvaluator.getCurrentShapeAppearanceModel());
      this.compatShadowDrawable.draw(param1Canvas);
    }
    
    private void drawElevationShadowWithPaintShadowLayer(Canvas param1Canvas) {
      ShapeAppearanceModel shapeAppearanceModel = this.maskEvaluator.getCurrentShapeAppearanceModel();
      if (shapeAppearanceModel.isRoundRect(this.currentMaskBounds)) {
        float f = shapeAppearanceModel.getTopLeftCornerSize().getCornerSize(this.currentMaskBounds);
        param1Canvas.drawRoundRect(this.currentMaskBounds, f, f, this.shadowPaint);
      } else {
        param1Canvas.drawPath(this.maskEvaluator.getPath(), this.shadowPaint);
      } 
    }
    
    private void drawEndView(Canvas param1Canvas) {
      maybeDrawContainerColor(param1Canvas, this.endContainerPaint);
      TransitionUtils.transform(param1Canvas, getBounds(), this.currentEndBounds.left, this.currentEndBounds.top, this.fitModeResult.endScale, this.fadeModeResult.endAlpha, new CanvasCompat.CanvasOperation() {
            final MaterialContainerTransform.TransitionDrawable this$0;
            
            public void run(Canvas param2Canvas) {
              MaterialContainerTransform.TransitionDrawable.this.endView.draw(param2Canvas);
            }
          });
    }
    
    private void drawStartView(Canvas param1Canvas) {
      maybeDrawContainerColor(param1Canvas, this.startContainerPaint);
      TransitionUtils.transform(param1Canvas, getBounds(), this.currentStartBounds.left, this.currentStartBounds.top, this.fitModeResult.startScale, this.fadeModeResult.startAlpha, new CanvasCompat.CanvasOperation() {
            final MaterialContainerTransform.TransitionDrawable this$0;
            
            public void run(Canvas param2Canvas) {
              MaterialContainerTransform.TransitionDrawable.this.startView.draw(param2Canvas);
            }
          });
    }
    
    private static PointF getMotionPathPoint(RectF param1RectF) {
      return new PointF(param1RectF.centerX(), param1RectF.top);
    }
    
    private void maybeDrawContainerColor(Canvas param1Canvas, Paint param1Paint) {
      if (param1Paint.getColor() != 0 && param1Paint.getAlpha() > 0)
        param1Canvas.drawRect(getBounds(), param1Paint); 
    }
    
    private void setProgress(float param1Float) {
      if (this.progress != param1Float)
        updateProgress(param1Float); 
    }
    
    private void updateProgress(float param1Float) {
      // Byte code:
      //   0: aload_0
      //   1: fload_1
      //   2: putfield progress : F
      //   5: aload_0
      //   6: getfield scrimPaint : Landroid/graphics/Paint;
      //   9: astore #9
      //   11: aload_0
      //   12: getfield entering : Z
      //   15: ifeq -> 30
      //   18: fconst_0
      //   19: ldc_w 255.0
      //   22: fload_1
      //   23: invokestatic lerp : (FFF)F
      //   26: fstore_2
      //   27: goto -> 39
      //   30: ldc_w 255.0
      //   33: fconst_0
      //   34: fload_1
      //   35: invokestatic lerp : (FFF)F
      //   38: fstore_2
      //   39: aload #9
      //   41: fload_2
      //   42: f2i
      //   43: invokevirtual setAlpha : (I)V
      //   46: aload_0
      //   47: getfield motionPathMeasure : Landroid/graphics/PathMeasure;
      //   50: aload_0
      //   51: getfield motionPathLength : F
      //   54: fload_1
      //   55: fmul
      //   56: aload_0
      //   57: getfield motionPathPosition : [F
      //   60: aconst_null
      //   61: invokevirtual getPosTan : (F[F[F)Z
      //   64: pop
      //   65: aload_0
      //   66: getfield motionPathPosition : [F
      //   69: astore #9
      //   71: aload #9
      //   73: iconst_0
      //   74: faload
      //   75: fstore #5
      //   77: aload #9
      //   79: iconst_1
      //   80: faload
      //   81: fstore #4
      //   83: fload_1
      //   84: fconst_1
      //   85: fcmpl
      //   86: istore #7
      //   88: iload #7
      //   90: ifgt -> 111
      //   93: fload #5
      //   95: fstore_2
      //   96: fload #4
      //   98: fstore_3
      //   99: fload_1
      //   100: fconst_0
      //   101: fcmpg
      //   102: ifge -> 108
      //   105: goto -> 111
      //   108: goto -> 209
      //   111: iload #7
      //   113: ifle -> 131
      //   116: fload_1
      //   117: fconst_1
      //   118: fsub
      //   119: ldc_w 0.00999999
      //   122: fdiv
      //   123: fstore_2
      //   124: ldc_w 0.99
      //   127: fstore_3
      //   128: goto -> 145
      //   131: ldc_w 0.01
      //   134: fstore_3
      //   135: fload_1
      //   136: ldc_w 0.01
      //   139: fdiv
      //   140: ldc_w -1.0
      //   143: fmul
      //   144: fstore_2
      //   145: aload_0
      //   146: getfield motionPathMeasure : Landroid/graphics/PathMeasure;
      //   149: aload_0
      //   150: getfield motionPathLength : F
      //   153: fload_3
      //   154: fmul
      //   155: aload #9
      //   157: aconst_null
      //   158: invokevirtual getPosTan : (F[F[F)Z
      //   161: pop
      //   162: aload_0
      //   163: getfield motionPathPosition : [F
      //   166: astore #9
      //   168: aload #9
      //   170: iconst_0
      //   171: faload
      //   172: fstore_3
      //   173: aload #9
      //   175: iconst_1
      //   176: faload
      //   177: fstore #6
      //   179: fload #5
      //   181: fload #5
      //   183: fload_3
      //   184: fsub
      //   185: fload_2
      //   186: fmul
      //   187: fadd
      //   188: fstore_3
      //   189: fload #4
      //   191: fload #4
      //   193: fload #6
      //   195: fsub
      //   196: fload_2
      //   197: fmul
      //   198: fadd
      //   199: fstore #4
      //   201: fload_3
      //   202: fstore_2
      //   203: fload #4
      //   205: fstore_3
      //   206: goto -> 108
      //   209: aload_0
      //   210: getfield progressThresholds : Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
      //   213: invokestatic access$500 : (Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
      //   216: invokestatic access$1000 : (Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)F
      //   219: invokestatic valueOf : (F)Ljava/lang/Float;
      //   222: invokestatic checkNotNull : (Ljava/lang/Object;)Ljava/lang/Object;
      //   225: checkcast java/lang/Float
      //   228: invokevirtual floatValue : ()F
      //   231: fstore #4
      //   233: aload_0
      //   234: getfield progressThresholds : Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
      //   237: invokestatic access$500 : (Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
      //   240: invokestatic access$1100 : (Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)F
      //   243: invokestatic valueOf : (F)Ljava/lang/Float;
      //   246: invokestatic checkNotNull : (Ljava/lang/Object;)Ljava/lang/Object;
      //   249: checkcast java/lang/Float
      //   252: invokevirtual floatValue : ()F
      //   255: fstore #5
      //   257: aload_0
      //   258: getfield fitModeEvaluator : Lcom/google/android/material/transition/platform/FitModeEvaluator;
      //   261: fload_1
      //   262: fload #4
      //   264: fload #5
      //   266: aload_0
      //   267: getfield startBounds : Landroid/graphics/RectF;
      //   270: invokevirtual width : ()F
      //   273: aload_0
      //   274: getfield startBounds : Landroid/graphics/RectF;
      //   277: invokevirtual height : ()F
      //   280: aload_0
      //   281: getfield endBounds : Landroid/graphics/RectF;
      //   284: invokevirtual width : ()F
      //   287: aload_0
      //   288: getfield endBounds : Landroid/graphics/RectF;
      //   291: invokevirtual height : ()F
      //   294: invokeinterface evaluate : (FFFFFFF)Lcom/google/android/material/transition/platform/FitModeResult;
      //   299: astore #9
      //   301: aload_0
      //   302: aload #9
      //   304: putfield fitModeResult : Lcom/google/android/material/transition/platform/FitModeResult;
      //   307: aload_0
      //   308: getfield currentStartBounds : Landroid/graphics/RectF;
      //   311: fload_2
      //   312: aload #9
      //   314: getfield currentStartWidth : F
      //   317: fconst_2
      //   318: fdiv
      //   319: fsub
      //   320: fload_3
      //   321: aload_0
      //   322: getfield fitModeResult : Lcom/google/android/material/transition/platform/FitModeResult;
      //   325: getfield currentStartWidth : F
      //   328: fconst_2
      //   329: fdiv
      //   330: fload_2
      //   331: fadd
      //   332: aload_0
      //   333: getfield fitModeResult : Lcom/google/android/material/transition/platform/FitModeResult;
      //   336: getfield currentStartHeight : F
      //   339: fload_3
      //   340: fadd
      //   341: invokevirtual set : (FFFF)V
      //   344: aload_0
      //   345: getfield currentEndBounds : Landroid/graphics/RectF;
      //   348: fload_2
      //   349: aload_0
      //   350: getfield fitModeResult : Lcom/google/android/material/transition/platform/FitModeResult;
      //   353: getfield currentEndWidth : F
      //   356: fconst_2
      //   357: fdiv
      //   358: fsub
      //   359: fload_3
      //   360: fload_2
      //   361: aload_0
      //   362: getfield fitModeResult : Lcom/google/android/material/transition/platform/FitModeResult;
      //   365: getfield currentEndWidth : F
      //   368: fconst_2
      //   369: fdiv
      //   370: fadd
      //   371: aload_0
      //   372: getfield fitModeResult : Lcom/google/android/material/transition/platform/FitModeResult;
      //   375: getfield currentEndHeight : F
      //   378: fload_3
      //   379: fadd
      //   380: invokevirtual set : (FFFF)V
      //   383: aload_0
      //   384: getfield currentStartBoundsMasked : Landroid/graphics/RectF;
      //   387: aload_0
      //   388: getfield currentStartBounds : Landroid/graphics/RectF;
      //   391: invokevirtual set : (Landroid/graphics/RectF;)V
      //   394: aload_0
      //   395: getfield currentEndBoundsMasked : Landroid/graphics/RectF;
      //   398: aload_0
      //   399: getfield currentEndBounds : Landroid/graphics/RectF;
      //   402: invokevirtual set : (Landroid/graphics/RectF;)V
      //   405: aload_0
      //   406: getfield progressThresholds : Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
      //   409: invokestatic access$600 : (Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
      //   412: invokestatic access$1000 : (Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)F
      //   415: invokestatic valueOf : (F)Ljava/lang/Float;
      //   418: invokestatic checkNotNull : (Ljava/lang/Object;)Ljava/lang/Object;
      //   421: checkcast java/lang/Float
      //   424: invokevirtual floatValue : ()F
      //   427: fstore_3
      //   428: aload_0
      //   429: getfield progressThresholds : Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
      //   432: invokestatic access$600 : (Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
      //   435: invokestatic access$1100 : (Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)F
      //   438: invokestatic valueOf : (F)Ljava/lang/Float;
      //   441: invokestatic checkNotNull : (Ljava/lang/Object;)Ljava/lang/Object;
      //   444: checkcast java/lang/Float
      //   447: invokevirtual floatValue : ()F
      //   450: fstore_2
      //   451: aload_0
      //   452: getfield fitModeEvaluator : Lcom/google/android/material/transition/platform/FitModeEvaluator;
      //   455: aload_0
      //   456: getfield fitModeResult : Lcom/google/android/material/transition/platform/FitModeResult;
      //   459: invokeinterface shouldMaskStartBounds : (Lcom/google/android/material/transition/platform/FitModeResult;)Z
      //   464: istore #8
      //   466: iload #8
      //   468: ifeq -> 480
      //   471: aload_0
      //   472: getfield currentStartBoundsMasked : Landroid/graphics/RectF;
      //   475: astore #9
      //   477: goto -> 486
      //   480: aload_0
      //   481: getfield currentEndBoundsMasked : Landroid/graphics/RectF;
      //   484: astore #9
      //   486: fconst_0
      //   487: fconst_1
      //   488: fload_3
      //   489: fload_2
      //   490: fload_1
      //   491: invokestatic lerp : (FFFFF)F
      //   494: fstore_2
      //   495: iload #8
      //   497: ifeq -> 503
      //   500: goto -> 507
      //   503: fconst_1
      //   504: fload_2
      //   505: fsub
      //   506: fstore_2
      //   507: aload_0
      //   508: getfield fitModeEvaluator : Lcom/google/android/material/transition/platform/FitModeEvaluator;
      //   511: aload #9
      //   513: fload_2
      //   514: aload_0
      //   515: getfield fitModeResult : Lcom/google/android/material/transition/platform/FitModeResult;
      //   518: invokeinterface applyMask : (Landroid/graphics/RectF;FLcom/google/android/material/transition/platform/FitModeResult;)V
      //   523: aload_0
      //   524: new android/graphics/RectF
      //   527: dup
      //   528: aload_0
      //   529: getfield currentStartBoundsMasked : Landroid/graphics/RectF;
      //   532: getfield left : F
      //   535: aload_0
      //   536: getfield currentEndBoundsMasked : Landroid/graphics/RectF;
      //   539: getfield left : F
      //   542: invokestatic min : (FF)F
      //   545: aload_0
      //   546: getfield currentStartBoundsMasked : Landroid/graphics/RectF;
      //   549: getfield top : F
      //   552: aload_0
      //   553: getfield currentEndBoundsMasked : Landroid/graphics/RectF;
      //   556: getfield top : F
      //   559: invokestatic min : (FF)F
      //   562: aload_0
      //   563: getfield currentStartBoundsMasked : Landroid/graphics/RectF;
      //   566: getfield right : F
      //   569: aload_0
      //   570: getfield currentEndBoundsMasked : Landroid/graphics/RectF;
      //   573: getfield right : F
      //   576: invokestatic max : (FF)F
      //   579: aload_0
      //   580: getfield currentStartBoundsMasked : Landroid/graphics/RectF;
      //   583: getfield bottom : F
      //   586: aload_0
      //   587: getfield currentEndBoundsMasked : Landroid/graphics/RectF;
      //   590: getfield bottom : F
      //   593: invokestatic max : (FF)F
      //   596: invokespecial <init> : (FFFF)V
      //   599: putfield currentMaskBounds : Landroid/graphics/RectF;
      //   602: aload_0
      //   603: getfield maskEvaluator : Lcom/google/android/material/transition/platform/MaskEvaluator;
      //   606: fload_1
      //   607: aload_0
      //   608: getfield startShapeAppearanceModel : Lcom/google/android/material/shape/ShapeAppearanceModel;
      //   611: aload_0
      //   612: getfield endShapeAppearanceModel : Lcom/google/android/material/shape/ShapeAppearanceModel;
      //   615: aload_0
      //   616: getfield currentStartBounds : Landroid/graphics/RectF;
      //   619: aload_0
      //   620: getfield currentStartBoundsMasked : Landroid/graphics/RectF;
      //   623: aload_0
      //   624: getfield currentEndBoundsMasked : Landroid/graphics/RectF;
      //   627: aload_0
      //   628: getfield progressThresholds : Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
      //   631: invokestatic access$700 : (Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
      //   634: invokevirtual evaluate : (FLcom/google/android/material/shape/ShapeAppearanceModel;Lcom/google/android/material/shape/ShapeAppearanceModel;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)V
      //   637: aload_0
      //   638: aload_0
      //   639: getfield startElevation : F
      //   642: aload_0
      //   643: getfield endElevation : F
      //   646: fload_1
      //   647: invokestatic lerp : (FFF)F
      //   650: putfield currentElevation : F
      //   653: aload_0
      //   654: getfield currentMaskBounds : Landroid/graphics/RectF;
      //   657: aload_0
      //   658: getfield displayWidth : F
      //   661: invokestatic calculateElevationDxMultiplier : (Landroid/graphics/RectF;F)F
      //   664: fstore_3
      //   665: aload_0
      //   666: getfield currentMaskBounds : Landroid/graphics/RectF;
      //   669: aload_0
      //   670: getfield displayHeight : F
      //   673: invokestatic calculateElevationDyMultiplier : (Landroid/graphics/RectF;F)F
      //   676: fstore #4
      //   678: aload_0
      //   679: getfield currentElevation : F
      //   682: fstore_2
      //   683: fload_3
      //   684: fload_2
      //   685: fmul
      //   686: f2i
      //   687: i2f
      //   688: fstore_3
      //   689: fload #4
      //   691: fload_2
      //   692: fmul
      //   693: f2i
      //   694: i2f
      //   695: fstore #4
      //   697: aload_0
      //   698: fload #4
      //   700: putfield currentElevationDy : F
      //   703: aload_0
      //   704: getfield shadowPaint : Landroid/graphics/Paint;
      //   707: fload_2
      //   708: fload_3
      //   709: fload #4
      //   711: ldc 754974720
      //   713: invokevirtual setShadowLayer : (FFFI)V
      //   716: aload_0
      //   717: getfield progressThresholds : Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
      //   720: invokestatic access$400 : (Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
      //   723: invokestatic access$1000 : (Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)F
      //   726: invokestatic valueOf : (F)Ljava/lang/Float;
      //   729: invokestatic checkNotNull : (Ljava/lang/Object;)Ljava/lang/Object;
      //   732: checkcast java/lang/Float
      //   735: invokevirtual floatValue : ()F
      //   738: fstore_2
      //   739: aload_0
      //   740: getfield progressThresholds : Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
      //   743: invokestatic access$400 : (Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
      //   746: invokestatic access$1100 : (Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)F
      //   749: invokestatic valueOf : (F)Ljava/lang/Float;
      //   752: invokestatic checkNotNull : (Ljava/lang/Object;)Ljava/lang/Object;
      //   755: checkcast java/lang/Float
      //   758: invokevirtual floatValue : ()F
      //   761: fstore_3
      //   762: aload_0
      //   763: aload_0
      //   764: getfield fadeModeEvaluator : Lcom/google/android/material/transition/platform/FadeModeEvaluator;
      //   767: fload_1
      //   768: fload_2
      //   769: fload_3
      //   770: ldc_w 0.35
      //   773: invokeinterface evaluate : (FFFF)Lcom/google/android/material/transition/platform/FadeModeResult;
      //   778: putfield fadeModeResult : Lcom/google/android/material/transition/platform/FadeModeResult;
      //   781: aload_0
      //   782: getfield startContainerPaint : Landroid/graphics/Paint;
      //   785: invokevirtual getColor : ()I
      //   788: ifeq -> 805
      //   791: aload_0
      //   792: getfield startContainerPaint : Landroid/graphics/Paint;
      //   795: aload_0
      //   796: getfield fadeModeResult : Lcom/google/android/material/transition/platform/FadeModeResult;
      //   799: getfield startAlpha : I
      //   802: invokevirtual setAlpha : (I)V
      //   805: aload_0
      //   806: getfield endContainerPaint : Landroid/graphics/Paint;
      //   809: invokevirtual getColor : ()I
      //   812: ifeq -> 829
      //   815: aload_0
      //   816: getfield endContainerPaint : Landroid/graphics/Paint;
      //   819: aload_0
      //   820: getfield fadeModeResult : Lcom/google/android/material/transition/platform/FadeModeResult;
      //   823: getfield endAlpha : I
      //   826: invokevirtual setAlpha : (I)V
      //   829: aload_0
      //   830: invokevirtual invalidateSelf : ()V
      //   833: return
    }
    
    public void draw(Canvas param1Canvas) {
      byte b;
      if (this.scrimPaint.getAlpha() > 0)
        param1Canvas.drawRect(getBounds(), this.scrimPaint); 
      if (this.drawDebugEnabled) {
        b = param1Canvas.save();
      } else {
        b = -1;
      } 
      if (this.elevationShadowEnabled && this.currentElevation > 0.0F)
        drawElevationShadow(param1Canvas); 
      this.maskEvaluator.clip(param1Canvas);
      maybeDrawContainerColor(param1Canvas, this.containerPaint);
      if (this.fadeModeResult.endOnTop) {
        drawStartView(param1Canvas);
        drawEndView(param1Canvas);
      } else {
        drawEndView(param1Canvas);
        drawStartView(param1Canvas);
      } 
      if (this.drawDebugEnabled) {
        param1Canvas.restoreToCount(b);
        drawDebugCumulativePath(param1Canvas, this.currentStartBounds, this.debugPath, -65281);
        drawDebugRect(param1Canvas, this.currentStartBoundsMasked, -256);
        drawDebugRect(param1Canvas, this.currentStartBounds, -16711936);
        drawDebugRect(param1Canvas, this.currentEndBoundsMasked, -16711681);
        drawDebugRect(param1Canvas, this.currentEndBounds, -16776961);
      } 
    }
    
    public int getOpacity() {
      return -3;
    }
    
    public void setAlpha(int param1Int) {
      throw new UnsupportedOperationException("Setting alpha on is not supported");
    }
    
    public void setColorFilter(ColorFilter param1ColorFilter) {
      throw new UnsupportedOperationException("Setting a color filter is not supported");
    }
  }
  
  class null implements CanvasCompat.CanvasOperation {
    final MaterialContainerTransform.TransitionDrawable this$0;
    
    public void run(Canvas param1Canvas) {
      this.this$0.startView.draw(param1Canvas);
    }
  }
  
  class null implements CanvasCompat.CanvasOperation {
    final MaterialContainerTransform.TransitionDrawable this$0;
    
    public void run(Canvas param1Canvas) {
      this.this$0.endView.draw(param1Canvas);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\transition\platform\MaterialContainerTransform.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */