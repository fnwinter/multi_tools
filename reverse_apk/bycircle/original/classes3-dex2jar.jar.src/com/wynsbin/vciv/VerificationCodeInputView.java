package com.wynsbin.vciv;

import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.text.method.TransformationMethod;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.RelativeLayout;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.regex.Pattern;

public class VerificationCodeInputView extends RelativeLayout {
  private boolean isBisect;
  
  private boolean isFocusBackgroud;
  
  private List<String> mCodes = new ArrayList<>();
  
  private Context mContext;
  
  private View[] mCursorViews;
  
  private EditText mEditText;
  
  private int mEtBackground;
  
  private int mEtBisectSpacing;
  
  private int mEtCursorColor;
  
  private int mEtCursorHeight;
  
  private int mEtCursorWidth;
  
  private int mEtFocusBackground;
  
  private int mEtHeight;
  
  private VCInputType mEtInputType;
  
  private int mEtNumber;
  
  private int mEtSpacing;
  
  private int mEtTextColor;
  
  private float mEtTextSize;
  
  private int mEtUnderLineDefaultColor;
  
  private int mEtUnderLineFocusColor;
  
  private int mEtUnderLineHeight;
  
  private boolean mEtUnderLineShow;
  
  private int mEtWidth;
  
  private LinearLayout mLinearLayout;
  
  private PopupWindow mPopupWindow;
  
  private RelativeLayout[] mRelativeLayouts;
  
  private TextView[] mTextViews;
  
  private View[] mUnderLineViews;
  
  private int mViewWidth;
  
  private OnInputListener onInputListener;
  
  private ValueAnimator valueAnimator;
  
  public VerificationCodeInputView(Context paramContext) {
    super(paramContext);
    init(paramContext, (AttributeSet)null);
  }
  
  public VerificationCodeInputView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init(paramContext, paramAttributeSet);
  }
  
  public VerificationCodeInputView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init(paramContext, paramAttributeSet);
  }
  
  private String getClipboardString() {
    ClipboardManager clipboardManager = (ClipboardManager)this.mContext.getSystemService("clipboard");
    if (clipboardManager != null && clipboardManager.hasPrimaryClip() && clipboardManager.getPrimaryClipDescription().hasMimeType("text/plain")) {
      ClipData.Item item = clipboardManager.getPrimaryClip().getItemAt(0);
      if (item != null && !TextUtils.isEmpty(item.getText()))
        return item.getText().toString(); 
    } 
    return null;
  }
  
  private String getCode() {
    StringBuilder stringBuilder = new StringBuilder();
    Iterator<String> iterator = this.mCodes.iterator();
    while (iterator.hasNext())
      stringBuilder.append(iterator.next()); 
    return stringBuilder.toString();
  }
  
  private void getEtFocus(EditText paramEditText) {
    paramEditText.setFocusable(true);
    paramEditText.setFocusableInTouchMode(true);
    paramEditText.requestFocus();
    SoftInputUtils.showSoftInput(getContext(), (View)paramEditText);
  }
  
  private LinearLayout.LayoutParams getEtLayoutParams(int paramInt) {
    int i;
    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(this.mEtWidth, this.mEtHeight);
    if (!this.isBisect) {
      i = this.mEtBisectSpacing / 2;
    } else {
      int j = this.mEtSpacing;
      i = j / 2;
      int k = this.mEtBisectSpacing;
      if (j > k)
        i = k / 2; 
    } 
    if (paramInt == 0) {
      layoutParams.leftMargin = 0;
      layoutParams.rightMargin = i;
    } else if (paramInt == this.mEtNumber - 1) {
      layoutParams.leftMargin = i;
      layoutParams.rightMargin = 0;
    } else {
      layoutParams.leftMargin = i;
      layoutParams.rightMargin = i;
    } 
    return layoutParams;
  }
  
  private void init(Context paramContext, AttributeSet paramAttributeSet) {
    this.mContext = paramContext;
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.VerificationCodeInputView);
    this.mEtNumber = typedArray.getInteger(R.styleable.VerificationCodeInputView_vciv_et_number, 4);
    int i = typedArray.getInt(R.styleable.VerificationCodeInputView_vciv_et_inputType, VCInputType.NUMBER.ordinal());
    this.mEtInputType = VCInputType.values()[i];
    this.mEtWidth = typedArray.getDimensionPixelSize(R.styleable.VerificationCodeInputView_vciv_et_width, DensityUtils.dp2px(paramContext, 40.0F));
    this.mEtHeight = typedArray.getDimensionPixelSize(R.styleable.VerificationCodeInputView_vciv_et_height, DensityUtils.dp2px(paramContext, 40.0F));
    this.mEtTextColor = typedArray.getColor(R.styleable.VerificationCodeInputView_vciv_et_text_color, -16777216);
    this.mEtTextSize = typedArray.getDimensionPixelSize(R.styleable.VerificationCodeInputView_vciv_et_text_size, DensityUtils.sp2px(paramContext, 14.0F));
    i = typedArray.getResourceId(R.styleable.VerificationCodeInputView_vciv_et_background, -1);
    this.mEtBackground = i;
    if (i < 0)
      this.mEtBackground = typedArray.getColor(R.styleable.VerificationCodeInputView_vciv_et_background, -1); 
    this.isFocusBackgroud = typedArray.hasValue(R.styleable.VerificationCodeInputView_vciv_et_foucs_background);
    i = typedArray.getResourceId(R.styleable.VerificationCodeInputView_vciv_et_foucs_background, -1);
    this.mEtFocusBackground = i;
    if (i < 0)
      this.mEtFocusBackground = typedArray.getColor(R.styleable.VerificationCodeInputView_vciv_et_foucs_background, -1); 
    boolean bool = typedArray.hasValue(R.styleable.VerificationCodeInputView_vciv_et_spacing);
    this.isBisect = bool;
    if (bool)
      this.mEtSpacing = typedArray.getDimensionPixelSize(R.styleable.VerificationCodeInputView_vciv_et_spacing, 0); 
    this.mEtCursorWidth = typedArray.getDimensionPixelOffset(R.styleable.VerificationCodeInputView_vciv_et_cursor_width, DensityUtils.dp2px(paramContext, 2.0F));
    this.mEtCursorHeight = typedArray.getDimensionPixelOffset(R.styleable.VerificationCodeInputView_vciv_et_cursor_height, DensityUtils.dp2px(paramContext, 30.0F));
    this.mEtCursorColor = typedArray.getColor(R.styleable.VerificationCodeInputView_vciv_et_cursor_color, Color.parseColor("#C3C3C3"));
    this.mEtUnderLineHeight = typedArray.getDimensionPixelOffset(R.styleable.VerificationCodeInputView_vciv_et_underline_height, DensityUtils.dp2px(paramContext, 1.0F));
    this.mEtUnderLineDefaultColor = typedArray.getColor(R.styleable.VerificationCodeInputView_vciv_et_underline_default_color, Color.parseColor("#F0F0F0"));
    this.mEtUnderLineFocusColor = typedArray.getColor(R.styleable.VerificationCodeInputView_vciv_et_underline_focus_color, Color.parseColor("#C3C3C3"));
    this.mEtUnderLineShow = typedArray.getBoolean(R.styleable.VerificationCodeInputView_vciv_et_underline_show, false);
    initView();
    typedArray.recycle();
  }
  
  private void initCursorView(View paramView) {
    RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(this.mEtCursorWidth, this.mEtCursorHeight);
    layoutParams.addRule(13);
    paramView.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
  }
  
  private void initEdittext(EditText paramEditText) {
    RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -2);
    layoutParams.addRule(6, this.mLinearLayout.getId());
    layoutParams.addRule(8, this.mLinearLayout.getId());
    paramEditText.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
    setInputType((TextView)paramEditText);
    paramEditText.setBackgroundColor(0);
    paramEditText.setTextColor(0);
    paramEditText.setCursorVisible(false);
    paramEditText.addTextChangedListener(new TextWatcher() {
          final VerificationCodeInputView this$0;
          
          public void afterTextChanged(Editable param1Editable) {
            if (param1Editable != null && param1Editable.length() > 0) {
              VerificationCodeInputView.this.mEditText.setText("");
              VerificationCodeInputView.this.setCode(param1Editable.toString());
            } 
          }
          
          public void beforeTextChanged(CharSequence param1CharSequence, int param1Int1, int param1Int2, int param1Int3) {}
          
          public void onTextChanged(CharSequence param1CharSequence, int param1Int1, int param1Int2, int param1Int3) {}
        });
    paramEditText.setOnKeyListener(new VerificationCodeInputView$$ExternalSyntheticLambda1(this));
    paramEditText.setOnLongClickListener(new VerificationCodeInputView$$ExternalSyntheticLambda2(this));
    getEtFocus(paramEditText);
  }
  
  private void initPopupWindow() {
    this.mPopupWindow = new PopupWindow(-2, -2);
    TextView textView = new TextView(this.mContext);
    textView.setText("粘贴");
    textView.setTextSize(14.0F);
    textView.setTextColor(-16777216);
    textView.setBackgroundResource(R.drawable.vciv_paste_bg);
    textView.setPadding(30, 10, 30, 10);
    textView.setOnClickListener(new VerificationCodeInputView$$ExternalSyntheticLambda3(this));
    this.mPopupWindow.setContentView((View)textView);
    this.mPopupWindow.setWidth(-2);
    this.mPopupWindow.setHeight(-2);
    this.mPopupWindow.setFocusable(true);
    this.mPopupWindow.setTouchable(true);
    this.mPopupWindow.setOutsideTouchable(true);
    ColorDrawable colorDrawable = new ColorDrawable(0);
    this.mPopupWindow.setBackgroundDrawable((Drawable)colorDrawable);
  }
  
  private void initTextView(TextView paramTextView) {
    paramTextView.setLayoutParams((ViewGroup.LayoutParams)new RelativeLayout.LayoutParams(-1, -1));
    paramTextView.setTextAlignment(4);
    paramTextView.setGravity(17);
    paramTextView.setTextColor(this.mEtTextColor);
    paramTextView.setTextSize(0, this.mEtTextSize);
    setInputType(paramTextView);
    paramTextView.setPadding(0, 0, 0, 0);
  }
  
  private void initUnderLineView(View paramView) {
    RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, this.mEtUnderLineHeight);
    layoutParams.addRule(12);
    paramView.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
    paramView.setBackgroundColor(this.mEtUnderLineDefaultColor);
  }
  
  private void initView() {
    int i = this.mEtNumber;
    this.mRelativeLayouts = new RelativeLayout[i];
    this.mTextViews = new TextView[i];
    this.mUnderLineViews = new View[i];
    this.mCursorViews = new View[i];
    LinearLayout linearLayout = new LinearLayout(this.mContext);
    this.mLinearLayout = linearLayout;
    i = 0;
    linearLayout.setOrientation(0);
    this.mLinearLayout.setGravity(1);
    this.mLinearLayout.setLayoutParams((ViewGroup.LayoutParams)new RelativeLayout.LayoutParams(-1, -2));
    while (i < this.mEtNumber) {
      RelativeLayout relativeLayout = new RelativeLayout(this.mContext);
      relativeLayout.setLayoutParams((ViewGroup.LayoutParams)getEtLayoutParams(i));
      setEtBackground(relativeLayout, this.mEtBackground);
      this.mRelativeLayouts[i] = relativeLayout;
      TextView textView = new TextView(this.mContext);
      initTextView(textView);
      relativeLayout.addView((View)textView);
      this.mTextViews[i] = textView;
      View view = new View(this.mContext);
      initCursorView(view);
      relativeLayout.addView(view);
      this.mCursorViews[i] = view;
      if (this.mEtUnderLineShow) {
        view = new View(this.mContext);
        initUnderLineView(view);
        relativeLayout.addView(view);
        this.mUnderLineViews[i] = view;
      } 
      this.mLinearLayout.addView((View)relativeLayout);
      i++;
    } 
    addView((View)this.mLinearLayout);
    EditText editText = new EditText(this.mContext);
    this.mEditText = editText;
    initEdittext(editText);
    addView((View)this.mEditText);
    setCursorColor();
  }
  
  private boolean isNumeric(String paramString) {
    return TextUtils.isEmpty(paramString) ? false : (!!Pattern.compile("[0-9]*").matcher(paramString).matches());
  }
  
  private void setCallBack() {
    if (this.onInputListener == null)
      return; 
    if (this.mCodes.size() == this.mEtNumber) {
      this.onInputListener.onComplete(getCode());
    } else {
      this.onInputListener.onInput();
    } 
  }
  
  private void setCode(String paramString) {
    if (TextUtils.isEmpty(paramString))
      return; 
    for (byte b = 0; b < paramString.length(); b++) {
      if (this.mCodes.size() < this.mEtNumber)
        this.mCodes.add(String.valueOf(paramString.charAt(b))); 
    } 
    showCode();
  }
  
  private void setCursorColor() {
    ValueAnimator valueAnimator = this.valueAnimator;
    if (valueAnimator != null)
      valueAnimator.cancel(); 
    for (byte b = 0; b < this.mEtNumber; b++) {
      this.mCursorViews[b].setBackgroundColor(0);
      if (this.mEtUnderLineShow)
        this.mUnderLineViews[b].setBackgroundColor(this.mEtUnderLineDefaultColor); 
      if (this.isFocusBackgroud)
        setEtBackground(this.mRelativeLayouts[b], this.mEtBackground); 
    } 
    if (this.mCodes.size() < this.mEtNumber) {
      setCursorView(this.mCursorViews[this.mCodes.size()]);
      if (this.mEtUnderLineShow)
        this.mUnderLineViews[this.mCodes.size()].setBackgroundColor(this.mEtUnderLineFocusColor); 
      if (this.isFocusBackgroud)
        setEtBackground(this.mRelativeLayouts[this.mCodes.size()], this.mEtFocusBackground); 
    } 
  }
  
  private void setCursorView(View paramView) {
    ObjectAnimator objectAnimator = ObjectAnimator.ofInt(paramView, "backgroundColor", new int[] { this.mEtCursorColor, 17170445 });
    this.valueAnimator = (ValueAnimator)objectAnimator;
    objectAnimator.setDuration(1500L);
    this.valueAnimator.setRepeatCount(-1);
    this.valueAnimator.setRepeatMode(1);
    this.valueAnimator.setEvaluator(new VerificationCodeInputView$$ExternalSyntheticLambda0());
    this.valueAnimator.start();
  }
  
  private void setEtBackground(RelativeLayout paramRelativeLayout, int paramInt) {
    if (paramInt > 0) {
      paramRelativeLayout.setBackgroundResource(paramInt);
    } else {
      paramRelativeLayout.setBackgroundColor(paramInt);
    } 
  }
  
  private void setInputType(TextView paramTextView) {
    int i = null.$SwitchMap$com$wynsbin$vciv$VerificationCodeInputView$VCInputType[this.mEtInputType.ordinal()];
    if (i != 1) {
      if (i != 2) {
        if (i != 3) {
          paramTextView.setInputType(2);
        } else {
          paramTextView.setInputType(17);
          paramTextView.setTransformationMethod((TransformationMethod)new AsteriskPasswordTransformationMethod());
        } 
      } else {
        paramTextView.setInputType(1);
      } 
    } else {
      paramTextView.setInputType(18);
      paramTextView.setTransformationMethod((TransformationMethod)new AsteriskPasswordTransformationMethod());
    } 
  }
  
  private void showCode() {
    for (byte b = 0; b < this.mEtNumber; b++) {
      TextView textView = this.mTextViews[b];
      if (this.mCodes.size() > b) {
        textView.setText(this.mCodes.get(b));
      } else {
        textView.setText("");
      } 
    } 
    setCursorColor();
    setCallBack();
  }
  
  private void showPaste() {
    if ((this.mEtInputType == VCInputType.NUMBER || this.mEtInputType == VCInputType.NUMBERPASSWORD) && !isNumeric(getClipboardString()))
      return; 
    if (!TextUtils.isEmpty(getClipboardString())) {
      if (this.mPopupWindow == null)
        initPopupWindow(); 
      this.mPopupWindow.showAsDropDown((View)this.mTextViews[0], 0, 20);
      SoftInputUtils.hideSoftInput((Activity)getContext());
    } 
  }
  
  private void updateETMargin() {
    int j = this.mViewWidth;
    int i = this.mEtNumber;
    this.mEtBisectSpacing = (j - this.mEtWidth * i) / (i - 1);
    for (i = 0; i < this.mEtNumber; i++)
      this.mLinearLayout.getChildAt(i).setLayoutParams((ViewGroup.LayoutParams)getEtLayoutParams(i)); 
  }
  
  public void clearCode() {
    this.mCodes.clear();
    showCode();
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
    SoftInputUtils.hideSoftInput((Activity)getContext());
    ValueAnimator valueAnimator = this.valueAnimator;
    if (valueAnimator != null)
      valueAnimator.cancel(); 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    super.onMeasure(paramInt1, paramInt2);
    this.mViewWidth = getMeasuredWidth();
    updateETMargin();
  }
  
  public void setOnInputListener(OnInputListener paramOnInputListener) {
    this.onInputListener = paramOnInputListener;
  }
  
  public static interface OnInputListener {
    void onComplete(String param1String);
    
    void onInput();
  }
  
  public enum VCInputType {
    NUMBER, NUMBERPASSWORD, TEXT, TEXTPASSWORD;
    
    private static final VCInputType[] $VALUES;
    
    static {
      VCInputType vCInputType4 = new VCInputType("NUMBER", 0);
      NUMBER = vCInputType4;
      VCInputType vCInputType2 = new VCInputType("NUMBERPASSWORD", 1);
      NUMBERPASSWORD = vCInputType2;
      VCInputType vCInputType1 = new VCInputType("TEXT", 2);
      TEXT = vCInputType1;
      VCInputType vCInputType3 = new VCInputType("TEXTPASSWORD", 3);
      TEXTPASSWORD = vCInputType3;
      $VALUES = new VCInputType[] { vCInputType4, vCInputType2, vCInputType1, vCInputType3 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\wynsbin\vciv\VerificationCodeInputView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */