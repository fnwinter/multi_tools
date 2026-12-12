package com.angcyo.tablayout;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\003\n\002\020\b\n\002\b\027\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\013\n\002\b\005\n\002\030\002\n\000\n\002\030\002\n\000\b\026\030\0002\0020\001B\005¢\006\002\020\002J\020\020\037\032\0020 2\006\020!\032\0020\"H\026J\030\020#\032\0020$2\006\020%\032\0020\b2\006\020&\032\0020\bH\026J\030\020'\032\0020$2\006\020%\032\0020\b2\006\020&\032\0020\bH\026J\032\020(\032\0020 2\006\020)\032\0020*2\b\020+\032\004\030\0010,H\026R\023\020\003\032\004\030\0010\0048F¢\006\006\032\004\b\005\020\006R\032\020\007\032\0020\bX\016¢\006\016\n\000\032\004\b\t\020\n\"\004\b\013\020\fR\032\020\r\032\0020\bX\016¢\006\016\n\000\032\004\b\016\020\n\"\004\b\017\020\fR\032\020\020\032\0020\bX\016¢\006\016\n\000\032\004\b\021\020\n\"\004\b\022\020\fR\032\020\023\032\0020\bX\016¢\006\016\n\000\032\004\b\024\020\n\"\004\b\025\020\fR\032\020\026\032\0020\bX\016¢\006\016\n\000\032\004\b\027\020\n\"\004\b\030\020\fR\032\020\031\032\0020\bX\016¢\006\016\n\000\032\004\b\032\020\n\"\004\b\033\020\fR\032\020\034\032\0020\bX\016¢\006\016\n\000\032\004\b\035\020\n\"\004\b\036\020\f¨\006-"}, d2 = {"Lcom/angcyo/tablayout/DslTabDivider;", "Lcom/angcyo/tablayout/DslGradientDrawable;", "()V", "_tabLayout", "Lcom/angcyo/tablayout/DslTabLayout;", "get_tabLayout", "()Lcom/angcyo/tablayout/DslTabLayout;", "dividerHeight", "", "getDividerHeight", "()I", "setDividerHeight", "(I)V", "dividerMarginBottom", "getDividerMarginBottom", "setDividerMarginBottom", "dividerMarginLeft", "getDividerMarginLeft", "setDividerMarginLeft", "dividerMarginRight", "getDividerMarginRight", "setDividerMarginRight", "dividerMarginTop", "getDividerMarginTop", "setDividerMarginTop", "dividerShowMode", "getDividerShowMode", "setDividerShowMode", "dividerWidth", "getDividerWidth", "setDividerWidth", "draw", "", "canvas", "Landroid/graphics/Canvas;", "haveAfterDivider", "", "childIndex", "childCount", "haveBeforeDivider", "initAttribute", "context", "Landroid/content/Context;", "attributeSet", "Landroid/util/AttributeSet;", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public class DslTabDivider extends DslGradientDrawable {
  private int dividerHeight = LibExKt.getDpi() * 2;
  
  private int dividerMarginBottom;
  
  private int dividerMarginLeft;
  
  private int dividerMarginRight;
  
  private int dividerMarginTop;
  
  private int dividerShowMode = 2;
  
  private int dividerWidth = LibExKt.getDpi() * 2;
  
  public void draw(Canvas paramCanvas) {
    Intrinsics.checkNotNullParameter(paramCanvas, "canvas");
    super.draw(paramCanvas);
    Drawable drawable = getOriginDrawable();
    if (drawable != null) {
      drawable.setBounds(getBounds());
      drawable.draw(paramCanvas);
    } 
  }
  
  public final int getDividerHeight() {
    return this.dividerHeight;
  }
  
  public final int getDividerMarginBottom() {
    return this.dividerMarginBottom;
  }
  
  public final int getDividerMarginLeft() {
    return this.dividerMarginLeft;
  }
  
  public final int getDividerMarginRight() {
    return this.dividerMarginRight;
  }
  
  public final int getDividerMarginTop() {
    return this.dividerMarginTop;
  }
  
  public final int getDividerShowMode() {
    return this.dividerShowMode;
  }
  
  public final int getDividerWidth() {
    return this.dividerWidth;
  }
  
  public final DslTabLayout get_tabLayout() {
    DslTabLayout dslTabLayout;
    if (getCallback() instanceof DslTabLayout) {
      Drawable.Callback callback = getCallback();
      Intrinsics.checkNotNull(callback, "null cannot be cast to non-null type com.angcyo.tablayout.DslTabLayout");
      dslTabLayout = (DslTabLayout)callback;
    } else {
      dslTabLayout = null;
    } 
    return dslTabLayout;
  }
  
  public boolean haveAfterDivider(int paramInt1, int paramInt2) {
    DslTabLayout dslTabLayout = get_tabLayout();
    boolean bool2 = false;
    boolean bool1 = false;
    if (dslTabLayout != null && dslTabLayout.isHorizontal() && dslTabLayout.isLayoutRtl() && paramInt1 == paramInt2 - 1) {
      if ((this.dividerShowMode & 0x1) != 0)
        bool1 = true; 
      return bool1;
    } 
    bool1 = bool2;
    if (paramInt1 == paramInt2 - 1) {
      bool1 = bool2;
      if ((this.dividerShowMode & 0x4) != 0)
        bool1 = true; 
    } 
    return bool1;
  }
  
  public boolean haveBeforeDivider(int paramInt1, int paramInt2) {
    DslTabLayout dslTabLayout = get_tabLayout();
    boolean bool2 = false;
    boolean bool1 = false;
    boolean bool3 = false;
    boolean bool4 = false;
    if (dslTabLayout != null && dslTabLayout.isHorizontal() && dslTabLayout.isLayoutRtl()) {
      if (paramInt1 == 0) {
        bool1 = bool4;
        if ((this.dividerShowMode & 0x4) != 0)
          bool1 = true; 
        return bool1;
      } 
      bool1 = bool2;
      if ((this.dividerShowMode & 0x2) != 0)
        bool1 = true; 
      return bool1;
    } 
    if (paramInt1 == 0) {
      if ((this.dividerShowMode & 0x1) != 0)
        bool1 = true; 
      return bool1;
    } 
    bool1 = bool3;
    if ((this.dividerShowMode & 0x2) != 0)
      bool1 = true; 
    return bool1;
  }
  
  public void initAttribute(Context paramContext, AttributeSet paramAttributeSet) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    super.initAttribute(paramContext, paramAttributeSet);
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.DslTabLayout);
    Intrinsics.checkNotNullExpressionValue(typedArray, "obtainStyledAttributes(...)");
    this.dividerWidth = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_divider_width, this.dividerWidth);
    this.dividerHeight = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_divider_height, this.dividerHeight);
    this.dividerMarginLeft = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_divider_margin_left, this.dividerMarginLeft);
    this.dividerMarginRight = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_divider_margin_right, this.dividerMarginRight);
    this.dividerMarginTop = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_divider_margin_top, this.dividerMarginTop);
    this.dividerMarginBottom = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_divider_margin_bottom, this.dividerMarginBottom);
    if (typedArray.hasValue(R.styleable.DslTabLayout_tab_divider_solid_color)) {
      setGradientSolidColor(typedArray.getColor(R.styleable.DslTabLayout_tab_divider_solid_color, getGradientSolidColor()));
    } else if (typedArray.hasValue(R.styleable.DslTabLayout_tab_border_stroke_color)) {
      setGradientSolidColor(typedArray.getColor(R.styleable.DslTabLayout_tab_border_stroke_color, getGradientSolidColor()));
    } else {
      setGradientSolidColor(typedArray.getColor(R.styleable.DslTabLayout_tab_deselect_color, getGradientSolidColor()));
    } 
    setGradientStrokeColor(typedArray.getColor(R.styleable.DslTabLayout_tab_divider_stroke_color, getGradientStrokeColor()));
    setGradientStrokeWidth(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_divider_stroke_width, 0));
    cornerRadius(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_divider_radius_size, LibExKt.getDpi() * 2));
    setOriginDrawable(typedArray.getDrawable(R.styleable.DslTabLayout_tab_divider_drawable));
    this.dividerShowMode = typedArray.getInt(R.styleable.DslTabLayout_tab_divider_show_mode, this.dividerShowMode);
    typedArray.recycle();
    if (getOriginDrawable() == null)
      updateOriginDrawable(); 
  }
  
  public final void setDividerHeight(int paramInt) {
    this.dividerHeight = paramInt;
  }
  
  public final void setDividerMarginBottom(int paramInt) {
    this.dividerMarginBottom = paramInt;
  }
  
  public final void setDividerMarginLeft(int paramInt) {
    this.dividerMarginLeft = paramInt;
  }
  
  public final void setDividerMarginRight(int paramInt) {
    this.dividerMarginRight = paramInt;
  }
  
  public final void setDividerMarginTop(int paramInt) {
    this.dividerMarginTop = paramInt;
  }
  
  public final void setDividerShowMode(int paramInt) {
    this.dividerShowMode = paramInt;
  }
  
  public final void setDividerWidth(int paramInt) {
    this.dividerWidth = paramInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\DslTabDivider.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */