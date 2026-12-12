package com.ltwoo.estep.module.device.detail_2201;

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
import com.ltwoo.estep.databinding.Act2201DeviceManageBinding;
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

@Metadata(d1 = {"\0000\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\004\n\002\020\b\n\002\b\005\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\013\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\020\032\0020\021H\026J\020\020\022\032\0020\0212\006\020\023\032\0020\024H\007J\b\020\025\032\0020\021H\026J\b\020\026\032\0020\021H\026J\020\020\027\032\0020\0212\006\020\030\032\0020\006H\002J\016\020\031\032\0020\0212\006\020\032\032\0020\006J\026\020\033\032\0020\0212\006\020\034\032\0020\0062\006\020\035\032\0020\006J\b\020\036\032\0020\021H\024R\016\020\005\032\0020\006X\016¢\006\002\n\000R\016\020\007\032\0020\006X\016¢\006\002\n\000R\016\020\b\032\0020\006X\016¢\006\002\n\000R\016\020\t\032\0020\006X\016¢\006\002\n\000R\016\020\n\032\0020\013X\016¢\006\002\n\000R\016\020\f\032\0020\013X\016¢\006\002\n\000R\016\020\r\032\0020\013X\016¢\006\002\n\000R\016\020\016\032\0020\006X\016¢\006\002\n\000R\016\020\017\032\0020\006X\016¢\006\002\n\000¨\006\037"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/Act2201DeviceManageBinding;", "<init>", "()V", "updateContent", "", "downUrl", "newVersion", "oldVersion", "updateType", "", "backShiftTimes", "frontShiftTimes", "shift_level", "shift_speed", "initData", "", "onEvent", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "initView", "initListener", "getSoftRollVersion", "snNumber", "saveEquipmentData", "speed", "updatePassword", "oldPwd", "newPwd", "onDestroy", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class DeviceManage2201Activity extends BaseBindingActivity<Act2201DeviceManageBinding> {
  private int backShiftTimes;
  
  private String downUrl = "";
  
  private int frontShiftTimes;
  
  private String newVersion = "";
  
  private String oldVersion = "";
  
  private String shift_level = "";
  
  private String shift_speed = "";
  
  private String updateContent = "";
  
  private int updateType;
  
  private final void getSoftRollVersion(String paramString) {
    if (Intrinsics.areEqual(this.oldVersion, ""))
      return; 
    RetrofitManager.INSTANCE.getService().getSoftRollVersion(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", paramString), TuplesKt.to("srVersion", this.oldVersion) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage2201Activity$getSoftRollVersion$1());
  }
  
  private static final void initListener$lambda$1(DeviceManage2201Activity paramDeviceManage2201Activity, View paramView) {
    paramDeviceManage2201Activity.finish();
  }
  
  private static final void initListener$lambda$10(DeviceManage2201Activity paramDeviceManage2201Activity, View paramView) {
    CustomDialog.build().setMaskColor(paramDeviceManage2201Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2201Activity$initListener$10$1(R.layout.dialog_select_shifter)).show();
  }
  
  private static final void initListener$lambda$2(DeviceManage2201Activity paramDeviceManage2201Activity, View paramView) {
    AppConfig.AppStateEnum appStateEnum = AppConfig.getAppState();
    int i = WhenMappings.$EnumSwitchMapping$0[appStateEnum.ordinal()];
    if (i != 1 && i != 2) {
      if (i == 3 || i == 4) {
        ExtensionsKt.showMenuTipDialog$default((Context)paramDeviceManage2201Activity, null, 1, null);
        return;
      } 
      throw new NoWhenBranchMatchedException();
    } 
    paramDeviceManage2201Activity.startActivity((new Intent((Context)paramDeviceManage2201Activity, WebViewActivity.class)).putExtra("title", paramDeviceManage2201Activity.getString(R.string.instructions)).putExtra("url", AppConfig.getManual_html_url()));
  }
  
  private static final void initListener$lambda$3(DeviceManage2201Activity paramDeviceManage2201Activity, View paramView) {
    AppConfig.AppStateEnum appStateEnum = AppConfig.getAppState();
    int i = WhenMappings.$EnumSwitchMapping$0[appStateEnum.ordinal()];
    if (i != 1) {
      if (i != 2) {
        ExtensionsKt.showMenuTipDialog$default((Context)paramDeviceManage2201Activity, null, 1, null);
      } else {
        ExtensionsKt.showMenuTipDialog((Context)paramDeviceManage2201Activity, TipEnum.NOT_LOGIN);
      } 
    } else {
      CustomDialog.build().setMaskColor(paramDeviceManage2201Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2201Activity$initListener$3$1(R.layout.dialog_input_password)).show();
    } 
  }
  
  private static final void initListener$lambda$4(DeviceManage2201Activity paramDeviceManage2201Activity, View paramView) {
    ArrayList<String> arrayList = new ArrayList();
    for (byte b = 10; b < 13; b++)
      arrayList.add(b + "S"); 
    CustomDialog.build().setMaskColor(paramDeviceManage2201Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2201Activity$initListener$4$1(paramDeviceManage2201Activity, R.layout.dialog_menu)).setDialogLifecycleCallback(new DeviceManage2201Activity$initListener$4$2(arrayList)).show();
  }
  
  private static final void initListener$lambda$5(DeviceManage2201Activity paramDeviceManage2201Activity, View paramView) {
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN && BleTool.INSTANCE.isBind()) {
      paramDeviceManage2201Activity.startActivity((new Intent((Context)paramDeviceManage2201Activity, RDUpdateInfoActivity.class)).putExtra("updateContent", paramDeviceManage2201Activity.updateContent).putExtra("downUrl", paramDeviceManage2201Activity.downUrl).putExtra("updateType", paramDeviceManage2201Activity.updateType).putExtra("oldVersion", paramDeviceManage2201Activity.oldVersion).putExtra("newVersion", paramDeviceManage2201Activity.newVersion));
    } else {
      ExtensionsKt.showMenuTipDialog((Context)paramDeviceManage2201Activity, TipEnum.NOT_LOGIN);
    } 
  }
  
  private static final void initListener$lambda$6(DeviceManage2201Activity paramDeviceManage2201Activity, View paramView) {
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN || AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_NOT_LOGIN) {
      CustomDialog.build().setMaskColor(paramDeviceManage2201Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2201Activity$initListener$6$1(R.layout.dialog_tip_2)).show();
      return;
    } 
    ExtensionsKt.showMenuTipDialog$default((Context)paramDeviceManage2201Activity, null, 1, null);
  }
  
  private static final void initListener$lambda$7(View paramView) {
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2501.INSTANCE.getC_1400();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
  }
  
  private static final void initListener$lambda$8(DeviceManage2201Activity paramDeviceManage2201Activity, View paramView) {
    CustomDialog.build().setMaskColor(paramDeviceManage2201Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2201Activity$initListener$8$1(R.layout.dialog_tip)).show();
  }
  
  private static final void initListener$lambda$9(DeviceManage2201Activity paramDeviceManage2201Activity, View paramView) {
    ArrayList<String> arrayList = CollectionsKt.arrayListOf((Object[])new String[] { paramDeviceManage2201Activity.getString(R.string.no_limit), paramDeviceManage2201Activity.getString(R.string.txt_1_gears), paramDeviceManage2201Activity.getString(R.string.txt_2_gears), paramDeviceManage2201Activity.getString(R.string.txt_3_gears) });
    CustomDialog.build().setMaskColor(paramDeviceManage2201Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2201Activity$initListener$9$1(arrayList, R.layout.dialog_speed_2201)).setDialogLifecycleCallback(new DeviceManage2201Activity$initListener$9$2(paramDeviceManage2201Activity)).show();
  }
  
  private static final void onEvent$lambda$0(String paramString1, String paramString2, DeviceManage2201Activity paramDeviceManage2201Activity) {
    Intrinsics.checkNotNull(paramString1);
    String str = paramString1;
    if (StringsKt.contains$default(str, paramString2 + "09", false, 2, null)) {
      paramString2 = paramString1.substring(36, 38);
      Intrinsics.checkNotNullExpressionValue(paramString2, "substring(...)");
      paramDeviceManage2201Activity.shift_level = paramString2;
      paramString1 = paramString1.substring(38, 40);
      Intrinsics.checkNotNullExpressionValue(paramString1, "substring(...)");
      paramDeviceManage2201Activity.shift_speed = paramString1;
      paramString1 = paramDeviceManage2201Activity.shift_level;
      switch (paramString1.hashCode()) {
        default:
          paramString1 = "";
          break;
        case 1538:
          if (paramString1.equals("02")) {
            paramString1 = paramDeviceManage2201Activity.getString(R.string.high_txt);
            break;
          } 
        case 1537:
          if (paramString1.equals("01")) {
            paramString1 = paramDeviceManage2201Activity.getString(R.string.middle_txt);
            break;
          } 
        case 1536:
          if (paramString1.equals("00")) {
            paramString1 = paramDeviceManage2201Activity.getString(R.string.low_txt);
            break;
          } 
      } 
      Intrinsics.checkNotNull(paramString1);
      ((Act2201DeviceManageBinding)paramDeviceManage2201Activity.getBinding()).tvShiftSpeed.setText(paramString1);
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
        paramDeviceManage2201Activity.backShiftTimes = i + Integer.parseInt(bleTool.getRealData(paramString1)) * 65536;
      } else if (StringsKt.contains$default(str, bleTool + "15", false, 2, null)) {
        bleTool = BleTool.INSTANCE;
        str = paramString1.substring(22, 26);
        Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
        int i = Integer.parseInt(bleTool.getRealData(str));
        bleTool = BleTool.INSTANCE;
        paramString1 = paramString1.substring(18, 22);
        Intrinsics.checkNotNullExpressionValue(paramString1, "substring(...)");
        paramDeviceManage2201Activity.frontShiftTimes = i + Integer.parseInt(bleTool.getRealData(paramString1)) * 65536;
        ((Act2201DeviceManageBinding)paramDeviceManage2201Activity.getBinding()).tv2201ShiftTimes.setText(String.valueOf(paramDeviceManage2201Activity.backShiftTimes + paramDeviceManage2201Activity.frontShiftTimes));
        bleTool = BleTool.INSTANCE;
        paramString1 = InstructChar.getSEND_HEAD_2501();
        String str1 = Command_2501.INSTANCE.getC_0900();
        BleTool.sendInstruct$default(bleTool, paramString1 + str1, null, null, 6, null);
      } 
    } 
  }
  
  public void initData() {
    ((Act2201DeviceManageBinding)getBinding()).include2.tvTitle.setText(getString(R.string.firmware_management));
    TextView textView = ((Act2201DeviceManageBinding)getBinding()).tv2201Speed;
    int i = DeviceConfig2501.INSTANCE.getSpeed();
    textView.setText(i + "S");
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_1400();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
  }
  
  public void initListener() {
    ((Act2201DeviceManageBinding)getBinding()).include2.ivBack.setOnClickListener(new DeviceManage2201Activity$$ExternalSyntheticLambda2(this));
    ((Act2201DeviceManageBinding)getBinding()).deviceInstructions.setOnClickListener(new DeviceManage2201Activity$$ExternalSyntheticLambda3(this));
    ((Act2201DeviceManageBinding)getBinding()).clAlterDevicePwd.setOnClickListener(new DeviceManage2201Activity$$ExternalSyntheticLambda4(this));
    ((Act2201DeviceManageBinding)getBinding()).clSpeed.setOnClickListener(new DeviceManage2201Activity$$ExternalSyntheticLambda5(this));
    ((Act2201DeviceManageBinding)getBinding()).clDeviceUpdate.setOnClickListener(new DeviceManage2201Activity$$ExternalSyntheticLambda6(this));
    ClickUtils.applySingleDebouncing((View)((Act2201DeviceManageBinding)getBinding()).clShifterDeviceUpdate, 500L, new DeviceManage2201Activity$$ExternalSyntheticLambda7(this));
    ClickUtils.applySingleDebouncing((View)((Act2201DeviceManageBinding)getBinding()).ivRefreshTimes, 1000L, new DeviceManage2201Activity$$ExternalSyntheticLambda8());
    ClickUtils.applySingleDebouncing((View)((Act2201DeviceManageBinding)getBinding()).clReset, 1000L, new DeviceManage2201Activity$$ExternalSyntheticLambda9(this));
    ClickUtils.applySingleDebouncing((View)((Act2201DeviceManageBinding)getBinding()).deviceShiftSpeed, 500L, new DeviceManage2201Activity$$ExternalSyntheticLambda10(this));
    ClickUtils.applySingleDebouncing((View)((Act2201DeviceManageBinding)getBinding()).triggerShifterSwitch, 500L, new DeviceManage2201Activity$$ExternalSyntheticLambda1(this));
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
      runOnUiThread(new DeviceManage2201Activity$$ExternalSyntheticLambda0(paramBleAnswerEvent.content, InstructChar.getANSWER_HEAD_2501(), this));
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
    RetrofitManager.INSTANCE.getService().saveEquipmentData(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage2201Activity$saveEquipmentData$1(this));
  }
  
  public final void updatePassword(String paramString1, String paramString2) {
    Intrinsics.checkNotNullParameter(paramString1, "oldPwd");
    Intrinsics.checkNotNullParameter(paramString2, "newPwd");
    HashMap<Object, Object> hashMap2 = new HashMap<>();
    HashMap<Object, Object> hashMap1 = hashMap2;
    BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
    Intrinsics.checkNotNull(bleDevice);
    hashMap1.put("snNumber", bleDevice.getName());
    hashMap1.put("oldPassword", paramString1);
    hashMap1.put("newPassword", paramString2);
    RetrofitManager.INSTANCE.getService().updatePassword(hashMap2).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage2201Activity$updatePassword$1(paramString2));
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$getSoftRollVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2201Activity$getSoftRollVersion$1 extends RxSubscriber<DeviceCheckUpdateBean> {
    final DeviceManage2201Activity this$0;
    
    DeviceManage2201Activity$getSoftRollVersion$1() {
      super((Context)param1DeviceManage2201Activity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DeviceCheckUpdateBean param1DeviceCheckUpdateBean) {
      if (param1DeviceCheckUpdateBean != null) {
        DeviceManage2201Activity deviceManage2201Activity = DeviceManage2201Activity.this;
        if (param1DeviceCheckUpdateBean.code == 200)
          if (param1DeviceCheckUpdateBean.data == null) {
            (DeviceManage2201Activity.access$getBinding(deviceManage2201Activity)).tvNew.setVisibility(8);
          } else {
            (DeviceManage2201Activity.access$getBinding(deviceManage2201Activity)).tvNew.setVisibility(0);
            deviceManage2201Activity.updateContent = param1DeviceCheckUpdateBean.data.content;
            deviceManage2201Activity.downUrl = param1DeviceCheckUpdateBean.data.downUrl;
            deviceManage2201Activity.updateType = param1DeviceCheckUpdateBean.data.updateType;
            deviceManage2201Activity.newVersion = param1DeviceCheckUpdateBean.data.version;
          }  
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initListener$10$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2201Activity$initListener$10$1 extends OnBindView<CustomDialog> {
    DeviceManage2201Activity$initListener$10$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$4$lambda$0(ImageView param1ImageView1, ImageView param1ImageView2, Ref.ObjectRef param1ObjectRef, View param1View) {
      param1ImageView1.setImageResource(R.drawable.ic_shifter_m_1);
      param1ImageView2.setImageResource(R.drawable.ic_shifter_s_2);
      param1ObjectRef.element = "01";
    }
    
    private static final void onBind$lambda$4$lambda$1(ImageView param1ImageView1, ImageView param1ImageView2, Ref.ObjectRef param1ObjectRef, View param1View) {
      param1ImageView1.setImageResource(R.drawable.ic_shifter_m_2);
      param1ImageView2.setImageResource(R.drawable.ic_shifter_s_1);
      param1ObjectRef.element = "02";
    }
    
    private static final void onBind$lambda$4$lambda$2(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$4$lambda$3(CustomDialog param1CustomDialog, Ref.ObjectRef param1ObjectRef, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_2701();
      Object object = param1ObjectRef.element;
      BleTool.sendInstruct$default(bleTool, str2 + str1 + object, null, null, 6, null);
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      ImageView imageView1 = (ImageView)param1View.findViewById(R.id.dialog_img_1);
      ImageView imageView2 = (ImageView)param1View.findViewById(R.id.dialog_img_2);
      if (Intrinsics.areEqual(BleTool.INSTANCE.getShifterType(), "01")) {
        imageView1.setImageResource(R.drawable.ic_shifter_m_1);
        imageView2.setImageResource(R.drawable.ic_shifter_s_2);
      } else {
        imageView2.setImageResource(R.drawable.ic_shifter_m_2);
        imageView1.setImageResource(R.drawable.ic_shifter_s_1);
      } 
      Ref.ObjectRef objectRef = new Ref.ObjectRef();
      objectRef.element = "01";
      imageView1.setOnClickListener(new DeviceManage2201Activity$initListener$10$1$$ExternalSyntheticLambda0(imageView1, imageView2, objectRef));
      imageView2.setOnClickListener(new DeviceManage2201Activity$initListener$10$1$$ExternalSyntheticLambda1(imageView2, imageView1, objectRef));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2201Activity$initListener$10$1$$ExternalSyntheticLambda2(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2201Activity$initListener$10$1$$ExternalSyntheticLambda3(param1CustomDialog, objectRef));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initListener$3$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2201Activity$initListener$3$1 extends OnBindView<CustomDialog> {
    final DeviceManage2201Activity this$0;
    
    DeviceManage2201Activity$initListener$3$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(Ref.ObjectRef param1ObjectRef, DeviceManage2201Activity param1DeviceManage2201Activity, CustomDialog param1CustomDialog, View param1View) {
      if (((String)param1ObjectRef.element).length() == 3) {
        param1DeviceManage2201Activity.updatePassword(BleTool.INSTANCE.getPassword(), (String)param1ObjectRef.element);
        if (param1CustomDialog != null)
          param1CustomDialog.dismiss(); 
      } 
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage2201Activity deviceManage2201Activity = DeviceManage2201Activity.this;
      VerificationCodeInputView verificationCodeInputView = (VerificationCodeInputView)param1View.findViewById(R.id.mCodeView);
      ((TextView)param1View.findViewById(R.id.dialog_title)).setText(deviceManage2201Activity.getString(R.string.new_device_password));
      Ref.ObjectRef<String> objectRef = new Ref.ObjectRef();
      objectRef.element = "";
      verificationCodeInputView.setOnInputListener(new DeviceManage2201Activity$initListener$3$1$onBind$1$1(deviceManage2201Activity));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceManage2201Activity$initListener$3$1$$ExternalSyntheticLambda0(objectRef, deviceManage2201Activity, param1CustomDialog));
    }
    
    @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initListener$3$1$onBind$1$1", "Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;", "onComplete", "", "code", "", "onInput", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceManage2201Activity$initListener$3$1$onBind$1$1 implements VerificationCodeInputView.OnInputListener {
      final Ref.ObjectRef<String> $password;
      
      final DeviceManage2201Activity this$0;
      
      DeviceManage2201Activity$initListener$3$1$onBind$1$1(DeviceManage2201Activity param1DeviceManage2201Activity) {}
      
      public void onComplete(String param1String) {
        Intrinsics.checkNotNullParameter(param1String, "code");
        this.$password.element = param1String;
        KeyboardUtils.hideSoftInput((Activity)DeviceManage2201Activity.this);
      }
      
      public void onInput() {}
    }
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initListener$3$1$onBind$1$1", "Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;", "onComplete", "", "code", "", "onInput", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2201Activity$initListener$3$1$onBind$1$1 implements VerificationCodeInputView.OnInputListener {
    final Ref.ObjectRef<String> $password;
    
    final DeviceManage2201Activity this$0;
    
    DeviceManage2201Activity$initListener$3$1$onBind$1$1(DeviceManage2201Activity param1DeviceManage2201Activity) {}
    
    public void onComplete(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "code");
      this.$password.element = param1String;
      KeyboardUtils.hideSoftInput((Activity)DeviceManage2201Activity.this);
    }
    
    public void onInput() {}
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initListener$4$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2201Activity$initListener$4$1 extends OnBindView<CustomDialog> {
    final ArrayList<String> $list;
    
    final DeviceManage2201Activity this$0;
    
    DeviceManage2201Activity$initListener$4$1(DeviceManage2201Activity param1DeviceManage2201Activity, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(ArrayList<View> param1ArrayList, WheelPicker param1WheelPicker, DeviceManage2201Activity param1DeviceManage2201Activity, CustomDialog param1CustomDialog, View param1View) {
      param1View = param1ArrayList.get(param1WheelPicker.getCurrentItemPosition());
      Intrinsics.checkNotNullExpressionValue(param1View, "get(...)");
      int i = Integer.parseInt(StringsKt.replace$default((String)param1View, "S", "", false, 4, null));
      CustomDialog.build().setMaskColor(param1DeviceManage2201Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2201Activity$initListener$4$1$onBind$1$2$1((ArrayList)param1ArrayList, param1WheelPicker, param1CustomDialog, i, R.layout.dialog_new_speed)).show();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      ArrayList<String> arrayList = this.$list;
      DeviceManage2201Activity deviceManage2201Activity = DeviceManage2201Activity.this;
      WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
      wheelPicker.setData(arrayList);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2201Activity$initListener$4$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.menu_title)).setText(deviceManage2201Activity.getString(R.string.choice_speed));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2201Activity$initListener$4$1$$ExternalSyntheticLambda1(arrayList, wheelPicker, deviceManage2201Activity, param1CustomDialog));
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\027¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initListener$4$1$onBind$1$2$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "childDialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceManage2201Activity$initListener$4$1$onBind$1$2$1 extends OnBindView<CustomDialog> {
      final int $choiceGear;
      
      final CustomDialog $dialog;
      
      final ArrayList<String> $list;
      
      final WheelPicker $wp;
      
      final DeviceManage2201Activity this$0;
      
      DeviceManage2201Activity$initListener$4$1$onBind$1$2$1(ArrayList<String> param1ArrayList, WheelPicker param1WheelPicker, CustomDialog param1CustomDialog, int param1Int1, int param1Int2) {
        super(param1Int2);
      }
      
      private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog1, CustomDialog param1CustomDialog2, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog1);
        param1CustomDialog1.dismiss();
        Intrinsics.checkNotNull(param1CustomDialog2);
        param1CustomDialog2.dismiss();
      }
      
      private static final void onBind$lambda$2$lambda$1(int param1Int, DeviceManage2201Activity param1DeviceManage2201Activity, CustomDialog param1CustomDialog, View param1View) {
        String str1 = Integer.toHexString(param1Int);
        Intrinsics.checkNotNullExpressionValue(str1, "toHexString(...)");
        str1 = str1.toUpperCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
        String str2 = "0" + str1;
        BleTool bleTool = BleTool.INSTANCE;
        str1 = InstructChar.getSEND_HEAD_2501();
        String str3 = Command_2501.INSTANCE.getC_2001();
        BleTool.sendInstruct$default(bleTool, str1 + str3 + str2, new DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1(param1Int, param1CustomDialog), null, 4, null);
      }
      
      public void onBind(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1View);
        DeviceManage2201Activity deviceManage2201Activity = DeviceManage2201Activity.this;
        ArrayList<String> arrayList = this.$list;
        WheelPicker wheelPicker = this.$wp;
        CustomDialog customDialog = this.$dialog;
        int i = this.$choiceGear;
        TextView textView = (TextView)param1View.findViewById(R.id.tv_content);
        String str1 = deviceManage2201Activity.getString(R.string.new_speed_hint_2501_1);
        arrayList = (ArrayList<String>)arrayList.get(wheelPicker.getCurrentItemPosition());
        Intrinsics.checkNotNullExpressionValue(arrayList, "get(...)");
        String str2 = StringsKt.replace$default((String)arrayList, "S", "", false, 4, null);
        String str3 = deviceManage2201Activity.getString(R.string.new_speed_hint_2501_2);
        textView.setText(str1 + " " + str2 + " " + str3);
        ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$$ExternalSyntheticLambda0(param1CustomDialog, customDialog));
        ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$$ExternalSyntheticLambda1(i, deviceManage2201Activity, customDialog));
      }
      
      @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
      public static final class DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1 extends BleWriteCallback {
        final int $choiceGear;
        
        final CustomDialog $dialog;
        
        final DeviceManage2201Activity this$0;
        
        DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1(int param1Int, CustomDialog param1CustomDialog) {}
        
        private static final void onWriteSuccess$lambda$0(CustomDialog param1CustomDialog, DeviceManage2201Activity param1DeviceManage2201Activity) {
          Intrinsics.checkNotNull(param1CustomDialog);
          param1CustomDialog.dismiss();
          param1DeviceManage2201Activity.finish();
          ActivityUtils.finishActivity(Detail2201Activity.class);
        }
        
        public void onWriteFailure(BleException param1BleException) {}
        
        public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
          if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
            DeviceManage2201Activity.this.saveEquipmentData(String.valueOf(this.$choiceGear)); 
          ThreadUtils.runOnUiThreadDelayed(new DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1$$ExternalSyntheticLambda0(this.$dialog, DeviceManage2201Activity.this), 200L);
        }
      }
    }
    
    @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1 extends BleWriteCallback {
      final int $choiceGear;
      
      final CustomDialog $dialog;
      
      final DeviceManage2201Activity this$0;
      
      DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1(int param1Int, CustomDialog param1CustomDialog) {}
      
      private static final void onWriteSuccess$lambda$0(CustomDialog param1CustomDialog, DeviceManage2201Activity param1DeviceManage2201Activity) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
        param1DeviceManage2201Activity.finish();
        ActivityUtils.finishActivity(Detail2201Activity.class);
      }
      
      public void onWriteFailure(BleException param1BleException) {}
      
      public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
        if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
          DeviceManage2201Activity.this.saveEquipmentData(String.valueOf(this.$choiceGear)); 
        ThreadUtils.runOnUiThreadDelayed(new DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1$$ExternalSyntheticLambda0(this.$dialog, DeviceManage2201Activity.this), 200L);
      }
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\027¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initListener$4$1$onBind$1$2$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "childDialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2201Activity$initListener$4$1$onBind$1$2$1 extends OnBindView<CustomDialog> {
    final int $choiceGear;
    
    final CustomDialog $dialog;
    
    final ArrayList<String> $list;
    
    final WheelPicker $wp;
    
    final DeviceManage2201Activity this$0;
    
    DeviceManage2201Activity$initListener$4$1$onBind$1$2$1(ArrayList<String> param1ArrayList, WheelPicker param1WheelPicker, CustomDialog param1CustomDialog, int param1Int1, int param1Int2) {
      super(param1Int2);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog1, CustomDialog param1CustomDialog2, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog1);
      param1CustomDialog1.dismiss();
      Intrinsics.checkNotNull(param1CustomDialog2);
      param1CustomDialog2.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(int param1Int, DeviceManage2201Activity param1DeviceManage2201Activity, CustomDialog param1CustomDialog, View param1View) {
      String str1 = Integer.toHexString(param1Int);
      Intrinsics.checkNotNullExpressionValue(str1, "toHexString(...)");
      str1 = str1.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
      String str2 = "0" + str1;
      BleTool bleTool = BleTool.INSTANCE;
      str1 = InstructChar.getSEND_HEAD_2501();
      String str3 = Command_2501.INSTANCE.getC_2001();
      BleTool.sendInstruct$default(bleTool, str1 + str3 + str2, new DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1(param1Int, param1CustomDialog), null, 4, null);
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage2201Activity deviceManage2201Activity = DeviceManage2201Activity.this;
      ArrayList<String> arrayList = this.$list;
      WheelPicker wheelPicker = this.$wp;
      CustomDialog customDialog = this.$dialog;
      int i = this.$choiceGear;
      TextView textView = (TextView)param1View.findViewById(R.id.tv_content);
      String str1 = deviceManage2201Activity.getString(R.string.new_speed_hint_2501_1);
      arrayList = (ArrayList<String>)arrayList.get(wheelPicker.getCurrentItemPosition());
      Intrinsics.checkNotNullExpressionValue(arrayList, "get(...)");
      String str2 = StringsKt.replace$default((String)arrayList, "S", "", false, 4, null);
      String str3 = deviceManage2201Activity.getString(R.string.new_speed_hint_2501_2);
      textView.setText(str1 + " " + str2 + " " + str3);
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$$ExternalSyntheticLambda0(param1CustomDialog, customDialog));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$$ExternalSyntheticLambda1(i, deviceManage2201Activity, customDialog));
    }
    
    @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1 extends BleWriteCallback {
      final int $choiceGear;
      
      final CustomDialog $dialog;
      
      final DeviceManage2201Activity this$0;
      
      DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1(int param1Int, CustomDialog param1CustomDialog) {}
      
      private static final void onWriteSuccess$lambda$0(CustomDialog param1CustomDialog, DeviceManage2201Activity param1DeviceManage2201Activity) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
        param1DeviceManage2201Activity.finish();
        ActivityUtils.finishActivity(Detail2201Activity.class);
      }
      
      public void onWriteFailure(BleException param1BleException) {}
      
      public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
        if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
          DeviceManage2201Activity.this.saveEquipmentData(String.valueOf(this.$choiceGear)); 
        ThreadUtils.runOnUiThreadDelayed(new DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1$$ExternalSyntheticLambda0(this.$dialog, DeviceManage2201Activity.this), 200L);
      }
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1 extends BleWriteCallback {
    final int $choiceGear;
    
    final CustomDialog $dialog;
    
    final DeviceManage2201Activity this$0;
    
    DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1(int param1Int, CustomDialog param1CustomDialog) {}
    
    private static final void onWriteSuccess$lambda$0(CustomDialog param1CustomDialog, DeviceManage2201Activity param1DeviceManage2201Activity) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1DeviceManage2201Activity.finish();
      ActivityUtils.finishActivity(Detail2201Activity.class);
    }
    
    public void onWriteFailure(BleException param1BleException) {}
    
    public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
      if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
        DeviceManage2201Activity.this.saveEquipmentData(String.valueOf(this.$choiceGear)); 
      ThreadUtils.runOnUiThreadDelayed(new DeviceManage2201Activity$initListener$4$1$onBind$1$2$1$onBind$1$2$1$$ExternalSyntheticLambda0(this.$dialog, DeviceManage2201Activity.this), 200L);
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initListener$4$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onShow", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2201Activity$initListener$4$2 extends DialogLifecycleCallback<CustomDialog> {
    final ArrayList<String> $list;
    
    DeviceManage2201Activity$initListener$4$2(ArrayList<String> param1ArrayList) {}
    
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
      ThreadUtils.runOnUiThreadDelayed(new DeviceManage2201Activity$initListener$4$2$$ExternalSyntheticLambda0(param1CustomDialog, intRef), 100L);
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initListener$6$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2201Activity$initListener$6$1 extends OnBindView<CustomDialog> {
    final DeviceManage2201Activity this$0;
    
    DeviceManage2201Activity$initListener$6$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(DeviceManage2201Activity param1DeviceManage2201Activity, CustomDialog param1CustomDialog, View param1View) {
      ExtensionsKt.startActivity((Context)param1DeviceManage2201Activity, SearchShifterActivity.class);
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage2201Activity deviceManage2201Activity = DeviceManage2201Activity.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(deviceManage2201Activity.getString(R.string.wake_up_to_enter_bluetooth_mode));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceManage2201Activity$initListener$6$1$$ExternalSyntheticLambda0(deviceManage2201Activity, param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initListener$8$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2201Activity$initListener$8$1 extends OnBindView<CustomDialog> {
    final DeviceManage2201Activity this$0;
    
    DeviceManage2201Activity$initListener$8$1(int param1Int) {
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
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_1900();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage2201Activity deviceManage2201Activity = DeviceManage2201Activity.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(deviceManage2201Activity.getString(R.string.fine_tuning_reset_hint));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2201Activity$initListener$8$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2201Activity$initListener$8$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initListener$9$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2201Activity$initListener$9$1 extends OnBindView<CustomDialog> {
    final ArrayList<String> $list;
    
    final DeviceManage2201Activity this$0;
    
    DeviceManage2201Activity$initListener$9$1(ArrayList<String> param1ArrayList, int param1Int) {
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
      DeviceManage2201Activity deviceManage2201Activity = DeviceManage2201Activity.this;
      ArrayList<String> arrayList = this.$list;
      Ref.ObjectRef objectRef = new Ref.ObjectRef();
      objectRef.element = deviceManage2201Activity.shift_level;
      TextView textView3 = (TextView)param1View.findViewById(R.id.tv_low);
      TextView textView2 = (TextView)param1View.findViewById(R.id.tv_middle);
      TextView textView1 = (TextView)param1View.findViewById(R.id.tv_high);
      String str = deviceManage2201Activity.shift_level;
      switch (str.hashCode()) {
        case 1538:
          if (!str.equals("02"))
            break; 
          textView1.setBackgroundResource(R.drawable.btn_confirm_shape);
          break;
        case 1537:
          if (!str.equals("01"))
            break; 
          textView2.setBackgroundResource(R.drawable.btn_confirm_shape);
          break;
        case 1536:
          if (!str.equals("00"))
            break; 
          textView3.setBackgroundResource(R.drawable.btn_confirm_shape);
          break;
      } 
      textView3.setOnClickListener(new DeviceManage2201Activity$initListener$9$1$$ExternalSyntheticLambda0(objectRef, textView3, textView2, textView1));
      textView2.setOnClickListener(new DeviceManage2201Activity$initListener$9$1$$ExternalSyntheticLambda1(objectRef, textView2, textView3, textView1));
      textView1.setOnClickListener(new DeviceManage2201Activity$initListener$9$1$$ExternalSyntheticLambda2(objectRef, textView1, textView2, textView3));
      WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
      wheelPicker.setData(arrayList);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2201Activity$initListener$9$1$$ExternalSyntheticLambda3(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.menu_title)).setText(deviceManage2201Activity.getString(R.string.continuous_shift_speed));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2201Activity$initListener$9$1$$ExternalSyntheticLambda4(objectRef, wheelPicker, param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initListener$9$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onShow", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2201Activity$initListener$9$2 extends DialogLifecycleCallback<CustomDialog> {
    final ArrayList<String> $list;
    
    final DeviceManage2201Activity this$0;
    
    DeviceManage2201Activity$initListener$9$2(DeviceManage2201Activity param1DeviceManage2201Activity) {}
    
    private static final void onShow$lambda$1(CustomDialog param1CustomDialog, Ref.IntRef param1IntRef) {
      Intrinsics.checkNotNull(param1CustomDialog);
      ((WheelPicker)param1CustomDialog.getCustomView().findViewById(R.id.wp_menu)).setSelectedItemPosition(param1IntRef.element);
    }
    
    public void onShow(CustomDialog param1CustomDialog) {
      super.onShow((BaseDialog)param1CustomDialog);
      Ref.IntRef intRef = new Ref.IntRef();
      ArrayList<String> arrayList = this.$list;
      DeviceManage2201Activity deviceManage2201Activity = DeviceManage2201Activity.this;
      Iterator<String> iterator = arrayList.iterator();
      for (byte b = 0; iterator.hasNext(); b++) {
        String str = (String)iterator.next();
        if (b)
          CollectionsKt.throwIndexOverflow(); 
        str = str;
        if (b == Integer.parseInt(deviceManage2201Activity.shift_speed))
          intRef.element = b; 
      } 
      ThreadUtils.runOnUiThreadDelayed(new DeviceManage2201Activity$initListener$9$2$$ExternalSyntheticLambda0(param1CustomDialog, intRef), 100L);
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$saveEquipmentData$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2201Activity$saveEquipmentData$1 extends RxSubscriber<BaseBean> {
    DeviceManage2201Activity$saveEquipmentData$1(DeviceManage2201Activity param1DeviceManage2201Activity) {
      super((Context)param1DeviceManage2201Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {}
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$updatePassword$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2201Activity$updatePassword$1 extends RxSubscriber<BaseBean> {
    final String $newPwd;
    
    final DeviceManage2201Activity this$0;
    
    DeviceManage2201Activity$updatePassword$1(String param1String) {
      super((Context)param1DeviceManage2201Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        String str2;
        String str1 = this.$newPwd;
        DeviceManage2201Activity deviceManage2201Activity = DeviceManage2201Activity.this;
        if (param1BaseBean.code == 200) {
          str2 = str1;
          String str = "";
          for (byte b = 0; b < str2.length(); b++) {
            String str3 = Integer.toString(str2.charAt(b), CharsKt.checkRadix(16));
            Intrinsics.checkNotNullExpressionValue(str3, "toString(...)");
            str = str + str3;
          } 
          EventBus.getDefault().post(new PasswordEvent(str1));
          BleTool bleTool = BleTool.INSTANCE;
          str1 = InstructChar.getSEND_HEAD_2501();
          str2 = Command_2501.INSTANCE.getC_1703();
          BleTool.sendInstruct$default(bleTool, str1 + str2 + str, null, null, 6, null);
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


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2201\DeviceManage2201Activity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */