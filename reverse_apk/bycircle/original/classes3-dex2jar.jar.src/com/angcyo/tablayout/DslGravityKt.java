package com.angcyo.tablayout;

import android.graphics.Rect;
import android.graphics.RectF;
import android.view.Gravity;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;

@Metadata(d1 = {"\000:\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000\n\002\020\007\n\002\b\004\n\002\030\002\n\002\030\002\n\002\b\005\n\002\030\002\n\002\030\002\n\000\n\002\020\013\n\002\b\005\032\001\020\000\032\0020\0012\006\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0072\006\020\b\032\0020\0072\b\b\002\020\t\032\0020\0052\b\b\002\020\n\032\0020\0052K\020\013\032G\022\023\022\0210\003¢\006\f\b\r\022\b\b\016\022\004\b\b(\017\022\023\022\0210\005¢\006\f\b\r\022\b\b\016\022\004\b\b(\020\022\023\022\0210\005¢\006\f\b\r\022\b\b\016\022\004\b\b(\021\022\004\022\0020\0010\fH\002\032\001\020\017\032\0020\0032\006\020\022\032\0020\0232\006\020\004\032\0020\0052\006\020\006\032\0020\0072\006\020\b\032\0020\0072\b\b\002\020\t\032\0020\0052\b\b\002\020\n\032\0020\0052K\020\013\032G\022\023\022\0210\003¢\006\f\b\r\022\b\b\016\022\004\b\b(\017\022\023\022\0210\005¢\006\f\b\r\022\b\b\016\022\004\b\b(\020\022\023\022\0210\005¢\006\f\b\r\022\b\b\016\022\004\b\b(\021\022\004\022\0020\0010\f\032\001\020\017\032\0020\0032\006\020\022\032\0020\0242\006\020\004\032\0020\0052\006\020\006\032\0020\0072\006\020\b\032\0020\0072\b\b\002\020\t\032\0020\0052\b\b\002\020\n\032\0020\0052K\020\013\032G\022\023\022\0210\003¢\006\f\b\r\022\b\b\016\022\004\b\b(\017\022\023\022\0210\005¢\006\f\b\r\022\b\b\016\022\004\b\b(\020\022\023\022\0210\005¢\006\f\b\r\022\b\b\016\022\004\b\b(\021\022\004\022\0020\0010\f\032\n\020\025\032\0020\026*\0020\005\032\n\020\027\032\0020\026*\0020\005\032\n\020\030\032\0020\026*\0020\005\032\n\020\031\032\0020\026*\0020\005\032\n\020\032\032\0020\026*\0020\005¨\006\033"}, d2 = {"_config", "", "_dslGravity", "Lcom/angcyo/tablayout/DslGravity;", "gravity", "", "width", "", "height", "offsetX", "offsetY", "callback", "Lkotlin/Function3;", "Lkotlin/ParameterName;", "name", "dslGravity", "centerX", "centerY", "rect", "Landroid/graphics/Rect;", "Landroid/graphics/RectF;", "isBottom", "", "isCenter", "isLeft", "isRight", "isTop", "TabLayout_release"}, k = 2, mv = {1, 9, 0}, xi = 48)
public final class DslGravityKt {
  private static final void _config(DslGravity paramDslGravity, int paramInt1, float paramFloat1, float paramFloat2, int paramInt2, int paramInt3, Function3<? super DslGravity, ? super Integer, ? super Integer, Unit> paramFunction3) {
    paramDslGravity.setGravity(paramInt1);
    paramDslGravity.setGravityOffsetX(paramInt2);
    paramDslGravity.setGravityOffsetY(paramInt3);
    paramDslGravity.applyGravity(paramFloat1, paramFloat2, new DslGravityKt$_config$1(paramFunction3, paramDslGravity));
  }
  
  public static final DslGravity dslGravity(Rect paramRect, int paramInt1, float paramFloat1, float paramFloat2, int paramInt2, int paramInt3, Function3<? super DslGravity, ? super Integer, ? super Integer, Unit> paramFunction3) {
    Intrinsics.checkNotNullParameter(paramRect, "rect");
    Intrinsics.checkNotNullParameter(paramFunction3, "callback");
    DslGravity dslGravity = new DslGravity();
    dslGravity.setGravityBounds(paramRect);
    _config(dslGravity, paramInt1, paramFloat1, paramFloat2, paramInt2, paramInt3, paramFunction3);
    return dslGravity;
  }
  
  public static final DslGravity dslGravity(RectF paramRectF, int paramInt1, float paramFloat1, float paramFloat2, int paramInt2, int paramInt3, Function3<? super DslGravity, ? super Integer, ? super Integer, Unit> paramFunction3) {
    Intrinsics.checkNotNullParameter(paramRectF, "rect");
    Intrinsics.checkNotNullParameter(paramFunction3, "callback");
    DslGravity dslGravity = new DslGravity();
    dslGravity.setGravityBounds(paramRectF);
    _config(dslGravity, paramInt1, paramFloat1, paramFloat2, paramInt2, paramInt3, paramFunction3);
    return dslGravity;
  }
  
  public static final boolean isBottom(int paramInt) {
    boolean bool;
    if ((paramInt & 0x70) == 80) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static final boolean isCenter(int paramInt) {
    boolean bool2 = false;
    int i = Gravity.getAbsoluteGravity(paramInt, 0);
    boolean bool1 = bool2;
    if ((paramInt & 0x70) == 16) {
      bool1 = bool2;
      if ((i & 0x7) == 1)
        bool1 = true; 
    } 
    return bool1;
  }
  
  public static final boolean isLeft(int paramInt) {
    boolean bool = false;
    if ((Gravity.getAbsoluteGravity(paramInt, 0) & 0x7) == 3)
      bool = true; 
    return bool;
  }
  
  public static final boolean isRight(int paramInt) {
    boolean bool = false;
    if ((Gravity.getAbsoluteGravity(paramInt, 0) & 0x7) == 5)
      bool = true; 
    return bool;
  }
  
  public static final boolean isTop(int paramInt) {
    boolean bool;
    if ((paramInt & 0x70) == 48) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  @Metadata(d1 = {"\000\020\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\020\000\032\0020\0012\006\020\002\032\0020\0032\006\020\004\032\0020\003H\n¢\006\002\b\005"}, d2 = {"<anonymous>", "", "centerX", "", "centerY", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslGravityKt$_config$1 extends Lambda implements Function2<Integer, Integer, Unit> {
    final DslGravity $_dslGravity;
    
    final Function3<DslGravity, Integer, Integer, Unit> $callback;
    
    DslGravityKt$_config$1(Function3<? super DslGravity, ? super Integer, ? super Integer, Unit> param1Function3, DslGravity param1DslGravity) {
      super(2);
    }
    
    public final void invoke(int param1Int1, int param1Int2) {
      this.$callback.invoke(this.$_dslGravity, Integer.valueOf(param1Int1), Integer.valueOf(param1Int2));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\DslGravityKt.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */