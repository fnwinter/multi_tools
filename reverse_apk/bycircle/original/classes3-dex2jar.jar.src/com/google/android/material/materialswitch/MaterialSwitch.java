package com.google.android.material.materialswitch;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.util.AttributeSet;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.appcompat.widget.SwitchCompat;
import androidx.appcompat.widget.TintTypedArray;
import androidx.core.graphics.ColorUtils;
import com.google.android.material.R;
import com.google.android.material.drawable.DrawableUtils;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;

public class MaterialSwitch extends SwitchCompat {
  private static final int DEF_STYLE_RES = R.style.Widget_Material3_CompoundButton_MaterialSwitch;
  
  private static final int[] STATE_SET_WITH_ICON = new int[] { R.attr.state_with_icon };
  
  private int[] currentStateChecked;
  
  private int[] currentStateUnchecked;
  
  private Drawable thumbDrawable;
  
  private Drawable thumbIconDrawable;
  
  private int thumbIconSize = -1;
  
  private ColorStateList thumbIconTintList;
  
  private PorterDuff.Mode thumbIconTintMode;
  
  private ColorStateList thumbTintList;
  
  private Drawable trackDecorationDrawable;
  
  private ColorStateList trackDecorationTintList;
  
  private PorterDuff.Mode trackDecorationTintMode;
  
  private Drawable trackDrawable;
  
  private ColorStateList trackTintList;
  
  public MaterialSwitch(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public MaterialSwitch(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.materialSwitchStyle);
  }
  
  public MaterialSwitch(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, i), paramAttributeSet, paramInt);
    paramContext = getContext();
    this.thumbDrawable = super.getThumbDrawable();
    this.thumbTintList = super.getThumbTintList();
    super.setThumbTintList(null);
    this.trackDrawable = super.getTrackDrawable();
    this.trackTintList = super.getTrackTintList();
    super.setTrackTintList(null);
    TintTypedArray tintTypedArray = ThemeEnforcement.obtainTintedStyledAttributes(paramContext, paramAttributeSet, R.styleable.MaterialSwitch, paramInt, i, new int[0]);
    this.thumbIconDrawable = tintTypedArray.getDrawable(R.styleable.MaterialSwitch_thumbIcon);
    this.thumbIconSize = tintTypedArray.getDimensionPixelSize(R.styleable.MaterialSwitch_thumbIconSize, -1);
    this.thumbIconTintList = tintTypedArray.getColorStateList(R.styleable.MaterialSwitch_thumbIconTint);
    this.thumbIconTintMode = ViewUtils.parseTintMode(tintTypedArray.getInt(R.styleable.MaterialSwitch_thumbIconTintMode, -1), PorterDuff.Mode.SRC_IN);
    this.trackDecorationDrawable = tintTypedArray.getDrawable(R.styleable.MaterialSwitch_trackDecoration);
    this.trackDecorationTintList = tintTypedArray.getColorStateList(R.styleable.MaterialSwitch_trackDecorationTint);
    this.trackDecorationTintMode = ViewUtils.parseTintMode(tintTypedArray.getInt(R.styleable.MaterialSwitch_trackDecorationTintMode, -1), PorterDuff.Mode.SRC_IN);
    tintTypedArray.recycle();
    setEnforceSwitchWidth(false);
    refreshThumbDrawable();
    refreshTrackDrawable();
  }
  
  private void refreshThumbDrawable() {
    this.thumbDrawable = DrawableUtils.createTintableDrawableIfNeeded(this.thumbDrawable, this.thumbTintList, getThumbTintMode());
    this.thumbIconDrawable = DrawableUtils.createTintableDrawableIfNeeded(this.thumbIconDrawable, this.thumbIconTintList, this.thumbIconTintMode);
    updateDrawableTints();
    Drawable drawable1 = this.thumbDrawable;
    Drawable drawable2 = this.thumbIconDrawable;
    int i = this.thumbIconSize;
    super.setThumbDrawable(DrawableUtils.compositeTwoLayeredDrawable(drawable1, drawable2, i, i));
    refreshDrawableState();
  }
  
  private void refreshTrackDrawable() {
    LayerDrawable layerDrawable;
    Drawable drawable1;
    this.trackDrawable = DrawableUtils.createTintableDrawableIfNeeded(this.trackDrawable, this.trackTintList, getTrackTintMode());
    this.trackDecorationDrawable = DrawableUtils.createTintableDrawableIfNeeded(this.trackDecorationDrawable, this.trackDecorationTintList, this.trackDecorationTintMode);
    updateDrawableTints();
    Drawable drawable2 = this.trackDrawable;
    if (drawable2 != null && this.trackDecorationDrawable != null) {
      layerDrawable = new LayerDrawable(new Drawable[] { this.trackDrawable, this.trackDecorationDrawable });
    } else if (layerDrawable == null) {
      drawable1 = this.trackDecorationDrawable;
    } 
    if (drawable1 != null)
      setSwitchMinWidth(drawable1.getIntrinsicWidth()); 
    super.setTrackDrawable(drawable1);
  }
  
  private static void setInterpolatedDrawableTintIfPossible(Drawable paramDrawable, ColorStateList paramColorStateList, int[] paramArrayOfint1, int[] paramArrayOfint2, float paramFloat) {
    if (paramDrawable != null && paramColorStateList != null)
      paramDrawable.setTint(ColorUtils.blendARGB(paramColorStateList.getColorForState(paramArrayOfint1, 0), paramColorStateList.getColorForState(paramArrayOfint2, 0), paramFloat)); 
  }
  
  private void updateDrawableTints() {
    if (this.thumbTintList == null && this.thumbIconTintList == null && this.trackTintList == null && this.trackDecorationTintList == null)
      return; 
    float f = getThumbPosition();
    ColorStateList colorStateList = this.thumbTintList;
    if (colorStateList != null)
      setInterpolatedDrawableTintIfPossible(this.thumbDrawable, colorStateList, this.currentStateUnchecked, this.currentStateChecked, f); 
    colorStateList = this.thumbIconTintList;
    if (colorStateList != null)
      setInterpolatedDrawableTintIfPossible(this.thumbIconDrawable, colorStateList, this.currentStateUnchecked, this.currentStateChecked, f); 
    colorStateList = this.trackTintList;
    if (colorStateList != null)
      setInterpolatedDrawableTintIfPossible(this.trackDrawable, colorStateList, this.currentStateUnchecked, this.currentStateChecked, f); 
    colorStateList = this.trackDecorationTintList;
    if (colorStateList != null)
      setInterpolatedDrawableTintIfPossible(this.trackDecorationDrawable, colorStateList, this.currentStateUnchecked, this.currentStateChecked, f); 
  }
  
  public Drawable getThumbDrawable() {
    return this.thumbDrawable;
  }
  
  public Drawable getThumbIconDrawable() {
    return this.thumbIconDrawable;
  }
  
  public int getThumbIconSize() {
    return this.thumbIconSize;
  }
  
  public ColorStateList getThumbIconTintList() {
    return this.thumbIconTintList;
  }
  
  public PorterDuff.Mode getThumbIconTintMode() {
    return this.thumbIconTintMode;
  }
  
  public ColorStateList getThumbTintList() {
    return this.thumbTintList;
  }
  
  public Drawable getTrackDecorationDrawable() {
    return this.trackDecorationDrawable;
  }
  
  public ColorStateList getTrackDecorationTintList() {
    return this.trackDecorationTintList;
  }
  
  public PorterDuff.Mode getTrackDecorationTintMode() {
    return this.trackDecorationTintMode;
  }
  
  public Drawable getTrackDrawable() {
    return this.trackDrawable;
  }
  
  public ColorStateList getTrackTintList() {
    return this.trackTintList;
  }
  
  public void invalidate() {
    updateDrawableTints();
    super.invalidate();
  }
  
  protected int[] onCreateDrawableState(int paramInt) {
    int[] arrayOfInt = super.onCreateDrawableState(paramInt + 1);
    if (this.thumbIconDrawable != null)
      mergeDrawableStates(arrayOfInt, STATE_SET_WITH_ICON); 
    this.currentStateUnchecked = DrawableUtils.getUncheckedState(arrayOfInt);
    this.currentStateChecked = DrawableUtils.getCheckedState(arrayOfInt);
    return arrayOfInt;
  }
  
  public void setThumbDrawable(Drawable paramDrawable) {
    this.thumbDrawable = paramDrawable;
    refreshThumbDrawable();
  }
  
  public void setThumbIconDrawable(Drawable paramDrawable) {
    this.thumbIconDrawable = paramDrawable;
    refreshThumbDrawable();
  }
  
  public void setThumbIconResource(int paramInt) {
    setThumbIconDrawable(AppCompatResources.getDrawable(getContext(), paramInt));
  }
  
  public void setThumbIconSize(int paramInt) {
    if (this.thumbIconSize != paramInt) {
      this.thumbIconSize = paramInt;
      refreshThumbDrawable();
    } 
  }
  
  public void setThumbIconTintList(ColorStateList paramColorStateList) {
    this.thumbIconTintList = paramColorStateList;
    refreshThumbDrawable();
  }
  
  public void setThumbIconTintMode(PorterDuff.Mode paramMode) {
    this.thumbIconTintMode = paramMode;
    refreshThumbDrawable();
  }
  
  public void setThumbTintList(ColorStateList paramColorStateList) {
    this.thumbTintList = paramColorStateList;
    refreshThumbDrawable();
  }
  
  public void setThumbTintMode(PorterDuff.Mode paramMode) {
    super.setThumbTintMode(paramMode);
    refreshThumbDrawable();
  }
  
  public void setTrackDecorationDrawable(Drawable paramDrawable) {
    this.trackDecorationDrawable = paramDrawable;
    refreshTrackDrawable();
  }
  
  public void setTrackDecorationResource(int paramInt) {
    setTrackDecorationDrawable(AppCompatResources.getDrawable(getContext(), paramInt));
  }
  
  public void setTrackDecorationTintList(ColorStateList paramColorStateList) {
    this.trackDecorationTintList = paramColorStateList;
    refreshTrackDrawable();
  }
  
  public void setTrackDecorationTintMode(PorterDuff.Mode paramMode) {
    this.trackDecorationTintMode = paramMode;
    refreshTrackDrawable();
  }
  
  public void setTrackDrawable(Drawable paramDrawable) {
    this.trackDrawable = paramDrawable;
    refreshTrackDrawable();
  }
  
  public void setTrackTintList(ColorStateList paramColorStateList) {
    this.trackTintList = paramColorStateList;
    refreshTrackDrawable();
  }
  
  public void setTrackTintMode(PorterDuff.Mode paramMode) {
    super.setTrackTintMode(paramMode);
    refreshTrackDrawable();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\materialswitch\MaterialSwitch.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */