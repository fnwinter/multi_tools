package com.ltwoo.estep.module.mine;

import android.content.Context;
import android.content.Intent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import com.blankj.utilcode.util.ClickUtils;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestBuilder;
import com.bumptech.glide.RequestManager;
import com.bumptech.glide.request.RequestOptions;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.databinding.FragMineBinding;
import com.ltwoo.estep.databinding.ItemMenuBinding;
import com.ltwoo.estep.module.about.AboutActivity;
import com.ltwoo.estep.module.login.PhoneLoginActivity;
import com.ltwoo.estep.module.main.WebViewActivity;
import com.ltwoo.estep.module.mine.device.MyDeviceListActivity;
import com.ltwoo.estep.module.mine.info.MyInfoActivity;
import com.ltwoo.estep.module.mine.setting.SettingActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.tencent.mmkv.MMKV;
import java.util.List;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000.\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\004\n\002\030\002\n\000\n\002\030\002\n\002\b\003\030\0002\b\022\004\022\0020\0020\001:\001\022B\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\026J\022\020\007\032\0020\0062\n\020\b\032\006\022\002\b\0030\tJ\b\020\n\032\0020\006H\026J\b\020\013\032\0020\006H\026J\032\020\f\032\0020\0022\006\020\r\032\0020\0162\b\020\017\032\004\030\0010\020H\024J\b\020\021\032\0020\006H\026¨\006\023"}, d2 = {"Lcom/ltwoo/estep/module/mine/MineFragment;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/FragMineBinding;", "<init>", "()V", "initView", "", "isLoginAndStartActivity", "className", "Ljava/lang/Class;", "onResume", "lazyLoad", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "initListener", "ProfileAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class MineFragment extends BaseBindingFragment<FragMineBinding> {
  private static final void initListener$lambda$0(MineFragment paramMineFragment, View paramView) {
    paramMineFragment.startActivity(new Intent(paramMineFragment.requireContext(), PhoneLoginActivity.class));
  }
  
  public void initListener() {
    if (!ExtensionsKt.isLogin()) {
      ViewBinding viewBinding = getBinding();
      Intrinsics.checkNotNull(viewBinding);
      ((FragMineBinding)viewBinding).clGoLogin.setOnClickListener(new MineFragment$$ExternalSyntheticLambda0(this));
    } 
  }
  
  public void initView() {
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((FragMineBinding)viewBinding).include.tvTitle.setText(getString(R.string.tab_mine));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((FragMineBinding)viewBinding).rvProfile.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager(requireContext()));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((FragMineBinding)viewBinding).rvProfile.setAdapter((RecyclerView.Adapter)new ProfileAdapter(CollectionsKt.arrayListOf((Object[])new MenuBean[] { new MenuBean(1, R.drawable.ic_mine_1, getString(R.string.menu_my_info)), new MenuBean(2, R.drawable.ic_mine_2, getString(R.string.menu_setting)), new MenuBean(3, R.drawable.ic_mine_3, getString(R.string.devices_list)), new MenuBean(4, R.drawable.ic_mine_4, getString(R.string.menu_help)), new MenuBean(5, R.drawable.ic_mine_5, getString(R.string.menu_about), false) })));
  }
  
  public final void isLoginAndStartActivity(Class<?> paramClass) {
    Intrinsics.checkNotNullParameter(paramClass, "className");
    if (ExtensionsKt.isLogin()) {
      Context context = requireContext();
      Intrinsics.checkNotNullExpressionValue(context, "requireContext(...)");
      ExtensionsKt.startActivity(context, paramClass);
    } else {
      Context context = requireContext();
      Intrinsics.checkNotNullExpressionValue(context, "requireContext(...)");
      ExtensionsKt.startActivity(context, PhoneLoginActivity.class);
    } 
  }
  
  public void lazyLoad() {}
  
  protected FragMineBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    FragMineBinding fragMineBinding = FragMineBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(fragMineBinding, "inflate(...)");
    return fragMineBinding;
  }
  
  public void onResume() {
    super.onResume();
    RequestManager requestManager = Glide.with((Fragment)this);
    String str = MMKV.defaultMMKV().decodeString("avatar", "");
    Intrinsics.checkNotNull(str);
    RequestBuilder requestBuilder = ((RequestBuilder)requestManager.load(ExtensionsKt.getNetImg(str)).error(R.drawable.ic_logo)).apply((new RequestOptions()).centerCrop());
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    requestBuilder.into(((FragMineBinding)viewBinding).ivHead);
    if (ExtensionsKt.isLogin()) {
      viewBinding = getBinding();
      Intrinsics.checkNotNull(viewBinding);
      ((FragMineBinding)viewBinding).tvUsername.setText(MMKV.defaultMMKV().getString("nickName", ""));
      viewBinding = getBinding();
      Intrinsics.checkNotNull(viewBinding);
      TextView textView = ((FragMineBinding)viewBinding).tvUserAccount;
      String str1 = getString(R.string.menu_account);
      String str2 = MMKV.defaultMMKV().getString("account", "");
      textView.setText(str1 + "：" + str2);
    } else {
      viewBinding = getBinding();
      Intrinsics.checkNotNull(viewBinding);
      ((FragMineBinding)viewBinding).tvUsername.setText(getString(R.string.guide_button_txt));
      viewBinding = getBinding();
      Intrinsics.checkNotNull(viewBinding);
      ((FragMineBinding)viewBinding).tvUserAccount.setText(getString(R.string.more_actions_after_login));
    } 
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/mine/MineFragment$ProfileAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/mine/MenuBean;", "Lcom/ltwoo/estep/module/mine/MineFragment$ProfileAdapter$VH;", "Lcom/ltwoo/estep/module/mine/MineFragment;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/mine/MineFragment;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class ProfileAdapter extends BaseQuickAdapter<MenuBean, ProfileAdapter.VH> {
    final MineFragment this$0;
    
    public ProfileAdapter(List<MenuBean> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(MenuBean param1MenuBean, MineFragment param1MineFragment, View param1View) {
      Context context;
      AppConfig.AppStateEnum appStateEnum = AppConfig.getAppState();
      int i = WhenMappings.$EnumSwitchMapping$0[appStateEnum.ordinal()];
      if (i != 1 && i != 2) {
        if (i == 3 || i == 4) {
          context = param1MineFragment.requireContext();
          Intrinsics.checkNotNullExpressionValue(context, "requireContext(...)");
          ExtensionsKt.showMenuTipDialog$default(context, null, 1, null);
          return;
        } 
        throw new NoWhenBranchMatchedException();
      } 
      i = context.getType();
      if (i != 1) {
        if (i != 2) {
          if (i != 3) {
            if (i != 4) {
              if (i == 5)
                param1MineFragment.isLoginAndStartActivity(AboutActivity.class); 
            } else {
              param1MineFragment.startActivity((new Intent(param1MineFragment.requireContext(), WebViewActivity.class)).putExtra("title", param1MineFragment.getString(R.string.menu_help)).putExtra("url", AppConfig.getHelp_html_url()));
            } 
          } else {
            param1MineFragment.isLoginAndStartActivity(MyDeviceListActivity.class);
          } 
        } else {
          param1MineFragment.isLoginAndStartActivity(SettingActivity.class);
        } 
      } else {
        param1MineFragment.isLoginAndStartActivity(MyInfoActivity.class);
      } 
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, MenuBean param1MenuBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemMenuBinding itemMenuBinding = param1VH.getBinding();
      TextView textView = itemMenuBinding.menuTitle;
      Intrinsics.checkNotNull(param1MenuBean);
      textView.setText(param1MenuBean.getTitle());
      Glide.with(getContext()).load(Integer.valueOf(param1MenuBean.getTitleIcon())).into(itemMenuBinding.menuIcon);
      if (param1MenuBean.isShowLine()) {
        itemMenuBinding.vMenuLine.setVisibility(0);
      } else {
        itemMenuBinding.vMenuLine.setVisibility(8);
      } 
      ClickUtils.applySingleDebouncing(param1VH.itemView, 500L, new MineFragment$ProfileAdapter$$ExternalSyntheticLambda0(param1MenuBean, MineFragment.this));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/MineFragment$ProfileAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/MineFragment$ProfileAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMenuBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemMenuBinding binding;
      
      final MineFragment.ProfileAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemMenuBinding param2ItemMenuBinding) {
        super((View)param2ItemMenuBinding.getRoot());
        this.binding = param2ItemMenuBinding;
      }
      
      public final ItemMenuBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/MineFragment$ProfileAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/MineFragment$ProfileAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMenuBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemMenuBinding binding;
    
    final MineFragment.ProfileAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemMenuBinding param1ItemMenuBinding) {
      super((View)param1ItemMenuBinding.getRoot());
      this.binding = param1ItemMenuBinding;
    }
    
    public final ItemMenuBinding getBinding() {
      return this.binding;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\MineFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */