package com.ltwoo.estep.module.device.detail_2402;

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
import com.ltwoo.estep.databinding.Act2402DeviceManageBinding;
import com.ltwoo.estep.module.device.detail_2501.event.PasswordEvent;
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

@Metadata(d1 = {"\0000\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\004\n\002\020\b\n\002\b\002\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\013\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\r\032\0020\016H\026J\020\020\017\032\0020\0162\006\020\020\032\0020\021H\007J\b\020\022\032\0020\016H\026J\b\020\023\032\0020\016H\026J\020\020\024\032\0020\0162\006\020\025\032\0020\006H\002J\016\020\026\032\0020\0162\006\020\027\032\0020\006J\026\020\030\032\0020\0162\006\020\031\032\0020\0062\006\020\032\032\0020\006J\b\020\033\032\0020\016H\024R\016\020\005\032\0020\006X\016¢\006\002\n\000R\016\020\007\032\0020\006X\016¢\006\002\n\000R\016\020\b\032\0020\006X\016¢\006\002\n\000R\016\020\t\032\0020\006X\016¢\006\002\n\000R\016\020\n\032\0020\013X\016¢\006\002\n\000R\016\020\f\032\0020\013X\016¢\006\002\n\000¨\006\034"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2402/DeviceManage2402Activity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/Act2402DeviceManageBinding;", "<init>", "()V", "updateContent", "", "downUrl", "newVersion", "oldVersion", "updateType", "", "frontShiftTimes", "initData", "", "onEvent", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "initView", "initListener", "getSoftRollVersion", "snNumber", "saveEquipmentData", "speed", "updatePassword", "oldPwd", "newPwd", "onDestroy", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class DeviceManage2402Activity extends BaseBindingActivity<Act2402DeviceManageBinding> {
  private String downUrl = "";
  
  private int frontShiftTimes;
  
  private String newVersion = "";
  
  private String oldVersion = "";
  
  private String updateContent = "";
  
  private int updateType;
  
  private final void getSoftRollVersion(String paramString) {
    if (Intrinsics.areEqual(this.oldVersion, ""))
      return; 
    RetrofitManager.INSTANCE.getService().getSoftRollVersion(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", paramString), TuplesKt.to("srVersion", this.oldVersion) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage2402Activity$getSoftRollVersion$1());
  }
  
  private static final void initListener$lambda$1(DeviceManage2402Activity paramDeviceManage2402Activity, View paramView) {
    paramDeviceManage2402Activity.finish();
  }
  
  private static final void initListener$lambda$2(DeviceManage2402Activity paramDeviceManage2402Activity, View paramView) {
    AppConfig.AppStateEnum appStateEnum = AppConfig.getAppState();
    int i = WhenMappings.$EnumSwitchMapping$0[appStateEnum.ordinal()];
    if (i != 1 && i != 2) {
      if (i == 3 || i == 4) {
        ExtensionsKt.showMenuTipDialog$default((Context)paramDeviceManage2402Activity, null, 1, null);
        return;
      } 
      throw new NoWhenBranchMatchedException();
    } 
    paramDeviceManage2402Activity.startActivity((new Intent((Context)paramDeviceManage2402Activity, WebViewActivity.class)).putExtra("title", paramDeviceManage2402Activity.getString(R.string.instructions)).putExtra("url", AppConfig.getManual_html_url()));
  }
  
  private static final void initListener$lambda$3(DeviceManage2402Activity paramDeviceManage2402Activity, View paramView) {
    AppConfig.AppStateEnum appStateEnum = AppConfig.getAppState();
    int i = WhenMappings.$EnumSwitchMapping$0[appStateEnum.ordinal()];
    if (i != 1) {
      if (i != 2) {
        ExtensionsKt.showMenuTipDialog$default((Context)paramDeviceManage2402Activity, null, 1, null);
      } else {
        ExtensionsKt.showMenuTipDialog((Context)paramDeviceManage2402Activity, TipEnum.NOT_LOGIN);
      } 
    } else {
      CustomDialog.build().setMaskColor(paramDeviceManage2402Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2402Activity$initListener$3$1(R.layout.dialog_input_password)).show();
    } 
  }
  
  private static final void initListener$lambda$4(DeviceManage2402Activity paramDeviceManage2402Activity, View paramView) {
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN && BleTool.INSTANCE.isBind()) {
      paramDeviceManage2402Activity.startActivity((new Intent((Context)paramDeviceManage2402Activity, RDUpdateInfoActivity.class)).putExtra("updateContent", paramDeviceManage2402Activity.updateContent).putExtra("downUrl", paramDeviceManage2402Activity.downUrl).putExtra("updateType", paramDeviceManage2402Activity.updateType).putExtra("oldVersion", paramDeviceManage2402Activity.oldVersion).putExtra("newVersion", paramDeviceManage2402Activity.newVersion));
    } else {
      ExtensionsKt.showMenuTipDialog((Context)paramDeviceManage2402Activity, TipEnum.NOT_LOGIN);
    } 
  }
  
  private static final void initListener$lambda$5(View paramView) {
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_1500();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
  }
  
  private static final void initListener$lambda$6(DeviceManage2402Activity paramDeviceManage2402Activity, View paramView) {
    CustomDialog.build().setMaskColor(paramDeviceManage2402Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2402Activity$initListener$6$1(R.layout.dialog_tip)).show();
  }
  
  private static final void initListener$lambda$7(DeviceManage2402Activity paramDeviceManage2402Activity, View paramView) {
    String str;
    if (((Act2402DeviceManageBinding)paramDeviceManage2402Activity.getBinding()).sbOneTouch.isChecked()) {
      ((Act2402DeviceManageBinding)paramDeviceManage2402Activity.getBinding()).sbOneTouch.setCheckedNoEvent(true);
      ((Act2402DeviceManageBinding)paramDeviceManage2402Activity.getBinding()).sbOneTouch.setThumbDrawableRes(R.drawable.switch_thumb);
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      str = Command_2501.INSTANCE.getC_1B0101();
      BleTool.sendInstruct$default(bleTool, str1 + str, null, null, 6, null);
    } else {
      ((Act2402DeviceManageBinding)str.getBinding()).sbOneTouch.setCheckedNoEvent(false);
      ((Act2402DeviceManageBinding)str.getBinding()).sbOneTouch.setThumbDrawableRes(R.drawable.switch_thumb_2);
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_1B0100();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    } 
  }
  
  private static final void onEvent$lambda$0(String paramString1, DeviceManage2402Activity paramDeviceManage2402Activity, String paramString2) {
    Intrinsics.checkNotNull(paramString1);
    String str = paramString1.substring(14, 16);
    Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
    if (Intrinsics.areEqual(str, "11")) {
      paramString1 = paramString1.substring(28, 30);
      Intrinsics.checkNotNullExpressionValue(paramString1, "substring(...)");
      if (Intrinsics.areEqual(paramString1, "00")) {
        ((Act2402DeviceManageBinding)paramDeviceManage2402Activity.getBinding()).sbOneTouch.setCheckedNoEvent(false);
        ((Act2402DeviceManageBinding)paramDeviceManage2402Activity.getBinding()).sbOneTouch.setThumbDrawableRes(R.drawable.switch_thumb_2);
      } else {
        ((Act2402DeviceManageBinding)paramDeviceManage2402Activity.getBinding()).sbOneTouch.setCheckedNoEvent(true);
        ((Act2402DeviceManageBinding)paramDeviceManage2402Activity.getBinding()).sbOneTouch.setThumbDrawableRes(R.drawable.switch_thumb);
      } 
    } else if (StringsKt.contains$default(paramString1, paramString2 + "15", false, 2, null)) {
      BleTool bleTool = BleTool.INSTANCE;
      str = paramString1.substring(22, 26);
      Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
      int i = Integer.parseInt(bleTool.getRealData(str));
      bleTool = BleTool.INSTANCE;
      paramString1 = paramString1.substring(18, 22);
      Intrinsics.checkNotNullExpressionValue(paramString1, "substring(...)");
      paramDeviceManage2402Activity.frontShiftTimes = i + Integer.parseInt(bleTool.getRealData(paramString1)) * 65536;
      ((Act2402DeviceManageBinding)paramDeviceManage2402Activity.getBinding()).tv2501ShiftTimes.setText(String.valueOf(paramDeviceManage2402Activity.frontShiftTimes));
      bleTool = BleTool.INSTANCE;
      paramString1 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_1100();
      BleTool.sendInstruct$default(bleTool, paramString1 + str1, null, null, 6, null);
    } 
  }
  
  public void initData() {
    ((Act2402DeviceManageBinding)getBinding()).include2.tvTitle.setText(getString(R.string.firmware_management));
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_1500();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
  }
  
  public void initListener() {
    ((Act2402DeviceManageBinding)getBinding()).include2.ivBack.setOnClickListener(new DeviceManage2402Activity$$ExternalSyntheticLambda0(this));
    ((Act2402DeviceManageBinding)getBinding()).deviceInstructions.setOnClickListener(new DeviceManage2402Activity$$ExternalSyntheticLambda1(this));
    ((Act2402DeviceManageBinding)getBinding()).clAlterDevicePwd.setOnClickListener(new DeviceManage2402Activity$$ExternalSyntheticLambda2(this));
    ((Act2402DeviceManageBinding)getBinding()).clDeviceUpdate.setOnClickListener(new DeviceManage2402Activity$$ExternalSyntheticLambda3(this));
    ClickUtils.applySingleDebouncing((View)((Act2402DeviceManageBinding)getBinding()).ivRefreshTimes, 1000L, new DeviceManage2402Activity$$ExternalSyntheticLambda4());
    ClickUtils.applySingleDebouncing((View)((Act2402DeviceManageBinding)getBinding()).clReset, 1000L, new DeviceManage2402Activity$$ExternalSyntheticLambda5(this));
    ClickUtils.applySingleDebouncing((View)((Act2402DeviceManageBinding)getBinding()).sbOneTouch, 500L, new DeviceManage2402Activity$$ExternalSyntheticLambda6(this));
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
      runOnUiThread(new DeviceManage2402Activity$$ExternalSyntheticLambda7(paramBleAnswerEvent.content, this, InstructChar.getANSWER_HEAD_2501()));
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
    RetrofitManager.INSTANCE.getService().saveEquipmentData(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage2402Activity$saveEquipmentData$1(this));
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
    RetrofitManager.INSTANCE.getService().updatePassword(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage2402Activity$updatePassword$1(paramString2));
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2402/DeviceManage2402Activity$getSoftRollVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2402Activity$getSoftRollVersion$1 extends RxSubscriber<DeviceCheckUpdateBean> {
    final DeviceManage2402Activity this$0;
    
    DeviceManage2402Activity$getSoftRollVersion$1() {
      super((Context)param1DeviceManage2402Activity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DeviceCheckUpdateBean param1DeviceCheckUpdateBean) {
      if (param1DeviceCheckUpdateBean != null) {
        DeviceManage2402Activity deviceManage2402Activity = DeviceManage2402Activity.this;
        if (param1DeviceCheckUpdateBean.code == 200)
          if (param1DeviceCheckUpdateBean.data == null) {
            (DeviceManage2402Activity.access$getBinding(deviceManage2402Activity)).tvNew.setVisibility(8);
          } else {
            (DeviceManage2402Activity.access$getBinding(deviceManage2402Activity)).tvNew.setVisibility(0);
            deviceManage2402Activity.updateContent = param1DeviceCheckUpdateBean.data.content;
            deviceManage2402Activity.downUrl = param1DeviceCheckUpdateBean.data.downUrl;
            deviceManage2402Activity.updateType = param1DeviceCheckUpdateBean.data.updateType;
            deviceManage2402Activity.newVersion = param1DeviceCheckUpdateBean.data.version;
          }  
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2402/DeviceManage2402Activity$initListener$3$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2402Activity$initListener$3$1 extends OnBindView<CustomDialog> {
    final DeviceManage2402Activity this$0;
    
    DeviceManage2402Activity$initListener$3$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(Ref.ObjectRef param1ObjectRef, DeviceManage2402Activity param1DeviceManage2402Activity, CustomDialog param1CustomDialog, View param1View) {
      if (((String)param1ObjectRef.element).length() == 3) {
        param1DeviceManage2402Activity.updatePassword(BleTool.INSTANCE.getPassword(), (String)param1ObjectRef.element);
        if (param1CustomDialog != null)
          param1CustomDialog.dismiss(); 
      } 
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage2402Activity deviceManage2402Activity = DeviceManage2402Activity.this;
      VerificationCodeInputView verificationCodeInputView = (VerificationCodeInputView)param1View.findViewById(R.id.mCodeView);
      ((TextView)param1View.findViewById(R.id.dialog_title)).setText(deviceManage2402Activity.getString(R.string.new_device_password));
      Ref.ObjectRef<String> objectRef = new Ref.ObjectRef();
      objectRef.element = "";
      verificationCodeInputView.setOnInputListener(new DeviceManage2402Activity$initListener$3$1$onBind$1$1(deviceManage2402Activity));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceManage2402Activity$initListener$3$1$$ExternalSyntheticLambda0(objectRef, deviceManage2402Activity, param1CustomDialog));
    }
    
    @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/detail_2402/DeviceManage2402Activity$initListener$3$1$onBind$1$1", "Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;", "onComplete", "", "code", "", "onInput", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceManage2402Activity$initListener$3$1$onBind$1$1 implements VerificationCodeInputView.OnInputListener {
      final Ref.ObjectRef<String> $password;
      
      final DeviceManage2402Activity this$0;
      
      DeviceManage2402Activity$initListener$3$1$onBind$1$1(DeviceManage2402Activity param1DeviceManage2402Activity) {}
      
      public void onComplete(String param1String) {
        Intrinsics.checkNotNullParameter(param1String, "code");
        this.$password.element = param1String;
        KeyboardUtils.hideSoftInput((Activity)DeviceManage2402Activity.this);
      }
      
      public void onInput() {}
    }
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/detail_2402/DeviceManage2402Activity$initListener$3$1$onBind$1$1", "Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;", "onComplete", "", "code", "", "onInput", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2402Activity$initListener$3$1$onBind$1$1 implements VerificationCodeInputView.OnInputListener {
    final Ref.ObjectRef<String> $password;
    
    final DeviceManage2402Activity this$0;
    
    DeviceManage2402Activity$initListener$3$1$onBind$1$1(DeviceManage2402Activity param1DeviceManage2402Activity) {}
    
    public void onComplete(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "code");
      this.$password.element = param1String;
      KeyboardUtils.hideSoftInput((Activity)DeviceManage2402Activity.this);
    }
    
    public void onInput() {}
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2402/DeviceManage2402Activity$initListener$6$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2402Activity$initListener$6$1 extends OnBindView<CustomDialog> {
    final DeviceManage2402Activity this$0;
    
    DeviceManage2402Activity$initListener$6$1(int param1Int) {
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
      DeviceManage2402Activity deviceManage2402Activity = DeviceManage2402Activity.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(deviceManage2402Activity.getString(R.string.fine_tuning_reset_hint));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2402Activity$initListener$6$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2402Activity$initListener$6$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2402/DeviceManage2402Activity$saveEquipmentData$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2402Activity$saveEquipmentData$1 extends RxSubscriber<BaseBean> {
    DeviceManage2402Activity$saveEquipmentData$1(DeviceManage2402Activity param1DeviceManage2402Activity) {
      super((Context)param1DeviceManage2402Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {}
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2402/DeviceManage2402Activity$updatePassword$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2402Activity$updatePassword$1 extends RxSubscriber<BaseBean> {
    final String $newPwd;
    
    final DeviceManage2402Activity this$0;
    
    DeviceManage2402Activity$updatePassword$1(String param1String) {
      super((Context)param1DeviceManage2402Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        BleTool bleTool;
        String str = this.$newPwd;
        DeviceManage2402Activity deviceManage2402Activity = DeviceManage2402Activity.this;
        if (param1BaseBean.code == 200) {
          String str2 = str;
          String str1 = "";
          for (byte b = 0; b < str2.length(); b++) {
            String str4 = Integer.toString(str2.charAt(b), CharsKt.checkRadix(16));
            Intrinsics.checkNotNullExpressionValue(str4, "toString(...)");
            str1 = str1 + str4;
          } 
          EventBus.getDefault().post(new PasswordEvent(str));
          bleTool = BleTool.INSTANCE;
          String str3 = InstructChar.getSEND_HEAD_2501();
          str = Command_2501.INSTANCE.getC_1703();
          BleTool.sendInstruct$default(bleTool, str3 + str + str1, null, null, 6, null);
        } else {
          Context context = (Context)bleTool;
          str = bleTool.getString(R.string.fail);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context, str);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2402\DeviceManage2402Activity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */