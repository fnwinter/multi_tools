package com.angcyo.tablayout;

import android.graphics.drawable.GradientDrawable;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\032\n\000\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\002\020\002\n\002\030\002\n\000\032\037\020\000\032\0020\0012\027\020\002\032\023\022\004\022\0020\004\022\004\022\0020\0050\003¢\006\002\b\006¨\006\007"}, d2 = {"dslGradientDrawable", "Landroid/graphics/drawable/GradientDrawable;", "action", "Lkotlin/Function1;", "Lcom/angcyo/tablayout/DslGradientDrawable;", "", "Lkotlin/ExtensionFunctionType;", "TabLayout_release"}, k = 2, mv = {1, 9, 0}, xi = 48)
public final class DslGradientDrawableKt {
  public static final GradientDrawable dslGradientDrawable(Function1<? super DslGradientDrawable, Unit> paramFunction1) {
    Intrinsics.checkNotNullParameter(paramFunction1, "action");
    DslGradientDrawable dslGradientDrawable = new DslGradientDrawable();
    paramFunction1.invoke(dslGradientDrawable);
    GradientDrawable gradientDrawable = dslGradientDrawable.updateOriginDrawable();
    Intrinsics.checkNotNull(gradientDrawable);
    return gradientDrawable;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\DslGradientDrawableKt.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */