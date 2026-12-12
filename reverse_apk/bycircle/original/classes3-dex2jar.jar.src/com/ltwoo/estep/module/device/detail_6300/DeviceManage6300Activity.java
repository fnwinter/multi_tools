package com.ltwoo.estep.module.device.detail_6300;

import android.content.Context;
import android.view.View;
import com.clj.fastble.data.BleDevice;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.databinding.Act6300DeviceManageBinding;
import com.ltwoo.estep.module.device.detail_2601.manage.DeviceCheckUpdateBean;
import com.ltwoo.estep.utils.ExtensionsKt;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000&\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\004\n\002\020\b\n\000\n\002\020\002\n\002\b\005\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\f\032\0020\rH\026J\b\020\016\032\0020\rH\026J\b\020\017\032\0020\rH\026J\020\020\020\032\0020\r2\006\020\021\032\0020\006H\002R\016\020\005\032\0020\006X\016¢\006\002\n\000R\016\020\007\032\0020\006X\016¢\006\002\n\000R\016\020\b\032\0020\006X\016¢\006\002\n\000R\016\020\t\032\0020\006X\016¢\006\002\n\000R\016\020\n\032\0020\013X\016¢\006\002\n\000¨\006\022"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;", "<init>", "()V", "updateContent", "", "downUrl", "newVersion", "oldVersion", "updateType", "", "initData", "", "initView", "initListener", "getSoftRollVersion", "snNumber", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class DeviceManage6300Activity extends BaseBindingActivity<Act6300DeviceManageBinding> {
  private String downUrl = "";
  
  private String newVersion = "";
  
  private String oldVersion = "";
  
  private String updateContent = "";
  
  private int updateType;
  
  private final void getSoftRollVersion(String paramString) {
    if (Intrinsics.areEqual(this.oldVersion, ""))
      return; 
    RetrofitManager.INSTANCE.getService().getSoftRollVersion(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", paramString), TuplesKt.to("srVersion", this.oldVersion) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage6300Activity$getSoftRollVersion$1());
  }
  
  private static final void initListener$lambda$0(DeviceManage6300Activity paramDeviceManage6300Activity, View paramView) {
    paramDeviceManage6300Activity.finish();
  }
  
  private static final void initListener$lambda$1(DeviceManage6300Activity paramDeviceManage6300Activity, View paramView) {
    ExtensionsKt.showToast((Context)paramDeviceManage6300Activity, "Coming soon");
  }
  
  private static final void initListener$lambda$2(DeviceManage6300Activity paramDeviceManage6300Activity, View paramView) {
    ExtensionsKt.showToast((Context)paramDeviceManage6300Activity, "Coming soon");
  }
  
  public void initData() {
    ((Act6300DeviceManageBinding)getBinding()).include2.tvTitle.setText(getString(R.string.firmware_management));
  }
  
  public void initListener() {
    ((Act6300DeviceManageBinding)getBinding()).include2.ivBack.setOnClickListener(new DeviceManage6300Activity$$ExternalSyntheticLambda0(this));
    ((Act6300DeviceManageBinding)getBinding()).deviceInstructions.setOnClickListener(new DeviceManage6300Activity$$ExternalSyntheticLambda1(this));
    ((Act6300DeviceManageBinding)getBinding()).clDeviceUpdate.setOnClickListener(new DeviceManage6300Activity$$ExternalSyntheticLambda2(this));
  }
  
  public void initView() {
    String str = getIntent().getStringExtra("version");
    Intrinsics.checkNotNull(str);
    this.oldVersion = str;
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN && BleTool.INSTANCE.isBind()) {
      BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
      Intrinsics.checkNotNull(bleDevice);
      String str1 = bleDevice.getName();
      Intrinsics.checkNotNullExpressionValue(str1, "getName(...)");
      getSoftRollVersion(str1);
    } 
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity$getSoftRollVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage6300Activity$getSoftRollVersion$1 extends RxSubscriber<DeviceCheckUpdateBean> {
    final DeviceManage6300Activity this$0;
    
    DeviceManage6300Activity$getSoftRollVersion$1() {
      super((Context)param1DeviceManage6300Activity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DeviceCheckUpdateBean param1DeviceCheckUpdateBean) {
      if (param1DeviceCheckUpdateBean != null) {
        DeviceManage6300Activity deviceManage6300Activity = DeviceManage6300Activity.this;
        if (param1DeviceCheckUpdateBean.code == 200)
          if (param1DeviceCheckUpdateBean.data == null) {
            (DeviceManage6300Activity.access$getBinding(deviceManage6300Activity)).tvNew.setVisibility(8);
          } else {
            (DeviceManage6300Activity.access$getBinding(deviceManage6300Activity)).tvNew.setVisibility(0);
            deviceManage6300Activity.updateContent = param1DeviceCheckUpdateBean.data.content;
            deviceManage6300Activity.downUrl = param1DeviceCheckUpdateBean.data.downUrl;
            deviceManage6300Activity.updateType = param1DeviceCheckUpdateBean.data.updateType;
            deviceManage6300Activity.newVersion = param1DeviceCheckUpdateBean.data.version;
          }  
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_6300\DeviceManage6300Activity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */