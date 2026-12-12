package com.google.android.material.textfield;

import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.appcompat.widget.TintTypedArray;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.core.widget.TextViewCompat;
import com.google.android.material.R;
import com.google.android.material.internal.CheckableImageButton;
import com.google.android.material.internal.TextWatcherAdapter;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.resources.MaterialResources;
import java.util.Iterator;
import java.util.LinkedHashSet;

class EndCompoundLayout extends LinearLayout {
  private final AccessibilityManager accessibilityManager;
  
  private EditText editText;
  
  private final TextWatcher editTextWatcher = (TextWatcher)new TextWatcherAdapter() {
      final EndCompoundLayout this$0;
      
      public void afterTextChanged(Editable param1Editable) {
        EndCompoundLayout.this.getEndIconDelegate().afterEditTextChanged(param1Editable);
      }
      
      public void beforeTextChanged(CharSequence param1CharSequence, int param1Int1, int param1Int2, int param1Int3) {
        EndCompoundLayout.this.getEndIconDelegate().beforeEditTextChanged(param1CharSequence, param1Int1, param1Int2, param1Int3);
      }
    };
  
  private final LinkedHashSet<TextInputLayout.OnEndIconChangedListener> endIconChangedListeners = new LinkedHashSet<>();
  
  private final EndIconDelegates endIconDelegates;
  
  private final FrameLayout endIconFrame;
  
  private int endIconMinSize;
  
  private int endIconMode = 0;
  
  private View.OnLongClickListener endIconOnLongClickListener;
  
  private ImageView.ScaleType endIconScaleType;
  
  private ColorStateList endIconTintList;
  
  private PorterDuff.Mode endIconTintMode;
  
  private final CheckableImageButton endIconView;
  
  private View.OnLongClickListener errorIconOnLongClickListener;
  
  private ColorStateList errorIconTintList;
  
  private PorterDuff.Mode errorIconTintMode;
  
  private final CheckableImageButton errorIconView;
  
  private boolean hintExpanded;
  
  private final TextInputLayout.OnEditTextAttachedListener onEditTextAttachedListener;
  
  private CharSequence suffixText;
  
  private final TextView suffixTextView;
  
  final TextInputLayout textInputLayout;
  
  private AccessibilityManager.TouchExplorationStateChangeListener touchExplorationStateChangeListener;
  
  EndCompoundLayout(TextInputLayout paramTextInputLayout, TintTypedArray paramTintTypedArray) {
    super(paramTextInputLayout.getContext());
    TextInputLayout.OnEditTextAttachedListener onEditTextAttachedListener = new TextInputLayout.OnEditTextAttachedListener() {
        final EndCompoundLayout this$0;
        
        public void onEditTextAttached(TextInputLayout param1TextInputLayout) {
          if (EndCompoundLayout.this.editText == param1TextInputLayout.getEditText())
            return; 
          if (EndCompoundLayout.this.editText != null) {
            EndCompoundLayout.this.editText.removeTextChangedListener(EndCompoundLayout.this.editTextWatcher);
            if (EndCompoundLayout.this.editText.getOnFocusChangeListener() == EndCompoundLayout.this.getEndIconDelegate().getOnEditTextFocusChangeListener())
              EndCompoundLayout.this.editText.setOnFocusChangeListener(null); 
          } 
          EndCompoundLayout.access$002(EndCompoundLayout.this, param1TextInputLayout.getEditText());
          if (EndCompoundLayout.this.editText != null)
            EndCompoundLayout.this.editText.addTextChangedListener(EndCompoundLayout.this.editTextWatcher); 
          EndCompoundLayout.this.getEndIconDelegate().onEditTextAttached(EndCompoundLayout.this.editText);
          EndCompoundLayout endCompoundLayout = EndCompoundLayout.this;
          endCompoundLayout.setOnFocusChangeListenersIfNeeded(endCompoundLayout.getEndIconDelegate());
        }
      };
    this.onEditTextAttachedListener = onEditTextAttachedListener;
    this.accessibilityManager = (AccessibilityManager)getContext().getSystemService("accessibility");
    this.textInputLayout = paramTextInputLayout;
    setVisibility(8);
    setOrientation(0);
    setLayoutParams((ViewGroup.LayoutParams)new FrameLayout.LayoutParams(-2, -1, 8388613));
    FrameLayout frameLayout = new FrameLayout(getContext());
    this.endIconFrame = frameLayout;
    frameLayout.setVisibility(8);
    frameLayout.setLayoutParams((ViewGroup.LayoutParams)new LinearLayout.LayoutParams(-2, -1));
    LayoutInflater layoutInflater = LayoutInflater.from(getContext());
    CheckableImageButton checkableImageButton1 = createIconView((ViewGroup)this, layoutInflater, R.id.text_input_error_icon);
    this.errorIconView = checkableImageButton1;
    CheckableImageButton checkableImageButton2 = createIconView((ViewGroup)frameLayout, layoutInflater, R.id.text_input_end_icon);
    this.endIconView = checkableImageButton2;
    this.endIconDelegates = new EndIconDelegates(this, paramTintTypedArray);
    AppCompatTextView appCompatTextView = new AppCompatTextView(getContext());
    this.suffixTextView = (TextView)appCompatTextView;
    initErrorIconView(paramTintTypedArray);
    initEndIconView(paramTintTypedArray);
    initSuffixTextView(paramTintTypedArray);
    frameLayout.addView((View)checkableImageButton2);
    addView((View)appCompatTextView);
    addView((View)frameLayout);
    addView((View)checkableImageButton1);
    paramTextInputLayout.addOnEditTextAttachedListener(onEditTextAttachedListener);
    addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
          final EndCompoundLayout this$0;
          
          public void onViewAttachedToWindow(View param1View) {
            EndCompoundLayout.this.addTouchExplorationStateChangeListenerIfNeeded();
          }
          
          public void onViewDetachedFromWindow(View param1View) {
            EndCompoundLayout.this.removeTouchExplorationStateChangeListenerIfNeeded();
          }
        });
  }
  
  private void addTouchExplorationStateChangeListenerIfNeeded() {
    if (this.touchExplorationStateChangeListener != null && this.accessibilityManager != null && isAttachedToWindow())
      this.accessibilityManager.addTouchExplorationStateChangeListener(this.touchExplorationStateChangeListener); 
  }
  
  private CheckableImageButton createIconView(ViewGroup paramViewGroup, LayoutInflater paramLayoutInflater, int paramInt) {
    CheckableImageButton checkableImageButton = (CheckableImageButton)paramLayoutInflater.inflate(R.layout.design_text_input_end_icon, paramViewGroup, false);
    checkableImageButton.setId(paramInt);
    IconHelper.setCompatRippleBackgroundIfNeeded(checkableImageButton);
    if (MaterialResources.isFontScaleAtLeast1_3(getContext()))
      ((ViewGroup.MarginLayoutParams)checkableImageButton.getLayoutParams()).setMarginStart(0); 
    return checkableImageButton;
  }
  
  private void dispatchOnEndIconChanged(int paramInt) {
    Iterator<TextInputLayout.OnEndIconChangedListener> iterator = this.endIconChangedListeners.iterator();
    while (iterator.hasNext())
      ((TextInputLayout.OnEndIconChangedListener)iterator.next()).onEndIconChanged(this.textInputLayout, paramInt); 
  }
  
  private int getIconResId(EndIconDelegate paramEndIconDelegate) {
    int j = this.endIconDelegates.customEndIconDrawableId;
    int i = j;
    if (j == 0)
      i = paramEndIconDelegate.getIconDrawableResId(); 
    return i;
  }
  
  private void initEndIconView(TintTypedArray paramTintTypedArray) {
    if (!paramTintTypedArray.hasValue(R.styleable.TextInputLayout_passwordToggleEnabled)) {
      if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_endIconTint))
        this.endIconTintList = MaterialResources.getColorStateList(getContext(), paramTintTypedArray, R.styleable.TextInputLayout_endIconTint); 
      if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_endIconTintMode))
        this.endIconTintMode = ViewUtils.parseTintMode(paramTintTypedArray.getInt(R.styleable.TextInputLayout_endIconTintMode, -1), null); 
    } 
    if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_endIconMode)) {
      setEndIconMode(paramTintTypedArray.getInt(R.styleable.TextInputLayout_endIconMode, 0));
      if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_endIconContentDescription))
        setEndIconContentDescription(paramTintTypedArray.getText(R.styleable.TextInputLayout_endIconContentDescription)); 
      setEndIconCheckable(paramTintTypedArray.getBoolean(R.styleable.TextInputLayout_endIconCheckable, true));
    } else if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_passwordToggleEnabled)) {
      if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_passwordToggleTint))
        this.endIconTintList = MaterialResources.getColorStateList(getContext(), paramTintTypedArray, R.styleable.TextInputLayout_passwordToggleTint); 
      if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_passwordToggleTintMode))
        this.endIconTintMode = ViewUtils.parseTintMode(paramTintTypedArray.getInt(R.styleable.TextInputLayout_passwordToggleTintMode, -1), null); 
      setEndIconMode(paramTintTypedArray.getBoolean(R.styleable.TextInputLayout_passwordToggleEnabled, false));
      setEndIconContentDescription(paramTintTypedArray.getText(R.styleable.TextInputLayout_passwordToggleContentDescription));
    } 
    setEndIconMinSize(paramTintTypedArray.getDimensionPixelSize(R.styleable.TextInputLayout_endIconMinSize, getResources().getDimensionPixelSize(R.dimen.mtrl_min_touch_target_size)));
    if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_endIconScaleType))
      setEndIconScaleType(IconHelper.convertScaleType(paramTintTypedArray.getInt(R.styleable.TextInputLayout_endIconScaleType, -1))); 
  }
  
  private void initErrorIconView(TintTypedArray paramTintTypedArray) {
    if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_errorIconTint))
      this.errorIconTintList = MaterialResources.getColorStateList(getContext(), paramTintTypedArray, R.styleable.TextInputLayout_errorIconTint); 
    if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_errorIconTintMode))
      this.errorIconTintMode = ViewUtils.parseTintMode(paramTintTypedArray.getInt(R.styleable.TextInputLayout_errorIconTintMode, -1), null); 
    if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_errorIconDrawable))
      setErrorIconDrawable(paramTintTypedArray.getDrawable(R.styleable.TextInputLayout_errorIconDrawable)); 
    this.errorIconView.setContentDescription(getResources().getText(R.string.error_icon_content_description));
    this.errorIconView.setImportantForAccessibility(2);
    this.errorIconView.setClickable(false);
    this.errorIconView.setPressable(false);
    this.errorIconView.setCheckable(false);
    this.errorIconView.setFocusable(false);
  }
  
  private void initSuffixTextView(TintTypedArray paramTintTypedArray) {
    this.suffixTextView.setVisibility(8);
    this.suffixTextView.setId(R.id.textinput_suffix_text);
    this.suffixTextView.setLayoutParams((ViewGroup.LayoutParams)new LinearLayout.LayoutParams(-2, -2, 80.0F));
    this.suffixTextView.setAccessibilityLiveRegion(1);
    setSuffixTextAppearance(paramTintTypedArray.getResourceId(R.styleable.TextInputLayout_suffixTextAppearance, 0));
    if (paramTintTypedArray.hasValue(R.styleable.TextInputLayout_suffixTextColor))
      setSuffixTextColor(paramTintTypedArray.getColorStateList(R.styleable.TextInputLayout_suffixTextColor)); 
    setSuffixText(paramTintTypedArray.getText(R.styleable.TextInputLayout_suffixText));
  }
  
  private void removeTouchExplorationStateChangeListenerIfNeeded() {
    AccessibilityManager.TouchExplorationStateChangeListener touchExplorationStateChangeListener = this.touchExplorationStateChangeListener;
    if (touchExplorationStateChangeListener != null) {
      AccessibilityManager accessibilityManager = this.accessibilityManager;
      if (accessibilityManager != null)
        accessibilityManager.removeTouchExplorationStateChangeListener(touchExplorationStateChangeListener); 
    } 
  }
  
  private void setOnFocusChangeListenersIfNeeded(EndIconDelegate paramEndIconDelegate) {
    if (this.editText == null)
      return; 
    if (paramEndIconDelegate.getOnEditTextFocusChangeListener() != null)
      this.editText.setOnFocusChangeListener(paramEndIconDelegate.getOnEditTextFocusChangeListener()); 
    if (paramEndIconDelegate.getOnIconViewFocusChangeListener() != null)
      this.endIconView.setOnFocusChangeListener(paramEndIconDelegate.getOnIconViewFocusChangeListener()); 
  }
  
  private void setUpDelegate(EndIconDelegate paramEndIconDelegate) {
    paramEndIconDelegate.setUp();
    this.touchExplorationStateChangeListener = paramEndIconDelegate.getTouchExplorationStateChangeListener();
    addTouchExplorationStateChangeListenerIfNeeded();
  }
  
  private void tearDownDelegate(EndIconDelegate paramEndIconDelegate) {
    removeTouchExplorationStateChangeListenerIfNeeded();
    this.touchExplorationStateChangeListener = null;
    paramEndIconDelegate.tearDown();
  }
  
  private void tintEndIconOnError(boolean paramBoolean) {
    if (paramBoolean && getEndIconDrawable() != null) {
      Drawable drawable = DrawableCompat.wrap(getEndIconDrawable()).mutate();
      drawable.setTint(this.textInputLayout.getErrorCurrentTextColors());
      this.endIconView.setImageDrawable(drawable);
    } else {
      IconHelper.applyIconTint(this.textInputLayout, this.endIconView, this.endIconTintList, this.endIconTintMode);
    } 
  }
  
  private void updateEndLayoutVisibility() {
    byte b;
    FrameLayout frameLayout = this.endIconFrame;
    int i = this.endIconView.getVisibility();
    boolean bool = false;
    if (i == 0 && !isErrorIconVisible()) {
      i = 0;
    } else {
      i = 8;
    } 
    frameLayout.setVisibility(i);
    if (this.suffixText != null && !this.hintExpanded) {
      b = 0;
    } else {
      b = 8;
    } 
    i = bool;
    if (!isEndIconVisible()) {
      i = bool;
      if (!isErrorIconVisible())
        if (b == 0) {
          i = bool;
        } else {
          i = 8;
        }  
    } 
    setVisibility(i);
  }
  
  private void updateErrorIconVisibility() {
    byte b1;
    Drawable drawable = getErrorIconDrawable();
    byte b2 = 0;
    if (drawable != null && this.textInputLayout.isErrorEnabled() && this.textInputLayout.shouldShowError()) {
      b1 = 1;
    } else {
      b1 = 0;
    } 
    CheckableImageButton checkableImageButton = this.errorIconView;
    if (b1) {
      b1 = b2;
    } else {
      b1 = 8;
    } 
    checkableImageButton.setVisibility(b1);
    updateEndLayoutVisibility();
    updateSuffixTextViewPadding();
    if (!hasEndIcon())
      this.textInputLayout.updateDummyDrawables(); 
  }
  
  private void updateSuffixTextVisibility() {
    byte b;
    int i = this.suffixTextView.getVisibility();
    CharSequence charSequence = this.suffixText;
    boolean bool = false;
    if (charSequence != null && !this.hintExpanded) {
      b = 0;
    } else {
      b = 8;
    } 
    if (i != b) {
      EndIconDelegate endIconDelegate = getEndIconDelegate();
      if (b == 0)
        bool = true; 
      endIconDelegate.onSuffixVisibilityChanged(bool);
    } 
    updateEndLayoutVisibility();
    this.suffixTextView.setVisibility(b);
    this.textInputLayout.updateDummyDrawables();
  }
  
  void addOnEndIconChangedListener(TextInputLayout.OnEndIconChangedListener paramOnEndIconChangedListener) {
    this.endIconChangedListeners.add(paramOnEndIconChangedListener);
  }
  
  void checkEndIcon() {
    this.endIconView.performClick();
    this.endIconView.jumpDrawablesToCurrentState();
  }
  
  void clearOnEndIconChangedListeners() {
    this.endIconChangedListeners.clear();
  }
  
  CheckableImageButton getCurrentEndIconView() {
    return isErrorIconVisible() ? this.errorIconView : ((hasEndIcon() && isEndIconVisible()) ? this.endIconView : null);
  }
  
  CharSequence getEndIconContentDescription() {
    return this.endIconView.getContentDescription();
  }
  
  EndIconDelegate getEndIconDelegate() {
    return this.endIconDelegates.get(this.endIconMode);
  }
  
  Drawable getEndIconDrawable() {
    return this.endIconView.getDrawable();
  }
  
  int getEndIconMinSize() {
    return this.endIconMinSize;
  }
  
  int getEndIconMode() {
    return this.endIconMode;
  }
  
  ImageView.ScaleType getEndIconScaleType() {
    return this.endIconScaleType;
  }
  
  CheckableImageButton getEndIconView() {
    return this.endIconView;
  }
  
  Drawable getErrorIconDrawable() {
    return this.errorIconView.getDrawable();
  }
  
  CharSequence getPasswordVisibilityToggleContentDescription() {
    return this.endIconView.getContentDescription();
  }
  
  Drawable getPasswordVisibilityToggleDrawable() {
    return this.endIconView.getDrawable();
  }
  
  CharSequence getSuffixText() {
    return this.suffixText;
  }
  
  ColorStateList getSuffixTextColor() {
    return this.suffixTextView.getTextColors();
  }
  
  int getSuffixTextEndOffset() {
    if (isEndIconVisible() || isErrorIconVisible()) {
      int i = this.endIconView.getMeasuredWidth() + ((ViewGroup.MarginLayoutParams)this.endIconView.getLayoutParams()).getMarginStart();
      return getPaddingEnd() + this.suffixTextView.getPaddingEnd() + i;
    } 
    byte b = 0;
    return getPaddingEnd() + this.suffixTextView.getPaddingEnd() + b;
  }
  
  TextView getSuffixTextView() {
    return this.suffixTextView;
  }
  
  boolean hasEndIcon() {
    boolean bool;
    if (this.endIconMode != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  boolean isEndIconCheckable() {
    return this.endIconView.isCheckable();
  }
  
  boolean isEndIconChecked() {
    boolean bool;
    if (hasEndIcon() && this.endIconView.isChecked()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  boolean isEndIconVisible() {
    boolean bool;
    if (this.endIconFrame.getVisibility() == 0 && this.endIconView.getVisibility() == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  boolean isErrorIconVisible() {
    boolean bool;
    if (this.errorIconView.getVisibility() == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  boolean isPasswordVisibilityToggleEnabled() {
    int i = this.endIconMode;
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  void onHintStateChanged(boolean paramBoolean) {
    this.hintExpanded = paramBoolean;
    updateSuffixTextVisibility();
  }
  
  void onTextInputBoxStateUpdated() {
    updateErrorIconVisibility();
    refreshErrorIconDrawableState();
    refreshEndIconDrawableState();
    if (getEndIconDelegate().shouldTintIconOnError())
      tintEndIconOnError(this.textInputLayout.shouldShowError()); 
  }
  
  void refreshEndIconDrawableState() {
    IconHelper.refreshIconDrawableState(this.textInputLayout, this.endIconView, this.endIconTintList);
  }
  
  void refreshErrorIconDrawableState() {
    IconHelper.refreshIconDrawableState(this.textInputLayout, this.errorIconView, this.errorIconTintList);
  }
  
  void refreshIconState(boolean paramBoolean) {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual getEndIconDelegate : ()Lcom/google/android/material/textfield/EndIconDelegate;
    //   4: astore #5
    //   6: aload #5
    //   8: invokevirtual isIconCheckable : ()Z
    //   11: istore #4
    //   13: iconst_1
    //   14: istore_3
    //   15: iload #4
    //   17: ifeq -> 55
    //   20: aload_0
    //   21: getfield endIconView : Lcom/google/android/material/internal/CheckableImageButton;
    //   24: invokevirtual isChecked : ()Z
    //   27: istore #4
    //   29: iload #4
    //   31: aload #5
    //   33: invokevirtual isIconChecked : ()Z
    //   36: if_icmpeq -> 55
    //   39: aload_0
    //   40: getfield endIconView : Lcom/google/android/material/internal/CheckableImageButton;
    //   43: iload #4
    //   45: iconst_1
    //   46: ixor
    //   47: invokevirtual setChecked : (Z)V
    //   50: iconst_1
    //   51: istore_2
    //   52: goto -> 57
    //   55: iconst_0
    //   56: istore_2
    //   57: aload #5
    //   59: invokevirtual isIconActivable : ()Z
    //   62: ifeq -> 97
    //   65: aload_0
    //   66: getfield endIconView : Lcom/google/android/material/internal/CheckableImageButton;
    //   69: invokevirtual isActivated : ()Z
    //   72: istore #4
    //   74: iload #4
    //   76: aload #5
    //   78: invokevirtual isIconActivated : ()Z
    //   81: if_icmpeq -> 97
    //   84: aload_0
    //   85: iload #4
    //   87: iconst_1
    //   88: ixor
    //   89: invokevirtual setEndIconActivated : (Z)V
    //   92: iload_3
    //   93: istore_2
    //   94: goto -> 97
    //   97: iload_1
    //   98: ifne -> 105
    //   101: iload_2
    //   102: ifeq -> 109
    //   105: aload_0
    //   106: invokevirtual refreshEndIconDrawableState : ()V
    //   109: return
  }
  
  void removeOnEndIconChangedListener(TextInputLayout.OnEndIconChangedListener paramOnEndIconChangedListener) {
    this.endIconChangedListeners.remove(paramOnEndIconChangedListener);
  }
  
  void setEndIconActivated(boolean paramBoolean) {
    this.endIconView.setActivated(paramBoolean);
  }
  
  void setEndIconCheckable(boolean paramBoolean) {
    this.endIconView.setCheckable(paramBoolean);
  }
  
  void setEndIconContentDescription(int paramInt) {
    CharSequence charSequence;
    if (paramInt != 0) {
      charSequence = getResources().getText(paramInt);
    } else {
      charSequence = null;
    } 
    setEndIconContentDescription(charSequence);
  }
  
  void setEndIconContentDescription(CharSequence paramCharSequence) {
    if (getEndIconContentDescription() != paramCharSequence)
      this.endIconView.setContentDescription(paramCharSequence); 
  }
  
  void setEndIconDrawable(int paramInt) {
    Drawable drawable;
    if (paramInt != 0) {
      drawable = AppCompatResources.getDrawable(getContext(), paramInt);
    } else {
      drawable = null;
    } 
    setEndIconDrawable(drawable);
  }
  
  void setEndIconDrawable(Drawable paramDrawable) {
    this.endIconView.setImageDrawable(paramDrawable);
    if (paramDrawable != null) {
      IconHelper.applyIconTint(this.textInputLayout, this.endIconView, this.endIconTintList, this.endIconTintMode);
      refreshEndIconDrawableState();
    } 
  }
  
  void setEndIconMinSize(int paramInt) {
    if (paramInt >= 0) {
      if (paramInt != this.endIconMinSize) {
        this.endIconMinSize = paramInt;
        IconHelper.setIconMinSize(this.endIconView, paramInt);
        IconHelper.setIconMinSize(this.errorIconView, paramInt);
      } 
      return;
    } 
    throw new IllegalArgumentException("endIconSize cannot be less than 0");
  }
  
  void setEndIconMode(int paramInt) {
    boolean bool;
    if (this.endIconMode == paramInt)
      return; 
    tearDownDelegate(getEndIconDelegate());
    int i = this.endIconMode;
    this.endIconMode = paramInt;
    dispatchOnEndIconChanged(i);
    if (paramInt != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    setEndIconVisible(bool);
    EndIconDelegate endIconDelegate = getEndIconDelegate();
    setEndIconDrawable(getIconResId(endIconDelegate));
    setEndIconContentDescription(endIconDelegate.getIconContentDescriptionResId());
    setEndIconCheckable(endIconDelegate.isIconCheckable());
    if (endIconDelegate.isBoxBackgroundModeSupported(this.textInputLayout.getBoxBackgroundMode())) {
      setUpDelegate(endIconDelegate);
      setEndIconOnClickListener(endIconDelegate.getOnIconClickListener());
      EditText editText = this.editText;
      if (editText != null) {
        endIconDelegate.onEditTextAttached(editText);
        setOnFocusChangeListenersIfNeeded(endIconDelegate);
      } 
      IconHelper.applyIconTint(this.textInputLayout, this.endIconView, this.endIconTintList, this.endIconTintMode);
      refreshIconState(true);
      return;
    } 
    throw new IllegalStateException("The current box background mode " + this.textInputLayout.getBoxBackgroundMode() + " is not supported by the end icon mode " + paramInt);
  }
  
  void setEndIconOnClickListener(View.OnClickListener paramOnClickListener) {
    IconHelper.setIconOnClickListener(this.endIconView, paramOnClickListener, this.endIconOnLongClickListener);
  }
  
  void setEndIconOnLongClickListener(View.OnLongClickListener paramOnLongClickListener) {
    this.endIconOnLongClickListener = paramOnLongClickListener;
    IconHelper.setIconOnLongClickListener(this.endIconView, paramOnLongClickListener);
  }
  
  void setEndIconScaleType(ImageView.ScaleType paramScaleType) {
    this.endIconScaleType = paramScaleType;
    IconHelper.setIconScaleType(this.endIconView, paramScaleType);
    IconHelper.setIconScaleType(this.errorIconView, paramScaleType);
  }
  
  void setEndIconTintList(ColorStateList paramColorStateList) {
    if (this.endIconTintList != paramColorStateList) {
      this.endIconTintList = paramColorStateList;
      IconHelper.applyIconTint(this.textInputLayout, this.endIconView, paramColorStateList, this.endIconTintMode);
    } 
  }
  
  void setEndIconTintMode(PorterDuff.Mode paramMode) {
    if (this.endIconTintMode != paramMode) {
      this.endIconTintMode = paramMode;
      IconHelper.applyIconTint(this.textInputLayout, this.endIconView, this.endIconTintList, paramMode);
    } 
  }
  
  void setEndIconVisible(boolean paramBoolean) {
    if (isEndIconVisible() != paramBoolean) {
      byte b;
      CheckableImageButton checkableImageButton = this.endIconView;
      if (paramBoolean) {
        b = 0;
      } else {
        b = 8;
      } 
      checkableImageButton.setVisibility(b);
      updateEndLayoutVisibility();
      updateSuffixTextViewPadding();
      this.textInputLayout.updateDummyDrawables();
    } 
  }
  
  void setErrorIconDrawable(int paramInt) {
    Drawable drawable;
    if (paramInt != 0) {
      drawable = AppCompatResources.getDrawable(getContext(), paramInt);
    } else {
      drawable = null;
    } 
    setErrorIconDrawable(drawable);
    refreshErrorIconDrawableState();
  }
  
  void setErrorIconDrawable(Drawable paramDrawable) {
    this.errorIconView.setImageDrawable(paramDrawable);
    updateErrorIconVisibility();
    IconHelper.applyIconTint(this.textInputLayout, this.errorIconView, this.errorIconTintList, this.errorIconTintMode);
  }
  
  void setErrorIconOnClickListener(View.OnClickListener paramOnClickListener) {
    IconHelper.setIconOnClickListener(this.errorIconView, paramOnClickListener, this.errorIconOnLongClickListener);
  }
  
  void setErrorIconOnLongClickListener(View.OnLongClickListener paramOnLongClickListener) {
    this.errorIconOnLongClickListener = paramOnLongClickListener;
    IconHelper.setIconOnLongClickListener(this.errorIconView, paramOnLongClickListener);
  }
  
  void setErrorIconTintList(ColorStateList paramColorStateList) {
    if (this.errorIconTintList != paramColorStateList) {
      this.errorIconTintList = paramColorStateList;
      IconHelper.applyIconTint(this.textInputLayout, this.errorIconView, paramColorStateList, this.errorIconTintMode);
    } 
  }
  
  void setErrorIconTintMode(PorterDuff.Mode paramMode) {
    if (this.errorIconTintMode != paramMode) {
      this.errorIconTintMode = paramMode;
      IconHelper.applyIconTint(this.textInputLayout, this.errorIconView, this.errorIconTintList, paramMode);
    } 
  }
  
  void setPasswordVisibilityToggleContentDescription(int paramInt) {
    CharSequence charSequence;
    if (paramInt != 0) {
      charSequence = getResources().getText(paramInt);
    } else {
      charSequence = null;
    } 
    setPasswordVisibilityToggleContentDescription(charSequence);
  }
  
  void setPasswordVisibilityToggleContentDescription(CharSequence paramCharSequence) {
    this.endIconView.setContentDescription(paramCharSequence);
  }
  
  void setPasswordVisibilityToggleDrawable(int paramInt) {
    Drawable drawable;
    if (paramInt != 0) {
      drawable = AppCompatResources.getDrawable(getContext(), paramInt);
    } else {
      drawable = null;
    } 
    setPasswordVisibilityToggleDrawable(drawable);
  }
  
  void setPasswordVisibilityToggleDrawable(Drawable paramDrawable) {
    this.endIconView.setImageDrawable(paramDrawable);
  }
  
  void setPasswordVisibilityToggleEnabled(boolean paramBoolean) {
    if (paramBoolean && this.endIconMode != 1) {
      setEndIconMode(1);
    } else if (!paramBoolean) {
      setEndIconMode(0);
    } 
  }
  
  void setPasswordVisibilityToggleTintList(ColorStateList paramColorStateList) {
    this.endIconTintList = paramColorStateList;
    IconHelper.applyIconTint(this.textInputLayout, this.endIconView, paramColorStateList, this.endIconTintMode);
  }
  
  void setPasswordVisibilityToggleTintMode(PorterDuff.Mode paramMode) {
    this.endIconTintMode = paramMode;
    IconHelper.applyIconTint(this.textInputLayout, this.endIconView, this.endIconTintList, paramMode);
  }
  
  void setSuffixText(CharSequence paramCharSequence) {
    CharSequence charSequence;
    if (TextUtils.isEmpty(paramCharSequence)) {
      charSequence = null;
    } else {
      charSequence = paramCharSequence;
    } 
    this.suffixText = charSequence;
    this.suffixTextView.setText(paramCharSequence);
    updateSuffixTextVisibility();
  }
  
  void setSuffixTextAppearance(int paramInt) {
    TextViewCompat.setTextAppearance(this.suffixTextView, paramInt);
  }
  
  void setSuffixTextColor(ColorStateList paramColorStateList) {
    this.suffixTextView.setTextColor(paramColorStateList);
  }
  
  void togglePasswordVisibilityToggle(boolean paramBoolean) {
    if (this.endIconMode == 1) {
      this.endIconView.performClick();
      if (paramBoolean)
        this.endIconView.jumpDrawablesToCurrentState(); 
    } 
  }
  
  void updateSuffixTextViewPadding() {
    int i;
    if (this.textInputLayout.editText == null)
      return; 
    if (isEndIconVisible() || isErrorIconVisible()) {
      i = 0;
    } else {
      i = this.textInputLayout.editText.getPaddingEnd();
    } 
    this.suffixTextView.setPaddingRelative(getContext().getResources().getDimensionPixelSize(R.dimen.material_input_text_to_prefix_suffix_padding), this.textInputLayout.editText.getPaddingTop(), i, this.textInputLayout.editText.getPaddingBottom());
  }
  
  private static class EndIconDelegates {
    private final int customEndIconDrawableId;
    
    private final SparseArray<EndIconDelegate> delegates = new SparseArray();
    
    private final EndCompoundLayout endLayout;
    
    private final int passwordIconDrawableId;
    
    EndIconDelegates(EndCompoundLayout param1EndCompoundLayout, TintTypedArray param1TintTypedArray) {
      this.endLayout = param1EndCompoundLayout;
      this.customEndIconDrawableId = param1TintTypedArray.getResourceId(R.styleable.TextInputLayout_endIconDrawable, 0);
      this.passwordIconDrawableId = param1TintTypedArray.getResourceId(R.styleable.TextInputLayout_passwordToggleDrawable, 0);
    }
    
    private EndIconDelegate create(int param1Int) {
      if (param1Int != -1) {
        if (param1Int != 0) {
          if (param1Int != 1) {
            if (param1Int != 2) {
              if (param1Int == 3)
                return new DropdownMenuEndIconDelegate(this.endLayout); 
              throw new IllegalArgumentException("Invalid end icon mode: " + param1Int);
            } 
            return new ClearTextEndIconDelegate(this.endLayout);
          } 
          return new PasswordToggleEndIconDelegate(this.endLayout, this.passwordIconDrawableId);
        } 
        return new NoEndIconDelegate(this.endLayout);
      } 
      return new CustomEndIconDelegate(this.endLayout);
    }
    
    EndIconDelegate get(int param1Int) {
      EndIconDelegate endIconDelegate2 = (EndIconDelegate)this.delegates.get(param1Int);
      EndIconDelegate endIconDelegate1 = endIconDelegate2;
      if (endIconDelegate2 == null) {
        endIconDelegate1 = create(param1Int);
        this.delegates.append(param1Int, endIconDelegate1);
      } 
      return endIconDelegate1;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\textfield\EndCompoundLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */