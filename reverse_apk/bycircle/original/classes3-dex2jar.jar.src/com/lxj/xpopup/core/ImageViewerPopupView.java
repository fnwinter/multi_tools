package com.lxj.xpopup.core;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ArgbEvaluator;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.drawable.ColorDrawable;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.LinearInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.interpolator.view.animation.FastOutSlowInInterpolator;
import androidx.transition.ChangeBounds;
import androidx.transition.ChangeImageTransform;
import androidx.transition.ChangeTransform;
import androidx.transition.Transition;
import androidx.transition.TransitionListenerAdapter;
import androidx.transition.TransitionManager;
import androidx.transition.TransitionSet;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;
import com.lxj.xpopup.R;
import com.lxj.xpopup.enums.PopupStatus;
import com.lxj.xpopup.interfaces.OnDragChangeListener;
import com.lxj.xpopup.interfaces.OnImageViewerLongPressListener;
import com.lxj.xpopup.interfaces.OnSrcViewUpdateListener;
import com.lxj.xpopup.interfaces.XPopupImageLoader;
import com.lxj.xpopup.photoview.PhotoView;
import com.lxj.xpopup.util.XPermission;
import com.lxj.xpopup.util.XPopupUtils;
import com.lxj.xpopup.widget.BlankView;
import com.lxj.xpopup.widget.HackyViewPager;
import com.lxj.xpopup.widget.PhotoViewContainer;
import java.util.ArrayList;
import java.util.List;

public class ImageViewerPopupView extends BasePopupView implements OnDragChangeListener, View.OnClickListener {
  protected ArgbEvaluator argbEvaluator = new ArgbEvaluator();
  
  protected int bgColor = Color.rgb(32, 36, 46);
  
  protected FrameLayout container = (FrameLayout)findViewById(R.id.container);
  
  protected View customView;
  
  protected XPopupImageLoader imageLoader;
  
  protected boolean isInfinite = false;
  
  protected boolean isShowIndicator = true;
  
  protected boolean isShowPlaceholder = true;
  
  protected boolean isShowSaveBtn = true;
  
  public OnImageViewerLongPressListener longPressListener;
  
  protected HackyViewPager pager;
  
  protected PhotoViewContainer photoViewContainer;
  
  protected int placeholderColor = Color.parseColor("#f1f1f1");
  
  protected int placeholderRadius = -1;
  
  protected int placeholderStrokeColor = -1;
  
  protected BlankView placeholderView;
  
  protected int position;
  
  protected Rect rect = null;
  
  protected PhotoView snapshotView;
  
  protected ImageView srcView;
  
  protected OnSrcViewUpdateListener srcViewUpdateListener;
  
  protected TextView tv_pager_indicator;
  
  protected TextView tv_save;
  
  protected List<Object> urls = new ArrayList();
  
  public ImageViewerPopupView(Context paramContext) {
    super(paramContext);
    if (getImplLayoutId() > 0) {
      View view = LayoutInflater.from(getContext()).inflate(getImplLayoutId(), (ViewGroup)this.container, false);
      this.customView = view;
      view.setVisibility(4);
      this.customView.setAlpha(0.0F);
      this.container.addView(this.customView);
    } 
  }
  
  private void addOrUpdateSnapshot() {
    if (this.srcView == null)
      return; 
    if (this.snapshotView == null) {
      PhotoView photoView = new PhotoView(getContext());
      this.snapshotView = photoView;
      photoView.setEnabled(false);
      this.photoViewContainer.addView((View)this.snapshotView);
      this.snapshotView.setScaleType(this.srcView.getScaleType());
      this.snapshotView.setTranslationX(this.rect.left);
      this.snapshotView.setTranslationY(this.rect.top);
      XPopupUtils.setWidthHeight((View)this.snapshotView, this.rect.width(), this.rect.height());
    } 
    int i = getRealPosition();
    this.snapshotView.setTag(Integer.valueOf(i));
    setupPlaceholder();
    XPopupImageLoader xPopupImageLoader = this.imageLoader;
    if (xPopupImageLoader != null)
      xPopupImageLoader.loadSnapshot(this.urls.get(i), this.snapshotView, this.srcView); 
  }
  
  private void animateShadowBg(final int endColor) {
    final int start = ((ColorDrawable)this.photoViewContainer.getBackground()).getColor();
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
    valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final ImageViewerPopupView this$0;
          
          final int val$endColor;
          
          final int val$start;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            ImageViewerPopupView.this.photoViewContainer.setBackgroundColor(((Integer)ImageViewerPopupView.this.argbEvaluator.evaluate(param1ValueAnimator.getAnimatedFraction(), Integer.valueOf(start), Integer.valueOf(endColor))).intValue());
          }
        });
    valueAnimator.setDuration(getAnimationDuration()).setInterpolator((TimeInterpolator)new LinearInterpolator());
    valueAnimator.start();
  }
  
  private void setupPlaceholder() {
    int i;
    BlankView blankView = this.placeholderView;
    if (this.isShowPlaceholder) {
      i = 0;
    } else {
      i = 4;
    } 
    blankView.setVisibility(i);
    if (this.isShowPlaceholder) {
      i = this.placeholderColor;
      if (i != -1)
        this.placeholderView.color = i; 
      i = this.placeholderRadius;
      if (i != -1)
        this.placeholderView.radius = i; 
      i = this.placeholderStrokeColor;
      if (i != -1)
        this.placeholderView.strokeColor = i; 
      XPopupUtils.setWidthHeight((View)this.placeholderView, this.rect.width(), this.rect.height());
      this.placeholderView.setTranslationX(this.rect.left);
      this.placeholderView.setTranslationY(this.rect.top);
      this.placeholderView.invalidate();
    } 
  }
  
  private void showPagerIndicator() {
    if (this.urls.size() > 1) {
      int i = getRealPosition();
      this.tv_pager_indicator.setText((i + 1) + "/" + this.urls.size());
    } 
    if (this.isShowSaveBtn)
      this.tv_save.setVisibility(0); 
  }
  
  public void destroy() {
    super.destroy();
    HackyViewPager hackyViewPager = this.pager;
    hackyViewPager.removeOnPageChangeListener((PhotoViewAdapter)hackyViewPager.getAdapter());
    this.imageLoader = null;
  }
  
  public void dismiss() {
    if (this.popupStatus != PopupStatus.Show)
      return; 
    this.popupStatus = PopupStatus.Dismissing;
    doDismissAnimation();
  }
  
  public void doDismissAnimation() {
    if (this.srcView == null) {
      this.photoViewContainer.setBackgroundColor(0);
      doAfterDismiss();
      this.pager.setVisibility(4);
      this.placeholderView.setVisibility(4);
      View view = this.customView;
      if (view != null) {
        view.setAlpha(0.0F);
        this.customView.setVisibility(4);
      } 
      return;
    } 
    this.tv_pager_indicator.setVisibility(4);
    this.tv_save.setVisibility(4);
    this.pager.setVisibility(4);
    this.photoViewContainer.isReleasing = true;
    this.snapshotView.setVisibility(0);
    this.snapshotView.post(new Runnable() {
          final ImageViewerPopupView this$0;
          
          public void run() {
            TransitionManager.beginDelayedTransition((ViewGroup)ImageViewerPopupView.this.snapshotView.getParent(), (Transition)(new TransitionSet()).setDuration(ImageViewerPopupView.this.getAnimationDuration()).addTransition((Transition)new ChangeBounds()).addTransition((Transition)new ChangeTransform()).addTransition((Transition)new ChangeImageTransform()).setInterpolator((TimeInterpolator)new FastOutSlowInInterpolator()).addListener((Transition.TransitionListener)new TransitionListenerAdapter() {
                    final ImageViewerPopupView.null this$1;
                    
                    public void onTransitionEnd(Transition param2Transition) {
                      ImageViewerPopupView.this.pager.setScaleX(1.0F);
                      ImageViewerPopupView.this.pager.setScaleY(1.0F);
                      ImageViewerPopupView.this.snapshotView.setScaleX(1.0F);
                      ImageViewerPopupView.this.snapshotView.setScaleY(1.0F);
                      ImageViewerPopupView.this.placeholderView.setVisibility(4);
                      ImageViewerPopupView.this.snapshotView.setTranslationX(ImageViewerPopupView.this.rect.left);
                      ImageViewerPopupView.this.snapshotView.setTranslationY(ImageViewerPopupView.this.rect.top);
                      XPopupUtils.setWidthHeight((View)ImageViewerPopupView.this.snapshotView, ImageViewerPopupView.this.rect.width(), ImageViewerPopupView.this.rect.height());
                    }
                    
                    public void onTransitionStart(Transition param2Transition) {
                      super.onTransitionStart(param2Transition);
                      ImageViewerPopupView.this.doAfterDismiss();
                    }
                  }));
            ImageViewerPopupView.this.snapshotView.setScaleX(1.0F);
            ImageViewerPopupView.this.snapshotView.setScaleY(1.0F);
            ImageViewerPopupView.this.snapshotView.setTranslationX(ImageViewerPopupView.this.rect.left);
            ImageViewerPopupView.this.snapshotView.setTranslationY(ImageViewerPopupView.this.rect.top);
            ImageViewerPopupView.this.snapshotView.setScaleType(ImageViewerPopupView.this.srcView.getScaleType());
            XPopupUtils.setWidthHeight((View)ImageViewerPopupView.this.snapshotView, ImageViewerPopupView.this.rect.width(), ImageViewerPopupView.this.rect.height());
            ImageViewerPopupView.this.animateShadowBg(0);
            if (ImageViewerPopupView.this.customView != null)
              ImageViewerPopupView.this.customView.animate().alpha(0.0F).setDuration(ImageViewerPopupView.this.getAnimationDuration()).setListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
                    final ImageViewerPopupView.null this$1;
                    
                    public void onAnimationEnd(Animator param2Animator) {
                      super.onAnimationEnd(param2Animator);
                      if (ImageViewerPopupView.this.customView != null)
                        ImageViewerPopupView.this.customView.setVisibility(4); 
                    }
                  }).start(); 
          }
        });
  }
  
  public void doShowAnimation() {
    if (this.srcView == null) {
      this.photoViewContainer.setBackgroundColor(this.bgColor);
      this.pager.setVisibility(0);
      showPagerIndicator();
      this.photoViewContainer.isReleasing = false;
      doAfterShow();
      View view1 = this.customView;
      if (view1 != null) {
        view1.setAlpha(1.0F);
        this.customView.setVisibility(0);
      } 
      return;
    } 
    this.photoViewContainer.isReleasing = true;
    View view = this.customView;
    if (view != null)
      view.setVisibility(0); 
    this.snapshotView.setVisibility(0);
    doAfterShow();
    this.snapshotView.post(new Runnable() {
          final ImageViewerPopupView this$0;
          
          public void run() {
            TransitionManager.beginDelayedTransition((ViewGroup)ImageViewerPopupView.this.snapshotView.getParent(), (Transition)(new TransitionSet()).setDuration(ImageViewerPopupView.this.getAnimationDuration()).addTransition((Transition)new ChangeBounds()).addTransition((Transition)new ChangeTransform()).addTransition((Transition)new ChangeImageTransform()).setInterpolator((TimeInterpolator)new FastOutSlowInInterpolator()).addListener((Transition.TransitionListener)new TransitionListenerAdapter() {
                    final ImageViewerPopupView.null this$1;
                    
                    public void onTransitionEnd(Transition param2Transition) {
                      ImageViewerPopupView.this.pager.setVisibility(0);
                      ImageViewerPopupView.this.snapshotView.setVisibility(4);
                      ImageViewerPopupView.this.showPagerIndicator();
                      ImageViewerPopupView.this.photoViewContainer.isReleasing = false;
                    }
                  }));
            ImageViewerPopupView.this.snapshotView.setTranslationY(0.0F);
            ImageViewerPopupView.this.snapshotView.setTranslationX(0.0F);
            ImageViewerPopupView.this.snapshotView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            XPopupUtils.setWidthHeight((View)ImageViewerPopupView.this.snapshotView, ImageViewerPopupView.this.photoViewContainer.getWidth(), ImageViewerPopupView.this.photoViewContainer.getHeight());
            ImageViewerPopupView imageViewerPopupView = ImageViewerPopupView.this;
            imageViewerPopupView.animateShadowBg(imageViewerPopupView.bgColor);
            if (ImageViewerPopupView.this.customView != null)
              ImageViewerPopupView.this.customView.animate().alpha(1.0F).setDuration(ImageViewerPopupView.this.getAnimationDuration()).start(); 
          }
        });
  }
  
  protected final int getInnerLayoutId() {
    return R.layout._xpopup_image_viewer_popup_view;
  }
  
  protected int getRealPosition() {
    int i;
    if (this.isInfinite) {
      i = this.position % this.urls.size();
    } else {
      i = this.position;
    } 
    return i;
  }
  
  protected void initPopupContent() {
    super.initPopupContent();
    this.tv_pager_indicator = (TextView)findViewById(R.id.tv_pager_indicator);
    this.tv_save = (TextView)findViewById(R.id.tv_save);
    this.placeholderView = (BlankView)findViewById(R.id.placeholderView);
    PhotoViewContainer photoViewContainer = (PhotoViewContainer)findViewById(R.id.photoViewContainer);
    this.photoViewContainer = photoViewContainer;
    photoViewContainer.setOnDragChangeListener(this);
    this.pager = (HackyViewPager)findViewById(R.id.pager);
    PhotoViewAdapter photoViewAdapter = new PhotoViewAdapter();
    this.pager.setAdapter(photoViewAdapter);
    this.pager.setCurrentItem(this.position);
    this.pager.setVisibility(4);
    addOrUpdateSnapshot();
    this.pager.setOffscreenPageLimit(2);
    this.pager.addOnPageChangeListener(photoViewAdapter);
    if (!this.isShowIndicator)
      this.tv_pager_indicator.setVisibility(8); 
    if (!this.isShowSaveBtn) {
      this.tv_save.setVisibility(8);
    } else {
      this.tv_save.setOnClickListener(this);
    } 
  }
  
  public ImageViewerPopupView isInfinite(boolean paramBoolean) {
    this.isInfinite = paramBoolean;
    return this;
  }
  
  public ImageViewerPopupView isShowIndicator(boolean paramBoolean) {
    this.isShowIndicator = paramBoolean;
    return this;
  }
  
  public ImageViewerPopupView isShowPlaceholder(boolean paramBoolean) {
    this.isShowPlaceholder = paramBoolean;
    return this;
  }
  
  public ImageViewerPopupView isShowSaveButton(boolean paramBoolean) {
    this.isShowSaveBtn = paramBoolean;
    return this;
  }
  
  public void onClick(View paramView) {
    if (paramView == this.tv_save)
      save(); 
  }
  
  protected void onDismiss() {
    super.onDismiss();
    this.srcView = null;
    this.srcViewUpdateListener = null;
  }
  
  public void onDragChange(int paramInt, float paramFloat1, float paramFloat2) {
    TextView textView = this.tv_pager_indicator;
    paramFloat1 = 1.0F - paramFloat2;
    textView.setAlpha(paramFloat1);
    View view = this.customView;
    if (view != null)
      view.setAlpha(paramFloat1); 
    if (this.isShowSaveBtn)
      this.tv_save.setAlpha(paramFloat1); 
    this.photoViewContainer.setBackgroundColor(((Integer)this.argbEvaluator.evaluate(paramFloat2 * 0.8F, Integer.valueOf(this.bgColor), Integer.valueOf(0))).intValue());
  }
  
  public void onRelease() {
    dismiss();
  }
  
  protected void save() {
    XPermission.create(getContext(), new String[] { "STORAGE" }).callback(new XPermission.SimpleCallback() {
          final ImageViewerPopupView this$0;
          
          public void onDenied() {}
          
          public void onGranted() {
            XPopupUtils.saveBmpToAlbum(ImageViewerPopupView.this.getContext(), ImageViewerPopupView.this.imageLoader, ImageViewerPopupView.this.urls.get(ImageViewerPopupView.this.getRealPosition()));
          }
        }).request();
  }
  
  public ImageViewerPopupView setBgColor(int paramInt) {
    this.bgColor = paramInt;
    return this;
  }
  
  public ImageViewerPopupView setImageUrls(List<Object> paramList) {
    this.urls = paramList;
    return this;
  }
  
  public ImageViewerPopupView setLongPressListener(OnImageViewerLongPressListener paramOnImageViewerLongPressListener) {
    this.longPressListener = paramOnImageViewerLongPressListener;
    return this;
  }
  
  public ImageViewerPopupView setPlaceholderColor(int paramInt) {
    this.placeholderColor = paramInt;
    return this;
  }
  
  public ImageViewerPopupView setPlaceholderRadius(int paramInt) {
    this.placeholderRadius = paramInt;
    return this;
  }
  
  public ImageViewerPopupView setPlaceholderStrokeColor(int paramInt) {
    this.placeholderStrokeColor = paramInt;
    return this;
  }
  
  public ImageViewerPopupView setSingleSrcView(ImageView paramImageView, Object paramObject) {
    if (this.urls == null)
      this.urls = new ArrayList(); 
    this.urls.clear();
    this.urls.add(paramObject);
    setSrcView(paramImageView, 0);
    return this;
  }
  
  public ImageViewerPopupView setSrcView(ImageView paramImageView, int paramInt) {
    this.srcView = paramImageView;
    this.position = paramInt;
    if (paramImageView != null) {
      int[] arrayOfInt = new int[2];
      paramImageView.getLocationInWindow(arrayOfInt);
      paramInt = arrayOfInt[0];
      if (XPopupUtils.isLayoutRtl(getContext())) {
        paramInt = -(XPopupUtils.getAppWidth(getContext()) - arrayOfInt[0] - paramImageView.getWidth());
        this.rect = new Rect(paramInt, arrayOfInt[1], paramImageView.getWidth() + paramInt, arrayOfInt[1] + paramImageView.getHeight());
      } else {
        this.rect = new Rect(paramInt, arrayOfInt[1], paramImageView.getWidth() + paramInt, arrayOfInt[1] + paramImageView.getHeight());
      } 
    } 
    return this;
  }
  
  public ImageViewerPopupView setSrcViewUpdateListener(OnSrcViewUpdateListener paramOnSrcViewUpdateListener) {
    this.srcViewUpdateListener = paramOnSrcViewUpdateListener;
    return this;
  }
  
  public ImageViewerPopupView setXPopupImageLoader(XPopupImageLoader paramXPopupImageLoader) {
    this.imageLoader = paramXPopupImageLoader;
    return this;
  }
  
  public void updateSrcView(ImageView paramImageView) {
    setSrcView(paramImageView, this.position);
    addOrUpdateSnapshot();
  }
  
  public class PhotoViewAdapter extends PagerAdapter implements ViewPager.OnPageChangeListener {
    final ImageViewerPopupView this$0;
    
    private FrameLayout buildContainer(Context param1Context) {
      FrameLayout frameLayout = new FrameLayout(param1Context);
      frameLayout.setLayoutParams((ViewGroup.LayoutParams)new FrameLayout.LayoutParams(-1, -1));
      return frameLayout;
    }
    
    private ProgressBar buildProgressBar(Context param1Context) {
      ProgressBar progressBar = new ProgressBar(param1Context);
      progressBar.setIndeterminate(true);
      int i = XPopupUtils.dp2px(ImageViewerPopupView.this.container.getContext(), 40.0F);
      FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(i, i);
      layoutParams.gravity = 17;
      progressBar.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
      progressBar.setVisibility(8);
      return progressBar;
    }
    
    public void destroyItem(ViewGroup param1ViewGroup, int param1Int, Object param1Object) {
      param1ViewGroup.removeView((View)param1Object);
    }
    
    public int getCount() {
      int i;
      if (ImageViewerPopupView.this.isInfinite) {
        i = 100000;
      } else {
        i = ImageViewerPopupView.this.urls.size();
      } 
      return i;
    }
    
    public Object instantiateItem(ViewGroup param1ViewGroup, int param1Int) {
      int i = param1Int;
      if (ImageViewerPopupView.this.isInfinite)
        i = param1Int % ImageViewerPopupView.this.urls.size(); 
      FrameLayout frameLayout = buildContainer(param1ViewGroup.getContext());
      ProgressBar progressBar = buildProgressBar(param1ViewGroup.getContext());
      XPopupImageLoader xPopupImageLoader = ImageViewerPopupView.this.imageLoader;
      Object object = ImageViewerPopupView.this.urls.get(i);
      ImageViewerPopupView imageViewerPopupView = ImageViewerPopupView.this;
      frameLayout.addView(xPopupImageLoader.loadImage(i, object, imageViewerPopupView, imageViewerPopupView.snapshotView, progressBar), (ViewGroup.LayoutParams)new FrameLayout.LayoutParams(-1, -1));
      frameLayout.addView((View)progressBar);
      param1ViewGroup.addView((View)frameLayout);
      return frameLayout;
    }
    
    public boolean isViewFromObject(View param1View, Object param1Object) {
      boolean bool;
      if (param1Object == param1View) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public void onPageScrollStateChanged(int param1Int) {}
    
    public void onPageScrolled(int param1Int1, float param1Float, int param1Int2) {}
    
    public void onPageSelected(int param1Int) {
      ImageViewerPopupView.this.position = param1Int;
      ImageViewerPopupView.this.showPagerIndicator();
      if (ImageViewerPopupView.this.srcViewUpdateListener != null) {
        OnSrcViewUpdateListener onSrcViewUpdateListener = ImageViewerPopupView.this.srcViewUpdateListener;
        ImageViewerPopupView imageViewerPopupView = ImageViewerPopupView.this;
        onSrcViewUpdateListener.onSrcViewUpdate(imageViewerPopupView, imageViewerPopupView.getRealPosition());
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\core\ImageViewerPopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */