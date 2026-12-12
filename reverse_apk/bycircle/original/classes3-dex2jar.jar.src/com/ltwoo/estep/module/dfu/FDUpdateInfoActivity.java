package com.ltwoo.estep.module.dfu;

import android.content.Context;
import android.content.Intent;
import android.util.Log;
import android.view.View;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import com.bumptech.glide.Glide;
import com.clj.fastble.data.BleDevice;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.dialogs.WaitDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.ble.BleAnswerEvent;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.Command_2501;
import com.ltwoo.estep.ble.DeviceType;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.ActDeviceUpdateInfoBinding;
import com.ltwoo.estep.module.device.detail_2601.manage.DeviceCheckUpdateBean;
import com.ltwoo.estep.utils.ExtensionsKt;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.HashMap;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\0002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\002\n\002\020\b\n\000\n\002\020\013\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\007\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\020\020\f\032\0020\r2\006\020\016\032\0020\017H\007J\b\020\020\032\0020\rH\026J\b\020\021\032\0020\rH\026J\b\020\022\032\0020\rH\026J\020\020\023\032\0020\r2\006\020\024\032\0020\006H\002J\b\020\025\032\0020\rH\024R\016\020\005\032\0020\006X\016¢\006\002\n\000R\016\020\007\032\0020\006X\016¢\006\002\n\000R\016\020\b\032\0020\tX\016¢\006\002\n\000R\016\020\n\032\0020\013X\016¢\006\002\n\000¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;", "<init>", "()V", "downUrl", "", "oldVersion", "updateState", "", "isForceUpgrade", "", "onEvent", "", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "initData", "initView", "initListener", "getFDSoftRollVersion", "srVersion", "onDestroy", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class FDUpdateInfoActivity extends BaseBindingActivity<ActDeviceUpdateInfoBinding> {
  private String downUrl = "";
  
  private boolean isForceUpgrade;
  
  private String oldVersion = "";
  
  private int updateState = 1;
  
  private final void getFDSoftRollVersion(String paramString) {
    HashMap<Object, Object> hashMap2 = new HashMap<>();
    HashMap<Object, Object> hashMap1 = hashMap2;
    BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
    Intrinsics.checkNotNull(bleDevice);
    hashMap1.put("snNumber", bleDevice.getName());
    hashMap1.put("srVersion", paramString);
    RetrofitManager.INSTANCE.getService().getFrontDerailleurVersion(hashMap2).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new FDUpdateInfoActivity$getFDSoftRollVersion$1());
  }
  
  private static final void initListener$lambda$1(FDUpdateInfoActivity paramFDUpdateInfoActivity, View paramView) {
    paramFDUpdateInfoActivity.finish();
  }
  
  private static final void initListener$lambda$2(FDUpdateInfoActivity paramFDUpdateInfoActivity, View paramView) {
    String str;
    if (paramFDUpdateInfoActivity.updateState == 0) {
      Context context = (Context)paramFDUpdateInfoActivity;
      str = paramFDUpdateInfoActivity.getString(R.string.communication_error_or_offline);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      return;
    } 
    str.startActivity((new Intent((Context)str, FDUpdatingActivity.class)).putExtra("downUrl", ((FDUpdateInfoActivity)str).downUrl));
  }
  
  private static final void onEvent$lambda$0(String paramString1, String paramString2, FDUpdateInfoActivity paramFDUpdateInfoActivity) {
    Intrinsics.checkNotNull(paramString1);
    if (StringsKt.contains$default(paramString1, paramString2 + "26", false, 2, null)) {
      WaitDialog.dismiss();
      if (BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2501) {
        i = 1;
      } else {
        paramString2 = paramString1.substring(26, 28);
        Intrinsics.checkNotNullExpressionValue(paramString2, "substring(...)");
        i = Integer.parseInt(paramString2);
      } 
      paramFDUpdateInfoActivity.updateState = i;
      BleTool bleTool = BleTool.INSTANCE;
      paramString2 = paramString1.substring(18, 20);
      Intrinsics.checkNotNullExpressionValue(paramString2, "substring(...)");
      paramString2 = bleTool.getRealData(paramString2);
      bleTool = BleTool.INSTANCE;
      paramString1 = paramString1.substring(20, 22);
      Intrinsics.checkNotNullExpressionValue(paramString1, "substring(...)");
      paramString1 = bleTool.getRealData(paramString1);
      paramFDUpdateInfoActivity.oldVersion = "v" + paramString2 + "." + paramString1;
      int i = paramFDUpdateInfoActivity.updateState;
      if (i != 0)
        if (i != 1) {
          if (i != 2)
            return; 
        } else {
          TextView textView = ((ActDeviceUpdateInfoBinding)paramFDUpdateInfoActivity.getBinding()).tvOldVersion;
          paramString2 = paramFDUpdateInfoActivity.getString(R.string.current_version);
          String str = paramFDUpdateInfoActivity.oldVersion;
          textView.setText(paramString2 + "：" + str);
          paramFDUpdateInfoActivity.getFDSoftRollVersion(paramFDUpdateInfoActivity.oldVersion);
          return;
        }  
      CustomDialog.build().setMaskColor(paramFDUpdateInfoActivity.getColor(R.color.dialogMaskColor)).setCustomView(new FDUpdateInfoActivity$onEvent$1$1(R.layout.dialog_tip_error)).show();
    } 
  }
  
  public void initData() {
    this.isForceUpgrade = getIntent().getBooleanExtra("isForceUpgrade", false);
    ((ActDeviceUpdateInfoBinding)getBinding()).include4.tvTitle.setText(getString(R.string.update_device_front));
    ((ActDeviceUpdateInfoBinding)getBinding()).llContent.setVisibility(8);
    ((ActDeviceUpdateInfoBinding)getBinding()).tvNewVersion.setVisibility(8);
    ((ActDeviceUpdateInfoBinding)getBinding()).tvUpdate.setVisibility(8);
    ((ActDeviceUpdateInfoBinding)getBinding()).tvVersionTitle.setText(getString(R.string.currently_the_latest_version));
    if (!this.isForceUpgrade && BleTool.INSTANCE.getDeviceType() != DeviceType.TYPE_2501) {
      WaitDialog.show(getString(R.string.loading));
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_2600();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    } 
    if (this.isForceUpgrade) {
      ((ActDeviceUpdateInfoBinding)getBinding()).llContent.setVisibility(0);
      ((ActDeviceUpdateInfoBinding)getBinding()).tvNewVersion.setVisibility(0);
      ((ActDeviceUpdateInfoBinding)getBinding()).tvUpdate.setVisibility(0);
      ((ActDeviceUpdateInfoBinding)getBinding()).tvVersionTitle.setText(getString(R.string.new_version_found));
      Glide.with((FragmentActivity)this).load(Integer.valueOf(R.drawable.need_update)).into(((ActDeviceUpdateInfoBinding)getBinding()).firmwareUpdateIcon);
      String str2 = getIntent().getStringExtra("downUrl");
      String str1 = "";
      CharSequence charSequence = str2;
      if (str2 == null)
        charSequence = ""; 
      this.downUrl = (String)charSequence;
      TextView textView = ((ActDeviceUpdateInfoBinding)getBinding()).tvNewVersion;
      String str3 = getString(R.string.latest_version);
      charSequence = getIntent().getStringExtra("newVersion");
      charSequence = str3 + "：" + charSequence;
      if (charSequence != null) {
        CharSequence charSequence1 = charSequence;
      } else {
        charSequence = "";
      } 
      textView.setText(charSequence);
      textView = ((ActDeviceUpdateInfoBinding)getBinding()).tvUpdateContent;
      charSequence = getIntent().getStringExtra("updateContent");
      if (charSequence == null)
        charSequence = str1; 
      textView.setText(ExtensionsKt.replaceBr((String)charSequence));
    } 
  }
  
  public void initListener() {
    ((ActDeviceUpdateInfoBinding)getBinding()).include4.ivBack.setOnClickListener(new FDUpdateInfoActivity$$ExternalSyntheticLambda0(this));
    ((ActDeviceUpdateInfoBinding)getBinding()).tvUpdate.setOnClickListener(new FDUpdateInfoActivity$$ExternalSyntheticLambda1(this));
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
  }
  
  protected void onDestroy() {
    super.onDestroy();
    EventBus.getDefault().unregister(this);
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onEvent(BleAnswerEvent paramBleAnswerEvent) {
    Intrinsics.checkNotNullParameter(paramBleAnswerEvent, "event");
    if (Intrinsics.areEqual(paramBleAnswerEvent.title, "notify")) {
      Log.e(getClass().getName(), paramBleAnswerEvent.content);
      runOnUiThread(new FDUpdateInfoActivity$$ExternalSyntheticLambda2(paramBleAnswerEvent.content, InstructChar.getANSWER_HEAD_2501(), this));
    } 
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/dfu/FDUpdateInfoActivity$getFDSoftRollVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FDUpdateInfoActivity$getFDSoftRollVersion$1 extends RxSubscriber<DeviceCheckUpdateBean> {
    final FDUpdateInfoActivity this$0;
    
    FDUpdateInfoActivity$getFDSoftRollVersion$1() {
      super((Context)param1FDUpdateInfoActivity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DeviceCheckUpdateBean param1DeviceCheckUpdateBean) {
      if (param1DeviceCheckUpdateBean != null) {
        FDUpdateInfoActivity fDUpdateInfoActivity = FDUpdateInfoActivity.this;
        if (param1DeviceCheckUpdateBean.code == 200 && param1DeviceCheckUpdateBean.data != null) {
          fDUpdateInfoActivity.downUrl = param1DeviceCheckUpdateBean.data.downUrl;
          TextView textView = (FDUpdateInfoActivity.access$getBinding(fDUpdateInfoActivity)).tvNewVersion;
          String str2 = fDUpdateInfoActivity.getString(R.string.latest_version);
          String str1 = param1DeviceCheckUpdateBean.data.version;
          textView.setText(str2 + "：" + str1);
          textView = (FDUpdateInfoActivity.access$getBinding(fDUpdateInfoActivity)).tvUpdateContent;
          str1 = param1DeviceCheckUpdateBean.data.content;
          Intrinsics.checkNotNullExpressionValue(str1, "content");
          textView.setText(ExtensionsKt.replaceBr(str1));
          if (param1DeviceCheckUpdateBean.data.updateType == 0) {
            (FDUpdateInfoActivity.access$getBinding(fDUpdateInfoActivity)).llContent.setVisibility(8);
            (FDUpdateInfoActivity.access$getBinding(fDUpdateInfoActivity)).tvNewVersion.setVisibility(8);
            (FDUpdateInfoActivity.access$getBinding(fDUpdateInfoActivity)).tvUpdate.setVisibility(8);
            Glide.with((FragmentActivity)fDUpdateInfoActivity).load(Integer.valueOf(R.drawable.newest)).into((FDUpdateInfoActivity.access$getBinding(fDUpdateInfoActivity)).firmwareUpdateIcon);
          } else {
            (FDUpdateInfoActivity.access$getBinding(fDUpdateInfoActivity)).llContent.setVisibility(0);
            (FDUpdateInfoActivity.access$getBinding(fDUpdateInfoActivity)).tvNewVersion.setVisibility(0);
            (FDUpdateInfoActivity.access$getBinding(fDUpdateInfoActivity)).tvUpdate.setVisibility(0);
            (FDUpdateInfoActivity.access$getBinding(fDUpdateInfoActivity)).tvVersionTitle.setText(fDUpdateInfoActivity.getString(R.string.new_version_found));
            Glide.with((FragmentActivity)fDUpdateInfoActivity).load(Integer.valueOf(R.drawable.need_update)).into((FDUpdateInfoActivity.access$getBinding(fDUpdateInfoActivity)).firmwareUpdateIcon);
          } 
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/dfu/FDUpdateInfoActivity$onEvent$1$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FDUpdateInfoActivity$onEvent$1$1 extends OnBindView<CustomDialog> {
    final FDUpdateInfoActivity this$0;
    
    FDUpdateInfoActivity$onEvent$1$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, FDUpdateInfoActivity param1FDUpdateInfoActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1FDUpdateInfoActivity.finish();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      FDUpdateInfoActivity fDUpdateInfoActivity = FDUpdateInfoActivity.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(fDUpdateInfoActivity.getString(R.string.front_ota_error));
      textView.setGravity(8388611);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new FDUpdateInfoActivity$onEvent$1$1$$ExternalSyntheticLambda0(param1CustomDialog, fDUpdateInfoActivity));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\dfu\FDUpdateInfoActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */