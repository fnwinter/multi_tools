package com.google.android.material.checkbox;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.AnimatedStateListDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.autofill.AutofillManager;
import android.widget.CompoundButton;
import androidx.appcompat.R;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.appcompat.widget.AppCompatCheckBox;
import androidx.appcompat.widget.TintTypedArray;
import androidx.core.widget.CompoundButtonCompat;
import androidx.vectordrawable.graphics.drawable.Animatable2Compat;
import androidx.vectordrawable.graphics.drawable.AnimatedVectorDrawableCompat;
import com.google.android.material.R;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.drawable.DrawableUtils;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.Iterator;
import java.util.LinkedHashSet;

public class MaterialCheckBox extends AppCompatCheckBox {
  private static final int[][] CHECKBOX_STATES;
  
  private static final int DEF_STYLE_RES = R.style.Widget_MaterialComponents_CompoundButton_CheckBox;
  
  private static final int[] ERROR_STATE_SET;
  
  private static final int FRAMEWORK_BUTTON_DRAWABLE_RES_ID;
  
  private static final int[] INDETERMINATE_STATE_SET = new int[] { R.attr.state_indeterminate };
  
  public static final int STATE_CHECKED = 1;
  
  public static final int STATE_INDETERMINATE = 2;
  
  public static final int STATE_UNCHECKED = 0;
  
  private boolean broadcasting;
  
  private Drawable buttonDrawable;
  
  private Drawable buttonIconDrawable;
  
  ColorStateList buttonIconTintList;
  
  private PorterDuff.Mode buttonIconTintMode;
  
  ColorStateList buttonTintList;
  
  private boolean centerIfNoTextEnabled;
  
  private int checkedState;
  
  private int[] currentStateChecked;
  
  private CharSequence customStateDescription;
  
  private CharSequence errorAccessibilityLabel;
  
  private boolean errorShown;
  
  private ColorStateList materialThemeColorsTintList;
  
  private CompoundButton.OnCheckedChangeListener onCheckedChangeListener;
  
  private final LinkedHashSet<OnCheckedStateChangedListener> onCheckedStateChangedListeners = new LinkedHashSet<>();
  
  private final LinkedHashSet<OnErrorChangedListener> onErrorChangedListeners = new LinkedHashSet<>();
  
  private final AnimatedVectorDrawableCompat transitionToUnchecked = AnimatedVectorDrawableCompat.create(getContext(), R.drawable.mtrl_checkbox_button_checked_unchecked);
  
  private final Animatable2Compat.AnimationCallback transitionToUncheckedCallback = new Animatable2Compat.AnimationCallback() {
      final MaterialCheckBox this$0;
      
      public void onAnimationEnd(Drawable param1Drawable) {
        super.onAnimationEnd(param1Drawable);
        if (MaterialCheckBox.this.buttonTintList != null)
          param1Drawable.setTintList(MaterialCheckBox.this.buttonTintList); 
      }
      
      public void onAnimationStart(Drawable param1Drawable) {
        super.onAnimationStart(param1Drawable);
        if (MaterialCheckBox.this.buttonTintList != null)
          param1Drawable.setTint(MaterialCheckBox.this.buttonTintList.getColorForState(MaterialCheckBox.this.currentStateChecked, MaterialCheckBox.this.buttonTintList.getDefaultColor())); 
      }
    };
  
  private boolean useMaterialThemeColors;
  
  private boolean usingMaterialButtonDrawable;
  
  static {
    ERROR_STATE_SET = new int[] { R.attr.state_error };
    int[] arrayOfInt1 = { 16842910, R.attr.state_error };
    int[] arrayOfInt3 = { 16842910, -16842912 };
    int[] arrayOfInt4 = { -16842910, 16842912 };
    int[] arrayOfInt2 = { -16842910, -16842912 };
    CHECKBOX_STATES = new int[][] { arrayOfInt1, { 16842910, 16842912 }, arrayOfInt3, arrayOfInt4, arrayOfInt2 };
    FRAMEWORK_BUTTON_DRAWABLE_RES_ID = Resources.getSystem().getIdentifier("btn_check_material_anim", "drawable", "android");
  }
  
  public MaterialCheckBox(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public MaterialCheckBox(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.checkboxStyle);
  }
  
  public MaterialCheckBox(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, i), paramAttributeSet, paramInt);
    paramContext = getContext();
    this.buttonDrawable = CompoundButtonCompat.getButtonDrawable((CompoundButton)this);
    this.buttonTintList = getSuperButtonTintList();
    setSupportButtonTintList(null);
    TintTypedArray tintTypedArray = ThemeEnforcement.obtainTintedStyledAttributes(paramContext, paramAttributeSet, R.styleable.MaterialCheckBox, paramInt, i, new int[0]);
    this.buttonIconDrawable = tintTypedArray.getDrawable(R.styleable.MaterialCheckBox_buttonIcon);
    if (this.buttonDrawable != null && ThemeEnforcement.isMaterial3Theme(paramContext) && isButtonDrawableLegacy(tintTypedArray)) {
      super.setButtonDrawable(null);
      this.buttonDrawable = AppCompatResources.getDrawable(paramContext, R.drawable.mtrl_checkbox_button);
      this.usingMaterialButtonDrawable = true;
      if (this.buttonIconDrawable == null)
        this.buttonIconDrawable = AppCompatResources.getDrawable(paramContext, R.drawable.mtrl_checkbox_button_icon); 
    } 
    this.buttonIconTintList = MaterialResources.getColorStateList(paramContext, tintTypedArray, R.styleable.MaterialCheckBox_buttonIconTint);
    this.buttonIconTintMode = ViewUtils.parseTintMode(tintTypedArray.getInt(R.styleable.MaterialCheckBox_buttonIconTintMode, -1), PorterDuff.Mode.SRC_IN);
    this.useMaterialThemeColors = tintTypedArray.getBoolean(R.styleable.MaterialCheckBox_useMaterialThemeColors, false);
    this.centerIfNoTextEnabled = tintTypedArray.getBoolean(R.styleable.MaterialCheckBox_centerIfNoTextEnabled, true);
    this.errorShown = tintTypedArray.getBoolean(R.styleable.MaterialCheckBox_errorShown, false);
    this.errorAccessibilityLabel = tintTypedArray.getText(R.styleable.MaterialCheckBox_errorAccessibilityLabel);
    if (tintTypedArray.hasValue(R.styleable.MaterialCheckBox_checkedState))
      setCheckedState(tintTypedArray.getInt(R.styleable.MaterialCheckBox_checkedState, 0)); 
    tintTypedArray.recycle();
    refreshButtonDrawable();
  }
  
  private String getButtonStateDescription() {
    int i = this.checkedState;
    return (i == 1) ? getResources().getString(R.string.mtrl_checkbox_state_description_checked) : ((i == 0) ? getResources().getString(R.string.mtrl_checkbox_state_description_unchecked) : getResources().getString(R.string.mtrl_checkbox_state_description_indeterminate));
  }
  
  private ColorStateList getMaterialThemeColorsTintList() {
    if (this.materialThemeColorsTintList == null) {
      int[][] arrayOfInt1 = CHECKBOX_STATES;
      int[] arrayOfInt = new int[arrayOfInt1.length];
      int k = MaterialColors.getColor((View)this, R.attr.colorControlActivated);
      int i = MaterialColors.getColor((View)this, R.attr.colorError);
      int j = MaterialColors.getColor((View)this, R.attr.colorSurface);
      int m = MaterialColors.getColor((View)this, R.attr.colorOnSurface);
      arrayOfInt[0] = MaterialColors.layer(j, i, 1.0F);
      arrayOfInt[1] = MaterialColors.layer(j, k, 1.0F);
      arrayOfInt[2] = MaterialColors.layer(j, m, 0.54F);
      arrayOfInt[3] = MaterialColors.layer(j, m, 0.38F);
      arrayOfInt[4] = MaterialColors.layer(j, m, 0.38F);
      this.materialThemeColorsTintList = new ColorStateList(arrayOfInt1, arrayOfInt);
    } 
    return this.materialThemeColorsTintList;
  }
  
  private ColorStateList getSuperButtonTintList() {
    ColorStateList colorStateList = this.buttonTintList;
    return (colorStateList != null) ? colorStateList : ((super.getButtonTintList() != null) ? super.getButtonTintList() : getSupportButtonTintList());
  }
  
  private boolean isButtonDrawableLegacy(TintTypedArray paramTintTypedArray) {
    int i = R.styleable.MaterialCheckBox_android_button;
    boolean bool2 = false;
    i = paramTintTypedArray.getResourceId(i, 0);
    int j = paramTintTypedArray.getResourceId(R.styleable.MaterialCheckBox_buttonCompat, 0);
    boolean bool1 = bool2;
    if (i == FRAMEWORK_BUTTON_DRAWABLE_RES_ID) {
      bool1 = bool2;
      if (j == 0)
        bool1 = true; 
    } 
    return bool1;
  }
  
  private void refreshButtonDrawable() {
    this.buttonDrawable = DrawableUtils.createTintableMutatedDrawableIfNeeded(this.buttonDrawable, this.buttonTintList, CompoundButtonCompat.getButtonTintMode((CompoundButton)this));
    this.buttonIconDrawable = DrawableUtils.createTintableMutatedDrawableIfNeeded(this.buttonIconDrawable, this.buttonIconTintList, this.buttonIconTintMode);
    setUpDefaultButtonDrawableAnimationIfNeeded();
    updateButtonTints();
    super.setButtonDrawable(DrawableUtils.compositeTwoLayeredDrawable(this.buttonDrawable, this.buttonIconDrawable));
    refreshDrawableState();
  }
  
  private void setDefaultStateDescription() {
    if (Build.VERSION.SDK_INT >= 30 && this.customStateDescription == null)
      super.setStateDescription(getButtonStateDescription()); 
  }
  
  private void setUpDefaultButtonDrawableAnimationIfNeeded() {
    if (!this.usingMaterialButtonDrawable)
      return; 
    AnimatedVectorDrawableCompat animatedVectorDrawableCompat = this.transitionToUnchecked;
    if (animatedVectorDrawableCompat != null) {
      animatedVectorDrawableCompat.unregisterAnimationCallback(this.transitionToUncheckedCallback);
      this.transitionToUnchecked.registerAnimationCallback(this.transitionToUncheckedCallback);
    } 
    Drawable drawable = this.buttonDrawable;
    if (drawable instanceof AnimatedStateListDrawable && this.transitionToUnchecked != null) {
      ((AnimatedStateListDrawable)drawable).addTransition(R.id.checked, R.id.unchecked, (Drawable)this.transitionToUnchecked, false);
      ((AnimatedStateListDrawable)this.buttonDrawable).addTransition(R.id.indeterminate, R.id.unchecked, (Drawable)this.transitionToUnchecked, false);
    } 
  }
  
  private void updateButtonTints() {
    Drawable drawable1 = this.buttonDrawable;
    if (drawable1 != null) {
      ColorStateList colorStateList = this.buttonTintList;
      if (colorStateList != null)
        drawable1.setTintList(colorStateList); 
    } 
    Drawable drawable2 = this.buttonIconDrawable;
    if (drawable2 != null) {
      ColorStateList colorStateList = this.buttonIconTintList;
      if (colorStateList != null)
        drawable2.setTintList(colorStateList); 
    } 
  }
  
  public void addOnCheckedStateChangedListener(OnCheckedStateChangedListener paramOnCheckedStateChangedListener) {
    this.onCheckedStateChangedListeners.add(paramOnCheckedStateChangedListener);
  }
  
  public void addOnErrorChangedListener(OnErrorChangedListener paramOnErrorChangedListener) {
    this.onErrorChangedListeners.add(paramOnErrorChangedListener);
  }
  
  public void clearOnCheckedStateChangedListeners() {
    this.onCheckedStateChangedListeners.clear();
  }
  
  public void clearOnErrorChangedListeners() {
    this.onErrorChangedListeners.clear();
  }
  
  public Drawable getButtonDrawable() {
    return this.buttonDrawable;
  }
  
  public Drawable getButtonIconDrawable() {
    return this.buttonIconDrawable;
  }
  
  public ColorStateList getButtonIconTintList() {
    return this.buttonIconTintList;
  }
  
  public PorterDuff.Mode getButtonIconTintMode() {
    return this.buttonIconTintMode;
  }
  
  public ColorStateList getButtonTintList() {
    return this.buttonTintList;
  }
  
  public int getCheckedState() {
    return this.checkedState;
  }
  
  public CharSequence getErrorAccessibilityLabel() {
    return this.errorAccessibilityLabel;
  }
  
  public boolean isCenterIfNoTextEnabled() {
    return this.centerIfNoTextEnabled;
  }
  
  public boolean isChecked() {
    int i = this.checkedState;
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  public boolean isErrorShown() {
    return this.errorShown;
  }
  
  public boolean isUseMaterialThemeColors() {
    return this.useMaterialThemeColors;
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    if (this.useMaterialThemeColors && this.buttonTintList == null && this.buttonIconTintList == null)
      setUseMaterialThemeColors(true); 
  }
  
  protected int[] onCreateDrawableState(int paramInt) {
    int[] arrayOfInt = super.onCreateDrawableState(paramInt + 2);
    if (getCheckedState() == 2)
      mergeDrawableStates(arrayOfInt, INDETERMINATE_STATE_SET); 
    if (isErrorShown())
      mergeDrawableStates(arrayOfInt, ERROR_STATE_SET); 
    this.currentStateChecked = DrawableUtils.getCheckedState(arrayOfInt);
    return arrayOfInt;
  }
  
  protected void onDraw(Canvas paramCanvas) {
    Rect rect;
    if (this.centerIfNoTextEnabled && TextUtils.isEmpty(getText())) {
      Drawable drawable = CompoundButtonCompat.getButtonDrawable((CompoundButton)this);
      if (drawable != null) {
        if (ViewUtils.isLayoutRtl((View)this)) {
          i = -1;
        } else {
          i = 1;
        } 
        int i = (getWidth() - drawable.getIntrinsicWidth()) / 2 * i;
        int j = paramCanvas.save();
        paramCanvas.translate(i, 0.0F);
        super.onDraw(paramCanvas);
        paramCanvas.restoreToCount(j);
        if (getBackground() != null) {
          rect = drawable.getBounds();
          getBackground().setHotspotBounds(rect.left + i, rect.top, rect.right + i, rect.bottom);
        } 
        return;
      } 
    } 
    super.onDraw((Canvas)rect);
  }
  
  public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo paramAccessibilityNodeInfo) {
    super.onInitializeAccessibilityNodeInfo(paramAccessibilityNodeInfo);
    if (paramAccessibilityNodeInfo == null)
      return; 
    if (isErrorShown())
      paramAccessibilityNodeInfo.setText(paramAccessibilityNodeInfo.getText() + ", " + this.errorAccessibilityLabel); 
  }
  
  public void onRestoreInstanceState(Parcelable paramParcelable) {
    if (!(paramParcelable instanceof SavedState)) {
      super.onRestoreInstanceState(paramParcelable);
      return;
    } 
    SavedState savedState = (SavedState)paramParcelable;
    super.onRestoreInstanceState(savedState.getSuperState());
    setCheckedState(savedState.checkedState);
  }
  
  public Parcelable onSaveInstanceState() {
    SavedState savedState = new SavedState(super.onSaveInstanceState());
    savedState.checkedState = getCheckedState();
    return (Parcelable)savedState;
  }
  
  public void removeOnCheckedStateChangedListener(OnCheckedStateChangedListener paramOnCheckedStateChangedListener) {
    this.onCheckedStateChangedListeners.remove(paramOnCheckedStateChangedListener);
  }
  
  public void removeOnErrorChangedListener(OnErrorChangedListener paramOnErrorChangedListener) {
    this.onErrorChangedListeners.remove(paramOnErrorChangedListener);
  }
  
  public void setButtonDrawable(int paramInt) {
    setButtonDrawable(AppCompatResources.getDrawable(getContext(), paramInt));
  }
  
  public void setButtonDrawable(Drawable paramDrawable) {
    this.buttonDrawable = paramDrawable;
    this.usingMaterialButtonDrawable = false;
    refreshButtonDrawable();
  }
  
  public void setButtonIconDrawable(Drawable paramDrawable) {
    this.buttonIconDrawable = paramDrawable;
    refreshButtonDrawable();
  }
  
  public void setButtonIconDrawableResource(int paramInt) {
    setButtonIconDrawable(AppCompatResources.getDrawable(getContext(), paramInt));
  }
  
  public void setButtonIconTintList(ColorStateList paramColorStateList) {
    if (this.buttonIconTintList == paramColorStateList)
      return; 
    this.buttonIconTintList = paramColorStateList;
    refreshButtonDrawable();
  }
  
  public void setButtonIconTintMode(PorterDuff.Mode paramMode) {
    if (this.buttonIconTintMode == paramMode)
      return; 
    this.buttonIconTintMode = paramMode;
    refreshButtonDrawable();
  }
  
  public void setButtonTintList(ColorStateList paramColorStateList) {
    if (this.buttonTintList == paramColorStateList)
      return; 
    this.buttonTintList = paramColorStateList;
    refreshButtonDrawable();
  }
  
  public void setButtonTintMode(PorterDuff.Mode paramMode) {
    setSupportButtonTintMode(paramMode);
    refreshButtonDrawable();
  }
  
  public void setCenterIfNoTextEnabled(boolean paramBoolean) {
    this.centerIfNoTextEnabled = paramBoolean;
  }
  
  public void setChecked(boolean paramBoolean) {
    setCheckedState(paramBoolean);
  }
  
  public void setCheckedState(int paramInt) {
    if (this.checkedState != paramInt) {
      boolean bool;
      this.checkedState = paramInt;
      if (paramInt == 1) {
        bool = true;
      } else {
        bool = false;
      } 
      super.setChecked(bool);
      refreshDrawableState();
      setDefaultStateDescription();
      if (this.broadcasting)
        return; 
      this.broadcasting = true;
      LinkedHashSet<OnCheckedStateChangedListener> linkedHashSet = this.onCheckedStateChangedListeners;
      if (linkedHashSet != null) {
        Iterator<OnCheckedStateChangedListener> iterator = linkedHashSet.iterator();
        while (iterator.hasNext())
          ((OnCheckedStateChangedListener)iterator.next()).onCheckedStateChangedListener(this, this.checkedState); 
      } 
      if (this.checkedState != 2) {
        CompoundButton.OnCheckedChangeListener onCheckedChangeListener = this.onCheckedChangeListener;
        if (onCheckedChangeListener != null)
          onCheckedChangeListener.onCheckedChanged((CompoundButton)this, isChecked()); 
      } 
      AutofillManager autofillManager = (AutofillManager)getContext().getSystemService(AutofillManager.class);
      if (autofillManager != null)
        autofillManager.notifyValueChanged((View)this); 
      this.broadcasting = false;
    } 
  }
  
  public void setErrorAccessibilityLabel(CharSequence paramCharSequence) {
    this.errorAccessibilityLabel = paramCharSequence;
  }
  
  public void setErrorAccessibilityLabelResource(int paramInt) {
    CharSequence charSequence;
    if (paramInt != 0) {
      charSequence = getResources().getText(paramInt);
    } else {
      charSequence = null;
    } 
    setErrorAccessibilityLabel(charSequence);
  }
  
  public void setErrorShown(boolean paramBoolean) {
    if (this.errorShown == paramBoolean)
      return; 
    this.errorShown = paramBoolean;
    refreshDrawableState();
    Iterator<OnErrorChangedListener> iterator = this.onErrorChangedListeners.iterator();
    while (iterator.hasNext())
      ((OnErrorChangedListener)iterator.next()).onErrorChanged(this, this.errorShown); 
  }
  
  public void setOnCheckedChangeListener(CompoundButton.OnCheckedChangeListener paramOnCheckedChangeListener) {
    this.onCheckedChangeListener = paramOnCheckedChangeListener;
  }
  
  public void setStateDescription(CharSequence paramCharSequence) {
    this.customStateDescription = paramCharSequence;
    if (paramCharSequence == null) {
      setDefaultStateDescription();
    } else {
      super.setStateDescription(paramCharSequence);
    } 
  }
  
  public void setUseMaterialThemeColors(boolean paramBoolean) {
    this.useMaterialThemeColors = paramBoolean;
    if (paramBoolean) {
      CompoundButtonCompat.setButtonTintList((CompoundButton)this, getMaterialThemeColorsTintList());
    } else {
      CompoundButtonCompat.setButtonTintList((CompoundButton)this, null);
    } 
  }
  
  public void toggle() {
    setChecked(isChecked() ^ true);
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface CheckedState {}
  
  public static interface OnCheckedStateChangedListener {
    void onCheckedStateChangedListener(MaterialCheckBox param1MaterialCheckBox, int param1Int);
  }
  
  public static interface OnErrorChangedListener {
    void onErrorChanged(MaterialCheckBox param1MaterialCheckBox, boolean param1Boolean);
  }
  
  static class SavedState extends View.BaseSavedState {
    public static final Parcelable.Creator<SavedState> CREATOR = new Parcelable.Creator<SavedState>() {
        public MaterialCheckBox.SavedState createFromParcel(Parcel param2Parcel) {
          return new MaterialCheckBox.SavedState(param2Parcel);
        }
        
        public MaterialCheckBox.SavedState[] newArray(int param2Int) {
          return new MaterialCheckBox.SavedState[param2Int];
        }
      };
    
    int checkedState;
    
    private SavedState(Parcel param1Parcel) {
      super(param1Parcel);
      this.checkedState = ((Integer)param1Parcel.readValue(getClass().getClassLoader())).intValue();
    }
    
    SavedState(Parcelable param1Parcelable) {
      super(param1Parcelable);
    }
    
    private String getCheckedStateString() {
      int i = this.checkedState;
      return (i != 1) ? ((i != 2) ? "unchecked" : "indeterminate") : "checked";
    }
    
    public String toString() {
      return "MaterialCheckBox.SavedState{" + Integer.toHexString(System.identityHashCode(this)) + " CheckedState=" + getCheckedStateString() + "}";
    }
    
    public void writeToParcel(Parcel param1Parcel, int param1Int) {
      super.writeToParcel(param1Parcel, param1Int);
      param1Parcel.writeValue(Integer.valueOf(this.checkedState));
    }
  }
  
  class null implements Parcelable.Creator<SavedState> {
    public MaterialCheckBox.SavedState createFromParcel(Parcel param1Parcel) {
      return new MaterialCheckBox.SavedState(param1Parcel);
    }
    
    public MaterialCheckBox.SavedState[] newArray(int param1Int) {
      return new MaterialCheckBox.SavedState[param1Int];
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\checkbox\MaterialCheckBox.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */