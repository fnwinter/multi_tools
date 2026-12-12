package com.angcyo.tablayout;

import android.view.View;
import android.view.ViewGroup;
import android.widget.CompoundButton;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;

@Metadata(d1 = {"\000d\n\002\030\002\n\002\020\000\n\002\b\002\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\003\n\002\020\b\n\002\b\005\n\002\030\002\n\002\b\005\n\002\030\002\n\002\b\005\n\002\020!\n\002\b\003\n\002\030\002\n\002\b\004\n\002\020\013\n\002\b\006\n\002\030\002\n\002\020\002\n\002\030\002\n\002\b\f\n\002\020 \n\002\b\004\b\026\030\0002\0020\001B\005¢\006\002\020\002J\036\020&\032\0020'2\006\020(\032\0020\f2\006\020)\032\0020'2\006\020*\032\0020'J)\020+\032\0020\0002\006\020,\032\0020\0302\031\b\002\020-\032\023\022\004\022\0020\022\022\004\022\0020/0.¢\006\002\b0J\036\0201\032\0020'2\006\020(\032\0020\f2\006\020)\032\0020'2\006\020*\032\0020'J\036\0202\032\0020/2\006\0203\032\0020\f2\006\0204\032\0020'2\006\020*\032\0020'J6\0205\032\0020/2\006\020(\032\0020\f2\b\b\002\020)\032\0020'2\b\b\002\0206\032\0020'2\b\b\002\020*\032\0020'2\b\b\002\0207\032\0020'J2\0205\032\0020/2\f\0208\032\b\022\004\022\0020\f0\0362\b\b\002\020)\032\0020'2\b\b\002\0206\032\0020'2\b\b\002\020*\032\0020'J$\0209\032\0020/2\b\b\002\020)\032\0020'2\b\b\002\0206\032\0020'2\b\b\002\020*\032\0020'J\006\020:\032\0020/J\006\020;\032\0020/J\f\020<\032\b\022\004\022\0020\"0=J\n\020>\032\0020'*\0020\"J\022\020?\032\0020/*\0020\"2\006\020@\032\0020'R\021\020\003\032\0020\004¢\006\b\n\000\032\004\b\005\020\006R\021\020\007\032\0020\b¢\006\b\n\000\032\004\b\t\020\nR\032\020\013\032\0020\fX\016¢\006\016\n\000\032\004\b\r\020\016\"\004\b\017\020\020R\032\020\021\032\0020\022X\016¢\006\016\n\000\032\004\b\023\020\024\"\004\b\025\020\026R\034\020\027\032\004\030\0010\030X\016¢\006\016\n\000\032\004\b\031\020\032\"\004\b\033\020\034R\031\020\035\032\b\022\004\022\0020\f0\0368F¢\006\b\n\000\032\004\b\037\020 R\031\020!\032\b\022\004\022\0020\"0\0368F¢\006\b\n\000\032\004\b#\020 R\027\020$\032\b\022\004\022\0020\"0\036¢\006\b\n\000\032\004\b%\020 ¨\006A"}, d2 = {"Lcom/angcyo/tablayout/DslSelector;", "", "()V", "_onCheckedChangeListener", "Landroid/widget/CompoundButton$OnCheckedChangeListener;", "get_onCheckedChangeListener", "()Landroid/widget/CompoundButton$OnCheckedChangeListener;", "_onChildClickListener", "Landroid/view/View$OnClickListener;", "get_onChildClickListener", "()Landroid/view/View$OnClickListener;", "dslSelectIndex", "", "getDslSelectIndex", "()I", "setDslSelectIndex", "(I)V", "dslSelectorConfig", "Lcom/angcyo/tablayout/DslSelectorConfig;", "getDslSelectorConfig", "()Lcom/angcyo/tablayout/DslSelectorConfig;", "setDslSelectorConfig", "(Lcom/angcyo/tablayout/DslSelectorConfig;)V", "parent", "Landroid/view/ViewGroup;", "getParent", "()Landroid/view/ViewGroup;", "setParent", "(Landroid/view/ViewGroup;)V", "selectorIndexList", "", "getSelectorIndexList", "()Ljava/util/List;", "selectorViewList", "Landroid/view/View;", "getSelectorViewList", "visibleViewList", "getVisibleViewList", "_selector", "", "index", "select", "fromUser", "install", "viewGroup", "config", "Lkotlin/Function1;", "", "Lkotlin/ExtensionFunctionType;", "interceptSelector", "notifySelectChange", "lastSelectorIndex", "reselect", "selector", "notify", "forceNotify", "indexList", "selectorAll", "updateClickListener", "updateStyle", "updateVisibleList", "", "isSe", "setSe", "se", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public class DslSelector {
  private final CompoundButton.OnCheckedChangeListener _onCheckedChangeListener = new DslSelector$$ExternalSyntheticLambda1();
  
  private final View.OnClickListener _onChildClickListener = new DslSelector$$ExternalSyntheticLambda0(this);
  
  private int dslSelectIndex = -1;
  
  private DslSelectorConfig dslSelectorConfig = new DslSelectorConfig();
  
  private ViewGroup parent;
  
  private final List<Integer> selectorIndexList = new ArrayList<>();
  
  private final List<View> selectorViewList = new ArrayList<>();
  
  private final List<View> visibleViewList = new ArrayList<>();
  
  private static final void _onCheckedChangeListener$lambda$3(CompoundButton paramCompoundButton, boolean paramBoolean) {
    paramCompoundButton.setChecked(paramCompoundButton.isSelected());
  }
  
  private static final void _onChildClickListener$lambda$2(DslSelector paramDslSelector, View paramView) {
    // Byte code:
    //   0: aload_0
    //   1: ldc 'this$0'
    //   3: invokestatic checkNotNullParameter : (Ljava/lang/Object;Ljava/lang/String;)V
    //   6: aload_0
    //   7: getfield visibleViewList : Ljava/util/List;
    //   10: aload_1
    //   11: invokeinterface indexOf : (Ljava/lang/Object;)I
    //   16: istore_2
    //   17: aload_0
    //   18: getfield dslSelectorConfig : Lcom/angcyo/tablayout/DslSelectorConfig;
    //   21: invokevirtual getDslMultiMode : ()Z
    //   24: ifne -> 38
    //   27: aload_0
    //   28: getfield dslSelectorConfig : Lcom/angcyo/tablayout/DslSelectorConfig;
    //   31: invokevirtual getDslMinSelectLimit : ()I
    //   34: iconst_1
    //   35: if_icmpge -> 50
    //   38: aload_1
    //   39: invokestatic checkNotNull : (Ljava/lang/Object;)V
    //   42: aload_0
    //   43: aload_1
    //   44: invokevirtual isSe : (Landroid/view/View;)Z
    //   47: ifne -> 55
    //   50: iconst_1
    //   51: istore_3
    //   52: goto -> 57
    //   55: iconst_0
    //   56: istore_3
    //   57: aload_0
    //   58: iload_2
    //   59: iload_3
    //   60: iconst_1
    //   61: invokevirtual interceptSelector : (IZZ)Z
    //   64: ifne -> 114
    //   67: aload_0
    //   68: getfield visibleViewList : Ljava/util/List;
    //   71: aload_1
    //   72: invokeinterface indexOf : (Ljava/lang/Object;)I
    //   77: istore_2
    //   78: aload_1
    //   79: instanceof android/widget/CompoundButton
    //   82: ifeq -> 101
    //   85: aload_0
    //   86: getfield dslSelectorConfig : Lcom/angcyo/tablayout/DslSelectorConfig;
    //   89: invokevirtual getDslMultiMode : ()Z
    //   92: ifeq -> 101
    //   95: iconst_1
    //   96: istore #4
    //   98: goto -> 104
    //   101: iconst_0
    //   102: istore #4
    //   104: aload_0
    //   105: iload_2
    //   106: iload_3
    //   107: iconst_1
    //   108: iconst_1
    //   109: iload #4
    //   111: invokevirtual selector : (IZZZZ)V
    //   114: return
  }
  
  public final boolean _selector(int paramInt, boolean paramBoolean1, boolean paramBoolean2) {
    List<View> list = this.visibleViewList;
    Boolean bool = Boolean.valueOf(false);
    if (paramInt >= 0 && paramInt < list.size()) {
      List<Integer> list1 = getSelectorIndexList();
      List<View> list2 = getSelectorViewList();
      if (!list1.isEmpty())
        if (paramBoolean1) {
          if (this.dslSelectorConfig.getDslMultiMode()) {
            if (list1.contains(Integer.valueOf(paramInt)))
              return false; 
          } else {
            Iterator<Integer> iterator = list1.iterator();
            while (iterator.hasNext()) {
              int i = ((Number)iterator.next()).intValue();
              if (i != paramInt)
                setSe(list.get(i), false); 
            } 
            if (list1.contains(Integer.valueOf(paramInt)))
              return true; 
          } 
        } else if (!list1.contains(Integer.valueOf(paramInt))) {
          return false;
        }  
      if (paramBoolean1) {
        int i = list2.size();
        if (this.dslSelectorConfig.getDslMultiMode() && i + 1 > this.dslSelectorConfig.getDslMaxSelectLimit())
          return false; 
      } else if (list2.size() - 1 < this.dslSelectorConfig.getDslMinSelectLimit()) {
        return false;
      } 
      View view = list.get(paramInt);
      setSe(view, paramBoolean1);
      if (!this.dslSelectorConfig.getDslMultiMode())
        for (View view1 : list2) {
          int i = list.indexOf(view1);
          if (i != paramInt && !((Boolean)this.dslSelectorConfig.getOnSelectItemView().invoke(view1, Integer.valueOf(i), bool, Boolean.valueOf(paramBoolean2))).booleanValue()) {
            setSe(view1, false);
            this.dslSelectorConfig.getOnStyleItemView().invoke(view1, Integer.valueOf(i), bool);
          } 
        }  
      this.dslSelectorConfig.getOnStyleItemView().invoke(view, Integer.valueOf(paramInt), Boolean.valueOf(paramBoolean1));
      return true;
    } 
    LibExKt.logi("index out of list.");
    return false;
  }
  
  public final int getDslSelectIndex() {
    return this.dslSelectIndex;
  }
  
  public final DslSelectorConfig getDslSelectorConfig() {
    return this.dslSelectorConfig;
  }
  
  public final ViewGroup getParent() {
    return this.parent;
  }
  
  public final List<Integer> getSelectorIndexList() {
    this.selectorIndexList.clear();
    Iterator<View> iterator = this.visibleViewList.iterator();
    for (byte b = 0; iterator.hasNext(); b++) {
      View view = (View)iterator.next();
      if (b)
        CollectionsKt.throwIndexOverflow(); 
      if (isSe(view))
        this.selectorIndexList.add(Integer.valueOf(b)); 
    } 
    return this.selectorIndexList;
  }
  
  public final List<View> getSelectorViewList() {
    this.selectorViewList.clear();
    Iterator<View> iterator = this.visibleViewList.iterator();
    for (byte b = 0; iterator.hasNext(); b++) {
      View view = (View)iterator.next();
      if (b)
        CollectionsKt.throwIndexOverflow(); 
      view = view;
      if (isSe(view) || b == this.dslSelectIndex)
        this.selectorViewList.add(view); 
    } 
    return this.selectorViewList;
  }
  
  public final List<View> getVisibleViewList() {
    return this.visibleViewList;
  }
  
  public final CompoundButton.OnCheckedChangeListener get_onCheckedChangeListener() {
    return this._onCheckedChangeListener;
  }
  
  public final View.OnClickListener get_onChildClickListener() {
    return this._onChildClickListener;
  }
  
  public final DslSelector install(ViewGroup paramViewGroup, Function1<? super DslSelectorConfig, Unit> paramFunction1) {
    Intrinsics.checkNotNullParameter(paramViewGroup, "viewGroup");
    Intrinsics.checkNotNullParameter(paramFunction1, "config");
    this.dslSelectIndex = -1;
    this.parent = paramViewGroup;
    updateVisibleList();
    paramFunction1.invoke(this.dslSelectorConfig);
    updateStyle();
    updateClickListener();
    int j = this.visibleViewList.size();
    int i = this.dslSelectIndex;
    if (i >= 0 && i < j)
      selector$default(this, i, false, false, false, false, 30, null); 
    return this;
  }
  
  public final boolean interceptSelector(int paramInt, boolean paramBoolean1, boolean paramBoolean2) {
    List<View> list = this.visibleViewList;
    return (paramInt >= 0 && paramInt < list.size()) ? ((Boolean)this.dslSelectorConfig.getOnSelectItemView().invoke(list.get(paramInt), Integer.valueOf(paramInt), Boolean.valueOf(paramBoolean1), Boolean.valueOf(paramBoolean2))).booleanValue() : true;
  }
  
  public final boolean isSe(View paramView) {
    Intrinsics.checkNotNullParameter(paramView, "<this>");
    if (!paramView.isSelected()) {
      boolean bool = paramView instanceof CompoundButton;
      boolean bool1 = false;
      if (bool) {
        bool = ((CompoundButton)paramView).isChecked();
      } else {
        bool = false;
      } 
      return bool ? true : bool1;
    } 
    return true;
  }
  
  public final void notifySelectChange(int paramInt, boolean paramBoolean1, boolean paramBoolean2) {
    List<Integer> list = getSelectorIndexList();
    this.dslSelectorConfig.getOnSelectViewChange().invoke(CollectionsKt.getOrNull(this.visibleViewList, paramInt), getSelectorViewList(), Boolean.valueOf(paramBoolean1), Boolean.valueOf(paramBoolean2));
    this.dslSelectorConfig.getOnSelectIndexChange().invoke(Integer.valueOf(paramInt), list, Boolean.valueOf(paramBoolean1), Boolean.valueOf(paramBoolean2));
  }
  
  public final void selector(int paramInt, boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3, boolean paramBoolean4) {
    List<? extends Integer> list = CollectionsKt.toList(getSelectorIndexList());
    Integer integer = (Integer)CollectionsKt.lastOrNull(list);
    boolean bool = this.dslSelectorConfig.getDslMultiMode();
    byte b3 = 1;
    byte b2 = 0;
    if (!bool && !list.isEmpty() && list.contains(Integer.valueOf(paramInt))) {
      bool = true;
    } else {
      bool = false;
    } 
    byte b1 = b3;
    if (!_selector(paramInt, paramBoolean1, paramBoolean3))
      if (paramBoolean4) {
        b1 = b3;
      } else {
        b1 = 0;
      }  
    if (!LibExKt.isChange(list, getSelectorIndexList()))
      b1 = b2; 
    if (b1 || bool) {
      Integer integer1 = (Integer)CollectionsKt.lastOrNull(getSelectorIndexList());
      b1 = -1;
      if (integer1 != null) {
        paramInt = integer1.intValue();
      } else {
        paramInt = -1;
      } 
      this.dslSelectIndex = paramInt;
      if (paramBoolean2) {
        paramInt = b1;
        if (integer != null)
          paramInt = integer.intValue(); 
        notifySelectChange(paramInt, bool, paramBoolean3);
      } 
    } 
  }
  
  public final void selector(List<Integer> paramList, boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3) {
    Intrinsics.checkNotNullParameter(paramList, "indexList");
    Integer integer = (Integer)CollectionsKt.lastOrNull(getSelectorIndexList());
    Iterator<Integer> iterator = paramList.iterator();
    label23: while (true) {
      int i = 0;
      while (iterator.hasNext()) {
        if (_selector(((Number)iterator.next()).intValue(), paramBoolean1, paramBoolean3) || i) {
          i = 1;
          continue;
        } 
        continue label23;
      } 
      if (i) {
        Integer integer1 = (Integer)CollectionsKt.lastOrNull(getSelectorIndexList());
        byte b = -1;
        if (integer1 != null) {
          i = integer1.intValue();
        } else {
          i = -1;
        } 
        this.dslSelectIndex = i;
        if (paramBoolean2) {
          i = b;
          if (integer != null)
            i = integer.intValue(); 
          notifySelectChange(i, false, paramBoolean3);
        } 
      } 
      return;
    } 
  }
  
  public final void selectorAll(boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3) {
    List<View> list = this.visibleViewList;
    ArrayList<Integer> arrayList = new ArrayList();
    Iterator<View> iterator = list.iterator();
    for (byte b = 0; iterator.hasNext(); b++) {
      View view = (View)iterator.next();
      if (b)
        CollectionsKt.throwIndexOverflow(); 
      view = view;
      arrayList.add(Integer.valueOf(b));
    } 
    selector(arrayList, paramBoolean1, paramBoolean2, paramBoolean3);
  }
  
  public final void setDslSelectIndex(int paramInt) {
    this.dslSelectIndex = paramInt;
  }
  
  public final void setDslSelectorConfig(DslSelectorConfig paramDslSelectorConfig) {
    Intrinsics.checkNotNullParameter(paramDslSelectorConfig, "<set-?>");
    this.dslSelectorConfig = paramDslSelectorConfig;
  }
  
  public final void setParent(ViewGroup paramViewGroup) {
    this.parent = paramViewGroup;
  }
  
  public final void setSe(View paramView, boolean paramBoolean) {
    Intrinsics.checkNotNullParameter(paramView, "<this>");
    paramView.setSelected(paramBoolean);
    if (paramView instanceof CompoundButton)
      ((CompoundButton)paramView).setChecked(paramBoolean); 
  }
  
  public final void updateClickListener() {
    ViewGroup viewGroup = this.parent;
    if (viewGroup != null) {
      int i = viewGroup.getChildCount();
      for (byte b = 0; b < i; b++) {
        View view = viewGroup.getChildAt(b);
        if (view != null) {
          Intrinsics.checkNotNull(view);
          view.setOnClickListener(this._onChildClickListener);
          if (view instanceof CompoundButton)
            ((CompoundButton)view).setOnCheckedChangeListener(this._onCheckedChangeListener); 
        } 
      } 
    } 
  }
  
  public final void updateStyle() {
    Iterator<View> iterator = this.visibleViewList.iterator();
    for (byte b = 0; iterator.hasNext(); b++) {
      boolean bool;
      View view = (View)iterator.next();
      if (b)
        CollectionsKt.throwIndexOverflow(); 
      view = view;
      if (this.dslSelectIndex == b || isSe(view)) {
        bool = true;
      } else {
        bool = false;
      } 
      this.dslSelectorConfig.getOnStyleItemView().invoke(view, Integer.valueOf(b), Boolean.valueOf(bool));
    } 
  }
  
  public final List<View> updateVisibleList() {
    this.visibleViewList.clear();
    ViewGroup viewGroup = this.parent;
    if (viewGroup != null) {
      int k = viewGroup.getChildCount();
      for (byte b = 0; b < k; b++) {
        View view = viewGroup.getChildAt(b);
        if (view != null) {
          Intrinsics.checkNotNull(view);
          if (view.getVisibility() == 0)
            this.visibleViewList.add(view); 
        } 
      } 
    } 
    int j = this.visibleViewList.size();
    int i = this.dslSelectIndex;
    if (i >= 0 && i < j) {
      if (!isSe(this.visibleViewList.get(i)))
        setSe(this.visibleViewList.get(this.dslSelectIndex), true); 
    } else {
      this.dslSelectIndex = -1;
    } 
    return this.visibleViewList;
  }
  
  @Metadata(d1 = {"\000\f\n\000\n\002\020\002\n\002\030\002\n\000\020\000\032\0020\001*\0020\002H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "", "Lcom/angcyo/tablayout/DslSelectorConfig;", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslSelector$install$1 extends Lambda implements Function1<DslSelectorConfig, Unit> {
    public static final DslSelector$install$1 INSTANCE = new DslSelector$install$1();
    
    DslSelector$install$1() {
      super(1);
    }
    
    public final void invoke(DslSelectorConfig param1DslSelectorConfig) {
      Intrinsics.checkNotNullParameter(param1DslSelectorConfig, "$this$null");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\DslSelector.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */