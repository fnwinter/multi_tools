package com.google.android.material.transformation;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.TypeEvaluator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.Pair;
import android.util.Property;
import android.view.View;
import android.view.ViewAnimationUtils;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.animation.AnimatorSetCompat;
import com.google.android.material.animation.ArgbEvaluatorCompat;
import com.google.android.material.animation.ChildrenAlphaProperty;
import com.google.android.material.animation.DrawableAlphaProperty;
import com.google.android.material.animation.MotionSpec;
import com.google.android.material.animation.MotionTiming;
import com.google.android.material.animation.Positioning;
import com.google.android.material.circularreveal.CircularRevealCompat;
import com.google.android.material.circularreveal.CircularRevealWidget;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import com.google.android.material.math.MathUtils;
import java.util.ArrayList;
import java.util.List;

@Deprecated
public abstract class FabTransformationBehavior extends ExpandableTransformationBehavior {
  private float dependencyOriginalTranslationX;
  
  private float dependencyOriginalTranslationY;
  
  private final int[] tmpArray = new int[2];
  
  private final Rect tmpRect = new Rect();
  
  private final RectF tmpRectF1 = new RectF();
  
  private final RectF tmpRectF2 = new RectF();
  
  public FabTransformationBehavior() {}
  
  public FabTransformationBehavior(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  private ViewGroup calculateChildContentContainer(View paramView) {
    View view = paramView.findViewById(R.id.mtrl_child_content_container);
    return (view != null) ? toViewGroupOrNull(view) : ((paramView instanceof TransformationChildLayout || paramView instanceof TransformationChildCard) ? toViewGroupOrNull(((ViewGroup)paramView).getChildAt(0)) : toViewGroupOrNull(paramView));
  }
  
  private void calculateChildVisibleBoundsAtEndOfExpansion(View paramView, FabTransformationSpec paramFabTransformationSpec, MotionTiming paramMotionTiming1, MotionTiming paramMotionTiming2, float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, RectF paramRectF) {
    paramFloat1 = calculateValueOfAnimationAtEndOfExpansion(paramFabTransformationSpec, paramMotionTiming1, paramFloat1, paramFloat3);
    paramFloat2 = calculateValueOfAnimationAtEndOfExpansion(paramFabTransformationSpec, paramMotionTiming2, paramFloat2, paramFloat4);
    Rect rect = this.tmpRect;
    paramView.getWindowVisibleDisplayFrame(rect);
    RectF rectF1 = this.tmpRectF1;
    rectF1.set(rect);
    RectF rectF2 = this.tmpRectF2;
    calculateWindowBounds(paramView, rectF2);
    rectF2.offset(paramFloat1, paramFloat2);
    rectF2.intersect(rectF1);
    paramRectF.set(rectF2);
  }
  
  private void calculateDependencyWindowBounds(View paramView, RectF paramRectF) {
    calculateWindowBounds(paramView, paramRectF);
    paramRectF.offset(this.dependencyOriginalTranslationX, this.dependencyOriginalTranslationY);
  }
  
  private Pair<MotionTiming, MotionTiming> calculateMotionTiming(float paramFloat1, float paramFloat2, boolean paramBoolean, FabTransformationSpec paramFabTransformationSpec) {
    if (paramFloat1 != 0.0F) {
      MotionTiming motionTiming;
      int i = paramFloat2 cmp 0.0F;
      if (i == 0) {
        MotionTiming motionTiming4 = paramFabTransformationSpec.timings.getTiming("translationXLinear");
        motionTiming = paramFabTransformationSpec.timings.getTiming("translationYLinear");
        motionTiming1 = motionTiming4;
        return new Pair(motionTiming1, motionTiming);
      } 
      if ((paramBoolean && paramFloat2 < 0.0F) || (!paramBoolean && i > 0)) {
        MotionTiming motionTiming4 = ((FabTransformationSpec)motionTiming1).timings.getTiming("translationXCurveUpwards");
        motionTiming = ((FabTransformationSpec)motionTiming1).timings.getTiming("translationYCurveUpwards");
        motionTiming1 = motionTiming4;
      } else {
        motionTiming = ((FabTransformationSpec)motionTiming1).timings.getTiming("translationXCurveDownwards");
        MotionTiming motionTiming4 = ((FabTransformationSpec)motionTiming1).timings.getTiming("translationYCurveDownwards");
        motionTiming1 = motionTiming;
        motionTiming = motionTiming4;
      } 
      return new Pair(motionTiming1, motionTiming);
    } 
    MotionTiming motionTiming3 = ((FabTransformationSpec)motionTiming1).timings.getTiming("translationXLinear");
    MotionTiming motionTiming2 = ((FabTransformationSpec)motionTiming1).timings.getTiming("translationYLinear");
    MotionTiming motionTiming1 = motionTiming3;
    return new Pair(motionTiming1, motionTiming2);
  }
  
  private float calculateRevealCenterX(View paramView1, View paramView2, Positioning paramPositioning) {
    RectF rectF2 = this.tmpRectF1;
    RectF rectF1 = this.tmpRectF2;
    calculateDependencyWindowBounds(paramView1, rectF2);
    calculateWindowBounds(paramView2, rectF1);
    rectF1.offset(-calculateTranslationX(paramView1, paramView2, paramPositioning), 0.0F);
    return rectF2.centerX() - rectF1.left;
  }
  
  private float calculateRevealCenterY(View paramView1, View paramView2, Positioning paramPositioning) {
    RectF rectF1 = this.tmpRectF1;
    RectF rectF2 = this.tmpRectF2;
    calculateDependencyWindowBounds(paramView1, rectF1);
    calculateWindowBounds(paramView2, rectF2);
    rectF2.offset(0.0F, -calculateTranslationY(paramView1, paramView2, paramPositioning));
    return rectF1.centerY() - rectF2.top;
  }
  
  private float calculateTranslationX(View paramView1, View paramView2, Positioning paramPositioning) {
    float f;
    RectF rectF1 = this.tmpRectF1;
    RectF rectF2 = this.tmpRectF2;
    calculateDependencyWindowBounds(paramView1, rectF1);
    calculateWindowBounds(paramView2, rectF2);
    int i = paramPositioning.gravity & 0x7;
    if (i != 1) {
      if (i != 3) {
        if (i != 5) {
          f = 0.0F;
        } else {
          f = rectF2.right;
          float f1 = rectF1.right;
          f -= f1;
        } 
      } else {
        f = rectF2.left;
        float f1 = rectF1.left;
        f -= f1;
      } 
    } else {
      f = rectF2.centerX();
      float f1 = rectF1.centerX();
      f -= f1;
    } 
    return f + paramPositioning.xAdjustment;
  }
  
  private float calculateTranslationY(View paramView1, View paramView2, Positioning paramPositioning) {
    float f;
    RectF rectF2 = this.tmpRectF1;
    RectF rectF1 = this.tmpRectF2;
    calculateDependencyWindowBounds(paramView1, rectF2);
    calculateWindowBounds(paramView2, rectF1);
    int i = paramPositioning.gravity & 0x70;
    if (i != 16) {
      if (i != 48) {
        if (i != 80) {
          f = 0.0F;
        } else {
          f = rectF1.bottom;
          float f1 = rectF2.bottom;
          f -= f1;
        } 
      } else {
        f = rectF1.top;
        float f1 = rectF2.top;
        f -= f1;
      } 
    } else {
      f = rectF1.centerY();
      float f1 = rectF2.centerY();
      f -= f1;
    } 
    return f + paramPositioning.yAdjustment;
  }
  
  private float calculateValueOfAnimationAtEndOfExpansion(FabTransformationSpec paramFabTransformationSpec, MotionTiming paramMotionTiming, float paramFloat1, float paramFloat2) {
    long l1 = paramMotionTiming.getDelay();
    long l2 = paramMotionTiming.getDuration();
    MotionTiming motionTiming = paramFabTransformationSpec.timings.getTiming("expansion");
    float f = (float)(motionTiming.getDelay() + motionTiming.getDuration() + 17L - l1) / (float)l2;
    return AnimationUtils.lerp(paramFloat1, paramFloat2, paramMotionTiming.getInterpolator().getInterpolation(f));
  }
  
  private void calculateWindowBounds(View paramView, RectF paramRectF) {
    paramRectF.set(0.0F, 0.0F, paramView.getWidth(), paramView.getHeight());
    int[] arrayOfInt = this.tmpArray;
    paramView.getLocationInWindow(arrayOfInt);
    paramRectF.offsetTo(arrayOfInt[0], arrayOfInt[1]);
    paramRectF.offset((int)-paramView.getTranslationX(), (int)-paramView.getTranslationY());
  }
  
  private void createChildrenFadeAnimation(View paramView1, View paramView2, boolean paramBoolean1, boolean paramBoolean2, FabTransformationSpec paramFabTransformationSpec, List<Animator> paramList, List<Animator.AnimatorListener> paramList1) {
    ObjectAnimator objectAnimator;
    if (!(paramView2 instanceof ViewGroup))
      return; 
    boolean bool = paramView2 instanceof CircularRevealWidget;
    ViewGroup viewGroup = calculateChildContentContainer(paramView2);
    if (viewGroup == null)
      return; 
    if (paramBoolean1) {
      if (!paramBoolean2)
        ChildrenAlphaProperty.CHILDREN_ALPHA.set(viewGroup, Float.valueOf(0.0F)); 
      objectAnimator = ObjectAnimator.ofFloat(viewGroup, ChildrenAlphaProperty.CHILDREN_ALPHA, new float[] { 1.0F });
    } else {
      objectAnimator = ObjectAnimator.ofFloat(objectAnimator, ChildrenAlphaProperty.CHILDREN_ALPHA, new float[] { 0.0F });
    } 
    paramFabTransformationSpec.timings.getTiming("contentFade").apply((Animator)objectAnimator);
    paramList.add(objectAnimator);
  }
  
  private void createColorAnimation(View paramView1, View paramView2, boolean paramBoolean1, boolean paramBoolean2, FabTransformationSpec paramFabTransformationSpec, List<Animator> paramList, List<Animator.AnimatorListener> paramList1) {
    ObjectAnimator objectAnimator;
    if (!(paramView2 instanceof CircularRevealWidget))
      return; 
    CircularRevealWidget circularRevealWidget = (CircularRevealWidget)paramView2;
    int i = getBackgroundTint(paramView1);
    if (paramBoolean1) {
      if (!paramBoolean2)
        circularRevealWidget.setCircularRevealScrimColor(i); 
      objectAnimator = ObjectAnimator.ofInt(circularRevealWidget, CircularRevealWidget.CircularRevealScrimColorProperty.CIRCULAR_REVEAL_SCRIM_COLOR, new int[] { 0xFFFFFF & i });
    } else {
      objectAnimator = ObjectAnimator.ofInt(circularRevealWidget, CircularRevealWidget.CircularRevealScrimColorProperty.CIRCULAR_REVEAL_SCRIM_COLOR, new int[] { i });
    } 
    objectAnimator.setEvaluator((TypeEvaluator)ArgbEvaluatorCompat.getInstance());
    paramFabTransformationSpec.timings.getTiming("color").apply((Animator)objectAnimator);
    paramList.add(objectAnimator);
  }
  
  private void createDependencyTranslationAnimation(View paramView1, View paramView2, boolean paramBoolean, FabTransformationSpec paramFabTransformationSpec, List<Animator> paramList) {
    float f1 = calculateTranslationX(paramView1, paramView2, paramFabTransformationSpec.positioning);
    float f2 = calculateTranslationY(paramView1, paramView2, paramFabTransformationSpec.positioning);
    Pair<MotionTiming, MotionTiming> pair = calculateMotionTiming(f1, f2, paramBoolean, paramFabTransformationSpec);
    MotionTiming motionTiming1 = (MotionTiming)pair.first;
    MotionTiming motionTiming2 = (MotionTiming)pair.second;
    Property property1 = View.TRANSLATION_X;
    if (!paramBoolean)
      f1 = this.dependencyOriginalTranslationX; 
    ObjectAnimator objectAnimator2 = ObjectAnimator.ofFloat(paramView1, property1, new float[] { f1 });
    Property property2 = View.TRANSLATION_Y;
    if (paramBoolean) {
      f1 = f2;
    } else {
      f1 = this.dependencyOriginalTranslationY;
    } 
    ObjectAnimator objectAnimator1 = ObjectAnimator.ofFloat(paramView1, property2, new float[] { f1 });
    motionTiming1.apply((Animator)objectAnimator2);
    motionTiming2.apply((Animator)objectAnimator1);
    paramList.add(objectAnimator2);
    paramList.add(objectAnimator1);
  }
  
  private void createElevationAnimation(View paramView1, View paramView2, boolean paramBoolean1, boolean paramBoolean2, FabTransformationSpec paramFabTransformationSpec, List<Animator> paramList, List<Animator.AnimatorListener> paramList1) {
    ObjectAnimator objectAnimator;
    float f = paramView2.getElevation() - paramView1.getElevation();
    if (paramBoolean1) {
      if (!paramBoolean2)
        paramView2.setTranslationZ(-f); 
      objectAnimator = ObjectAnimator.ofFloat(paramView2, View.TRANSLATION_Z, new float[] { 0.0F });
    } else {
      objectAnimator = ObjectAnimator.ofFloat(paramView2, View.TRANSLATION_Z, new float[] { -f });
    } 
    paramFabTransformationSpec.timings.getTiming("elevation").apply((Animator)objectAnimator);
    paramList.add(objectAnimator);
  }
  
  private void createExpansionAnimation(View paramView1, View paramView2, boolean paramBoolean1, boolean paramBoolean2, FabTransformationSpec paramFabTransformationSpec, float paramFloat1, float paramFloat2, List<Animator> paramList, List<Animator.AnimatorListener> paramList1) {
    Animator animator;
    if (!(paramView2 instanceof CircularRevealWidget))
      return; 
    final CircularRevealWidget circularRevealChild = (CircularRevealWidget)paramView2;
    float f2 = calculateRevealCenterX(paramView1, paramView2, paramFabTransformationSpec.positioning);
    float f3 = calculateRevealCenterY(paramView1, paramView2, paramFabTransformationSpec.positioning);
    ((FloatingActionButton)paramView1).getMeasuredContentRect(this.tmpRect);
    float f1 = this.tmpRect.width() / 2.0F;
    MotionTiming motionTiming = paramFabTransformationSpec.timings.getTiming("expansion");
    if (paramBoolean1) {
      if (!paramBoolean2)
        circularRevealWidget.setRevealInfo(new CircularRevealWidget.RevealInfo(f2, f3, f1)); 
      if (paramBoolean2)
        f1 = (circularRevealWidget.getRevealInfo()).radius; 
      animator = CircularRevealCompat.createCircularReveal(circularRevealWidget, f2, f3, MathUtils.distanceToFurthestCorner(f2, f3, 0.0F, 0.0F, paramFloat1, paramFloat2));
      animator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
            final FabTransformationBehavior this$0;
            
            final CircularRevealWidget val$circularRevealChild;
            
            public void onAnimationEnd(Animator param1Animator) {
              CircularRevealWidget.RevealInfo revealInfo = circularRevealChild.getRevealInfo();
              revealInfo.radius = Float.MAX_VALUE;
              circularRevealChild.setRevealInfo(revealInfo);
            }
          });
      createPreFillRadialExpansion(paramView2, motionTiming.getDelay(), (int)f2, (int)f3, f1, paramList);
    } else {
      paramFloat1 = (circularRevealWidget.getRevealInfo()).radius;
      animator = CircularRevealCompat.createCircularReveal(circularRevealWidget, f2, f3, f1);
      long l = motionTiming.getDelay();
      int i = (int)f2;
      int j = (int)f3;
      createPreFillRadialExpansion(paramView2, l, i, j, paramFloat1, paramList);
      createPostFillRadialExpansion(paramView2, motionTiming.getDelay(), motionTiming.getDuration(), paramFabTransformationSpec.timings.getTotalDuration(), i, j, f1, paramList);
    } 
    motionTiming.apply(animator);
    paramList.add(animator);
    paramList1.add(CircularRevealCompat.createCircularRevealListener(circularRevealWidget));
  }
  
  private void createIconFadeAnimation(View paramView1, final View child, boolean paramBoolean1, boolean paramBoolean2, FabTransformationSpec paramFabTransformationSpec, List<Animator> paramList, List<Animator.AnimatorListener> paramList1) {
    if (child instanceof CircularRevealWidget && paramView1 instanceof ImageView) {
      ObjectAnimator objectAnimator;
      final CircularRevealWidget circularRevealChild = (CircularRevealWidget)child;
      final Drawable icon = ((ImageView)paramView1).getDrawable();
      if (drawable == null)
        return; 
      drawable.mutate();
      if (paramBoolean1) {
        if (!paramBoolean2)
          drawable.setAlpha(255); 
        objectAnimator = ObjectAnimator.ofInt(drawable, DrawableAlphaProperty.DRAWABLE_ALPHA_COMPAT, new int[] { 0 });
      } else {
        objectAnimator = ObjectAnimator.ofInt(drawable, DrawableAlphaProperty.DRAWABLE_ALPHA_COMPAT, new int[] { 255 });
      } 
      objectAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final FabTransformationBehavior this$0;
            
            final View val$child;
            
            public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
              child.invalidate();
            }
          });
      paramFabTransformationSpec.timings.getTiming("iconFade").apply((Animator)objectAnimator);
      paramList.add(objectAnimator);
      paramList1.add(new AnimatorListenerAdapter() {
            final FabTransformationBehavior this$0;
            
            final CircularRevealWidget val$circularRevealChild;
            
            final Drawable val$icon;
            
            public void onAnimationEnd(Animator param1Animator) {
              circularRevealChild.setCircularRevealOverlayDrawable(null);
            }
            
            public void onAnimationStart(Animator param1Animator) {
              circularRevealChild.setCircularRevealOverlayDrawable(icon);
            }
          });
    } 
  }
  
  private void createPostFillRadialExpansion(View paramView, long paramLong1, long paramLong2, long paramLong3, int paramInt1, int paramInt2, float paramFloat, List<Animator> paramList) {
    paramLong1 += paramLong2;
    if (paramLong1 < paramLong3) {
      Animator animator = ViewAnimationUtils.createCircularReveal(paramView, paramInt1, paramInt2, paramFloat, paramFloat);
      animator.setStartDelay(paramLong1);
      animator.setDuration(paramLong3 - paramLong1);
      paramList.add(animator);
    } 
  }
  
  private void createPreFillRadialExpansion(View paramView, long paramLong, int paramInt1, int paramInt2, float paramFloat, List<Animator> paramList) {
    if (paramLong > 0L) {
      Animator animator = ViewAnimationUtils.createCircularReveal(paramView, paramInt1, paramInt2, paramFloat, paramFloat);
      animator.setStartDelay(0L);
      animator.setDuration(paramLong);
      paramList.add(animator);
    } 
  }
  
  private void createTranslationAnimation(View paramView1, View paramView2, boolean paramBoolean1, boolean paramBoolean2, FabTransformationSpec paramFabTransformationSpec, List<Animator> paramList, List<Animator.AnimatorListener> paramList1, RectF paramRectF) {
    ObjectAnimator objectAnimator1;
    ObjectAnimator objectAnimator2;
    float f1 = calculateTranslationX(paramView1, paramView2, paramFabTransformationSpec.positioning);
    float f2 = calculateTranslationY(paramView1, paramView2, paramFabTransformationSpec.positioning);
    Pair<MotionTiming, MotionTiming> pair = calculateMotionTiming(f1, f2, paramBoolean1, paramFabTransformationSpec);
    MotionTiming motionTiming1 = (MotionTiming)pair.first;
    MotionTiming motionTiming2 = (MotionTiming)pair.second;
    if (paramBoolean1) {
      if (!paramBoolean2) {
        paramView2.setTranslationX(-f1);
        paramView2.setTranslationY(-f2);
      } 
      ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(paramView2, View.TRANSLATION_X, new float[] { 0.0F });
      objectAnimator1 = ObjectAnimator.ofFloat(paramView2, View.TRANSLATION_Y, new float[] { 0.0F });
      calculateChildVisibleBoundsAtEndOfExpansion(paramView2, paramFabTransformationSpec, motionTiming1, motionTiming2, -f1, -f2, 0.0F, 0.0F, paramRectF);
      objectAnimator2 = objectAnimator;
    } else {
      ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(objectAnimator2, View.TRANSLATION_X, new float[] { -f1 });
      objectAnimator1 = ObjectAnimator.ofFloat(objectAnimator2, View.TRANSLATION_Y, new float[] { -f2 });
      objectAnimator2 = objectAnimator;
    } 
    motionTiming1.apply((Animator)objectAnimator2);
    motionTiming2.apply((Animator)objectAnimator1);
    paramList.add(objectAnimator2);
    paramList.add(objectAnimator1);
  }
  
  private int getBackgroundTint(View paramView) {
    ColorStateList colorStateList = paramView.getBackgroundTintList();
    return (colorStateList != null) ? colorStateList.getColorForState(paramView.getDrawableState(), colorStateList.getDefaultColor()) : 0;
  }
  
  private ViewGroup toViewGroupOrNull(View paramView) {
    return (paramView instanceof ViewGroup) ? (ViewGroup)paramView : null;
  }
  
  public boolean layoutDependsOn(CoordinatorLayout paramCoordinatorLayout, View paramView1, View paramView2) {
    if (paramView1.getVisibility() != 8) {
      boolean bool = paramView2 instanceof FloatingActionButton;
      boolean bool2 = false;
      boolean bool1 = bool2;
      if (bool) {
        int i = ((FloatingActionButton)paramView2).getExpandedComponentIdHint();
        if (i != 0) {
          bool1 = bool2;
          return (i == paramView1.getId()) ? true : bool1;
        } 
      } else {
        return bool1;
      } 
    } else {
      throw new IllegalStateException("This behavior cannot be attached to a GONE view. Set the view to INVISIBLE instead.");
    } 
    return true;
  }
  
  public void onAttachedToLayoutParams(CoordinatorLayout.LayoutParams paramLayoutParams) {
    if (paramLayoutParams.dodgeInsetEdges == 0)
      paramLayoutParams.dodgeInsetEdges = 80; 
  }
  
  protected AnimatorSet onCreateExpandedStateChangeAnimation(final View dependency, final View child, final boolean expanded, boolean paramBoolean2) {
    FabTransformationSpec fabTransformationSpec = onCreateMotionSpec(child.getContext(), expanded);
    if (expanded) {
      this.dependencyOriginalTranslationX = dependency.getTranslationX();
      this.dependencyOriginalTranslationY = dependency.getTranslationY();
    } 
    ArrayList<Animator> arrayList1 = new ArrayList();
    ArrayList<Animator.AnimatorListener> arrayList = new ArrayList();
    createElevationAnimation(dependency, child, expanded, paramBoolean2, fabTransformationSpec, arrayList1, arrayList);
    RectF rectF = this.tmpRectF1;
    createTranslationAnimation(dependency, child, expanded, paramBoolean2, fabTransformationSpec, arrayList1, arrayList, rectF);
    float f1 = rectF.width();
    float f2 = rectF.height();
    createDependencyTranslationAnimation(dependency, child, expanded, fabTransformationSpec, arrayList1);
    createIconFadeAnimation(dependency, child, expanded, paramBoolean2, fabTransformationSpec, arrayList1, arrayList);
    createExpansionAnimation(dependency, child, expanded, paramBoolean2, fabTransformationSpec, f1, f2, arrayList1, arrayList);
    createColorAnimation(dependency, child, expanded, paramBoolean2, fabTransformationSpec, arrayList1, arrayList);
    createChildrenFadeAnimation(dependency, child, expanded, paramBoolean2, fabTransformationSpec, arrayList1, arrayList);
    AnimatorSet animatorSet = new AnimatorSet();
    AnimatorSetCompat.playTogether(animatorSet, arrayList1);
    animatorSet.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final FabTransformationBehavior this$0;
          
          final View val$child;
          
          final View val$dependency;
          
          final boolean val$expanded;
          
          public void onAnimationEnd(Animator param1Animator) {
            if (!expanded) {
              child.setVisibility(4);
              dependency.setAlpha(1.0F);
              dependency.setVisibility(0);
            } 
          }
          
          public void onAnimationStart(Animator param1Animator) {
            if (expanded) {
              child.setVisibility(0);
              dependency.setAlpha(0.0F);
              dependency.setVisibility(4);
            } 
          }
        });
    int i = arrayList.size();
    for (byte b = 0; b < i; b++)
      animatorSet.addListener(arrayList.get(b)); 
    return animatorSet;
  }
  
  protected abstract FabTransformationSpec onCreateMotionSpec(Context paramContext, boolean paramBoolean);
  
  protected static class FabTransformationSpec {
    public Positioning positioning;
    
    public MotionSpec timings;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\transformation\FabTransformationBehavior.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */