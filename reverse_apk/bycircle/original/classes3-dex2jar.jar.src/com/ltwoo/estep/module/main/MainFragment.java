package com.ltwoo.estep.module.main;

import android.content.Intent;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentTransaction;
import androidx.viewbinding.ViewBinding;
import com.angcyo.tablayout.DslTabLayout;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestBuilder;
import com.bumptech.glide.RequestManager;
import com.bumptech.glide.request.RequestOptions;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.databinding.FragMainBinding;
import com.ltwoo.estep.module.device.DeviceFragment2;
import com.ltwoo.estep.module.login.PhoneLoginActivity;
import com.ltwoo.estep.module.mine.MineActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.tencent.mmkv.MMKV;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Unit;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\006\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\002\n\002\030\002\n\002\b\005\n\002\030\002\n\000\n\002\030\002\n\000\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\f\032\0020\rH\026J\020\020\016\032\0020\r2\006\020\017\032\0020\020H\002J\020\020\021\032\0020\r2\006\020\022\032\0020\023H\002J\b\020\024\032\0020\rH\026J\b\020\025\032\0020\rH\026J\b\020\026\032\0020\rH\026J\032\020\027\032\0020\0022\006\020\030\032\0020\0312\b\020\032\032\004\030\0010\033H\024R\034\020\005\032\004\030\0010\006X\016¢\006\016\n\000\032\004\b\007\020\b\"\004\b\t\020\nR\020\020\013\032\004\030\0010\006X\016¢\006\002\n\000¨\006\034"}, d2 = {"Lcom/ltwoo/estep/module/main/MainFragment;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/FragMainBinding;", "<init>", "()V", "mTab0", "Landroidx/fragment/app/Fragment;", "getMTab0", "()Landroidx/fragment/app/Fragment;", "setMTab0", "(Landroidx/fragment/app/Fragment;)V", "mTab1", "initView", "", "setSelect", "i", "", "hideFragment", "transaction", "Landroidx/fragment/app/FragmentTransaction;", "initListener", "lazyLoad", "onStart", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class MainFragment extends BaseBindingFragment<FragMainBinding> {
  private Fragment mTab0;
  
  private Fragment mTab1;
  
  private final void hideFragment(FragmentTransaction paramFragmentTransaction) {
    Fragment fragment = this.mTab0;
    if (fragment != null) {
      Intrinsics.checkNotNull(fragment);
      paramFragmentTransaction.hide(fragment);
    } 
    fragment = this.mTab1;
    if (fragment != null) {
      Intrinsics.checkNotNull(fragment);
      paramFragmentTransaction.hide(fragment);
    } 
  }
  
  private static final Unit initListener$lambda$0(MainFragment paramMainFragment, int paramInt1, int paramInt2, boolean paramBoolean1, boolean paramBoolean2) {
    if (paramInt1 != -1)
      paramMainFragment.setSelect(paramInt2); 
    return Unit.INSTANCE;
  }
  
  private static final void onStart$lambda$4(MainFragment paramMainFragment) {
    Log.e(paramMainFragment.getClass().getName(), "onStart");
    if (paramMainFragment.isAdded()) {
      BleTool.INSTANCE.setMBleDevice(null);
      AppConfig.AppStateEnum appStateEnum = AppConfig.getAppState();
      int i = WhenMappings.$EnumSwitchMapping$0[appStateEnum.ordinal()];
      if (i != 1) {
        if (i != 2) {
          if (i != 3) {
            if (i == 4) {
              ((FragMainBinding)paramMainFragment.getBinding()).tvUnLogin.setVisibility(0);
              ((FragMainBinding)paramMainFragment.getBinding()).tvUnLogin.setText(paramMainFragment.getString(R.string.offline));
              Glide.with((Fragment)paramMainFragment).load(Integer.valueOf(R.drawable.ic_logo)).apply((new RequestOptions()).centerCrop()).into(((FragMainBinding)paramMainFragment.getBinding()).ivUserImg);
              ((FragMainBinding)paramMainFragment.getBinding()).fragDeviceCl.setBackgroundResource(R.drawable.none_device_bg);
            } else {
              throw new NoWhenBranchMatchedException();
            } 
          } else {
            ((FragMainBinding)paramMainFragment.getBinding()).tvUnLogin.setVisibility(0);
            ((FragMainBinding)paramMainFragment.getBinding()).tvUnLogin.setText(paramMainFragment.getString(R.string.offline));
            RequestManager requestManager = Glide.with((Fragment)paramMainFragment);
            String str = MMKV.defaultMMKV().decodeString("avatar", "");
            Intrinsics.checkNotNull(str);
            ((RequestBuilder)requestManager.load(ExtensionsKt.getNetImg(str)).error(R.drawable.ic_logo)).apply((new RequestOptions()).centerCrop()).into(((FragMainBinding)paramMainFragment.getBinding()).ivUserImg);
            ClickUtils.applySingleDebouncing((View)((FragMainBinding)paramMainFragment.getBinding()).llUnLogin, 1000L, new MainFragment$$ExternalSyntheticLambda3(paramMainFragment));
            ((FragMainBinding)paramMainFragment.getBinding()).fragDeviceCl.setBackgroundResource(R.drawable.none_device_bg);
          } 
        } else {
          ((FragMainBinding)paramMainFragment.getBinding()).tvUnLogin.setVisibility(0);
          Glide.with((Fragment)paramMainFragment).load(Integer.valueOf(R.drawable.ic_logo)).apply((new RequestOptions()).centerCrop()).into(((FragMainBinding)paramMainFragment.getBinding()).ivUserImg);
          ClickUtils.applySingleDebouncing((View)((FragMainBinding)paramMainFragment.getBinding()).llUnLogin, 1000L, new MainFragment$$ExternalSyntheticLambda2(paramMainFragment));
          ((FragMainBinding)paramMainFragment.getBinding()).fragDeviceCl.setBackgroundResource(R.drawable.none_device_bg);
        } 
      } else {
        ((FragMainBinding)paramMainFragment.getBinding()).tvUnLogin.setVisibility(8);
        ((FragMainBinding)paramMainFragment.getBinding()).fragDeviceCl.setBackgroundResource(0);
        RequestManager requestManager = Glide.with((Fragment)paramMainFragment);
        String str = MMKV.defaultMMKV().decodeString("avatar", "");
        Intrinsics.checkNotNull(str);
        ((RequestBuilder)requestManager.load(ExtensionsKt.getNetImg(str)).apply((new RequestOptions()).centerCrop()).error(R.drawable.ic_logo)).into(((FragMainBinding)paramMainFragment.getBinding()).ivUserImg);
        ClickUtils.applySingleDebouncing((View)((FragMainBinding)paramMainFragment.getBinding()).llUnLogin, 1000L, new MainFragment$$ExternalSyntheticLambda1(paramMainFragment));
      } 
    } 
  }
  
  private static final void onStart$lambda$4$lambda$1(MainFragment paramMainFragment, View paramView) {
    paramMainFragment.startActivity(new Intent(paramMainFragment.requireContext(), MineActivity.class));
  }
  
  private static final void onStart$lambda$4$lambda$2(MainFragment paramMainFragment, View paramView) {
    paramMainFragment.startActivity(new Intent(paramMainFragment.requireContext(), PhoneLoginActivity.class));
  }
  
  private static final void onStart$lambda$4$lambda$3(MainFragment paramMainFragment, View paramView) {
    paramMainFragment.startActivity(new Intent(paramMainFragment.requireContext(), MineActivity.class));
  }
  
  private final void setSelect(int paramInt) {
    FragmentTransaction fragmentTransaction = getChildFragmentManager().beginTransaction();
    Intrinsics.checkNotNullExpressionValue(fragmentTransaction, "beginTransaction(...)");
    hideFragment(fragmentTransaction);
    if (paramInt != 0) {
      if (paramInt == 1) {
        Fragment fragment = getChildFragmentManager().findFragmentByTag(DeviceFragment2.class.getName());
        this.mTab1 = fragment;
        if (fragment == null) {
          this.mTab1 = (Fragment)new DeviceFragment2();
          paramInt = R.id.fl_main;
          fragment = this.mTab1;
          Intrinsics.checkNotNull(fragment);
          fragmentTransaction.add(paramInt, fragment, DeviceFragment2.class.getName());
        } else {
          Intrinsics.checkNotNull(fragment);
          fragmentTransaction.show(fragment);
        } 
      } 
    } else {
      Fragment fragment = getChildFragmentManager().findFragmentByTag(MyBikeFragment.class.getName());
      this.mTab0 = fragment;
      if (fragment == null) {
        this.mTab0 = (Fragment)new MyBikeFragment();
        paramInt = R.id.fl_main;
        fragment = this.mTab0;
        Intrinsics.checkNotNull(fragment);
        fragmentTransaction.add(paramInt, fragment, MyBikeFragment.class.getName());
      } else {
        Intrinsics.checkNotNull(fragment);
        fragmentTransaction.show(fragment);
      } 
    } 
    fragmentTransaction.commitAllowingStateLoss();
  }
  
  public final Fragment getMTab0() {
    return this.mTab0;
  }
  
  public void initListener() {
    DslTabLayout dslTabLayout = ((FragMainBinding)getBinding()).dslTabLayout;
    if (dslTabLayout != null)
      DslTabLayout.observeIndexChange$default(dslTabLayout, null, new MainFragment$$ExternalSyntheticLambda0(this), 1, null); 
  }
  
  public void initView() {
    ((FragMainBinding)getBinding()).include.tvTitle.setText(getString(R.string.my_devices_list));
    setSelect(1);
  }
  
  public void lazyLoad() {}
  
  protected FragMainBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    FragMainBinding fragMainBinding = FragMainBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(fragMainBinding, "inflate(...)");
    return fragMainBinding;
  }
  
  public void onStart() {
    super.onStart();
    ThreadUtils.runOnUiThreadDelayed(new MainFragment$$ExternalSyntheticLambda4(this), 500L);
  }
  
  public final void setMTab0(Fragment paramFragment) {
    this.mTab0 = paramFragment;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\main\MainFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */