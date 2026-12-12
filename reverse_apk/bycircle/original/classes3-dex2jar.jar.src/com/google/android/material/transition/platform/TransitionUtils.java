package com.google.android.material.transition.platform;

import android.animation.TimeInterpolator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.transition.PathMotion;
import android.transition.PatternPathMotion;
import android.transition.Transition;
import android.transition.TransitionSet;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewParent;
import androidx.core.graphics.PathParser;
import com.google.android.material.canvas.CanvasCompat;
import com.google.android.material.motion.MotionUtils;
import com.google.android.material.shape.AbsoluteCornerSize;
import com.google.android.material.shape.CornerSize;
import com.google.android.material.shape.RelativeCornerSize;
import com.google.android.material.shape.ShapeAppearanceModel;

class TransitionUtils {
  static final int NO_ATTR_RES_ID = 0;
  
  static final int NO_DURATION = -1;
  
  private static final int PATH_TYPE_ARC = 1;
  
  private static final int PATH_TYPE_LINEAR = 0;
  
  private static final RectF transformAlphaRectF = new RectF();
  
  static float calculateArea(RectF paramRectF) {
    return paramRectF.width() * paramRectF.height();
  }
  
  static ShapeAppearanceModel convertToRelativeCornerSizes(ShapeAppearanceModel paramShapeAppearanceModel, RectF paramRectF) {
    return paramShapeAppearanceModel.withTransformedCornerSizes(new TransitionUtils$$ExternalSyntheticLambda0(paramRectF));
  }
  
  static Shader createColorShader(int paramInt) {
    return (Shader)new LinearGradient(0.0F, 0.0F, 0.0F, 0.0F, paramInt, paramInt, Shader.TileMode.CLAMP);
  }
  
  static <T> T defaultIfNull(T paramT1, T paramT2) {
    if (paramT1 == null)
      paramT1 = paramT2; 
    return paramT1;
  }
  
  static View findAncestorById(View paramView, int paramInt) {
    String str = paramView.getResources().getResourceName(paramInt);
    while (paramView != null) {
      if (paramView.getId() == paramInt)
        return paramView; 
      ViewParent viewParent = paramView.getParent();
      if (viewParent instanceof View)
        View view = (View)viewParent; 
    } 
    throw new IllegalArgumentException(str + " is not a valid ancestor");
  }
  
  static View findDescendantOrAncestorById(View paramView, int paramInt) {
    View view = paramView.findViewById(paramInt);
    return (view != null) ? view : findAncestorById(paramView, paramInt);
  }
  
  static RectF getLocationInWindow(View paramView) {
    int[] arrayOfInt = new int[2];
    paramView.getLocationInWindow(arrayOfInt);
    int j = arrayOfInt[0];
    int k = arrayOfInt[1];
    int i = paramView.getWidth();
    int m = paramView.getHeight();
    return new RectF(j, k, (i + j), (m + k));
  }
  
  static RectF getRelativeBounds(View paramView) {
    return new RectF(paramView.getLeft(), paramView.getTop(), paramView.getRight(), paramView.getBottom());
  }
  
  static Rect getRelativeBoundsRect(View paramView) {
    return new Rect(paramView.getLeft(), paramView.getTop(), paramView.getRight(), paramView.getBottom());
  }
  
  private static boolean isShapeAppearanceSignificant(ShapeAppearanceModel paramShapeAppearanceModel, RectF paramRectF) {
    return (paramShapeAppearanceModel.getTopLeftCornerSize().getCornerSize(paramRectF) != 0.0F || paramShapeAppearanceModel.getTopRightCornerSize().getCornerSize(paramRectF) != 0.0F || paramShapeAppearanceModel.getBottomRightCornerSize().getCornerSize(paramRectF) != 0.0F || paramShapeAppearanceModel.getBottomLeftCornerSize().getCornerSize(paramRectF) != 0.0F);
  }
  
  static float lerp(float paramFloat1, float paramFloat2, float paramFloat3) {
    return paramFloat1 + paramFloat3 * (paramFloat2 - paramFloat1);
  }
  
  static float lerp(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, float paramFloat5) {
    return lerp(paramFloat1, paramFloat2, paramFloat3, paramFloat4, paramFloat5, false);
  }
  
  static float lerp(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, float paramFloat5, boolean paramBoolean) {
    return (paramBoolean && (paramFloat5 < 0.0F || paramFloat5 > 1.0F)) ? lerp(paramFloat1, paramFloat2, paramFloat5) : ((paramFloat5 < paramFloat3) ? paramFloat1 : ((paramFloat5 > paramFloat4) ? paramFloat2 : lerp(paramFloat1, paramFloat2, (paramFloat5 - paramFloat3) / (paramFloat4 - paramFloat3))));
  }
  
  static int lerp(int paramInt1, int paramInt2, float paramFloat1, float paramFloat2, float paramFloat3) {
    return (paramFloat3 < paramFloat1) ? paramInt1 : ((paramFloat3 > paramFloat2) ? paramInt2 : (int)lerp(paramInt1, paramInt2, (paramFloat3 - paramFloat1) / (paramFloat2 - paramFloat1)));
  }
  
  static ShapeAppearanceModel lerp(ShapeAppearanceModel paramShapeAppearanceModel1, ShapeAppearanceModel paramShapeAppearanceModel2, final RectF startBounds, final RectF endBounds, final float startFraction, final float endFraction, final float fraction) {
    return (fraction < startFraction) ? paramShapeAppearanceModel1 : ((fraction > endFraction) ? paramShapeAppearanceModel2 : transformCornerSizes(paramShapeAppearanceModel1, paramShapeAppearanceModel2, startBounds, new CornerSizeBinaryOperator() {
          final RectF val$endBounds;
          
          final float val$endFraction;
          
          final float val$fraction;
          
          final RectF val$startBounds;
          
          final float val$startFraction;
          
          public CornerSize apply(CornerSize param1CornerSize1, CornerSize param1CornerSize2) {
            return (CornerSize)new AbsoluteCornerSize(TransitionUtils.lerp(param1CornerSize1.getCornerSize(startBounds), param1CornerSize2.getCornerSize(endBounds), startFraction, endFraction, fraction));
          }
        }));
  }
  
  static void maybeAddTransition(TransitionSet paramTransitionSet, Transition paramTransition) {
    if (paramTransition != null)
      paramTransitionSet.addTransition(paramTransition); 
  }
  
  static boolean maybeApplyThemeDuration(Transition paramTransition, Context paramContext, int paramInt) {
    if (paramInt != 0 && paramTransition.getDuration() == -1L) {
      paramInt = MotionUtils.resolveThemeDuration(paramContext, paramInt, -1);
      if (paramInt != -1) {
        paramTransition.setDuration(paramInt);
        return true;
      } 
    } 
    return false;
  }
  
  static boolean maybeApplyThemeInterpolator(Transition paramTransition, Context paramContext, int paramInt, TimeInterpolator paramTimeInterpolator) {
    if (paramInt != 0 && paramTransition.getInterpolator() == null) {
      paramTransition.setInterpolator(MotionUtils.resolveThemeInterpolator(paramContext, paramInt, paramTimeInterpolator));
      return true;
    } 
    return false;
  }
  
  static boolean maybeApplyThemePath(Transition paramTransition, Context paramContext, int paramInt) {
    if (paramInt != 0) {
      PathMotion pathMotion = resolveThemePath(paramContext, paramInt);
      if (pathMotion != null) {
        paramTransition.setPathMotion(pathMotion);
        return true;
      } 
    } 
    return false;
  }
  
  static void maybeRemoveTransition(TransitionSet paramTransitionSet, Transition paramTransition) {
    if (paramTransition != null)
      paramTransitionSet.removeTransition(paramTransition); 
  }
  
  static PathMotion resolveThemePath(Context paramContext, int paramInt) {
    TypedValue typedValue = new TypedValue();
    if (paramContext.getTheme().resolveAttribute(paramInt, typedValue, true)) {
      if (typedValue.type == 16) {
        paramInt = typedValue.data;
        if (paramInt == 0)
          return null; 
        if (paramInt == 1)
          return new MaterialArcMotion(); 
        throw new IllegalArgumentException("Invalid motion path type: " + paramInt);
      } 
      if (typedValue.type == 3)
        return (PathMotion)new PatternPathMotion(PathParser.createPathFromPathData(String.valueOf(typedValue.string))); 
      throw new IllegalArgumentException("Motion path theme attribute must either be an enum value or path data string");
    } 
    return null;
  }
  
  private static int saveLayerAlphaCompat(Canvas paramCanvas, Rect paramRect, int paramInt) {
    RectF rectF = transformAlphaRectF;
    rectF.set(paramRect);
    return paramCanvas.saveLayerAlpha(rectF, paramInt);
  }
  
  static void transform(Canvas paramCanvas, Rect paramRect, float paramFloat1, float paramFloat2, float paramFloat3, int paramInt, CanvasCompat.CanvasOperation paramCanvasOperation) {
    if (paramInt <= 0)
      return; 
    int i = paramCanvas.save();
    paramCanvas.translate(paramFloat1, paramFloat2);
    paramCanvas.scale(paramFloat3, paramFloat3);
    if (paramInt < 255)
      saveLayerAlphaCompat(paramCanvas, paramRect, paramInt); 
    paramCanvasOperation.run(paramCanvas);
    paramCanvas.restoreToCount(i);
  }
  
  static ShapeAppearanceModel transformCornerSizes(ShapeAppearanceModel paramShapeAppearanceModel1, ShapeAppearanceModel paramShapeAppearanceModel2, RectF paramRectF, CornerSizeBinaryOperator paramCornerSizeBinaryOperator) {
    ShapeAppearanceModel shapeAppearanceModel;
    if (isShapeAppearanceSignificant(paramShapeAppearanceModel1, paramRectF)) {
      shapeAppearanceModel = paramShapeAppearanceModel1;
    } else {
      shapeAppearanceModel = paramShapeAppearanceModel2;
    } 
    return shapeAppearanceModel.toBuilder().setTopLeftCornerSize(paramCornerSizeBinaryOperator.apply(paramShapeAppearanceModel1.getTopLeftCornerSize(), paramShapeAppearanceModel2.getTopLeftCornerSize())).setTopRightCornerSize(paramCornerSizeBinaryOperator.apply(paramShapeAppearanceModel1.getTopRightCornerSize(), paramShapeAppearanceModel2.getTopRightCornerSize())).setBottomLeftCornerSize(paramCornerSizeBinaryOperator.apply(paramShapeAppearanceModel1.getBottomLeftCornerSize(), paramShapeAppearanceModel2.getBottomLeftCornerSize())).setBottomRightCornerSize(paramCornerSizeBinaryOperator.apply(paramShapeAppearanceModel1.getBottomRightCornerSize(), paramShapeAppearanceModel2.getBottomRightCornerSize())).build();
  }
  
  static interface CornerSizeBinaryOperator {
    CornerSize apply(CornerSize param1CornerSize1, CornerSize param1CornerSize2);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\transition\platform\TransitionUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */