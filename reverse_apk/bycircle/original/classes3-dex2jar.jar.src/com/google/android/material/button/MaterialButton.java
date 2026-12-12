package com.google.android.material.button;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.Layout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;
import android.widget.Checkable;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.appcompat.widget.AppCompatButton;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.customview.view.AbsSavedState;
import androidx.dynamicanimation.animation.FloatPropertyCompat;
import androidx.dynamicanimation.animation.SpringAnimation;
import androidx.dynamicanimation.animation.SpringForce;
import com.google.android.material.R;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.motion.MotionUtils;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.MaterialShapeUtils;
import com.google.android.material.shape.ShapeAppearanceModel;
import com.google.android.material.shape.Shapeable;
import com.google.android.material.shape.StateListShapeAppearanceModel;
import com.google.android.material.shape.StateListSizeChange;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.Iterator;
import java.util.LinkedHashSet;

public class MaterialButton extends AppCompatButton implements Checkable, Shapeable {
  private static final int[] CHECKABLE_STATE_SET = new int[] { 16842911 };
  
  private static final int[] CHECKED_STATE_SET = new int[] { 16842912 };
  
  private static final int DEF_STYLE_RES = R.style.Widget_MaterialComponents_Button;
  
  public static final int ICON_GRAVITY_END = 3;
  
  public static final int ICON_GRAVITY_START = 1;
  
  public static final int ICON_GRAVITY_TEXT_END = 4;
  
  public static final int ICON_GRAVITY_TEXT_START = 2;
  
  public static final int ICON_GRAVITY_TEXT_TOP = 32;
  
  public static final int ICON_GRAVITY_TOP = 16;
  
  private static final String LOG_TAG = "MaterialButton";
  
  private static final int MATERIAL_SIZE_OVERLAY_ATTR = R.attr.materialSizeOverlay;
  
  private static final float OPTICAL_CENTER_RATIO = 0.11F;
  
  private static final int UNSET = -1;
  
  private static final FloatPropertyCompat<MaterialButton> WIDTH_INCREASE = new FloatPropertyCompat<MaterialButton>("widthIncrease") {
      public float getValue(MaterialButton param1MaterialButton) {
        return param1MaterialButton.getDisplayedWidthIncrease();
      }
      
      public void setValue(MaterialButton param1MaterialButton, float param1Float) {
        param1MaterialButton.setDisplayedWidthIncrease(param1Float);
      }
    };
  
  private String accessibilityClassName;
  
  int allowedWidthDecrease;
  
  private boolean broadcasting;
  
  private boolean checked;
  
  private float displayedWidthDecrease;
  
  private float displayedWidthIncrease;
  
  private Drawable icon;
  
  private int iconGravity;
  
  private int iconLeft;
  
  private int iconPadding;
  
  private int iconSize;
  
  private ColorStateList iconTint;
  
  private PorterDuff.Mode iconTintMode;
  
  private int iconTop;
  
  private boolean isInHorizontalButtonGroup;
  
  private final MaterialButtonHelper materialButtonHelper;
  
  private final LinkedHashSet<OnCheckedChangeListener> onCheckedChangeListeners;
  
  private OnPressedChangeListener onPressedChangeListenerInternal;
  
  private boolean opticalCenterEnabled;
  
  private int opticalCenterShift;
  
  private int orientation;
  
  private LinearLayout.LayoutParams originalLayoutParams;
  
  private int originalPaddingEnd;
  
  private int originalPaddingStart;
  
  private float originalWidth;
  
  StateListSizeChange sizeChange;
  
  int widthChangeMax;
  
  private SpringAnimation widthIncreaseSpringAnimation;
  
  public MaterialButton(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public MaterialButton(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.materialButtonStyle);
  }
  
  public MaterialButton(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, i, new int[] { MATERIAL_SIZE_OVERLAY_ATTR }), paramAttributeSet, paramInt);
    ShapeAppearanceModel shapeAppearanceModel;
    this.onCheckedChangeListeners = new LinkedHashSet<>();
    boolean bool = false;
    this.checked = false;
    this.broadcasting = false;
    this.orientation = -1;
    this.originalWidth = -1.0F;
    this.originalPaddingStart = -1;
    this.originalPaddingEnd = -1;
    this.allowedWidthDecrease = -1;
    paramContext = getContext();
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(paramContext, paramAttributeSet, R.styleable.MaterialButton, paramInt, i, new int[0]);
    this.iconPadding = typedArray.getDimensionPixelSize(R.styleable.MaterialButton_iconPadding, 0);
    this.iconTintMode = ViewUtils.parseTintMode(typedArray.getInt(R.styleable.MaterialButton_iconTintMode, -1), PorterDuff.Mode.SRC_IN);
    this.iconTint = MaterialResources.getColorStateList(getContext(), typedArray, R.styleable.MaterialButton_iconTint);
    this.icon = MaterialResources.getDrawable(getContext(), typedArray, R.styleable.MaterialButton_icon);
    this.iconGravity = typedArray.getInteger(R.styleable.MaterialButton_iconGravity, 1);
    this.iconSize = typedArray.getDimensionPixelSize(R.styleable.MaterialButton_iconSize, 0);
    StateListShapeAppearanceModel stateListShapeAppearanceModel = StateListShapeAppearanceModel.create(paramContext, typedArray, R.styleable.MaterialButton_shapeAppearance);
    if (stateListShapeAppearanceModel != null) {
      shapeAppearanceModel = stateListShapeAppearanceModel.getDefaultShape(true);
    } else {
      shapeAppearanceModel = ShapeAppearanceModel.builder((Context)shapeAppearanceModel, paramAttributeSet, paramInt, i).build();
    } 
    boolean bool1 = typedArray.getBoolean(R.styleable.MaterialButton_opticalCenterEnabled, false);
    MaterialButtonHelper materialButtonHelper = new MaterialButtonHelper(this, shapeAppearanceModel);
    this.materialButtonHelper = materialButtonHelper;
    materialButtonHelper.loadFromAttributes(typedArray);
    setCheckedInternal(typedArray.getBoolean(R.styleable.MaterialButton_android_checked, false));
    if (stateListShapeAppearanceModel != null) {
      materialButtonHelper.setCornerSpringForce(createSpringForce());
      materialButtonHelper.setStateListShapeAppearanceModel(stateListShapeAppearanceModel);
    } 
    setOpticalCenterEnabled(bool1);
    typedArray.recycle();
    setCompoundDrawablePadding(this.iconPadding);
    if (this.icon != null)
      bool = true; 
    updateIcon(bool);
  }
  
  private SpringForce createSpringForce() {
    return MotionUtils.resolveThemeSpringForce(getContext(), R.attr.motionSpringFastSpatial, R.style.Motion_Material3_Spring_Standard_Fast_Spatial);
  }
  
  private Layout.Alignment getActualTextAlignment() {
    int i = getTextAlignment();
    return (i != 1) ? ((i != 6 && i != 3) ? ((i != 4) ? Layout.Alignment.ALIGN_NORMAL : Layout.Alignment.ALIGN_CENTER) : Layout.Alignment.ALIGN_OPPOSITE) : getGravityTextAlignment();
  }
  
  private float getDisplayedWidthIncrease() {
    return this.displayedWidthIncrease;
  }
  
  private Layout.Alignment getGravityTextAlignment() {
    int i = getGravity() & 0x800007;
    return (i != 1) ? ((i != 5 && i != 8388613) ? Layout.Alignment.ALIGN_NORMAL : Layout.Alignment.ALIGN_OPPOSITE) : Layout.Alignment.ALIGN_CENTER;
  }
  
  private int getOpticalCenterShift() {
    if (this.opticalCenterEnabled && this.isInHorizontalButtonGroup) {
      MaterialShapeDrawable materialShapeDrawable = this.materialButtonHelper.getMaterialShapeDrawable();
      if (materialShapeDrawable != null)
        return (int)(materialShapeDrawable.getCornerSizeDiffX() * 0.11F); 
    } 
    return 0;
  }
  
  private int getTextHeight() {
    if (getLineCount() > 1)
      return getLayout().getHeight(); 
    TextPaint textPaint = getPaint();
    String str2 = getText().toString();
    String str1 = str2;
    if (getTransformationMethod() != null)
      str1 = getTransformationMethod().getTransformation(str2, (View)this).toString(); 
    Rect rect = new Rect();
    textPaint.getTextBounds(str1, 0, str1.length(), rect);
    return Math.min(rect.height(), getLayout().getHeight());
  }
  
  private int getTextLayoutWidth() {
    int i = getLineCount();
    float f = 0.0F;
    for (byte b = 0; b < i; b++)
      f = Math.max(f, getLayout().getLineWidth(b)); 
    return (int)Math.ceil(f);
  }
  
  private void initializeSizeAnimation() {
    SpringAnimation springAnimation = new SpringAnimation(this, WIDTH_INCREASE);
    this.widthIncreaseSpringAnimation = springAnimation;
    springAnimation.setSpring(createSpringForce());
  }
  
  private boolean isIconEnd() {
    int i = this.iconGravity;
    return (i == 3 || i == 4);
  }
  
  private boolean isIconStart() {
    int i = this.iconGravity;
    boolean bool2 = true;
    boolean bool1 = bool2;
    if (i != 1)
      if (i == 2) {
        bool1 = bool2;
      } else {
        bool1 = false;
      }  
    return bool1;
  }
  
  private boolean isIconTop() {
    int i = this.iconGravity;
    return (i == 16 || i == 32);
  }
  
  private boolean isInHorizontalButtonGroup() {
    boolean bool;
    if (getParent() instanceof MaterialButtonGroup && ((MaterialButtonGroup)getParent()).getOrientation() == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean isLayoutRTL() {
    int i = getLayoutDirection();
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  private boolean isUsingOriginalBackground() {
    boolean bool;
    MaterialButtonHelper materialButtonHelper = this.materialButtonHelper;
    if (materialButtonHelper != null && !materialButtonHelper.isBackgroundOverwritten()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void maybeAnimateSize(boolean paramBoolean) {
    if (this.sizeChange == null)
      return; 
    if (this.widthIncreaseSpringAnimation == null)
      initializeSizeAnimation(); 
    if (this.isInHorizontalButtonGroup) {
      int i = Math.min(this.widthChangeMax, (this.sizeChange.getSizeChangeForState(getDrawableState())).widthChange.getChange(getWidth()));
      this.widthIncreaseSpringAnimation.animateToFinalPosition(i);
      if (paramBoolean)
        this.widthIncreaseSpringAnimation.skipToEnd(); 
    } 
  }
  
  private void resetIconDrawable() {
    if (isIconStart()) {
      setCompoundDrawablesRelative(this.icon, null, null, null);
    } else if (isIconEnd()) {
      setCompoundDrawablesRelative(null, null, this.icon, null);
    } else if (isIconTop()) {
      setCompoundDrawablesRelative(null, this.icon, null, null);
    } 
  }
  
  private void setCheckedInternal(boolean paramBoolean) {
    if (isCheckable() && this.checked != paramBoolean) {
      this.checked = paramBoolean;
      refreshDrawableState();
      if (getParent() instanceof MaterialButtonToggleGroup)
        ((MaterialButtonToggleGroup)getParent()).onButtonCheckedStateChanged(this, this.checked); 
      if (this.broadcasting)
        return; 
      this.broadcasting = true;
      Iterator<OnCheckedChangeListener> iterator = this.onCheckedChangeListeners.iterator();
      while (iterator.hasNext())
        ((OnCheckedChangeListener)iterator.next()).onCheckedChanged(this, this.checked); 
      this.broadcasting = false;
    } 
  }
  
  private void setDisplayedWidthIncrease(float paramFloat) {
    if (this.displayedWidthIncrease != paramFloat) {
      this.displayedWidthIncrease = paramFloat;
      updatePaddingsAndSizeForWidthAnimation();
      invalidate();
      if (getParent() instanceof MaterialButtonGroup)
        ((MaterialButtonGroup)getParent()).onButtonWidthChanged(this, (int)this.displayedWidthIncrease); 
    } 
  }
  
  private void updateIcon(boolean paramBoolean) {
    Drawable drawable1 = this.icon;
    if (drawable1 != null) {
      drawable1 = DrawableCompat.wrap(drawable1).mutate();
      this.icon = drawable1;
      drawable1.setTintList(this.iconTint);
      PorterDuff.Mode mode = this.iconTintMode;
      if (mode != null)
        this.icon.setTintMode(mode); 
      int i = this.iconSize;
      if (i == 0)
        i = this.icon.getIntrinsicWidth(); 
      int j = this.iconSize;
      if (j == 0)
        j = this.icon.getIntrinsicHeight(); 
      Drawable drawable = this.icon;
      int m = this.iconLeft;
      int k = this.iconTop;
      drawable.setBounds(m, k, i + m, j + k);
      this.icon.setVisible(true, paramBoolean);
    } 
    if (paramBoolean) {
      resetIconDrawable();
      return;
    } 
    Drawable[] arrayOfDrawable = getCompoundDrawablesRelative();
    Drawable drawable2 = arrayOfDrawable[0];
    drawable1 = arrayOfDrawable[1];
    Drawable drawable3 = arrayOfDrawable[2];
    if ((isIconStart() && drawable2 != this.icon) || (isIconEnd() && drawable3 != this.icon) || (isIconTop() && drawable1 != this.icon))
      resetIconDrawable(); 
  }
  
  private void updateIconPosition(int paramInt1, int paramInt2) {
    if (this.icon == null || getLayout() == null)
      return; 
    if (isIconStart() || isIconEnd()) {
      this.iconTop = 0;
      Layout.Alignment alignment = getActualTextAlignment();
      paramInt2 = this.iconGravity;
      boolean bool1 = true;
      if (paramInt2 == 1 || paramInt2 == 3 || (paramInt2 == 2 && alignment == Layout.Alignment.ALIGN_NORMAL) || (this.iconGravity == 4 && alignment == Layout.Alignment.ALIGN_OPPOSITE)) {
        this.iconLeft = 0;
        updateIcon(false);
        return;
      } 
      int i = this.iconSize;
      paramInt2 = i;
      if (i == 0)
        paramInt2 = this.icon.getIntrinsicWidth(); 
      paramInt2 = paramInt1 - getTextLayoutWidth() - getPaddingEnd() - paramInt2 - this.iconPadding - getPaddingStart();
      paramInt1 = paramInt2;
      if (alignment == Layout.Alignment.ALIGN_CENTER)
        paramInt1 = paramInt2 / 2; 
      boolean bool2 = isLayoutRTL();
      if (this.iconGravity != 4)
        bool1 = false; 
      paramInt2 = paramInt1;
      if (bool2 != bool1)
        paramInt2 = -paramInt1; 
      if (this.iconLeft != paramInt2) {
        this.iconLeft = paramInt2;
        updateIcon(false);
      } 
      return;
    } 
    if (isIconTop()) {
      this.iconLeft = 0;
      if (this.iconGravity == 16) {
        this.iconTop = 0;
        updateIcon(false);
        return;
      } 
      int i = this.iconSize;
      paramInt1 = i;
      if (i == 0)
        paramInt1 = this.icon.getIntrinsicHeight(); 
      paramInt1 = Math.max(0, (paramInt2 - getTextHeight() - getPaddingTop() - paramInt1 - this.iconPadding - getPaddingBottom()) / 2);
      if (this.iconTop != paramInt1) {
        this.iconTop = paramInt1;
        updateIcon(false);
      } 
    } 
  }
  
  private void updatePaddingsAndSizeForWidthAnimation() {
    int j = (int)(this.displayedWidthIncrease - this.displayedWidthDecrease);
    int i = j / 2 + this.opticalCenterShift;
    (getLayoutParams()).width = (int)(this.originalWidth + j);
    setPaddingRelative(this.originalPaddingStart + i, getPaddingTop(), this.originalPaddingEnd + j - i, getPaddingBottom());
  }
  
  public void addOnCheckedChangeListener(OnCheckedChangeListener paramOnCheckedChangeListener) {
    this.onCheckedChangeListeners.add(paramOnCheckedChangeListener);
  }
  
  public void clearOnCheckedChangeListeners() {
    this.onCheckedChangeListeners.clear();
  }
  
  String getA11yClassName() {
    Class<Button> clazz;
    if (!TextUtils.isEmpty(this.accessibilityClassName))
      return this.accessibilityClassName; 
    if (isCheckable()) {
      Class<CompoundButton> clazz1 = CompoundButton.class;
    } else {
      clazz = Button.class;
    } 
    return clazz.getName();
  }
  
  int getAllowedWidthDecrease() {
    return this.allowedWidthDecrease;
  }
  
  public ColorStateList getBackgroundTintList() {
    return getSupportBackgroundTintList();
  }
  
  public PorterDuff.Mode getBackgroundTintMode() {
    return getSupportBackgroundTintMode();
  }
  
  public int getCornerRadius() {
    boolean bool;
    if (isUsingOriginalBackground()) {
      bool = this.materialButtonHelper.getCornerRadius();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public SpringForce getCornerSpringForce() {
    return this.materialButtonHelper.getCornerSpringForce();
  }
  
  public Drawable getIcon() {
    return this.icon;
  }
  
  public int getIconGravity() {
    return this.iconGravity;
  }
  
  public int getIconPadding() {
    return this.iconPadding;
  }
  
  public int getIconSize() {
    return this.iconSize;
  }
  
  public ColorStateList getIconTint() {
    return this.iconTint;
  }
  
  public PorterDuff.Mode getIconTintMode() {
    return this.iconTintMode;
  }
  
  public int getInsetBottom() {
    return this.materialButtonHelper.getInsetBottom();
  }
  
  public int getInsetTop() {
    return this.materialButtonHelper.getInsetTop();
  }
  
  public ColorStateList getRippleColor() {
    ColorStateList colorStateList;
    if (isUsingOriginalBackground()) {
      colorStateList = this.materialButtonHelper.getRippleColor();
    } else {
      colorStateList = null;
    } 
    return colorStateList;
  }
  
  public ShapeAppearanceModel getShapeAppearanceModel() {
    if (isUsingOriginalBackground())
      return this.materialButtonHelper.getShapeAppearanceModel(); 
    throw new IllegalStateException("Attempted to get ShapeAppearanceModel from a MaterialButton which has an overwritten background.");
  }
  
  public StateListShapeAppearanceModel getStateListShapeAppearanceModel() {
    if (isUsingOriginalBackground())
      return this.materialButtonHelper.getStateListShapeAppearanceModel(); 
    throw new IllegalStateException("Attempted to get StateListShapeAppearanceModel from a MaterialButton which has an overwritten background.");
  }
  
  public ColorStateList getStrokeColor() {
    ColorStateList colorStateList;
    if (isUsingOriginalBackground()) {
      colorStateList = this.materialButtonHelper.getStrokeColor();
    } else {
      colorStateList = null;
    } 
    return colorStateList;
  }
  
  public int getStrokeWidth() {
    boolean bool;
    if (isUsingOriginalBackground()) {
      bool = this.materialButtonHelper.getStrokeWidth();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public ColorStateList getSupportBackgroundTintList() {
    return isUsingOriginalBackground() ? this.materialButtonHelper.getSupportBackgroundTintList() : super.getSupportBackgroundTintList();
  }
  
  public PorterDuff.Mode getSupportBackgroundTintMode() {
    return isUsingOriginalBackground() ? this.materialButtonHelper.getSupportBackgroundTintMode() : super.getSupportBackgroundTintMode();
  }
  
  public boolean isCheckable() {
    boolean bool;
    MaterialButtonHelper materialButtonHelper = this.materialButtonHelper;
    if (materialButtonHelper != null && materialButtonHelper.isCheckable()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isChecked() {
    return this.checked;
  }
  
  public boolean isOpticalCenterEnabled() {
    return this.opticalCenterEnabled;
  }
  
  public boolean isToggleCheckedStateOnClick() {
    return this.materialButtonHelper.isToggleCheckedStateOnClick();
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    if (isUsingOriginalBackground())
      MaterialShapeUtils.setParentAbsoluteElevation((View)this, this.materialButtonHelper.getMaterialShapeDrawable()); 
  }
  
  protected int[] onCreateDrawableState(int paramInt) {
    int[] arrayOfInt = super.onCreateDrawableState(paramInt + 2);
    if (isCheckable())
      mergeDrawableStates(arrayOfInt, CHECKABLE_STATE_SET); 
    if (isChecked())
      mergeDrawableStates(arrayOfInt, CHECKED_STATE_SET); 
    return arrayOfInt;
  }
  
  public void onInitializeAccessibilityEvent(AccessibilityEvent paramAccessibilityEvent) {
    super.onInitializeAccessibilityEvent(paramAccessibilityEvent);
    paramAccessibilityEvent.setClassName(getA11yClassName());
    paramAccessibilityEvent.setChecked(isChecked());
  }
  
  public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo paramAccessibilityNodeInfo) {
    super.onInitializeAccessibilityNodeInfo(paramAccessibilityNodeInfo);
    paramAccessibilityNodeInfo.setClassName(getA11yClassName());
    paramAccessibilityNodeInfo.setCheckable(isCheckable());
    paramAccessibilityNodeInfo.setChecked(isChecked());
    paramAccessibilityNodeInfo.setClickable(isClickable());
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onLayout(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    updateIconPosition(getMeasuredWidth(), getMeasuredHeight());
    paramInt1 = (getResources().getConfiguration()).orientation;
    if (this.orientation != paramInt1) {
      this.orientation = paramInt1;
      this.originalWidth = -1.0F;
    } 
    if (this.originalWidth == -1.0F) {
      this.originalWidth = getMeasuredWidth();
      if (this.originalLayoutParams == null && getParent() instanceof MaterialButtonGroup && ((MaterialButtonGroup)getParent()).getButtonSizeChange() != null) {
        this.originalLayoutParams = (LinearLayout.LayoutParams)getLayoutParams();
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(this.originalLayoutParams);
        layoutParams.width = (int)this.originalWidth;
        setLayoutParams((ViewGroup.LayoutParams)layoutParams);
      } 
    } 
    if (this.allowedWidthDecrease == -1) {
      if (this.icon == null) {
        paramInt1 = 0;
      } else {
        paramInt3 = getIconPadding();
        paramInt2 = this.iconSize;
        paramInt1 = paramInt2;
        if (paramInt2 == 0)
          paramInt1 = this.icon.getIntrinsicWidth(); 
        paramInt1 = paramInt3 + paramInt1;
      } 
      this.allowedWidthDecrease = getMeasuredWidth() - getTextLayoutWidth() - paramInt1;
    } 
    if (this.originalPaddingStart == -1)
      this.originalPaddingStart = getPaddingStart(); 
    if (this.originalPaddingEnd == -1)
      this.originalPaddingEnd = getPaddingEnd(); 
    this.isInHorizontalButtonGroup = isInHorizontalButtonGroup();
  }
  
  public void onRestoreInstanceState(Parcelable paramParcelable) {
    if (!(paramParcelable instanceof SavedState)) {
      super.onRestoreInstanceState(paramParcelable);
      return;
    } 
    SavedState savedState = (SavedState)paramParcelable;
    super.onRestoreInstanceState(savedState.getSuperState());
    setChecked(savedState.checked);
  }
  
  public Parcelable onSaveInstanceState() {
    SavedState savedState = new SavedState(super.onSaveInstanceState());
    savedState.checked = this.checked;
    return (Parcelable)savedState;
  }
  
  protected void onTextChanged(CharSequence paramCharSequence, int paramInt1, int paramInt2, int paramInt3) {
    super.onTextChanged(paramCharSequence, paramInt1, paramInt2, paramInt3);
    updateIconPosition(getMeasuredWidth(), getMeasuredHeight());
  }
  
  public boolean performClick() {
    if (isEnabled() && this.materialButtonHelper.isToggleCheckedStateOnClick())
      toggle(); 
    return super.performClick();
  }
  
  void recoverOriginalLayoutParams() {
    LinearLayout.LayoutParams layoutParams = this.originalLayoutParams;
    if (layoutParams != null) {
      setLayoutParams((ViewGroup.LayoutParams)layoutParams);
      this.originalLayoutParams = null;
      this.originalWidth = -1.0F;
    } 
  }
  
  public void refreshDrawableState() {
    super.refreshDrawableState();
    if (this.icon != null) {
      int[] arrayOfInt = getDrawableState();
      if (this.icon.setState(arrayOfInt))
        invalidate(); 
    } 
  }
  
  public void removeOnCheckedChangeListener(OnCheckedChangeListener paramOnCheckedChangeListener) {
    this.onCheckedChangeListeners.remove(paramOnCheckedChangeListener);
  }
  
  public void setA11yClassName(String paramString) {
    this.accessibilityClassName = paramString;
  }
  
  public void setBackground(Drawable paramDrawable) {
    setBackgroundDrawable(paramDrawable);
  }
  
  public void setBackgroundColor(int paramInt) {
    if (isUsingOriginalBackground()) {
      this.materialButtonHelper.setBackgroundColor(paramInt);
    } else {
      super.setBackgroundColor(paramInt);
    } 
  }
  
  public void setBackgroundDrawable(Drawable paramDrawable) {
    if (isUsingOriginalBackground()) {
      if (paramDrawable != getBackground()) {
        Log.w("MaterialButton", "MaterialButton manages its own background to control elevation, shape, color and states. Consider using backgroundTint, shapeAppearance and other attributes where available. A custom background will ignore these attributes and you should consider handling interaction states such as pressed, focused and disabled");
        this.materialButtonHelper.setBackgroundOverwritten();
        super.setBackgroundDrawable(paramDrawable);
      } else {
        getBackground().setState(paramDrawable.getState());
      } 
    } else {
      super.setBackgroundDrawable(paramDrawable);
    } 
  }
  
  public void setBackgroundResource(int paramInt) {
    Drawable drawable;
    if (paramInt != 0) {
      drawable = AppCompatResources.getDrawable(getContext(), paramInt);
    } else {
      drawable = null;
    } 
    setBackgroundDrawable(drawable);
  }
  
  public void setBackgroundTintList(ColorStateList paramColorStateList) {
    setSupportBackgroundTintList(paramColorStateList);
  }
  
  public void setBackgroundTintMode(PorterDuff.Mode paramMode) {
    setSupportBackgroundTintMode(paramMode);
  }
  
  public void setCheckable(boolean paramBoolean) {
    if (isUsingOriginalBackground())
      this.materialButtonHelper.setCheckable(paramBoolean); 
  }
  
  public void setChecked(boolean paramBoolean) {
    setCheckedInternal(paramBoolean);
  }
  
  public void setCornerRadius(int paramInt) {
    if (isUsingOriginalBackground())
      this.materialButtonHelper.setCornerRadius(paramInt); 
  }
  
  public void setCornerRadiusResource(int paramInt) {
    if (isUsingOriginalBackground())
      setCornerRadius(getResources().getDimensionPixelSize(paramInt)); 
  }
  
  public void setCornerSpringForce(SpringForce paramSpringForce) {
    this.materialButtonHelper.setCornerSpringForce(paramSpringForce);
  }
  
  void setDisplayedWidthDecrease(int paramInt) {
    this.displayedWidthDecrease = Math.min(paramInt, this.allowedWidthDecrease);
    updatePaddingsAndSizeForWidthAnimation();
    invalidate();
  }
  
  public void setElevation(float paramFloat) {
    super.setElevation(paramFloat);
    if (isUsingOriginalBackground())
      this.materialButtonHelper.getMaterialShapeDrawable().setElevation(paramFloat); 
  }
  
  public void setIcon(Drawable paramDrawable) {
    if (this.icon != paramDrawable) {
      this.icon = paramDrawable;
      updateIcon(true);
      updateIconPosition(getMeasuredWidth(), getMeasuredHeight());
    } 
  }
  
  public void setIconGravity(int paramInt) {
    if (this.iconGravity != paramInt) {
      this.iconGravity = paramInt;
      updateIconPosition(getMeasuredWidth(), getMeasuredHeight());
    } 
  }
  
  public void setIconPadding(int paramInt) {
    if (this.iconPadding != paramInt) {
      this.iconPadding = paramInt;
      setCompoundDrawablePadding(paramInt);
    } 
  }
  
  public void setIconResource(int paramInt) {
    Drawable drawable;
    if (paramInt != 0) {
      drawable = AppCompatResources.getDrawable(getContext(), paramInt);
    } else {
      drawable = null;
    } 
    setIcon(drawable);
  }
  
  public void setIconSize(int paramInt) {
    if (paramInt >= 0) {
      if (this.iconSize != paramInt) {
        this.iconSize = paramInt;
        updateIcon(true);
      } 
      return;
    } 
    throw new IllegalArgumentException("iconSize cannot be less than 0");
  }
  
  public void setIconTint(ColorStateList paramColorStateList) {
    if (this.iconTint != paramColorStateList) {
      this.iconTint = paramColorStateList;
      updateIcon(false);
    } 
  }
  
  public void setIconTintMode(PorterDuff.Mode paramMode) {
    if (this.iconTintMode != paramMode) {
      this.iconTintMode = paramMode;
      updateIcon(false);
    } 
  }
  
  public void setIconTintResource(int paramInt) {
    setIconTint(AppCompatResources.getColorStateList(getContext(), paramInt));
  }
  
  public void setInsetBottom(int paramInt) {
    this.materialButtonHelper.setInsetBottom(paramInt);
  }
  
  public void setInsetTop(int paramInt) {
    this.materialButtonHelper.setInsetTop(paramInt);
  }
  
  void setInternalBackground(Drawable paramDrawable) {
    super.setBackgroundDrawable(paramDrawable);
  }
  
  void setOnPressedChangeListenerInternal(OnPressedChangeListener paramOnPressedChangeListener) {
    this.onPressedChangeListenerInternal = paramOnPressedChangeListener;
  }
  
  public void setOpticalCenterEnabled(boolean paramBoolean) {
    if (this.opticalCenterEnabled != paramBoolean) {
      this.opticalCenterEnabled = paramBoolean;
      if (paramBoolean) {
        this.materialButtonHelper.setCornerSizeChangeListener(new MaterialButton$$ExternalSyntheticLambda0(this));
      } else {
        this.materialButtonHelper.setCornerSizeChangeListener(null);
      } 
      post(new MaterialButton$$ExternalSyntheticLambda1(this));
    } 
  }
  
  public void setPressed(boolean paramBoolean) {
    OnPressedChangeListener onPressedChangeListener = this.onPressedChangeListenerInternal;
    if (onPressedChangeListener != null)
      onPressedChangeListener.onPressedChanged(this, paramBoolean); 
    super.setPressed(paramBoolean);
    maybeAnimateSize(false);
  }
  
  public void setRippleColor(ColorStateList paramColorStateList) {
    if (isUsingOriginalBackground())
      this.materialButtonHelper.setRippleColor(paramColorStateList); 
  }
  
  public void setRippleColorResource(int paramInt) {
    if (isUsingOriginalBackground())
      setRippleColor(AppCompatResources.getColorStateList(getContext(), paramInt)); 
  }
  
  public void setShapeAppearanceModel(ShapeAppearanceModel paramShapeAppearanceModel) {
    if (isUsingOriginalBackground()) {
      this.materialButtonHelper.setShapeAppearanceModel(paramShapeAppearanceModel);
      return;
    } 
    throw new IllegalStateException("Attempted to set ShapeAppearanceModel on a MaterialButton which has an overwritten background.");
  }
  
  void setShouldDrawSurfaceColorStroke(boolean paramBoolean) {
    if (isUsingOriginalBackground())
      this.materialButtonHelper.setShouldDrawSurfaceColorStroke(paramBoolean); 
  }
  
  void setSizeChange(StateListSizeChange paramStateListSizeChange) {
    if (this.sizeChange != paramStateListSizeChange) {
      this.sizeChange = paramStateListSizeChange;
      maybeAnimateSize(true);
    } 
  }
  
  public void setStateListShapeAppearanceModel(StateListShapeAppearanceModel paramStateListShapeAppearanceModel) {
    if (isUsingOriginalBackground()) {
      if (this.materialButtonHelper.getCornerSpringForce() == null && paramStateListShapeAppearanceModel.isStateful())
        this.materialButtonHelper.setCornerSpringForce(createSpringForce()); 
      this.materialButtonHelper.setStateListShapeAppearanceModel(paramStateListShapeAppearanceModel);
      return;
    } 
    throw new IllegalStateException("Attempted to set StateListShapeAppearanceModel on a MaterialButton which has an overwritten background.");
  }
  
  public void setStrokeColor(ColorStateList paramColorStateList) {
    if (isUsingOriginalBackground())
      this.materialButtonHelper.setStrokeColor(paramColorStateList); 
  }
  
  public void setStrokeColorResource(int paramInt) {
    if (isUsingOriginalBackground())
      setStrokeColor(AppCompatResources.getColorStateList(getContext(), paramInt)); 
  }
  
  public void setStrokeWidth(int paramInt) {
    if (isUsingOriginalBackground())
      this.materialButtonHelper.setStrokeWidth(paramInt); 
  }
  
  public void setStrokeWidthResource(int paramInt) {
    if (isUsingOriginalBackground())
      setStrokeWidth(getResources().getDimensionPixelSize(paramInt)); 
  }
  
  public void setSupportBackgroundTintList(ColorStateList paramColorStateList) {
    if (isUsingOriginalBackground()) {
      this.materialButtonHelper.setSupportBackgroundTintList(paramColorStateList);
    } else {
      super.setSupportBackgroundTintList(paramColorStateList);
    } 
  }
  
  public void setSupportBackgroundTintMode(PorterDuff.Mode paramMode) {
    if (isUsingOriginalBackground()) {
      this.materialButtonHelper.setSupportBackgroundTintMode(paramMode);
    } else {
      super.setSupportBackgroundTintMode(paramMode);
    } 
  }
  
  public void setTextAlignment(int paramInt) {
    super.setTextAlignment(paramInt);
    updateIconPosition(getMeasuredWidth(), getMeasuredHeight());
  }
  
  public void setToggleCheckedStateOnClick(boolean paramBoolean) {
    this.materialButtonHelper.setToggleCheckedStateOnClick(paramBoolean);
  }
  
  public void setWidth(int paramInt) {
    this.originalWidth = -1.0F;
    super.setWidth(paramInt);
  }
  
  void setWidthChangeMax(int paramInt) {
    if (this.widthChangeMax != paramInt) {
      this.widthChangeMax = paramInt;
      maybeAnimateSize(true);
    } 
  }
  
  public void toggle() {
    setChecked(this.checked ^ true);
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface IconGravity {}
  
  public static interface OnCheckedChangeListener {
    void onCheckedChanged(MaterialButton param1MaterialButton, boolean param1Boolean);
  }
  
  static interface OnPressedChangeListener {
    void onPressedChanged(MaterialButton param1MaterialButton, boolean param1Boolean);
  }
  
  static class SavedState extends AbsSavedState {
    public static final Parcelable.Creator<SavedState> CREATOR = (Parcelable.Creator<SavedState>)new Parcelable.ClassLoaderCreator<SavedState>() {
        public MaterialButton.SavedState createFromParcel(Parcel param2Parcel) {
          return new MaterialButton.SavedState(param2Parcel, null);
        }
        
        public MaterialButton.SavedState createFromParcel(Parcel param2Parcel, ClassLoader param2ClassLoader) {
          return new MaterialButton.SavedState(param2Parcel, param2ClassLoader);
        }
        
        public MaterialButton.SavedState[] newArray(int param2Int) {
          return new MaterialButton.SavedState[param2Int];
        }
      };
    
    boolean checked;
    
    public SavedState(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      super(param1Parcel, param1ClassLoader);
      if (param1ClassLoader == null)
        getClass().getClassLoader(); 
      readFromParcel(param1Parcel);
    }
    
    public SavedState(Parcelable param1Parcelable) {
      super(param1Parcelable);
    }
    
    private void readFromParcel(Parcel param1Parcel) {
      int i = param1Parcel.readInt();
      boolean bool = true;
      if (i != 1)
        bool = false; 
      this.checked = bool;
    }
    
    public void writeToParcel(Parcel param1Parcel, int param1Int) {
      super.writeToParcel(param1Parcel, param1Int);
      param1Parcel.writeInt(this.checked);
    }
  }
  
  class null implements Parcelable.ClassLoaderCreator<SavedState> {
    public MaterialButton.SavedState createFromParcel(Parcel param1Parcel) {
      return new MaterialButton.SavedState(param1Parcel, null);
    }
    
    public MaterialButton.SavedState createFromParcel(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      return new MaterialButton.SavedState(param1Parcel, param1ClassLoader);
    }
    
    public MaterialButton.SavedState[] newArray(int param1Int) {
      return new MaterialButton.SavedState[param1Int];
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\button\MaterialButton.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */