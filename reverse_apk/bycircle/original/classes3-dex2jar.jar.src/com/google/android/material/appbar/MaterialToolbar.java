package com.google.android.material.appbar;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.Pair;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.appcompat.R;
import androidx.appcompat.widget.Toolbar;
import androidx.core.graphics.drawable.DrawableCompat;
import com.google.android.material.R;
import com.google.android.material.drawable.DrawableUtils;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.internal.ToolbarUtils;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.MaterialShapeUtils;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;

public class MaterialToolbar extends Toolbar {
  private static final int DEF_STYLE_RES = R.style.Widget_MaterialComponents_Toolbar;
  
  private static final ImageView.ScaleType[] LOGO_SCALE_TYPE_ARRAY = new ImageView.ScaleType[] { ImageView.ScaleType.MATRIX, ImageView.ScaleType.FIT_XY, ImageView.ScaleType.FIT_START, ImageView.ScaleType.FIT_CENTER, ImageView.ScaleType.FIT_END, ImageView.ScaleType.CENTER, ImageView.ScaleType.CENTER_CROP, ImageView.ScaleType.CENTER_INSIDE };
  
  private Boolean logoAdjustViewBounds;
  
  private ImageView.ScaleType logoScaleType;
  
  private Integer navigationIconTint;
  
  private boolean subtitleCentered;
  
  private boolean titleCentered;
  
  public MaterialToolbar(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public MaterialToolbar(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.toolbarStyle);
  }
  
  public MaterialToolbar(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, i), paramAttributeSet, paramInt);
    paramContext = getContext();
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(paramContext, paramAttributeSet, R.styleable.MaterialToolbar, paramInt, i, new int[0]);
    if (typedArray.hasValue(R.styleable.MaterialToolbar_navigationIconTint))
      setNavigationIconTint(typedArray.getColor(R.styleable.MaterialToolbar_navigationIconTint, -1)); 
    this.titleCentered = typedArray.getBoolean(R.styleable.MaterialToolbar_titleCentered, false);
    this.subtitleCentered = typedArray.getBoolean(R.styleable.MaterialToolbar_subtitleCentered, false);
    paramInt = typedArray.getInt(R.styleable.MaterialToolbar_logoScaleType, -1);
    if (paramInt >= 0) {
      ImageView.ScaleType[] arrayOfScaleType = LOGO_SCALE_TYPE_ARRAY;
      if (paramInt < arrayOfScaleType.length)
        this.logoScaleType = arrayOfScaleType[paramInt]; 
    } 
    if (typedArray.hasValue(R.styleable.MaterialToolbar_logoAdjustViewBounds))
      this.logoAdjustViewBounds = Boolean.valueOf(typedArray.getBoolean(R.styleable.MaterialToolbar_logoAdjustViewBounds, false)); 
    typedArray.recycle();
    initBackground(paramContext);
  }
  
  private Pair<Integer, Integer> calculateTitleBoundLimits(TextView paramTextView1, TextView paramTextView2) {
    int j = getMeasuredWidth();
    int m = j / 2;
    int i = getPaddingLeft();
    int k = j - getPaddingRight();
    byte b = 0;
    while (b < getChildCount()) {
      View view = getChildAt(b);
      int i1 = k;
      int n = i;
      if (view.getVisibility() != 8) {
        i1 = k;
        n = i;
        if (view != paramTextView1) {
          i1 = k;
          n = i;
          if (view != paramTextView2) {
            j = i;
            if (view.getRight() < m) {
              j = i;
              if (view.getRight() > i)
                j = view.getRight(); 
            } 
            i1 = k;
            n = j;
            if (view.getLeft() > m) {
              i1 = k;
              n = j;
              if (view.getLeft() < k) {
                i1 = view.getLeft();
                n = j;
              } 
            } 
          } 
        } 
      } 
      b++;
      k = i1;
      i = n;
    } 
    return new Pair(Integer.valueOf(i), Integer.valueOf(k));
  }
  
  private void initBackground(Context paramContext) {
    ColorStateList colorStateList;
    Drawable drawable = getBackground();
    if (drawable == null) {
      colorStateList = ColorStateList.valueOf(0);
    } else {
      colorStateList = DrawableUtils.getColorStateListOrNull((Drawable)colorStateList);
    } 
    if (colorStateList != null) {
      MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable();
      materialShapeDrawable.setFillColor(colorStateList);
      materialShapeDrawable.initializeElevationOverlay(paramContext);
      materialShapeDrawable.setElevation(getElevation());
      setBackground((Drawable)materialShapeDrawable);
    } 
  }
  
  private void layoutTitleCenteredHorizontally(View paramView, Pair<Integer, Integer> paramPair) {
    int j = getMeasuredWidth();
    int i = paramView.getMeasuredWidth();
    int m = j / 2 - i / 2;
    int k = i + m;
    int n = Math.max(Math.max(((Integer)paramPair.first).intValue() - m, 0), Math.max(k - ((Integer)paramPair.second).intValue(), 0));
    j = m;
    i = k;
    if (n > 0) {
      j = m + n;
      i = k - n;
      paramView.measure(View.MeasureSpec.makeMeasureSpec(i - j, 1073741824), paramView.getMeasuredHeightAndState());
    } 
    paramView.layout(j, paramView.getTop(), i, paramView.getBottom());
  }
  
  private void maybeCenterTitleViews() {
    if (!this.titleCentered && !this.subtitleCentered)
      return; 
    TextView textView1 = ToolbarUtils.getTitleTextView(this);
    TextView textView2 = ToolbarUtils.getSubtitleTextView(this);
    if (textView1 == null && textView2 == null)
      return; 
    Pair<Integer, Integer> pair = calculateTitleBoundLimits(textView1, textView2);
    if (this.titleCentered && textView1 != null)
      layoutTitleCenteredHorizontally((View)textView1, pair); 
    if (this.subtitleCentered && textView2 != null)
      layoutTitleCenteredHorizontally((View)textView2, pair); 
  }
  
  private Drawable maybeTintNavigationIcon(Drawable paramDrawable) {
    Drawable drawable = paramDrawable;
    if (paramDrawable != null) {
      drawable = paramDrawable;
      if (this.navigationIconTint != null) {
        drawable = DrawableCompat.wrap(paramDrawable.mutate());
        drawable.setTint(this.navigationIconTint.intValue());
      } 
    } 
    return drawable;
  }
  
  private void updateLogoImageView() {
    ImageView imageView = ToolbarUtils.getLogoImageView(this);
    if (imageView != null) {
      Boolean bool = this.logoAdjustViewBounds;
      if (bool != null)
        imageView.setAdjustViewBounds(bool.booleanValue()); 
      ImageView.ScaleType scaleType = this.logoScaleType;
      if (scaleType != null)
        imageView.setScaleType(scaleType); 
    } 
  }
  
  public void clearNavigationIconTint() {
    this.navigationIconTint = null;
    Drawable drawable = getNavigationIcon();
    if (drawable != null) {
      DrawableCompat.wrap(drawable.mutate()).setTintList(null);
      setNavigationIcon(drawable);
    } 
  }
  
  public ImageView.ScaleType getLogoScaleType() {
    return this.logoScaleType;
  }
  
  public Integer getNavigationIconTint() {
    return this.navigationIconTint;
  }
  
  public boolean isLogoAdjustViewBounds() {
    boolean bool;
    Boolean bool1 = this.logoAdjustViewBounds;
    if (bool1 != null && bool1.booleanValue()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isSubtitleCentered() {
    return this.subtitleCentered;
  }
  
  public boolean isTitleCentered() {
    return this.titleCentered;
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    MaterialShapeUtils.setParentAbsoluteElevation((View)this);
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onLayout(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    maybeCenterTitleViews();
    updateLogoImageView();
  }
  
  public void setElevation(float paramFloat) {
    super.setElevation(paramFloat);
    MaterialShapeUtils.setElevation((View)this, paramFloat);
  }
  
  public void setLogoAdjustViewBounds(boolean paramBoolean) {
    Boolean bool = this.logoAdjustViewBounds;
    if (bool == null || bool.booleanValue() != paramBoolean) {
      this.logoAdjustViewBounds = Boolean.valueOf(paramBoolean);
      requestLayout();
    } 
  }
  
  public void setLogoScaleType(ImageView.ScaleType paramScaleType) {
    if (this.logoScaleType != paramScaleType) {
      this.logoScaleType = paramScaleType;
      requestLayout();
    } 
  }
  
  public void setNavigationIcon(Drawable paramDrawable) {
    super.setNavigationIcon(maybeTintNavigationIcon(paramDrawable));
  }
  
  public void setNavigationIconTint(int paramInt) {
    this.navigationIconTint = Integer.valueOf(paramInt);
    Drawable drawable = getNavigationIcon();
    if (drawable != null)
      setNavigationIcon(drawable); 
  }
  
  public void setSubtitleCentered(boolean paramBoolean) {
    if (this.subtitleCentered != paramBoolean) {
      this.subtitleCentered = paramBoolean;
      requestLayout();
    } 
  }
  
  public void setTitleCentered(boolean paramBoolean) {
    if (this.titleCentered != paramBoolean) {
      this.titleCentered = paramBoolean;
      requestLayout();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\appbar\MaterialToolbar.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */