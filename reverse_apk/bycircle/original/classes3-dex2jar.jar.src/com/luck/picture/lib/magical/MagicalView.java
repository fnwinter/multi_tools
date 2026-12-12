package com.luck.picture.lib.magical;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.transition.ChangeBounds;
import android.transition.ChangeImageTransform;
import android.transition.ChangeTransform;
import android.transition.Transition;
import android.transition.TransitionManager;
import android.transition.TransitionSet;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Interpolator;
import android.widget.FrameLayout;
import androidx.viewpager2.widget.ViewPager2;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.config.SelectorProviders;
import com.luck.picture.lib.utils.DensityUtil;

public class MagicalView extends FrameLayout {
  private final long animationDuration = 250L;
  
  private final int appInScreenHeight;
  
  private final View backgroundView;
  
  private final FrameLayout contentLayout;
  
  private boolean isAnimating = false;
  
  private final boolean isPreviewFullScreenMode;
  
  private float mAlpha = 0.0F;
  
  private int mOriginHeight;
  
  private int mOriginLeft;
  
  private int mOriginTop;
  
  private int mOriginWidth;
  
  private final MagicalViewWrapper magicalWrapper;
  
  private OnMagicalViewCallback onMagicalViewCallback;
  
  private int realHeight;
  
  private int realWidth;
  
  private int screenHeight;
  
  private int screenWidth;
  
  private final SelectorConfig selectorConfig;
  
  private int startX;
  
  private int startY;
  
  private int targetEndLeft;
  
  private int targetImageHeight;
  
  private int targetImageTop;
  
  private int targetImageWidth;
  
  public MagicalView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public MagicalView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public MagicalView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    SelectorConfig selectorConfig = SelectorProviders.getInstance().getSelectorConfig();
    this.selectorConfig = selectorConfig;
    this.isPreviewFullScreenMode = selectorConfig.isPreviewFullScreenMode;
    this.appInScreenHeight = DensityUtil.getRealScreenHeight(getContext());
    getScreenSize();
    View view = new View(paramContext);
    this.backgroundView = view;
    view.setLayoutParams((ViewGroup.LayoutParams)new FrameLayout.LayoutParams(-1, -1));
    view.setAlpha(this.mAlpha);
    addView(view);
    FrameLayout frameLayout = new FrameLayout(paramContext);
    this.contentLayout = frameLayout;
    frameLayout.setLayoutParams((ViewGroup.LayoutParams)new FrameLayout.LayoutParams(-1, -1));
    addView((View)frameLayout);
    this.magicalWrapper = new MagicalViewWrapper((View)frameLayout);
  }
  
  private void backToMinWithTransition() {
    this.contentLayout.post(new Runnable() {
          final MagicalView this$0;
          
          public void run() {
            TransitionManager.beginDelayedTransition((ViewGroup)MagicalView.this.contentLayout.getParent(), (Transition)(new TransitionSet()).setDuration(250L).addTransition((Transition)new ChangeBounds()).addTransition((Transition)new ChangeTransform()).addTransition((Transition)new ChangeImageTransform()));
            MagicalView.this.beginBackToMin(true);
            MagicalView.this.contentLayout.setTranslationX(0.0F);
            MagicalView.this.contentLayout.setTranslationY(0.0F);
            MagicalView.this.magicalWrapper.setWidth(MagicalView.this.mOriginWidth);
            MagicalView.this.magicalWrapper.setHeight(MagicalView.this.mOriginHeight);
            MagicalView.this.magicalWrapper.setMarginTop(MagicalView.this.mOriginTop);
            MagicalView.this.magicalWrapper.setMarginLeft(MagicalView.this.mOriginLeft);
            MagicalView.this.changeBackgroundViewAlpha(true);
          }
        });
  }
  
  private void backToMinWithoutView() {
    this.contentLayout.animate().alpha(0.0F).setDuration(250L).setListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final MagicalView this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            if (MagicalView.this.onMagicalViewCallback != null)
              MagicalView.this.onMagicalViewCallback.onMagicalViewFinish(); 
          }
        }).start();
    this.backgroundView.animate().alpha(0.0F).setDuration(250L).start();
  }
  
  private void beginBackToMin(boolean paramBoolean) {
    if (paramBoolean)
      this.onMagicalViewCallback.onBeginBackMinMagicalFinish(true); 
  }
  
  private void beginShow(boolean paramBoolean) {
    if (paramBoolean) {
      this.mAlpha = 1.0F;
      this.backgroundView.setAlpha(1.0F);
      showNormalMin(this.targetImageTop, this.targetEndLeft, this.targetImageWidth, this.targetImageHeight);
      setShowEndParams();
    } else {
      ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
      valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final MagicalView this$0;
            
            public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
              float f = ((Float)param1ValueAnimator.getAnimatedValue()).floatValue();
              MagicalView magicalView = MagicalView.this;
              magicalView.showNormalMin(f, magicalView.mOriginTop, MagicalView.this.targetImageTop, MagicalView.this.mOriginLeft, MagicalView.this.targetEndLeft, MagicalView.this.mOriginWidth, MagicalView.this.targetImageWidth, MagicalView.this.mOriginHeight, MagicalView.this.targetImageHeight);
            }
          });
      valueAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
            final MagicalView this$0;
            
            public void onAnimationEnd(Animator param1Animator) {
              MagicalView.this.setShowEndParams();
            }
          });
      if (this.selectorConfig.interpolatorFactory != null) {
        Interpolator interpolator = this.selectorConfig.interpolatorFactory.newInterpolator();
        if (interpolator != null)
          valueAnimator.setInterpolator((TimeInterpolator)interpolator); 
      } 
      valueAnimator.setDuration(250L).start();
      changeBackgroundViewAlpha(false);
    } 
  }
  
  private void changeBackgroundViewAlpha(final boolean isAlpha) {
    float f;
    if (isAlpha) {
      f = 0.0F;
    } else {
      f = 1.0F;
    } 
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { this.mAlpha, f });
    valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final MagicalView this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            MagicalView.access$1502(MagicalView.this, true);
            MagicalView.access$1602(MagicalView.this, ((Float)param1ValueAnimator.getAnimatedValue()).floatValue());
            MagicalView.this.backgroundView.setAlpha(MagicalView.this.mAlpha);
            if (MagicalView.this.onMagicalViewCallback != null)
              MagicalView.this.onMagicalViewCallback.onBackgroundAlpha(MagicalView.this.mAlpha); 
          }
        });
    valueAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final MagicalView this$0;
          
          final boolean val$isAlpha;
          
          public void onAnimationEnd(Animator param1Animator) {
            MagicalView.access$1502(MagicalView.this, false);
            if (isAlpha && MagicalView.this.onMagicalViewCallback != null)
              MagicalView.this.onMagicalViewCallback.onMagicalViewFinish(); 
          }
        });
    valueAnimator.setDuration(250L);
    valueAnimator.start();
  }
  
  private void changeContentViewToFullscreen() {
    int i = this.screenHeight;
    this.targetImageHeight = i;
    this.targetImageWidth = this.screenWidth;
    this.targetImageTop = 0;
    this.magicalWrapper.setHeight(i);
    this.magicalWrapper.setWidth(this.screenWidth);
    this.magicalWrapper.setMarginTop(0);
    this.magicalWrapper.setMarginLeft(0);
  }
  
  private void getScreenSize() {
    this.screenWidth = DensityUtil.getRealScreenWidth(getContext());
    if (this.isPreviewFullScreenMode) {
      this.screenHeight = DensityUtil.getRealScreenHeight(getContext());
    } else {
      this.screenHeight = DensityUtil.getScreenHeight(getContext());
    } 
  }
  
  private void setOriginParams() {
    int[] arrayOfInt = new int[2];
    this.contentLayout.getLocationOnScreen(arrayOfInt);
    this.targetEndLeft = 0;
    int j = this.screenWidth;
    float f1 = j;
    int i = this.screenHeight;
    float f2 = f1 / i;
    int k = this.realWidth;
    f1 = k;
    int m = this.realHeight;
    if (f2 < f1 / m) {
      this.targetImageWidth = j;
      j = (int)(j * m / k);
      this.targetImageHeight = j;
      this.targetImageTop = (i - j) / 2;
    } else {
      this.targetImageHeight = i;
      i = (int)(i * k / m);
      this.targetImageWidth = i;
      this.targetImageTop = 0;
      this.targetEndLeft = (j - i) / 2;
    } 
    this.magicalWrapper.setWidth(this.mOriginWidth);
    this.magicalWrapper.setHeight(this.mOriginHeight);
    this.magicalWrapper.setMarginLeft(this.mOriginLeft);
    this.magicalWrapper.setMarginTop(this.mOriginTop);
  }
  
  private void setShowEndParams() {
    this.isAnimating = false;
    changeContentViewToFullscreen();
    OnMagicalViewCallback onMagicalViewCallback = this.onMagicalViewCallback;
    if (onMagicalViewCallback != null)
      onMagicalViewCallback.onBeginMagicalAnimComplete(this, false); 
  }
  
  private void showNormalMin(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    showNormalMin(true, 0.0F, 0.0F, paramFloat1, 0.0F, paramFloat2, 0.0F, paramFloat3, 0.0F, paramFloat4);
  }
  
  private void showNormalMin(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, float paramFloat5, float paramFloat6, float paramFloat7, float paramFloat8, float paramFloat9) {
    showNormalMin(false, paramFloat1, paramFloat2, paramFloat3, paramFloat4, paramFloat5, paramFloat6, paramFloat7, paramFloat8, paramFloat9);
  }
  
  private void showNormalMin(boolean paramBoolean, float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, float paramFloat5, float paramFloat6, float paramFloat7, float paramFloat8, float paramFloat9) {
    if (paramBoolean) {
      this.magicalWrapper.setWidth(paramFloat7);
      this.magicalWrapper.setHeight(paramFloat9);
      this.magicalWrapper.setMarginLeft((int)paramFloat5);
      this.magicalWrapper.setMarginTop((int)paramFloat3);
    } else {
      this.magicalWrapper.setWidth(paramFloat6 + (paramFloat7 - paramFloat6) * paramFloat1);
      this.magicalWrapper.setHeight(paramFloat8 + (paramFloat9 - paramFloat8) * paramFloat1);
      this.magicalWrapper.setMarginLeft((int)(paramFloat4 + (paramFloat5 - paramFloat4) * paramFloat1));
      this.magicalWrapper.setMarginTop((int)(paramFloat2 + paramFloat1 * (paramFloat3 - paramFloat2)));
    } 
  }
  
  public void backToMin() {
    if (this.isAnimating)
      return; 
    if (this.mOriginWidth == 0 || this.mOriginHeight == 0) {
      backToMinWithoutView();
      return;
    } 
    OnMagicalViewCallback onMagicalViewCallback = this.onMagicalViewCallback;
    if (onMagicalViewCallback != null)
      onMagicalViewCallback.onBeginBackMinAnim(); 
    beginBackToMin(false);
    backToMinWithTransition();
  }
  
  public void changeRealScreenHeight(int paramInt1, int paramInt2, boolean paramBoolean) {
    if (!this.isPreviewFullScreenMode) {
      int j = this.screenWidth;
      int i = this.screenHeight;
      if (j <= i) {
        float f = paramInt1 / paramInt2;
        if ((int)(j / f) > i) {
          this.screenHeight = this.appInScreenHeight;
          if (paramBoolean) {
            this.magicalWrapper.setWidth(j);
            this.magicalWrapper.setHeight(this.screenHeight);
          } 
        } 
      } 
    } 
  }
  
  public boolean dispatchTouchEvent(MotionEvent paramMotionEvent) {
    View view = this.contentLayout.getChildAt(0);
    if (view instanceof ViewPager2) {
      ViewPager2 viewPager2 = (ViewPager2)view;
    } else {
      view = null;
    } 
    int i = paramMotionEvent.getAction();
    if (i != 0) {
      if (i != 1)
        if (i != 2) {
          if (i != 3)
            return super.dispatchTouchEvent(paramMotionEvent); 
        } else {
          int j = (int)paramMotionEvent.getX();
          i = (int)paramMotionEvent.getY();
          if (Math.abs(j - this.startX) > Math.abs(i - this.startY)) {
            if (view != null)
              view.setUserInputEnabled(true); 
          } else if (view != null) {
            view.setUserInputEnabled(canScrollVertically(this.startY - i));
          } 
          return super.dispatchTouchEvent(paramMotionEvent);
        }  
      if (view != null)
        view.setUserInputEnabled(true); 
    } else {
      this.startX = (int)paramMotionEvent.getX();
      this.startY = (int)paramMotionEvent.getY();
      if (view != null)
        view.setUserInputEnabled(true); 
    } 
    return super.dispatchTouchEvent(paramMotionEvent);
  }
  
  public void resetStart() {
    getScreenSize();
    start(true);
  }
  
  public void resetStartNormal(int paramInt1, int paramInt2, boolean paramBoolean) {
    getScreenSize();
    startNormal(paramInt1, paramInt2, paramBoolean);
  }
  
  public void setBackgroundAlpha(float paramFloat) {
    this.mAlpha = paramFloat;
    this.backgroundView.setAlpha(paramFloat);
  }
  
  public void setBackgroundColor(int paramInt) {
    this.backgroundView.setBackgroundColor(paramInt);
  }
  
  public void setMagicalContent(View paramView) {
    this.contentLayout.addView(paramView);
  }
  
  public void setOnMojitoViewCallback(OnMagicalViewCallback paramOnMagicalViewCallback) {
    this.onMagicalViewCallback = paramOnMagicalViewCallback;
  }
  
  public void setViewParams(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6) {
    this.realWidth = paramInt5;
    this.realHeight = paramInt6;
    this.mOriginLeft = paramInt1;
    this.mOriginTop = paramInt2;
    this.mOriginWidth = paramInt3;
    this.mOriginHeight = paramInt4;
  }
  
  public void start(boolean paramBoolean) {
    float f;
    if (paramBoolean) {
      f = 1.0F;
      this.mAlpha = 1.0F;
    } else {
      f = 0.0F;
    } 
    this.mAlpha = f;
    this.backgroundView.setAlpha(f);
    setVisibility(0);
    setOriginParams();
    beginShow(paramBoolean);
  }
  
  public void startNormal(int paramInt1, int paramInt2, boolean paramBoolean) {
    this.realWidth = paramInt1;
    this.realHeight = paramInt2;
    this.mOriginLeft = 0;
    this.mOriginTop = 0;
    this.mOriginWidth = 0;
    this.mOriginHeight = 0;
    setVisibility(0);
    setOriginParams();
    showNormalMin(this.targetImageTop, this.targetEndLeft, this.targetImageWidth, this.targetImageHeight);
    if (paramBoolean) {
      this.mAlpha = 1.0F;
      this.backgroundView.setAlpha(1.0F);
    } else {
      this.mAlpha = 0.0F;
      this.backgroundView.setAlpha(0.0F);
      this.contentLayout.setAlpha(0.0F);
      this.contentLayout.animate().alpha(1.0F).setDuration(250L).start();
      this.backgroundView.animate().alpha(1.0F).setDuration(250L).start();
    } 
    setShowEndParams();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\magical\MagicalView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */