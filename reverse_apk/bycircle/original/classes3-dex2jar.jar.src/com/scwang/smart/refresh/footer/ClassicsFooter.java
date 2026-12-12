package com.scwang.smart.refresh.footer;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.scwang.smart.drawable.PaintDrawable;
import com.scwang.smart.drawable.ProgressDrawable;
import com.scwang.smart.refresh.classics.ArrowDrawable;
import com.scwang.smart.refresh.classics.ClassicsAbstract;
import com.scwang.smart.refresh.footer.classics.R;
import com.scwang.smart.refresh.layout.api.RefreshFooter;
import com.scwang.smart.refresh.layout.api.RefreshLayout;
import com.scwang.smart.refresh.layout.constant.RefreshState;
import com.scwang.smart.refresh.layout.constant.SpinnerStyle;
import com.scwang.smart.refresh.layout.util.SmartUtil;

public class ClassicsFooter extends ClassicsAbstract<ClassicsFooter> implements RefreshFooter {
  public static String REFRESH_FOOTER_FAILED;
  
  public static String REFRESH_FOOTER_FINISH;
  
  public static String REFRESH_FOOTER_LOADING;
  
  public static String REFRESH_FOOTER_NOTHING;
  
  public static String REFRESH_FOOTER_PULLING;
  
  public static String REFRESH_FOOTER_REFRESHING;
  
  public static String REFRESH_FOOTER_RELEASE;
  
  protected boolean mNoMoreData;
  
  protected String mTextFailed;
  
  protected String mTextFinish;
  
  protected String mTextLoading;
  
  protected String mTextNothing;
  
  protected String mTextPulling;
  
  protected String mTextRefreshing;
  
  protected String mTextRelease;
  
  public ClassicsFooter(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public ClassicsFooter(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet, 0);
    String str;
    this.mNoMoreData = false;
    View.inflate(paramContext, R.layout.srl_classics_footer, (ViewGroup)this);
    ImageView imageView2 = (ImageView)findViewById(R.id.srl_classics_arrow);
    this.mArrowView = imageView2;
    ImageView imageView1 = (ImageView)findViewById(R.id.srl_classics_progress);
    this.mProgressView = imageView1;
    this.mTitleText = (TextView)findViewById(R.id.srl_classics_title);
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.ClassicsFooter);
    RelativeLayout.LayoutParams layoutParams1 = (RelativeLayout.LayoutParams)imageView2.getLayoutParams();
    RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams)imageView1.getLayoutParams();
    layoutParams2.rightMargin = typedArray.getDimensionPixelSize(R.styleable.ClassicsFooter_srlDrawableMarginRight, SmartUtil.dp2px(20.0F));
    layoutParams1.rightMargin = layoutParams2.rightMargin;
    layoutParams1.width = typedArray.getLayoutDimension(R.styleable.ClassicsFooter_srlDrawableArrowSize, layoutParams1.width);
    layoutParams1.height = typedArray.getLayoutDimension(R.styleable.ClassicsFooter_srlDrawableArrowSize, layoutParams1.height);
    layoutParams2.width = typedArray.getLayoutDimension(R.styleable.ClassicsFooter_srlDrawableProgressSize, layoutParams2.width);
    layoutParams2.height = typedArray.getLayoutDimension(R.styleable.ClassicsFooter_srlDrawableProgressSize, layoutParams2.height);
    layoutParams1.width = typedArray.getLayoutDimension(R.styleable.ClassicsFooter_srlDrawableSize, layoutParams1.width);
    layoutParams1.height = typedArray.getLayoutDimension(R.styleable.ClassicsFooter_srlDrawableSize, layoutParams1.height);
    layoutParams2.width = typedArray.getLayoutDimension(R.styleable.ClassicsFooter_srlDrawableSize, layoutParams2.width);
    layoutParams2.height = typedArray.getLayoutDimension(R.styleable.ClassicsFooter_srlDrawableSize, layoutParams2.height);
    this.mFinishDuration = typedArray.getInt(R.styleable.ClassicsFooter_srlFinishDuration, this.mFinishDuration);
    this.mSpinnerStyle = SpinnerStyle.values[typedArray.getInt(R.styleable.ClassicsFooter_srlClassicsSpinnerStyle, this.mSpinnerStyle.ordinal)];
    if (typedArray.hasValue(R.styleable.ClassicsFooter_srlDrawableArrow)) {
      this.mArrowView.setImageDrawable(typedArray.getDrawable(R.styleable.ClassicsFooter_srlDrawableArrow));
    } else if (this.mArrowView.getDrawable() == null) {
      this.mArrowDrawable = (PaintDrawable)new ArrowDrawable();
      this.mArrowDrawable.setColor(-10066330);
      this.mArrowView.setImageDrawable((Drawable)this.mArrowDrawable);
    } 
    if (typedArray.hasValue(R.styleable.ClassicsFooter_srlDrawableProgress)) {
      this.mProgressView.setImageDrawable(typedArray.getDrawable(R.styleable.ClassicsFooter_srlDrawableProgress));
    } else if (this.mProgressView.getDrawable() == null) {
      this.mProgressDrawable = (PaintDrawable)new ProgressDrawable();
      this.mProgressDrawable.setColor(-10066330);
      this.mProgressView.setImageDrawable((Drawable)this.mProgressDrawable);
    } 
    if (typedArray.hasValue(R.styleable.ClassicsFooter_srlTextSizeTitle))
      this.mTitleText.setTextSize(0, typedArray.getDimensionPixelSize(R.styleable.ClassicsFooter_srlTextSizeTitle, SmartUtil.dp2px(16.0F))); 
    if (typedArray.hasValue(R.styleable.ClassicsFooter_srlPrimaryColor))
      setPrimaryColor(typedArray.getColor(R.styleable.ClassicsFooter_srlPrimaryColor, 0)); 
    if (typedArray.hasValue(R.styleable.ClassicsFooter_srlAccentColor))
      setAccentColor(typedArray.getColor(R.styleable.ClassicsFooter_srlAccentColor, 0)); 
    if (typedArray.hasValue(R.styleable.ClassicsFooter_srlTextPulling)) {
      this.mTextPulling = typedArray.getString(R.styleable.ClassicsFooter_srlTextPulling);
    } else {
      String str1 = REFRESH_FOOTER_PULLING;
      if (str1 != null) {
        this.mTextPulling = str1;
      } else {
        this.mTextPulling = paramContext.getString(R.string.srl_footer_pulling);
      } 
    } 
    if (typedArray.hasValue(R.styleable.ClassicsFooter_srlTextRelease)) {
      this.mTextRelease = typedArray.getString(R.styleable.ClassicsFooter_srlTextRelease);
    } else {
      String str1 = REFRESH_FOOTER_RELEASE;
      if (str1 != null) {
        this.mTextRelease = str1;
      } else {
        this.mTextRelease = paramContext.getString(R.string.srl_footer_release);
      } 
    } 
    if (typedArray.hasValue(R.styleable.ClassicsFooter_srlTextLoading)) {
      this.mTextLoading = typedArray.getString(R.styleable.ClassicsFooter_srlTextLoading);
    } else {
      String str1 = REFRESH_FOOTER_LOADING;
      if (str1 != null) {
        this.mTextLoading = str1;
      } else {
        this.mTextLoading = paramContext.getString(R.string.srl_footer_loading);
      } 
    } 
    if (typedArray.hasValue(R.styleable.ClassicsFooter_srlTextRefreshing)) {
      this.mTextRefreshing = typedArray.getString(R.styleable.ClassicsFooter_srlTextRefreshing);
    } else {
      String str1 = REFRESH_FOOTER_REFRESHING;
      if (str1 != null) {
        this.mTextRefreshing = str1;
      } else {
        this.mTextRefreshing = paramContext.getString(R.string.srl_footer_refreshing);
      } 
    } 
    if (typedArray.hasValue(R.styleable.ClassicsFooter_srlTextFinish)) {
      this.mTextFinish = typedArray.getString(R.styleable.ClassicsFooter_srlTextFinish);
    } else {
      String str1 = REFRESH_FOOTER_FINISH;
      if (str1 != null) {
        this.mTextFinish = str1;
      } else {
        this.mTextFinish = paramContext.getString(R.string.srl_footer_finish);
      } 
    } 
    if (typedArray.hasValue(R.styleable.ClassicsFooter_srlTextFailed)) {
      this.mTextFailed = typedArray.getString(R.styleable.ClassicsFooter_srlTextFailed);
    } else {
      String str1 = REFRESH_FOOTER_FAILED;
      if (str1 != null) {
        this.mTextFailed = str1;
      } else {
        this.mTextFailed = paramContext.getString(R.string.srl_footer_failed);
      } 
    } 
    if (typedArray.hasValue(R.styleable.ClassicsFooter_srlTextNothing)) {
      this.mTextNothing = typedArray.getString(R.styleable.ClassicsFooter_srlTextNothing);
    } else {
      String str1 = REFRESH_FOOTER_NOTHING;
      if (str1 != null) {
        this.mTextNothing = str1;
      } else {
        this.mTextNothing = paramContext.getString(R.string.srl_footer_nothing);
      } 
    } 
    typedArray.recycle();
    imageView1.animate().setInterpolator(null);
    TextView textView = this.mTitleText;
    if (isInEditMode()) {
      str = this.mTextLoading;
    } else {
      str = this.mTextPulling;
    } 
    textView.setText(str);
    if (isInEditMode()) {
      imageView2.setVisibility(8);
    } else {
      imageView1.setVisibility(8);
    } 
  }
  
  public int onFinish(RefreshLayout paramRefreshLayout, boolean paramBoolean) {
    super.onFinish(paramRefreshLayout, paramBoolean);
    if (!this.mNoMoreData) {
      String str;
      TextView textView = this.mTitleText;
      if (paramBoolean) {
        str = this.mTextFinish;
      } else {
        str = this.mTextFailed;
      } 
      textView.setText(str);
      return this.mFinishDuration;
    } 
    return 0;
  }
  
  public void onStateChanged(RefreshLayout paramRefreshLayout, RefreshState paramRefreshState1, RefreshState paramRefreshState2) {
    ImageView imageView = this.mArrowView;
    if (!this.mNoMoreData) {
      switch (paramRefreshState2) {
        default:
          return;
        case null:
          this.mTitleText.setText(this.mTextRefreshing);
          imageView.setVisibility(8);
        case null:
          this.mTitleText.setText(this.mTextRelease);
          imageView.animate().rotation(0.0F);
        case null:
        case null:
          imageView.setVisibility(8);
          this.mTitleText.setText(this.mTextLoading);
        case null:
          imageView.setVisibility(0);
          break;
        case null:
          break;
      } 
      this.mTitleText.setText(this.mTextPulling);
      imageView.animate().rotation(180.0F);
    } 
  }
  
  public boolean setNoMoreData(boolean paramBoolean) {
    if (this.mNoMoreData != paramBoolean) {
      this.mNoMoreData = paramBoolean;
      ImageView imageView = this.mArrowView;
      if (paramBoolean) {
        this.mTitleText.setText(this.mTextNothing);
        imageView.setVisibility(8);
      } else {
        this.mTitleText.setText(this.mTextPulling);
        imageView.setVisibility(0);
      } 
    } 
    return true;
  }
  
  @Deprecated
  public void setPrimaryColors(int... paramVarArgs) {
    if (this.mSpinnerStyle == SpinnerStyle.FixedBehind)
      super.setPrimaryColors(paramVarArgs); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\footer\ClassicsFooter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */