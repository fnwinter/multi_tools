package com.angcyo.tablayout;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;

@Metadata(d1 = {"\000N\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020\013\n\002\b\005\n\002\020\b\n\002\b&\n\002\020\016\n\002\b\016\n\002\020\007\n\002\b\006\n\002\030\002\n\002\b\f\n\002\020\002\n\000\n\002\030\002\n\002\b\004\n\002\030\002\n\000\n\002\030\002\n\000\b\026\030\0002\0020\001B\005¢\006\002\020\002J\020\020S\032\0020T2\006\020U\032\0020VH\026J\b\020W\032\0020\nH\026J\b\020X\032\0020\nH\026J\032\020Y\032\0020T2\006\020Z\032\0020[2\b\020\\\032\004\030\0010]H\026R\032\020\003\032\0020\004X\016¢\006\016\n\000\032\004\b\005\020\006\"\004\b\007\020\bR\032\020\t\032\0020\nX\016¢\006\016\n\000\032\004\b\013\020\f\"\004\b\r\020\016R\032\020\017\032\0020\nX\016¢\006\016\n\000\032\004\b\020\020\f\"\004\b\021\020\016R\032\020\022\032\0020\nX\016¢\006\016\n\000\032\004\b\023\020\f\"\004\b\024\020\016R\032\020\025\032\0020\nX\016¢\006\016\n\000\032\004\b\026\020\f\"\004\b\027\020\016R\032\020\030\032\0020\nX\016¢\006\016\n\000\032\004\b\031\020\f\"\004\b\032\020\016R\032\020\033\032\0020\nX\016¢\006\016\n\000\032\004\b\034\020\f\"\004\b\035\020\016R\032\020\036\032\0020\nX\016¢\006\016\n\000\032\004\b\037\020\f\"\004\b \020\016R\032\020!\032\0020\nX\016¢\006\016\n\000\032\004\b\"\020\f\"\004\b#\020\016R\032\020$\032\0020\nX\016¢\006\016\n\000\032\004\b%\020\f\"\004\b&\020\016R\032\020'\032\0020\nX\016¢\006\016\n\000\032\004\b(\020\f\"\004\b)\020\016R\032\020*\032\0020\nX\016¢\006\016\n\000\032\004\b+\020\f\"\004\b,\020\016R\032\020-\032\0020\nX\016¢\006\016\n\000\032\004\b.\020\f\"\004\b/\020\016R\034\0200\032\004\030\00101X\016¢\006\016\n\000\032\004\b2\0203\"\004\b4\0205R\032\0206\032\0020\nX\016¢\006\016\n\000\032\004\b7\020\f\"\004\b8\020\016R\032\0209\032\0020\nX\016¢\006\016\n\000\032\004\b:\020\f\"\004\b;\020\016R\032\020<\032\0020\nX\016¢\006\016\n\000\032\004\b=\020\f\"\004\b>\020\016R$\020A\032\0020@2\006\020?\032\0020@@FX\016¢\006\016\n\000\032\004\bB\020C\"\004\bD\020ER\021\020F\032\0020G¢\006\b\n\000\032\004\bH\020IR\021\020J\032\0020\0048F¢\006\006\032\004\bJ\020\006R\021\020K\032\0020\n8F¢\006\006\032\004\bL\020\fR\021\020M\032\0020\n8F¢\006\006\032\004\bN\020\fR\021\020O\032\0020@8F¢\006\006\032\004\bP\020CR\021\020Q\032\0020@8F¢\006\006\032\004\bR\020C¨\006^"}, d2 = {"Lcom/angcyo/tablayout/DslBadgeDrawable;", "Lcom/angcyo/tablayout/DslGradientDrawable;", "()V", "badgeAutoCircle", "", "getBadgeAutoCircle", "()Z", "setBadgeAutoCircle", "(Z)V", "badgeCircleOffsetX", "", "getBadgeCircleOffsetX", "()I", "setBadgeCircleOffsetX", "(I)V", "badgeCircleOffsetY", "getBadgeCircleOffsetY", "setBadgeCircleOffsetY", "badgeCircleRadius", "getBadgeCircleRadius", "setBadgeCircleRadius", "badgeGravity", "getBadgeGravity", "setBadgeGravity", "badgeMinHeight", "getBadgeMinHeight", "setBadgeMinHeight", "badgeMinWidth", "getBadgeMinWidth", "setBadgeMinWidth", "badgeOffsetX", "getBadgeOffsetX", "setBadgeOffsetX", "badgeOffsetY", "getBadgeOffsetY", "setBadgeOffsetY", "badgePaddingBottom", "getBadgePaddingBottom", "setBadgePaddingBottom", "badgePaddingLeft", "getBadgePaddingLeft", "setBadgePaddingLeft", "badgePaddingRight", "getBadgePaddingRight", "setBadgePaddingRight", "badgePaddingTop", "getBadgePaddingTop", "setBadgePaddingTop", "badgeText", "", "getBadgeText", "()Ljava/lang/String;", "setBadgeText", "(Ljava/lang/String;)V", "badgeTextColor", "getBadgeTextColor", "setBadgeTextColor", "badgeTextOffsetX", "getBadgeTextOffsetX", "setBadgeTextOffsetX", "badgeTextOffsetY", "getBadgeTextOffsetY", "setBadgeTextOffsetY", "value", "", "badgeTextSize", "getBadgeTextSize", "()F", "setBadgeTextSize", "(F)V", "dslGravity", "Lcom/angcyo/tablayout/DslGravity;", "getDslGravity", "()Lcom/angcyo/tablayout/DslGravity;", "isCircle", "maxHeight", "getMaxHeight", "maxWidth", "getMaxWidth", "textHeight", "getTextHeight", "textWidth", "getTextWidth", "draw", "", "canvas", "Landroid/graphics/Canvas;", "getIntrinsicHeight", "getIntrinsicWidth", "initAttribute", "context", "Landroid/content/Context;", "attributeSet", "Landroid/util/AttributeSet;", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public class DslBadgeDrawable extends DslGradientDrawable {
  private boolean badgeAutoCircle = true;
  
  private int badgeCircleOffsetX;
  
  private int badgeCircleOffsetY;
  
  private int badgeCircleRadius = LibExKt.getDpi() * 4;
  
  private int badgeGravity = 17;
  
  private int badgeMinHeight = -2;
  
  private int badgeMinWidth = -2;
  
  private int badgeOffsetX;
  
  private int badgeOffsetY;
  
  private int badgePaddingBottom;
  
  private int badgePaddingLeft;
  
  private int badgePaddingRight;
  
  private int badgePaddingTop;
  
  private String badgeText;
  
  private int badgeTextColor = -1;
  
  private int badgeTextOffsetX;
  
  private int badgeTextOffsetY;
  
  private float badgeTextSize = 12 * LibExKt.getDp();
  
  private final DslGravity dslGravity = new DslGravity();
  
  public void draw(Canvas paramCanvas) {
    float f1;
    float f2;
    int i;
    Intrinsics.checkNotNullParameter(paramCanvas, "canvas");
    if (this.badgeText == null)
      return; 
    DslGravity dslGravity = this.dslGravity;
    if (isViewRtl()) {
      i = this.badgeGravity;
      if (i != 3) {
        if (i == 5)
          i = 3; 
      } else {
        i = 5;
      } 
    } else {
      i = this.badgeGravity;
    } 
    dslGravity.setGravity(i);
    Rect rect = getBounds();
    Intrinsics.checkNotNullExpressionValue(rect, "getBounds(...)");
    dslGravity.setGravityBounds(rect);
    if (isCircle()) {
      dslGravity.setGravityOffsetX(this.badgeCircleOffsetX);
      dslGravity.setGravityOffsetY(this.badgeCircleOffsetY);
    } else {
      dslGravity.setGravityOffsetX(this.badgeOffsetX);
      dslGravity.setGravityOffsetY(this.badgeOffsetY);
    } 
    float f3 = LibExKt.textWidth((Paint)getTextPaint(), this.badgeText);
    float f4 = LibExKt.textHeight((Paint)getTextPaint());
    if (isCircle()) {
      f2 = this.badgeCircleRadius;
    } else {
      f1 = this.badgePaddingTop + f4 + this.badgePaddingBottom;
      i = this.badgeMinHeight;
      f2 = f1;
      if (i > 0)
        f2 = Math.max(f1, i); 
    } 
    if (isCircle()) {
      f1 = this.badgeCircleRadius;
    } else {
      float f = this.badgePaddingLeft + f3 + this.badgePaddingRight;
      i = this.badgeMinWidth;
      if (i == -1) {
        f1 = Math.max(f, f2);
      } else {
        f1 = f;
        if (i > 0)
          f1 = Math.max(f, i); 
      } 
    } 
    dslGravity.applyGravity(f1, f2, new DslBadgeDrawable$draw$1$1(dslGravity, paramCanvas, f3, f4, f1, f2));
  }
  
  public final boolean getBadgeAutoCircle() {
    return this.badgeAutoCircle;
  }
  
  public final int getBadgeCircleOffsetX() {
    return this.badgeCircleOffsetX;
  }
  
  public final int getBadgeCircleOffsetY() {
    return this.badgeCircleOffsetY;
  }
  
  public final int getBadgeCircleRadius() {
    return this.badgeCircleRadius;
  }
  
  public final int getBadgeGravity() {
    return this.badgeGravity;
  }
  
  public final int getBadgeMinHeight() {
    return this.badgeMinHeight;
  }
  
  public final int getBadgeMinWidth() {
    return this.badgeMinWidth;
  }
  
  public final int getBadgeOffsetX() {
    return this.badgeOffsetX;
  }
  
  public final int getBadgeOffsetY() {
    return this.badgeOffsetY;
  }
  
  public final int getBadgePaddingBottom() {
    return this.badgePaddingBottom;
  }
  
  public final int getBadgePaddingLeft() {
    return this.badgePaddingLeft;
  }
  
  public final int getBadgePaddingRight() {
    return this.badgePaddingRight;
  }
  
  public final int getBadgePaddingTop() {
    return this.badgePaddingTop;
  }
  
  public final String getBadgeText() {
    return this.badgeText;
  }
  
  public final int getBadgeTextColor() {
    return this.badgeTextColor;
  }
  
  public final int getBadgeTextOffsetX() {
    return this.badgeTextOffsetX;
  }
  
  public final int getBadgeTextOffsetY() {
    return this.badgeTextOffsetY;
  }
  
  public final float getBadgeTextSize() {
    return this.badgeTextSize;
  }
  
  public final DslGravity getDslGravity() {
    return this.dslGravity;
  }
  
  public int getIntrinsicHeight() {
    int i;
    if (isCircle()) {
      i = this.badgeCircleRadius * 2;
    } else {
      if (this.badgeAutoCircle) {
        String str = this.badgeText;
        if (str != null && str.length() == 1) {
          int j = Math.max(getMaxWidth(), getMaxHeight());
          return Math.max(this.badgeMinHeight, j);
        } 
      } 
      i = getMaxHeight();
    } 
    return Math.max(this.badgeMinHeight, i);
  }
  
  public int getIntrinsicWidth() {
    int i;
    if (isCircle()) {
      i = this.badgeCircleRadius * 2;
    } else {
      if (this.badgeAutoCircle) {
        String str = this.badgeText;
        if (str != null && str.length() == 1) {
          int j = Math.max(getMaxWidth(), getMaxHeight());
          return Math.max(this.badgeMinWidth, j);
        } 
      } 
      i = getMaxWidth();
    } 
    return Math.max(this.badgeMinWidth, i);
  }
  
  public final int getMaxHeight() {
    boolean bool;
    int i = (int)getTextHeight();
    Drawable drawable = getOriginDrawable();
    if (drawable != null) {
      bool = drawable.getMinimumHeight();
    } else {
      bool = false;
    } 
    return Math.max(i, bool) + this.badgePaddingTop + this.badgePaddingBottom;
  }
  
  public final int getMaxWidth() {
    boolean bool;
    int i = (int)getTextWidth();
    Drawable drawable = getOriginDrawable();
    if (drawable != null) {
      bool = drawable.getMinimumWidth();
    } else {
      bool = false;
    } 
    return Math.max(i, bool) + this.badgePaddingLeft + this.badgePaddingRight;
  }
  
  public final float getTextHeight() {
    return LibExKt.textHeight((Paint)getTextPaint());
  }
  
  public final float getTextWidth() {
    return LibExKt.textWidth((Paint)getTextPaint(), this.badgeText);
  }
  
  public void initAttribute(Context paramContext, AttributeSet paramAttributeSet) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    super.initAttribute(paramContext, paramAttributeSet);
    updateOriginDrawable();
  }
  
  public final boolean isCircle() {
    return TextUtils.isEmpty(this.badgeText);
  }
  
  public final void setBadgeAutoCircle(boolean paramBoolean) {
    this.badgeAutoCircle = paramBoolean;
  }
  
  public final void setBadgeCircleOffsetX(int paramInt) {
    this.badgeCircleOffsetX = paramInt;
  }
  
  public final void setBadgeCircleOffsetY(int paramInt) {
    this.badgeCircleOffsetY = paramInt;
  }
  
  public final void setBadgeCircleRadius(int paramInt) {
    this.badgeCircleRadius = paramInt;
  }
  
  public final void setBadgeGravity(int paramInt) {
    this.badgeGravity = paramInt;
  }
  
  public final void setBadgeMinHeight(int paramInt) {
    this.badgeMinHeight = paramInt;
  }
  
  public final void setBadgeMinWidth(int paramInt) {
    this.badgeMinWidth = paramInt;
  }
  
  public final void setBadgeOffsetX(int paramInt) {
    this.badgeOffsetX = paramInt;
  }
  
  public final void setBadgeOffsetY(int paramInt) {
    this.badgeOffsetY = paramInt;
  }
  
  public final void setBadgePaddingBottom(int paramInt) {
    this.badgePaddingBottom = paramInt;
  }
  
  public final void setBadgePaddingLeft(int paramInt) {
    this.badgePaddingLeft = paramInt;
  }
  
  public final void setBadgePaddingRight(int paramInt) {
    this.badgePaddingRight = paramInt;
  }
  
  public final void setBadgePaddingTop(int paramInt) {
    this.badgePaddingTop = paramInt;
  }
  
  public final void setBadgeText(String paramString) {
    this.badgeText = paramString;
  }
  
  public final void setBadgeTextColor(int paramInt) {
    this.badgeTextColor = paramInt;
  }
  
  public final void setBadgeTextOffsetX(int paramInt) {
    this.badgeTextOffsetX = paramInt;
  }
  
  public final void setBadgeTextOffsetY(int paramInt) {
    this.badgeTextOffsetY = paramInt;
  }
  
  public final void setBadgeTextSize(float paramFloat) {
    this.badgeTextSize = paramFloat;
    getTextPaint().setTextSize(this.badgeTextSize);
  }
  
  @Metadata(d1 = {"\000\020\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\020\000\032\0020\0012\006\020\002\032\0020\0032\006\020\004\032\0020\003H\n¢\006\002\b\005"}, d2 = {"<anonymous>", "", "centerX", "", "centerY", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslBadgeDrawable$draw$1$1 extends Lambda implements Function2<Integer, Integer, Unit> {
    final Canvas $canvas;
    
    final float $drawHeight;
    
    final float $drawWidth;
    
    final float $textHeight;
    
    final float $textWidth;
    
    final DslGravity $this_with;
    
    final DslBadgeDrawable this$0;
    
    DslBadgeDrawable$draw$1$1(DslGravity param1DslGravity, Canvas param1Canvas, float param1Float1, float param1Float2, float param1Float3, float param1Float4) {
      super(2);
    }
    
    public final void invoke(int param1Int1, int param1Int2) {
      // Byte code:
      //   0: aload_0
      //   1: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   4: invokevirtual isCircle : ()Z
      //   7: ifeq -> 267
      //   10: aload_0
      //   11: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   14: invokevirtual getTextPaint : ()Landroid/text/TextPaint;
      //   17: aload_0
      //   18: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   21: invokevirtual getGradientSolidColor : ()I
      //   24: invokevirtual setColor : (I)V
      //   27: aload_0
      //   28: getfield $this_with : Lcom/angcyo/tablayout/DslGravity;
      //   31: invokevirtual getGravity : ()I
      //   34: invokestatic isCenter : (I)Z
      //   37: ifeq -> 50
      //   40: iload_1
      //   41: i2f
      //   42: fstore #4
      //   44: iload_2
      //   45: i2f
      //   46: fstore_3
      //   47: goto -> 75
      //   50: iload_1
      //   51: i2f
      //   52: aload_0
      //   53: getfield $this_with : Lcom/angcyo/tablayout/DslGravity;
      //   56: invokevirtual get_gravityOffsetX : ()I
      //   59: i2f
      //   60: fadd
      //   61: fstore #4
      //   63: iload_2
      //   64: i2f
      //   65: aload_0
      //   66: getfield $this_with : Lcom/angcyo/tablayout/DslGravity;
      //   69: invokevirtual get_gravityOffsetY : ()I
      //   72: i2f
      //   73: fadd
      //   74: fstore_3
      //   75: aload_0
      //   76: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   79: invokevirtual getTextPaint : ()Landroid/text/TextPaint;
      //   82: aload_0
      //   83: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   86: invokevirtual getGradientSolidColor : ()I
      //   89: invokevirtual setColor : (I)V
      //   92: aload_0
      //   93: getfield $canvas : Landroid/graphics/Canvas;
      //   96: fload #4
      //   98: fload_3
      //   99: aload_0
      //   100: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   103: invokevirtual getBadgeCircleRadius : ()I
      //   106: i2f
      //   107: aload_0
      //   108: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   111: invokevirtual getTextPaint : ()Landroid/text/TextPaint;
      //   114: checkcast android/graphics/Paint
      //   117: invokevirtual drawCircle : (FFFLandroid/graphics/Paint;)V
      //   120: aload_0
      //   121: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   124: invokevirtual getGradientStrokeWidth : ()I
      //   127: ifle -> 587
      //   130: aload_0
      //   131: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   134: invokevirtual getGradientStrokeColor : ()I
      //   137: ifeq -> 587
      //   140: aload_0
      //   141: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   144: invokevirtual getTextPaint : ()Landroid/text/TextPaint;
      //   147: invokevirtual getStrokeWidth : ()F
      //   150: fstore #5
      //   152: aload_0
      //   153: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   156: invokevirtual getTextPaint : ()Landroid/text/TextPaint;
      //   159: invokevirtual getStyle : ()Landroid/graphics/Paint$Style;
      //   162: astore #9
      //   164: aload_0
      //   165: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   168: invokevirtual getTextPaint : ()Landroid/text/TextPaint;
      //   171: aload_0
      //   172: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   175: invokevirtual getGradientStrokeColor : ()I
      //   178: invokevirtual setColor : (I)V
      //   181: aload_0
      //   182: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   185: invokevirtual getTextPaint : ()Landroid/text/TextPaint;
      //   188: aload_0
      //   189: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   192: invokevirtual getGradientStrokeWidth : ()I
      //   195: i2f
      //   196: invokevirtual setStrokeWidth : (F)V
      //   199: aload_0
      //   200: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   203: invokevirtual getTextPaint : ()Landroid/text/TextPaint;
      //   206: getstatic android/graphics/Paint$Style.STROKE : Landroid/graphics/Paint$Style;
      //   209: invokevirtual setStyle : (Landroid/graphics/Paint$Style;)V
      //   212: aload_0
      //   213: getfield $canvas : Landroid/graphics/Canvas;
      //   216: fload #4
      //   218: fload_3
      //   219: aload_0
      //   220: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   223: invokevirtual getBadgeCircleRadius : ()I
      //   226: i2f
      //   227: aload_0
      //   228: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   231: invokevirtual getTextPaint : ()Landroid/text/TextPaint;
      //   234: checkcast android/graphics/Paint
      //   237: invokevirtual drawCircle : (FFFLandroid/graphics/Paint;)V
      //   240: aload_0
      //   241: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   244: invokevirtual getTextPaint : ()Landroid/text/TextPaint;
      //   247: fload #5
      //   249: invokevirtual setStrokeWidth : (F)V
      //   252: aload_0
      //   253: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   256: invokevirtual getTextPaint : ()Landroid/text/TextPaint;
      //   259: aload #9
      //   261: invokevirtual setStyle : (Landroid/graphics/Paint$Style;)V
      //   264: goto -> 587
      //   267: aload_0
      //   268: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   271: invokevirtual getTextPaint : ()Landroid/text/TextPaint;
      //   274: aload_0
      //   275: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   278: invokevirtual getBadgeTextColor : ()I
      //   281: invokevirtual setColor : (I)V
      //   284: iload_1
      //   285: i2f
      //   286: fstore_3
      //   287: aload_0
      //   288: getfield $textWidth : F
      //   291: fstore #4
      //   293: iconst_2
      //   294: i2f
      //   295: fstore #7
      //   297: fload #4
      //   299: fload #7
      //   301: fdiv
      //   302: fstore #4
      //   304: iload_2
      //   305: i2f
      //   306: fstore #6
      //   308: aload_0
      //   309: getfield $textHeight : F
      //   312: fload #7
      //   314: fdiv
      //   315: fstore #5
      //   317: aload_0
      //   318: getfield $this_with : Lcom/angcyo/tablayout/DslGravity;
      //   321: invokevirtual get_gravityLeft : ()I
      //   324: istore_2
      //   325: aload_0
      //   326: getfield $this_with : Lcom/angcyo/tablayout/DslGravity;
      //   329: invokevirtual get_gravityTop : ()I
      //   332: istore_1
      //   333: aload_0
      //   334: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   337: invokevirtual getBadgeAutoCircle : ()Z
      //   340: ifeq -> 437
      //   343: aload_0
      //   344: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   347: invokevirtual getBadgeText : ()Ljava/lang/String;
      //   350: astore #9
      //   352: aload #9
      //   354: ifnull -> 437
      //   357: aload #9
      //   359: invokevirtual length : ()I
      //   362: iconst_1
      //   363: if_icmpne -> 437
      //   366: aload_0
      //   367: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   370: invokevirtual getGradientSolidColor : ()I
      //   373: ifeq -> 495
      //   376: aload_0
      //   377: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   380: invokevirtual getTextPaint : ()Landroid/text/TextPaint;
      //   383: aload_0
      //   384: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   387: invokevirtual getGradientSolidColor : ()I
      //   390: invokevirtual setColor : (I)V
      //   393: aload_0
      //   394: getfield $canvas : Landroid/graphics/Canvas;
      //   397: fload_3
      //   398: fload #6
      //   400: aload_0
      //   401: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   404: invokevirtual getMaxWidth : ()I
      //   407: aload_0
      //   408: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   411: invokevirtual getMaxHeight : ()I
      //   414: invokestatic max : (II)I
      //   417: i2f
      //   418: fload #7
      //   420: fdiv
      //   421: aload_0
      //   422: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   425: invokevirtual getTextPaint : ()Landroid/text/TextPaint;
      //   428: checkcast android/graphics/Paint
      //   431: invokevirtual drawCircle : (FFFLandroid/graphics/Paint;)V
      //   434: goto -> 495
      //   437: aload_0
      //   438: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   441: invokevirtual getOriginDrawable : ()Landroid/graphics/drawable/Drawable;
      //   444: astore #9
      //   446: aload #9
      //   448: ifnull -> 495
      //   451: aload_0
      //   452: getfield $drawWidth : F
      //   455: fstore #7
      //   457: aload_0
      //   458: getfield $drawHeight : F
      //   461: fstore #8
      //   463: aload_0
      //   464: getfield $canvas : Landroid/graphics/Canvas;
      //   467: astore #10
      //   469: aload #9
      //   471: iload_2
      //   472: iload_1
      //   473: iload_2
      //   474: i2f
      //   475: fload #7
      //   477: fadd
      //   478: f2i
      //   479: iload_1
      //   480: i2f
      //   481: fload #8
      //   483: fadd
      //   484: f2i
      //   485: invokevirtual setBounds : (IIII)V
      //   488: aload #9
      //   490: aload #10
      //   492: invokevirtual draw : (Landroid/graphics/Canvas;)V
      //   495: aload_0
      //   496: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   499: invokevirtual getTextPaint : ()Landroid/text/TextPaint;
      //   502: aload_0
      //   503: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   506: invokevirtual getBadgeTextColor : ()I
      //   509: invokevirtual setColor : (I)V
      //   512: aload_0
      //   513: getfield $canvas : Landroid/graphics/Canvas;
      //   516: astore #10
      //   518: aload_0
      //   519: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   522: invokevirtual getBadgeText : ()Ljava/lang/String;
      //   525: astore #9
      //   527: aload #9
      //   529: invokestatic checkNotNull : (Ljava/lang/Object;)V
      //   532: aload #10
      //   534: aload #9
      //   536: fload_3
      //   537: fload #4
      //   539: fsub
      //   540: aload_0
      //   541: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   544: invokevirtual getBadgeTextOffsetX : ()I
      //   547: i2f
      //   548: fadd
      //   549: fload #5
      //   551: fload #6
      //   553: fadd
      //   554: aload_0
      //   555: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   558: invokevirtual getTextPaint : ()Landroid/text/TextPaint;
      //   561: invokevirtual descent : ()F
      //   564: fsub
      //   565: aload_0
      //   566: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   569: invokevirtual getBadgeTextOffsetY : ()I
      //   572: i2f
      //   573: fadd
      //   574: aload_0
      //   575: getfield this$0 : Lcom/angcyo/tablayout/DslBadgeDrawable;
      //   578: invokevirtual getTextPaint : ()Landroid/text/TextPaint;
      //   581: checkcast android/graphics/Paint
      //   584: invokevirtual drawText : (Ljava/lang/String;FFLandroid/graphics/Paint;)V
      //   587: return
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\DslBadgeDrawable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */