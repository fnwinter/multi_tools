package com.google.android.material.badge;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.internal.TextDrawableHelper;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.resources.TextAppearance;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.ShapeAppearanceModel;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.ref.WeakReference;
import java.text.NumberFormat;
import java.util.Locale;

public class BadgeDrawable extends Drawable implements TextDrawableHelper.TextDrawableDelegate {
  public static final int BADGE_CONTENT_NOT_TRUNCATED = -2;
  
  public static final int BADGE_FIXED_EDGE_END = 1;
  
  public static final int BADGE_FIXED_EDGE_START = 0;
  
  static final int BADGE_RADIUS_NOT_SPECIFIED = -1;
  
  @Deprecated
  public static final int BOTTOM_END = 8388693;
  
  @Deprecated
  public static final int BOTTOM_START = 8388691;
  
  static final String DEFAULT_EXCEED_MAX_BADGE_NUMBER_SUFFIX = "+";
  
  static final String DEFAULT_EXCEED_MAX_BADGE_TEXT_SUFFIX = "…";
  
  private static final int DEFAULT_STYLE = R.style.Widget_MaterialComponents_Badge;
  
  private static final int DEFAULT_THEME_ATTR = R.attr.badgeStyle;
  
  private static final float FONT_SCALE_THRESHOLD = 0.3F;
  
  static final int OFFSET_ALIGNMENT_MODE_EDGE = 0;
  
  static final int OFFSET_ALIGNMENT_MODE_LEGACY = 1;
  
  private static final String TAG = "Badge";
  
  public static final int TOP_END = 8388661;
  
  public static final int TOP_START = 8388659;
  
  private WeakReference<View> anchorViewRef;
  
  private final Rect badgeBounds;
  
  private float badgeCenterX;
  
  private float badgeCenterY;
  
  private final WeakReference<Context> contextRef;
  
  private float cornerRadius;
  
  private WeakReference<FrameLayout> customBadgeParentRef;
  
  private float halfBadgeHeight;
  
  private float halfBadgeWidth;
  
  private int maxBadgeNumber;
  
  private final MaterialShapeDrawable shapeDrawable;
  
  private final BadgeState state;
  
  private final TextDrawableHelper textDrawableHelper;
  
  private BadgeDrawable(Context paramContext, int paramInt1, int paramInt2, int paramInt3, BadgeState.State paramState) {
    this.contextRef = new WeakReference<>(paramContext);
    ThemeEnforcement.checkMaterialTheme(paramContext);
    this.badgeBounds = new Rect();
    TextDrawableHelper textDrawableHelper = new TextDrawableHelper(this);
    this.textDrawableHelper = textDrawableHelper;
    textDrawableHelper.getTextPaint().setTextAlign(Paint.Align.CENTER);
    BadgeState badgeState = new BadgeState(paramContext, paramInt1, paramInt2, paramInt3, paramState);
    this.state = badgeState;
    if (hasBadgeContent()) {
      paramInt1 = badgeState.getBadgeWithTextShapeAppearanceResId();
    } else {
      paramInt1 = badgeState.getBadgeShapeAppearanceResId();
    } 
    if (hasBadgeContent()) {
      paramInt2 = badgeState.getBadgeWithTextShapeAppearanceOverlayResId();
    } else {
      paramInt2 = badgeState.getBadgeShapeAppearanceOverlayResId();
    } 
    this.shapeDrawable = new MaterialShapeDrawable(ShapeAppearanceModel.builder(paramContext, paramInt1, paramInt2).build());
    restoreState();
  }
  
  private void autoAdjustWithinGrandparentBounds(View paramView) {
    ViewParent viewParent;
    FrameLayout frameLayout2 = getCustomBadgeParent();
    FrameLayout frameLayout1 = frameLayout2;
    if (frameLayout2 == null)
      viewParent = paramView.getParent(); 
    if (viewParent instanceof View && viewParent.getParent() instanceof View)
      autoAdjustWithinViewBounds(paramView, (View)viewParent.getParent()); 
  }
  
  private void autoAdjustWithinViewBounds(View paramView1, View paramView2) {
    FrameLayout frameLayout1;
    ViewParent viewParent;
    boolean bool;
    FrameLayout frameLayout2 = getCustomBadgeParent();
    if (frameLayout2 == null) {
      f2 = paramView1.getY();
      f1 = paramView1.getX();
      viewParent = paramView1.getParent();
    } else {
      f2 = 0.0F;
      f1 = 0.0F;
      frameLayout1 = frameLayout2;
    } 
    while (true) {
      bool = frameLayout1 instanceof View;
      if (bool && frameLayout1 != paramView2) {
        ViewParent viewParent1 = frameLayout1.getParent();
        if (!(viewParent1 instanceof ViewGroup) || ((ViewGroup)viewParent1).getClipChildren())
          break; 
        View view1 = (View)frameLayout1;
        f2 += view1.getY();
        f1 += view1.getX();
        viewParent = frameLayout1.getParent();
        continue;
      } 
      break;
    } 
    if (!bool)
      return; 
    float f4 = getTopCutOff(f2);
    float f3 = getLeftCutOff(f1);
    View view = (View)viewParent;
    float f2 = getBottomCutOff(view.getHeight(), f2);
    float f1 = getRightCutoff(view.getWidth(), f1);
    if (f4 < 0.0F)
      this.badgeCenterY += Math.abs(f4); 
    if (f3 < 0.0F)
      this.badgeCenterX += Math.abs(f3); 
    if (f2 > 0.0F)
      this.badgeCenterY -= Math.abs(f2); 
    if (f1 > 0.0F)
      this.badgeCenterX -= Math.abs(f1); 
  }
  
  private void calculateCenterAndBounds(Rect paramRect, View paramView) {
    float f;
    if (hasBadgeContent()) {
      f = this.state.badgeWithTextRadius;
    } else {
      f = this.state.badgeRadius;
    } 
    this.cornerRadius = f;
    if (f != -1.0F) {
      this.halfBadgeWidth = f;
      this.halfBadgeHeight = f;
    } else {
      if (hasBadgeContent()) {
        f = this.state.badgeWithTextWidth;
      } else {
        f = this.state.badgeWidth;
      } 
      this.halfBadgeWidth = Math.round(f / 2.0F);
      if (hasBadgeContent()) {
        f = this.state.badgeWithTextHeight;
      } else {
        f = this.state.badgeHeight;
      } 
      this.halfBadgeHeight = Math.round(f / 2.0F);
    } 
    if (hasBadgeContent()) {
      String str = getBadgeContent();
      this.halfBadgeWidth = Math.max(this.halfBadgeWidth, this.textDrawableHelper.getTextWidth(str) / 2.0F + this.state.getBadgeHorizontalPadding());
      f = Math.max(this.halfBadgeHeight, this.textDrawableHelper.getTextHeight(str) / 2.0F + this.state.getBadgeVerticalPadding());
      this.halfBadgeHeight = f;
      this.halfBadgeWidth = Math.max(this.halfBadgeWidth, f);
    } 
    int j = getTotalVerticalOffsetForState();
    int i = this.state.getBadgeGravity();
    if (i != 8388691 && i != 8388693) {
      this.badgeCenterY = (paramRect.top + j);
    } else {
      this.badgeCenterY = (paramRect.bottom - j);
    } 
    i = getTotalHorizontalOffsetForState();
    j = this.state.getBadgeGravity();
    if (j != 8388659 && j != 8388691) {
      if (this.state.badgeFixedEdge == 0) {
        if (paramView.getLayoutDirection() == 0) {
          f = paramRect.right + this.halfBadgeWidth - i;
        } else {
          f = paramRect.left - this.halfBadgeWidth + i;
        } 
      } else if (paramView.getLayoutDirection() == 0) {
        f = paramRect.right - this.halfBadgeWidth + this.halfBadgeHeight * 2.0F - i;
      } else {
        f = paramRect.left + this.halfBadgeWidth - this.halfBadgeHeight * 2.0F - i;
      } 
      this.badgeCenterX = f;
    } else {
      if (this.state.badgeFixedEdge == 0) {
        if (paramView.getLayoutDirection() == 0) {
          f = paramRect.left + this.halfBadgeWidth - this.halfBadgeHeight * 2.0F - i;
        } else {
          f = paramRect.right - this.halfBadgeWidth + this.halfBadgeHeight * 2.0F - i;
        } 
      } else if (paramView.getLayoutDirection() == 0) {
        f = paramRect.left - this.halfBadgeWidth + i;
      } else {
        f = paramRect.right + this.halfBadgeWidth - i;
      } 
      this.badgeCenterX = f;
    } 
    if (this.state.isAutoAdjustedToGrandparentBounds()) {
      autoAdjustWithinGrandparentBounds(paramView);
    } else {
      autoAdjustWithinViewBounds(paramView, (View)null);
    } 
  }
  
  public static BadgeDrawable create(Context paramContext) {
    return new BadgeDrawable(paramContext, 0, DEFAULT_THEME_ATTR, DEFAULT_STYLE, null);
  }
  
  public static BadgeDrawable createFromResource(Context paramContext, int paramInt) {
    return new BadgeDrawable(paramContext, paramInt, DEFAULT_THEME_ATTR, DEFAULT_STYLE, null);
  }
  
  static BadgeDrawable createFromSavedState(Context paramContext, BadgeState.State paramState) {
    return new BadgeDrawable(paramContext, 0, DEFAULT_THEME_ATTR, DEFAULT_STYLE, paramState);
  }
  
  private void drawBadgeContent(Canvas paramCanvas) {
    String str = getBadgeContent();
    if (str != null) {
      int i;
      Rect rect = new Rect();
      this.textDrawableHelper.getTextPaint().getTextBounds(str, 0, str.length(), rect);
      float f1 = this.badgeCenterY - rect.exactCenterY();
      float f2 = this.badgeCenterX;
      if (rect.bottom <= 0) {
        i = (int)f1;
      } else {
        i = Math.round(f1);
      } 
      paramCanvas.drawText(str, f2, i, (Paint)this.textDrawableHelper.getTextPaint());
    } 
  }
  
  private String getBadgeContent() {
    return hasText() ? getTextBadgeText() : (hasNumber() ? getNumberBadgeText() : null);
  }
  
  private float getBottomCutOff(float paramFloat1, float paramFloat2) {
    return this.badgeCenterY + this.halfBadgeHeight - paramFloat1 + paramFloat2;
  }
  
  private CharSequence getEmptyContentDescription() {
    return this.state.getContentDescriptionNumberless();
  }
  
  private float getLeftCutOff(float paramFloat) {
    return this.badgeCenterX - this.halfBadgeWidth + paramFloat;
  }
  
  private String getNumberBadgeText() {
    if (this.maxBadgeNumber == -2 || getNumber() <= this.maxBadgeNumber)
      return NumberFormat.getInstance(this.state.getNumberLocale()).format(getNumber()); 
    Context context = this.contextRef.get();
    return (context == null) ? "" : String.format(this.state.getNumberLocale(), context.getString(R.string.mtrl_exceed_max_badge_number_suffix), new Object[] { Integer.valueOf(this.maxBadgeNumber), "+" });
  }
  
  private String getNumberContentDescription() {
    if (this.state.getContentDescriptionQuantityStrings() != 0) {
      Context context = this.contextRef.get();
      return (context == null) ? null : ((this.maxBadgeNumber == -2 || getNumber() <= this.maxBadgeNumber) ? context.getResources().getQuantityString(this.state.getContentDescriptionQuantityStrings(), getNumber(), new Object[] { Integer.valueOf(getNumber()) }) : context.getString(this.state.getContentDescriptionExceedsMaxBadgeNumberStringResource(), new Object[] { Integer.valueOf(this.maxBadgeNumber) }));
    } 
    return null;
  }
  
  private float getRightCutoff(float paramFloat1, float paramFloat2) {
    return this.badgeCenterX + this.halfBadgeWidth - paramFloat1 + paramFloat2;
  }
  
  private String getTextBadgeText() {
    String str2 = getText();
    int i = getMaxCharacterCount();
    if (i == -2)
      return str2; 
    String str1 = str2;
    if (str2 != null) {
      str1 = str2;
      if (str2.length() > i) {
        Context context = this.contextRef.get();
        if (context == null)
          return ""; 
        str2 = str2.substring(0, i - 1);
        str1 = String.format(context.getString(R.string.m3_exceed_max_badge_text_suffix), new Object[] { str2, "…" });
      } 
    } 
    return str1;
  }
  
  private CharSequence getTextContentDescription() {
    CharSequence charSequence = this.state.getContentDescriptionForText();
    return (charSequence != null) ? charSequence : getText();
  }
  
  private float getTopCutOff(float paramFloat) {
    return this.badgeCenterY - this.halfBadgeHeight + paramFloat;
  }
  
  private int getTotalHorizontalOffsetForState() {
    int i;
    if (hasBadgeContent()) {
      i = this.state.getHorizontalOffsetWithText();
    } else {
      i = this.state.getHorizontalOffsetWithoutText();
    } 
    int j = i;
    if (this.state.offsetAlignmentMode == 1) {
      if (hasBadgeContent()) {
        j = this.state.horizontalInsetWithText;
      } else {
        j = this.state.horizontalInset;
      } 
      j = i + j;
    } 
    return j + this.state.getAdditionalHorizontalOffset();
  }
  
  private int getTotalVerticalOffsetForState() {
    int i = this.state.getVerticalOffsetWithoutText();
    if (hasBadgeContent()) {
      int k = this.state.getVerticalOffsetWithText();
      Context context = this.contextRef.get();
      i = k;
      if (context != null) {
        float f = AnimationUtils.lerp(0.0F, 1.0F, 0.3F, 1.0F, MaterialResources.getFontScale(context) - 1.0F);
        i = AnimationUtils.lerp(k, k - this.state.getLargeFontVerticalOffsetAdjustment(), f);
      } 
    } 
    int j = i;
    if (this.state.offsetAlignmentMode == 0)
      j = i - Math.round(this.halfBadgeHeight); 
    return j + this.state.getAdditionalVerticalOffset();
  }
  
  private boolean hasBadgeContent() {
    return (hasText() || hasNumber());
  }
  
  private void onAlphaUpdated() {
    this.textDrawableHelper.getTextPaint().setAlpha(getAlpha());
    invalidateSelf();
  }
  
  private void onBackgroundColorUpdated() {
    ColorStateList colorStateList = ColorStateList.valueOf(this.state.getBackgroundColor());
    if (this.shapeDrawable.getFillColor() != colorStateList) {
      this.shapeDrawable.setFillColor(colorStateList);
      invalidateSelf();
    } 
  }
  
  private void onBadgeContentUpdated() {
    this.textDrawableHelper.setTextSizeDirty(true);
    onBadgeShapeAppearanceUpdated();
    updateCenterAndBounds();
    invalidateSelf();
  }
  
  private void onBadgeGravityUpdated() {
    WeakReference<View> weakReference = this.anchorViewRef;
    if (weakReference != null && weakReference.get() != null) {
      View view = this.anchorViewRef.get();
      WeakReference<FrameLayout> weakReference1 = this.customBadgeParentRef;
      if (weakReference1 != null) {
        FrameLayout frameLayout = weakReference1.get();
      } else {
        weakReference1 = null;
      } 
      updateBadgeCoordinates(view, (FrameLayout)weakReference1);
    } 
  }
  
  private void onBadgeShapeAppearanceUpdated() {
    int i;
    int j;
    Context context = this.contextRef.get();
    if (context == null)
      return; 
    MaterialShapeDrawable materialShapeDrawable = this.shapeDrawable;
    if (hasBadgeContent()) {
      i = this.state.getBadgeWithTextShapeAppearanceResId();
    } else {
      i = this.state.getBadgeShapeAppearanceResId();
    } 
    if (hasBadgeContent()) {
      j = this.state.getBadgeWithTextShapeAppearanceOverlayResId();
    } else {
      j = this.state.getBadgeShapeAppearanceOverlayResId();
    } 
    materialShapeDrawable.setShapeAppearanceModel(ShapeAppearanceModel.builder(context, i, j).build());
    invalidateSelf();
  }
  
  private void onBadgeTextAppearanceUpdated() {
    Context context = this.contextRef.get();
    if (context == null)
      return; 
    TextAppearance textAppearance = new TextAppearance(context, this.state.getTextAppearanceResId());
    if (this.textDrawableHelper.getTextAppearance() == textAppearance)
      return; 
    this.textDrawableHelper.setTextAppearance(textAppearance, context);
    onBadgeTextColorUpdated();
    updateCenterAndBounds();
    invalidateSelf();
  }
  
  private void onBadgeTextColorUpdated() {
    this.textDrawableHelper.getTextPaint().setColor(this.state.getBadgeTextColor());
    invalidateSelf();
  }
  
  private void onMaxBadgeLengthUpdated() {
    updateMaxBadgeNumber();
    this.textDrawableHelper.setTextSizeDirty(true);
    updateCenterAndBounds();
    invalidateSelf();
  }
  
  private void onNumberUpdated() {
    if (!hasText())
      onBadgeContentUpdated(); 
  }
  
  private void onTextUpdated() {
    onBadgeContentUpdated();
  }
  
  private void onVisibilityUpdated() {
    setVisible(this.state.isVisible(), false);
  }
  
  private void restoreState() {
    onBadgeShapeAppearanceUpdated();
    onBadgeTextAppearanceUpdated();
    onMaxBadgeLengthUpdated();
    onBadgeContentUpdated();
    onAlphaUpdated();
    onBackgroundColorUpdated();
    onBadgeTextColorUpdated();
    onBadgeGravityUpdated();
    updateCenterAndBounds();
    onVisibilityUpdated();
  }
  
  private static void updateAnchorParentToNotClip(View paramView) {
    ViewGroup viewGroup = (ViewGroup)paramView.getParent();
    viewGroup.setClipChildren(false);
    viewGroup.setClipToPadding(false);
  }
  
  private void updateCenterAndBounds() {
    Context context = this.contextRef.get();
    WeakReference<View> weakReference = this.anchorViewRef;
    ViewGroup viewGroup = null;
    if (weakReference != null) {
      View view = weakReference.get();
    } else {
      weakReference = null;
    } 
    if (context != null && weakReference != null) {
      Rect rect1 = new Rect();
      rect1.set(this.badgeBounds);
      Rect rect2 = new Rect();
      weakReference.getDrawingRect(rect2);
      WeakReference<FrameLayout> weakReference1 = this.customBadgeParentRef;
      if (weakReference1 != null)
        viewGroup = (ViewGroup)weakReference1.get(); 
      if (viewGroup != null)
        viewGroup.offsetDescendantRectToMyCoords((View)weakReference, rect2); 
      calculateCenterAndBounds(rect2, (View)weakReference);
      BadgeUtils.updateBadgeBounds(this.badgeBounds, this.badgeCenterX, this.badgeCenterY, this.halfBadgeWidth, this.halfBadgeHeight);
      float f = this.cornerRadius;
      if (f != -1.0F)
        this.shapeDrawable.setCornerSize(f); 
      if (!rect1.equals(this.badgeBounds))
        this.shapeDrawable.setBounds(this.badgeBounds); 
    } 
  }
  
  private void updateMaxBadgeNumber() {
    if (getMaxCharacterCount() != -2) {
      this.maxBadgeNumber = (int)Math.pow(10.0D, getMaxCharacterCount() - 1.0D) - 1;
    } else {
      this.maxBadgeNumber = getMaxNumber();
    } 
  }
  
  public void clearNumber() {
    if (this.state.hasNumber()) {
      this.state.clearNumber();
      onNumberUpdated();
    } 
  }
  
  public void clearText() {
    if (this.state.hasText()) {
      this.state.clearText();
      onTextUpdated();
    } 
  }
  
  public void draw(Canvas paramCanvas) {
    if (!getBounds().isEmpty() && getAlpha() != 0 && isVisible()) {
      this.shapeDrawable.draw(paramCanvas);
      if (hasBadgeContent())
        drawBadgeContent(paramCanvas); 
    } 
  }
  
  int getAdditionalHorizontalOffset() {
    return this.state.getAdditionalHorizontalOffset();
  }
  
  int getAdditionalVerticalOffset() {
    return this.state.getAdditionalVerticalOffset();
  }
  
  public int getAlpha() {
    return this.state.getAlpha();
  }
  
  public int getBackgroundColor() {
    return this.shapeDrawable.getFillColor().getDefaultColor();
  }
  
  public int getBadgeGravity() {
    return this.state.getBadgeGravity();
  }
  
  public Locale getBadgeNumberLocale() {
    return this.state.getNumberLocale();
  }
  
  public int getBadgeTextColor() {
    return this.textDrawableHelper.getTextPaint().getColor();
  }
  
  public CharSequence getContentDescription() {
    return !isVisible() ? null : (hasText() ? getTextContentDescription() : (hasNumber() ? getNumberContentDescription() : getEmptyContentDescription()));
  }
  
  public FrameLayout getCustomBadgeParent() {
    WeakReference<FrameLayout> weakReference = this.customBadgeParentRef;
    if (weakReference != null) {
      FrameLayout frameLayout = weakReference.get();
    } else {
      weakReference = null;
    } 
    return (FrameLayout)weakReference;
  }
  
  public int getHorizontalOffset() {
    return this.state.getHorizontalOffsetWithoutText();
  }
  
  public int getHorizontalOffsetWithText() {
    return this.state.getHorizontalOffsetWithText();
  }
  
  public int getHorizontalOffsetWithoutText() {
    return this.state.getHorizontalOffsetWithoutText();
  }
  
  public int getHorizontalPadding() {
    return this.state.getBadgeHorizontalPadding();
  }
  
  public int getIntrinsicHeight() {
    return this.badgeBounds.height();
  }
  
  public int getIntrinsicWidth() {
    return this.badgeBounds.width();
  }
  
  public int getLargeFontVerticalOffsetAdjustment() {
    return this.state.getLargeFontVerticalOffsetAdjustment();
  }
  
  public int getMaxCharacterCount() {
    return this.state.getMaxCharacterCount();
  }
  
  public int getMaxNumber() {
    return this.state.getMaxNumber();
  }
  
  public int getNumber() {
    boolean bool;
    if (this.state.hasNumber()) {
      bool = this.state.getNumber();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public int getOpacity() {
    return -3;
  }
  
  BadgeState.State getSavedState() {
    return this.state.getOverridingState();
  }
  
  public String getText() {
    return this.state.getText();
  }
  
  public int getVerticalOffset() {
    return this.state.getVerticalOffsetWithoutText();
  }
  
  public int getVerticalOffsetWithText() {
    return this.state.getVerticalOffsetWithText();
  }
  
  public int getVerticalOffsetWithoutText() {
    return this.state.getVerticalOffsetWithoutText();
  }
  
  public int getVerticalPadding() {
    return this.state.getBadgeVerticalPadding();
  }
  
  public boolean hasNumber() {
    boolean bool;
    if (!this.state.hasText() && this.state.hasNumber()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean hasText() {
    return this.state.hasText();
  }
  
  public boolean isStateful() {
    return false;
  }
  
  public boolean onStateChange(int[] paramArrayOfint) {
    return super.onStateChange(paramArrayOfint);
  }
  
  public void onTextSizeChange() {
    invalidateSelf();
  }
  
  void setAdditionalHorizontalOffset(int paramInt) {
    this.state.setAdditionalHorizontalOffset(paramInt);
    updateCenterAndBounds();
  }
  
  void setAdditionalVerticalOffset(int paramInt) {
    this.state.setAdditionalVerticalOffset(paramInt);
    updateCenterAndBounds();
  }
  
  public void setAlpha(int paramInt) {
    this.state.setAlpha(paramInt);
    onAlphaUpdated();
  }
  
  @Deprecated
  public void setAutoAdjustToWithinGrandparentBounds(boolean paramBoolean) {
    if (this.state.isAutoAdjustedToGrandparentBounds() == paramBoolean)
      return; 
    this.state.setAutoAdjustToGrandparentBounds(paramBoolean);
    WeakReference<View> weakReference = this.anchorViewRef;
    if (weakReference != null && weakReference.get() != null)
      autoAdjustWithinGrandparentBounds(this.anchorViewRef.get()); 
  }
  
  public void setBackgroundColor(int paramInt) {
    this.state.setBackgroundColor(paramInt);
    onBackgroundColorUpdated();
  }
  
  public void setBadgeFixedEdge(int paramInt) {
    if (this.state.badgeFixedEdge != paramInt) {
      this.state.badgeFixedEdge = paramInt;
      updateCenterAndBounds();
    } 
  }
  
  public void setBadgeGravity(int paramInt) {
    if (paramInt == 8388691 || paramInt == 8388693)
      Log.w("Badge", "Bottom badge gravities are deprecated; please use a top gravity instead."); 
    if (this.state.getBadgeGravity() != paramInt) {
      this.state.setBadgeGravity(paramInt);
      onBadgeGravityUpdated();
    } 
  }
  
  public void setBadgeNumberLocale(Locale paramLocale) {
    if (!paramLocale.equals(this.state.getNumberLocale())) {
      this.state.setNumberLocale(paramLocale);
      invalidateSelf();
    } 
  }
  
  public void setBadgeTextColor(int paramInt) {
    if (this.textDrawableHelper.getTextPaint().getColor() != paramInt) {
      this.state.setBadgeTextColor(paramInt);
      onBadgeTextColorUpdated();
    } 
  }
  
  public void setBadgeWithTextShapeAppearance(int paramInt) {
    this.state.setBadgeWithTextShapeAppearanceResId(paramInt);
    onBadgeShapeAppearanceUpdated();
  }
  
  public void setBadgeWithTextShapeAppearanceOverlay(int paramInt) {
    this.state.setBadgeWithTextShapeAppearanceOverlayResId(paramInt);
    onBadgeShapeAppearanceUpdated();
  }
  
  public void setBadgeWithoutTextShapeAppearance(int paramInt) {
    this.state.setBadgeShapeAppearanceResId(paramInt);
    onBadgeShapeAppearanceUpdated();
  }
  
  public void setBadgeWithoutTextShapeAppearanceOverlay(int paramInt) {
    this.state.setBadgeShapeAppearanceOverlayResId(paramInt);
    onBadgeShapeAppearanceUpdated();
  }
  
  public void setColorFilter(ColorFilter paramColorFilter) {}
  
  public void setContentDescriptionExceedsMaxBadgeNumberStringResource(int paramInt) {
    this.state.setContentDescriptionExceedsMaxBadgeNumberStringResource(paramInt);
  }
  
  public void setContentDescriptionForText(CharSequence paramCharSequence) {
    this.state.setContentDescriptionForText(paramCharSequence);
  }
  
  public void setContentDescriptionNumberless(CharSequence paramCharSequence) {
    this.state.setContentDescriptionNumberless(paramCharSequence);
  }
  
  public void setContentDescriptionQuantityStringsResource(int paramInt) {
    this.state.setContentDescriptionQuantityStringsResource(paramInt);
  }
  
  public void setHorizontalOffset(int paramInt) {
    setHorizontalOffsetWithoutText(paramInt);
    setHorizontalOffsetWithText(paramInt);
  }
  
  public void setHorizontalOffsetWithText(int paramInt) {
    this.state.setHorizontalOffsetWithText(paramInt);
    updateCenterAndBounds();
  }
  
  public void setHorizontalOffsetWithoutText(int paramInt) {
    this.state.setHorizontalOffsetWithoutText(paramInt);
    updateCenterAndBounds();
  }
  
  public void setHorizontalPadding(int paramInt) {
    if (paramInt != this.state.getBadgeHorizontalPadding()) {
      this.state.setBadgeHorizontalPadding(paramInt);
      updateCenterAndBounds();
    } 
  }
  
  public void setLargeFontVerticalOffsetAdjustment(int paramInt) {
    this.state.setLargeFontVerticalOffsetAdjustment(paramInt);
    updateCenterAndBounds();
  }
  
  public void setMaxCharacterCount(int paramInt) {
    if (this.state.getMaxCharacterCount() != paramInt) {
      this.state.setMaxCharacterCount(paramInt);
      onMaxBadgeLengthUpdated();
    } 
  }
  
  public void setMaxNumber(int paramInt) {
    if (this.state.getMaxNumber() != paramInt) {
      this.state.setMaxNumber(paramInt);
      onMaxBadgeLengthUpdated();
    } 
  }
  
  public void setNumber(int paramInt) {
    paramInt = Math.max(0, paramInt);
    if (this.state.getNumber() != paramInt) {
      this.state.setNumber(paramInt);
      onNumberUpdated();
    } 
  }
  
  public void setText(String paramString) {
    if (!TextUtils.equals(this.state.getText(), paramString)) {
      this.state.setText(paramString);
      onTextUpdated();
    } 
  }
  
  public void setTextAppearance(int paramInt) {
    this.state.setTextAppearanceResId(paramInt);
    onBadgeTextAppearanceUpdated();
  }
  
  public void setVerticalOffset(int paramInt) {
    setVerticalOffsetWithoutText(paramInt);
    setVerticalOffsetWithText(paramInt);
  }
  
  public void setVerticalOffsetWithText(int paramInt) {
    this.state.setVerticalOffsetWithText(paramInt);
    updateCenterAndBounds();
  }
  
  public void setVerticalOffsetWithoutText(int paramInt) {
    this.state.setVerticalOffsetWithoutText(paramInt);
    updateCenterAndBounds();
  }
  
  public void setVerticalPadding(int paramInt) {
    if (paramInt != this.state.getBadgeVerticalPadding()) {
      this.state.setBadgeVerticalPadding(paramInt);
      updateCenterAndBounds();
    } 
  }
  
  public void setVisible(boolean paramBoolean) {
    this.state.setVisible(paramBoolean);
    onVisibilityUpdated();
  }
  
  public void updateBadgeCoordinates(View paramView) {
    updateBadgeCoordinates(paramView, (FrameLayout)null);
  }
  
  @Deprecated
  public void updateBadgeCoordinates(View paramView, ViewGroup paramViewGroup) {
    if (paramViewGroup instanceof FrameLayout) {
      updateBadgeCoordinates(paramView, (FrameLayout)paramViewGroup);
      return;
    } 
    throw new IllegalArgumentException("customBadgeParent must be a FrameLayout");
  }
  
  public void updateBadgeCoordinates(View paramView, FrameLayout paramFrameLayout) {
    this.anchorViewRef = new WeakReference<>(paramView);
    this.customBadgeParentRef = new WeakReference<>(paramFrameLayout);
    updateAnchorParentToNotClip(paramView);
    updateCenterAndBounds();
    invalidateSelf();
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface BadgeGravity {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\badge\BadgeDrawable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */