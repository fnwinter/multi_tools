package com.ltwoo.estep.module.mine.device;

import android.content.Context;
import android.view.View;
import android.widget.TextView;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.Act2501DeviceInfoBinding;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\004\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\026J\b\020\007\032\0020\006H\002J\b\020\b\032\0020\006H\026J\b\020\t\032\0020\006H\026¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;", "<init>", "()V", "initData", "", "getEquipmentDetails", "initView", "initListener", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class DeviceInfo2501Activity extends BaseBindingActivity<Act2501DeviceInfoBinding> {
  private final void getEquipmentDetails() {
    String str = getIntent().getStringExtra("deviceId");
    Intrinsics.checkNotNull(str);
    RetrofitManager.INSTANCE.getService().getEquipmentDetails(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("id", str) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceInfo2501Activity$getEquipmentDetails$1());
  }
  
  private static final void initListener$lambda$0(DeviceInfo2501Activity paramDeviceInfo2501Activity, View paramView) {
    paramDeviceInfo2501Activity.finish();
  }
  
  public void initData() {
    ((Act2501DeviceInfoBinding)getBinding()).include.tvTitle.setText(getString(R.string.device_information));
    getEquipmentDetails();
  }
  
  public void initListener() {
    ((Act2501DeviceInfoBinding)getBinding()).include.ivBack.setOnClickListener(new DeviceInfo2501Activity$$ExternalSyntheticLambda0(this));
  }
  
  public void initView() {}
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/device/DeviceInfo2501Activity$getEquipmentDetails$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceInfo2501Activity$getEquipmentDetails$1 extends RxSubscriber<DeviceDetailBean> {
    final DeviceInfo2501Activity this$0;
    
    DeviceInfo2501Activity$getEquipmentDetails$1() {
      super((Context)param1DeviceInfo2501Activity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DeviceDetailBean param1DeviceDetailBean) {
      if (param1DeviceDetailBean != null) {
        DeviceInfo2501Activity deviceInfo2501Activity = DeviceInfo2501Activity.this;
        if (param1DeviceDetailBean.code == 200) {
          (DeviceInfo2501Activity.access$getBinding(deviceInfo2501Activity)).tvChannel.setText(param1DeviceDetailBean.data.channelName);
          TextView textView = (DeviceInfo2501Activity.access$getBinding(deviceInfo2501Activity)).tvSpeed;
          int i = param1DeviceDetailBean.data.quickSeparation;
          textView.setText(i + "S");
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\device\DeviceInfo2501Activity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */