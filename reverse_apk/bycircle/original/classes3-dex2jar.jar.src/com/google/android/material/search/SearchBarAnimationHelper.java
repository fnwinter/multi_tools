package com.google.android.material.search;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.google.android.material.animation.AnimatableView;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.appbar.AppBarLayout;
import com.google.android.material.internal.ExpandCollapseAnimationHelper;
import com.google.android.material.internal.MultiViewUpdateListener;
import com.google.android.material.internal.ToolbarUtils;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.shape.MaterialShapeDrawable;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Objects;
import java.util.Set;

class SearchBarAnimationHelper {
  private static final long COLLAPSE_DURATION_MS = 250L;
  
  private static final long COLLAPSE_FADE_IN_CHILDREN_DURATION_MS = 100L;
  
  private static final long EXPAND_DURATION_MS = 300L;
  
  private static final long EXPAND_FADE_OUT_CHILDREN_DURATION_MS = 75L;
  
  private static final long ON_LOAD_ANIM_CENTER_VIEW_DEFAULT_FADE_DURATION_MS = 250L;
  
  private static final long ON_LOAD_ANIM_CENTER_VIEW_DEFAULT_FADE_IN_START_DELAY_MS = 500L;
  
  private static final long ON_LOAD_ANIM_CENTER_VIEW_DEFAULT_FADE_OUT_START_DELAY_MS = 750L;
  
  private static final long ON_LOAD_ANIM_SECONDARY_DURATION_MS = 250L;
  
  private static final long ON_LOAD_ANIM_SECONDARY_START_DELAY_MS = 250L;
  
  private final Set<AnimatorListenerAdapter> collapseAnimationListeners = new LinkedHashSet<>();
  
  private boolean collapsing;
  
  private Animator defaultCenterViewAnimator;
  
  private final Set<AnimatorListenerAdapter> expandAnimationListeners = new LinkedHashSet<>();
  
  private boolean expanding;
  
  private final Set<SearchBar.OnLoadAnimationCallback> onLoadAnimationCallbacks = new LinkedHashSet<>();
  
  private boolean onLoadAnimationFadeInEnabled = true;
  
  private Animator runningExpandOrCollapseAnimator = null;
  
  private Animator secondaryViewAnimator;
  
  private void dispatchOnLoadAnimation(OnLoadAnimationInvocation paramOnLoadAnimationInvocation) {
    Iterator<SearchBar.OnLoadAnimationCallback> iterator = this.onLoadAnimationCallbacks.iterator();
    while (iterator.hasNext())
      paramOnLoadAnimationInvocation.invoke(iterator.next()); 
  }
  
  private Animator getCollapseAnimator(final SearchBar searchBar, View paramView, AppBarLayout paramAppBarLayout) {
    return getExpandCollapseAnimationHelper(searchBar, paramView, paramAppBarLayout).setDuration(250L).addListener(new AnimatorListenerAdapter() {
          final SearchBarAnimationHelper this$0;
          
          final SearchBar val$searchBar;
          
          public void onAnimationEnd(Animator param1Animator) {
            searchBar.setVisibility(0);
            SearchBarAnimationHelper.access$302(SearchBarAnimationHelper.this, false);
          }
          
          public void onAnimationStart(Animator param1Animator) {
            searchBar.stopOnLoadAnimation();
          }
        }).getCollapseAnimator();
  }
  
  private Animator getDefaultCenterViewAnimator(View paramView) {
    ValueAnimator valueAnimator1 = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
    valueAnimator1.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.alphaListener(new View[] { paramView }));
    valueAnimator1.setInterpolator(AnimationUtils.LINEAR_INTERPOLATOR);
    boolean bool = this.onLoadAnimationFadeInEnabled;
    long l2 = 0L;
    if (bool) {
      l1 = 250L;
    } else {
      l1 = 0L;
    } 
    valueAnimator1.setDuration(l1);
    long l1 = l2;
    if (this.onLoadAnimationFadeInEnabled)
      l1 = 500L; 
    valueAnimator1.setStartDelay(l1);
    ValueAnimator valueAnimator2 = ValueAnimator.ofFloat(new float[] { 1.0F, 0.0F });
    valueAnimator2.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.alphaListener(new View[] { paramView }));
    valueAnimator2.setInterpolator(AnimationUtils.LINEAR_INTERPOLATOR);
    valueAnimator2.setDuration(250L);
    valueAnimator2.setStartDelay(750L);
    AnimatorSet animatorSet = new AnimatorSet();
    animatorSet.playSequentially(new Animator[] { (Animator)valueAnimator1, (Animator)valueAnimator2 });
    return (Animator)animatorSet;
  }
  
  private List<View> getEndAnchoredViews(View paramView) {
    boolean bool = ViewUtils.isLayoutRtl(paramView);
    ArrayList<View> arrayList = new ArrayList();
    if (paramView instanceof ViewGroup) {
      ViewGroup viewGroup = (ViewGroup)paramView;
      for (byte b = 0; b < viewGroup.getChildCount(); b++) {
        paramView = viewGroup.getChildAt(b);
        if ((!bool && paramView instanceof androidx.appcompat.widget.ActionMenuView) || (bool && !(paramView instanceof androidx.appcompat.widget.ActionMenuView)))
          arrayList.add(paramView); 
      } 
    } 
    return arrayList;
  }
  
  private Animator getExpandAnimator(final SearchBar searchBar, View paramView, AppBarLayout paramAppBarLayout) {
    return getExpandCollapseAnimationHelper(searchBar, paramView, paramAppBarLayout).setDuration(300L).addListener(new AnimatorListenerAdapter() {
          final SearchBarAnimationHelper this$0;
          
          final SearchBar val$searchBar;
          
          public void onAnimationEnd(Animator param1Animator) {
            SearchBarAnimationHelper.access$102(SearchBarAnimationHelper.this, false);
          }
          
          public void onAnimationStart(Animator param1Animator) {
            searchBar.setVisibility(4);
          }
        }).getExpandAnimator();
  }
  
  private ExpandCollapseAnimationHelper getExpandCollapseAnimationHelper(SearchBar paramSearchBar, View paramView, AppBarLayout paramAppBarLayout) {
    boolean bool;
    ExpandCollapseAnimationHelper expandCollapseAnimationHelper = (new ExpandCollapseAnimationHelper((View)paramSearchBar, paramView)).setAdditionalUpdateListener(getExpandedViewBackgroundUpdateListener(paramSearchBar, paramView));
    if (paramAppBarLayout != null) {
      bool = paramAppBarLayout.getTop();
    } else {
      bool = false;
    } 
    return expandCollapseAnimationHelper.setCollapsedViewOffsetY(bool).addEndAnchoredViews(getEndAnchoredViews(paramView));
  }
  
  private ValueAnimator.AnimatorUpdateListener getExpandedViewBackgroundUpdateListener(SearchBar paramSearchBar, View paramView) {
    MaterialShapeDrawable materialShapeDrawable = MaterialShapeDrawable.createWithElevationOverlay(paramView.getContext());
    materialShapeDrawable.setCornerSize(paramSearchBar.getCornerSize());
    materialShapeDrawable.setElevation(paramSearchBar.getElevation());
    return new SearchBarAnimationHelper$$ExternalSyntheticLambda4(materialShapeDrawable, paramView);
  }
  
  private List<View> getFadeChildren(SearchBar paramSearchBar) {
    List<View> list = ViewUtils.getChildren((View)paramSearchBar);
    if (paramSearchBar.getCenterView() != null)
      list.remove(paramSearchBar.getCenterView()); 
    return list;
  }
  
  private Animator getFadeInChildrenAnimator(SearchBar paramSearchBar) {
    List<View> list = getFadeChildren(paramSearchBar);
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
    valueAnimator.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.alphaListener(list));
    valueAnimator.setDuration(100L);
    valueAnimator.setInterpolator(AnimationUtils.LINEAR_INTERPOLATOR);
    return (Animator)valueAnimator;
  }
  
  private Animator getFadeOutChildrenAnimator(SearchBar paramSearchBar, View paramView) {
    List<View> list = getFadeChildren(paramSearchBar);
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 1.0F, 0.0F });
    valueAnimator.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.alphaListener(list));
    valueAnimator.addUpdateListener(new SearchBarAnimationHelper$$ExternalSyntheticLambda0(paramView));
    valueAnimator.setDuration(75L);
    valueAnimator.setInterpolator(AnimationUtils.LINEAR_INTERPOLATOR);
    return (Animator)valueAnimator;
  }
  
  private Animator getSecondaryActionMenuItemAnimator(View paramView) {
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
    valueAnimator.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.alphaListener(new View[] { paramView }));
    valueAnimator.setInterpolator(AnimationUtils.LINEAR_INTERPOLATOR);
    valueAnimator.setDuration(250L);
    return (Animator)valueAnimator;
  }
  
  private Animator getSecondaryViewAnimator(TextView paramTextView, View paramView) {
    AnimatorSet animatorSet = new AnimatorSet();
    animatorSet.setStartDelay(250L);
    animatorSet.play(getTextViewAnimator(paramTextView));
    if (paramView != null)
      animatorSet.play(getSecondaryActionMenuItemAnimator(paramView)); 
    return (Animator)animatorSet;
  }
  
  private Animator getTextViewAnimator(TextView paramTextView) {
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
    valueAnimator.addUpdateListener((ValueAnimator.AnimatorUpdateListener)MultiViewUpdateListener.alphaListener(new View[] { (View)paramTextView }));
    valueAnimator.setInterpolator(AnimationUtils.LINEAR_INTERPOLATOR);
    valueAnimator.setDuration(250L);
    return (Animator)valueAnimator;
  }
  
  void addCollapseAnimationListener(AnimatorListenerAdapter paramAnimatorListenerAdapter) {
    this.collapseAnimationListeners.add(paramAnimatorListenerAdapter);
  }
  
  void addExpandAnimationListener(AnimatorListenerAdapter paramAnimatorListenerAdapter) {
    this.expandAnimationListeners.add(paramAnimatorListenerAdapter);
  }
  
  void addOnLoadAnimationCallback(SearchBar.OnLoadAnimationCallback paramOnLoadAnimationCallback) {
    this.onLoadAnimationCallbacks.add(paramOnLoadAnimationCallback);
  }
  
  boolean isCollapsing() {
    return this.collapsing;
  }
  
  boolean isExpanding() {
    return this.expanding;
  }
  
  boolean isOnLoadAnimationFadeInEnabled() {
    return this.onLoadAnimationFadeInEnabled;
  }
  
  boolean removeCollapseAnimationListener(AnimatorListenerAdapter paramAnimatorListenerAdapter) {
    return this.collapseAnimationListeners.remove(paramAnimatorListenerAdapter);
  }
  
  boolean removeExpandAnimationListener(AnimatorListenerAdapter paramAnimatorListenerAdapter) {
    return this.expandAnimationListeners.remove(paramAnimatorListenerAdapter);
  }
  
  boolean removeOnLoadAnimationCallback(SearchBar.OnLoadAnimationCallback paramOnLoadAnimationCallback) {
    return this.onLoadAnimationCallbacks.remove(paramOnLoadAnimationCallback);
  }
  
  void setOnLoadAnimationFadeInEnabled(boolean paramBoolean) {
    this.onLoadAnimationFadeInEnabled = paramBoolean;
  }
  
  void startCollapseAnimation(SearchBar paramSearchBar, View paramView, AppBarLayout paramAppBarLayout, boolean paramBoolean) {
    if (isExpanding()) {
      Animator animator = this.runningExpandOrCollapseAnimator;
      if (animator != null)
        animator.cancel(); 
    } 
    this.collapsing = true;
    AnimatorSet animatorSet = new AnimatorSet();
    animatorSet.playSequentially(new Animator[] { getCollapseAnimator(paramSearchBar, paramView, paramAppBarLayout), getFadeInChildrenAnimator(paramSearchBar) });
    animatorSet.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final SearchBarAnimationHelper this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            SearchBarAnimationHelper.access$202(SearchBarAnimationHelper.this, null);
          }
        });
    Iterator<AnimatorListenerAdapter> iterator = this.collapseAnimationListeners.iterator();
    while (iterator.hasNext())
      animatorSet.addListener((Animator.AnimatorListener)iterator.next()); 
    if (paramBoolean)
      animatorSet.setDuration(0L); 
    animatorSet.start();
    this.runningExpandOrCollapseAnimator = (Animator)animatorSet;
  }
  
  void startExpandAnimation(SearchBar paramSearchBar, View paramView, AppBarLayout paramAppBarLayout, boolean paramBoolean) {
    if (isCollapsing()) {
      Animator animator = this.runningExpandOrCollapseAnimator;
      if (animator != null)
        animator.cancel(); 
    } 
    this.expanding = true;
    paramView.setVisibility(4);
    paramView.post(new SearchBarAnimationHelper$$ExternalSyntheticLambda3(this, paramSearchBar, paramView, paramAppBarLayout, paramBoolean));
  }
  
  void startOnLoadAnimation(SearchBar paramSearchBar) {
    final AnimatableView centerView;
    dispatchOnLoadAnimation(new SearchBarAnimationHelper$$ExternalSyntheticLambda1());
    TextView textView = paramSearchBar.getTextView();
    View view1 = paramSearchBar.getCenterView();
    View view2 = ToolbarUtils.getSecondaryActionMenuItemView(paramSearchBar);
    final Animator secondaryViewAnimator = getSecondaryViewAnimator(textView, view2);
    animator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final SearchBarAnimationHelper this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            SearchBarAnimationHelper.this.dispatchOnLoadAnimation(new SearchBarAnimationHelper$1$$ExternalSyntheticLambda0());
          }
        });
    this.secondaryViewAnimator = animator;
    textView.setAlpha(0.0F);
    if (view2 != null)
      view2.setAlpha(0.0F); 
    if (view1 instanceof AnimatableView) {
      animatableView = (AnimatableView)view1;
      Objects.requireNonNull(animator);
      animatableView.startAnimation(new SearchBarAnimationHelper$$ExternalSyntheticLambda2(animator));
    } else if (animatableView != null) {
      animatableView.setAlpha(0.0F);
      animatableView.setVisibility(0);
      Animator animator1 = getDefaultCenterViewAnimator((View)animatableView);
      this.defaultCenterViewAnimator = animator1;
      animator1.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
            final SearchBarAnimationHelper this$0;
            
            final View val$centerView;
            
            final Animator val$secondaryViewAnimator;
            
            public void onAnimationEnd(Animator param1Animator) {
              centerView.setVisibility(8);
              secondaryViewAnimator.start();
            }
          });
      animator1.start();
    } else {
      animator.start();
    } 
  }
  
  void stopOnLoadAnimation(SearchBar paramSearchBar) {
    Animator animator = this.secondaryViewAnimator;
    if (animator != null)
      animator.end(); 
    animator = this.defaultCenterViewAnimator;
    if (animator != null)
      animator.end(); 
    View view = paramSearchBar.getCenterView();
    if (view instanceof AnimatableView)
      ((AnimatableView)view).stopAnimation(); 
    if (view != null)
      view.setAlpha(0.0F); 
  }
  
  private static interface OnLoadAnimationInvocation {
    void invoke(SearchBar.OnLoadAnimationCallback param1OnLoadAnimationCallback);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\search\SearchBarAnimationHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */