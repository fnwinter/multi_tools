package com.angcyo.tablayout;

import android.view.View;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;

@Metadata(d1 = {"\000H\n\002\030\002\n\002\020\000\n\002\b\002\n\002\020\b\n\002\b\b\n\002\020\013\n\002\b\005\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020 \n\002\b\003\n\002\020\002\n\002\b\005\n\002\030\002\n\002\b\013\n\002\030\002\n\002\b\005\b\026\030\0002\0020\001B\005¢\006\002\020\002R\032\020\003\032\0020\004X\016¢\006\016\n\000\032\004\b\005\020\006\"\004\b\007\020\bR\032\020\t\032\0020\004X\016¢\006\016\n\000\032\004\b\n\020\006\"\004\b\013\020\bR\032\020\f\032\0020\rX\016¢\006\016\n\000\032\004\b\016\020\017\"\004\b\020\020\021Rz\020\022\032b\022\023\022\0210\004¢\006\f\b\024\022\b\b\025\022\004\b\b(\026\022\031\022\027\022\004\022\0020\0040\027¢\006\f\b\024\022\b\b\025\022\004\b\b(\030\022\023\022\0210\r¢\006\f\b\024\022\b\b\025\022\004\b\b(\031\022\023\022\0210\r¢\006\f\b\024\022\b\b\025\022\004\b\b(\032\022\004\022\0020\0330\023X\016¢\006\016\n\000\032\004\b\034\020\035\"\004\b\036\020\037Rt\020 \032\\\022\023\022\0210!¢\006\f\b\024\022\b\b\025\022\004\b\b(\"\022\023\022\0210\004¢\006\f\b\024\022\b\b\025\022\004\b\b(#\022\023\022\0210\r¢\006\f\b\024\022\b\b\025\022\004\b\b($\022\023\022\0210\r¢\006\f\b\024\022\b\b\025\022\004\b\b(\032\022\004\022\0020\r0\023X\016¢\006\016\n\000\032\004\b%\020\035\"\004\b&\020\037R|\020'\032d\022\025\022\023\030\0010!¢\006\f\b\024\022\b\b\025\022\004\b\b((\022\031\022\027\022\004\022\0020!0\027¢\006\f\b\024\022\b\b\025\022\004\b\b()\022\023\022\0210\r¢\006\f\b\024\022\b\b\025\022\004\b\b(\031\022\023\022\0210\r¢\006\f\b\024\022\b\b\025\022\004\b\b(\032\022\004\022\0020\0330\023X\016¢\006\016\n\000\032\004\b*\020\035\"\004\b+\020\037R_\020,\032G\022\023\022\0210!¢\006\f\b\024\022\b\b\025\022\004\b\b(\"\022\023\022\0210\004¢\006\f\b\024\022\b\b\025\022\004\b\b(#\022\023\022\0210\r¢\006\f\b\024\022\b\b\025\022\004\b\b($\022\004\022\0020\0330-X\016¢\006\016\n\000\032\004\b.\020/\"\004\b0\0201¨\0062"}, d2 = {"Lcom/angcyo/tablayout/DslSelectorConfig;", "", "()V", "dslMaxSelectLimit", "", "getDslMaxSelectLimit", "()I", "setDslMaxSelectLimit", "(I)V", "dslMinSelectLimit", "getDslMinSelectLimit", "setDslMinSelectLimit", "dslMultiMode", "", "getDslMultiMode", "()Z", "setDslMultiMode", "(Z)V", "onSelectIndexChange", "Lkotlin/Function4;", "Lkotlin/ParameterName;", "name", "fromIndex", "", "selectIndexList", "reselect", "fromUser", "", "getOnSelectIndexChange", "()Lkotlin/jvm/functions/Function4;", "setOnSelectIndexChange", "(Lkotlin/jvm/functions/Function4;)V", "onSelectItemView", "Landroid/view/View;", "itemView", "index", "select", "getOnSelectItemView", "setOnSelectItemView", "onSelectViewChange", "fromView", "selectViewList", "getOnSelectViewChange", "setOnSelectViewChange", "onStyleItemView", "Lkotlin/Function3;", "getOnStyleItemView", "()Lkotlin/jvm/functions/Function3;", "setOnStyleItemView", "(Lkotlin/jvm/functions/Function3;)V", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public class DslSelectorConfig {
  private int dslMaxSelectLimit = Integer.MAX_VALUE;
  
  private int dslMinSelectLimit = 1;
  
  private boolean dslMultiMode;
  
  private Function4<? super Integer, ? super List<Integer>, ? super Boolean, ? super Boolean, Unit> onSelectIndexChange = DslSelectorConfig$onSelectIndexChange$1.INSTANCE;
  
  private Function4<? super View, ? super Integer, ? super Boolean, ? super Boolean, Boolean> onSelectItemView = DslSelectorConfig$onSelectItemView$1.INSTANCE;
  
  private Function4<? super View, ? super List<? extends View>, ? super Boolean, ? super Boolean, Unit> onSelectViewChange = DslSelectorConfig$onSelectViewChange$1.INSTANCE;
  
  private Function3<? super View, ? super Integer, ? super Boolean, Unit> onStyleItemView = DslSelectorConfig$onStyleItemView$1.INSTANCE;
  
  public final int getDslMaxSelectLimit() {
    return this.dslMaxSelectLimit;
  }
  
  public final int getDslMinSelectLimit() {
    return this.dslMinSelectLimit;
  }
  
  public final boolean getDslMultiMode() {
    return this.dslMultiMode;
  }
  
  public final Function4<Integer, List<Integer>, Boolean, Boolean, Unit> getOnSelectIndexChange() {
    return (Function4)this.onSelectIndexChange;
  }
  
  public final Function4<View, Integer, Boolean, Boolean, Boolean> getOnSelectItemView() {
    return (Function4)this.onSelectItemView;
  }
  
  public final Function4<View, List<? extends View>, Boolean, Boolean, Unit> getOnSelectViewChange() {
    return (Function4)this.onSelectViewChange;
  }
  
  public final Function3<View, Integer, Boolean, Unit> getOnStyleItemView() {
    return (Function3)this.onStyleItemView;
  }
  
  public final void setDslMaxSelectLimit(int paramInt) {
    this.dslMaxSelectLimit = paramInt;
  }
  
  public final void setDslMinSelectLimit(int paramInt) {
    this.dslMinSelectLimit = paramInt;
  }
  
  public final void setDslMultiMode(boolean paramBoolean) {
    this.dslMultiMode = paramBoolean;
  }
  
  public final void setOnSelectIndexChange(Function4<? super Integer, ? super List<Integer>, ? super Boolean, ? super Boolean, Unit> paramFunction4) {
    Intrinsics.checkNotNullParameter(paramFunction4, "<set-?>");
    this.onSelectIndexChange = paramFunction4;
  }
  
  public final void setOnSelectItemView(Function4<? super View, ? super Integer, ? super Boolean, ? super Boolean, Boolean> paramFunction4) {
    Intrinsics.checkNotNullParameter(paramFunction4, "<set-?>");
    this.onSelectItemView = paramFunction4;
  }
  
  public final void setOnSelectViewChange(Function4<? super View, ? super List<? extends View>, ? super Boolean, ? super Boolean, Unit> paramFunction4) {
    Intrinsics.checkNotNullParameter(paramFunction4, "<set-?>");
    this.onSelectViewChange = paramFunction4;
  }
  
  public final void setOnStyleItemView(Function3<? super View, ? super Integer, ? super Boolean, Unit> paramFunction3) {
    Intrinsics.checkNotNullParameter(paramFunction3, "<set-?>");
    this.onStyleItemView = paramFunction3;
  }
  
  @Metadata(d1 = {"\000\034\n\000\n\002\020\002\n\000\n\002\020\b\n\000\n\002\020 \n\000\n\002\020\013\n\002\b\002\020\000\032\0020\0012\006\020\002\032\0020\0032\f\020\004\032\b\022\004\022\0020\0030\0052\006\020\006\032\0020\0072\006\020\b\032\0020\007H\n¢\006\002\b\t"}, d2 = {"<anonymous>", "", "fromIndex", "", "selectList", "", "reselect", "", "fromUser", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslSelectorConfig$onSelectIndexChange$1 extends Lambda implements Function4<Integer, List<? extends Integer>, Boolean, Boolean, Unit> {
    public static final DslSelectorConfig$onSelectIndexChange$1 INSTANCE = new DslSelectorConfig$onSelectIndexChange$1();
    
    DslSelectorConfig$onSelectIndexChange$1() {
      super(4);
    }
    
    public final void invoke(int param1Int, List<Integer> param1List, boolean param1Boolean1, boolean param1Boolean2) {
      Intrinsics.checkNotNullParameter(param1List, "selectList");
      LibExKt.logi("选择:[" + param1Int + "]->" + param1List + " reselect:" + param1Boolean1 + " fromUser:" + param1Boolean2);
    }
  }
  
  @Metadata(d1 = {"\000\026\n\000\n\002\020\013\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\004\020\000\032\0020\0012\006\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0012\006\020\007\032\0020\001H\n¢\006\004\b\b\020\t"}, d2 = {"<anonymous>", "", "<anonymous parameter 0>", "Landroid/view/View;", "<anonymous parameter 1>", "", "<anonymous parameter 2>", "<anonymous parameter 3>", "invoke", "(Landroid/view/View;IZZ)Ljava/lang/Boolean;"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslSelectorConfig$onSelectItemView$1 extends Lambda implements Function4<View, Integer, Boolean, Boolean, Boolean> {
    public static final DslSelectorConfig$onSelectItemView$1 INSTANCE = new DslSelectorConfig$onSelectItemView$1();
    
    DslSelectorConfig$onSelectItemView$1() {
      super(4);
    }
    
    public final Boolean invoke(View param1View, int param1Int, boolean param1Boolean1, boolean param1Boolean2) {
      Intrinsics.checkNotNullParameter(param1View, "<anonymous parameter 0>");
      return Boolean.valueOf(false);
    }
  }
  
  @Metadata(d1 = {"\000\034\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020 \n\000\n\002\020\013\n\002\b\002\020\000\032\0020\0012\b\020\002\032\004\030\0010\0032\f\020\004\032\b\022\004\022\0020\0030\0052\006\020\006\032\0020\0072\006\020\b\032\0020\007H\n¢\006\002\b\t"}, d2 = {"<anonymous>", "", "<anonymous parameter 0>", "Landroid/view/View;", "<anonymous parameter 1>", "", "<anonymous parameter 2>", "", "<anonymous parameter 3>", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslSelectorConfig$onSelectViewChange$1 extends Lambda implements Function4<View, List<? extends View>, Boolean, Boolean, Unit> {
    public static final DslSelectorConfig$onSelectViewChange$1 INSTANCE = new DslSelectorConfig$onSelectViewChange$1();
    
    DslSelectorConfig$onSelectViewChange$1() {
      super(4);
    }
    
    public final void invoke(View param1View, List<? extends View> param1List, boolean param1Boolean1, boolean param1Boolean2) {
      Intrinsics.checkNotNullParameter(param1List, "<anonymous parameter 1>");
    }
  }
  
  @Metadata(d1 = {"\000\032\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000\n\002\020\013\n\000\020\000\032\0020\0012\006\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\007H\n¢\006\002\b\b"}, d2 = {"<anonymous>", "", "<anonymous parameter 0>", "Landroid/view/View;", "<anonymous parameter 1>", "", "<anonymous parameter 2>", "", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslSelectorConfig$onStyleItemView$1 extends Lambda implements Function3<View, Integer, Boolean, Unit> {
    public static final DslSelectorConfig$onStyleItemView$1 INSTANCE = new DslSelectorConfig$onStyleItemView$1();
    
    DslSelectorConfig$onStyleItemView$1() {
      super(3);
    }
    
    public final void invoke(View param1View, int param1Int, boolean param1Boolean) {
      Intrinsics.checkNotNullParameter(param1View, "<anonymous parameter 0>");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\DslSelectorConfig.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */