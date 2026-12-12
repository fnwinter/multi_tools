package com.scwang.smart.refresh.header;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import com.scwang.smart.drawable.PaintDrawable;
import com.scwang.smart.drawable.ProgressDrawable;
import com.scwang.smart.refresh.classics.ArrowDrawable;
import com.scwang.smart.refresh.classics.ClassicsAbstract;
import com.scwang.smart.refresh.header.classics.R;
import com.scwang.smart.refresh.layout.api.RefreshComponent;
import com.scwang.smart.refresh.layout.api.RefreshHeader;
import com.scwang.smart.refresh.layout.api.RefreshLayout;
import com.scwang.smart.refresh.layout.constant.RefreshState;
import com.scwang.smart.refresh.layout.constant.SpinnerStyle;
import com.scwang.smart.refresh.layout.util.SmartUtil;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

public class ClassicsHeader extends ClassicsAbstract<ClassicsHeader> implements RefreshHeader {
  public static final int ID_TEXT_UPDATE = R.id.srl_classics_update;
  
  public static String REFRESH_HEADER_FAILED;
  
  public static String REFRESH_HEADER_FINISH;
  
  public static String REFRESH_HEADER_LOADING;
  
  public static String REFRESH_HEADER_PULLING = null;
  
  public static String REFRESH_HEADER_REFRESHING = null;
  
  public static String REFRESH_HEADER_RELEASE;
  
  public static String REFRESH_HEADER_SECONDARY;
  
  public static String REFRESH_HEADER_UPDATE;
  
  protected String KEY_LAST_UPDATE_TIME;
  
  protected boolean mEnableLastTime;
  
  protected Date mLastTime;
  
  protected DateFormat mLastUpdateFormat;
  
  protected TextView mLastUpdateText;
  
  protected SharedPreferences mShared;
  
  protected String mTextFailed;
  
  protected String mTextFinish;
  
  protected String mTextLoading;
  
  protected String mTextPulling;
  
  protected String mTextRefreshing;
  
  protected String mTextRelease;
  
  protected String mTextSecondary;
  
  protected String mTextUpdate;
  
  static {
    REFRESH_HEADER_LOADING = null;
    REFRESH_HEADER_RELEASE = null;
    REFRESH_HEADER_FINISH = null;
    REFRESH_HEADER_FAILED = null;
    REFRESH_HEADER_UPDATE = null;
    REFRESH_HEADER_SECONDARY = null;
  }
  
  public ClassicsHeader(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public ClassicsHeader(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet, 0);
    String str;
    byte b;
    this.KEY_LAST_UPDATE_TIME = "LAST_UPDATE_TIME";
    this.mEnableLastTime = true;
    View.inflate(paramContext, R.layout.srl_classics_header, (ViewGroup)this);
    ImageView imageView2 = (ImageView)findViewById(R.id.srl_classics_arrow);
    this.mArrowView = imageView2;
    TextView textView = (TextView)findViewById(R.id.srl_classics_update);
    this.mLastUpdateText = textView;
    ImageView imageView1 = (ImageView)findViewById(R.id.srl_classics_progress);
    this.mProgressView = imageView1;
    this.mTitleText = (TextView)findViewById(R.id.srl_classics_title);
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.ClassicsHeader);
    RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams)imageView2.getLayoutParams();
    RelativeLayout.LayoutParams layoutParams1 = (RelativeLayout.LayoutParams)imageView1.getLayoutParams();
    (new LinearLayout.LayoutParams(-2, -2)).topMargin = typedArray.getDimensionPixelSize(R.styleable.ClassicsHeader_srlTextTimeMarginTop, SmartUtil.dp2px(0.0F));
    layoutParams1.rightMargin = typedArray.getDimensionPixelSize(R.styleable.ClassicsHeader_srlDrawableMarginRight, SmartUtil.dp2px(20.0F));
    layoutParams2.rightMargin = layoutParams1.rightMargin;
    layoutParams2.width = typedArray.getLayoutDimension(R.styleable.ClassicsHeader_srlDrawableArrowSize, layoutParams2.width);
    layoutParams2.height = typedArray.getLayoutDimension(R.styleable.ClassicsHeader_srlDrawableArrowSize, layoutParams2.height);
    layoutParams1.width = typedArray.getLayoutDimension(R.styleable.ClassicsHeader_srlDrawableProgressSize, layoutParams1.width);
    layoutParams1.height = typedArray.getLayoutDimension(R.styleable.ClassicsHeader_srlDrawableProgressSize, layoutParams1.height);
    layoutParams2.width = typedArray.getLayoutDimension(R.styleable.ClassicsHeader_srlDrawableSize, layoutParams2.width);
    layoutParams2.height = typedArray.getLayoutDimension(R.styleable.ClassicsHeader_srlDrawableSize, layoutParams2.height);
    layoutParams1.width = typedArray.getLayoutDimension(R.styleable.ClassicsHeader_srlDrawableSize, layoutParams1.width);
    layoutParams1.height = typedArray.getLayoutDimension(R.styleable.ClassicsHeader_srlDrawableSize, layoutParams1.height);
    this.mFinishDuration = typedArray.getInt(R.styleable.ClassicsHeader_srlFinishDuration, this.mFinishDuration);
    this.mEnableLastTime = typedArray.getBoolean(R.styleable.ClassicsHeader_srlEnableLastTime, this.mEnableLastTime);
    this.mSpinnerStyle = SpinnerStyle.values[typedArray.getInt(R.styleable.ClassicsHeader_srlClassicsSpinnerStyle, this.mSpinnerStyle.ordinal)];
    if (typedArray.hasValue(R.styleable.ClassicsHeader_srlDrawableArrow)) {
      this.mArrowView.setImageDrawable(typedArray.getDrawable(R.styleable.ClassicsHeader_srlDrawableArrow));
    } else if (this.mArrowView.getDrawable() == null) {
      this.mArrowDrawable = (PaintDrawable)new ArrowDrawable();
      this.mArrowDrawable.setColor(-10066330);
      this.mArrowView.setImageDrawable((Drawable)this.mArrowDrawable);
    } 
    if (typedArray.hasValue(R.styleable.ClassicsHeader_srlDrawableProgress)) {
      this.mProgressView.setImageDrawable(typedArray.getDrawable(R.styleable.ClassicsHeader_srlDrawableProgress));
    } else if (this.mProgressView.getDrawable() == null) {
      this.mProgressDrawable = (PaintDrawable)new ProgressDrawable();
      this.mProgressDrawable.setColor(-10066330);
      this.mProgressView.setImageDrawable((Drawable)this.mProgressDrawable);
    } 
    if (typedArray.hasValue(R.styleable.ClassicsHeader_srlTextSizeTitle))
      this.mTitleText.setTextSize(0, typedArray.getDimensionPixelSize(R.styleable.ClassicsHeader_srlTextSizeTitle, SmartUtil.dp2px(16.0F))); 
    if (typedArray.hasValue(R.styleable.ClassicsHeader_srlTextSizeTime))
      this.mLastUpdateText.setTextSize(0, typedArray.getDimensionPixelSize(R.styleable.ClassicsHeader_srlTextSizeTime, SmartUtil.dp2px(12.0F))); 
    if (typedArray.hasValue(R.styleable.ClassicsHeader_srlPrimaryColor))
      setPrimaryColor(typedArray.getColor(R.styleable.ClassicsHeader_srlPrimaryColor, 0)); 
    if (typedArray.hasValue(R.styleable.ClassicsHeader_srlAccentColor))
      setAccentColor(typedArray.getColor(R.styleable.ClassicsHeader_srlAccentColor, 0)); 
    if (typedArray.hasValue(R.styleable.ClassicsHeader_srlTextPulling)) {
      this.mTextPulling = typedArray.getString(R.styleable.ClassicsHeader_srlTextPulling);
    } else {
      String str1 = REFRESH_HEADER_PULLING;
      if (str1 != null) {
        this.mTextPulling = str1;
      } else {
        this.mTextPulling = paramContext.getString(R.string.srl_header_pulling);
      } 
    } 
    if (typedArray.hasValue(R.styleable.ClassicsHeader_srlTextLoading)) {
      this.mTextLoading = typedArray.getString(R.styleable.ClassicsHeader_srlTextLoading);
    } else {
      String str1 = REFRESH_HEADER_LOADING;
      if (str1 != null) {
        this.mTextLoading = str1;
      } else {
        this.mTextLoading = paramContext.getString(R.string.srl_header_loading);
      } 
    } 
    if (typedArray.hasValue(R.styleable.ClassicsHeader_srlTextRelease)) {
      this.mTextRelease = typedArray.getString(R.styleable.ClassicsHeader_srlTextRelease);
    } else {
      String str1 = REFRESH_HEADER_RELEASE;
      if (str1 != null) {
        this.mTextRelease = str1;
      } else {
        this.mTextRelease = paramContext.getString(R.string.srl_header_release);
      } 
    } 
    if (typedArray.hasValue(R.styleable.ClassicsHeader_srlTextFinish)) {
      this.mTextFinish = typedArray.getString(R.styleable.ClassicsHeader_srlTextFinish);
    } else {
      String str1 = REFRESH_HEADER_FINISH;
      if (str1 != null) {
        this.mTextFinish = str1;
      } else {
        this.mTextFinish = paramContext.getString(R.string.srl_header_finish);
      } 
    } 
    if (typedArray.hasValue(R.styleable.ClassicsHeader_srlTextFailed)) {
      this.mTextFailed = typedArray.getString(R.styleable.ClassicsHeader_srlTextFailed);
    } else {
      String str1 = REFRESH_HEADER_FAILED;
      if (str1 != null) {
        this.mTextFailed = str1;
      } else {
        this.mTextFailed = paramContext.getString(R.string.srl_header_failed);
      } 
    } 
    if (typedArray.hasValue(R.styleable.ClassicsHeader_srlTextSecondary)) {
      this.mTextSecondary = typedArray.getString(R.styleable.ClassicsHeader_srlTextSecondary);
    } else {
      String str1 = REFRESH_HEADER_SECONDARY;
      if (str1 != null) {
        this.mTextSecondary = str1;
      } else {
        this.mTextSecondary = paramContext.getString(R.string.srl_header_secondary);
      } 
    } 
    if (typedArray.hasValue(R.styleable.ClassicsHeader_srlTextRefreshing)) {
      this.mTextRefreshing = typedArray.getString(R.styleable.ClassicsHeader_srlTextRefreshing);
    } else {
      String str1 = REFRESH_HEADER_REFRESHING;
      if (str1 != null) {
        this.mTextRefreshing = str1;
      } else {
        this.mTextRefreshing = paramContext.getString(R.string.srl_header_refreshing);
      } 
    } 
    if (typedArray.hasValue(R.styleable.ClassicsHeader_srlTextUpdate)) {
      this.mTextUpdate = typedArray.getString(R.styleable.ClassicsHeader_srlTextUpdate);
    } else {
      String str1 = REFRESH_HEADER_UPDATE;
      if (str1 != null) {
        this.mTextUpdate = str1;
      } else {
        this.mTextUpdate = paramContext.getString(R.string.srl_header_update);
      } 
    } 
    this.mLastUpdateFormat = new SimpleDateFormat(this.mTextUpdate, Locale.getDefault());
    typedArray.recycle();
    imageView1.animate().setInterpolator(null);
    if (this.mEnableLastTime) {
      b = 0;
    } else {
      b = 8;
    } 
    textView.setVisibility(b);
    textView = this.mTitleText;
    if (isInEditMode()) {
      str = this.mTextRefreshing;
    } else {
      str = this.mTextPulling;
    } 
    textView.setText(str);
    if (isInEditMode()) {
      imageView2.setVisibility(8);
    } else {
      imageView1.setVisibility(8);
    } 
    try {
      if (paramContext instanceof FragmentActivity) {
        FragmentManager fragmentManager = ((FragmentActivity)paramContext).getSupportFragmentManager();
        if (fragmentManager != null && fragmentManager.getFragments().size() > 0) {
          Date date = new Date();
          this();
          return;
        } 
      } 
    } finally {
      str = null;
    } 
    this.mShared = paramContext.getSharedPreferences("ClassicsHeader", 0);
    setLastUpdateTime(new Date(this.mShared.getLong(this.KEY_LAST_UPDATE_TIME, System.currentTimeMillis())));
  }
  
  public int onFinish(RefreshLayout paramRefreshLayout, boolean paramBoolean) {
    if (paramBoolean) {
      this.mTitleText.setText(this.mTextFinish);
      if (this.mLastTime != null)
        setLastUpdateTime(new Date()); 
    } else {
      this.mTitleText.setText(this.mTextFailed);
    } 
    return super.onFinish(paramRefreshLayout, paramBoolean);
  }
  
  public void onStateChanged(RefreshLayout paramRefreshLayout, RefreshState paramRefreshState1, RefreshState paramRefreshState2) {
    ImageView imageView = this.mArrowView;
    TextView textView = this.mLastUpdateText;
    int i = null.$SwitchMap$com$scwang$smart$refresh$layout$constant$RefreshState[paramRefreshState2.ordinal()];
    byte b = 8;
    switch (i) {
      default:
        return;
      case 7:
        imageView.setVisibility(8);
        if (this.mEnableLastTime)
          b = 4; 
        textView.setVisibility(b);
        this.mTitleText.setText(this.mTextLoading);
      case 6:
        this.mTitleText.setText(this.mTextSecondary);
        imageView.animate().rotation(0.0F);
      case 5:
        this.mTitleText.setText(this.mTextRelease);
        imageView.animate().rotation(180.0F);
      case 3:
      case 4:
        this.mTitleText.setText(this.mTextRefreshing);
        imageView.setVisibility(8);
      case 1:
        if (this.mEnableLastTime)
          b = 0; 
        textView.setVisibility(b);
        break;
      case 2:
        break;
    } 
    this.mTitleText.setText(this.mTextPulling);
    imageView.setVisibility(0);
    imageView.animate().rotation(0.0F);
  }
  
  public ClassicsHeader setAccentColor(int paramInt) {
    this.mLastUpdateText.setTextColor(0xFFFFFF & paramInt | 0xCC000000);
    return (ClassicsHeader)super.setAccentColor(paramInt);
  }
  
  public ClassicsHeader setEnableLastTime(boolean paramBoolean) {
    byte b;
    TextView textView = this.mLastUpdateText;
    this.mEnableLastTime = paramBoolean;
    if (paramBoolean) {
      b = 0;
    } else {
      b = 8;
    } 
    textView.setVisibility(b);
    if (this.mRefreshKernel != null)
      this.mRefreshKernel.requestRemeasureHeightFor((RefreshComponent)this); 
    return this;
  }
  
  public ClassicsHeader setLastUpdateText(CharSequence paramCharSequence) {
    this.mLastTime = null;
    this.mLastUpdateText.setText(paramCharSequence);
    return this;
  }
  
  public ClassicsHeader setLastUpdateTime(Date paramDate) {
    this.mLastTime = paramDate;
    this.mLastUpdateText.setText(this.mLastUpdateFormat.format(paramDate));
    if (this.mShared != null && !isInEditMode())
      this.mShared.edit().putLong(this.KEY_LAST_UPDATE_TIME, paramDate.getTime()).apply(); 
    return this;
  }
  
  public ClassicsHeader setTextSizeTime(float paramFloat) {
    this.mLastUpdateText.setTextSize(paramFloat);
    if (this.mRefreshKernel != null)
      this.mRefreshKernel.requestRemeasureHeightFor((RefreshComponent)this); 
    return this;
  }
  
  public ClassicsHeader setTextSizeTime(int paramInt, float paramFloat) {
    this.mLastUpdateText.setTextSize(paramInt, paramFloat);
    if (this.mRefreshKernel != null)
      this.mRefreshKernel.requestRemeasureHeightFor((RefreshComponent)this); 
    return this;
  }
  
  public ClassicsHeader setTextTimeMarginTop(float paramFloat) {
    TextView textView = this.mLastUpdateText;
    ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)textView.getLayoutParams();
    marginLayoutParams.topMargin = SmartUtil.dp2px(paramFloat);
    textView.setLayoutParams((ViewGroup.LayoutParams)marginLayoutParams);
    return this;
  }
  
  public ClassicsHeader setTextTimeMarginTopPx(int paramInt) {
    ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)this.mLastUpdateText.getLayoutParams();
    marginLayoutParams.topMargin = paramInt;
    this.mLastUpdateText.setLayoutParams((ViewGroup.LayoutParams)marginLayoutParams);
    return this;
  }
  
  public ClassicsHeader setTimeFormat(DateFormat paramDateFormat) {
    this.mLastUpdateFormat = paramDateFormat;
    Date date = this.mLastTime;
    if (date != null)
      this.mLastUpdateText.setText(paramDateFormat.format(date)); 
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\header\ClassicsHeader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */