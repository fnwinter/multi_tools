package com.scwang.smart.refresh.classics;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import com.scwang.smart.drawable.PaintDrawable;
import com.scwang.smart.refresh.footer.classics.R;
import com.scwang.smart.refresh.layout.api.RefreshComponent;
import com.scwang.smart.refresh.layout.api.RefreshKernel;
import com.scwang.smart.refresh.layout.api.RefreshLayout;
import com.scwang.smart.refresh.layout.constant.SpinnerStyle;
import com.scwang.smart.refresh.layout.simple.SimpleComponent;
import com.scwang.smart.refresh.layout.util.SmartUtil;

public abstract class ClassicsAbstract<T extends ClassicsAbstract<?>> extends SimpleComponent implements RefreshComponent {
  public static final int ID_IMAGE_ARROW;
  
  public static final int ID_IMAGE_PROGRESS;
  
  public static final int ID_TEXT_TITLE = R.id.srl_classics_title;
  
  protected PaintDrawable mArrowDrawable;
  
  protected ImageView mArrowView;
  
  protected int mBackgroundColor;
  
  protected int mFinishDuration = 500;
  
  protected int mMinHeightOfContent = 0;
  
  protected int mPaddingBottom = 20;
  
  protected int mPaddingTop = 20;
  
  protected PaintDrawable mProgressDrawable;
  
  protected ImageView mProgressView;
  
  protected RefreshKernel mRefreshKernel;
  
  protected boolean mSetAccentColor;
  
  protected boolean mSetPrimaryColor;
  
  protected TextView mTitleText;
  
  static {
    ID_IMAGE_ARROW = R.id.srl_classics_arrow;
    ID_IMAGE_PROGRESS = R.id.srl_classics_progress;
  }
  
  public ClassicsAbstract(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
    ImageView imageView2 = this.mArrowView;
    ImageView imageView1 = this.mProgressView;
    imageView2.animate().cancel();
    imageView1.animate().cancel();
    Drawable drawable = this.mProgressView.getDrawable();
    if (drawable instanceof Animatable) {
      Animatable animatable = (Animatable)drawable;
      if (animatable.isRunning())
        animatable.stop(); 
    } 
  }
  
  public int onFinish(RefreshLayout paramRefreshLayout, boolean paramBoolean) {
    ImageView imageView = this.mProgressView;
    Drawable drawable = imageView.getDrawable();
    if (drawable instanceof Animatable) {
      Animatable animatable = (Animatable)drawable;
      if (animatable.isRunning())
        animatable.stop(); 
    } else {
      imageView.animate().rotation(0.0F).setDuration(0L);
    } 
    imageView.setVisibility(8);
    return this.mFinishDuration;
  }
  
  public void onInitialized(RefreshKernel paramRefreshKernel, int paramInt1, int paramInt2) {
    this.mRefreshKernel = paramRefreshKernel;
    paramRefreshKernel.requestDrawBackgroundFor(this, this.mBackgroundColor);
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    int i = this.mMinHeightOfContent;
    boolean bool = false;
    if (i == 0) {
      this.mPaddingTop = getPaddingTop();
      i = getPaddingBottom();
      this.mPaddingBottom = i;
      if (this.mPaddingTop == 0 || i == 0) {
        int k = getPaddingLeft();
        int m = getPaddingRight();
        int j = this.mPaddingTop;
        i = j;
        if (j == 0)
          i = SmartUtil.dp2px(20.0F); 
        this.mPaddingTop = i;
        j = this.mPaddingBottom;
        i = j;
        if (j == 0)
          i = SmartUtil.dp2px(20.0F); 
        this.mPaddingBottom = i;
        setPadding(k, this.mPaddingTop, m, i);
      } 
      setClipToPadding(false);
    } 
    if (View.MeasureSpec.getMode(paramInt2) == 1073741824) {
      int j = View.MeasureSpec.getSize(paramInt2);
      i = this.mMinHeightOfContent;
      if (j < i) {
        i = (j - i) / 2;
        setPadding(getPaddingLeft(), i, getPaddingRight(), i);
      } else {
        setPadding(getPaddingLeft(), 0, getPaddingRight(), 0);
      } 
    } else {
      setPadding(getPaddingLeft(), this.mPaddingTop, getPaddingRight(), this.mPaddingBottom);
    } 
    super.onMeasure(paramInt1, paramInt2);
    if (this.mMinHeightOfContent == 0)
      for (paramInt1 = bool; paramInt1 < getChildCount(); paramInt1++) {
        paramInt2 = getChildAt(paramInt1).getMeasuredHeight();
        if (this.mMinHeightOfContent < paramInt2)
          this.mMinHeightOfContent = paramInt2; 
      }  
  }
  
  public void onReleased(RefreshLayout paramRefreshLayout, int paramInt1, int paramInt2) {
    onStartAnimator(paramRefreshLayout, paramInt1, paramInt2);
  }
  
  public void onStartAnimator(RefreshLayout paramRefreshLayout, int paramInt1, int paramInt2) {
    ImageView imageView = this.mProgressView;
    if (imageView.getVisibility() != 0) {
      imageView.setVisibility(0);
      Drawable drawable = this.mProgressView.getDrawable();
      if (drawable instanceof Animatable) {
        ((Animatable)drawable).start();
      } else {
        imageView.animate().rotation(36000.0F).setDuration(100000L);
      } 
    } 
  }
  
  protected T self() {
    return (T)this;
  }
  
  public T setAccentColor(int paramInt) {
    this.mSetAccentColor = true;
    this.mTitleText.setTextColor(paramInt);
    PaintDrawable paintDrawable = this.mArrowDrawable;
    if (paintDrawable != null) {
      paintDrawable.setColor(paramInt);
      this.mArrowView.invalidateDrawable((Drawable)this.mArrowDrawable);
    } 
    paintDrawable = this.mProgressDrawable;
    if (paintDrawable != null) {
      paintDrawable.setColor(paramInt);
      this.mProgressView.invalidateDrawable((Drawable)this.mProgressDrawable);
    } 
    return self();
  }
  
  public T setAccentColorId(int paramInt) {
    setAccentColor(ContextCompat.getColor(getContext(), paramInt));
    return self();
  }
  
  public T setArrowBitmap(Bitmap paramBitmap) {
    this.mArrowDrawable = null;
    this.mArrowView.setImageBitmap(paramBitmap);
    return self();
  }
  
  public T setArrowDrawable(Drawable paramDrawable) {
    this.mArrowDrawable = null;
    this.mArrowView.setImageDrawable(paramDrawable);
    return self();
  }
  
  public T setArrowResource(int paramInt) {
    this.mArrowDrawable = null;
    this.mArrowView.setImageResource(paramInt);
    return self();
  }
  
  public T setDrawableArrowSize(float paramFloat) {
    ImageView imageView = this.mArrowView;
    ViewGroup.LayoutParams layoutParams = imageView.getLayoutParams();
    int i = SmartUtil.dp2px(paramFloat);
    layoutParams.width = i;
    layoutParams.height = i;
    imageView.setLayoutParams(layoutParams);
    return self();
  }
  
  public T setDrawableArrowSizePx(int paramInt) {
    ViewGroup.LayoutParams layoutParams = this.mArrowView.getLayoutParams();
    layoutParams.width = paramInt;
    layoutParams.height = paramInt;
    this.mArrowView.setLayoutParams(layoutParams);
    return self();
  }
  
  public T setDrawableMarginRight(float paramFloat) {
    ImageView imageView1 = this.mArrowView;
    ImageView imageView2 = this.mProgressView;
    ViewGroup.MarginLayoutParams marginLayoutParams2 = (ViewGroup.MarginLayoutParams)imageView1.getLayoutParams();
    ViewGroup.MarginLayoutParams marginLayoutParams1 = (ViewGroup.MarginLayoutParams)imageView2.getLayoutParams();
    int i = SmartUtil.dp2px(paramFloat);
    marginLayoutParams1.rightMargin = i;
    marginLayoutParams2.rightMargin = i;
    imageView1.setLayoutParams((ViewGroup.LayoutParams)marginLayoutParams2);
    imageView2.setLayoutParams((ViewGroup.LayoutParams)marginLayoutParams1);
    return self();
  }
  
  public T setDrawableMarginRightPx(int paramInt) {
    ViewGroup.MarginLayoutParams marginLayoutParams1 = (ViewGroup.MarginLayoutParams)this.mArrowView.getLayoutParams();
    ViewGroup.MarginLayoutParams marginLayoutParams2 = (ViewGroup.MarginLayoutParams)this.mProgressView.getLayoutParams();
    marginLayoutParams2.rightMargin = paramInt;
    marginLayoutParams1.rightMargin = paramInt;
    this.mArrowView.setLayoutParams((ViewGroup.LayoutParams)marginLayoutParams1);
    this.mProgressView.setLayoutParams((ViewGroup.LayoutParams)marginLayoutParams2);
    return self();
  }
  
  public T setDrawableProgressSize(float paramFloat) {
    ImageView imageView = this.mProgressView;
    ViewGroup.LayoutParams layoutParams = imageView.getLayoutParams();
    int i = SmartUtil.dp2px(paramFloat);
    layoutParams.width = i;
    layoutParams.height = i;
    imageView.setLayoutParams(layoutParams);
    return self();
  }
  
  public T setDrawableProgressSizePx(int paramInt) {
    ViewGroup.LayoutParams layoutParams = this.mProgressView.getLayoutParams();
    layoutParams.width = paramInt;
    layoutParams.height = paramInt;
    this.mProgressView.setLayoutParams(layoutParams);
    return self();
  }
  
  public T setDrawableSize(float paramFloat) {
    ImageView imageView1 = this.mArrowView;
    ImageView imageView2 = this.mProgressView;
    ViewGroup.LayoutParams layoutParams2 = imageView1.getLayoutParams();
    ViewGroup.LayoutParams layoutParams1 = imageView2.getLayoutParams();
    int i = SmartUtil.dp2px(paramFloat);
    layoutParams1.width = i;
    layoutParams2.width = i;
    i = SmartUtil.dp2px(paramFloat);
    layoutParams1.height = i;
    layoutParams2.height = i;
    imageView1.setLayoutParams(layoutParams2);
    imageView2.setLayoutParams(layoutParams1);
    return self();
  }
  
  public T setDrawableSizePx(int paramInt) {
    ViewGroup.LayoutParams layoutParams1 = this.mArrowView.getLayoutParams();
    ViewGroup.LayoutParams layoutParams2 = this.mProgressView.getLayoutParams();
    layoutParams2.width = paramInt;
    layoutParams1.width = paramInt;
    layoutParams2.height = paramInt;
    layoutParams1.height = paramInt;
    this.mArrowView.setLayoutParams(layoutParams1);
    this.mProgressView.setLayoutParams(layoutParams2);
    return self();
  }
  
  public T setFinishDuration(int paramInt) {
    this.mFinishDuration = paramInt;
    return self();
  }
  
  public T setPrimaryColor(int paramInt) {
    this.mSetPrimaryColor = true;
    this.mBackgroundColor = paramInt;
    RefreshKernel refreshKernel = this.mRefreshKernel;
    if (refreshKernel != null)
      refreshKernel.requestDrawBackgroundFor(this, paramInt); 
    return self();
  }
  
  public T setPrimaryColorId(int paramInt) {
    setPrimaryColor(ContextCompat.getColor(getContext(), paramInt));
    return self();
  }
  
  public void setPrimaryColors(int... paramVarArgs) {
    if (paramVarArgs.length > 0) {
      if (!(getBackground() instanceof android.graphics.drawable.BitmapDrawable) && !this.mSetPrimaryColor) {
        setPrimaryColor(paramVarArgs[0]);
        this.mSetPrimaryColor = false;
      } 
      if (!this.mSetAccentColor) {
        if (paramVarArgs.length > 1)
          setAccentColor(paramVarArgs[1]); 
        this.mSetAccentColor = false;
      } 
    } 
  }
  
  public T setProgressBitmap(Bitmap paramBitmap) {
    this.mProgressDrawable = null;
    this.mProgressView.setImageBitmap(paramBitmap);
    return self();
  }
  
  public T setProgressDrawable(Drawable paramDrawable) {
    this.mProgressDrawable = null;
    this.mProgressView.setImageDrawable(paramDrawable);
    return self();
  }
  
  public T setProgressResource(int paramInt) {
    this.mProgressDrawable = null;
    this.mProgressView.setImageResource(paramInt);
    return self();
  }
  
  public T setSpinnerStyle(SpinnerStyle paramSpinnerStyle) {
    this.mSpinnerStyle = paramSpinnerStyle;
    return self();
  }
  
  public T setTextSizeTitle(float paramFloat) {
    this.mTitleText.setTextSize(paramFloat);
    RefreshKernel refreshKernel = this.mRefreshKernel;
    if (refreshKernel != null)
      refreshKernel.requestRemeasureHeightFor(this); 
    return self();
  }
  
  public T setTextSizeTitle(int paramInt, float paramFloat) {
    this.mTitleText.setTextSize(paramInt, paramFloat);
    RefreshKernel refreshKernel = this.mRefreshKernel;
    if (refreshKernel != null)
      refreshKernel.requestRemeasureHeightFor(this); 
    return self();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\classics\ClassicsAbstract.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */