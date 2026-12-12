package com.ltwoo.estep.module.mine;

import android.content.Context;
import android.content.Intent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.blankj.utilcode.util.ClickUtils;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestBuilder;
import com.bumptech.glide.RequestManager;
import com.bumptech.glide.request.RequestOptions;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.databinding.FragMineBinding;
import com.ltwoo.estep.databinding.ItemMenuBinding;
import com.ltwoo.estep.module.about.AboutActivity;
import com.ltwoo.estep.module.login.PhoneLoginActivity;
import com.ltwoo.estep.module.mine.device.MyDeviceListActivity;
import com.ltwoo.estep.module.mine.help.HelpActivity;
import com.ltwoo.estep.module.mine.info.MyInfoActivity;
import com.ltwoo.estep.module.mine.setting.SettingActivity;
import com.ltwoo.estep.module.mine.verify_device.QRCodeScanActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.tencent.mmkv.MMKV;
import java.util.List;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000 \n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\003\n\002\030\002\n\002\b\004\030\0002\b\022\004\022\0020\0020\001:\001\rB\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\026J\b\020\007\032\0020\006H\026J\022\020\b\032\0020\0062\n\020\t\032\006\022\002\b\0030\nJ\b\020\013\032\0020\006H\024J\b\020\f\032\0020\006H\026¨\006\016"}, d2 = {"Lcom/ltwoo/estep/module/mine/MineActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/FragMineBinding;", "<init>", "()V", "initData", "", "initView", "isLoginAndStartActivity", "className", "Ljava/lang/Class;", "onResume", "initListener", "ProfileAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class MineActivity extends BaseBindingActivity<FragMineBinding> {
  private static final void initListener$lambda$0(MineActivity paramMineActivity, View paramView) {
    paramMineActivity.finish();
  }
  
  private static final void initListener$lambda$1(MineActivity paramMineActivity, View paramView) {
    paramMineActivity.startActivity(new Intent((Context)paramMineActivity, PhoneLoginActivity.class));
  }
  
  public void initData() {}
  
  public void initListener() {
    ((FragMineBinding)getBinding()).include.ivBack.setOnClickListener(new MineActivity$$ExternalSyntheticLambda0(this));
    if (!ExtensionsKt.isLogin())
      ((FragMineBinding)getBinding()).clGoLogin.setOnClickListener(new MineActivity$$ExternalSyntheticLambda1(this)); 
  }
  
  public void initView() {
    ((FragMineBinding)getBinding()).include.tvTitle.setText(getString(R.string.tab_mine));
    ((FragMineBinding)getBinding()).rvProfile.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager((Context)this));
    ((FragMineBinding)getBinding()).rvProfile.setAdapter((RecyclerView.Adapter)new ProfileAdapter(CollectionsKt.arrayListOf((Object[])new MenuBean[] { new MenuBean(1, R.drawable.ic_mine_1, getString(R.string.menu_my_info)), new MenuBean(2, R.drawable.ic_mine_2, getString(R.string.menu_setting)), new MenuBean(3, R.drawable.ic_mine_3, getString(R.string.devices_list)), new MenuBean(4, R.drawable.ic_mine_4, getString(R.string.tutorial)), new MenuBean(5, R.drawable.ic_mine_5, getString(R.string.menu_about)), new MenuBean(6, R.drawable.ic_mine_6, getString(R.string.anti_counterfeiting_scanning), "", R.drawable.ic_mine_7) })));
  }
  
  public final void isLoginAndStartActivity(Class<?> paramClass) {
    Intrinsics.checkNotNullParameter(paramClass, "className");
    if (ExtensionsKt.isLogin()) {
      ExtensionsKt.startActivity((Context)this, paramClass);
    } else {
      ExtensionsKt.startActivity((Context)this, PhoneLoginActivity.class);
    } 
  }
  
  protected void onResume() {
    super.onResume();
    RequestManager requestManager = Glide.with((FragmentActivity)this);
    String str = MMKV.defaultMMKV().decodeString("avatar", "");
    Intrinsics.checkNotNull(str);
    ((RequestBuilder)requestManager.load(ExtensionsKt.getNetImg(str)).error(R.drawable.ic_logo)).apply((new RequestOptions()).centerCrop()).into(((FragMineBinding)getBinding()).ivHead);
    if (ExtensionsKt.isLogin()) {
      ((FragMineBinding)getBinding()).tvUsername.setText(MMKV.defaultMMKV().getString("nickName", ""));
      TextView textView = ((FragMineBinding)getBinding()).tvUserAccount;
      String str1 = getString(R.string.menu_account);
      String str2 = MMKV.defaultMMKV().getString("account", "");
      textView.setText(str1 + "：" + str2);
    } else {
      ((FragMineBinding)getBinding()).tvUsername.setText(getString(R.string.guide_button_txt));
      ((FragMineBinding)getBinding()).tvUserAccount.setText(getString(R.string.more_actions_after_login));
    } 
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/mine/MenuBean;", "Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$VH;", "Lcom/ltwoo/estep/module/mine/MineActivity;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/mine/MineActivity;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class ProfileAdapter extends BaseQuickAdapter<MenuBean, ProfileAdapter.VH> {
    final MineActivity this$0;
    
    public ProfileAdapter(List<MenuBean> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(MenuBean param1MenuBean, MineActivity param1MineActivity, View param1View) {
      AppConfig.AppStateEnum appStateEnum = AppConfig.getAppState();
      int i = WhenMappings.$EnumSwitchMapping$0[appStateEnum.ordinal()];
      if (i != 1 && i != 2) {
        if (i == 3 || i == 4)
          ExtensionsKt.showMenuTipDialog$default((Context)param1MineActivity, null, 1, null); 
        throw new NoWhenBranchMatchedException();
      } 
      switch (param1MenuBean.getType()) {
        default:
          return;
        case 6:
          param1MineActivity.isLoginAndStartActivity(QRCodeScanActivity.class);
        case 5:
          param1MineActivity.isLoginAndStartActivity(AboutActivity.class);
        case 4:
          param1MineActivity.startActivity(new Intent((Context)param1MineActivity, HelpActivity.class));
        case 3:
          param1MineActivity.isLoginAndStartActivity(MyDeviceListActivity.class);
        case 2:
          param1MineActivity.isLoginAndStartActivity(SettingActivity.class);
        case 1:
          break;
      } 
      param1MineActivity.isLoginAndStartActivity(MyInfoActivity.class);
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, MenuBean param1MenuBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemMenuBinding itemMenuBinding = param1VH.getBinding();
      TextView textView = itemMenuBinding.menuTitle;
      Intrinsics.checkNotNull(param1MenuBean);
      textView.setText(param1MenuBean.getTitle());
      Glide.with(getContext()).load(Integer.valueOf(param1MenuBean.getTitleIcon())).into(itemMenuBinding.menuIcon);
      if (param1MenuBean.getRightIcon() != 0)
        Glide.with(getContext()).load(Integer.valueOf(param1MenuBean.getRightIcon())).into(itemMenuBinding.ivRightIcon); 
      if (param1MenuBean.isShowLine()) {
        itemMenuBinding.vMenuLine.setVisibility(0);
      } else {
        itemMenuBinding.vMenuLine.setVisibility(8);
      } 
      ClickUtils.applySingleDebouncing(param1VH.itemView, 500L, new MineActivity$ProfileAdapter$$ExternalSyntheticLambda0(param1MenuBean, MineActivity.this));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMenuBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemMenuBinding binding;
      
      final MineActivity.ProfileAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemMenuBinding param2ItemMenuBinding) {
        super((View)param2ItemMenuBinding.getRoot());
        this.binding = param2ItemMenuBinding;
      }
      
      public final ItemMenuBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/MineActivity$ProfileAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMenuBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemMenuBinding binding;
    
    final MineActivity.ProfileAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemMenuBinding param1ItemMenuBinding) {
      super((View)param1ItemMenuBinding.getRoot());
      this.binding = param1ItemMenuBinding;
    }
    
    public final ItemMenuBinding getBinding() {
      return this.binding;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\MineActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */