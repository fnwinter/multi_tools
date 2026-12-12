package com.google.android.material.card;

import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.util.AttributeSet;
import android.view.View;
import androidx.appcompat.R;
import androidx.cardview.R;
import androidx.core.graphics.drawable.DrawableCompat;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.motion.MotionUtils;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.shape.CornerTreatment;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.ShapeAppearanceModel;

class MaterialCardViewHelper {
  static {
    if (Build.VERSION.SDK_INT <= 28) {
      drawable = (Drawable)new ColorDrawable();
    } else {
      drawable = null;
    } 
    CHECKED_ICON_NONE = drawable;
  }
  
  public MaterialCardViewHelper(MaterialCardView paramMaterialCardView, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    this.materialCardView = paramMaterialCardView;
    MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable(paramMaterialCardView.getContext(), paramAttributeSet, paramInt1, paramInt2);
    this.bgDrawable = materialShapeDrawable;
    materialShapeDrawable.initializeElevationOverlay(paramMaterialCardView.getContext());
    materialShapeDrawable.setShadowColor(-12303292);
    ShapeAppearanceModel.Builder builder = materialShapeDrawable.getShapeAppearanceModel().toBuilder();
    TypedArray typedArray = paramMaterialCardView.getContext().obtainStyledAttributes(paramAttributeSet, R.styleable.CardView, paramInt1, R.style.CardView);
    if (typedArray.hasValue(R.styleable.CardView_cardCornerRadius))
      builder.setAllCornerSizes(typedArray.getDimension(R.styleable.CardView_cardCornerRadius, 0.0F)); 
    this.foregroundContentDrawable = new MaterialShapeDrawable();
    setShapeAppearanceModel(builder.build());
    this.iconFadeAnimInterpolator = MotionUtils.resolveThemeInterpolator(paramMaterialCardView.getContext(), R.attr.motionEasingLinearInterpolator, AnimationUtils.LINEAR_INTERPOLATOR);
    this.iconFadeInAnimDuration = MotionUtils.resolveThemeDuration(paramMaterialCardView.getContext(), R.attr.motionDurationShort2, 300);
    this.iconFadeOutAnimDuration = MotionUtils.resolveThemeDuration(paramMaterialCardView.getContext(), R.attr.motionDurationShort1, 300);
    typedArray.recycle();
  }
  
  private float calculateActualCornerPadding() {
    return Math.max(Math.max(calculateCornerPaddingForCornerTreatment(this.shapeAppearanceModel.getTopLeftCorner(), this.bgDrawable.getTopLeftCornerResolvedSize()), calculateCornerPaddingForCornerTreatment(this.shapeAppearanceModel.getTopRightCorner(), this.bgDrawable.getTopRightCornerResolvedSize())), Math.max(calculateCornerPaddingForCornerTreatment(this.shapeAppearanceModel.getBottomRightCorner(), this.bgDrawable.getBottomRightCornerResolvedSize()), calculateCornerPaddingForCornerTreatment(this.shapeAppearanceModel.getBottomLeftCorner(), this.bgDrawable.getBottomLeftCornerResolvedSize())));
  }
  
  private float calculateCornerPaddingForCornerTreatment(CornerTreatment paramCornerTreatment, float paramFloat) {
    return (paramCornerTreatment instanceof com.google.android.material.shape.RoundedCornerTreatment) ? (float)((1.0D - COS_45) * paramFloat) : ((paramCornerTreatment instanceof com.google.android.material.shape.CutCornerTreatment) ? (paramFloat / 2.0F) : 0.0F);
  }
  
  private float calculateHorizontalBackgroundPadding() {
    float f1;
    float f2 = this.materialCardView.getMaxCardElevation();
    if (shouldAddCornerPaddingOutsideCardBackground()) {
      f1 = calculateActualCornerPadding();
    } else {
      f1 = 0.0F;
    } 
    return f2 + f1;
  }
  
  private float calculateVerticalBackgroundPadding() {
    float f1;
    float f2 = this.materialCardView.getMaxCardElevation();
    if (shouldAddCornerPaddingOutsideCardBackground()) {
      f1 = calculateActualCornerPadding();
    } else {
      f1 = 0.0F;
    } 
    return f2 * 1.5F + f1;
  }
  
  private boolean canClipToOutline() {
    return this.bgDrawable.isRoundRect();
  }
  
  private Drawable createForegroundRippleDrawable() {
    this.foregroundShapeDrawable = new MaterialShapeDrawable(this.shapeAppearanceModel);
    return (Drawable)new RippleDrawable(this.rippleColor, null, (Drawable)this.foregroundShapeDrawable);
  }
  
  private Drawable getClickableForeground() {
    if (this.rippleDrawable == null)
      this.rippleDrawable = createForegroundRippleDrawable(); 
    if (this.clickableForegroundDrawable == null) {
      LayerDrawable layerDrawable = new LayerDrawable(new Drawable[] { this.rippleDrawable, (Drawable)this.foregroundContentDrawable, this.checkedIcon });
      this.clickableForegroundDrawable = layerDrawable;
      layerDrawable.setId(2, R.id.mtrl_card_checked_layer_id);
    } 
    return (Drawable)this.clickableForegroundDrawable;
  }
  
  private float getParentCardViewCalculatedCornerPadding() {
    return (this.materialCardView.getPreventCornerOverlap() && this.materialCardView.getUseCompatPadding()) ? (float)((1.0D - COS_45) * this.materialCardView.getCardViewRadius()) : 0.0F;
  }
  
  private Drawable insetDrawable(Drawable paramDrawable) {
    boolean bool1;
    boolean bool2;
    if (this.materialCardView.getUseCompatPadding()) {
      bool1 = (int)Math.ceil(calculateVerticalBackgroundPadding());
      bool2 = (int)Math.ceil(calculateHorizontalBackgroundPadding());
    } else {
      bool2 = false;
      bool1 = false;
    } 
    return (Drawable)new InsetDrawable(paramDrawable, bool2, bool1, bool2, bool1) {
        final MaterialCardViewHelper this$0;
        
        public int getMinimumHeight() {
          return -1;
        }
        
        public int getMinimumWidth() {
          return -1;
        }
        
        public boolean getPadding(Rect param1Rect) {
          return false;
        }
      };
  }
  
  private boolean isCheckedIconBottom() {
    boolean bool;
    if ((this.checkedIconGravity & 0x50) == 80) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean isCheckedIconEnd() {
    boolean bool;
    if ((this.checkedIconGravity & 0x800005) == 8388613) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean shouldAddCornerPaddingInsideCardBackground() {
    boolean bool;
    if (this.materialCardView.getPreventCornerOverlap() && !canClipToOutline()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean shouldAddCornerPaddingOutsideCardBackground() {
    boolean bool;
    if (this.materialCardView.getPreventCornerOverlap() && canClipToOutline() && this.materialCardView.getUseCompatPadding()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean shouldUseClickableForeground() {
    View view;
    if (this.materialCardView.isClickable())
      return true; 
    MaterialCardView materialCardView = this.materialCardView;
    while (materialCardView.isDuplicateParentStateEnabled() && materialCardView.getParent() instanceof View)
      view = (View)materialCardView.getParent(); 
    return view.isClickable();
  }
  
  private void updateInsetForeground(Drawable paramDrawable) {
    if (this.materialCardView.getForeground() instanceof InsetDrawable) {
      ((InsetDrawable)this.materialCardView.getForeground()).setDrawable(paramDrawable);
    } else {
      this.materialCardView.setForeground(insetDrawable(paramDrawable));
    } 
  }
  
  private void updateRippleColor() {
    Drawable drawable = this.rippleDrawable;
    if (drawable != null)
      ((RippleDrawable)drawable).setColor(this.rippleColor); 
  }
  
  public void animateCheckedIcon(boolean paramBoolean) {
    float f1;
    float f2;
    int i;
    if (paramBoolean) {
      f1 = 1.0F;
    } else {
      f1 = 0.0F;
    } 
    if (paramBoolean) {
      f2 = 1.0F - this.checkedAnimationProgress;
    } else {
      f2 = this.checkedAnimationProgress;
    } 
    ValueAnimator valueAnimator = this.iconAnimator;
    if (valueAnimator != null) {
      valueAnimator.cancel();
      this.iconAnimator = null;
    } 
    valueAnimator = ValueAnimator.ofFloat(new float[] { this.checkedAnimationProgress, f1 });
    this.iconAnimator = valueAnimator;
    valueAnimator.addUpdateListener(new MaterialCardViewHelper$$ExternalSyntheticLambda0(this));
    this.iconAnimator.setInterpolator(this.iconFadeAnimInterpolator);
    valueAnimator = this.iconAnimator;
    if (paramBoolean) {
      i = this.iconFadeInAnimDuration;
    } else {
      i = this.iconFadeOutAnimDuration;
    } 
    valueAnimator.setDuration((long)(i * f2));
    this.iconAnimator.start();
  }
  
  void forceRippleRedraw() {
    Drawable drawable = this.rippleDrawable;
    if (drawable != null) {
      Rect rect = drawable.getBounds();
      int i = rect.bottom;
      this.rippleDrawable.setBounds(rect.left, rect.top, rect.right, i - 1);
      this.rippleDrawable.setBounds(rect.left, rect.top, rect.right, i);
    } 
  }
  
  MaterialShapeDrawable getBackground() {
    return this.bgDrawable;
  }
  
  ColorStateList getCardBackgroundColor() {
    return this.bgDrawable.getFillColor();
  }
  
  ColorStateList getCardForegroundColor() {
    return this.foregroundContentDrawable.getFillColor();
  }
  
  Drawable getCheckedIcon() {
    return this.checkedIcon;
  }
  
  int getCheckedIconGravity() {
    return this.checkedIconGravity;
  }
  
  int getCheckedIconMargin() {
    return this.checkedIconMargin;
  }
  
  int getCheckedIconSize() {
    return this.checkedIconSize;
  }
  
  ColorStateList getCheckedIconTint() {
    return this.checkedIconTint;
  }
  
  float getCornerRadius() {
    return this.bgDrawable.getTopLeftCornerResolvedSize();
  }
  
  float getProgress() {
    return this.bgDrawable.getInterpolation();
  }
  
  ColorStateList getRippleColor() {
    return this.rippleColor;
  }
  
  ShapeAppearanceModel getShapeAppearanceModel() {
    return this.shapeAppearanceModel;
  }
  
  int getStrokeColor() {
    int i;
    ColorStateList colorStateList = this.strokeColor;
    if (colorStateList == null) {
      i = -1;
    } else {
      i = colorStateList.getDefaultColor();
    } 
    return i;
  }
  
  ColorStateList getStrokeColorStateList() {
    return this.strokeColor;
  }
  
  int getStrokeWidth() {
    return this.strokeWidth;
  }
  
  Rect getUserContentPadding() {
    return this.userContentPadding;
  }
  
  boolean isBackgroundOverwritten() {
    return this.isBackgroundOverwritten;
  }
  
  boolean isCheckable() {
    return this.checkable;
  }
  
  void loadFromAttributes(TypedArray paramTypedArray) {
    MaterialShapeDrawable materialShapeDrawable;
    ColorStateList colorStateList = MaterialResources.getColorStateList(this.materialCardView.getContext(), paramTypedArray, R.styleable.MaterialCardView_strokeColor);
    this.strokeColor = colorStateList;
    if (colorStateList == null)
      this.strokeColor = ColorStateList.valueOf(-1); 
    this.strokeWidth = paramTypedArray.getDimensionPixelSize(R.styleable.MaterialCardView_strokeWidth, 0);
    boolean bool = paramTypedArray.getBoolean(R.styleable.MaterialCardView_android_checkable, false);
    this.checkable = bool;
    this.materialCardView.setLongClickable(bool);
    this.checkedIconTint = MaterialResources.getColorStateList(this.materialCardView.getContext(), paramTypedArray, R.styleable.MaterialCardView_checkedIconTint);
    setCheckedIcon(MaterialResources.getDrawable(this.materialCardView.getContext(), paramTypedArray, R.styleable.MaterialCardView_checkedIcon));
    setCheckedIconSize(paramTypedArray.getDimensionPixelSize(R.styleable.MaterialCardView_checkedIconSize, 0));
    setCheckedIconMargin(paramTypedArray.getDimensionPixelSize(R.styleable.MaterialCardView_checkedIconMargin, 0));
    this.checkedIconGravity = paramTypedArray.getInteger(R.styleable.MaterialCardView_checkedIconGravity, 8388661);
    colorStateList = MaterialResources.getColorStateList(this.materialCardView.getContext(), paramTypedArray, R.styleable.MaterialCardView_rippleColor);
    this.rippleColor = colorStateList;
    if (colorStateList == null)
      this.rippleColor = ColorStateList.valueOf(MaterialColors.getColor((View)this.materialCardView, R.attr.colorControlHighlight)); 
    setCardForegroundColor(MaterialResources.getColorStateList(this.materialCardView.getContext(), paramTypedArray, R.styleable.MaterialCardView_cardForegroundColor));
    updateRippleColor();
    updateElevation();
    updateStroke();
    this.materialCardView.setBackgroundInternal(insetDrawable((Drawable)this.bgDrawable));
    if (shouldUseClickableForeground()) {
      Drawable drawable = getClickableForeground();
    } else {
      materialShapeDrawable = this.foregroundContentDrawable;
    } 
    this.fgDrawable = (Drawable)materialShapeDrawable;
    this.materialCardView.setForeground(insetDrawable((Drawable)materialShapeDrawable));
  }
  
  void recalculateCheckedIconPosition(int paramInt1, int paramInt2) {
    if (this.clickableForegroundDrawable != null) {
      int i;
      int j;
      int k;
      byte b;
      if (this.materialCardView.getUseCompatPadding()) {
        k = (int)Math.ceil((calculateVerticalBackgroundPadding() * 2.0F));
        b = (int)Math.ceil((calculateHorizontalBackgroundPadding() * 2.0F));
      } else {
        k = 0;
        b = 0;
      } 
      if (isCheckedIconEnd()) {
        i = paramInt1 - this.checkedIconMargin - this.checkedIconSize - b;
      } else {
        i = this.checkedIconMargin;
      } 
      if (isCheckedIconBottom()) {
        j = this.checkedIconMargin;
      } else {
        j = paramInt2 - this.checkedIconMargin - this.checkedIconSize - k;
      } 
      if (isCheckedIconEnd()) {
        paramInt1 = this.checkedIconMargin;
      } else {
        paramInt1 = paramInt1 - this.checkedIconMargin - this.checkedIconSize - b;
      } 
      if (isCheckedIconBottom()) {
        paramInt2 = paramInt2 - this.checkedIconMargin - this.checkedIconSize - k;
      } else {
        paramInt2 = this.checkedIconMargin;
      } 
      if (this.materialCardView.getLayoutDirection() == 1) {
        k = paramInt1;
        paramInt1 = i;
        i = k;
      } 
      this.clickableForegroundDrawable.setLayerInset(2, i, paramInt2, paramInt1, j);
    } 
  }
  
  void setBackgroundOverwritten(boolean paramBoolean) {
    this.isBackgroundOverwritten = paramBoolean;
  }
  
  void setCardBackgroundColor(ColorStateList paramColorStateList) {
    this.bgDrawable.setFillColor(paramColorStateList);
  }
  
  void setCardForegroundColor(ColorStateList paramColorStateList) {
    MaterialShapeDrawable materialShapeDrawable = this.foregroundContentDrawable;
    ColorStateList colorStateList = paramColorStateList;
    if (paramColorStateList == null)
      colorStateList = ColorStateList.valueOf(0); 
    materialShapeDrawable.setFillColor(colorStateList);
  }
  
  void setCheckable(boolean paramBoolean) {
    this.checkable = paramBoolean;
  }
  
  public void setChecked(boolean paramBoolean) {
    setChecked(paramBoolean, false);
  }
  
  public void setChecked(boolean paramBoolean1, boolean paramBoolean2) {
    Drawable drawable = this.checkedIcon;
    if (drawable != null)
      if (paramBoolean2) {
        animateCheckedIcon(paramBoolean1);
      } else {
        float f;
        boolean bool;
        if (paramBoolean1) {
          bool = true;
        } else {
          bool = false;
        } 
        drawable.setAlpha(bool);
        if (paramBoolean1) {
          f = 1.0F;
        } else {
          f = 0.0F;
        } 
        this.checkedAnimationProgress = f;
      }  
  }
  
  void setCheckedIcon(Drawable paramDrawable) {
    if (paramDrawable != null) {
      paramDrawable = DrawableCompat.wrap(paramDrawable).mutate();
      this.checkedIcon = paramDrawable;
      paramDrawable.setTintList(this.checkedIconTint);
      setChecked(this.materialCardView.isChecked());
    } else {
      this.checkedIcon = CHECKED_ICON_NONE;
    } 
    LayerDrawable layerDrawable = this.clickableForegroundDrawable;
    if (layerDrawable != null)
      layerDrawable.setDrawableByLayerId(R.id.mtrl_card_checked_layer_id, this.checkedIcon); 
  }
  
  void setCheckedIconGravity(int paramInt) {
    this.checkedIconGravity = paramInt;
    recalculateCheckedIconPosition(this.materialCardView.getMeasuredWidth(), this.materialCardView.getMeasuredHeight());
  }
  
  void setCheckedIconMargin(int paramInt) {
    this.checkedIconMargin = paramInt;
  }
  
  void setCheckedIconSize(int paramInt) {
    this.checkedIconSize = paramInt;
  }
  
  void setCheckedIconTint(ColorStateList paramColorStateList) {
    this.checkedIconTint = paramColorStateList;
    Drawable drawable = this.checkedIcon;
    if (drawable != null)
      drawable.setTintList(paramColorStateList); 
  }
  
  void setCornerRadius(float paramFloat) {
    setShapeAppearanceModel(this.shapeAppearanceModel.withCornerSize(paramFloat));
    this.fgDrawable.invalidateSelf();
    if (shouldAddCornerPaddingOutsideCardBackground() || shouldAddCornerPaddingInsideCardBackground())
      updateContentPadding(); 
    if (shouldAddCornerPaddingOutsideCardBackground())
      updateInsets(); 
  }
  
  void setProgress(float paramFloat) {
    this.bgDrawable.setInterpolation(paramFloat);
    MaterialShapeDrawable materialShapeDrawable = this.foregroundContentDrawable;
    if (materialShapeDrawable != null)
      materialShapeDrawable.setInterpolation(paramFloat); 
    materialShapeDrawable = this.foregroundShapeDrawable;
    if (materialShapeDrawable != null)
      materialShapeDrawable.setInterpolation(paramFloat); 
  }
  
  void setRippleColor(ColorStateList paramColorStateList) {
    this.rippleColor = paramColorStateList;
    updateRippleColor();
  }
  
  void setShapeAppearanceModel(ShapeAppearanceModel paramShapeAppearanceModel) {
    this.shapeAppearanceModel = paramShapeAppearanceModel;
    this.bgDrawable.setShapeAppearanceModel(paramShapeAppearanceModel);
    MaterialShapeDrawable materialShapeDrawable = this.bgDrawable;
    materialShapeDrawable.setShadowBitmapDrawingEnable(materialShapeDrawable.isRoundRect() ^ true);
    materialShapeDrawable = this.foregroundContentDrawable;
    if (materialShapeDrawable != null)
      materialShapeDrawable.setShapeAppearanceModel(paramShapeAppearanceModel); 
    materialShapeDrawable = this.foregroundShapeDrawable;
    if (materialShapeDrawable != null)
      materialShapeDrawable.setShapeAppearanceModel(paramShapeAppearanceModel); 
  }
  
  void setStrokeColor(ColorStateList paramColorStateList) {
    if (this.strokeColor == paramColorStateList)
      return; 
    this.strokeColor = paramColorStateList;
    updateStroke();
  }
  
  void setStrokeWidth(int paramInt) {
    if (paramInt == this.strokeWidth)
      return; 
    this.strokeWidth = paramInt;
    updateStroke();
  }
  
  void setUserContentPadding(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    this.userContentPadding.set(paramInt1, paramInt2, paramInt3, paramInt4);
    updateContentPadding();
  }
  
  void updateClickable() {
    MaterialShapeDrawable materialShapeDrawable;
    Drawable drawable = this.fgDrawable;
    if (shouldUseClickableForeground()) {
      Drawable drawable1 = getClickableForeground();
    } else {
      materialShapeDrawable = this.foregroundContentDrawable;
    } 
    this.fgDrawable = (Drawable)materialShapeDrawable;
    if (drawable != materialShapeDrawable)
      updateInsetForeground((Drawable)materialShapeDrawable); 
  }
  
  void updateContentPadding() {
    float f;
    if (shouldAddCornerPaddingInsideCardBackground() || shouldAddCornerPaddingOutsideCardBackground()) {
      f = calculateActualCornerPadding();
    } else {
      f = 0.0F;
    } 
    int i = (int)(f - getParentCardViewCalculatedCornerPadding());
    this.materialCardView.setAncestorContentPadding(this.userContentPadding.left + i, this.userContentPadding.top + i, this.userContentPadding.right + i, this.userContentPadding.bottom + i);
  }
  
  void updateElevation() {
    this.bgDrawable.setElevation(this.materialCardView.getCardElevation());
  }
  
  void updateInsets() {
    if (!isBackgroundOverwritten())
      this.materialCardView.setBackgroundInternal(insetDrawable((Drawable)this.bgDrawable)); 
    this.materialCardView.setForeground(insetDrawable(this.fgDrawable));
  }
  
  void updateStroke() {
    this.foregroundContentDrawable.setStroke(this.strokeWidth, this.strokeColor);
  }
  
  static {
    Drawable drawable;
  }
  
  private static final float CARD_VIEW_SHADOW_MULTIPLIER = 1.5F;
  
  private static final int CHECKED_ICON_LAYER_INDEX = 2;
  
  private static final Drawable CHECKED_ICON_NONE;
  
  private static final double COS_45 = Math.cos(Math.toRadians(45.0D));
  
  public static final int DEFAULT_FADE_ANIM_DURATION = 300;
  
  private static final int DEFAULT_STROKE_VALUE = -1;
  
  private final MaterialShapeDrawable bgDrawable;
  
  private boolean checkable;
  
  private float checkedAnimationProgress = 0.0F;
  
  private Drawable checkedIcon;
  
  private int checkedIconGravity;
  
  private int checkedIconMargin;
  
  private int checkedIconSize;
  
  private ColorStateList checkedIconTint;
  
  private LayerDrawable clickableForegroundDrawable;
  
  private Drawable fgDrawable;
  
  private final MaterialShapeDrawable foregroundContentDrawable;
  
  private MaterialShapeDrawable foregroundShapeDrawable;
  
  private ValueAnimator iconAnimator;
  
  private final TimeInterpolator iconFadeAnimInterpolator;
  
  private final int iconFadeInAnimDuration;
  
  private final int iconFadeOutAnimDuration;
  
  private boolean isBackgroundOverwritten = false;
  
  private final MaterialCardView materialCardView;
  
  private ColorStateList rippleColor;
  
  private Drawable rippleDrawable;
  
  private ShapeAppearanceModel shapeAppearanceModel;
  
  private ColorStateList strokeColor;
  
  private int strokeWidth;
  
  private final Rect userContentPadding = new Rect();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\card\MaterialCardViewHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */