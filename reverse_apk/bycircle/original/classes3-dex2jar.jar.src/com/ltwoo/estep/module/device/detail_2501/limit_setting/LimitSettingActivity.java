package com.ltwoo.estep.module.device.detail_2501.limit_setting;

import android.content.Context;
import android.content.Intent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.bumptech.glide.Glide;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.DeviceType;
import com.ltwoo.estep.databinding.ActLimitSettingBinding;
import com.ltwoo.estep.databinding.ItemLimitSettingBinding;
import com.ltwoo.estep.module.device.detail_2402.limit_setting.LimitSettingFirstStep2402;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\004\030\0002\b\022\004\022\0020\0020\001:\001\tB\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\026J\b\020\007\032\0020\006H\026J\b\020\b\032\0020\006H\026¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActLimitSettingBinding;", "<init>", "()V", "initData", "", "initView", "initListener", "LimitMenuAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class LimitSettingActivity extends BaseBindingActivity<ActLimitSettingBinding> {
  private static final void initListener$lambda$0(LimitSettingActivity paramLimitSettingActivity, View paramView) {
    paramLimitSettingActivity.finish();
  }
  
  public void initData() {}
  
  public void initListener() {
    ((ActLimitSettingBinding)getBinding()).include10.ivBack.setOnClickListener(new LimitSettingActivity$$ExternalSyntheticLambda0(this));
  }
  
  public void initView() {
    List<LimitMenuBean> list;
    ((ActLimitSettingBinding)getBinding()).include10.tvTitle.setText(getString(R.string.limit_setting));
    ((ActLimitSettingBinding)getBinding()).rvLimit.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager((Context)this));
    if (BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2501) {
      list = CollectionsKt.mutableListOf((Object[])new LimitMenuBean[] { new LimitMenuBean(getString(R.string.high_limit), R.drawable.high_limit), new LimitMenuBean(getString(R.string.low_limit), R.drawable.low_limit) });
    } else {
      list = CollectionsKt.mutableListOf((Object[])new LimitMenuBean[] { new LimitMenuBean(getString(R.string.high_limit), R.drawable.high_limit), new LimitMenuBean(getString(R.string.low_limit), R.drawable.low_limit), new LimitMenuBean(getString(R.string.chain_limit), R.drawable.chain_limit) });
    } 
    ((ActLimitSettingBinding)getBinding()).rvLimit.setAdapter((RecyclerView.Adapter)new LimitMenuAdapter(list));
  }
  
  @Metadata(d1 = {"\0008\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\030\0002\016\022\004\022\0020\002\022\004\022\0020\0030\001:\001\024B\025\022\f\020\004\032\b\022\004\022\0020\0020\005¢\006\004\b\006\020\007J\"\020\b\032\0020\t2\006\020\n\032\0020\0032\006\020\013\032\0020\f2\b\020\r\032\004\030\0010\002H\024J \020\016\032\0020\0032\006\020\017\032\0020\0202\006\020\021\032\0020\0222\006\020\023\032\0020\fH\024¨\006\025"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitMenuBean;", "Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;", "data", "", "<init>", "(Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class LimitMenuAdapter extends BaseQuickAdapter<LimitMenuBean, LimitMenuAdapter.VH> {
    public LimitMenuAdapter(List<LimitMenuBean> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(LimitMenuAdapter param1LimitMenuAdapter, VH param1VH, View param1View) {
      if (BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2402) {
        param1LimitMenuAdapter.getContext().startActivity((new Intent(param1LimitMenuAdapter.getContext(), LimitSettingFirstStep2402.class)).putExtra("type", param1VH.getBindingAdapterPosition()));
      } else {
        param1LimitMenuAdapter.getContext().startActivity((new Intent(param1LimitMenuAdapter.getContext(), LimitSettingFirstStepActivity.class)).putExtra("type", param1VH.getBindingAdapterPosition()));
      } 
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, LimitMenuBean param1LimitMenuBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemLimitSettingBinding itemLimitSettingBinding = param1VH.getBinding();
      TextView textView = itemLimitSettingBinding.tvTitle;
      Intrinsics.checkNotNull(param1LimitMenuBean);
      textView.setText(param1LimitMenuBean.title);
      Glide.with(getContext()).load(Integer.valueOf(param1LimitMenuBean.imageRes)).into(itemLimitSettingBinding.limitImg);
      param1VH.itemView.setOnClickListener(new LimitSettingActivity$LimitMenuAdapter$$ExternalSyntheticLambda0(this, param1VH));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;", "<init>", "(Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class VH extends RecyclerView.ViewHolder {
      private final ItemLimitSettingBinding binding;
      
      public VH(ViewGroup param2ViewGroup, ItemLimitSettingBinding param2ItemLimitSettingBinding) {
        super((View)param2ItemLimitSettingBinding.getRoot());
        this.binding = param2ItemLimitSettingBinding;
      }
      
      public final ItemLimitSettingBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingActivity$LimitMenuAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;", "<init>", "(Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemLimitSettingBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class VH extends RecyclerView.ViewHolder {
    private final ItemLimitSettingBinding binding;
    
    public VH(ViewGroup param1ViewGroup, ItemLimitSettingBinding param1ItemLimitSettingBinding) {
      super((View)param1ItemLimitSettingBinding.getRoot());
      this.binding = param1ItemLimitSettingBinding;
    }
    
    public final ItemLimitSettingBinding getBinding() {
      return this.binding;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2501\limit_setting\LimitSettingActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */