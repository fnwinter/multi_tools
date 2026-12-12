package com.google.android.material.textfield;

import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.appcompat.widget.TintTypedArray;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import androidx.core.widget.TextViewCompat;
import com.google.android.material.R;
import com.google.android.material.internal.CheckableImageButton;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.resources.MaterialResources;

class StartCompoundLayout extends LinearLayout {
  private boolean hintExpanded;
  
  private CharSequence prefixText;
  
  private final TextView prefixTextView;
  
  private int startIconMinSize;
  
  private View.OnLongClickListener startIconOnLongClickListener;
  
  private ImageView.ScaleType startIconScaleType;
  
  private ColorStateList startIconTintList;
  
  private PorterDuff.Mode startIconTintMode;
  
  private final CheckableImageButton startIconView;
  
  private final TextInputLayout textInputLayout;
  
  StartCompoundLayout(TextInputLayout paramTextInputLayout, TintTypedArray paramTintTypedArray) {
    super(paramTextInputLayout.getContext());
    this.textInputLayout = paramTextInputLayout;
    setVisibility(8);
    setOrientation(0);
    setLayoutParams((ViewGroup.LayoutParams)new FrameLayout.LayoutParams(-2, -1, 8388611));
    CheckableImageButton checkableImageButton = (CheckableImageButton)LayoutInflater.from(getContext()).inflate(R.layout.design_text_input_start_icon, (ViewGroup)this, false);
    this.startIconView = checkableImageButton;
    IconHelper.setCompatRippleBackgroundIfNeeded(checkableImageButton);
    AppCompatTextView appCompatTextView = new AppCompatTextView(getContext());
    this.prefixTextView = (TextView)appCompatTextView;
    initStartIconView(paramTintTypedArray);
    initPrefixTextView(paramTintTypedArray);
    addView((View)checkableImageButton);
    addView((View)appCompatTextView);
  }
  
  private void initPrefixTextView(TintTypedArray paramTintTypedArray) {
    this.prefixTextView.setVisibility(8);
    this.prefixTextView.setId(R.id.textinput_prefix_text);
    this.prefixTextView.setLayoutParams((ViewGroup.LayoutParams)new LinearLayout.LayoutParams(-2, -2));
    this.prefixTextView.setAccessibilityLiveRegion(1);
    setPrefixTextAppearance(paramTintTypedArray.getResourceId(R.styleable.TextInputLayout_prefixTextAppearance, 0));
    if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_prefixTextColor))
      setPrefixTextColor(paramTintTypedArray.getColorStateList(R.styleable.TextInputLayout_prefixTextColor)); 
    setPrefixText(paramTintTypedArray.getText(R.styleable.TextInputLayout_prefixText));
  }
  
  private void initStartIconView(TintTypedArray paramTintTypedArray) {
    if (MaterialResources.isFontScaleAtLeast1_3(getContext()))
      ((ViewGroup.MarginLayoutParams)this.startIconView.getLayoutParams()).setMarginEnd(0); 
    setStartIconOnClickListener((View.OnClickListener)null);
    setStartIconOnLongClickListener((View.OnLongClickListener)null);
    if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_startIconTint))
      this.startIconTintList = MaterialResources.getColorStateList(getContext(), paramTintTypedArray, R.styleable.TextInputLayout_startIconTint); 
    if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_startIconTintMode))
      this.startIconTintMode = ViewUtils.parseTintMode(paramTintTypedArray.getInt(R.styleable.TextInputLayout_startIconTintMode, -1), null); 
    if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_startIconDrawable)) {
      setStartIconDrawable(paramTintTypedArray.getDrawable(R.styleable.TextInputLayout_startIconDrawable));
      if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_startIconContentDescription))
        setStartIconContentDescription(paramTintTypedArray.getText(R.styleable.TextInputLayout_startIconContentDescription)); 
      setStartIconCheckable(paramTintTypedArray.getBoolean(R.styleable.TextInputLayout_startIconCheckable, true));
    } 
    setStartIconMinSize(paramTintTypedArray.getDimensionPixelSize(R.styleable.TextInputLayout_startIconMinSize, getResources().getDimensionPixelSize(R.dimen.mtrl_min_touch_target_size)));
    if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_startIconScaleType))
      setStartIconScaleType(IconHelper.convertScaleType(paramTintTypedArray.getInt(R.styleable.TextInputLayout_startIconScaleType, -1))); 
  }
  
  private void updateVisibility() {
    byte b1;
    CharSequence charSequence = this.prefixText;
    byte b3 = 0;
    if (charSequence != null && !this.hintExpanded) {
      b1 = 0;
    } else {
      b1 = 8;
    } 
    byte b2 = b3;
    if (this.startIconView.getVisibility() != 0)
      if (b1 == 0) {
        b2 = b3;
      } else {
        b2 = 8;
      }  
    setVisibility(b2);
    this.prefixTextView.setVisibility(b1);
    this.textInputLayout.updateDummyDrawables();
  }
  
  CharSequence getPrefixText() {
    return this.prefixText;
  }
  
  ColorStateList getPrefixTextColor() {
    return this.prefixTextView.getTextColors();
  }
  
  int getPrefixTextStartOffset() {
    byte b;
    if (isStartIconVisible()) {
      b = this.startIconView.getMeasuredWidth() + ((ViewGroup.MarginLayoutParams)this.startIconView.getLayoutParams()).getMarginEnd();
    } else {
      b = 0;
    } 
    return getPaddingStart() + this.prefixTextView.getPaddingStart() + b;
  }
  
  TextView getPrefixTextView() {
    return this.prefixTextView;
  }
  
  CharSequence getStartIconContentDescription() {
    return this.startIconView.getContentDescription();
  }
  
  Drawable getStartIconDrawable() {
    return this.startIconView.getDrawable();
  }
  
  int getStartIconMinSize() {
    return this.startIconMinSize;
  }
  
  ImageView.ScaleType getStartIconScaleType() {
    return this.startIconScaleType;
  }
  
  boolean isStartIconCheckable() {
    return this.startIconView.isCheckable();
  }
  
  boolean isStartIconVisible() {
    boolean bool;
    if (this.startIconView.getVisibility() == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  void onHintStateChanged(boolean paramBoolean) {
    this.hintExpanded = paramBoolean;
    updateVisibility();
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    super.onMeasure(paramInt1, paramInt2);
    updatePrefixTextViewPadding();
  }
  
  void refreshStartIconDrawableState() {
    IconHelper.refreshIconDrawableState(this.textInputLayout, this.startIconView, this.startIconTintList);
  }
  
  void setPrefixText(CharSequence paramCharSequence) {
    CharSequence charSequence;
    if (TextUtils.isEmpty(paramCharSequence)) {
      charSequence = null;
    } else {
      charSequence = paramCharSequence;
    } 
    this.prefixText = charSequence;
    this.prefixTextView.setText(paramCharSequence);
    updateVisibility();
  }
  
  void setPrefixTextAppearance(int paramInt) {
    TextViewCompat.setTextAppearance(this.prefixTextView, paramInt);
  }
  
  void setPrefixTextColor(ColorStateList paramColorStateList) {
    this.prefixTextView.setTextColor(paramColorStateList);
  }
  
  void setStartIconCheckable(boolean paramBoolean) {
    this.startIconView.setCheckable(paramBoolean);
  }
  
  void setStartIconContentDescription(CharSequence paramCharSequence) {
    if (getStartIconContentDescription() != paramCharSequence)
      this.startIconView.setContentDescription(paramCharSequence); 
  }
  
  void setStartIconDrawable(Drawable paramDrawable) {
    this.startIconView.setImageDrawable(paramDrawable);
    if (paramDrawable != null) {
      IconHelper.applyIconTint(this.textInputLayout, this.startIconView, this.startIconTintList, this.startIconTintMode);
      setStartIconVisible(true);
      refreshStartIconDrawableState();
    } else {
      setStartIconVisible(false);
      setStartIconOnClickListener((View.OnClickListener)null);
      setStartIconOnLongClickListener((View.OnLongClickListener)null);
      setStartIconContentDescription((CharSequence)null);
    } 
  }
  
  void setStartIconMinSize(int paramInt) {
    if (paramInt >= 0) {
      if (paramInt != this.startIconMinSize) {
        this.startIconMinSize = paramInt;
        IconHelper.setIconMinSize(this.startIconView, paramInt);
      } 
      return;
    } 
    throw new IllegalArgumentException("startIconSize cannot be less than 0");
  }
  
  void setStartIconOnClickListener(View.OnClickListener paramOnClickListener) {
    IconHelper.setIconOnClickListener(this.startIconView, paramOnClickListener, this.startIconOnLongClickListener);
  }
  
  void setStartIconOnLongClickListener(View.OnLongClickListener paramOnLongClickListener) {
    this.startIconOnLongClickListener = paramOnLongClickListener;
    IconHelper.setIconOnLongClickListener(this.startIconView, paramOnLongClickListener);
  }
  
  void setStartIconScaleType(ImageView.ScaleType paramScaleType) {
    this.startIconScaleType = paramScaleType;
    IconHelper.setIconScaleType(this.startIconView, paramScaleType);
  }
  
  void setStartIconTintList(ColorStateList paramColorStateList) {
    if (this.startIconTintList != paramColorStateList) {
      this.startIconTintList = paramColorStateList;
      IconHelper.applyIconTint(this.textInputLayout, this.startIconView, paramColorStateList, this.startIconTintMode);
    } 
  }
  
  void setStartIconTintMode(PorterDuff.Mode paramMode) {
    if (this.startIconTintMode != paramMode) {
      this.startIconTintMode = paramMode;
      IconHelper.applyIconTint(this.textInputLayout, this.startIconView, this.startIconTintList, paramMode);
    } 
  }
  
  void setStartIconVisible(boolean paramBoolean) {
    if (isStartIconVisible() != paramBoolean) {
      byte b;
      CheckableImageButton checkableImageButton = this.startIconView;
      if (paramBoolean) {
        b = 0;
      } else {
        b = 8;
      } 
      checkableImageButton.setVisibility(b);
      updatePrefixTextViewPadding();
      updateVisibility();
    } 
  }
  
  void setupAccessibilityNodeInfo(AccessibilityNodeInfoCompat paramAccessibilityNodeInfoCompat) {
    if (this.prefixTextView.getVisibility() == 0) {
      paramAccessibilityNodeInfoCompat.setLabelFor((View)this.prefixTextView);
      paramAccessibilityNodeInfoCompat.setTraversalAfter((View)this.prefixTextView);
    } else {
      paramAccessibilityNodeInfoCompat.setTraversalAfter((View)this.startIconView);
    } 
  }
  
  void updatePrefixTextViewPadding() {
    int i;
    EditText editText = this.textInputLayout.editText;
    if (editText == null)
      return; 
    if (isStartIconVisible()) {
      i = 0;
    } else {
      i = editText.getPaddingStart();
    } 
    this.prefixTextView.setPaddingRelative(i, editText.getCompoundPaddingTop(), getContext().getResources().getDimensionPixelSize(R.dimen.material_input_text_to_prefix_suffix_padding), editText.getCompoundPaddingBottom());
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\textfield\StartCompoundLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */