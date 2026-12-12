package com.angcyo.tablayout;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\0000\n\002\030\002\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\005\n\002\020\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\026\030\0002\0020\001B\005¢\006\002\020\002J\032\020\r\032\0020\0162\006\020\017\032\0020\0202\b\020\021\032\004\030\0010\022H\026J\016\020\023\032\0020\0162\006\020\024\032\0020\004R\021\020\003\032\0020\004¢\006\b\n\000\032\004\b\005\020\006R\034\020\007\032\004\030\0010\bX\016¢\006\016\n\000\032\004\b\t\020\n\"\004\b\013\020\f¨\006\025"}, d2 = {"Lcom/angcyo/tablayout/DslTabBadge;", "Lcom/angcyo/tablayout/DslBadgeDrawable;", "()V", "defaultBadgeConfig", "Lcom/angcyo/tablayout/TabBadgeConfig;", "getDefaultBadgeConfig", "()Lcom/angcyo/tablayout/TabBadgeConfig;", "xmlBadgeText", "", "getXmlBadgeText", "()Ljava/lang/String;", "setXmlBadgeText", "(Ljava/lang/String;)V", "initAttribute", "", "context", "Landroid/content/Context;", "attributeSet", "Landroid/util/AttributeSet;", "updateBadgeConfig", "badgeConfig", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public class DslTabBadge extends DslBadgeDrawable {
  private final TabBadgeConfig defaultBadgeConfig = new TabBadgeConfig(null, 0, 0, 0, 0, 0, 0.0F, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, false, 0, 0, 2097151, null);
  
  private String xmlBadgeText;
  
  public final TabBadgeConfig getDefaultBadgeConfig() {
    return this.defaultBadgeConfig;
  }
  
  public final String getXmlBadgeText() {
    return this.xmlBadgeText;
  }
  
  public void initAttribute(Context paramContext, AttributeSet paramAttributeSet) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.DslTabLayout);
    Intrinsics.checkNotNullExpressionValue(typedArray, "obtainStyledAttributes(...)");
    setGradientSolidColor(typedArray.getColor(R.styleable.DslTabLayout_tab_badge_solid_color, this.defaultBadgeConfig.getBadgeSolidColor()));
    this.defaultBadgeConfig.setBadgeSolidColor(getGradientSolidColor());
    setBadgeTextColor(typedArray.getColor(R.styleable.DslTabLayout_tab_badge_text_color, this.defaultBadgeConfig.getBadgeTextColor()));
    this.defaultBadgeConfig.setBadgeTextColor(getBadgeTextColor());
    setGradientStrokeColor(typedArray.getColor(R.styleable.DslTabLayout_tab_badge_stroke_color, this.defaultBadgeConfig.getBadgeStrokeColor()));
    this.defaultBadgeConfig.setBadgeStrokeColor(getGradientStrokeColor());
    setGradientStrokeWidth(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_badge_stroke_width, this.defaultBadgeConfig.getBadgeStrokeWidth()));
    this.defaultBadgeConfig.setBadgeStrokeWidth(getGradientStrokeWidth());
    setBadgeGravity(typedArray.getInt(R.styleable.DslTabLayout_tab_badge_gravity, this.defaultBadgeConfig.getBadgeGravity()));
    this.defaultBadgeConfig.setBadgeGravity(getBadgeGravity());
    setBadgeOffsetX(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_badge_offset_x, this.defaultBadgeConfig.getBadgeOffsetX()));
    this.defaultBadgeConfig.setBadgeOffsetX(getBadgeOffsetX());
    setBadgeOffsetY(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_badge_offset_y, this.defaultBadgeConfig.getBadgeOffsetY()));
    this.defaultBadgeConfig.setBadgeOffsetY(getBadgeOffsetY());
    setBadgeCircleOffsetX(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_badge_circle_offset_x, this.defaultBadgeConfig.getBadgeOffsetX()));
    this.defaultBadgeConfig.setBadgeCircleOffsetX(getBadgeCircleOffsetX());
    setBadgeCircleOffsetY(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_badge_circle_offset_y, this.defaultBadgeConfig.getBadgeOffsetY()));
    this.defaultBadgeConfig.setBadgeCircleOffsetY(getBadgeCircleOffsetY());
    setBadgeCircleRadius(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_badge_circle_radius, this.defaultBadgeConfig.getBadgeCircleRadius()));
    this.defaultBadgeConfig.setBadgeCircleRadius(getBadgeCircleRadius());
    int i = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_badge_radius, this.defaultBadgeConfig.getBadgeRadius());
    cornerRadius(i);
    this.defaultBadgeConfig.setBadgeRadius(i);
    setBadgePaddingLeft(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_badge_padding_left, this.defaultBadgeConfig.getBadgePaddingLeft()));
    this.defaultBadgeConfig.setBadgePaddingLeft(getBadgePaddingLeft());
    setBadgePaddingRight(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_badge_padding_right, this.defaultBadgeConfig.getBadgePaddingRight()));
    this.defaultBadgeConfig.setBadgePaddingRight(getBadgePaddingRight());
    setBadgePaddingTop(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_badge_padding_top, this.defaultBadgeConfig.getBadgePaddingTop()));
    this.defaultBadgeConfig.setBadgePaddingTop(getBadgePaddingTop());
    setBadgePaddingBottom(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_badge_padding_bottom, this.defaultBadgeConfig.getBadgePaddingBottom()));
    this.defaultBadgeConfig.setBadgePaddingBottom(getBadgePaddingBottom());
    this.xmlBadgeText = typedArray.getString(R.styleable.DslTabLayout_tab_badge_text);
    setBadgeTextSize(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_badge_text_size, (int)this.defaultBadgeConfig.getBadgeTextSize()));
    this.defaultBadgeConfig.setBadgeTextSize(getBadgeTextSize());
    this.defaultBadgeConfig.setBadgeAnchorChildIndex(typedArray.getInteger(R.styleable.DslTabLayout_tab_badge_anchor_child_index, this.defaultBadgeConfig.getBadgeAnchorChildIndex()));
    this.defaultBadgeConfig.setBadgeIgnoreChildPadding(typedArray.getBoolean(R.styleable.DslTabLayout_tab_badge_ignore_child_padding, this.defaultBadgeConfig.getBadgeIgnoreChildPadding()));
    this.defaultBadgeConfig.setBadgeMinWidth(typedArray.getLayoutDimension(R.styleable.DslTabLayout_tab_badge_min_width, this.defaultBadgeConfig.getBadgeMinWidth()));
    this.defaultBadgeConfig.setBadgeMinHeight(typedArray.getLayoutDimension(R.styleable.DslTabLayout_tab_badge_min_height, this.defaultBadgeConfig.getBadgeMinHeight()));
    typedArray.recycle();
    super.initAttribute(paramContext, paramAttributeSet);
  }
  
  public final void setXmlBadgeText(String paramString) {
    this.xmlBadgeText = paramString;
  }
  
  public final void updateBadgeConfig(TabBadgeConfig paramTabBadgeConfig) {
    Intrinsics.checkNotNullParameter(paramTabBadgeConfig, "badgeConfig");
    setGradientSolidColor(paramTabBadgeConfig.getBadgeSolidColor());
    setGradientStrokeColor(paramTabBadgeConfig.getBadgeStrokeColor());
    setGradientStrokeWidth(paramTabBadgeConfig.getBadgeStrokeWidth());
    setBadgeTextColor(paramTabBadgeConfig.getBadgeTextColor());
    setBadgeGravity(paramTabBadgeConfig.getBadgeGravity());
    setBadgeOffsetX(paramTabBadgeConfig.getBadgeOffsetX());
    setBadgeOffsetY(paramTabBadgeConfig.getBadgeOffsetY());
    setBadgeCircleOffsetX(paramTabBadgeConfig.getBadgeCircleOffsetX());
    setBadgeCircleOffsetY(paramTabBadgeConfig.getBadgeCircleOffsetY());
    setBadgeCircleRadius(paramTabBadgeConfig.getBadgeCircleRadius());
    setBadgePaddingLeft(paramTabBadgeConfig.getBadgePaddingLeft());
    setBadgePaddingRight(paramTabBadgeConfig.getBadgePaddingRight());
    setBadgePaddingTop(paramTabBadgeConfig.getBadgePaddingTop());
    setBadgePaddingBottom(paramTabBadgeConfig.getBadgePaddingBottom());
    setBadgeTextSize(paramTabBadgeConfig.getBadgeTextSize());
    cornerRadius(paramTabBadgeConfig.getBadgeRadius());
    setBadgeMinHeight(paramTabBadgeConfig.getBadgeMinHeight());
    setBadgeMinWidth(paramTabBadgeConfig.getBadgeMinWidth());
    setBadgeText(paramTabBadgeConfig.getBadgeText());
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\DslTabBadge.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */