package com.angcyo.tablayout;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000B\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\005\n\002\020\b\n\002\b\020\n\002\020\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\b\026\030\0002\0020\001B\r\022\006\020\002\032\0020\003¢\006\002\020\004J\020\020\034\032\0020\0352\006\020\036\032\0020\037H\026J\032\020 \032\0020\0352\006\020!\032\0020\"2\b\020#\032\004\030\0010$H\026J\n\020%\032\004\030\0010&H\026R\034\020\005\032\004\030\0010\006X\016¢\006\016\n\000\032\004\b\007\020\b\"\004\b\t\020\nR\032\020\013\032\0020\fX\016¢\006\016\n\000\032\004\b\r\020\016\"\004\b\017\020\020R\032\020\021\032\0020\fX\016¢\006\016\n\000\032\004\b\022\020\016\"\004\b\023\020\020R\032\020\024\032\0020\fX\016¢\006\016\n\000\032\004\b\025\020\016\"\004\b\026\020\020R\032\020\027\032\0020\fX\016¢\006\016\n\000\032\004\b\030\020\016\"\004\b\031\020\020R\021\020\002\032\0020\003¢\006\b\n\000\032\004\b\032\020\033¨\006'"}, d2 = {"Lcom/angcyo/tablayout/DslTabHighlight;", "Lcom/angcyo/tablayout/DslGradientDrawable;", "tabLayout", "Lcom/angcyo/tablayout/DslTabLayout;", "(Lcom/angcyo/tablayout/DslTabLayout;)V", "highlightDrawable", "Landroid/graphics/drawable/Drawable;", "getHighlightDrawable", "()Landroid/graphics/drawable/Drawable;", "setHighlightDrawable", "(Landroid/graphics/drawable/Drawable;)V", "highlightHeight", "", "getHighlightHeight", "()I", "setHighlightHeight", "(I)V", "highlightHeightOffset", "getHighlightHeightOffset", "setHighlightHeightOffset", "highlightWidth", "getHighlightWidth", "setHighlightWidth", "highlightWidthOffset", "getHighlightWidthOffset", "setHighlightWidthOffset", "getTabLayout", "()Lcom/angcyo/tablayout/DslTabLayout;", "draw", "", "canvas", "Landroid/graphics/Canvas;", "initAttribute", "context", "Landroid/content/Context;", "attributeSet", "Landroid/util/AttributeSet;", "updateOriginDrawable", "Landroid/graphics/drawable/GradientDrawable;", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public class DslTabHighlight extends DslGradientDrawable {
  private Drawable highlightDrawable;
  
  private int highlightHeight;
  
  private int highlightHeightOffset;
  
  private int highlightWidth;
  
  private int highlightWidthOffset;
  
  private final DslTabLayout tabLayout;
  
  public DslTabHighlight(DslTabLayout paramDslTabLayout) {
    this.tabLayout = paramDslTabLayout;
    this.highlightWidth = -1;
    this.highlightHeight = -1;
  }
  
  public void draw(Canvas paramCanvas) {
    Intrinsics.checkNotNullParameter(paramCanvas, "canvas");
    View view = this.tabLayout.getCurrentItemView();
    if (view != null) {
      Drawable drawable;
      ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
      if (layoutParams instanceof DslTabLayout.LayoutParams) {
        Drawable drawable1 = ((DslTabLayout.LayoutParams)layoutParams).getHighlightDrawable();
        drawable = drawable1;
        if (drawable1 == null)
          drawable = this.highlightDrawable; 
      } else {
        drawable = this.highlightDrawable;
      } 
      if (drawable != null) {
        int i = this.highlightWidth;
        if (i != -2) {
          if (i == -1)
            i = view.getMeasuredWidth(); 
        } else {
          i = drawable.getIntrinsicWidth();
        } 
        int k = this.highlightWidthOffset;
        int j = this.highlightHeight;
        if (j != -2) {
          if (j == -1)
            j = view.getMeasuredHeight(); 
        } else {
          j = drawable.getIntrinsicHeight();
        } 
        int i1 = this.highlightHeightOffset;
        int m = view.getLeft() + (view.getRight() - view.getLeft()) / 2;
        int n = view.getTop() + (view.getBottom() - view.getTop()) / 2;
        i = (i + k) / 2;
        j = (j + i1) / 2;
        drawable.setBounds(m - i, n - j, m + i, n + j);
        drawable.draw(paramCanvas);
        paramCanvas.save();
        if (this.tabLayout.isHorizontal()) {
          paramCanvas.translate(view.getLeft(), 0.0F);
        } else {
          paramCanvas.translate(0.0F, view.getTop());
        } 
        view.draw(paramCanvas);
        paramCanvas.restore();
      } 
    } 
  }
  
  public final Drawable getHighlightDrawable() {
    return this.highlightDrawable;
  }
  
  public final int getHighlightHeight() {
    return this.highlightHeight;
  }
  
  public final int getHighlightHeightOffset() {
    return this.highlightHeightOffset;
  }
  
  public final int getHighlightWidth() {
    return this.highlightWidth;
  }
  
  public final int getHighlightWidthOffset() {
    return this.highlightWidthOffset;
  }
  
  public final DslTabLayout getTabLayout() {
    return this.tabLayout;
  }
  
  public void initAttribute(Context paramContext, AttributeSet paramAttributeSet) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.DslTabLayout);
    Intrinsics.checkNotNullExpressionValue(typedArray, "obtainStyledAttributes(...)");
    this.highlightDrawable = typedArray.getDrawable(R.styleable.DslTabLayout_tab_highlight_drawable);
    this.highlightWidth = typedArray.getLayoutDimension(R.styleable.DslTabLayout_tab_highlight_width, this.highlightWidth);
    this.highlightHeight = typedArray.getLayoutDimension(R.styleable.DslTabLayout_tab_highlight_height, this.highlightHeight);
    this.highlightWidthOffset = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_highlight_width_offset, this.highlightWidthOffset);
    this.highlightHeightOffset = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_highlight_height_offset, this.highlightHeightOffset);
    typedArray.recycle();
    if (this.highlightDrawable == null && isValidConfig())
      updateOriginDrawable(); 
  }
  
  public final void setHighlightDrawable(Drawable paramDrawable) {
    this.highlightDrawable = paramDrawable;
  }
  
  public final void setHighlightHeight(int paramInt) {
    this.highlightHeight = paramInt;
  }
  
  public final void setHighlightHeightOffset(int paramInt) {
    this.highlightHeightOffset = paramInt;
  }
  
  public final void setHighlightWidth(int paramInt) {
    this.highlightWidth = paramInt;
  }
  
  public final void setHighlightWidthOffset(int paramInt) {
    this.highlightWidthOffset = paramInt;
  }
  
  public GradientDrawable updateOriginDrawable() {
    GradientDrawable gradientDrawable = super.updateOriginDrawable();
    this.highlightDrawable = getOriginDrawable();
    return gradientDrawable;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\DslTabHighlight.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */