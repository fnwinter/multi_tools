package com.ltwoo.estep.module.device.detail_2503;

import android.content.Context;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import com.blankj.utilcode.util.ThreadUtils;
import com.bumptech.glide.Glide;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.ble.BleAnswerEvent;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.Frag2503ShifterBinding;
import com.ltwoo.estep.databinding.ItemShifterBinding;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.CharsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\0002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\005\n\002\030\002\n\000\n\002\030\002\n\002\b\003\030\0002\b\022\004\022\0020\0020\001:\001\024B\007¢\006\004\b\003\020\004J\020\020\007\032\0020\b2\006\020\t\032\0020\nH\007J\b\020\013\032\0020\bH\026J\b\020\f\032\0020\bH\026J\b\020\r\032\0020\bH\026J\032\020\016\032\0020\0022\006\020\017\032\0020\0202\b\020\021\032\004\030\0010\022H\024J\b\020\023\032\0020\bH\026R\016\020\005\032\0020\006X.¢\006\002\n\000¨\006\025"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;", "<init>", "()V", "adapter", "Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;", "onEvent", "", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "initView", "onDestroy", "lazyLoad", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "initListener", "BleShifterAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class Shifter2503Fragment extends BaseBindingFragment<Frag2503ShifterBinding> {
  private BleShifterAdapter adapter;
  
  private static final void onEvent$lambda$0(int paramInt) {
    BleTool bleTool = BleTool.INSTANCE;
    String str = InstructChar.getSEND_HEAD_2501();
    BleTool.sendInstruct$default(bleTool, str + "29010" + paramInt, null, null, 6, null);
  }
  
  public void initListener() {}
  
  public void initView() {
    EventBus.getDefault().register(this);
    ((Frag2503ShifterBinding)getBinding()).rvShifter.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager(getContext()));
    this.adapter = new BleShifterAdapter(new ArrayList<>());
    RecyclerView recyclerView = ((Frag2503ShifterBinding)getBinding()).rvShifter;
    BleShifterAdapter bleShifterAdapter2 = this.adapter;
    BleShifterAdapter bleShifterAdapter1 = bleShifterAdapter2;
    if (bleShifterAdapter2 == null) {
      Intrinsics.throwUninitializedPropertyAccessException("adapter");
      bleShifterAdapter1 = null;
    } 
    recyclerView.setAdapter((RecyclerView.Adapter)bleShifterAdapter1);
  }
  
  public void lazyLoad() {
    BleTool bleTool = BleTool.INSTANCE;
    String str = InstructChar.getSEND_HEAD_2501();
    BleTool.sendInstruct$default(bleTool, str + "290101", null, null, 6, null);
  }
  
  protected Frag2503ShifterBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    Frag2503ShifterBinding frag2503ShifterBinding = Frag2503ShifterBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(frag2503ShifterBinding, "inflate(...)");
    return frag2503ShifterBinding;
  }
  
  public void onDestroy() {
    EventBus.getDefault().unregister(this);
    super.onDestroy();
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onEvent(BleAnswerEvent paramBleAnswerEvent) {
    Intrinsics.checkNotNullParameter(paramBleAnswerEvent, "event");
    if (Intrinsics.areEqual(paramBleAnswerEvent.title, "notify")) {
      BleShifterAdapter bleShifterAdapter;
      Log.e(getClass().getName(), paramBleAnswerEvent.content);
      String str3 = paramBleAnswerEvent.content;
      Intrinsics.checkNotNull(str3);
      String str1 = str3.substring(14, 18);
      Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
      boolean bool = Intrinsics.areEqual(str1, "290D");
      String str2 = null;
      str1 = null;
      if (bool) {
        str2 = str3.substring(20, 28);
        Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
        if (!Intrinsics.areEqual(str2, "00000000")) {
          BleShifterAdapter bleShifterAdapter1;
          str2 = str3.substring(18);
          Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
          ShifterBleBean shifterBleBean = new ShifterBleBean(str2);
          bleShifterAdapter = this.adapter;
          if (bleShifterAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("adapter");
          } else {
            bleShifterAdapter1 = bleShifterAdapter;
          } 
          bleShifterAdapter1.add(shifterBleBean);
        } 
        str1 = str3.substring(19, 20);
        Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
        int i = Integer.parseInt(str1) + 1;
        if (i <= 6)
          ThreadUtils.runOnUiThreadDelayed(new Shifter2503Fragment$$ExternalSyntheticLambda0(i), 100L); 
      } else {
        str1 = str3.substring(14, 18);
        Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
        if (Intrinsics.areEqual(str1, "2A02")) {
          str1 = str3.substring(20, 22);
          Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
          if (Intrinsics.areEqual(str1, "01")) {
            BleShifterAdapter bleShifterAdapter3 = this.adapter;
            BleShifterAdapter bleShifterAdapter2 = bleShifterAdapter3;
            if (bleShifterAdapter3 == null) {
              Intrinsics.throwUninitializedPropertyAccessException("adapter");
              bleShifterAdapter2 = null;
            } 
            Iterator<BleShifterAdapter> iterator = bleShifterAdapter2.getItems().iterator();
            byte b1 = -1;
            for (byte b = 0; iterator.hasNext(); b++) {
              bleShifterAdapter3 = iterator.next();
              if (b)
                CollectionsKt.throwIndexOverflow(); 
              ShifterBleBean shifterBleBean = (ShifterBleBean)bleShifterAdapter3;
              String str = str3.substring(18, 20);
              Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
              str = Integer.toString(Integer.parseInt(str), CharsKt.checkRadix(16));
              Intrinsics.checkNotNullExpressionValue(str, "toString(...)");
              if (Integer.parseInt(str) == shifterBleBean.getId())
                b1 = b; 
            } 
            BleShifterAdapter bleShifterAdapter1 = this.adapter;
            if (bleShifterAdapter1 == null) {
              Intrinsics.throwUninitializedPropertyAccessException("adapter");
              bleShifterAdapter1 = bleShifterAdapter;
            } 
            bleShifterAdapter1.removeAt(b1);
          } 
        } 
      } 
    } 
  }
  
  @Metadata(d1 = {"\0008\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\030\0002\016\022\004\022\0020\002\022\004\022\0020\0030\001:\001\024B\025\022\f\020\004\032\b\022\004\022\0020\0020\005¢\006\004\b\006\020\007J\"\020\b\032\0020\t2\006\020\n\032\0020\0032\006\020\013\032\0020\f2\b\020\r\032\004\030\0010\002H\024J \020\016\032\0020\0032\006\020\017\032\0020\0202\006\020\021\032\0020\0222\006\020\023\032\0020\fH\024¨\006\025"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;", "Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter$VH;", "data", "", "<init>", "(Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class BleShifterAdapter extends BaseQuickAdapter<ShifterBleBean, BleShifterAdapter.VH> {
    public BleShifterAdapter(List<ShifterBleBean> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(ShifterBleBean param1ShifterBleBean, View param1View) {
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      int i = param1ShifterBleBean.getId();
      String str1 = param1ShifterBleBean.serialNumber;
      BleTool.sendInstruct$default(bleTool, str2 + "2A070" + i + str1, null, null, 6, null);
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, ShifterBleBean param1ShifterBleBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemShifterBinding itemShifterBinding = param1VH.getBinding();
      TextView textView = itemShifterBinding.tvTitle;
      Intrinsics.checkNotNull(param1ShifterBleBean);
      textView.setText(param1ShifterBleBean.getName());
      itemShifterBinding.tvDirection.setText(param1ShifterBleBean.getDirection());
      Glide.with(getContext()).load(Integer.valueOf(param1ShifterBleBean.getImg())).into(itemShifterBinding.ivImg);
      itemShifterBinding.ivDel.setOnClickListener(new Shifter2503Fragment$BleShifterAdapter$$ExternalSyntheticLambda0(param1ShifterBleBean));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemShifterBinding;", "<init>", "(Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemShifterBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemShifterBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class VH extends RecyclerView.ViewHolder {
      private final ItemShifterBinding binding;
      
      public VH(ViewGroup param2ViewGroup, ItemShifterBinding param2ItemShifterBinding) {
        super((View)param2ItemShifterBinding.getRoot());
        this.binding = param2ItemShifterBinding;
      }
      
      public final ItemShifterBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2503/Shifter2503Fragment$BleShifterAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemShifterBinding;", "<init>", "(Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemShifterBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemShifterBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class VH extends RecyclerView.ViewHolder {
    private final ItemShifterBinding binding;
    
    public VH(ViewGroup param1ViewGroup, ItemShifterBinding param1ItemShifterBinding) {
      super((View)param1ItemShifterBinding.getRoot());
      this.binding = param1ItemShifterBinding;
    }
    
    public final ItemShifterBinding getBinding() {
      return this.binding;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2503\Shifter2503Fragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */