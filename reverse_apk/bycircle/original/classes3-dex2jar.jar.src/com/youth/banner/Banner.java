package com.youth.banner;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RectF;
import android.graphics.Xfermode;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.core.content.ContextCompat;
import androidx.lifecycle.LifecycleObserver;
import androidx.lifecycle.LifecycleOwner;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewpager2.widget.CompositePageTransformer;
import androidx.viewpager2.widget.MarginPageTransformer;
import androidx.viewpager2.widget.ViewPager2;
import com.youth.banner.adapter.BannerAdapter;
import com.youth.banner.config.BannerConfig;
import com.youth.banner.config.IndicatorConfig;
import com.youth.banner.indicator.Indicator;
import com.youth.banner.listener.OnBannerListener;
import com.youth.banner.listener.OnPageChangeListener;
import com.youth.banner.transformer.MZScaleInTransformer;
import com.youth.banner.transformer.ScaleInTransformer;
import com.youth.banner.util.BannerLifecycleObserver;
import com.youth.banner.util.BannerLifecycleObserverAdapter;
import com.youth.banner.util.BannerUtils;
import com.youth.banner.util.ScrollSpeedManger;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.ref.WeakReference;
import java.util.List;

public class Banner<T, BA extends BannerAdapter<T, ? extends RecyclerView.ViewHolder>> extends FrameLayout implements BannerLifecycleObserver {
  public static final int HORIZONTAL = 0;
  
  public static final int INVALID_VALUE = -1;
  
  public static final int VERTICAL = 1;
  
  private int indicatorGravity = 1;
  
  private int indicatorHeight = BannerConfig.INDICATOR_HEIGHT;
  
  private int indicatorMargin;
  
  private int indicatorMarginBottom;
  
  private int indicatorMarginLeft;
  
  private int indicatorMarginRight;
  
  private int indicatorMarginTop;
  
  private int indicatorRadius = BannerConfig.INDICATOR_RADIUS;
  
  private int indicatorSpace;
  
  private boolean isIntercept = true;
  
  private BA mAdapter;
  
  private final RecyclerView.AdapterDataObserver mAdapterDataObserver = new RecyclerView.AdapterDataObserver() {
      final Banner this$0;
      
      public void onChanged() {
        if (Banner.this.getItemCount() <= 1) {
          Banner.this.stop();
        } else {
          Banner.this.start();
        } 
        Banner.this.setIndicatorPageChange();
      }
    };
  
  private float mBannerRadius = 0.0F;
  
  private CompositePageTransformer mCompositePageTransformer;
  
  private Paint mImagePaint;
  
  private Indicator mIndicator;
  
  private boolean mIsAutoLoop = true;
  
  private boolean mIsInfiniteLoop = true;
  
  private boolean mIsViewPager2Drag;
  
  private AutoLoopTask mLoopTask;
  
  private long mLoopTime = 3000L;
  
  private OnPageChangeListener mOnPageChangeListener;
  
  private int mOrientation = 0;
  
  private BannerOnPageChangeCallback mPageChangeCallback;
  
  private boolean mRoundBottomLeft;
  
  private boolean mRoundBottomRight;
  
  private Paint mRoundPaint;
  
  private boolean mRoundTopLeft;
  
  private boolean mRoundTopRight;
  
  private int mScrollTime = 600;
  
  private int mStartPosition = 1;
  
  private float mStartX;
  
  private float mStartY;
  
  private int mTouchSlop;
  
  private ViewPager2 mViewPager2;
  
  private int normalColor = -1996488705;
  
  private int normalWidth = BannerConfig.INDICATOR_NORMAL_WIDTH;
  
  private int selectedColor = -2013265920;
  
  private int selectedWidth = BannerConfig.INDICATOR_SELECTED_WIDTH;
  
  public Banner(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public Banner(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public Banner(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init(paramContext);
    initTypedArray(paramContext, paramAttributeSet);
  }
  
  private void drawBottomLeft(Canvas paramCanvas) {
    int i = getHeight();
    Path path = new Path();
    float f1 = i;
    path.moveTo(0.0F, f1 - this.mBannerRadius);
    path.lineTo(0.0F, f1);
    path.lineTo(this.mBannerRadius, f1);
    float f2 = this.mBannerRadius;
    path.arcTo(new RectF(0.0F, f1 - f2 * 2.0F, f2 * 2.0F, f1), 90.0F, 90.0F);
    path.close();
    paramCanvas.drawPath(path, this.mRoundPaint);
  }
  
  private void drawBottomRight(Canvas paramCanvas) {
    int i = getHeight();
    int j = getWidth();
    Path path = new Path();
    float f2 = j;
    float f3 = this.mBannerRadius;
    float f1 = i;
    path.moveTo(f2 - f3, f1);
    path.lineTo(f2, f1);
    path.lineTo(f2, f1 - this.mBannerRadius);
    f3 = this.mBannerRadius;
    path.arcTo(new RectF(f2 - f3 * 2.0F, f1 - f3 * 2.0F, f2, f1), 0.0F, 90.0F);
    path.close();
    paramCanvas.drawPath(path, this.mRoundPaint);
  }
  
  private void drawTopLeft(Canvas paramCanvas) {
    Path path = new Path();
    path.moveTo(0.0F, this.mBannerRadius);
    path.lineTo(0.0F, 0.0F);
    path.lineTo(this.mBannerRadius, 0.0F);
    float f = this.mBannerRadius;
    path.arcTo(new RectF(0.0F, 0.0F, f * 2.0F, f * 2.0F), -90.0F, -90.0F);
    path.close();
    paramCanvas.drawPath(path, this.mRoundPaint);
  }
  
  private void drawTopRight(Canvas paramCanvas) {
    int i = getWidth();
    Path path = new Path();
    float f1 = i;
    path.moveTo(f1 - this.mBannerRadius, 0.0F);
    path.lineTo(f1, 0.0F);
    path.lineTo(f1, this.mBannerRadius);
    float f2 = this.mBannerRadius;
    path.arcTo(new RectF(f1 - f2 * 2.0F, 0.0F, f1, f2 * 2.0F), 0.0F, -90.0F);
    path.close();
    paramCanvas.drawPath(path, this.mRoundPaint);
  }
  
  private void init(Context paramContext) {
    this.mTouchSlop = ViewConfiguration.get(paramContext).getScaledTouchSlop() / 2;
    this.mCompositePageTransformer = new CompositePageTransformer();
    this.mPageChangeCallback = new BannerOnPageChangeCallback();
    this.mLoopTask = new AutoLoopTask(this);
    ViewPager2 viewPager2 = new ViewPager2(paramContext);
    this.mViewPager2 = viewPager2;
    viewPager2.setLayoutParams((ViewGroup.LayoutParams)new FrameLayout.LayoutParams(-1, -1));
    this.mViewPager2.setOffscreenPageLimit(2);
    this.mViewPager2.registerOnPageChangeCallback(this.mPageChangeCallback);
    this.mViewPager2.setPageTransformer((ViewPager2.PageTransformer)this.mCompositePageTransformer);
    ScrollSpeedManger.reflectLayoutManager(this);
    addView((View)this.mViewPager2);
    Paint paint = new Paint();
    this.mRoundPaint = paint;
    paint.setColor(-1);
    this.mRoundPaint.setAntiAlias(true);
    this.mRoundPaint.setStyle(Paint.Style.FILL);
    this.mRoundPaint.setXfermode((Xfermode)new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
    paint = new Paint();
    this.mImagePaint = paint;
    paint.setXfermode(null);
  }
  
  private void initIndicator() {
    if (getIndicator() != null && getAdapter() != null) {
      if (getIndicator().getIndicatorConfig().isAttachToBanner()) {
        removeIndicator();
        addView(getIndicator().getIndicatorView());
      } 
      initIndicatorAttr();
      setIndicatorPageChange();
    } 
  }
  
  private void initIndicatorAttr() {
    if (this.indicatorMargin != 0) {
      setIndicatorMargins(new IndicatorConfig.Margins(this.indicatorMargin));
    } else if (this.indicatorMarginLeft != 0 || this.indicatorMarginTop != 0 || this.indicatorMarginRight != 0 || this.indicatorMarginBottom != 0) {
      setIndicatorMargins(new IndicatorConfig.Margins(this.indicatorMarginLeft, this.indicatorMarginTop, this.indicatorMarginRight, this.indicatorMarginBottom));
    } 
    int i = this.indicatorSpace;
    if (i > 0)
      setIndicatorSpace(i); 
    i = this.indicatorGravity;
    if (i != 1)
      setIndicatorGravity(i); 
    i = this.normalWidth;
    if (i > 0)
      setIndicatorNormalWidth(i); 
    i = this.selectedWidth;
    if (i > 0)
      setIndicatorSelectedWidth(i); 
    i = this.indicatorHeight;
    if (i > 0)
      setIndicatorHeight(i); 
    i = this.indicatorRadius;
    if (i > 0)
      setIndicatorRadius(i); 
    setIndicatorNormalColor(this.normalColor);
    setIndicatorSelectedColor(this.selectedColor);
  }
  
  private void initTypedArray(Context paramContext, AttributeSet paramAttributeSet) {
    if (paramAttributeSet != null) {
      TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.Banner);
      this.mBannerRadius = typedArray.getDimensionPixelSize(R.styleable.Banner_banner_radius, 0);
      this.mLoopTime = typedArray.getInt(R.styleable.Banner_banner_loop_time, 3000);
      this.mIsAutoLoop = typedArray.getBoolean(R.styleable.Banner_banner_auto_loop, true);
      this.mIsInfiniteLoop = typedArray.getBoolean(R.styleable.Banner_banner_infinite_loop, true);
      this.normalWidth = typedArray.getDimensionPixelSize(R.styleable.Banner_banner_indicator_normal_width, BannerConfig.INDICATOR_NORMAL_WIDTH);
      this.selectedWidth = typedArray.getDimensionPixelSize(R.styleable.Banner_banner_indicator_selected_width, BannerConfig.INDICATOR_SELECTED_WIDTH);
      this.normalColor = typedArray.getColor(R.styleable.Banner_banner_indicator_normal_color, -1996488705);
      this.selectedColor = typedArray.getColor(R.styleable.Banner_banner_indicator_selected_color, -2013265920);
      this.indicatorGravity = typedArray.getInt(R.styleable.Banner_banner_indicator_gravity, 1);
      this.indicatorSpace = typedArray.getDimensionPixelSize(R.styleable.Banner_banner_indicator_space, 0);
      this.indicatorMargin = typedArray.getDimensionPixelSize(R.styleable.Banner_banner_indicator_margin, 0);
      this.indicatorMarginLeft = typedArray.getDimensionPixelSize(R.styleable.Banner_banner_indicator_marginLeft, 0);
      this.indicatorMarginTop = typedArray.getDimensionPixelSize(R.styleable.Banner_banner_indicator_marginTop, 0);
      this.indicatorMarginRight = typedArray.getDimensionPixelSize(R.styleable.Banner_banner_indicator_marginRight, 0);
      this.indicatorMarginBottom = typedArray.getDimensionPixelSize(R.styleable.Banner_banner_indicator_marginBottom, 0);
      this.indicatorHeight = typedArray.getDimensionPixelSize(R.styleable.Banner_banner_indicator_height, BannerConfig.INDICATOR_HEIGHT);
      this.indicatorRadius = typedArray.getDimensionPixelSize(R.styleable.Banner_banner_indicator_radius, BannerConfig.INDICATOR_RADIUS);
      this.mOrientation = typedArray.getInt(R.styleable.Banner_banner_orientation, 0);
      this.mRoundTopLeft = typedArray.getBoolean(R.styleable.Banner_banner_round_top_left, false);
      this.mRoundTopRight = typedArray.getBoolean(R.styleable.Banner_banner_round_top_right, false);
      this.mRoundBottomLeft = typedArray.getBoolean(R.styleable.Banner_banner_round_bottom_left, false);
      this.mRoundBottomRight = typedArray.getBoolean(R.styleable.Banner_banner_round_bottom_right, false);
      typedArray.recycle();
    } 
    setOrientation(this.mOrientation);
    setInfiniteLoop();
  }
  
  private void setInfiniteLoop() {
    boolean bool = isInfiniteLoop();
    int i = 0;
    if (!bool)
      isAutoLoop(false); 
    if (isInfiniteLoop())
      i = this.mStartPosition; 
    setStartPosition(i);
  }
  
  private void setRecyclerViewPadding(int paramInt) {
    setRecyclerViewPadding(paramInt, paramInt);
  }
  
  private void setRecyclerViewPadding(int paramInt1, int paramInt2) {
    RecyclerView recyclerView = (RecyclerView)getViewPager2().getChildAt(0);
    if (getViewPager2().getOrientation() == 1) {
      recyclerView.setPadding(this.mViewPager2.getPaddingLeft(), paramInt1, this.mViewPager2.getPaddingRight(), paramInt2);
    } else {
      recyclerView.setPadding(paramInt1, this.mViewPager2.getPaddingTop(), paramInt2, this.mViewPager2.getPaddingBottom());
    } 
    recyclerView.setClipToPadding(false);
  }
  
  public Banner addBannerLifecycleObserver(LifecycleOwner paramLifecycleOwner) {
    if (paramLifecycleOwner != null)
      paramLifecycleOwner.getLifecycle().addObserver((LifecycleObserver)new BannerLifecycleObserverAdapter(paramLifecycleOwner, this)); 
    return this;
  }
  
  public Banner addItemDecoration(RecyclerView.ItemDecoration paramItemDecoration) {
    getViewPager2().addItemDecoration(paramItemDecoration);
    return this;
  }
  
  public Banner addItemDecoration(RecyclerView.ItemDecoration paramItemDecoration, int paramInt) {
    getViewPager2().addItemDecoration(paramItemDecoration, paramInt);
    return this;
  }
  
  public Banner addOnPageChangeListener(OnPageChangeListener paramOnPageChangeListener) {
    this.mOnPageChangeListener = paramOnPageChangeListener;
    return this;
  }
  
  public Banner addPageTransformer(ViewPager2.PageTransformer paramPageTransformer) {
    this.mCompositePageTransformer.addTransformer(paramPageTransformer);
    return this;
  }
  
  public void destroy() {
    if (getViewPager2() != null && this.mPageChangeCallback != null) {
      getViewPager2().unregisterOnPageChangeCallback(this.mPageChangeCallback);
      this.mPageChangeCallback = null;
    } 
    stop();
  }
  
  protected void dispatchDraw(Canvas paramCanvas) {
    if (this.mBannerRadius > 0.0F) {
      paramCanvas.saveLayer(new RectF(0.0F, 0.0F, paramCanvas.getWidth(), paramCanvas.getHeight()), this.mImagePaint, 31);
      super.dispatchDraw(paramCanvas);
      if (!this.mRoundTopRight && !this.mRoundTopLeft && !this.mRoundBottomRight && !this.mRoundBottomLeft) {
        drawTopLeft(paramCanvas);
        drawTopRight(paramCanvas);
        drawBottomLeft(paramCanvas);
        drawBottomRight(paramCanvas);
        paramCanvas.restore();
        return;
      } 
      if (this.mRoundTopLeft)
        drawTopLeft(paramCanvas); 
      if (this.mRoundTopRight)
        drawTopRight(paramCanvas); 
      if (this.mRoundBottomLeft)
        drawBottomLeft(paramCanvas); 
      if (this.mRoundBottomRight)
        drawBottomRight(paramCanvas); 
      paramCanvas.restore();
    } else {
      super.dispatchDraw(paramCanvas);
    } 
  }
  
  public boolean dispatchTouchEvent(MotionEvent paramMotionEvent) {
    if (!getViewPager2().isUserInputEnabled())
      return super.dispatchTouchEvent(paramMotionEvent); 
    int i = paramMotionEvent.getActionMasked();
    if (i == 1 || i == 3 || i == 4) {
      start();
      return super.dispatchTouchEvent(paramMotionEvent);
    } 
    if (i == 0)
      stop(); 
    return super.dispatchTouchEvent(paramMotionEvent);
  }
  
  public BannerAdapter getAdapter() {
    return (BannerAdapter)this.mAdapter;
  }
  
  public int getCurrentItem() {
    return getViewPager2().getCurrentItem();
  }
  
  public Indicator getIndicator() {
    return this.mIndicator;
  }
  
  public IndicatorConfig getIndicatorConfig() {
    return (getIndicator() != null) ? getIndicator().getIndicatorConfig() : null;
  }
  
  public int getItemCount() {
    return (getAdapter() != null) ? getAdapter().getItemCount() : 0;
  }
  
  public int getRealCount() {
    return (getAdapter() != null) ? getAdapter().getRealCount() : 0;
  }
  
  public int getScrollTime() {
    return this.mScrollTime;
  }
  
  public int getStartPosition() {
    return this.mStartPosition;
  }
  
  public ViewPager2 getViewPager2() {
    return this.mViewPager2;
  }
  
  public Banner isAutoLoop(boolean paramBoolean) {
    this.mIsAutoLoop = paramBoolean;
    return this;
  }
  
  public boolean isInfiniteLoop() {
    return this.mIsInfiniteLoop;
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    start();
  }
  
  public void onDestroy(LifecycleOwner paramLifecycleOwner) {
    destroy();
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
    stop();
  }
  
  public boolean onInterceptTouchEvent(MotionEvent paramMotionEvent) {
    if (!getViewPager2().isUserInputEnabled() || !this.isIntercept)
      return super.onInterceptTouchEvent(paramMotionEvent); 
    int i = paramMotionEvent.getAction();
    boolean bool1 = true;
    boolean bool2 = true;
    if (i != 0) {
      if (i != 1)
        if (i != 2) {
          if (i != 3)
            return super.onInterceptTouchEvent(paramMotionEvent); 
        } else {
          float f1 = paramMotionEvent.getX();
          float f2 = paramMotionEvent.getY();
          f1 = Math.abs(f1 - this.mStartX);
          f2 = Math.abs(f2 - this.mStartY);
          if (getViewPager2().getOrientation() == 0) {
            if (f1 > this.mTouchSlop && f1 > f2) {
              bool1 = bool2;
            } else {
              bool1 = false;
            } 
            this.mIsViewPager2Drag = bool1;
          } else {
            if (f2 <= this.mTouchSlop || f2 <= f1)
              bool1 = false; 
            this.mIsViewPager2Drag = bool1;
          } 
          getParent().requestDisallowInterceptTouchEvent(this.mIsViewPager2Drag);
          return super.onInterceptTouchEvent(paramMotionEvent);
        }  
      getParent().requestDisallowInterceptTouchEvent(false);
    } else {
      this.mStartX = paramMotionEvent.getX();
      this.mStartY = paramMotionEvent.getY();
      getParent().requestDisallowInterceptTouchEvent(true);
    } 
    return super.onInterceptTouchEvent(paramMotionEvent);
  }
  
  public void onStart(LifecycleOwner paramLifecycleOwner) {
    start();
  }
  
  public void onStop(LifecycleOwner paramLifecycleOwner) {
    stop();
  }
  
  public Banner removeIndicator() {
    if (getIndicator() != null)
      removeView(getIndicator().getIndicatorView()); 
    return this;
  }
  
  public Banner removeTransformer(ViewPager2.PageTransformer paramPageTransformer) {
    this.mCompositePageTransformer.removeTransformer(paramPageTransformer);
    return this;
  }
  
  public Banner setAdapter(BA paramBA) {
    if (paramBA != null) {
      this.mAdapter = paramBA;
      if (!isInfiniteLoop())
        getAdapter().setIncreaseCount(0); 
      getAdapter().registerAdapterDataObserver(this.mAdapterDataObserver);
      this.mViewPager2.setAdapter((RecyclerView.Adapter)paramBA);
      setCurrentItem(this.mStartPosition, false);
      initIndicator();
      return this;
    } 
    throw new NullPointerException(getContext().getString(R.string.banner_adapter_null_error));
  }
  
  public Banner setAdapter(BA paramBA, boolean paramBoolean) {
    this.mIsInfiniteLoop = paramBoolean;
    setInfiniteLoop();
    setAdapter(paramBA);
    return this;
  }
  
  public Banner setBannerGalleryEffect(int paramInt1, int paramInt2) {
    return setBannerGalleryEffect(paramInt1, paramInt2, 0.85F);
  }
  
  public Banner setBannerGalleryEffect(int paramInt1, int paramInt2, float paramFloat) {
    return setBannerGalleryEffect(paramInt1, paramInt1, paramInt2, paramFloat);
  }
  
  public Banner setBannerGalleryEffect(int paramInt1, int paramInt2, int paramInt3) {
    return setBannerGalleryEffect(paramInt1, paramInt2, paramInt3, 0.85F);
  }
  
  public Banner setBannerGalleryEffect(int paramInt1, int paramInt2, int paramInt3, float paramFloat) {
    if (paramInt3 > 0)
      addPageTransformer((ViewPager2.PageTransformer)new MarginPageTransformer(BannerUtils.dp2px(paramInt3))); 
    if (paramFloat < 1.0F && paramFloat > 0.0F)
      addPageTransformer((ViewPager2.PageTransformer)new ScaleInTransformer(paramFloat)); 
    int i = 0;
    if (paramInt1 > 0) {
      paramInt1 = BannerUtils.dp2px((paramInt1 + paramInt3));
    } else {
      paramInt1 = 0;
    } 
    if (paramInt2 > 0)
      i = BannerUtils.dp2px((paramInt2 + paramInt3)); 
    setRecyclerViewPadding(paramInt1, i);
    return this;
  }
  
  public Banner setBannerGalleryMZ(int paramInt) {
    return setBannerGalleryMZ(paramInt, 0.88F);
  }
  
  public Banner setBannerGalleryMZ(int paramInt, float paramFloat) {
    if (paramFloat < 1.0F && paramFloat > 0.0F)
      addPageTransformer((ViewPager2.PageTransformer)new MZScaleInTransformer(paramFloat)); 
    setRecyclerViewPadding(BannerUtils.dp2px(paramInt));
    return this;
  }
  
  public Banner setBannerRound(float paramFloat) {
    this.mBannerRadius = paramFloat;
    return this;
  }
  
  public Banner setBannerRound2(float paramFloat) {
    BannerUtils.setBannerRound((View)this, paramFloat);
    return this;
  }
  
  public Banner setCurrentItem(int paramInt) {
    return setCurrentItem(paramInt, true);
  }
  
  public Banner setCurrentItem(int paramInt, boolean paramBoolean) {
    getViewPager2().setCurrentItem(paramInt, paramBoolean);
    return this;
  }
  
  public Banner setDatas(List<T> paramList) {
    if (getAdapter() != null) {
      getAdapter().setDatas(paramList);
      setCurrentItem(this.mStartPosition, false);
      setIndicatorPageChange();
      start();
    } 
    return this;
  }
  
  public Banner setIndicator(Indicator paramIndicator) {
    return setIndicator(paramIndicator, true);
  }
  
  public Banner setIndicator(Indicator paramIndicator, boolean paramBoolean) {
    removeIndicator();
    paramIndicator.getIndicatorConfig().setAttachToBanner(paramBoolean);
    this.mIndicator = paramIndicator;
    initIndicator();
    return this;
  }
  
  public Banner setIndicatorGravity(int paramInt) {
    if (getIndicatorConfig() != null && getIndicatorConfig().isAttachToBanner()) {
      getIndicatorConfig().setGravity(paramInt);
      getIndicator().getIndicatorView().postInvalidate();
    } 
    return this;
  }
  
  public Banner setIndicatorHeight(int paramInt) {
    if (getIndicatorConfig() != null)
      getIndicatorConfig().setHeight(paramInt); 
    return this;
  }
  
  public Banner setIndicatorMargins(IndicatorConfig.Margins paramMargins) {
    if (getIndicatorConfig() != null && getIndicatorConfig().isAttachToBanner()) {
      getIndicatorConfig().setMargins(paramMargins);
      getIndicator().getIndicatorView().requestLayout();
    } 
    return this;
  }
  
  public Banner setIndicatorNormalColor(int paramInt) {
    if (getIndicatorConfig() != null)
      getIndicatorConfig().setNormalColor(paramInt); 
    return this;
  }
  
  public Banner setIndicatorNormalColorRes(int paramInt) {
    setIndicatorNormalColor(ContextCompat.getColor(getContext(), paramInt));
    return this;
  }
  
  public Banner setIndicatorNormalWidth(int paramInt) {
    if (getIndicatorConfig() != null)
      getIndicatorConfig().setNormalWidth(paramInt); 
    return this;
  }
  
  public Banner setIndicatorPageChange() {
    if (getIndicator() != null) {
      int i = BannerUtils.getRealPosition(isInfiniteLoop(), getCurrentItem(), getRealCount());
      getIndicator().onPageChanged(getRealCount(), i);
    } 
    return this;
  }
  
  public Banner setIndicatorRadius(int paramInt) {
    if (getIndicatorConfig() != null)
      getIndicatorConfig().setRadius(paramInt); 
    return this;
  }
  
  public Banner setIndicatorSelectedColor(int paramInt) {
    if (getIndicatorConfig() != null)
      getIndicatorConfig().setSelectedColor(paramInt); 
    return this;
  }
  
  public Banner setIndicatorSelectedColorRes(int paramInt) {
    setIndicatorSelectedColor(ContextCompat.getColor(getContext(), paramInt));
    return this;
  }
  
  public Banner setIndicatorSelectedWidth(int paramInt) {
    if (getIndicatorConfig() != null)
      getIndicatorConfig().setSelectedWidth(paramInt); 
    return this;
  }
  
  public Banner setIndicatorSpace(int paramInt) {
    if (getIndicatorConfig() != null)
      getIndicatorConfig().setIndicatorSpace(paramInt); 
    return this;
  }
  
  public Banner setIndicatorWidth(int paramInt1, int paramInt2) {
    if (getIndicatorConfig() != null) {
      getIndicatorConfig().setNormalWidth(paramInt1);
      getIndicatorConfig().setSelectedWidth(paramInt2);
    } 
    return this;
  }
  
  public Banner setIntercept(boolean paramBoolean) {
    this.isIntercept = paramBoolean;
    return this;
  }
  
  public Banner setLoopTime(long paramLong) {
    this.mLoopTime = paramLong;
    return this;
  }
  
  public Banner setOnBannerListener(OnBannerListener<T> paramOnBannerListener) {
    if (getAdapter() != null)
      getAdapter().setOnBannerListener(paramOnBannerListener); 
    return this;
  }
  
  public Banner setOrientation(int paramInt) {
    getViewPager2().setOrientation(paramInt);
    return this;
  }
  
  public Banner setPageTransformer(ViewPager2.PageTransformer paramPageTransformer) {
    getViewPager2().setPageTransformer(paramPageTransformer);
    return this;
  }
  
  public Banner setScrollTime(int paramInt) {
    this.mScrollTime = paramInt;
    return this;
  }
  
  public Banner setStartPosition(int paramInt) {
    this.mStartPosition = paramInt;
    return this;
  }
  
  public Banner setTouchSlop(int paramInt) {
    this.mTouchSlop = paramInt;
    return this;
  }
  
  public Banner setUserInputEnabled(boolean paramBoolean) {
    getViewPager2().setUserInputEnabled(paramBoolean);
    return this;
  }
  
  public Banner start() {
    if (this.mIsAutoLoop) {
      stop();
      postDelayed(this.mLoopTask, this.mLoopTime);
    } 
    return this;
  }
  
  public Banner stop() {
    if (this.mIsAutoLoop)
      removeCallbacks(this.mLoopTask); 
    return this;
  }
  
  static class AutoLoopTask implements Runnable {
    private final WeakReference<Banner> reference;
    
    AutoLoopTask(Banner param1Banner) {
      this.reference = new WeakReference<>(param1Banner);
    }
    
    public void run() {
      Banner banner = this.reference.get();
      if (banner != null && banner.mIsAutoLoop) {
        int i = banner.getItemCount();
        if (i == 0)
          return; 
        banner.setCurrentItem((banner.getCurrentItem() + 1) % i);
        banner.postDelayed(banner.mLoopTask, banner.mLoopTime);
      } 
    }
  }
  
  class BannerOnPageChangeCallback extends ViewPager2.OnPageChangeCallback {
    private boolean isScrolled;
    
    private int mTempPosition = -1;
    
    final Banner this$0;
    
    public void onPageScrollStateChanged(int param1Int) {
      if (param1Int == 1 || param1Int == 2) {
        this.isScrolled = true;
      } else if (param1Int == 0) {
        this.isScrolled = false;
        if (this.mTempPosition != -1 && Banner.this.mIsInfiniteLoop) {
          int i = this.mTempPosition;
          if (i == 0) {
            Banner banner = Banner.this;
            banner.setCurrentItem(banner.getRealCount(), false);
          } else if (i == Banner.this.getItemCount() - 1) {
            Banner.this.setCurrentItem(1, false);
          } 
        } 
      } 
      if (Banner.this.mOnPageChangeListener != null)
        Banner.this.mOnPageChangeListener.onPageScrollStateChanged(param1Int); 
      if (Banner.this.getIndicator() != null)
        Banner.this.getIndicator().onPageScrollStateChanged(param1Int); 
    }
    
    public void onPageScrolled(int param1Int1, float param1Float, int param1Int2) {
      param1Int1 = BannerUtils.getRealPosition(Banner.this.isInfiniteLoop(), param1Int1, Banner.this.getRealCount());
      if (Banner.this.mOnPageChangeListener != null && param1Int1 == Banner.this.getCurrentItem() - 1)
        Banner.this.mOnPageChangeListener.onPageScrolled(param1Int1, param1Float, param1Int2); 
      if (Banner.this.getIndicator() != null && param1Int1 == Banner.this.getCurrentItem() - 1)
        Banner.this.getIndicator().onPageScrolled(param1Int1, param1Float, param1Int2); 
    }
    
    public void onPageSelected(int param1Int) {
      if (this.isScrolled) {
        this.mTempPosition = param1Int;
        param1Int = BannerUtils.getRealPosition(Banner.this.isInfiniteLoop(), param1Int, Banner.this.getRealCount());
        if (Banner.this.mOnPageChangeListener != null)
          Banner.this.mOnPageChangeListener.onPageSelected(param1Int); 
        if (Banner.this.getIndicator() != null)
          Banner.this.getIndicator().onPageSelected(param1Int); 
      } 
    }
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface Orientation {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\Banner.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */