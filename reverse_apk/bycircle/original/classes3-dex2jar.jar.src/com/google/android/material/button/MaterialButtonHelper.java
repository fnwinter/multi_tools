package com.google.android.material.button;

import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.RippleDrawable;
import android.view.View;
import androidx.dynamicanimation.animation.SpringForce;
import com.google.android.material.R;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.ripple.RippleUtils;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.ShapeAppearanceModel;
import com.google.android.material.shape.Shapeable;
import com.google.android.material.shape.StateListShapeAppearanceModel;

class MaterialButtonHelper {
  private boolean backgroundOverwritten = false;
  
  private ColorStateList backgroundTint;
  
  private PorterDuff.Mode backgroundTintMode;
  
  private boolean checkable;
  
  private int cornerRadius;
  
  private boolean cornerRadiusSet = false;
  
  private SpringForce cornerSpringForce;
  
  private int elevation;
  
  private int insetBottom;
  
  private int insetLeft;
  
  private int insetRight;
  
  private int insetTop;
  
  private Drawable maskDrawable;
  
  private final MaterialButton materialButton;
  
  private MaterialShapeDrawable.OnCornerSizeChangeListener onCornerSizeChangeListener;
  
  private ColorStateList rippleColor;
  
  private LayerDrawable rippleDrawable;
  
  private ShapeAppearanceModel shapeAppearanceModel;
  
  private boolean shouldDrawSurfaceColorStroke = false;
  
  private StateListShapeAppearanceModel stateListShapeAppearanceModel;
  
  private ColorStateList strokeColor;
  
  private int strokeWidth;
  
  private boolean toggleCheckedStateOnClick = true;
  
  MaterialButtonHelper(MaterialButton paramMaterialButton, ShapeAppearanceModel paramShapeAppearanceModel) {
    this.materialButton = paramMaterialButton;
    this.shapeAppearanceModel = paramShapeAppearanceModel;
  }
  
  private Drawable createBackground() {
    boolean bool;
    MaterialShapeDrawable materialShapeDrawable1 = new MaterialShapeDrawable(this.shapeAppearanceModel);
    StateListShapeAppearanceModel stateListShapeAppearanceModel1 = this.stateListShapeAppearanceModel;
    if (stateListShapeAppearanceModel1 != null)
      materialShapeDrawable1.setStateListShapeAppearanceModel(stateListShapeAppearanceModel1); 
    SpringForce springForce1 = this.cornerSpringForce;
    if (springForce1 != null)
      materialShapeDrawable1.setCornerSpringForce(springForce1); 
    MaterialShapeDrawable.OnCornerSizeChangeListener onCornerSizeChangeListener = this.onCornerSizeChangeListener;
    if (onCornerSizeChangeListener != null)
      materialShapeDrawable1.setOnCornerSizeChangeListener(onCornerSizeChangeListener); 
    materialShapeDrawable1.initializeElevationOverlay(this.materialButton.getContext());
    materialShapeDrawable1.setTintList(this.backgroundTint);
    PorterDuff.Mode mode = this.backgroundTintMode;
    if (mode != null)
      materialShapeDrawable1.setTintMode(mode); 
    materialShapeDrawable1.setStroke(this.strokeWidth, this.strokeColor);
    MaterialShapeDrawable materialShapeDrawable2 = new MaterialShapeDrawable(this.shapeAppearanceModel);
    StateListShapeAppearanceModel stateListShapeAppearanceModel2 = this.stateListShapeAppearanceModel;
    if (stateListShapeAppearanceModel2 != null)
      materialShapeDrawable2.setStateListShapeAppearanceModel(stateListShapeAppearanceModel2); 
    SpringForce springForce3 = this.cornerSpringForce;
    if (springForce3 != null)
      materialShapeDrawable2.setCornerSpringForce(springForce3); 
    materialShapeDrawable2.setTint(0);
    float f = this.strokeWidth;
    if (this.shouldDrawSurfaceColorStroke) {
      bool = MaterialColors.getColor((View)this.materialButton, R.attr.colorSurface);
    } else {
      bool = false;
    } 
    materialShapeDrawable2.setStroke(f, bool);
    MaterialShapeDrawable materialShapeDrawable3 = new MaterialShapeDrawable(this.shapeAppearanceModel);
    this.maskDrawable = (Drawable)materialShapeDrawable3;
    StateListShapeAppearanceModel stateListShapeAppearanceModel3 = this.stateListShapeAppearanceModel;
    if (stateListShapeAppearanceModel3 != null) {
      MaterialShapeDrawable materialShapeDrawable = materialShapeDrawable3;
      materialShapeDrawable3.setStateListShapeAppearanceModel(stateListShapeAppearanceModel3);
    } 
    SpringForce springForce2 = this.cornerSpringForce;
    if (springForce2 != null)
      ((MaterialShapeDrawable)this.maskDrawable).setCornerSpringForce(springForce2); 
    this.maskDrawable.setTint(-1);
    RippleDrawable rippleDrawable = new RippleDrawable(RippleUtils.sanitizeRippleDrawableColor(this.rippleColor), (Drawable)wrapDrawableWithInset((Drawable)new LayerDrawable(new Drawable[] { (Drawable)materialShapeDrawable2, (Drawable)materialShapeDrawable1 }, )), this.maskDrawable);
    this.rippleDrawable = (LayerDrawable)rippleDrawable;
    return (Drawable)rippleDrawable;
  }
  
  private MaterialShapeDrawable getMaterialShapeDrawable(boolean paramBoolean) {
    LayerDrawable layerDrawable = this.rippleDrawable;
    return (layerDrawable != null && layerDrawable.getNumberOfLayers() > 0) ? (MaterialShapeDrawable)((LayerDrawable)((InsetDrawable)this.rippleDrawable.getDrawable(0)).getDrawable()).getDrawable(paramBoolean ^ true) : null;
  }
  
  private MaterialShapeDrawable getSurfaceColorStrokeDrawable() {
    return getMaterialShapeDrawable(true);
  }
  
  private void setVerticalInsets(int paramInt1, int paramInt2) {
    int k = this.materialButton.getPaddingStart();
    int i1 = this.materialButton.getPaddingTop();
    int i = this.materialButton.getPaddingEnd();
    int j = this.materialButton.getPaddingBottom();
    int m = this.insetTop;
    int n = this.insetBottom;
    this.insetBottom = paramInt2;
    this.insetTop = paramInt1;
    if (!this.backgroundOverwritten)
      updateBackground(); 
    this.materialButton.setPaddingRelative(k, i1 + paramInt1 - m, i, j + paramInt2 - n);
  }
  
  private void updateBackground() {
    this.materialButton.setInternalBackground(createBackground());
    MaterialShapeDrawable materialShapeDrawable = getMaterialShapeDrawable();
    if (materialShapeDrawable != null) {
      materialShapeDrawable.setElevation(this.elevation);
      materialShapeDrawable.setState(this.materialButton.getDrawableState());
    } 
  }
  
  private void updateButtonShape() {
    MaterialShapeDrawable materialShapeDrawable = getMaterialShapeDrawable();
    if (materialShapeDrawable != null) {
      StateListShapeAppearanceModel stateListShapeAppearanceModel = this.stateListShapeAppearanceModel;
      if (stateListShapeAppearanceModel != null) {
        materialShapeDrawable.setStateListShapeAppearanceModel(stateListShapeAppearanceModel);
      } else {
        materialShapeDrawable.setShapeAppearanceModel(this.shapeAppearanceModel);
      } 
      SpringForce springForce = this.cornerSpringForce;
      if (springForce != null)
        materialShapeDrawable.setCornerSpringForce(springForce); 
    } 
    materialShapeDrawable = getSurfaceColorStrokeDrawable();
    if (materialShapeDrawable != null) {
      StateListShapeAppearanceModel stateListShapeAppearanceModel = this.stateListShapeAppearanceModel;
      if (stateListShapeAppearanceModel != null) {
        materialShapeDrawable.setStateListShapeAppearanceModel(stateListShapeAppearanceModel);
      } else {
        materialShapeDrawable.setShapeAppearanceModel(this.shapeAppearanceModel);
      } 
      SpringForce springForce = this.cornerSpringForce;
      if (springForce != null)
        materialShapeDrawable.setCornerSpringForce(springForce); 
    } 
    Shapeable shapeable = getMaskDrawable();
    if (shapeable != null) {
      shapeable.setShapeAppearanceModel(this.shapeAppearanceModel);
      if (shapeable instanceof MaterialShapeDrawable) {
        MaterialShapeDrawable materialShapeDrawable1 = (MaterialShapeDrawable)shapeable;
        StateListShapeAppearanceModel stateListShapeAppearanceModel = this.stateListShapeAppearanceModel;
        if (stateListShapeAppearanceModel != null)
          materialShapeDrawable1.setStateListShapeAppearanceModel(stateListShapeAppearanceModel); 
        SpringForce springForce = this.cornerSpringForce;
        if (springForce != null)
          materialShapeDrawable1.setCornerSpringForce(springForce); 
      } 
    } 
  }
  
  private void updateStroke() {
    MaterialShapeDrawable materialShapeDrawable2 = getMaterialShapeDrawable();
    MaterialShapeDrawable materialShapeDrawable1 = getSurfaceColorStrokeDrawable();
    if (materialShapeDrawable2 != null) {
      materialShapeDrawable2.setStroke(this.strokeWidth, this.strokeColor);
      if (materialShapeDrawable1 != null) {
        boolean bool;
        float f = this.strokeWidth;
        if (this.shouldDrawSurfaceColorStroke) {
          bool = MaterialColors.getColor((View)this.materialButton, R.attr.colorSurface);
        } else {
          bool = false;
        } 
        materialShapeDrawable1.setStroke(f, bool);
      } 
    } 
  }
  
  private InsetDrawable wrapDrawableWithInset(Drawable paramDrawable) {
    return new InsetDrawable(paramDrawable, this.insetLeft, this.insetTop, this.insetRight, this.insetBottom);
  }
  
  int getCornerRadius() {
    return this.cornerRadius;
  }
  
  SpringForce getCornerSpringForce() {
    return this.cornerSpringForce;
  }
  
  public int getInsetBottom() {
    return this.insetBottom;
  }
  
  public int getInsetTop() {
    return this.insetTop;
  }
  
  public Shapeable getMaskDrawable() {
    LayerDrawable layerDrawable = this.rippleDrawable;
    return (layerDrawable != null && layerDrawable.getNumberOfLayers() > 1) ? ((this.rippleDrawable.getNumberOfLayers() > 2) ? (Shapeable)this.rippleDrawable.getDrawable(2) : (Shapeable)this.rippleDrawable.getDrawable(1)) : null;
  }
  
  MaterialShapeDrawable getMaterialShapeDrawable() {
    return getMaterialShapeDrawable(false);
  }
  
  ColorStateList getRippleColor() {
    return this.rippleColor;
  }
  
  ShapeAppearanceModel getShapeAppearanceModel() {
    return this.shapeAppearanceModel;
  }
  
  StateListShapeAppearanceModel getStateListShapeAppearanceModel() {
    return this.stateListShapeAppearanceModel;
  }
  
  ColorStateList getStrokeColor() {
    return this.strokeColor;
  }
  
  int getStrokeWidth() {
    return this.strokeWidth;
  }
  
  ColorStateList getSupportBackgroundTintList() {
    return this.backgroundTint;
  }
  
  PorterDuff.Mode getSupportBackgroundTintMode() {
    return this.backgroundTintMode;
  }
  
  boolean isBackgroundOverwritten() {
    return this.backgroundOverwritten;
  }
  
  boolean isCheckable() {
    return this.checkable;
  }
  
  boolean isToggleCheckedStateOnClick() {
    return this.toggleCheckedStateOnClick;
  }
  
  void loadFromAttributes(TypedArray paramTypedArray) {
    this.insetLeft = paramTypedArray.getDimensionPixelOffset(R.styleable.MaterialButton_android_insetLeft, 0);
    this.insetRight = paramTypedArray.getDimensionPixelOffset(R.styleable.MaterialButton_android_insetRight, 0);
    this.insetTop = paramTypedArray.getDimensionPixelOffset(R.styleable.MaterialButton_android_insetTop, 0);
    this.insetBottom = paramTypedArray.getDimensionPixelOffset(R.styleable.MaterialButton_android_insetBottom, 0);
    if (paramTypedArray.hasValue(R.styleable.MaterialButton_cornerRadius)) {
      int n = paramTypedArray.getDimensionPixelSize(R.styleable.MaterialButton_cornerRadius, -1);
      this.cornerRadius = n;
      setShapeAppearanceModel(this.shapeAppearanceModel.withCornerSize(n));
      this.cornerRadiusSet = true;
    } 
    this.strokeWidth = paramTypedArray.getDimensionPixelSize(R.styleable.MaterialButton_strokeWidth, 0);
    this.backgroundTintMode = ViewUtils.parseTintMode(paramTypedArray.getInt(R.styleable.MaterialButton_backgroundTintMode, -1), PorterDuff.Mode.SRC_IN);
    this.backgroundTint = MaterialResources.getColorStateList(this.materialButton.getContext(), paramTypedArray, R.styleable.MaterialButton_backgroundTint);
    this.strokeColor = MaterialResources.getColorStateList(this.materialButton.getContext(), paramTypedArray, R.styleable.MaterialButton_strokeColor);
    this.rippleColor = MaterialResources.getColorStateList(this.materialButton.getContext(), paramTypedArray, R.styleable.MaterialButton_rippleColor);
    this.checkable = paramTypedArray.getBoolean(R.styleable.MaterialButton_android_checkable, false);
    this.elevation = paramTypedArray.getDimensionPixelSize(R.styleable.MaterialButton_elevation, 0);
    this.toggleCheckedStateOnClick = paramTypedArray.getBoolean(R.styleable.MaterialButton_toggleCheckedStateOnClick, true);
    int m = this.materialButton.getPaddingStart();
    int k = this.materialButton.getPaddingTop();
    int i = this.materialButton.getPaddingEnd();
    int j = this.materialButton.getPaddingBottom();
    if (paramTypedArray.hasValue(R.styleable.MaterialButton_android_background)) {
      setBackgroundOverwritten();
    } else {
      updateBackground();
    } 
    this.materialButton.setPaddingRelative(m + this.insetLeft, k + this.insetTop, i + this.insetRight, j + this.insetBottom);
  }
  
  void setBackgroundColor(int paramInt) {
    if (getMaterialShapeDrawable() != null)
      getMaterialShapeDrawable().setTint(paramInt); 
  }
  
  void setBackgroundOverwritten() {
    this.backgroundOverwritten = true;
    this.materialButton.setSupportBackgroundTintList(this.backgroundTint);
    this.materialButton.setSupportBackgroundTintMode(this.backgroundTintMode);
  }
  
  void setCheckable(boolean paramBoolean) {
    this.checkable = paramBoolean;
  }
  
  void setCornerRadius(int paramInt) {
    if (!this.cornerRadiusSet || this.cornerRadius != paramInt) {
      this.cornerRadius = paramInt;
      this.cornerRadiusSet = true;
      setShapeAppearanceModel(this.shapeAppearanceModel.withCornerSize(paramInt));
    } 
  }
  
  void setCornerSizeChangeListener(MaterialShapeDrawable.OnCornerSizeChangeListener paramOnCornerSizeChangeListener) {
    this.onCornerSizeChangeListener = paramOnCornerSizeChangeListener;
    MaterialShapeDrawable materialShapeDrawable = getMaterialShapeDrawable();
    if (materialShapeDrawable != null)
      materialShapeDrawable.setOnCornerSizeChangeListener(paramOnCornerSizeChangeListener); 
  }
  
  void setCornerSpringForce(SpringForce paramSpringForce) {
    this.cornerSpringForce = paramSpringForce;
    if (this.stateListShapeAppearanceModel != null)
      updateButtonShape(); 
  }
  
  public void setInsetBottom(int paramInt) {
    setVerticalInsets(this.insetTop, paramInt);
  }
  
  public void setInsetTop(int paramInt) {
    setVerticalInsets(paramInt, this.insetBottom);
  }
  
  void setRippleColor(ColorStateList paramColorStateList) {
    if (this.rippleColor != paramColorStateList) {
      this.rippleColor = paramColorStateList;
      if (this.materialButton.getBackground() instanceof RippleDrawable)
        ((RippleDrawable)this.materialButton.getBackground()).setColor(RippleUtils.sanitizeRippleDrawableColor(paramColorStateList)); 
    } 
  }
  
  void setShapeAppearanceModel(ShapeAppearanceModel paramShapeAppearanceModel) {
    this.shapeAppearanceModel = paramShapeAppearanceModel;
    this.stateListShapeAppearanceModel = null;
    updateButtonShape();
  }
  
  void setShouldDrawSurfaceColorStroke(boolean paramBoolean) {
    this.shouldDrawSurfaceColorStroke = paramBoolean;
    updateStroke();
  }
  
  void setStateListShapeAppearanceModel(StateListShapeAppearanceModel paramStateListShapeAppearanceModel) {
    this.stateListShapeAppearanceModel = paramStateListShapeAppearanceModel;
    updateButtonShape();
  }
  
  void setStrokeColor(ColorStateList paramColorStateList) {
    if (this.strokeColor != paramColorStateList) {
      this.strokeColor = paramColorStateList;
      updateStroke();
    } 
  }
  
  void setStrokeWidth(int paramInt) {
    if (this.strokeWidth != paramInt) {
      this.strokeWidth = paramInt;
      updateStroke();
    } 
  }
  
  void setSupportBackgroundTintList(ColorStateList paramColorStateList) {
    if (this.backgroundTint != paramColorStateList) {
      this.backgroundTint = paramColorStateList;
      if (getMaterialShapeDrawable() != null)
        getMaterialShapeDrawable().setTintList(this.backgroundTint); 
    } 
  }
  
  void setSupportBackgroundTintMode(PorterDuff.Mode paramMode) {
    if (this.backgroundTintMode != paramMode) {
      this.backgroundTintMode = paramMode;
      if (getMaterialShapeDrawable() != null && this.backgroundTintMode != null)
        getMaterialShapeDrawable().setTintMode(this.backgroundTintMode); 
    } 
  }
  
  void setToggleCheckedStateOnClick(boolean paramBoolean) {
    this.toggleCheckedStateOnClick = paramBoolean;
  }
  
  void updateMaskBounds(int paramInt1, int paramInt2) {
    Drawable drawable = this.maskDrawable;
    if (drawable != null)
      drawable.setBounds(this.insetLeft, this.insetTop, paramInt2 - this.insetRight, paramInt1 - this.insetBottom); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\button\MaterialButtonHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */