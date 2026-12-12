package com.ltwoo.estep.module.main;

import android.app.Dialog;
import android.content.Context;
import android.content.Intent;
import android.view.View;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentTransaction;
import com.blankj.utilcode.util.AppUtils;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.NetworkUtils;
import com.bumptech.glide.Glide;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.app.MyApplication;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.ActMainBinding;
import com.ltwoo.estep.db.AppDatabase;
import com.ltwoo.estep.db.GearDataDao;
import com.ltwoo.estep.module.app_update.AppVersionInfoBean;
import com.ltwoo.estep.module.community.CommunityFragment;
import com.ltwoo.estep.module.device.find_device.FindDeviceActivity;
import com.ltwoo.estep.module.mine.MineFragment;
import com.ltwoo.estep.module.product.ProductFragment;
import com.ltwoo.estep.utils.DownLoadUtil;
import com.tencent.mmkv.MMKV;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.HashMap;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\000F\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\004\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\002\n\002\030\002\n\002\b\002\n\002\020\t\n\002\b\005\n\002\030\002\n\002\b\006\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\f\032\0020\rH\026J\020\020\016\032\0020\r2\006\020\017\032\0020\020H\002J\020\020\021\032\0020\r2\006\020\022\032\0020\023H\002J\b\020\024\032\0020\rH\026J\020\020\032\032\0020\r2\006\020\033\032\0020\034H\007J\b\020\035\032\0020\rH\024J\b\020\036\032\0020\rH\002J\b\020\037\032\0020\rH\002J\b\020 \032\0020\rH\026J\006\020!\032\0020\rR\020\020\005\032\004\030\0010\006X\016¢\006\002\n\000R\020\020\007\032\004\030\0010\bX\016¢\006\002\n\000R\020\020\t\032\004\030\0010\bX\016¢\006\002\n\000R\020\020\n\032\004\030\0010\bX\016¢\006\002\n\000R\020\020\013\032\004\030\0010\bX\016¢\006\002\n\000R\032\020\025\032\0020\026X\016¢\006\016\n\000\032\004\b\025\020\027\"\004\b\030\020\031¨\006\""}, d2 = {"Lcom/ltwoo/estep/module/main/MainActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActMainBinding;", "<init>", "()V", "dialog", "Landroid/app/Dialog;", "mTab0", "Landroidx/fragment/app/Fragment;", "mTab1", "mTab2", "mTab3", "initData", "", "setSelect", "i", "", "hideFragment", "transaction", "Landroidx/fragment/app/FragmentTransaction;", "initView", "isBusyTime", "", "()J", "setBusyTime", "(J)V", "onMessageEvent", "event", "Lcom/ltwoo/estep/module/main/AppUpdateEvent;", "onDestroy", "getAppVersionInfo", "getGearDataList", "initListener", "resetBg", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class MainActivity extends BaseBindingActivity<ActMainBinding> {
  private Dialog dialog;
  
  private long isBusyTime;
  
  private Fragment mTab0;
  
  private Fragment mTab1;
  
  private Fragment mTab2;
  
  private Fragment mTab3;
  
  private final void getAppVersionInfo() {
    RetrofitManager.INSTANCE.getService().getAppVersionInfo(new HashMap<>()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new MainActivity$getAppVersionInfo$1());
  }
  
  private final void getGearDataList() {
    RetrofitManager.INSTANCE.getService().getGearDataList(new HashMap<>()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new MainActivity$getGearDataList$1());
  }
  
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
    fragment = this.mTab2;
    if (fragment != null) {
      Intrinsics.checkNotNull(fragment);
      paramFragmentTransaction.hide(fragment);
    } 
    fragment = this.mTab3;
    if (fragment != null) {
      Intrinsics.checkNotNull(fragment);
      paramFragmentTransaction.hide(fragment);
    } 
  }
  
  private static final void initListener$lambda$0(MainActivity paramMainActivity, View paramView) {
    paramMainActivity.setSelect(0);
  }
  
  private static final void initListener$lambda$1(MainActivity paramMainActivity, View paramView) {
    paramMainActivity.setSelect(1);
  }
  
  private static final void initListener$lambda$2(MainActivity paramMainActivity, View paramView) {
    paramMainActivity.setSelect(2);
  }
  
  private static final void initListener$lambda$3(MainActivity paramMainActivity, View paramView) {
    paramMainActivity.setSelect(3);
  }
  
  private static final void initListener$lambda$4(MainActivity paramMainActivity, View paramView) {
    paramMainActivity.startActivity(new Intent((Context)paramMainActivity, FindDeviceActivity.class));
  }
  
  private final void setSelect(int paramInt) {
    resetBg();
    FragmentTransaction fragmentTransaction = getSupportFragmentManager().beginTransaction();
    Intrinsics.checkNotNullExpressionValue(fragmentTransaction, "beginTransaction(...)");
    hideFragment(fragmentTransaction);
    if (paramInt != 0) {
      if (paramInt != 1) {
        if (paramInt != 2) {
          if (paramInt == 3) {
            Fragment fragment = getSupportFragmentManager().findFragmentByTag(MineFragment.class.getName());
            this.mTab3 = fragment;
            if (fragment == null) {
              this.mTab3 = (Fragment)new MineFragment();
              paramInt = R.id.view_stub_main;
              fragment = this.mTab3;
              Intrinsics.checkNotNull(fragment);
              fragmentTransaction.add(paramInt, fragment, MineFragment.class.getName());
            } else {
              Intrinsics.checkNotNull(fragment);
              fragmentTransaction.show(fragment);
            } 
            Glide.with((FragmentActivity)this).load(Integer.valueOf(R.drawable.tab_my_h)).into(((ActMainBinding)getBinding()).ivMainTab4);
          } 
        } else {
          Fragment fragment = getSupportFragmentManager().findFragmentByTag(ProductFragment.class.getName());
          this.mTab2 = fragment;
          if (fragment == null) {
            this.mTab2 = (Fragment)new ProductFragment();
            paramInt = R.id.view_stub_main;
            fragment = this.mTab2;
            Intrinsics.checkNotNull(fragment);
            fragmentTransaction.add(paramInt, fragment, ProductFragment.class.getName());
          } else {
            Intrinsics.checkNotNull(fragment);
            fragmentTransaction.show(fragment);
          } 
          Glide.with((FragmentActivity)this).load(Integer.valueOf(R.drawable.tab_website_h)).into(((ActMainBinding)getBinding()).ivMainTab3);
          ((ActMainBinding)getBinding()).clRoot.setBackgroundResource(0);
        } 
      } else {
        Fragment fragment = getSupportFragmentManager().findFragmentByTag(CommunityFragment.class.getName());
        this.mTab1 = fragment;
        if (fragment == null) {
          this.mTab1 = (Fragment)new CommunityFragment();
          paramInt = R.id.view_stub_main;
          fragment = this.mTab1;
          Intrinsics.checkNotNull(fragment);
          fragmentTransaction.add(paramInt, fragment, CommunityFragment.class.getName());
        } else {
          Intrinsics.checkNotNull(fragment);
          fragmentTransaction.show(fragment);
        } 
        Glide.with((FragmentActivity)this).load(Integer.valueOf(R.drawable.tab_community_h)).into(((ActMainBinding)getBinding()).ivMainTab2);
      } 
    } else {
      Fragment fragment = getSupportFragmentManager().findFragmentByTag(MainFragment.class.getName());
      this.mTab0 = fragment;
      if (fragment == null) {
        this.mTab0 = (Fragment)new MainFragment();
        paramInt = R.id.view_stub_main;
        fragment = this.mTab0;
        Intrinsics.checkNotNull(fragment);
        fragmentTransaction.add(paramInt, fragment, MainFragment.class.getName());
      } else {
        Intrinsics.checkNotNull(fragment);
        fragmentTransaction.show(fragment);
      } 
      Glide.with((FragmentActivity)this).load(Integer.valueOf(R.drawable.tab_home_h)).into(((ActMainBinding)getBinding()).ivMainTab1);
      ((ActMainBinding)getBinding()).clRoot.setBackgroundResource(R.drawable.app_bg);
    } 
    fragmentTransaction.commitAllowingStateLoss();
  }
  
  public void initData() {
    getWindow().addFlags(-2147483648);
    getWindow().setNavigationBarColor(getColor(R.color.navigationBarColor));
    MyApplication.Companion.getDefault().initialize();
    Glide.get((Context)this).clearMemory();
  }
  
  public void initListener() {
    (new android.widget.LinearLayout[4])[0] = ((ActMainBinding)getBinding()).LLTab1;
    (new android.widget.LinearLayout[4])[1] = ((ActMainBinding)getBinding()).LLTab2;
    (new android.widget.LinearLayout[4])[2] = ((ActMainBinding)getBinding()).LLTab3;
    (new android.widget.LinearLayout[4])[3] = ((ActMainBinding)getBinding()).LLTab4;
    ClickUtils.applyPressedViewScale((View[])new android.widget.LinearLayout[4], new float[] { -0.2F, -0.2F, -0.2F, -0.2F });
    ClickUtils.applySingleDebouncing((View)((ActMainBinding)getBinding()).LLTab1, 300L, new MainActivity$$ExternalSyntheticLambda0(this));
    ClickUtils.applySingleDebouncing((View)((ActMainBinding)getBinding()).LLTab2, 300L, new MainActivity$$ExternalSyntheticLambda1(this));
    ClickUtils.applySingleDebouncing((View)((ActMainBinding)getBinding()).LLTab3, 300L, new MainActivity$$ExternalSyntheticLambda2(this));
    ClickUtils.applySingleDebouncing((View)((ActMainBinding)getBinding()).LLTab4, 300L, new MainActivity$$ExternalSyntheticLambda3(this));
    ClickUtils.applySingleDebouncing((View)((ActMainBinding)getBinding()).LLTabAdd, 200L, new MainActivity$$ExternalSyntheticLambda4(this));
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
    if (NetworkUtils.isConnected()) {
      setSelect(0);
      getAppVersionInfo();
      if (!Intrinsics.areEqual(MMKV.defaultMMKV().getString("token", ""), ""))
        getGearDataList(); 
    } else {
      setSelect(0);
    } 
  }
  
  public final long isBusyTime() {
    return this.isBusyTime;
  }
  
  protected void onDestroy() {
    super.onDestroy();
    EventBus.getDefault().unregister(this);
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onMessageEvent(AppUpdateEvent paramAppUpdateEvent) {
    Intrinsics.checkNotNullParameter(paramAppUpdateEvent, "event");
    if (AppConfig.INSTANCE.getSysTime() - this.isBusyTime < 1000L)
      return; 
    this.isBusyTime = AppConfig.INSTANCE.getSysTime();
    Dialog dialog = this.dialog;
    if (dialog == null) {
      getAppVersionInfo();
    } else {
      Intrinsics.checkNotNull(dialog);
      if (!dialog.isShowing())
        getAppVersionInfo(); 
    } 
  }
  
  public final void resetBg() {
    FragmentActivity fragmentActivity = (FragmentActivity)this;
    Glide.with(fragmentActivity).load(Integer.valueOf(R.drawable.tab_home)).into(((ActMainBinding)getBinding()).ivMainTab1);
    Glide.with(fragmentActivity).load(Integer.valueOf(R.drawable.tab_community)).into(((ActMainBinding)getBinding()).ivMainTab2);
    Glide.with(fragmentActivity).load(Integer.valueOf(R.drawable.tab_product)).into(((ActMainBinding)getBinding()).ivMainTab3);
    Glide.with(fragmentActivity).load(Integer.valueOf(R.drawable.tab_my)).into(((ActMainBinding)getBinding()).ivMainTab4);
  }
  
  public final void setBusyTime(long paramLong) {
    this.isBusyTime = paramLong;
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/main/MainActivity$getAppVersionInfo$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MainActivity$getAppVersionInfo$1 extends RxSubscriber<AppVersionInfoBean> {
    final MainActivity this$0;
    
    MainActivity$getAppVersionInfo$1() {
      super((Context)param1MainActivity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(AppVersionInfoBean param1AppVersionInfoBean) {
      if (param1AppVersionInfoBean != null) {
        MainActivity mainActivity = MainActivity.this;
        if (param1AppVersionInfoBean.code == 200 && param1AppVersionInfoBean.data != null && AppUtils.getAppVersionCode() < param1AppVersionInfoBean.data.versionNum) {
          DownLoadUtil downLoadUtil = DownLoadUtil.INSTANCE;
          Context context = (Context)mainActivity;
          AppVersionInfoBean.DataBean dataBean = param1AppVersionInfoBean.data;
          Intrinsics.checkNotNullExpressionValue(dataBean, "data");
          downLoadUtil.showUpdateDialog(context, dataBean);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/main/MainActivity$getGearDataList$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/main/GearDataListBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MainActivity$getGearDataList$1 extends RxSubscriber<GearDataListBean> {
    final MainActivity this$0;
    
    MainActivity$getGearDataList$1() {
      super((Context)param1MainActivity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(GearDataListBean param1GearDataListBean) {
      if (param1GearDataListBean != null) {
        MainActivity mainActivity = MainActivity.this;
        if (param1GearDataListBean.getCode() == 200) {
          GearDataDao gearDataDao = mainActivity.getMAppDatabase().gearDataDao();
          Intrinsics.checkNotNull(gearDataDao);
          gearDataDao.deleteAll();
          List<GearDataListBean.DataBean> list = param1GearDataListBean.getData();
          if (list != null)
            for (GearDataListBean.DataBean dataBean : list) {
              gearDataDao = mainActivity.getMAppDatabase().gearDataDao();
              Intrinsics.checkNotNull(gearDataDao);
              gearDataDao.insertData(new GearDataListBean.DataBean[] { dataBean });
            }  
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\main\MainActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */