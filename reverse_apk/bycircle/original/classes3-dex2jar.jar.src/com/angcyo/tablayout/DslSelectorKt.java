package com.angcyo.tablayout;

import android.view.ViewGroup;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;

@Metadata(d1 = {"\000 \n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\002\020\002\n\002\030\002\n\000\032)\020\000\032\0020\0012\006\020\002\032\0020\0032\031\b\002\020\004\032\023\022\004\022\0020\006\022\004\022\0020\0070\005¢\006\002\b\b¨\006\t"}, d2 = {"dslSelector", "Lcom/angcyo/tablayout/DslSelector;", "viewGroup", "Landroid/view/ViewGroup;", "config", "Lkotlin/Function1;", "Lcom/angcyo/tablayout/DslSelectorConfig;", "", "Lkotlin/ExtensionFunctionType;", "TabLayout_release"}, k = 2, mv = {1, 9, 0}, xi = 48)
public final class DslSelectorKt {
  public static final DslSelector dslSelector(ViewGroup paramViewGroup, Function1<? super DslSelectorConfig, Unit> paramFunction1) {
    Intrinsics.checkNotNullParameter(paramViewGroup, "viewGroup");
    Intrinsics.checkNotNullParameter(paramFunction1, "config");
    DslSelector dslSelector = new DslSelector();
    dslSelector.install(paramViewGroup, paramFunction1);
    return dslSelector;
  }
  
  @Metadata(d1 = {"\000\f\n\000\n\002\020\002\n\002\030\002\n\000\020\000\032\0020\001*\0020\002H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "", "Lcom/angcyo/tablayout/DslSelectorConfig;", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslSelectorKt$dslSelector$1 extends Lambda implements Function1<DslSelectorConfig, Unit> {
    public static final DslSelectorKt$dslSelector$1 INSTANCE = new DslSelectorKt$dslSelector$1();
    
    DslSelectorKt$dslSelector$1() {
      super(1);
    }
    
    public final void invoke(DslSelectorConfig param1DslSelectorConfig) {
      Intrinsics.checkNotNullParameter(param1DslSelectorConfig, "$this$null");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\DslSelectorKt.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */