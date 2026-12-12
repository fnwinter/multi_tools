package com.ltwoo.estep.module.device.detail_7402;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.util.Log;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.KeyboardUtils;
import com.clj.fastble.data.BleDevice;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.ble.BleAnswerEvent;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.Command_2501;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.Act7402DeviceManageBinding;
import com.ltwoo.estep.module.device.detail_2501.DeviceConfig2501;
import com.ltwoo.estep.module.device.detail_2501.event.PasswordEvent;
import com.ltwoo.estep.module.device.detail_2501.manage.SearchShifterActivity;
import com.ltwoo.estep.module.device.detail_2601.manage.DeviceCheckUpdateBean;
import com.ltwoo.estep.module.dfu.RDUpdateInfoActivity;
import com.ltwoo.estep.module.main.WebViewActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.utils.TipEnum;
import com.wynsbin.vciv.VerificationCodeInputView;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.HashMap;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.CharsKt;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\0000\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\004\n\002\020\b\n\002\b\002\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\013\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\r\032\0020\016H\026J\020\020\017\032\0020\0162\006\020\020\032\0020\021H\007J\b\020\022\032\0020\016H\026J\b\020\023\032\0020\016H\026J\020\020\024\032\0020\0162\006\020\025\032\0020\006H\002J\016\020\026\032\0020\0162\006\020\027\032\0020\006J\026\020\030\032\0020\0162\006\020\031\032\0020\0062\006\020\032\032\0020\006J\b\020\033\032\0020\016H\024R\016\020\005\032\0020\006X\016¢\006\002\n\000R\016\020\007\032\0020\006X\016¢\006\002\n\000R\016\020\b\032\0020\006X\016¢\006\002\n\000R\016\020\t\032\0020\006X\016¢\006\002\n\000R\016\020\n\032\0020\013X\016¢\006\002\n\000R\016\020\f\032\0020\013X\016¢\006\002\n\000¨\006\034"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_7402/DeviceManage7402Activity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/Act7402DeviceManageBinding;", "<init>", "()V", "updateContent", "", "downUrl", "newVersion", "oldVersion", "updateType", "", "backShiftTimes", "initData", "", "onEvent", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "initView", "initListener", "getSoftRollVersion", "snNumber", "saveEquipmentData", "speed", "updatePassword", "oldPwd", "newPwd", "onDestroy", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class DeviceManage7402Activity extends BaseBindingActivity<Act7402DeviceManageBinding> {
  private int backShiftTimes;
  
  private String downUrl = "";
  
  private String newVersion = "";
  
  private String oldVersion = "";
  
  private String updateContent = "";
  
  private int updateType;
  
  private final void getSoftRollVersion(String paramString) {
    if (Intrinsics.areEqual(this.oldVersion, ""))
      return; 
    RetrofitManager.INSTANCE.getService().getSoftRollVersion(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", paramString), TuplesKt.to("srVersion", this.oldVersion) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage7402Activity$getSoftRollVersion$1());
  }
  
  private static final void initListener$lambda$1(DeviceManage7402Activity paramDeviceManage7402Activity, View paramView) {
    paramDeviceManage7402Activity.finish();
  }
  
  private static final void initListener$lambda$2(DeviceManage7402Activity paramDeviceManage7402Activity, View paramView) {
    AppConfig.AppStateEnum appStateEnum = AppConfig.getAppState();
    int i = WhenMappings.$EnumSwitchMapping$0[appStateEnum.ordinal()];
    if (i != 1 && i != 2) {
      if (i == 3 || i == 4) {
        ExtensionsKt.showMenuTipDialog$default((Context)paramDeviceManage7402Activity, null, 1, null);
        return;
      } 
      throw new NoWhenBranchMatchedException();
    } 
    paramDeviceManage7402Activity.startActivity((new Intent((Context)paramDeviceManage7402Activity, WebViewActivity.class)).putExtra("title", paramDeviceManage7402Activity.getString(R.string.instructions)).putExtra("url", AppConfig.getManual_html_url()));
  }
  
  private static final void initListener$lambda$3(DeviceManage7402Activity paramDeviceManage7402Activity, View paramView) {
    AppConfig.AppStateEnum appStateEnum = AppConfig.getAppState();
    int i = WhenMappings.$EnumSwitchMapping$0[appStateEnum.ordinal()];
    if (i != 1) {
      if (i != 2) {
        ExtensionsKt.showMenuTipDialog$default((Context)paramDeviceManage7402Activity, null, 1, null);
      } else {
        ExtensionsKt.showMenuTipDialog((Context)paramDeviceManage7402Activity, TipEnum.NOT_LOGIN);
      } 
    } else {
      CustomDialog.build().setMaskColor(paramDeviceManage7402Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage7402Activity$initListener$3$1(R.layout.dialog_input_password)).show();
    } 
  }
  
  private static final void initListener$lambda$4(DeviceManage7402Activity paramDeviceManage7402Activity, View paramView) {
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN && BleTool.INSTANCE.isBind()) {
      paramDeviceManage7402Activity.startActivity((new Intent((Context)paramDeviceManage7402Activity, RDUpdateInfoActivity.class)).putExtra("updateContent", paramDeviceManage7402Activity.updateContent).putExtra("downUrl", paramDeviceManage7402Activity.downUrl).putExtra("updateType", paramDeviceManage7402Activity.updateType).putExtra("oldVersion", paramDeviceManage7402Activity.oldVersion).putExtra("newVersion", paramDeviceManage7402Activity.newVersion));
    } else {
      ExtensionsKt.showMenuTipDialog((Context)paramDeviceManage7402Activity, TipEnum.NOT_LOGIN);
    } 
  }
  
  private static final void initListener$lambda$5(DeviceManage7402Activity paramDeviceManage7402Activity, View paramView) {
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN || AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_NOT_LOGIN) {
      CustomDialog.build().setMaskColor(paramDeviceManage7402Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage7402Activity$initListener$5$1(R.layout.dialog_tip_2)).show();
      return;
    } 
    ExtensionsKt.showMenuTipDialog$default((Context)paramDeviceManage7402Activity, null, 1, null);
  }
  
  private static final void initListener$lambda$6(View paramView) {
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_1400();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
  }
  
  private static final void initListener$lambda$7(DeviceManage7402Activity paramDeviceManage7402Activity, View paramView) {
    CustomDialog.build().setMaskColor(paramDeviceManage7402Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage7402Activity$initListener$7$1(R.layout.dialog_tip)).show();
  }
  
  private static final void onEvent$lambda$0(String paramString1, String paramString2, DeviceManage7402Activity paramDeviceManage7402Activity) {
    Intrinsics.checkNotNull(paramString1);
    if (StringsKt.contains$default(paramString1, paramString2 + "14", false, 2, null)) {
      BleTool bleTool2 = BleTool.INSTANCE;
      String str3 = paramString1.substring(22, 26);
      Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
      int i = Integer.parseInt(bleTool2.getRealData(str3));
      bleTool2 = BleTool.INSTANCE;
      paramString1 = paramString1.substring(18, 22);
      Intrinsics.checkNotNullExpressionValue(paramString1, "substring(...)");
      paramDeviceManage7402Activity.backShiftTimes = i + Integer.parseInt(bleTool2.getRealData(paramString1)) * 65536;
      ((Act7402DeviceManageBinding)paramDeviceManage7402Activity.getBinding()).tv7402ShiftTimes.setText(String.valueOf(paramDeviceManage7402Activity.backShiftTimes));
      BleTool bleTool1 = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_0900();
      BleTool.sendInstruct$default(bleTool1, str2 + str1, null, null, 6, null);
    } 
  }
  
  public void initData() {
    ((Act7402DeviceManageBinding)getBinding()).include2.tvTitle.setText(getString(R.string.firmware_management));
    TextView textView = ((Act7402DeviceManageBinding)getBinding()).tv7402Speed;
    int i = DeviceConfig2501.INSTANCE.getSpeed();
    textView.setText(i + "S");
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2501.INSTANCE.getC_1400();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
  }
  
  public void initListener() {
    ((Act7402DeviceManageBinding)getBinding()).include2.ivBack.setOnClickListener(new DeviceManage7402Activity$$ExternalSyntheticLambda1(this));
    ((Act7402DeviceManageBinding)getBinding()).deviceInstructions.setOnClickListener(new DeviceManage7402Activity$$ExternalSyntheticLambda2(this));
    ((Act7402DeviceManageBinding)getBinding()).clAlterDevicePwd.setOnClickListener(new DeviceManage7402Activity$$ExternalSyntheticLambda3(this));
    ((Act7402DeviceManageBinding)getBinding()).clDeviceUpdate.setOnClickListener(new DeviceManage7402Activity$$ExternalSyntheticLambda4(this));
    ClickUtils.applySingleDebouncing((View)((Act7402DeviceManageBinding)getBinding()).clShifterDeviceUpdate, 500L, new DeviceManage7402Activity$$ExternalSyntheticLambda5(this));
    ClickUtils.applySingleDebouncing((View)((Act7402DeviceManageBinding)getBinding()).ivRefreshTimes, 1000L, new DeviceManage7402Activity$$ExternalSyntheticLambda6());
    ClickUtils.applySingleDebouncing((View)((Act7402DeviceManageBinding)getBinding()).clReset, 1000L, new DeviceManage7402Activity$$ExternalSyntheticLambda7(this));
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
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
  
  protected void onDestroy() {
    EventBus.getDefault().unregister(this);
    super.onDestroy();
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onEvent(BleAnswerEvent paramBleAnswerEvent) {
    Intrinsics.checkNotNullParameter(paramBleAnswerEvent, "event");
    if (Intrinsics.areEqual(paramBleAnswerEvent.title, "notify")) {
      Log.e(getClass().getName(), paramBleAnswerEvent.content);
      runOnUiThread(new DeviceManage7402Activity$$ExternalSyntheticLambda0(paramBleAnswerEvent.content, InstructChar.getANSWER_HEAD_2501(), this));
    } 
  }
  
  public final void saveEquipmentData(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "speed");
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    HashMap<Object, Object> hashMap2 = hashMap1;
    BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
    Intrinsics.checkNotNull(bleDevice);
    hashMap2.put("snNumber", bleDevice.getName());
    hashMap2.put("quickSeparation", paramString);
    RetrofitManager.INSTANCE.getService().saveEquipmentData(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage7402Activity$saveEquipmentData$1(this));
  }
  
  public final void updatePassword(String paramString1, String paramString2) {
    Intrinsics.checkNotNullParameter(paramString1, "oldPwd");
    Intrinsics.checkNotNullParameter(paramString2, "newPwd");
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    HashMap<Object, Object> hashMap2 = hashMap1;
    BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
    Intrinsics.checkNotNull(bleDevice);
    hashMap2.put("snNumber", bleDevice.getName());
    hashMap2.put("oldPassword", paramString1);
    hashMap2.put("newPassword", paramString2);
    RetrofitManager.INSTANCE.getService().updatePassword(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage7402Activity$updatePassword$1(paramString2));
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_7402/DeviceManage7402Activity$getSoftRollVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage7402Activity$getSoftRollVersion$1 extends RxSubscriber<DeviceCheckUpdateBean> {
    final DeviceManage7402Activity this$0;
    
    DeviceManage7402Activity$getSoftRollVersion$1() {
      super((Context)param1DeviceManage7402Activity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DeviceCheckUpdateBean param1DeviceCheckUpdateBean) {
      if (param1DeviceCheckUpdateBean != null) {
        DeviceManage7402Activity deviceManage7402Activity = DeviceManage7402Activity.this;
        if (param1DeviceCheckUpdateBean.code == 200)
          if (param1DeviceCheckUpdateBean.data == null) {
            (DeviceManage7402Activity.access$getBinding(deviceManage7402Activity)).tvNew.setVisibility(8);
          } else {
            (DeviceManage7402Activity.access$getBinding(deviceManage7402Activity)).tvNew.setVisibility(0);
            deviceManage7402Activity.updateContent = param1DeviceCheckUpdateBean.data.content;
            deviceManage7402Activity.downUrl = param1DeviceCheckUpdateBean.data.downUrl;
            deviceManage7402Activity.updateType = param1DeviceCheckUpdateBean.data.updateType;
            deviceManage7402Activity.newVersion = param1DeviceCheckUpdateBean.data.version;
          }  
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_7402/DeviceManage7402Activity$initListener$3$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage7402Activity$initListener$3$1 extends OnBindView<CustomDialog> {
    final DeviceManage7402Activity this$0;
    
    DeviceManage7402Activity$initListener$3$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(Ref.ObjectRef param1ObjectRef, DeviceManage7402Activity param1DeviceManage7402Activity, CustomDialog param1CustomDialog, View param1View) {
      if (((String)param1ObjectRef.element).length() == 3) {
        param1DeviceManage7402Activity.updatePassword(BleTool.INSTANCE.getPassword(), (String)param1ObjectRef.element);
        if (param1CustomDialog != null)
          param1CustomDialog.dismiss(); 
      } 
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage7402Activity deviceManage7402Activity = DeviceManage7402Activity.this;
      VerificationCodeInputView verificationCodeInputView = (VerificationCodeInputView)param1View.findViewById(R.id.mCodeView);
      ((TextView)param1View.findViewById(R.id.dialog_title)).setText(deviceManage7402Activity.getString(R.string.new_device_password));
      Ref.ObjectRef<String> objectRef = new Ref.ObjectRef();
      objectRef.element = "";
      verificationCodeInputView.setOnInputListener(new DeviceManage7402Activity$initListener$3$1$onBind$1$1(deviceManage7402Activity));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceManage7402Activity$initListener$3$1$$ExternalSyntheticLambda0(objectRef, deviceManage7402Activity, param1CustomDialog));
    }
    
    @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/detail_7402/DeviceManage7402Activity$initListener$3$1$onBind$1$1", "Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;", "onComplete", "", "code", "", "onInput", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceManage7402Activity$initListener$3$1$onBind$1$1 implements VerificationCodeInputView.OnInputListener {
      final Ref.ObjectRef<String> $password;
      
      final DeviceManage7402Activity this$0;
      
      DeviceManage7402Activity$initListener$3$1$onBind$1$1(DeviceManage7402Activity param1DeviceManage7402Activity) {}
      
      public void onComplete(String param1String) {
        Intrinsics.checkNotNullParameter(param1String, "code");
        this.$password.element = param1String;
        KeyboardUtils.hideSoftInput((Activity)DeviceManage7402Activity.this);
      }
      
      public void onInput() {}
    }
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/detail_7402/DeviceManage7402Activity$initListener$3$1$onBind$1$1", "Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;", "onComplete", "", "code", "", "onInput", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage7402Activity$initListener$3$1$onBind$1$1 implements VerificationCodeInputView.OnInputListener {
    final Ref.ObjectRef<String> $password;
    
    final DeviceManage7402Activity this$0;
    
    DeviceManage7402Activity$initListener$3$1$onBind$1$1(DeviceManage7402Activity param1DeviceManage7402Activity) {}
    
    public void onComplete(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "code");
      this.$password.element = param1String;
      KeyboardUtils.hideSoftInput((Activity)DeviceManage7402Activity.this);
    }
    
    public void onInput() {}
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_7402/DeviceManage7402Activity$initListener$5$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage7402Activity$initListener$5$1 extends OnBindView<CustomDialog> {
    final DeviceManage7402Activity this$0;
    
    DeviceManage7402Activity$initListener$5$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(DeviceManage7402Activity param1DeviceManage7402Activity, CustomDialog param1CustomDialog, View param1View) {
      ExtensionsKt.startActivity((Context)param1DeviceManage7402Activity, SearchShifterActivity.class);
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage7402Activity deviceManage7402Activity = DeviceManage7402Activity.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(deviceManage7402Activity.getString(R.string.wake_up_to_enter_bluetooth_mode));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceManage7402Activity$initListener$5$1$$ExternalSyntheticLambda0(deviceManage7402Activity, param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_7402/DeviceManage7402Activity$initListener$7$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage7402Activity$initListener$7$1 extends OnBindView<CustomDialog> {
    final DeviceManage7402Activity this$0;
    
    DeviceManage7402Activity$initListener$7$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_1900();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage7402Activity deviceManage7402Activity = DeviceManage7402Activity.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(deviceManage7402Activity.getString(R.string.fine_tuning_reset_hint));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage7402Activity$initListener$7$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage7402Activity$initListener$7$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_7402/DeviceManage7402Activity$saveEquipmentData$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage7402Activity$saveEquipmentData$1 extends RxSubscriber<BaseBean> {
    DeviceManage7402Activity$saveEquipmentData$1(DeviceManage7402Activity param1DeviceManage7402Activity) {
      super((Context)param1DeviceManage7402Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {}
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_7402/DeviceManage7402Activity$updatePassword$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage7402Activity$updatePassword$1 extends RxSubscriber<BaseBean> {
    final String $newPwd;
    
    final DeviceManage7402Activity this$0;
    
    DeviceManage7402Activity$updatePassword$1(String param1String) {
      super((Context)param1DeviceManage7402Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        String str2;
        String str1 = this.$newPwd;
        DeviceManage7402Activity deviceManage7402Activity = DeviceManage7402Activity.this;
        if (param1BaseBean.code == 200) {
          str2 = str1;
          String str3 = "";
          for (byte b = 0; b < str2.length(); b++) {
            String str = Integer.toString(str2.charAt(b), CharsKt.checkRadix(16));
            Intrinsics.checkNotNullExpressionValue(str, "toString(...)");
            str3 = str3 + str;
          } 
          EventBus.getDefault().post(new PasswordEvent(str1));
          BleTool bleTool = BleTool.INSTANCE;
          str2 = InstructChar.getSEND_HEAD_2501();
          String str4 = Command_2501.INSTANCE.getC_1703();
          BleTool.sendInstruct$default(bleTool, str2 + str4 + str3, null, null, 6, null);
        } else {
          Context context = (Context)str2;
          str1 = str2.getString(R.string.fail);
          Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
          ExtensionsKt.showToast(context, str1);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_7402\DeviceManage7402Activity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */