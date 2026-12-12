package com.ltwoo.estep.module.device.detail_2202;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.util.Log;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import com.aigestudio.wheelpicker.WheelPicker;
import com.blankj.utilcode.util.ActivityUtils;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.KeyboardUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.clj.fastble.callback.BleWriteCallback;
import com.clj.fastble.data.BleDevice;
import com.clj.fastble.exception.BleException;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.BaseDialog;
import com.kongzue.dialogx.interfaces.DialogLifecycleCallback;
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
import com.ltwoo.estep.databinding.Act2202DeviceManageBinding;
import com.ltwoo.estep.module.device.detail_2501.DeviceConfig2501;
import com.ltwoo.estep.module.device.detail_2501.event.PasswordEvent;
import com.ltwoo.estep.module.device.detail_2501.manage.SearchShifterActivity;
import com.ltwoo.estep.module.dfu.RDUpdateInfoActivity;
import com.ltwoo.estep.module.main.WebViewActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.utils.TipEnum;
import com.wynsbin.vciv.VerificationCodeInputView;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.CharsKt;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\0000\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\005\n\002\020\b\n\002\b\006\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\013\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\022\032\0020\023H\026J\020\020\024\032\0020\0232\006\020\025\032\0020\026H\007J\b\020\027\032\0020\023H\026J\b\020\030\032\0020\023H\026J\020\020\031\032\0020\0232\006\020\032\032\0020\006H\002J\016\020\033\032\0020\0232\006\020\034\032\0020\006J\026\020\035\032\0020\0232\006\020\036\032\0020\0062\006\020\037\032\0020\006J\b\020 \032\0020\023H\024R\016\020\005\032\0020\006X\016¢\006\002\n\000R\016\020\007\032\0020\006X\016¢\006\002\n\000R\016\020\b\032\0020\006X\016¢\006\002\n\000R\016\020\t\032\0020\006X\016¢\006\002\n\000R\016\020\n\032\0020\006X\016¢\006\002\n\000R\016\020\013\032\0020\fX\016¢\006\002\n\000R\016\020\r\032\0020\fX\016¢\006\002\n\000R\016\020\016\032\0020\fX\016¢\006\002\n\000R\016\020\017\032\0020\fX\016¢\006\002\n\000R\016\020\020\032\0020\006X\016¢\006\002\n\000R\016\020\021\032\0020\006X\016¢\006\002\n\000¨\006!"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;", "<init>", "()V", "updateContent", "", "downUrl", "newVersion", "oldVersion", "childVersion", "updateType", "", "upgradeCategory", "backShiftTimes", "frontShiftTimes", "shift_level", "shift_speed", "initData", "", "onEvent", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "initView", "initListener", "getSoftRollTwoVersion", "snNumber", "saveEquipmentData", "speed", "updatePassword", "oldPwd", "newPwd", "onDestroy", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class DeviceManage2202Activity extends BaseBindingActivity<Act2202DeviceManageBinding> {
  private int backShiftTimes;
  
  private String childVersion = "";
  
  private String downUrl = "";
  
  private int frontShiftTimes;
  
  private String newVersion = "";
  
  private String oldVersion = "";
  
  private String shift_level = "";
  
  private String shift_speed = "";
  
  private String updateContent = "";
  
  private int updateType;
  
  private int upgradeCategory;
  
  private final void getSoftRollTwoVersion(String paramString) {
    RetrofitManager.INSTANCE.getService().getSoftRollTwoVersion(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", paramString) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage2202Activity$getSoftRollTwoVersion$1());
  }
  
  private static final void initListener$lambda$1(DeviceManage2202Activity paramDeviceManage2202Activity, View paramView) {
    paramDeviceManage2202Activity.finish();
  }
  
  private static final void initListener$lambda$2(DeviceManage2202Activity paramDeviceManage2202Activity, View paramView) {
    AppConfig.AppStateEnum appStateEnum = AppConfig.getAppState();
    int i = WhenMappings.$EnumSwitchMapping$0[appStateEnum.ordinal()];
    if (i != 1 && i != 2) {
      if (i == 3 || i == 4) {
        ExtensionsKt.showMenuTipDialog$default((Context)paramDeviceManage2202Activity, null, 1, null);
        return;
      } 
      throw new NoWhenBranchMatchedException();
    } 
    paramDeviceManage2202Activity.startActivity((new Intent((Context)paramDeviceManage2202Activity, WebViewActivity.class)).putExtra("title", paramDeviceManage2202Activity.getString(R.string.instructions)).putExtra("url", AppConfig.getManual_html_url()));
  }
  
  private static final void initListener$lambda$3(DeviceManage2202Activity paramDeviceManage2202Activity, View paramView) {
    AppConfig.AppStateEnum appStateEnum = AppConfig.getAppState();
    int i = WhenMappings.$EnumSwitchMapping$0[appStateEnum.ordinal()];
    if (i != 1) {
      if (i != 2) {
        ExtensionsKt.showMenuTipDialog$default((Context)paramDeviceManage2202Activity, null, 1, null);
      } else {
        ExtensionsKt.showMenuTipDialog((Context)paramDeviceManage2202Activity, TipEnum.NOT_LOGIN);
      } 
    } else {
      CustomDialog.build().setMaskColor(paramDeviceManage2202Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2202Activity$initListener$3$1(R.layout.dialog_input_password)).show();
    } 
  }
  
  private static final void initListener$lambda$4(DeviceManage2202Activity paramDeviceManage2202Activity, View paramView) {
    ArrayList<String> arrayList = new ArrayList();
    for (byte b = 10; b < 13; b++)
      arrayList.add(b + "S"); 
    CustomDialog.build().setMaskColor(paramDeviceManage2202Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2202Activity$initListener$4$1(paramDeviceManage2202Activity, R.layout.dialog_menu)).setDialogLifecycleCallback(new DeviceManage2202Activity$initListener$4$2(arrayList)).show();
  }
  
  private static final void initListener$lambda$5(DeviceManage2202Activity paramDeviceManage2202Activity, View paramView) {
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN && BleTool.INSTANCE.isBind()) {
      paramDeviceManage2202Activity.startActivity((new Intent((Context)paramDeviceManage2202Activity, RDUpdateInfoActivity.class)).putExtra("updateContent", paramDeviceManage2202Activity.updateContent).putExtra("downUrl", paramDeviceManage2202Activity.downUrl).putExtra("updateType", paramDeviceManage2202Activity.updateType).putExtra("oldVersion", paramDeviceManage2202Activity.oldVersion).putExtra("newVersion", paramDeviceManage2202Activity.newVersion).putExtra("childVersion", paramDeviceManage2202Activity.childVersion).putExtra("upgradeCategory", paramDeviceManage2202Activity.upgradeCategory));
    } else {
      ExtensionsKt.showMenuTipDialog((Context)paramDeviceManage2202Activity, TipEnum.NOT_LOGIN);
    } 
  }
  
  private static final void initListener$lambda$6(DeviceManage2202Activity paramDeviceManage2202Activity, View paramView) {
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN || AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_NOT_LOGIN) {
      CustomDialog.build().setMaskColor(paramDeviceManage2202Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2202Activity$initListener$6$1(R.layout.dialog_tip_2)).show();
      return;
    } 
    ExtensionsKt.showMenuTipDialog$default((Context)paramDeviceManage2202Activity, null, 1, null);
  }
  
  private static final void initListener$lambda$7(View paramView) {
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2501.INSTANCE.getC_1400();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
  }
  
  private static final void initListener$lambda$8(DeviceManage2202Activity paramDeviceManage2202Activity, View paramView) {
    CustomDialog.build().setMaskColor(paramDeviceManage2202Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2202Activity$initListener$8$1(R.layout.dialog_tip)).show();
  }
  
  private static final void initListener$lambda$9(DeviceManage2202Activity paramDeviceManage2202Activity, View paramView) {
    ArrayList<String> arrayList = CollectionsKt.arrayListOf((Object[])new String[] { paramDeviceManage2202Activity.getString(R.string.no_limit), paramDeviceManage2202Activity.getString(R.string.txt_1_gears), paramDeviceManage2202Activity.getString(R.string.txt_2_gears), paramDeviceManage2202Activity.getString(R.string.txt_3_gears) });
    CustomDialog.build().setMaskColor(paramDeviceManage2202Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2202Activity$initListener$9$1(arrayList, R.layout.dialog_speed_2201)).setDialogLifecycleCallback(new DeviceManage2202Activity$initListener$9$2(paramDeviceManage2202Activity)).show();
  }
  
  private static final void onEvent$lambda$0(String paramString1, String paramString2, DeviceManage2202Activity paramDeviceManage2202Activity) {
    Intrinsics.checkNotNull(paramString1);
    String str = paramString1;
    if (StringsKt.contains$default(str, paramString2 + "09", false, 2, null)) {
      paramString2 = paramString1.substring(36, 38);
      Intrinsics.checkNotNullExpressionValue(paramString2, "substring(...)");
      paramDeviceManage2202Activity.shift_level = paramString2;
      paramString1 = paramString1.substring(38, 40);
      Intrinsics.checkNotNullExpressionValue(paramString1, "substring(...)");
      paramDeviceManage2202Activity.shift_speed = paramString1;
      paramString1 = paramDeviceManage2202Activity.shift_level;
      switch (paramString1.hashCode()) {
        default:
          paramString1 = "";
          break;
        case 1538:
          if (paramString1.equals("02")) {
            paramString1 = paramDeviceManage2202Activity.getString(R.string.high_txt);
            break;
          } 
        case 1537:
          if (paramString1.equals("01")) {
            paramString1 = paramDeviceManage2202Activity.getString(R.string.middle_txt);
            break;
          } 
        case 1536:
          if (paramString1.equals("00")) {
            paramString1 = paramDeviceManage2202Activity.getString(R.string.low_txt);
            break;
          } 
      } 
      Intrinsics.checkNotNull(paramString1);
      ((Act2202DeviceManageBinding)paramDeviceManage2202Activity.getBinding()).tvShiftSpeed.setText(paramString1);
    } else {
      BleTool bleTool;
      if (StringsKt.contains$default(str, paramString2 + "14", false, 2, null)) {
        bleTool = BleTool.INSTANCE;
        str = paramString1.substring(22, 26);
        Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
        int i = Integer.parseInt(bleTool.getRealData(str));
        bleTool = BleTool.INSTANCE;
        paramString1 = paramString1.substring(18, 22);
        Intrinsics.checkNotNullExpressionValue(paramString1, "substring(...)");
        paramDeviceManage2202Activity.backShiftTimes = i + Integer.parseInt(bleTool.getRealData(paramString1)) * 65536;
      } else if (StringsKt.contains$default(str, bleTool + "15", false, 2, null)) {
        bleTool = BleTool.INSTANCE;
        str = paramString1.substring(22, 26);
        Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
        int i = Integer.parseInt(bleTool.getRealData(str));
        bleTool = BleTool.INSTANCE;
        paramString1 = paramString1.substring(18, 22);
        Intrinsics.checkNotNullExpressionValue(paramString1, "substring(...)");
        paramDeviceManage2202Activity.frontShiftTimes = i + Integer.parseInt(bleTool.getRealData(paramString1)) * 65536;
        ((Act2202DeviceManageBinding)paramDeviceManage2202Activity.getBinding()).tv2202ShiftTimes.setText(String.valueOf(paramDeviceManage2202Activity.backShiftTimes + paramDeviceManage2202Activity.frontShiftTimes));
        BleTool bleTool1 = BleTool.INSTANCE;
        String str2 = InstructChar.getSEND_HEAD_2501();
        String str1 = Command_2501.INSTANCE.getC_0900();
        BleTool.sendInstruct$default(bleTool1, str2 + str1, null, null, 6, null);
      } 
    } 
  }
  
  public void initData() {
    ((Act2202DeviceManageBinding)getBinding()).include2.tvTitle.setText(getString(R.string.firmware_management));
    TextView textView = ((Act2202DeviceManageBinding)getBinding()).tv2202Speed;
    int i = DeviceConfig2501.INSTANCE.getSpeed();
    textView.setText(i + "S");
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2501.INSTANCE.getC_1400();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
  }
  
  public void initListener() {
    ((Act2202DeviceManageBinding)getBinding()).include2.ivBack.setOnClickListener(new DeviceManage2202Activity$$ExternalSyntheticLambda0(this));
    ((Act2202DeviceManageBinding)getBinding()).deviceInstructions.setOnClickListener(new DeviceManage2202Activity$$ExternalSyntheticLambda1(this));
    ((Act2202DeviceManageBinding)getBinding()).clAlterDevicePwd.setOnClickListener(new DeviceManage2202Activity$$ExternalSyntheticLambda2(this));
    ((Act2202DeviceManageBinding)getBinding()).clSpeed.setOnClickListener(new DeviceManage2202Activity$$ExternalSyntheticLambda3(this));
    ((Act2202DeviceManageBinding)getBinding()).clDeviceUpdate.setOnClickListener(new DeviceManage2202Activity$$ExternalSyntheticLambda4(this));
    ClickUtils.applySingleDebouncing((View)((Act2202DeviceManageBinding)getBinding()).clShifterDeviceUpdate, 500L, new DeviceManage2202Activity$$ExternalSyntheticLambda5(this));
    ClickUtils.applySingleDebouncing((View)((Act2202DeviceManageBinding)getBinding()).ivRefreshTimes, 1000L, new DeviceManage2202Activity$$ExternalSyntheticLambda6());
    ClickUtils.applySingleDebouncing((View)((Act2202DeviceManageBinding)getBinding()).clReset, 1000L, new DeviceManage2202Activity$$ExternalSyntheticLambda7(this));
    ClickUtils.applySingleDebouncing((View)((Act2202DeviceManageBinding)getBinding()).deviceShiftSpeed, 500L, new DeviceManage2202Activity$$ExternalSyntheticLambda8(this));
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
      getSoftRollTwoVersion(str1);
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
      runOnUiThread(new DeviceManage2202Activity$$ExternalSyntheticLambda9(paramBleAnswerEvent.content, InstructChar.getANSWER_HEAD_2501(), this));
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
    RetrofitManager.INSTANCE.getService().saveEquipmentData(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage2202Activity$saveEquipmentData$1(this));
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
    RetrofitManager.INSTANCE.getService().updatePassword(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage2202Activity$updatePassword$1(paramString2));
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$getSoftRollTwoVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2202Activity$getSoftRollTwoVersion$1 extends RxSubscriber<SoftRollTwoVersionBean> {
    final DeviceManage2202Activity this$0;
    
    DeviceManage2202Activity$getSoftRollTwoVersion$1() {
      super((Context)param1DeviceManage2202Activity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(SoftRollTwoVersionBean param1SoftRollTwoVersionBean) {
      if (param1SoftRollTwoVersionBean != null) {
        DeviceManage2202Activity deviceManage2202Activity = DeviceManage2202Activity.this;
        Integer integer = param1SoftRollTwoVersionBean.code;
        if (integer != null && integer.intValue() == 200)
          if (param1SoftRollTwoVersionBean.data == null) {
            (DeviceManage2202Activity.access$getBinding(deviceManage2202Activity)).tvNew.setVisibility(8);
          } else {
            (DeviceManage2202Activity.access$getBinding(deviceManage2202Activity)).tvNew.setVisibility(0);
            deviceManage2202Activity.updateContent = param1SoftRollTwoVersionBean.data.content;
            deviceManage2202Activity.downUrl = param1SoftRollTwoVersionBean.data.downUrl;
            deviceManage2202Activity.updateType = param1SoftRollTwoVersionBean.data.updateType.intValue();
            deviceManage2202Activity.newVersion = param1SoftRollTwoVersionBean.data.version;
            deviceManage2202Activity.childVersion = param1SoftRollTwoVersionBean.data.childVersion;
            deviceManage2202Activity.upgradeCategory = param1SoftRollTwoVersionBean.data.upgradeCategory.intValue();
          }  
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$3$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2202Activity$initListener$3$1 extends OnBindView<CustomDialog> {
    final DeviceManage2202Activity this$0;
    
    DeviceManage2202Activity$initListener$3$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(Ref.ObjectRef param1ObjectRef, DeviceManage2202Activity param1DeviceManage2202Activity, CustomDialog param1CustomDialog, View param1View) {
      if (((String)param1ObjectRef.element).length() == 3) {
        param1DeviceManage2202Activity.updatePassword(BleTool.INSTANCE.getPassword(), (String)param1ObjectRef.element);
        if (param1CustomDialog != null)
          param1CustomDialog.dismiss(); 
      } 
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage2202Activity deviceManage2202Activity = DeviceManage2202Activity.this;
      VerificationCodeInputView verificationCodeInputView = (VerificationCodeInputView)param1View.findViewById(R.id.mCodeView);
      ((TextView)param1View.findViewById(R.id.dialog_title)).setText(deviceManage2202Activity.getString(R.string.new_device_password));
      Ref.ObjectRef<String> objectRef = new Ref.ObjectRef();
      objectRef.element = "";
      verificationCodeInputView.setOnInputListener(new DeviceManage2202Activity$initListener$3$1$onBind$1$1(deviceManage2202Activity));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceManage2202Activity$initListener$3$1$$ExternalSyntheticLambda0(objectRef, deviceManage2202Activity, param1CustomDialog));
    }
    
    @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$3$1$onBind$1$1", "Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;", "onComplete", "", "code", "", "onInput", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceManage2202Activity$initListener$3$1$onBind$1$1 implements VerificationCodeInputView.OnInputListener {
      final Ref.ObjectRef<String> $password;
      
      final DeviceManage2202Activity this$0;
      
      DeviceManage2202Activity$initListener$3$1$onBind$1$1(DeviceManage2202Activity param1DeviceManage2202Activity) {}
      
      public void onComplete(String param1String) {
        Intrinsics.checkNotNullParameter(param1String, "code");
        this.$password.element = param1String;
        KeyboardUtils.hideSoftInput((Activity)DeviceManage2202Activity.this);
      }
      
      public void onInput() {}
    }
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$3$1$onBind$1$1", "Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;", "onComplete", "", "code", "", "onInput", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2202Activity$initListener$3$1$onBind$1$1 implements VerificationCodeInputView.OnInputListener {
    final Ref.ObjectRef<String> $password;
    
    final DeviceManage2202Activity this$0;
    
    DeviceManage2202Activity$initListener$3$1$onBind$1$1(DeviceManage2202Activity param1DeviceManage2202Activity) {}
    
    public void onComplete(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "code");
      this.$password.element = param1String;
      KeyboardUtils.hideSoftInput((Activity)DeviceManage2202Activity.this);
    }
    
    public void onInput() {}
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$4$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2202Activity$initListener$4$1 extends OnBindView<CustomDialog> {
    final ArrayList<String> $list;
    
    final DeviceManage2202Activity this$0;
    
    DeviceManage2202Activity$initListener$4$1(DeviceManage2202Activity param1DeviceManage2202Activity, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(ArrayList<View> param1ArrayList, WheelPicker param1WheelPicker, DeviceManage2202Activity param1DeviceManage2202Activity, CustomDialog param1CustomDialog, View param1View) {
      param1View = param1ArrayList.get(param1WheelPicker.getCurrentItemPosition());
      Intrinsics.checkNotNullExpressionValue(param1View, "get(...)");
      int i = Integer.parseInt(StringsKt.replace$default((String)param1View, "S", "", false, 4, null));
      CustomDialog.build().setMaskColor(param1DeviceManage2202Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2202Activity$initListener$4$1$onBind$1$2$1((ArrayList)param1ArrayList, param1WheelPicker, param1CustomDialog, i, R.layout.dialog_new_speed)).show();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      ArrayList<String> arrayList = this.$list;
      DeviceManage2202Activity deviceManage2202Activity = DeviceManage2202Activity.this;
      WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
      wheelPicker.setData(arrayList);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2202Activity$initListener$4$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.menu_title)).setText(deviceManage2202Activity.getString(R.string.choice_speed));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2202Activity$initListener$4$1$$ExternalSyntheticLambda1(arrayList, wheelPicker, deviceManage2202Activity, param1CustomDialog));
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\027¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$4$1$onBind$1$2$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "childDialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceManage2202Activity$initListener$4$1$onBind$1$2$1 extends OnBindView<CustomDialog> {
      final int $choiceGear;
      
      final CustomDialog $dialog;
      
      final ArrayList<String> $list;
      
      final WheelPicker $wp;
      
      final DeviceManage2202Activity this$0;
      
      DeviceManage2202Activity$initListener$4$1$onBind$1$2$1(ArrayList<String> param1ArrayList, WheelPicker param1WheelPicker, CustomDialog param1CustomDialog, int param1Int1, int param1Int2) {
        super(param1Int2);
      }
      
      private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog1, CustomDialog param1CustomDialog2, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog1);
        param1CustomDialog1.dismiss();
        Intrinsics.checkNotNull(param1CustomDialog2);
        param1CustomDialog2.dismiss();
      }
      
      private static final void onBind$lambda$2$lambda$1(int param1Int, DeviceManage2202Activity param1DeviceManage2202Activity, CustomDialog param1CustomDialog, View param1View) {
        String str1 = Integer.toHexString(param1Int);
        Intrinsics.checkNotNullExpressionValue(str1, "toHexString(...)");
        str1 = str1.toUpperCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
        str1 = "0" + str1;
        BleTool bleTool = BleTool.INSTANCE;
        String str2 = InstructChar.getSEND_HEAD_2501();
        String str3 = Command_2501.INSTANCE.getC_2001();
        BleTool.sendInstruct$default(bleTool, str2 + str3 + str1, new DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1(param1Int, param1CustomDialog), null, 4, null);
      }
      
      public void onBind(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1View);
        DeviceManage2202Activity deviceManage2202Activity = DeviceManage2202Activity.this;
        ArrayList<String> arrayList = this.$list;
        WheelPicker wheelPicker = this.$wp;
        CustomDialog customDialog = this.$dialog;
        int i = this.$choiceGear;
        TextView textView = (TextView)param1View.findViewById(R.id.tv_content);
        String str1 = deviceManage2202Activity.getString(R.string.new_speed_hint_2501_1);
        wheelPicker = (WheelPicker)arrayList.get(wheelPicker.getCurrentItemPosition());
        Intrinsics.checkNotNullExpressionValue(wheelPicker, "get(...)");
        String str2 = StringsKt.replace$default((String)wheelPicker, "S", "", false, 4, null);
        String str3 = deviceManage2202Activity.getString(R.string.new_speed_hint_2501_2);
        textView.setText(str1 + " " + str2 + " " + str3);
        ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$$ExternalSyntheticLambda0(param1CustomDialog, customDialog));
        ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$$ExternalSyntheticLambda1(i, deviceManage2202Activity, customDialog));
      }
      
      @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
      public static final class DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1 extends BleWriteCallback {
        final int $choiceGear;
        
        final CustomDialog $dialog;
        
        final DeviceManage2202Activity this$0;
        
        DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1(int param1Int, CustomDialog param1CustomDialog) {}
        
        private static final void onWriteSuccess$lambda$0(CustomDialog param1CustomDialog, DeviceManage2202Activity param1DeviceManage2202Activity) {
          Intrinsics.checkNotNull(param1CustomDialog);
          param1CustomDialog.dismiss();
          param1DeviceManage2202Activity.finish();
          ActivityUtils.finishActivity(Detail2202Activity.class);
        }
        
        public void onWriteFailure(BleException param1BleException) {}
        
        public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
          if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
            DeviceManage2202Activity.this.saveEquipmentData(String.valueOf(this.$choiceGear)); 
          ThreadUtils.runOnUiThreadDelayed(new DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1$$ExternalSyntheticLambda0(this.$dialog, DeviceManage2202Activity.this), 200L);
        }
      }
    }
    
    @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1 extends BleWriteCallback {
      final int $choiceGear;
      
      final CustomDialog $dialog;
      
      final DeviceManage2202Activity this$0;
      
      DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1(int param1Int, CustomDialog param1CustomDialog) {}
      
      private static final void onWriteSuccess$lambda$0(CustomDialog param1CustomDialog, DeviceManage2202Activity param1DeviceManage2202Activity) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
        param1DeviceManage2202Activity.finish();
        ActivityUtils.finishActivity(Detail2202Activity.class);
      }
      
      public void onWriteFailure(BleException param1BleException) {}
      
      public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
        if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
          DeviceManage2202Activity.this.saveEquipmentData(String.valueOf(this.$choiceGear)); 
        ThreadUtils.runOnUiThreadDelayed(new DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1$$ExternalSyntheticLambda0(this.$dialog, DeviceManage2202Activity.this), 200L);
      }
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\027¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$4$1$onBind$1$2$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "childDialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2202Activity$initListener$4$1$onBind$1$2$1 extends OnBindView<CustomDialog> {
    final int $choiceGear;
    
    final CustomDialog $dialog;
    
    final ArrayList<String> $list;
    
    final WheelPicker $wp;
    
    final DeviceManage2202Activity this$0;
    
    DeviceManage2202Activity$initListener$4$1$onBind$1$2$1(ArrayList<String> param1ArrayList, WheelPicker param1WheelPicker, CustomDialog param1CustomDialog, int param1Int1, int param1Int2) {
      super(param1Int2);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog1, CustomDialog param1CustomDialog2, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog1);
      param1CustomDialog1.dismiss();
      Intrinsics.checkNotNull(param1CustomDialog2);
      param1CustomDialog2.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(int param1Int, DeviceManage2202Activity param1DeviceManage2202Activity, CustomDialog param1CustomDialog, View param1View) {
      String str1 = Integer.toHexString(param1Int);
      Intrinsics.checkNotNullExpressionValue(str1, "toHexString(...)");
      str1 = str1.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
      str1 = "0" + str1;
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str3 = Command_2501.INSTANCE.getC_2001();
      BleTool.sendInstruct$default(bleTool, str2 + str3 + str1, new DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1(param1Int, param1CustomDialog), null, 4, null);
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage2202Activity deviceManage2202Activity = DeviceManage2202Activity.this;
      ArrayList<String> arrayList = this.$list;
      WheelPicker wheelPicker = this.$wp;
      CustomDialog customDialog = this.$dialog;
      int i = this.$choiceGear;
      TextView textView = (TextView)param1View.findViewById(R.id.tv_content);
      String str1 = deviceManage2202Activity.getString(R.string.new_speed_hint_2501_1);
      wheelPicker = (WheelPicker)arrayList.get(wheelPicker.getCurrentItemPosition());
      Intrinsics.checkNotNullExpressionValue(wheelPicker, "get(...)");
      String str2 = StringsKt.replace$default((String)wheelPicker, "S", "", false, 4, null);
      String str3 = deviceManage2202Activity.getString(R.string.new_speed_hint_2501_2);
      textView.setText(str1 + " " + str2 + " " + str3);
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$$ExternalSyntheticLambda0(param1CustomDialog, customDialog));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$$ExternalSyntheticLambda1(i, deviceManage2202Activity, customDialog));
    }
    
    @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1 extends BleWriteCallback {
      final int $choiceGear;
      
      final CustomDialog $dialog;
      
      final DeviceManage2202Activity this$0;
      
      DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1(int param1Int, CustomDialog param1CustomDialog) {}
      
      private static final void onWriteSuccess$lambda$0(CustomDialog param1CustomDialog, DeviceManage2202Activity param1DeviceManage2202Activity) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
        param1DeviceManage2202Activity.finish();
        ActivityUtils.finishActivity(Detail2202Activity.class);
      }
      
      public void onWriteFailure(BleException param1BleException) {}
      
      public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
        if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
          DeviceManage2202Activity.this.saveEquipmentData(String.valueOf(this.$choiceGear)); 
        ThreadUtils.runOnUiThreadDelayed(new DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1$$ExternalSyntheticLambda0(this.$dialog, DeviceManage2202Activity.this), 200L);
      }
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1 extends BleWriteCallback {
    final int $choiceGear;
    
    final CustomDialog $dialog;
    
    final DeviceManage2202Activity this$0;
    
    DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1(int param1Int, CustomDialog param1CustomDialog) {}
    
    private static final void onWriteSuccess$lambda$0(CustomDialog param1CustomDialog, DeviceManage2202Activity param1DeviceManage2202Activity) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1DeviceManage2202Activity.finish();
      ActivityUtils.finishActivity(Detail2202Activity.class);
    }
    
    public void onWriteFailure(BleException param1BleException) {}
    
    public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
      if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
        DeviceManage2202Activity.this.saveEquipmentData(String.valueOf(this.$choiceGear)); 
      ThreadUtils.runOnUiThreadDelayed(new DeviceManage2202Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1$$ExternalSyntheticLambda0(this.$dialog, DeviceManage2202Activity.this), 200L);
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$4$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onShow", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2202Activity$initListener$4$2 extends DialogLifecycleCallback<CustomDialog> {
    final ArrayList<String> $list;
    
    DeviceManage2202Activity$initListener$4$2(ArrayList<String> param1ArrayList) {}
    
    private static final void onShow$lambda$1(CustomDialog param1CustomDialog, Ref.IntRef param1IntRef) {
      Intrinsics.checkNotNull(param1CustomDialog);
      ((WheelPicker)param1CustomDialog.getCustomView().findViewById(R.id.wp_menu)).setSelectedItemPosition(param1IntRef.element);
    }
    
    public void onShow(CustomDialog param1CustomDialog) {
      super.onShow((BaseDialog)param1CustomDialog);
      Ref.IntRef intRef = new Ref.IntRef();
      Iterator<String> iterator = this.$list.iterator();
      for (byte b = 0; iterator.hasNext(); b++) {
        String str = (String)iterator.next();
        if (b)
          CollectionsKt.throwIndexOverflow(); 
        str = str;
        int i = DeviceConfig2501.INSTANCE.getSpeed();
        if (Intrinsics.areEqual(i + "S", str))
          intRef.element = b; 
      } 
      ThreadUtils.runOnUiThreadDelayed(new DeviceManage2202Activity$initListener$4$2$$ExternalSyntheticLambda0(param1CustomDialog, intRef), 100L);
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$6$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2202Activity$initListener$6$1 extends OnBindView<CustomDialog> {
    final DeviceManage2202Activity this$0;
    
    DeviceManage2202Activity$initListener$6$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(DeviceManage2202Activity param1DeviceManage2202Activity, CustomDialog param1CustomDialog, View param1View) {
      ExtensionsKt.startActivity((Context)param1DeviceManage2202Activity, SearchShifterActivity.class);
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage2202Activity deviceManage2202Activity = DeviceManage2202Activity.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(deviceManage2202Activity.getString(R.string.wake_up_to_enter_bluetooth_mode));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceManage2202Activity$initListener$6$1$$ExternalSyntheticLambda0(deviceManage2202Activity, param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$8$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2202Activity$initListener$8$1 extends OnBindView<CustomDialog> {
    final DeviceManage2202Activity this$0;
    
    DeviceManage2202Activity$initListener$8$1(int param1Int) {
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
      DeviceManage2202Activity deviceManage2202Activity = DeviceManage2202Activity.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(deviceManage2202Activity.getString(R.string.fine_tuning_reset_hint));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2202Activity$initListener$8$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2202Activity$initListener$8$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$9$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2202Activity$initListener$9$1 extends OnBindView<CustomDialog> {
    final ArrayList<String> $list;
    
    final DeviceManage2202Activity this$0;
    
    DeviceManage2202Activity$initListener$9$1(ArrayList<String> param1ArrayList, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$5$lambda$0(Ref.ObjectRef param1ObjectRef, TextView param1TextView1, TextView param1TextView2, TextView param1TextView3, View param1View) {
      param1ObjectRef.element = "00";
      param1TextView1.setBackgroundResource(R.drawable.btn_confirm_shape);
      param1TextView2.setBackgroundResource(R.drawable.btn_grey_shape_stroke);
      param1TextView3.setBackgroundResource(R.drawable.btn_grey_shape_stroke);
    }
    
    private static final void onBind$lambda$5$lambda$1(Ref.ObjectRef param1ObjectRef, TextView param1TextView1, TextView param1TextView2, TextView param1TextView3, View param1View) {
      param1ObjectRef.element = "01";
      param1TextView1.setBackgroundResource(R.drawable.btn_confirm_shape);
      param1TextView2.setBackgroundResource(R.drawable.btn_grey_shape_stroke);
      param1TextView3.setBackgroundResource(R.drawable.btn_grey_shape_stroke);
    }
    
    private static final void onBind$lambda$5$lambda$2(Ref.ObjectRef param1ObjectRef, TextView param1TextView1, TextView param1TextView2, TextView param1TextView3, View param1View) {
      param1ObjectRef.element = "02";
      param1TextView1.setBackgroundResource(R.drawable.btn_confirm_shape);
      param1TextView2.setBackgroundResource(R.drawable.btn_grey_shape_stroke);
      param1TextView3.setBackgroundResource(R.drawable.btn_grey_shape_stroke);
    }
    
    private static final void onBind$lambda$5$lambda$3(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$5$lambda$4(Ref.ObjectRef param1ObjectRef, WheelPicker param1WheelPicker, CustomDialog param1CustomDialog, View param1View) {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_1E02();
      Object object = param1ObjectRef.element;
      int i = param1WheelPicker.getCurrentItemPosition();
      BleTool.sendInstruct$default(bleTool, str1 + str2 + object + "0" + i, null, null, 6, null);
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage2202Activity deviceManage2202Activity = DeviceManage2202Activity.this;
      ArrayList<String> arrayList = this.$list;
      Ref.ObjectRef objectRef = new Ref.ObjectRef();
      objectRef.element = deviceManage2202Activity.shift_level;
      TextView textView1 = (TextView)param1View.findViewById(R.id.tv_low);
      TextView textView3 = (TextView)param1View.findViewById(R.id.tv_middle);
      TextView textView2 = (TextView)param1View.findViewById(R.id.tv_high);
      String str = deviceManage2202Activity.shift_level;
      switch (str.hashCode()) {
        case 1538:
          if (!str.equals("02"))
            break; 
          textView2.setBackgroundResource(R.drawable.btn_confirm_shape);
          break;
        case 1537:
          if (!str.equals("01"))
            break; 
          textView3.setBackgroundResource(R.drawable.btn_confirm_shape);
          break;
        case 1536:
          if (!str.equals("00"))
            break; 
          textView1.setBackgroundResource(R.drawable.btn_confirm_shape);
          break;
      } 
      textView1.setOnClickListener(new DeviceManage2202Activity$initListener$9$1$$ExternalSyntheticLambda0(objectRef, textView1, textView3, textView2));
      textView3.setOnClickListener(new DeviceManage2202Activity$initListener$9$1$$ExternalSyntheticLambda1(objectRef, textView3, textView1, textView2));
      textView2.setOnClickListener(new DeviceManage2202Activity$initListener$9$1$$ExternalSyntheticLambda2(objectRef, textView2, textView3, textView1));
      WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
      wheelPicker.setData(arrayList);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2202Activity$initListener$9$1$$ExternalSyntheticLambda3(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.menu_title)).setText(deviceManage2202Activity.getString(R.string.continuous_shift_speed));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2202Activity$initListener$9$1$$ExternalSyntheticLambda4(objectRef, wheelPicker, param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$9$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onShow", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2202Activity$initListener$9$2 extends DialogLifecycleCallback<CustomDialog> {
    final ArrayList<String> $list;
    
    final DeviceManage2202Activity this$0;
    
    DeviceManage2202Activity$initListener$9$2(DeviceManage2202Activity param1DeviceManage2202Activity) {}
    
    private static final void onShow$lambda$1(CustomDialog param1CustomDialog, Ref.IntRef param1IntRef) {
      Intrinsics.checkNotNull(param1CustomDialog);
      ((WheelPicker)param1CustomDialog.getCustomView().findViewById(R.id.wp_menu)).setSelectedItemPosition(param1IntRef.element);
    }
    
    public void onShow(CustomDialog param1CustomDialog) {
      super.onShow((BaseDialog)param1CustomDialog);
      Ref.IntRef intRef = new Ref.IntRef();
      ArrayList<String> arrayList = this.$list;
      DeviceManage2202Activity deviceManage2202Activity = DeviceManage2202Activity.this;
      Iterator<String> iterator = arrayList.iterator();
      for (byte b = 0; iterator.hasNext(); b++) {
        String str = (String)iterator.next();
        if (b)
          CollectionsKt.throwIndexOverflow(); 
        str = str;
        if (b == Integer.parseInt(deviceManage2202Activity.shift_speed))
          intRef.element = b; 
      } 
      ThreadUtils.runOnUiThreadDelayed(new DeviceManage2202Activity$initListener$9$2$$ExternalSyntheticLambda0(param1CustomDialog, intRef), 100L);
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$saveEquipmentData$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2202Activity$saveEquipmentData$1 extends RxSubscriber<BaseBean> {
    DeviceManage2202Activity$saveEquipmentData$1(DeviceManage2202Activity param1DeviceManage2202Activity) {
      super((Context)param1DeviceManage2202Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {}
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$updatePassword$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2202Activity$updatePassword$1 extends RxSubscriber<BaseBean> {
    final String $newPwd;
    
    final DeviceManage2202Activity this$0;
    
    DeviceManage2202Activity$updatePassword$1(String param1String) {
      super((Context)param1DeviceManage2202Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        BleTool bleTool;
        String str = this.$newPwd;
        DeviceManage2202Activity deviceManage2202Activity = DeviceManage2202Activity.this;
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
          str = InstructChar.getSEND_HEAD_2501();
          String str3 = Command_2501.INSTANCE.getC_1703();
          BleTool.sendInstruct$default(bleTool, str + str3 + str1, null, null, 6, null);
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


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2202\DeviceManage2202Activity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */