package com.ltwoo.estep.module.device.detail_7402;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Environment;
import android.view.View;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.widget.TextView;
import com.blankj.utilcode.util.ActivityUtils;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.LogUtils;
import com.blankj.utilcode.util.PathUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.blankj.utilcode.util.VibrateUtils;
import com.clj.fastble.BleManager;
import com.clj.fastble.callback.BleNotifyCallback;
import com.clj.fastble.callback.BleWriteCallback;
import com.clj.fastble.data.BleDevice;
import com.clj.fastble.exception.BleException;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.dialogs.TipDialog;
import com.kongzue.dialogx.dialogs.WaitDialog;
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
import com.ltwoo.estep.ble.BleDefinedUUIDs;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.ByteTransformUtil;
import com.ltwoo.estep.ble.Command_2501;
import com.ltwoo.estep.ble.DeviceType;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.Act7402DeviceDetailBinding;
import com.ltwoo.estep.module.device.detail_2501.DeviceConfig2501;
import com.ltwoo.estep.module.device.detail_2501.event.PasswordEvent;
import com.ltwoo.estep.module.device.find_device.FindDeviceActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.CharsKt;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;
import pub.devrel.easypermissions.EasyPermissions;

@Metadata(d1 = {"\000F\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\005\n\002\020\013\n\000\n\002\020\b\n\002\b\003\n\002\020\021\n\002\b\005\n\002\020\002\n\002\b\003\n\002\020 \n\002\b\005\n\002\030\002\n\002\b\016\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\026\032\0020\fH\002J\b\020\027\032\0020\030H\002J\036\020\031\032\0020\0302\006\020\032\032\0020\0162\f\020\033\032\b\022\004\022\0020\0060\034H\026J\036\020\035\032\0020\0302\006\020\032\032\0020\0162\f\020\033\032\b\022\004\022\0020\0060\034H\026J\b\020\036\032\0020\030H\002J\b\020\037\032\0020\030H\002J\020\020 \032\0020\0302\006\020!\032\0020\"H\007J\b\020#\032\0020\030H\027J\b\020)\032\0020\030H\002J\b\020*\032\0020\030H\026J\b\020+\032\0020\030H\026J\006\020,\032\0020\030J\006\020-\032\0020\030J\b\020.\032\0020\030H\026J\b\020/\032\0020\030H\024R\032\020\005\032\0020\006X\016¢\006\016\n\000\032\004\b\007\020\b\"\004\b\t\020\nR\016\020\013\032\0020\fX\016¢\006\002\n\000R\016\020\r\032\0020\016X\016¢\006\002\n\000R\016\020\017\032\0020\016X\016¢\006\002\n\000R\016\020\020\032\0020\016X\016¢\006\002\n\000R\031\020\021\032\b\022\004\022\0020\0060\022¢\006\n\n\002\020\025\032\004\b\023\020\024R\032\020$\032\0020\016X\016¢\006\016\n\000\032\004\b%\020&\"\004\b'\020(¨\0060"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;", "<init>", "()V", "tempPassword", "", "getTempPassword", "()Ljava/lang/String;", "setTempPassword", "(Ljava/lang/String;)V", "needBinding", "", "backShiftTimes", "", "frontShiftTimes", "currentGear", "PERMISSION", "", "getPERMISSION", "()[Ljava/lang/String;", "[Ljava/lang/String;", "hasPermission", "checkPermission", "", "onPermissionsDenied", "requestCode", "perms", "", "onPermissionsGranted", "setLog", "android11CheckExternalStorageManager", "onEvent", "event", "Lcom/ltwoo/estep/module/device/detail_2501/event/PasswordEvent;", "initData", "tryCount", "getTryCount", "()I", "setTryCount", "(I)V", "getFirmwareVersion", "initView", "initListener", "addEquipment", "saveEquipmentData", "finish", "onDestroy", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class Detail7402Activity extends BaseBindingActivity<Act7402DeviceDetailBinding> {
  private final String[] PERMISSION = new String[] { "android.permission.WRITE_EXTERNAL_STORAGE" };
  
  private int backShiftTimes;
  
  private int currentGear = 1;
  
  private int frontShiftTimes;
  
  private boolean needBinding;
  
  private String tempPassword = "";
  
  private int tryCount;
  
  private final void android11CheckExternalStorageManager() {
    if (ExtensionsKt.isAndroid11()) {
      if (Environment.isExternalStorageManager())
        setLog(); 
    } else {
      setLog();
    } 
  }
  
  private final void checkPermission() {
    Activity activity = (Activity)this;
    String str = getString(R.string.requires_the_following_permissions);
    String[] arrayOfString = this.PERMISSION;
    EasyPermissions.requestPermissions(activity, str, 0, Arrays.<String>copyOf(arrayOfString, arrayOfString.length));
  }
  
  private final void getFirmwareVersion() {
    if (this.tryCount == 2) {
      WaitDialog.dismiss();
      Context context = (Context)this;
      String str = getString(R.string.get_device_info_failed);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      finish();
      return;
    } 
    ThreadUtils.runOnUiThreadDelayed(new Detail7402Activity$$ExternalSyntheticLambda0(this), 100L);
  }
  
  private static final void getFirmwareVersion$lambda$0(Detail7402Activity paramDetail7402Activity) {
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_200100();
    BleTool.sendInstruct$default(bleTool, str1 + str2, new Detail7402Activity$getFirmwareVersion$1$1(), null, 4, null);
  }
  
  private final boolean hasPermission() {
    Context context = (Context)this;
    String[] arrayOfString = this.PERMISSION;
    return EasyPermissions.hasPermissions(context, Arrays.<String>copyOf(arrayOfString, arrayOfString.length));
  }
  
  private static final void initListener$lambda$2(Detail7402Activity paramDetail7402Activity, View paramView) {
    paramDetail7402Activity.finish();
  }
  
  private static final void initListener$lambda$3(Detail7402Activity paramDetail7402Activity, View paramView) {
    if (paramDetail7402Activity.currentGear > 1) {
      VibrateUtils.vibrate(15L);
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_010100();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    } 
  }
  
  private static final void initListener$lambda$4(Detail7402Activity paramDetail7402Activity, View paramView) {
    if (paramDetail7402Activity.currentGear < DeviceConfig2501.INSTANCE.getSpeed()) {
      VibrateUtils.vibrate(15L);
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_000100();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    } 
  }
  
  private static final void initListener$lambda$5(Detail7402Activity paramDetail7402Activity, View paramView) {
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2501.INSTANCE.getC_210100();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    paramDetail7402Activity.startActivity((new Intent((Context)paramDetail7402Activity, DeviceManage7402Activity.class)).putExtra("version", ((Act7402DeviceDetailBinding)paramDetail7402Activity.getBinding()).deviceVersion.getText().toString()));
  }
  
  private static final void initListener$lambda$6(Detail7402Activity paramDetail7402Activity, View paramView) {
    CustomDialog.build().setMaskColor(paramDetail7402Activity.getColor(R.color.dialogMaskColor)).setCustomView(new Detail7402Activity$initListener$5$1(R.layout.dialog_tip_img)).show();
  }
  
  private static final boolean initView$lambda$1(WaitDialog paramWaitDialog) {
    WaitDialog.dismiss();
    return false;
  }
  
  private final void setLog() {
    LogUtils.getConfig().setDir(PathUtils.getExternalStoragePath()).setBorderSwitch(false).setLogHeadSwitch(false).setLog2FileSwitch(true).setSaveDays(3).setConsoleFilter(6);
  }
  
  public final void addEquipment() {
    // Byte code:
    //   0: new java/util/HashMap
    //   3: dup
    //   4: invokespecial <init> : ()V
    //   7: astore #4
    //   9: aload #4
    //   11: checkcast java/util/Map
    //   14: astore_3
    //   15: getstatic com/ltwoo/estep/ble/BleTool.INSTANCE : Lcom/ltwoo/estep/ble/BleTool;
    //   18: invokevirtual getMBleDevice : ()Lcom/clj/fastble/data/BleDevice;
    //   21: astore_1
    //   22: aload_1
    //   23: invokestatic checkNotNull : (Ljava/lang/Object;)V
    //   26: aload_3
    //   27: ldc_w 'snNumber'
    //   30: aload_1
    //   31: invokevirtual getName : ()Ljava/lang/String;
    //   34: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   39: pop
    //   40: aload_3
    //   41: ldc_w 'name'
    //   44: aload_0
    //   45: invokevirtual getBinding : ()Landroidx/viewbinding/ViewBinding;
    //   48: checkcast com/ltwoo/estep/databinding/Act7402DeviceDetailBinding
    //   51: getfield deviceName : Landroid/widget/TextView;
    //   54: invokevirtual getText : ()Ljava/lang/CharSequence;
    //   57: invokevirtual toString : ()Ljava/lang/String;
    //   60: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   65: pop
    //   66: aload_3
    //   67: ldc_w 'version'
    //   70: aload_0
    //   71: invokevirtual getBinding : ()Landroidx/viewbinding/ViewBinding;
    //   74: checkcast com/ltwoo/estep/databinding/Act7402DeviceDetailBinding
    //   77: getfield deviceVersion : Landroid/widget/TextView;
    //   80: invokevirtual getText : ()Ljava/lang/CharSequence;
    //   83: invokevirtual toString : ()Ljava/lang/String;
    //   86: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   91: pop
    //   92: aload_3
    //   93: ldc_w 'deviceId'
    //   96: getstatic com/ltwoo/estep/ble/InstructChar.INSTANCE : Lcom/ltwoo/estep/ble/InstructChar;
    //   99: invokevirtual getCHAR_DEVICE_ID : ()Ljava/lang/String;
    //   102: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   107: pop
    //   108: getstatic com/ltwoo/estep/ble/BleTool.INSTANCE : Lcom/ltwoo/estep/ble/BleTool;
    //   111: invokevirtual getMBleDevice : ()Lcom/clj/fastble/data/BleDevice;
    //   114: astore_1
    //   115: aload_1
    //   116: ifnull -> 130
    //   119: aload_1
    //   120: invokevirtual getMac : ()Ljava/lang/String;
    //   123: astore_2
    //   124: aload_2
    //   125: astore_1
    //   126: aload_2
    //   127: ifnonnull -> 133
    //   130: ldc ''
    //   132: astore_1
    //   133: aload_3
    //   134: ldc_w 'mac'
    //   137: aload_1
    //   138: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   143: pop
    //   144: aload_3
    //   145: ldc_w 'password'
    //   148: getstatic com/ltwoo/estep/ble/BleTool.INSTANCE : Lcom/ltwoo/estep/ble/BleTool;
    //   151: invokevirtual getPassword : ()Ljava/lang/String;
    //   154: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   159: pop
    //   160: getstatic com/ltwoo/estep/api/RetrofitManager.INSTANCE : Lcom/ltwoo/estep/api/RetrofitManager;
    //   163: invokevirtual getService : ()Lcom/ltwoo/estep/api/ApiService;
    //   166: aload #4
    //   168: invokeinterface addEquipment : (Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    //   173: invokestatic io : ()Lio/reactivex/rxjava3/core/Scheduler;
    //   176: invokevirtual subscribeOn : (Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    //   179: invokestatic mainThread : ()Lio/reactivex/rxjava3/core/Scheduler;
    //   182: invokevirtual observeOn : (Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    //   185: new com/ltwoo/estep/module/device/detail_7402/Detail7402Activity$addEquipment$1
    //   188: dup
    //   189: aload_0
    //   190: invokespecial <init> : (Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)V
    //   193: checkcast io/reactivex/rxjava3/core/Observer
    //   196: invokevirtual subscribe : (Lio/reactivex/rxjava3/core/Observer;)V
    //   199: return
  }
  
  public void finish() {
    if (WaitDialog.getInstance().isShow())
      WaitDialog.dismiss(); 
    if (this.needBinding)
      ActivityUtils.finishActivity(FindDeviceActivity.class); 
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_210100();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    BleManager.getInstance().clearCharacterCallback(BleTool.INSTANCE.getMBleDevice());
    if (BleManager.getInstance().isConnected(BleTool.INSTANCE.getMBleDevice()))
      BleManager.getInstance().disconnect(BleTool.INSTANCE.getMBleDevice()); 
    DeviceConfig2501.INSTANCE.reset();
    BleTool.INSTANCE.reset();
    super.finish();
  }
  
  public final String[] getPERMISSION() {
    return this.PERMISSION;
  }
  
  public final String getTempPassword() {
    return this.tempPassword;
  }
  
  public final int getTryCount() {
    return this.tryCount;
  }
  
  public void initData() {
    EventBus.getDefault().register(this);
    if (AppConfig.getEnvironment() == AppConfig.EnvironmentEnum.DEBUG)
      if (!hasPermission()) {
        checkPermission();
      } else {
        android11CheckExternalStorageManager();
      }  
    BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
    Intrinsics.checkNotNull(bleDevice);
    String str3 = bleDevice.getName();
    String str2 = str3;
    if (str3 == null)
      str2 = "000000"; 
    TextView textView = ((Act7402DeviceDetailBinding)getBinding()).include.tvTitle;
    str3 = getString(R.string.device_detail_title);
    str2 = str2.substring(str2.length() - 6, str2.length());
    Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
    textView.setText(str3 + "-" + str2);
    textView = ((Act7402DeviceDetailBinding)getBinding()).deviceName;
    str2 = getIntent().getStringExtra("model");
    if (str2 != null) {
      str2 = str2;
    } else {
      int j;
      DeviceType deviceType = BleTool.INSTANCE.getDeviceType();
      if (deviceType == null) {
        j = -1;
      } else {
        j = WhenMappings.$EnumSwitchMapping$0[deviceType.ordinal()];
      } 
      str3 = "SG-EF0502";
      str2 = str3;
      if (j != 1)
        if (j != 2) {
          str2 = str3;
        } else {
          str2 = "SG-EF1414";
        }  
      str2 = str2;
    } 
    textView.setText(str2);
    Intent intent = getIntent();
    byte b = 0;
    this.needBinding = intent.getBooleanExtra("needBinding", false);
    BleTool bleTool = BleTool.INSTANCE;
    str3 = getIntent().getStringExtra("password");
    String str1 = str3;
    if (str3 == null)
      str1 = "000"; 
    bleTool.setPassword(str1);
    str3 = BleTool.INSTANCE.getPassword();
    int i = str3.length();
    str1 = "";
    while (b < i) {
      String str = Integer.toString(str3.charAt(b), CharsKt.checkRadix(16));
      Intrinsics.checkNotNullExpressionValue(str, "toString(...)");
      str1 = str1 + str;
      b++;
    } 
    InstructChar.INSTANCE.setSEND_PASSWORD(str1);
  }
  
  public void initListener() {
    ((Act7402DeviceDetailBinding)getBinding()).include.ivBack.setOnClickListener(new Detail7402Activity$$ExternalSyntheticLambda1(this));
    ClickUtils.applySingleDebouncing((View)((Act7402DeviceDetailBinding)getBinding()).gearUp, 300L, new Detail7402Activity$$ExternalSyntheticLambda2(this));
    ClickUtils.applySingleDebouncing((View)((Act7402DeviceDetailBinding)getBinding()).gearDown, 300L, new Detail7402Activity$$ExternalSyntheticLambda3(this));
    ((Act7402DeviceDetailBinding)getBinding()).ivManage.setOnClickListener(new Detail7402Activity$$ExternalSyntheticLambda4(this));
    ClickUtils.applySingleDebouncing((View)((Act7402DeviceDetailBinding)getBinding()).ivRevoke, 500L, new Detail7402Activity$$ExternalSyntheticLambda5(this));
  }
  
  public void initView() {
    WaitDialog.show(getString(R.string.loading)).setOnBackPressedListener(new Detail7402Activity$$ExternalSyntheticLambda6());
    BleManager.getInstance().notify(BleTool.INSTANCE.getMBleDevice(), BleDefinedUUIDs.Service.NORDIC_UART.toString(), BleDefinedUUIDs.Characteristic.TX_CHARACTERISTIC.toString(), new Detail7402Activity$initView$2());
  }
  
  protected void onDestroy() {
    BleManager.getInstance().destroy();
    EventBus.getDefault().unregister(this);
    super.onDestroy();
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onEvent(PasswordEvent paramPasswordEvent) {
    Intrinsics.checkNotNullParameter(paramPasswordEvent, "event");
    this.tempPassword = paramPasswordEvent.password;
  }
  
  public void onPermissionsDenied(int paramInt, List<String> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "perms");
  }
  
  public void onPermissionsGranted(int paramInt, List<String> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "perms");
    super.onPermissionsGranted(paramInt, paramList);
    android11CheckExternalStorageManager();
  }
  
  public final void saveEquipmentData() {
    HashMap<Object, Object> hashMap2 = new HashMap<>();
    HashMap<Object, Object> hashMap1 = hashMap2;
    BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
    Intrinsics.checkNotNull(bleDevice);
    hashMap1.put("snNumber", bleDevice.getName());
    hashMap1.put("forwardDialNum", String.valueOf(this.frontShiftTimes));
    hashMap1.put("dialBackNum", String.valueOf(this.backShiftTimes));
    hashMap1.put("quickSeparation", String.valueOf(DeviceConfig2501.INSTANCE.getSpeed()));
    RetrofitManager.INSTANCE.getService().saveEquipmentData(hashMap2).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new Detail7402Activity$saveEquipmentData$1(this));
  }
  
  public final void setTempPassword(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    this.tempPassword = paramString;
  }
  
  public final void setTryCount(int paramInt) {
    this.tryCount = paramInt;
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_7402/Detail7402Activity$addEquipment$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail7402Activity$addEquipment$1 extends RxSubscriber<BaseBean> {
    final Detail7402Activity this$0;
    
    Detail7402Activity$addEquipment$1() {
      super((Context)param1Detail7402Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        Detail7402Activity detail7402Activity = Detail7402Activity.this;
        int i = param1BaseBean.code;
        if (i != 200) {
          Context context;
          if (i != 202) {
            context = (Context)detail7402Activity;
            String str = detail7402Activity.getString(R.string.binding_device_failed_hint);
            Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
            ExtensionsKt.showToast(context, str);
            detail7402Activity.finish();
          } else {
            Context context1 = (Context)detail7402Activity;
            String str = ((BaseBean)context).msg;
            Intrinsics.checkNotNullExpressionValue(str, "msg");
            ExtensionsKt.showToast(context1, str);
            detail7402Activity.finish();
          } 
        } else {
          Context context = (Context)detail7402Activity;
          String str = detail7402Activity.getString(R.string.binding_device_succeeded);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context, str);
          BleTool.INSTANCE.setBind(true);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_7402/Detail7402Activity$getFirmwareVersion$1$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail7402Activity$getFirmwareVersion$1$1 extends BleWriteCallback {
    final Detail7402Activity this$0;
    
    public void onWriteFailure(BleException param1BleException) {
      int i = Detail7402Activity.this.getTryCount();
      Detail7402Activity.this.setTryCount(i + 1);
      Detail7402Activity.this.getFirmwareVersion();
    }
    
    public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_0B00();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initListener$5$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail7402Activity$initListener$5$1 extends OnBindView<CustomDialog> {
    final Detail7402Activity this$0;
    
    Detail7402Activity$initListener$5$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_060100();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      Detail7402Activity detail7402Activity = Detail7402Activity.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(detail7402Activity.getString(R.string.are_you_sure_to_reset_to_zero));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new Detail7402Activity$initListener$5$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new Detail7402Activity$initListener$5$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000!\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\020\022\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\022\020\004\032\0020\0032\b\020\005\032\004\030\0010\006H\026J\022\020\007\032\0020\0032\b\020\b\032\004\030\0010\tH\027¨\006\n"}, d2 = {"com/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2", "Lcom/clj/fastble/callback/BleNotifyCallback;", "onNotifySuccess", "", "onNotifyFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "onCharacteristicChanged", "data", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail7402Activity$initView$2 extends BleNotifyCallback {
    final Detail7402Activity this$0;
    
    private static final void onCharacteristicChanged$lambda$3(byte[] param1ArrayOfbyte, Detail7402Activity param1Detail7402Activity) {
      LogUtils.eTag("onSuccessChar", new Object[] { ByteTransformUtil.bytesToHex(param1ArrayOfbyte) });
      String str1 = ByteTransformUtil.bytesToHex(param1ArrayOfbyte);
      Intrinsics.checkNotNullExpressionValue(str1, "bytesToHex(...)");
      String str2 = str1.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str2, "toUpperCase(...)");
      String str3 = str2;
      str1 = "EEEEEE";
      int i = 0;
      int j = 0;
      if (StringsKt.contains$default(str3, str1, false, 2, null)) {
        TipDialog.show(param1Detail7402Activity.getString(R.string.password_error), WaitDialog.TYPE.ERROR, 500L).setDialogLifecycleCallback(new Detail7402Activity$initView$2$onCharacteristicChanged$1$1());
      } else {
        DeviceConfig2501 deviceConfig2501;
        String str = InstructChar.getANSWER_HEAD_2501();
        if (StringsKt.contains$default(str3, str + "0009", false, 2, null) || StringsKt.contains$default(str3, str + "0109", false, 2, null) || StringsKt.contains$default(str3, str + "0209", false, 2, null) || StringsKt.contains$default(str3, str + "0309", false, 2, null) || StringsKt.contains$default(str3, str + "0409", false, 2, null) || StringsKt.contains$default(str3, str + "0509", false, 2, null) || StringsKt.contains$default(str3, str + "0609", false, 2, null) || StringsKt.contains$default(str3, str + "09", false, 2, null)) {
          deviceConfig2501 = DeviceConfig2501.INSTANCE;
          BleTool bleTool = BleTool.INSTANCE;
          str2 = str2.substring(18, 20);
          Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
          deviceConfig2501.setCurrentBackGear(Integer.parseInt(bleTool.getRealData(str2)));
          param1Detail7402Activity.currentGear = DeviceConfig2501.INSTANCE.getCurrentBackGear();
          (Detail7402Activity.access$getBinding(param1Detail7402Activity)).tvBackGear.setText(String.valueOf(DeviceConfig2501.INSTANCE.getCurrentBackGear()));
          (Detail7402Activity.access$getBinding(param1Detail7402Activity)).gvBack.setMaxNum(DeviceConfig2501.INSTANCE.getSpeed());
          (Detail7402Activity.access$getBinding(param1Detail7402Activity)).gvBack.setSelectGear(DeviceConfig2501.INSTANCE.getCurrentBackGear());
          return;
        } 
        if (StringsKt.contains$default((CharSequence)deviceConfig2501, str + "0A01", false, 2, null)) {
          BleTool bleTool = BleTool.INSTANCE;
          str2 = str2.substring(18, 20);
          Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
          i = Integer.parseInt(bleTool.getRealData(str2));
          (Detail7402Activity.access$getBinding(param1Detail7402Activity)).batteryTxt.setText(i + "%");
          if (i > 100) {
            (Detail7402Activity.access$getBinding(param1Detail7402Activity)).batteryTxt.setVisibility(8);
          } else {
            (Detail7402Activity.access$getBinding(param1Detail7402Activity)).batteryTxt.setVisibility(0);
          } 
          if (i > 100) {
            (Detail7402Activity.access$getBinding(param1Detail7402Activity)).ivBattery.setImageResource(R.drawable.ic_battery_charging);
          } else if (81 <= i && i < 101) {
            (Detail7402Activity.access$getBinding(param1Detail7402Activity)).ivBattery.setImageResource(R.drawable.ic_battery_100);
          } else if (61 <= i && i < 81) {
            (Detail7402Activity.access$getBinding(param1Detail7402Activity)).ivBattery.setImageResource(R.drawable.ic_battery_75);
          } else if (31 <= i && i < 61) {
            (Detail7402Activity.access$getBinding(param1Detail7402Activity)).ivBattery.setImageResource(R.drawable.ic_battery_50);
          } else if (5 <= i && i < 31) {
            (Detail7402Activity.access$getBinding(param1Detail7402Activity)).ivBattery.setImageResource(R.drawable.ic_battery_30);
            Animation animation = AnimationUtils.loadAnimation((Context)param1Detail7402Activity, R.anim.big_to_small);
            Intrinsics.checkNotNullExpressionValue(animation, "loadAnimation(...)");
            (Detail7402Activity.access$getBinding(param1Detail7402Activity)).ivBattery.startAnimation(animation);
          } else if (i >= 0 && i < 6) {
            (Detail7402Activity.access$getBinding(param1Detail7402Activity)).ivBattery.setImageResource(R.drawable.ic_battery_25);
            Animation animation = AnimationUtils.loadAnimation((Context)param1Detail7402Activity, R.anim.big_to_small);
            Intrinsics.checkNotNullExpressionValue(animation, "loadAnimation(...)");
            (Detail7402Activity.access$getBinding(param1Detail7402Activity)).ivBattery.startAnimation(animation);
          } 
        } else {
          String str4;
          String str5;
          BleTool bleTool;
          boolean bool = StringsKt.contains$default((CharSequence)deviceConfig2501, str + "0B01", false, 2, null);
          str1 = "";
          if (bool) {
            bleTool = BleTool.INSTANCE;
            str2 = str2.substring(18, 20);
            Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
            str2 = bleTool.getRealData(str2);
            DeviceConfig2501.INSTANCE.setFirmware_version(str2);
            str2 = ExtensionsKt.addZeroForNum(str2, 3);
            for (i = j; i < str2.length(); i++) {
              char c = str2.charAt(i);
              str1 = str1 + "." + c;
            } 
            TextView textView = (Detail7402Activity.access$getBinding(param1Detail7402Activity)).deviceVersion;
            str1 = str1.substring(1);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            textView.setText("v" + str1);
            if (param1Detail7402Activity.needBinding)
              param1Detail7402Activity.addEquipment(); 
            BleTool bleTool1 = BleTool.INSTANCE;
            str5 = InstructChar.getSEND_HEAD_2501();
            str4 = Command_2501.INSTANCE.getC_0900();
            BleTool.sendInstruct$default(bleTool1, str5 + str4, null, null, 6, null);
            ThreadUtils.runOnUiThreadDelayed(new Detail7402Activity$initView$2$$ExternalSyntheticLambda1(), 100L);
            ThreadUtils.runOnUiThreadDelayed(new Detail7402Activity$initView$2$$ExternalSyntheticLambda2(), 200L);
            WaitDialog.dismiss();
          } else if (StringsKt.contains$default((CharSequence)bleTool, str + "10", false, 2, null)) {
            EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
          } else if (StringsKt.contains$default((CharSequence)bleTool, str + "14", false, 2, null)) {
            bleTool = BleTool.INSTANCE;
            str1 = str5.substring(22, 26);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            i = Integer.parseInt(bleTool.getRealData(str1));
            bleTool = BleTool.INSTANCE;
            str1 = str5.substring(18, 22);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            ((Detail7402Activity)str4).backShiftTimes = i + Integer.parseInt(bleTool.getRealData(str1)) * 65536;
            EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
            if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
              str4.saveEquipmentData(); 
          } else {
            String str6;
            if (StringsKt.contains$default((CharSequence)bleTool, str + "17", false, 2, null)) {
              if (StringsKt.contains$default((CharSequence)bleTool, "FFFFFF", false, 2, null)) {
                str5 = str4.getTempPassword();
                j = str5.length();
                while (i < j) {
                  str6 = Integer.toString(str5.charAt(i), CharsKt.checkRadix(16));
                  Intrinsics.checkNotNullExpressionValue(str6, "toString(...)");
                  str1 = str1 + str6;
                  i++;
                } 
                BleTool.INSTANCE.setPassword(str4.getTempPassword());
                InstructChar.INSTANCE.setSEND_PASSWORD(str1);
                Context context = (Context)str4;
                str4 = str4.getString(R.string.success);
                Intrinsics.checkNotNullExpressionValue(str4, "getString(...)");
                ExtensionsKt.showToast(context, str4);
              } 
            } else if (StringsKt.contains$default(str6, str + "18", false, 2, null)) {
              EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
            } else if (StringsKt.contains$default(str6, str + "19", false, 2, null)) {
              ActivityUtils.finishActivity(DeviceManage7402Activity.class);
              str4.finish();
            } else if (StringsKt.contains$default(str6, str + "20", false, 2, null)) {
              BleTool bleTool1 = BleTool.INSTANCE;
              str5 = str5.substring(18, 20);
              Intrinsics.checkNotNullExpressionValue(str5, "substring(...)");
              i = Integer.parseInt(bleTool1.getRealData(str5));
              DeviceConfig2501.INSTANCE.setSpeed(i);
              if (i > 5) {
                (Detail7402Activity.access$getBinding((Detail7402Activity)str4)).gvBack.setMinimumHeight(6.0F);
                (Detail7402Activity.access$getBinding((Detail7402Activity)str4)).gvBack.setHorizontalSpace(4.5F);
                (Detail7402Activity.access$getBinding((Detail7402Activity)str4)).gvBack.setVerticalSpace(10.0F);
                (Detail7402Activity.access$getBinding((Detail7402Activity)str4)).gvBack.createGearView();
              } 
            } 
          } 
        } 
      } 
    }
    
    private static final void onCharacteristicChanged$lambda$3$lambda$1() {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_0A00();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    }
    
    private static final void onCharacteristicChanged$lambda$3$lambda$2() {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_1400();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    }
    
    public void onCharacteristicChanged(byte[] param1ArrayOfbyte) {
      Detail7402Activity detail7402Activity = Detail7402Activity.this;
      detail7402Activity.runOnUiThread(new Detail7402Activity$initView$2$$ExternalSyntheticLambda0(param1ArrayOfbyte, detail7402Activity));
    }
    
    public void onNotifyFailure(BleException param1BleException) {
      WaitDialog.dismiss();
    }
    
    public void onNotifySuccess() {
      LogUtils.eTag("onSuccess", new Object[] { "notify success" });
      Detail7402Activity.this.getFirmwareVersion();
    }
    
    @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2$onCharacteristicChanged$1$1", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/WaitDialog;", "onDismiss", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Detail7402Activity$initView$2$onCharacteristicChanged$1$1 extends DialogLifecycleCallback<WaitDialog> {
      final Detail7402Activity this$0;
      
      public void onDismiss(WaitDialog param1WaitDialog) {
        super.onDismiss((BaseDialog)param1WaitDialog);
        Detail7402Activity.this.finish();
      }
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2$onCharacteristicChanged$1$1", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/WaitDialog;", "onDismiss", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail7402Activity$initView$2$onCharacteristicChanged$1$1 extends DialogLifecycleCallback<WaitDialog> {
    final Detail7402Activity this$0;
    
    public void onDismiss(WaitDialog param1WaitDialog) {
      super.onDismiss((BaseDialog)param1WaitDialog);
      Detail7402Activity.this.finish();
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_7402/Detail7402Activity$saveEquipmentData$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail7402Activity$saveEquipmentData$1 extends RxSubscriber<BaseBean> {
    Detail7402Activity$saveEquipmentData$1(Detail7402Activity param1Detail7402Activity) {
      super((Context)param1Detail7402Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {}
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_7402\Detail7402Activity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */