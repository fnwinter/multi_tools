package com.google.android.material.search;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.TimeInterpolator;
import android.animation.TypeEvaluator;
import android.animation.ValueAnimator;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.Menu;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.activity.BackEventCompat;
import androidx.appcompat.graphics.drawable.DrawerArrowDrawable;
import androidx.appcompat.widget.ActionMenuView;
import androidx.appcompat.widget.Toolbar;
import androidx.core.graphics.drawable.DrawableCompat;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.internal.ClippableRoundedCornerLayout;
import com.google.android.material.internal.FadeThroughDrawable;
import com.google.android.material.internal.FadeThroughUpdateListener;
import com.google.android.material.internal.MultiViewUpdateListener;
import com.google.android.material.internal.RectEvaluator;
import com.google.android.material.internal.ReversableAnimatedValueInterpolator;
import com.google.android.material.internal.ToolbarUtils;
import com.google.android.material.internal.TouchObserverFrameLayout;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.motion.MaterialMainContainerBackHelper;
import java.util.Objects;

class SearchViewAnimationHelper {
  private static final float CONTENT_FROM_SCALE = 0.95F;
  
  private static final long HIDE_CLEAR_BUTTON_ALPHA_DURATION_MS = 42L;
  
  private static final long HIDE_CLEAR_BUTTON_ALPHA_START_DELAY_MS = 0L;
  
  private static final long HIDE_CONTENT_ALPHA_DURATION_MS = 83L;
  
  private static final long HIDE_CONTENT_ALPHA_START_DELAY_MS = 0L;
  
  private static final long HIDE_CONTENT_SCALE_DURATION_MS = 250L;
  
  private static final long HIDE_DURATION_MS = 250L;
  
  private static final long HIDE_TRANSLATE_DURATION_MS = 300L;
  
  private static final long SHOW_CLEAR_BUTTON_ALPHA_DURATION_MS = 50L;
  
  private static final long SHOW_CLEAR_BUTTON_ALPHA_START_DELAY_MS = 250L;
  
  private static final long SHOW_CONTENT_ALPHA_DURATION_MS = 150L;
  
  private static final long SHOW_CONTENT_ALPHA_START_DELAY_MS = 75L;
  
  private static final long SHOW_CONTENT_SCALE_DURATION_MS = 300L;
  
  private static final long SHOW_DURATION_MS = 300L;
  
  private static final long SHOW_SCRIM_ALPHA_DURATION_MS = 100L;
  
  private static final long SHOW_TRANSLATE_DURATION_MS = 350L;
  
  private static final long SHOW_TRANSLATE_KEYBOARD_START_DELAY_MS = 150L;
  
  private final MaterialMainContainerBackHelper backHelper;
  
  private AnimatorSet backProgressAnimatorSet;
  
  private final ImageButton clearButton;
  
  private final TouchObserverFrameLayout contentContainer;
  
  private final View divider;
  
  private final Toolbar dummyToolbar;
  
  private final EditText editText;
  
  private final FrameLayout headerContainer;
  
  private final ClippableRoundedCornerLayout rootView;
  
  private final View scrim;
  
  private SearchBar searchBar;
  
  private final TextView searchPrefix;
  
  private final SearchView searchView;
  
  private final LinearLayout textContainer;
  
  private final Toolbar toolbar;
  
  private final FrameLayout toolbarContainer;
  
  SearchViewAnimationHelper(SearchView paramSearchView) {
    this.searchView = paramSearchView;
    this.scrim = paramSearchView.scrim;
    ClippableRoundedCornerLayout clippableRoundedCornerLayout = paramSearchView.rootView;
    this.rootView = clippableRoundedCornerLayout;
    this.headerContainer = paramSearchView.headerContainer;
    this.toolbarContainer = paramSearchView.toolbarContainer;
    this.toolbar = (Toolbar)paramSearchView.toolbar;
    this.dummyToolbar = paramSearchView.dummyToolbar;
    this.searchPrefix = paramSearchView.searchPrefix;
    this.editText = paramSearchView.editText;
    this.clearButton = paramSearchView.clearButton;
    this.divider = paramSearchView.divider;
    this.contentContainer = paramSearchView.contentContainer;
    this.textContainer = paramSearchView.textContainer;
    this.backHelper = new MaterialMainContainerBackHelper((View)clippableRoundedCornerLayout);
  }
  
  private void addActionMenuViewAnimatorIfNeeded(AnimatorSet paramAnimatorSet) {
    ActionMenuView actionMenuView = ToolbarUtils.getActionMenuView(this.toolbar);
    if (actionMenuView == null)
      return; 
    ValueAnimator valueAnimator2 = ValueAnimator.ofFloat(new float[] { getTranslationXBetweenViews((View)ToolbarUtils.getActionMenuView(this.searchBar), (View)actionMenuView), 0.0F });
    valueAnimator2.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.translationXListener(new View[] { (View)actionMenuView }));
    ValueAnimator valueAnimator1 = ValueAnimator.ofFloat(new float[] { getFromTranslationY(), 0.0F });
    valueAnimator1.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.translationYListener(new View[] { (View)actionMenuView }));
    paramAnimatorSet.playTogether(new Animator[] { (Animator)valueAnimator2, (Animator)valueAnimator1 });
  }
  
  private void addBackButtonAnimatorIfNeeded(AnimatorSet paramAnimatorSet, ImageButton paramImageButton) {
    SearchBar searchBar = this.searchBar;
    if (searchBar != null && searchBar.getNavigationIcon() == null) {
      ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
      valueAnimator.addUpdateListener(new SearchViewAnimationHelper$$ExternalSyntheticLambda8(paramImageButton));
      paramAnimatorSet.playTogether(new Animator[] { (Animator)valueAnimator });
    } 
  }
  
  private void addBackButtonProgressAnimatorIfNeeded(AnimatorSet paramAnimatorSet) {
    ImageButton imageButton = ToolbarUtils.getNavigationIconButton(this.toolbar);
    if (imageButton == null)
      return; 
    Drawable drawable = DrawableCompat.unwrap(imageButton.getDrawable());
    if (this.searchView.isAnimatedNavigationIcon()) {
      addDrawerArrowDrawableAnimatorIfNeeded(paramAnimatorSet, drawable);
      addFadeThroughDrawableAnimatorIfNeeded(paramAnimatorSet, drawable);
      addBackButtonAnimatorIfNeeded(paramAnimatorSet, imageButton);
    } else {
      setFullDrawableProgressIfNeeded(drawable);
    } 
  }
  
  private void addBackButtonTranslationAnimatorIfNeeded(AnimatorSet paramAnimatorSet) {
    ImageButton imageButton = ToolbarUtils.getNavigationIconButton(this.toolbar);
    if (imageButton == null)
      return; 
    ValueAnimator valueAnimator1 = ValueAnimator.ofFloat(new float[] { getTranslationXBetweenViews((View)ToolbarUtils.getNavigationIconButton(this.searchBar), (View)imageButton), 0.0F });
    valueAnimator1.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.translationXListener(new View[] { (View)imageButton }));
    ValueAnimator valueAnimator2 = ValueAnimator.ofFloat(new float[] { getFromTranslationY(), 0.0F });
    valueAnimator2.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.translationYListener(new View[] { (View)imageButton }));
    paramAnimatorSet.playTogether(new Animator[] { (Animator)valueAnimator1, (Animator)valueAnimator2 });
  }
  
  private void addDrawerArrowDrawableAnimatorIfNeeded(AnimatorSet paramAnimatorSet, Drawable paramDrawable) {
    if (paramDrawable instanceof DrawerArrowDrawable) {
      DrawerArrowDrawable drawerArrowDrawable = (DrawerArrowDrawable)paramDrawable;
      ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
      valueAnimator.addUpdateListener(new SearchViewAnimationHelper$$ExternalSyntheticLambda2(drawerArrowDrawable));
      paramAnimatorSet.playTogether(new Animator[] { (Animator)valueAnimator });
    } 
  }
  
  private void addEditTextClipAnimator(AnimatorSet paramAnimatorSet) {
    if (this.searchBar != null && TextUtils.equals((CharSequence)this.editText.getText(), this.searchBar.getText())) {
      Rect rect = new Rect(0, 0, this.editText.getWidth(), this.editText.getHeight());
      ValueAnimator valueAnimator = ValueAnimator.ofInt(new int[] { this.searchBar.getTextView().getWidth(), this.editText.getWidth() });
      valueAnimator.addUpdateListener(new SearchViewAnimationHelper$$ExternalSyntheticLambda0(this, rect));
      paramAnimatorSet.playTogether(new Animator[] { (Animator)valueAnimator });
    } 
  }
  
  private void addFadeThroughDrawableAnimatorIfNeeded(AnimatorSet paramAnimatorSet, Drawable paramDrawable) {
    if (paramDrawable instanceof FadeThroughDrawable) {
      FadeThroughDrawable fadeThroughDrawable = (FadeThroughDrawable)paramDrawable;
      ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
      valueAnimator.addUpdateListener(new SearchViewAnimationHelper$$ExternalSyntheticLambda4(fadeThroughDrawable));
      paramAnimatorSet.playTogether(new Animator[] { (Animator)valueAnimator });
    } 
  }
  
  private void addTextFadeAnimatorIfNeeded(AnimatorSet paramAnimatorSet) {
    if (this.searchBar != null && !TextUtils.equals((CharSequence)this.editText.getText(), this.searchBar.getText())) {
      ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
      valueAnimator.addUpdateListener(new SearchViewAnimationHelper$$ExternalSyntheticLambda5(this));
      paramAnimatorSet.playTogether(new Animator[] { (Animator)valueAnimator });
    } 
  }
  
  private Animator getActionMenuViewsAlphaAnimator(boolean paramBoolean) {
    long l;
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
    if (paramBoolean) {
      l = 300L;
    } else {
      l = 250L;
    } 
    valueAnimator.setDuration(l);
    valueAnimator.setInterpolator(ReversableAnimatedValueInterpolator.of(paramBoolean, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR));
    if (this.searchView.isMenuItemsAnimated())
      valueAnimator.addUpdateListener((ValueAnimator.AnimatorUpdateListener)new FadeThroughUpdateListener((View)ToolbarUtils.getActionMenuView(this.dummyToolbar), (View)ToolbarUtils.getActionMenuView(this.toolbar))); 
    return (Animator)valueAnimator;
  }
  
  private AnimatorSet getButtonsProgressAnimator(boolean paramBoolean) {
    long l;
    AnimatorSet animatorSet = new AnimatorSet();
    addBackButtonProgressAnimatorIfNeeded(animatorSet);
    if (paramBoolean) {
      l = 300L;
    } else {
      l = 250L;
    } 
    animatorSet.setDuration(l);
    animatorSet.setInterpolator(ReversableAnimatedValueInterpolator.of(paramBoolean, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR));
    return animatorSet;
  }
  
  private AnimatorSet getButtonsTranslationAnimator(boolean paramBoolean) {
    long l;
    AnimatorSet animatorSet = new AnimatorSet();
    addBackButtonTranslationAnimatorIfNeeded(animatorSet);
    addActionMenuViewAnimatorIfNeeded(animatorSet);
    if (paramBoolean) {
      l = 300L;
    } else {
      l = 250L;
    } 
    animatorSet.setDuration(l);
    animatorSet.setInterpolator(ReversableAnimatedValueInterpolator.of(paramBoolean, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR));
    return animatorSet;
  }
  
  private Animator getClearButtonAnimator(boolean paramBoolean) {
    long l;
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
    if (paramBoolean) {
      l = 50L;
    } else {
      l = 42L;
    } 
    valueAnimator.setDuration(l);
    if (paramBoolean) {
      l = 250L;
    } else {
      l = 0L;
    } 
    valueAnimator.setStartDelay(l);
    valueAnimator.setInterpolator(ReversableAnimatedValueInterpolator.of(paramBoolean, AnimationUtils.LINEAR_INTERPOLATOR));
    valueAnimator.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.alphaListener(new View[] { (View)this.clearButton }));
    return (Animator)valueAnimator;
  }
  
  private Animator getContentAlphaAnimator(boolean paramBoolean) {
    long l;
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
    if (paramBoolean) {
      l = 150L;
    } else {
      l = 83L;
    } 
    valueAnimator.setDuration(l);
    if (paramBoolean) {
      l = 75L;
    } else {
      l = 0L;
    } 
    valueAnimator.setStartDelay(l);
    valueAnimator.setInterpolator(ReversableAnimatedValueInterpolator.of(paramBoolean, AnimationUtils.LINEAR_INTERPOLATOR));
    valueAnimator.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.alphaListener(new View[] { this.divider, (View)this.contentContainer }));
    return (Animator)valueAnimator;
  }
  
  private Animator getContentAnimator(boolean paramBoolean) {
    AnimatorSet animatorSet = new AnimatorSet();
    animatorSet.playTogether(new Animator[] { getContentAlphaAnimator(paramBoolean), getDividerAnimator(paramBoolean), getContentScaleAnimator(paramBoolean) });
    return (Animator)animatorSet;
  }
  
  private Animator getContentScaleAnimator(boolean paramBoolean) {
    long l;
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.95F, 1.0F });
    if (paramBoolean) {
      l = 300L;
    } else {
      l = 250L;
    } 
    valueAnimator.setDuration(l);
    valueAnimator.setInterpolator(ReversableAnimatedValueInterpolator.of(paramBoolean, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR));
    valueAnimator.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.scaleListener(new View[] { (View)this.contentContainer }));
    return (Animator)valueAnimator;
  }
  
  private Animator getDividerAnimator(boolean paramBoolean) {
    long l;
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { this.contentContainer.getHeight() * 0.050000012F / 2.0F, 0.0F });
    if (paramBoolean) {
      l = 300L;
    } else {
      l = 250L;
    } 
    valueAnimator.setDuration(l);
    valueAnimator.setInterpolator(ReversableAnimatedValueInterpolator.of(paramBoolean, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR));
    valueAnimator.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.translationYListener(new View[] { this.divider }));
    return (Animator)valueAnimator;
  }
  
  private Animator getDummyToolbarAnimator(boolean paramBoolean) {
    Toolbar toolbar = this.dummyToolbar;
    return getTranslationAnimator(paramBoolean, (View)toolbar, getFromTranslationXEnd((View)toolbar), getFromTranslationY());
  }
  
  private Animator getEditTextAnimator(boolean paramBoolean) {
    return getTranslationAnimatorForText(paramBoolean, (View)this.editText);
  }
  
  private AnimatorSet getExpandCollapseAnimatorSet(final boolean show) {
    AnimatorSet animatorSet = new AnimatorSet();
    if (this.backProgressAnimatorSet == null)
      animatorSet.playTogether(new Animator[] { (Animator)getButtonsProgressAnimator(show), (Animator)getButtonsTranslationAnimator(show) }); 
    animatorSet.playTogether(new Animator[] { getScrimAlphaAnimator(show), getRootViewAnimator(show), getClearButtonAnimator(show), getContentAnimator(show), getHeaderContainerAnimator(show), getDummyToolbarAnimator(show), getActionMenuViewsAlphaAnimator(show), getEditTextAnimator(show), getSearchPrefixAnimator(show), (Animator)getTextAnimator(show) });
    animatorSet.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final SearchViewAnimationHelper this$0;
          
          final boolean val$show;
          
          public void onAnimationEnd(Animator param1Animator) {
            float f;
            SearchViewAnimationHelper searchViewAnimationHelper = SearchViewAnimationHelper.this;
            if (show) {
              f = 1.0F;
            } else {
              f = 0.0F;
            } 
            searchViewAnimationHelper.setContentViewsAlpha(f);
            SearchViewAnimationHelper.this.editText.setAlpha(1.0F);
            if (SearchViewAnimationHelper.this.searchBar != null)
              SearchViewAnimationHelper.this.searchBar.getTextView().setAlpha(1.0F); 
            SearchViewAnimationHelper.this.editText.setClipBounds(null);
            SearchViewAnimationHelper.this.rootView.resetClipBoundsAndCornerRadii();
            if (!show)
              SearchViewAnimationHelper.this.backHelper.clearExpandedCornerRadii(); 
          }
          
          public void onAnimationStart(Animator param1Animator) {
            float f;
            SearchViewAnimationHelper searchViewAnimationHelper = SearchViewAnimationHelper.this;
            if (show) {
              f = 0.0F;
            } else {
              f = 1.0F;
            } 
            searchViewAnimationHelper.setContentViewsAlpha(f);
          }
        });
    return animatorSet;
  }
  
  private int getFromTranslationXEnd(View paramView) {
    int i = ((ViewGroup.MarginLayoutParams)paramView.getLayoutParams()).getMarginEnd();
    int j = getViewLeftFromSearchViewParent((View)this.searchBar);
    if (!ViewUtils.isLayoutRtl((View)this.searchBar)) {
      j = j + this.searchBar.getWidth() + i;
      i = this.searchView.getWidth();
    } 
    return j - i;
  }
  
  private int getFromTranslationY() {
    int i = this.toolbarContainer.getTop();
    int j = this.toolbarContainer.getHeight() / 2;
    return getViewTopFromSearchViewParent((View)this.searchBar) + this.searchBar.getHeight() / 2 - i + j;
  }
  
  private Animator getHeaderContainerAnimator(boolean paramBoolean) {
    FrameLayout frameLayout = this.headerContainer;
    return getTranslationAnimator(paramBoolean, (View)frameLayout, getFromTranslationXEnd((View)frameLayout), getFromTranslationY());
  }
  
  private Animator getRootViewAnimator(boolean paramBoolean) {
    long l;
    Rect rect1 = this.backHelper.getInitialHideToClipBounds();
    Rect rect2 = this.backHelper.getInitialHideFromClipBounds();
    if (rect1 == null)
      rect1 = ViewUtils.calculateRectFromBounds((View)this.searchView); 
    if (rect2 == null)
      rect2 = ViewUtils.calculateOffsetRectFromBounds((View)this.rootView, (View)this.searchBar); 
    Rect rect3 = new Rect(rect2);
    float f = this.searchBar.getCornerSize();
    float[] arrayOfFloat = maxCornerRadii(this.rootView.getCornerRadii(), this.backHelper.getExpandedCornerRadii());
    ValueAnimator valueAnimator = ValueAnimator.ofObject((TypeEvaluator)new RectEvaluator(rect3), new Object[] { rect2, rect1 });
    valueAnimator.addUpdateListener(new SearchViewAnimationHelper$$ExternalSyntheticLambda1(this, f, arrayOfFloat, rect3));
    if (paramBoolean) {
      l = 300L;
    } else {
      l = 250L;
    } 
    valueAnimator.setDuration(l);
    valueAnimator.setInterpolator(ReversableAnimatedValueInterpolator.of(paramBoolean, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR));
    return (Animator)valueAnimator;
  }
  
  private Animator getScrimAlphaAnimator(boolean paramBoolean) {
    long l;
    TimeInterpolator timeInterpolator;
    if (paramBoolean) {
      timeInterpolator = AnimationUtils.LINEAR_INTERPOLATOR;
    } else {
      timeInterpolator = AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR;
    } 
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
    if (paramBoolean) {
      l = 300L;
    } else {
      l = 250L;
    } 
    valueAnimator.setDuration(l);
    if (paramBoolean) {
      l = 100L;
    } else {
      l = 0L;
    } 
    valueAnimator.setStartDelay(l);
    valueAnimator.setInterpolator(ReversableAnimatedValueInterpolator.of(paramBoolean, timeInterpolator));
    valueAnimator.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.alphaListener(new View[] { this.scrim }));
    return (Animator)valueAnimator;
  }
  
  private Animator getSearchPrefixAnimator(boolean paramBoolean) {
    return getTranslationAnimatorForText(paramBoolean, (View)this.searchPrefix);
  }
  
  private AnimatorSet getTextAnimator(boolean paramBoolean) {
    long l;
    AnimatorSet animatorSet = new AnimatorSet();
    addTextFadeAnimatorIfNeeded(animatorSet);
    addEditTextClipAnimator(animatorSet);
    if (paramBoolean) {
      l = 300L;
    } else {
      l = 250L;
    } 
    animatorSet.setDuration(l);
    animatorSet.setInterpolator(ReversableAnimatedValueInterpolator.of(paramBoolean, AnimationUtils.LINEAR_INTERPOLATOR));
    return animatorSet;
  }
  
  private AnimatorSet getTranslateAnimatorSet(boolean paramBoolean) {
    long l;
    AnimatorSet animatorSet = new AnimatorSet();
    animatorSet.playTogether(new Animator[] { getTranslationYAnimator() });
    addBackButtonProgressAnimatorIfNeeded(animatorSet);
    animatorSet.setInterpolator(ReversableAnimatedValueInterpolator.of(paramBoolean, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR));
    if (paramBoolean) {
      l = 350L;
    } else {
      l = 300L;
    } 
    animatorSet.setDuration(l);
    return animatorSet;
  }
  
  private Animator getTranslationAnimator(boolean paramBoolean, View paramView, int paramInt1, int paramInt2) {
    long l;
    ValueAnimator valueAnimator1 = ValueAnimator.ofFloat(new float[] { paramInt1, 0.0F });
    valueAnimator1.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.translationXListener(new View[] { paramView }));
    ValueAnimator valueAnimator2 = ValueAnimator.ofFloat(new float[] { paramInt2, 0.0F });
    valueAnimator2.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.translationYListener(new View[] { paramView }));
    AnimatorSet animatorSet = new AnimatorSet();
    animatorSet.playTogether(new Animator[] { (Animator)valueAnimator1, (Animator)valueAnimator2 });
    if (paramBoolean) {
      l = 300L;
    } else {
      l = 250L;
    } 
    animatorSet.setDuration(l);
    animatorSet.setInterpolator(ReversableAnimatedValueInterpolator.of(paramBoolean, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR));
    return (Animator)animatorSet;
  }
  
  private Animator getTranslationAnimatorForText(boolean paramBoolean, View paramView) {
    TextView textView = this.searchBar.getPlaceholderTextView();
    if (TextUtils.isEmpty(textView.getText()) || paramBoolean)
      textView = this.searchBar.getTextView(); 
    return getTranslationAnimator(paramBoolean, paramView, getViewLeftFromSearchViewParent((View)textView) - paramView.getLeft() + this.textContainer.getLeft(), getFromTranslationY());
  }
  
  private int getTranslationXBetweenViews(View paramView1, View paramView2) {
    if (paramView1 == null) {
      int k = ((ViewGroup.MarginLayoutParams)paramView2.getLayoutParams()).getMarginStart();
      int j = this.searchBar.getPaddingStart();
      int i = getViewLeftFromSearchViewParent((View)this.searchBar);
      if (ViewUtils.isLayoutRtl((View)this.searchBar)) {
        i = i + this.searchBar.getWidth() + k - j - this.searchView.getRight();
      } else {
        i = i - k + j;
      } 
      return i;
    } 
    return getViewLeftFromSearchViewParent(paramView1) - getViewLeftFromSearchViewParent(paramView2);
  }
  
  private Animator getTranslationYAnimator() {
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { this.rootView.getHeight(), 0.0F });
    valueAnimator.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.translationYListener(new View[] { (View)this.rootView }));
    return (Animator)valueAnimator;
  }
  
  private int getViewLeftFromSearchViewParent(View paramView) {
    int i = paramView.getLeft();
    for (ViewParent viewParent = paramView.getParent(); viewParent instanceof View && viewParent != this.searchView.getParent(); viewParent = viewParent.getParent())
      i += ((View)viewParent).getLeft(); 
    return i;
  }
  
  private int getViewTopFromSearchViewParent(View paramView) {
    int i = paramView.getTop();
    for (ViewParent viewParent = paramView.getParent(); viewParent instanceof View && viewParent != this.searchView.getParent(); viewParent = viewParent.getParent())
      i += ((View)viewParent).getTop(); 
    return i;
  }
  
  private static float[] lerpCornerRadii(float paramFloat1, float[] paramArrayOffloat, float paramFloat2) {
    return new float[] { AnimationUtils.lerp(paramFloat1, paramArrayOffloat[0], paramFloat2), AnimationUtils.lerp(paramFloat1, paramArrayOffloat[1], paramFloat2), AnimationUtils.lerp(paramFloat1, paramArrayOffloat[2], paramFloat2), AnimationUtils.lerp(paramFloat1, paramArrayOffloat[3], paramFloat2), AnimationUtils.lerp(paramFloat1, paramArrayOffloat[4], paramFloat2), AnimationUtils.lerp(paramFloat1, paramArrayOffloat[5], paramFloat2), AnimationUtils.lerp(paramFloat1, paramArrayOffloat[6], paramFloat2), AnimationUtils.lerp(paramFloat1, paramArrayOffloat[7], paramFloat2) };
  }
  
  private static float[] maxCornerRadii(float[] paramArrayOffloat1, float[] paramArrayOffloat2) {
    return new float[] { Math.max(paramArrayOffloat1[0], paramArrayOffloat2[0]), Math.max(paramArrayOffloat1[1], paramArrayOffloat2[1]), Math.max(paramArrayOffloat1[2], paramArrayOffloat2[2]), Math.max(paramArrayOffloat1[3], paramArrayOffloat2[3]), Math.max(paramArrayOffloat1[4], paramArrayOffloat2[4]), Math.max(paramArrayOffloat1[5], paramArrayOffloat2[5]), Math.max(paramArrayOffloat1[6], paramArrayOffloat2[6]), Math.max(paramArrayOffloat1[7], paramArrayOffloat2[7]) };
  }
  
  private void setActionMenuViewAlphaIfNeeded(float paramFloat) {
    if (this.searchView.isMenuItemsAnimated()) {
      ActionMenuView actionMenuView = ToolbarUtils.getActionMenuView(this.toolbar);
      if (actionMenuView != null)
        actionMenuView.setAlpha(paramFloat); 
    } 
  }
  
  private void setContentViewsAlpha(float paramFloat) {
    this.clearButton.setAlpha(paramFloat);
    this.divider.setAlpha(paramFloat);
    this.contentContainer.setAlpha(paramFloat);
    setActionMenuViewAlphaIfNeeded(paramFloat);
  }
  
  private void setFullDrawableProgressIfNeeded(Drawable paramDrawable) {
    if (paramDrawable instanceof DrawerArrowDrawable)
      ((DrawerArrowDrawable)paramDrawable).setProgress(1.0F); 
    if (paramDrawable instanceof FadeThroughDrawable)
      ((FadeThroughDrawable)paramDrawable).setProgress(1.0F); 
  }
  
  private void setMenuItemsNotClickable(Toolbar paramToolbar) {
    ActionMenuView actionMenuView = ToolbarUtils.getActionMenuView(paramToolbar);
    if (actionMenuView != null)
      for (byte b = 0; b < actionMenuView.getChildCount(); b++) {
        View view = actionMenuView.getChildAt(b);
        view.setClickable(false);
        view.setFocusable(false);
        view.setFocusableInTouchMode(false);
      }  
  }
  
  private void setUpDummyToolbarIfNeeded() {
    Menu menu = this.dummyToolbar.getMenu();
    if (menu != null)
      menu.clear(); 
    if (this.searchBar.getMenuResId() != -1 && this.searchView.isMenuItemsAnimated()) {
      this.dummyToolbar.inflateMenu(this.searchBar.getMenuResId());
      setMenuItemsNotClickable(this.dummyToolbar);
      this.dummyToolbar.setVisibility(0);
    } else {
      this.dummyToolbar.setVisibility(8);
    } 
  }
  
  private AnimatorSet startHideAnimationCollapse() {
    if (this.searchView.isAdjustNothingSoftInputMode())
      this.searchView.clearFocusAndHideKeyboard(); 
    AnimatorSet animatorSet = getExpandCollapseAnimatorSet(false);
    animatorSet.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final SearchViewAnimationHelper this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            SearchViewAnimationHelper.this.rootView.setVisibility(8);
            if (!SearchViewAnimationHelper.this.searchView.isAdjustNothingSoftInputMode())
              SearchViewAnimationHelper.this.searchView.clearFocusAndHideKeyboard(); 
            SearchViewAnimationHelper.this.searchView.setTransitionState(SearchView.TransitionState.HIDDEN);
          }
          
          public void onAnimationStart(Animator param1Animator) {
            SearchViewAnimationHelper.this.searchView.setTransitionState(SearchView.TransitionState.HIDING);
          }
        });
    animatorSet.start();
    return animatorSet;
  }
  
  private AnimatorSet startHideAnimationTranslate() {
    if (this.searchView.isAdjustNothingSoftInputMode())
      this.searchView.clearFocusAndHideKeyboard(); 
    AnimatorSet animatorSet = getTranslateAnimatorSet(false);
    animatorSet.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final SearchViewAnimationHelper this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            SearchViewAnimationHelper.this.rootView.setVisibility(8);
            if (!SearchViewAnimationHelper.this.searchView.isAdjustNothingSoftInputMode())
              SearchViewAnimationHelper.this.searchView.clearFocusAndHideKeyboard(); 
            SearchViewAnimationHelper.this.searchView.setTransitionState(SearchView.TransitionState.HIDDEN);
          }
          
          public void onAnimationStart(Animator param1Animator) {
            SearchViewAnimationHelper.this.searchView.setTransitionState(SearchView.TransitionState.HIDING);
          }
        });
    animatorSet.start();
    return animatorSet;
  }
  
  private void startShowAnimationExpand() {
    if (this.searchView.isAdjustNothingSoftInputMode())
      this.searchView.requestFocusAndShowKeyboardIfNeeded(); 
    this.searchView.setTransitionState(SearchView.TransitionState.SHOWING);
    setUpDummyToolbarIfNeeded();
    this.editText.setText(this.searchBar.getText());
    EditText editText = this.editText;
    editText.setSelection(editText.getText().length());
    this.rootView.setVisibility(4);
    this.rootView.post(new SearchViewAnimationHelper$$ExternalSyntheticLambda3(this));
  }
  
  private void startShowAnimationTranslate() {
    if (this.searchView.isAdjustNothingSoftInputMode()) {
      SearchView searchView = this.searchView;
      Objects.requireNonNull(searchView);
      searchView.postDelayed(new SearchViewAnimationHelper$$ExternalSyntheticLambda6(searchView), 150L);
    } 
    this.rootView.setVisibility(4);
    this.rootView.post(new SearchViewAnimationHelper$$ExternalSyntheticLambda7(this));
  }
  
  public void cancelBackProgress() {
    this.backHelper.cancelBackProgress((View)this.searchBar);
    AnimatorSet animatorSet = this.backProgressAnimatorSet;
    if (animatorSet != null)
      animatorSet.reverse(); 
    this.backProgressAnimatorSet = null;
  }
  
  public void finishBackProgress() {
    long l = hide().getTotalDuration();
    this.backHelper.finishBackProgress(l, (View)this.searchBar);
    if (this.backProgressAnimatorSet != null) {
      getButtonsTranslationAnimator(false).start();
      this.backProgressAnimatorSet.resume();
    } 
    this.backProgressAnimatorSet = null;
  }
  
  MaterialMainContainerBackHelper getBackHelper() {
    return this.backHelper;
  }
  
  AnimatorSet hide() {
    return (this.searchBar != null) ? startHideAnimationCollapse() : startHideAnimationTranslate();
  }
  
  public BackEventCompat onHandleBackInvoked() {
    return this.backHelper.onHandleBackInvoked();
  }
  
  void setSearchBar(SearchBar paramSearchBar) {
    this.searchBar = paramSearchBar;
  }
  
  void show() {
    if (this.searchBar != null) {
      startShowAnimationExpand();
    } else {
      startShowAnimationTranslate();
    } 
  }
  
  void startBackProgress(BackEventCompat paramBackEventCompat) {
    this.backHelper.startBackProgress(paramBackEventCompat, (View)this.searchBar);
  }
  
  public void updateBackProgress(BackEventCompat paramBackEventCompat) {
    AnimatorSet animatorSet1;
    if (paramBackEventCompat.getProgress() <= 0.0F)
      return; 
    MaterialMainContainerBackHelper materialMainContainerBackHelper = this.backHelper;
    SearchBar searchBar = this.searchBar;
    materialMainContainerBackHelper.updateBackProgress(paramBackEventCompat, (View)searchBar, searchBar.getCornerSize());
    AnimatorSet animatorSet2 = this.backProgressAnimatorSet;
    if (animatorSet2 == null) {
      if (this.searchView.isAdjustNothingSoftInputMode())
        this.searchView.clearFocusAndHideKeyboard(); 
      if (!this.searchView.isAnimatedNavigationIcon())
        return; 
      animatorSet1 = getButtonsProgressAnimator(false);
      this.backProgressAnimatorSet = animatorSet1;
      animatorSet1.start();
      this.backProgressAnimatorSet.pause();
    } else {
      animatorSet2.setCurrentPlayTime((long)(animatorSet1.getProgress() * (float)this.backProgressAnimatorSet.getDuration()));
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\search\SearchViewAnimationHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */