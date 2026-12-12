package com.ltwoo.estep.module.device.detail_2501;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Environment;
import android.view.View;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentStatePagerAdapter;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;
import com.angcyo.tablayout.DslTabLayout;
import com.angcyo.tablayout.delegate.ViewPager1Delegate;
import com.blankj.utilcode.util.ActivityUtils;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.LogUtils;
import com.blankj.utilcode.util.PathUtils;
import com.blankj.utilcode.util.ThreadUtils;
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
import com.ltwoo.estep.api.ApiService;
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
import com.ltwoo.estep.databinding.Act2501DeviceDetailBinding;
import com.ltwoo.estep.module.device.detail_2501.event.PasswordEvent;
import com.ltwoo.estep.module.device.detail_2501.fragment.FrontDerailleur2501Fragment;
import com.ltwoo.estep.module.device.detail_2501.fragment.RearDerailleur2501Fragment;
import com.ltwoo.estep.module.device.detail_2501.fragment.Shifter2501Fragment;
import com.ltwoo.estep.module.device.detail_2501.fragment.Shifter2501Fragment2;
import com.ltwoo.estep.module.device.detail_2501.fragment.Shifter2501Fragment3;
import com.ltwoo.estep.module.device.detail_2501.manage.DeviceManage2501Activity;
import com.ltwoo.estep.module.device.find_device.FindDeviceActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.view.ViewPagerForScrollView;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.concurrent.ThreadsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.CharsKt;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;
import pub.devrel.easypermissions.EasyPermissions;

@Metadata(d1 = {"\000N\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\005\n\002\020\013\n\000\n\002\020\b\n\002\b\005\n\002\020\021\n\002\b\004\n\002\030\002\n\002\b\006\n\002\020\002\n\002\b\003\n\002\020 \n\002\b\005\n\002\030\002\n\002\b\017\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\036\032\0020\fH\002J\b\020\037\032\0020 H\002J\036\020!\032\0020 2\006\020\"\032\0020\0162\f\020#\032\b\022\004\022\0020\0060$H\026J\036\020%\032\0020 2\006\020\"\032\0020\0162\f\020#\032\b\022\004\022\0020\0060$H\026J\b\020&\032\0020 H\002J\b\020'\032\0020 H\002J\020\020(\032\0020 2\006\020)\032\0020*H\007J\b\020+\032\0020 H\027J\b\0201\032\0020 H\002J\b\0202\032\0020 H\026J\b\0203\032\0020 H\026J\006\0204\032\0020 J\006\0205\032\0020 J\006\0206\032\0020 J\b\0207\032\0020 H\026J\b\0208\032\0020 H\024R\032\020\005\032\0020\006X\016¢\006\016\n\000\032\004\b\007\020\b\"\004\b\t\020\nR\016\020\013\032\0020\fX\016¢\006\002\n\000R\016\020\r\032\0020\016X\016¢\006\002\n\000R\016\020\017\032\0020\016X\016¢\006\002\n\000R\032\020\020\032\0020\006X\016¢\006\016\n\000\032\004\b\021\020\b\"\004\b\022\020\nR\031\020\023\032\b\022\004\022\0020\0060\024¢\006\n\n\002\020\027\032\004\b\025\020\026R\032\020\030\032\0020\031X\016¢\006\016\n\000\032\004\b\032\020\033\"\004\b\034\020\035R\032\020,\032\0020\016X\016¢\006\016\n\000\032\004\b-\020.\"\004\b/\0200¨\0069"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/Act2501DeviceDetailBinding;", "<init>", "()V", "tempPassword", "", "getTempPassword", "()Ljava/lang/String;", "setTempPassword", "(Ljava/lang/String;)V", "needBinding", "", "backShiftTimes", "", "frontShiftTimes", "externalIP", "getExternalIP", "setExternalIP", "PERMISSION", "", "getPERMISSION", "()[Ljava/lang/String;", "[Ljava/lang/String;", "tab3", "Landroidx/fragment/app/Fragment;", "getTab3", "()Landroidx/fragment/app/Fragment;", "setTab3", "(Landroidx/fragment/app/Fragment;)V", "hasPermission", "checkPermission", "", "onPermissionsDenied", "requestCode", "perms", "", "onPermissionsGranted", "setLog", "android11CheckExternalStorageManager", "onEvent", "event", "Lcom/ltwoo/estep/module/device/detail_2501/event/PasswordEvent;", "initData", "tryCount", "getTryCount", "()I", "setTryCount", "(I)V", "getFirmwareVersion", "initView", "initListener", "addEquipment", "activateEquipment", "saveEquipmentData", "finish", "onDestroy", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class Detail2501Activity extends BaseBindingActivity<Act2501DeviceDetailBinding> {
  private final String[] PERMISSION = new String[] { "android.permission.WRITE_EXTERNAL_STORAGE" };
  
  private int backShiftTimes;
  
  private String externalIP = "";
  
  private int frontShiftTimes;
  
  private boolean needBinding;
  
  private Fragment tab3 = (Fragment)new Shifter2501Fragment();
  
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
    ThreadUtils.runOnUiThreadDelayed(new Detail2501Activity$$ExternalSyntheticLambda0(this), 100L);
  }
  
  private static final void getFirmwareVersion$lambda$1(Detail2501Activity paramDetail2501Activity) {
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2501.INSTANCE.getC_200100();
    BleTool.sendInstruct$default(bleTool, str2 + str1, new Detail2501Activity$getFirmwareVersion$1$1(), null, 4, null);
  }
  
  private final boolean hasPermission() {
    Context context = (Context)this;
    String[] arrayOfString = this.PERMISSION;
    return EasyPermissions.hasPermissions(context, Arrays.<String>copyOf(arrayOfString, arrayOfString.length));
  }
  
  private static final Unit initData$lambda$0(Detail2501Activity paramDetail2501Activity) {
    String str = ExtensionsKt.getExternalIP();
    Intrinsics.checkNotNull(str);
    paramDetail2501Activity.externalIP = str;
    return Unit.INSTANCE;
  }
  
  private static final void initListener$lambda$3(Detail2501Activity paramDetail2501Activity, View paramView) {
    paramDetail2501Activity.finish();
  }
  
  private static final void initListener$lambda$4(Detail2501Activity paramDetail2501Activity, View paramView) {
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2501.INSTANCE.getC_210100();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    paramDetail2501Activity.startActivity((new Intent((Context)paramDetail2501Activity, DeviceManage2501Activity.class)).putExtra("version", ((Act2501DeviceDetailBinding)paramDetail2501Activity.getBinding()).deviceVersion.getText().toString()));
  }
  
  private static final Unit initListener$lambda$5(Detail2501Activity paramDetail2501Activity, int paramInt1, int paramInt2, boolean paramBoolean1, boolean paramBoolean2) {
    if (paramInt1 != -1)
      ((Act2501DeviceDetailBinding)paramDetail2501Activity.getBinding()).vpCtrl.setCurrentItem(paramInt2); 
    if (paramInt2 != 0 && paramBoolean2) {
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_210100();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    } 
    return Unit.INSTANCE;
  }
  
  private static final boolean initView$lambda$2(WaitDialog paramWaitDialog) {
    WaitDialog.dismiss();
    return false;
  }
  
  private final void setLog() {
    LogUtils.getConfig().setDir(PathUtils.getExternalStoragePath()).setBorderSwitch(false).setLogHeadSwitch(false).setLog2FileSwitch(true).setSaveDays(3).setConsoleFilter(6);
  }
  
  public final void activateEquipment() {
    ApiService apiService = RetrofitManager.INSTANCE.getService();
    BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
    Intrinsics.checkNotNull(bleDevice);
    apiService.activateEquipment(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", bleDevice.getName()), TuplesKt.to("ipStr", this.externalIP) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new Detail2501Activity$activateEquipment$1(this));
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
    //   48: checkcast com/ltwoo/estep/databinding/Act2501DeviceDetailBinding
    //   51: getfield deviceName : Landroid/widget/TextView;
    //   54: invokevirtual getText : ()Ljava/lang/CharSequence;
    //   57: invokevirtual toString : ()Ljava/lang/String;
    //   60: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   65: pop
    //   66: aload_3
    //   67: ldc_w 'version'
    //   70: aload_0
    //   71: invokevirtual getBinding : ()Landroidx/viewbinding/ViewBinding;
    //   74: checkcast com/ltwoo/estep/databinding/Act2501DeviceDetailBinding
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
    //   185: new com/ltwoo/estep/module/device/detail_2501/Detail2501Activity$addEquipment$1
    //   188: dup
    //   189: aload_0
    //   190: invokespecial <init> : (Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;)V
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
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2501.INSTANCE.getC_210100();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    BleManager.getInstance().clearCharacterCallback(BleTool.INSTANCE.getMBleDevice());
    if (BleManager.getInstance().isConnected(BleTool.INSTANCE.getMBleDevice()))
      BleManager.getInstance().disconnect(BleTool.INSTANCE.getMBleDevice()); 
    DeviceConfig2501.INSTANCE.reset();
    BleTool.INSTANCE.reset();
    super.finish();
  }
  
  public final String getExternalIP() {
    return this.externalIP;
  }
  
  public final String[] getPERMISSION() {
    return this.PERMISSION;
  }
  
  public final Fragment getTab3() {
    return this.tab3;
  }
  
  public final String getTempPassword() {
    return this.tempPassword;
  }
  
  public final int getTryCount() {
    return this.tryCount;
  }
  
  public void initData() {
    ThreadsKt.thread$default(false, false, null, null, 0, new Detail2501Activity$$ExternalSyntheticLambda5(this), 31, null);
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
    String str1 = str3;
    if (str3 == null)
      str1 = "000000"; 
    TextView textView1 = ((Act2501DeviceDetailBinding)getBinding()).include.tvTitle;
    String str5 = getString(R.string.device_detail_title);
    str1 = str1.substring(str1.length() - 6, str1.length());
    Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
    textView1.setText(str5 + "-" + str1);
    TextView textView2 = ((Act2501DeviceDetailBinding)getBinding()).deviceName;
    str1 = getIntent().getStringExtra("model");
    String str2 = "";
    byte b2 = 0;
    if (str1 != null) {
      str1 = str1;
    } else {
      int j;
      DeviceType deviceType = BleTool.INSTANCE.getDeviceType();
      if (deviceType == null) {
        j = -1;
      } else {
        j = WhenMappings.$EnumSwitchMapping$0[deviceType.ordinal()];
      } 
      if (j != 1) {
        if (j != 2) {
          if (j != 3) {
            str1 = "";
          } else {
            BleDevice bleDevice1 = BleTool.INSTANCE.getMBleDevice();
            Intrinsics.checkNotNull(bleDevice1);
            str1 = bleDevice1.getName();
            Intrinsics.checkNotNullExpressionValue(str1, "getName(...)");
            if (StringsKt.contains$default(str1, "250330", false, 2, null)) {
              str1 = "RD-ER1103B";
            } else {
              str1 = "RD-ER1203B";
            } 
          } 
        } else {
          BleDevice bleDevice1 = BleTool.INSTANCE.getMBleDevice();
          Intrinsics.checkNotNull(bleDevice1);
          str1 = bleDevice1.getName();
          Intrinsics.checkNotNullExpressionValue(str1, "getName(...)");
          if (StringsKt.contains$default(str1, "250321", false, 2, null)) {
            str1 = "RD-ER1103A";
          } else {
            str1 = "RD-ER1203A";
          } 
        } 
      } else {
        str1 = "RD-ER1201";
      } 
      str1 = str1;
    } 
    textView2.setText(str1);
    this.needBinding = getIntent().getBooleanExtra("needBinding", false);
    BleTool bleTool = BleTool.INSTANCE;
    String str4 = getIntent().getStringExtra("password");
    str1 = str4;
    if (str4 == null)
      str1 = "000"; 
    bleTool.setPassword(str1);
    str4 = BleTool.INSTANCE.getPassword();
    int i = str4.length();
    byte b1 = b2;
    str1 = str2;
    while (b1 < i) {
      str2 = Integer.toString(str4.charAt(b1), CharsKt.checkRadix(16));
      Intrinsics.checkNotNullExpressionValue(str2, "toString(...)");
      str1 = str1 + str2;
      b1++;
    } 
    InstructChar.INSTANCE.setSEND_PASSWORD(str1);
  }
  
  public void initListener() {
    ((Act2501DeviceDetailBinding)getBinding()).include.ivBack.setOnClickListener(new Detail2501Activity$$ExternalSyntheticLambda2(this));
    ClickUtils.applySingleDebouncing((View)((Act2501DeviceDetailBinding)getBinding()).ivManage, 1000L, new Detail2501Activity$$ExternalSyntheticLambda3(this));
    DslTabLayout dslTabLayout = ((Act2501DeviceDetailBinding)getBinding()).dslTabLayout;
    if (dslTabLayout != null)
      DslTabLayout.observeIndexChange$default(dslTabLayout, null, new Detail2501Activity$$ExternalSyntheticLambda4(this), 1, null); 
  }
  
  public void initView() {
    WaitDialog.show(getString(R.string.loading)).setOnBackPressedListener(new Detail2501Activity$$ExternalSyntheticLambda1());
    BleManager.getInstance().notify(BleTool.INSTANCE.getMBleDevice(), BleDefinedUUIDs.Service.NORDIC_UART.toString(), BleDefinedUUIDs.Characteristic.TX_CHARACTERISTIC.toString(), new Detail2501Activity$initView$2());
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
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    HashMap<Object, Object> hashMap2 = hashMap1;
    BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
    Intrinsics.checkNotNull(bleDevice);
    hashMap2.put("snNumber", bleDevice.getName());
    hashMap2.put("forwardDialNum", String.valueOf(this.frontShiftTimes));
    hashMap2.put("dialBackNum", String.valueOf(this.backShiftTimes));
    hashMap2.put("quickSeparation", String.valueOf(DeviceConfig2501.INSTANCE.getSpeed()));
    RetrofitManager.INSTANCE.getService().saveEquipmentData(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new Detail2501Activity$saveEquipmentData$1(this));
  }
  
  public final void setExternalIP(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    this.externalIP = paramString;
  }
  
  public final void setTab3(Fragment paramFragment) {
    Intrinsics.checkNotNullParameter(paramFragment, "<set-?>");
    this.tab3 = paramFragment;
  }
  
  public final void setTempPassword(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    this.tempPassword = paramString;
  }
  
  public final void setTryCount(int paramInt) {
    this.tryCount = paramInt;
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/Detail2501Activity$activateEquipment$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2501Activity$activateEquipment$1 extends RxSubscriber<BaseBean> {
    Detail2501Activity$activateEquipment$1(Detail2501Activity param1Detail2501Activity) {
      super((Context)param1Detail2501Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {}
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/Detail2501Activity$addEquipment$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2501Activity$addEquipment$1 extends RxSubscriber<BaseBean> {
    final Detail2501Activity this$0;
    
    Detail2501Activity$addEquipment$1() {
      super((Context)param1Detail2501Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        Context context;
        Detail2501Activity detail2501Activity = Detail2501Activity.this;
        int i = param1BaseBean.code;
        if (i != 200) {
          Context context1;
          String str;
          if (i != 202) {
            context1 = (Context)detail2501Activity;
            str = detail2501Activity.getString(R.string.binding_device_failed_hint);
            Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
            ExtensionsKt.showToast(context1, str);
          } else {
            context = (Context)str;
            String str1 = ((BaseBean)context1).msg;
            Intrinsics.checkNotNullExpressionValue(str1, "msg");
            ExtensionsKt.showToast(context, str1);
          } 
        } else {
          Context context1 = context;
          String str = context.getString(R.string.binding_device_succeeded);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context1, str);
          BleTool.INSTANCE.setBind(true);
          context.activateEquipment();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/Detail2501Activity$getFirmwareVersion$1$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2501Activity$getFirmwareVersion$1$1 extends BleWriteCallback {
    final Detail2501Activity this$0;
    
    public void onWriteFailure(BleException param1BleException) {
      int i = Detail2501Activity.this.getTryCount();
      Detail2501Activity.this.setTryCount(i + 1);
      Detail2501Activity.this.getFirmwareVersion();
    }
    
    public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_0B00();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    }
  }
  
  @Metadata(d1 = {"\000!\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\020\022\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\022\020\004\032\0020\0032\b\020\005\032\004\030\0010\006H\026J\022\020\007\032\0020\0032\b\020\b\032\004\030\0010\tH\027¨\006\n"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$2", "Lcom/clj/fastble/callback/BleNotifyCallback;", "onNotifySuccess", "", "onNotifyFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "onCharacteristicChanged", "data", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2501Activity$initView$2 extends BleNotifyCallback {
    final Detail2501Activity this$0;
    
    private static final void onCharacteristicChanged$lambda$3(byte[] param1ArrayOfbyte, Detail2501Activity param1Detail2501Activity) {
      LogUtils.eTag("onSuccessChar", new Object[] { ByteTransformUtil.bytesToHex(param1ArrayOfbyte) });
      String str1 = ByteTransformUtil.bytesToHex(param1ArrayOfbyte);
      Intrinsics.checkNotNullExpressionValue(str1, "bytesToHex(...)");
      String str2 = str1.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str2, "toUpperCase(...)");
      String str3 = str2;
      str1 = "EEEEEE";
      int i = 0;
      if (StringsKt.contains$default(str3, str1, false, 2, null)) {
        TipDialog.show(param1Detail2501Activity.getString(R.string.password_error), WaitDialog.TYPE.ERROR, 500L).setDialogLifecycleCallback(new Detail2501Activity$initView$2$onCharacteristicChanged$1$1());
      } else {
        String str = InstructChar.getANSWER_HEAD_2501();
        if (StringsKt.contains$default(str3, str + "0009", false, 2, null) || StringsKt.contains$default(str3, str + "0109", false, 2, null) || StringsKt.contains$default(str3, str + "0209", false, 2, null) || StringsKt.contains$default(str3, str + "0309", false, 2, null) || StringsKt.contains$default(str3, str + "0409", false, 2, null) || StringsKt.contains$default(str3, str + "0509", false, 2, null) || StringsKt.contains$default(str3, str + "0609", false, 2, null) || StringsKt.contains$default(str3, str + "09", false, 2, null)) {
          EventBus.getDefault().post(new BleAnswerEvent("notify", str2));
          return;
        } 
        if (StringsKt.contains$default(str3, str + "0A01", false, 2, null)) {
          BleTool bleTool = BleTool.INSTANCE;
          str2 = str2.substring(18, 20);
          Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
          i = Integer.parseInt(bleTool.getRealData(str2));
          (Detail2501Activity.access$getBinding(param1Detail2501Activity)).batteryTxt.setText(i + "%");
          if (i > 100) {
            (Detail2501Activity.access$getBinding(param1Detail2501Activity)).batteryTxt.setVisibility(8);
          } else {
            (Detail2501Activity.access$getBinding(param1Detail2501Activity)).batteryTxt.setVisibility(0);
          } 
          if (i > 100) {
            (Detail2501Activity.access$getBinding(param1Detail2501Activity)).ivBattery.setImageResource(R.drawable.ic_battery_charging);
          } else if (81 <= i && i < 101) {
            (Detail2501Activity.access$getBinding(param1Detail2501Activity)).ivBattery.setImageResource(R.drawable.ic_battery_100);
          } else if (61 <= i && i < 81) {
            (Detail2501Activity.access$getBinding(param1Detail2501Activity)).ivBattery.setImageResource(R.drawable.ic_battery_75);
          } else if (31 <= i && i < 61) {
            (Detail2501Activity.access$getBinding(param1Detail2501Activity)).ivBattery.setImageResource(R.drawable.ic_battery_50);
          } else if (5 <= i && i < 31) {
            (Detail2501Activity.access$getBinding(param1Detail2501Activity)).ivBattery.setImageResource(R.drawable.ic_battery_30);
            Animation animation = AnimationUtils.loadAnimation((Context)param1Detail2501Activity, R.anim.big_to_small);
            Intrinsics.checkNotNullExpressionValue(animation, "loadAnimation(...)");
            (Detail2501Activity.access$getBinding(param1Detail2501Activity)).ivBattery.startAnimation(animation);
          } else if (i >= 0 && i < 6) {
            (Detail2501Activity.access$getBinding(param1Detail2501Activity)).ivBattery.setImageResource(R.drawable.ic_battery_25);
            Animation animation = AnimationUtils.loadAnimation((Context)param1Detail2501Activity, R.anim.big_to_small);
            Intrinsics.checkNotNullExpressionValue(animation, "loadAnimation(...)");
            (Detail2501Activity.access$getBinding(param1Detail2501Activity)).ivBattery.startAnimation(animation);
          } 
        } else {
          String str4;
          BleTool bleTool;
          List<? extends Fragment> list;
          boolean bool = StringsKt.contains$default(str3, str + "0B01", false, 2, null);
          str1 = "";
          if (bool) {
            BleTool bleTool1 = BleTool.INSTANCE;
            str2 = str2.substring(18, 20);
            Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
            str2 = bleTool1.getRealData(str2);
            DeviceConfig2501.INSTANCE.setFirmware_version(str2);
            str2 = ExtensionsKt.addZeroForNum(str2, 3);
            for (i = 0; i < str2.length(); i++) {
              char c = str2.charAt(i);
              str1 = str1 + "." + c;
            } 
            TextView textView = (Detail2501Activity.access$getBinding(param1Detail2501Activity)).deviceVersion;
            str1 = str1.substring(1);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            textView.setText("v" + str1);
            if (param1Detail2501Activity.needBinding)
              param1Detail2501Activity.addEquipment(); 
            list = CollectionsKt.listOf((Object[])new Fragment[] { (Fragment)new RearDerailleur2501Fragment(), (Fragment)new FrontDerailleur2501Fragment(), param1Detail2501Activity.getTab3() });
            ViewPager1Delegate.Companion companion = ViewPager1Delegate.Companion;
            ViewPagerForScrollView viewPagerForScrollView = (Detail2501Activity.access$getBinding(param1Detail2501Activity)).vpCtrl;
            Intrinsics.checkNotNullExpressionValue(viewPagerForScrollView, "vpCtrl");
            ViewPager1Delegate.Companion.install$default(companion, (ViewPager)viewPagerForScrollView, (Detail2501Activity.access$getBinding(param1Detail2501Activity)).dslTabLayout, null, 4, null);
            (Detail2501Activity.access$getBinding(param1Detail2501Activity)).vpCtrl.setOffscreenPageLimit(2);
            (Detail2501Activity.access$getBinding(param1Detail2501Activity)).vpCtrl.setAdapter((PagerAdapter)new Detail2501Activity$initView$2$onCharacteristicChanged$1$3(list, param1Detail2501Activity.getSupportFragmentManager()));
            bleTool = BleTool.INSTANCE;
            str4 = InstructChar.getSEND_HEAD_2501();
            String str5 = Command_2501.INSTANCE.getC_0A00();
            BleTool.sendInstruct$default(bleTool, str4 + str5, null, null, 6, null);
            WaitDialog.dismiss();
            ThreadUtils.runOnUiThreadDelayed(new Detail2501Activity$initView$2$$ExternalSyntheticLambda2(), 100L);
          } else if (StringsKt.contains$default((CharSequence)list, str + "27", false, 2, null)) {
            str1 = bleTool.substring(18, 20);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            if (Intrinsics.areEqual(str1, "00")) {
              str1 = bleTool.substring(20, 22);
              Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
              switch (str1.hashCode()) {
                case 1539:
                  if (!str1.equals("03"))
                    break; 
                  str4.setTab3((Fragment)new Shifter2501Fragment3());
                  BleTool.INSTANCE.setShifterType("03");
                  return;
                case 1538:
                  if (!str1.equals("02"))
                    break; 
                  str4.setTab3((Fragment)new Shifter2501Fragment2());
                  BleTool.INSTANCE.setShifterType("02");
                  return;
                case 1537:
                  if (!str1.equals("01"))
                    break; 
                  str4.setTab3((Fragment)new Shifter2501Fragment());
                  BleTool.INSTANCE.setShifterType("01");
                  return;
              } 
              str4.setTab3((Fragment)new Shifter2501Fragment());
              BleTool.INSTANCE.setShifterType("01");
            } else {
              str1 = bleTool.substring(18, 20);
              Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
              if (Intrinsics.areEqual(str1, "01"))
                CustomDialog.build().setCancelable(false).setMaskColor(str4.getColor(R.color.dialogMaskColor)).setCustomView(new Detail2501Activity$initView$2$onCharacteristicChanged$1$5(R.layout.dialog_tip_2)).show(); 
            } 
          } else if (StringsKt.contains$default((CharSequence)list, str + "10", false, 2, null)) {
            EventBus.getDefault().post(new BleAnswerEvent("notify", (String)bleTool));
          } else if (StringsKt.contains$default((CharSequence)list, str + "11", false, 2, null)) {
            EventBus.getDefault().post(new BleAnswerEvent("notify", (String)bleTool));
          } else {
            BleTool bleTool1;
            String str5;
            BleTool bleTool2;
            if (StringsKt.contains$default((CharSequence)list, str + "14", false, 2, null)) {
              bleTool2 = BleTool.INSTANCE;
              str1 = bleTool.substring(22, 26);
              Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
              i = Integer.parseInt(bleTool2.getRealData(str1));
              bleTool2 = BleTool.INSTANCE;
              str1 = bleTool.substring(18, 22);
              Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
              ((Detail2501Activity)str4).backShiftTimes = i + Integer.parseInt(bleTool2.getRealData(str1)) * 65536;
              EventBus.getDefault().post(new BleAnswerEvent("notify", (String)bleTool));
              bleTool1 = BleTool.INSTANCE;
              str1 = InstructChar.getSEND_HEAD_2501();
              str5 = Command_2501.INSTANCE.getC_1500();
              BleTool.sendInstruct$default(bleTool1, str1 + str5, null, null, 6, null);
            } else {
              String str6;
              BleTool bleTool3;
              if (StringsKt.contains$default((CharSequence)bleTool2, str + "15", false, 2, null)) {
                BleTool bleTool4 = BleTool.INSTANCE;
                String str7 = str5.substring(22, 26);
                Intrinsics.checkNotNullExpressionValue(str7, "substring(...)");
                i = Integer.parseInt(bleTool4.getRealData(str7));
                bleTool3 = BleTool.INSTANCE;
                str6 = str5.substring(18, 22);
                Intrinsics.checkNotNullExpressionValue(str6, "substring(...)");
                ((Detail2501Activity)bleTool1).frontShiftTimes = i + Integer.parseInt(bleTool3.getRealData(str6)) * 65536;
                if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
                  bleTool1.saveEquipmentData(); 
                EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
              } else {
                String str7;
                String str8;
                if (StringsKt.contains$default((CharSequence)bleTool3, str + "17", false, 2, null)) {
                  if (StringsKt.contains$default((CharSequence)bleTool3, "FFFFFF", false, 2, null)) {
                    str5 = bleTool1.getTempPassword();
                    int j = str5.length();
                    while (i < j) {
                      str8 = Integer.toString(str5.charAt(i), CharsKt.checkRadix(16));
                      Intrinsics.checkNotNullExpressionValue(str8, "toString(...)");
                      str6 = str6 + str8;
                      i++;
                    } 
                    BleTool.INSTANCE.setPassword(bleTool1.getTempPassword());
                    InstructChar.INSTANCE.setSEND_PASSWORD(str6);
                    Context context = (Context)bleTool1;
                    str7 = bleTool1.getString(R.string.success);
                    Intrinsics.checkNotNullExpressionValue(str7, "getString(...)");
                    ExtensionsKt.showToast(context, str7);
                  } 
                } else if (StringsKt.contains$default(str8, str + "18", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str8, str + "19", false, 2, null)) {
                  ActivityUtils.finishActivity(DeviceManage2501Activity.class);
                  str7.finish();
                } else if (StringsKt.contains$default(str8, str + "1A", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str8, str + "1B", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str8, str + "1D", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str8, str + "20", false, 2, null)) {
                  BleTool bleTool4 = BleTool.INSTANCE;
                  str7 = str5.substring(18, 20);
                  Intrinsics.checkNotNullExpressionValue(str7, "substring(...)");
                  i = Integer.parseInt(bleTool4.getRealData(str7));
                  DeviceConfig2501.INSTANCE.setSpeed(i);
                } else if (StringsKt.contains$default(str8, str + "21", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str8, str + "22", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str8, str + "23", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str8, str + "26", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str8, str + "29", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str8, str + "2A", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str8, str + "2B", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str8, str + "2C", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str8, str + "2D", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str8, str + "2F", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } 
              } 
            } 
          } 
        } 
      } 
    }
    
    private static final void onCharacteristicChanged$lambda$3$lambda$2() {
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_1400();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    }
    
    private static final void onNotifySuccess$lambda$0(Detail2501Activity param1Detail2501Activity) {
      param1Detail2501Activity.getFirmwareVersion();
    }
    
    public void onCharacteristicChanged(byte[] param1ArrayOfbyte) {
      Detail2501Activity detail2501Activity = Detail2501Activity.this;
      detail2501Activity.runOnUiThread(new Detail2501Activity$initView$2$$ExternalSyntheticLambda0(param1ArrayOfbyte, detail2501Activity));
    }
    
    public void onNotifyFailure(BleException param1BleException) {
      WaitDialog.dismiss();
    }
    
    public void onNotifySuccess() {
      LogUtils.eTag("onSuccess", new Object[] { "notify success" });
      if (BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2501) {
        BleTool bleTool = BleTool.INSTANCE;
        String str2 = InstructChar.getSEND_HEAD_2501();
        String str1 = Command_2501.INSTANCE.getC_270100();
        BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
      } 
      ThreadUtils.runOnUiThreadDelayed(new Detail2501Activity$initView$2$$ExternalSyntheticLambda1(Detail2501Activity.this), 500L);
    }
    
    @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$2$onCharacteristicChanged$1$1", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/WaitDialog;", "onDismiss", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Detail2501Activity$initView$2$onCharacteristicChanged$1$1 extends DialogLifecycleCallback<WaitDialog> {
      final Detail2501Activity this$0;
      
      public void onDismiss(WaitDialog param1WaitDialog) {
        super.onDismiss((BaseDialog)param1WaitDialog);
        Detail2501Activity.this.finish();
      }
    }
    
    @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\005H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$2$onCharacteristicChanged$1$3", "Landroidx/fragment/app/FragmentStatePagerAdapter;", "getItem", "Landroidx/fragment/app/Fragment;", "position", "", "getCount", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Detail2501Activity$initView$2$onCharacteristicChanged$1$3 extends FragmentStatePagerAdapter {
      final List<Fragment> $fragmentList;
      
      Detail2501Activity$initView$2$onCharacteristicChanged$1$3(List<? extends Fragment> param1List, FragmentManager param1FragmentManager) {
        super(param1FragmentManager);
      }
      
      public int getCount() {
        return this.$fragmentList.size();
      }
      
      public Fragment getItem(int param1Int) {
        return this.$fragmentList.get(param1Int);
      }
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$2$onCharacteristicChanged$1$5", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Detail2501Activity$initView$2$onCharacteristicChanged$1$5 extends OnBindView<CustomDialog> {
      final Detail2501Activity this$0;
      
      Detail2501Activity$initView$2$onCharacteristicChanged$1$5(int param1Int) {
        super(param1Int);
      }
      
      private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, Detail2501Activity param1Detail2501Activity, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
        ActivityUtils.finishActivity(DeviceManage2501Activity.class);
        param1Detail2501Activity.finish();
      }
      
      public void onBind(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1View);
        Detail2501Activity detail2501Activity = Detail2501Activity.this;
        ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(detail2501Activity.getString(R.string.setting_success_and_reconnect));
        ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new Detail2501Activity$initView$2$onCharacteristicChanged$1$5$$ExternalSyntheticLambda0(param1CustomDialog, detail2501Activity));
      }
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$2$onCharacteristicChanged$1$1", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/WaitDialog;", "onDismiss", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2501Activity$initView$2$onCharacteristicChanged$1$1 extends DialogLifecycleCallback<WaitDialog> {
    final Detail2501Activity this$0;
    
    public void onDismiss(WaitDialog param1WaitDialog) {
      super.onDismiss((BaseDialog)param1WaitDialog);
      Detail2501Activity.this.finish();
    }
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\005H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$2$onCharacteristicChanged$1$3", "Landroidx/fragment/app/FragmentStatePagerAdapter;", "getItem", "Landroidx/fragment/app/Fragment;", "position", "", "getCount", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2501Activity$initView$2$onCharacteristicChanged$1$3 extends FragmentStatePagerAdapter {
    final List<Fragment> $fragmentList;
    
    Detail2501Activity$initView$2$onCharacteristicChanged$1$3(List<? extends Fragment> param1List, FragmentManager param1FragmentManager) {
      super(param1FragmentManager);
    }
    
    public int getCount() {
      return this.$fragmentList.size();
    }
    
    public Fragment getItem(int param1Int) {
      return this.$fragmentList.get(param1Int);
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$2$onCharacteristicChanged$1$5", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2501Activity$initView$2$onCharacteristicChanged$1$5 extends OnBindView<CustomDialog> {
    final Detail2501Activity this$0;
    
    Detail2501Activity$initView$2$onCharacteristicChanged$1$5(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, Detail2501Activity param1Detail2501Activity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      ActivityUtils.finishActivity(DeviceManage2501Activity.class);
      param1Detail2501Activity.finish();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      Detail2501Activity detail2501Activity = Detail2501Activity.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(detail2501Activity.getString(R.string.setting_success_and_reconnect));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new Detail2501Activity$initView$2$onCharacteristicChanged$1$5$$ExternalSyntheticLambda0(param1CustomDialog, detail2501Activity));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/Detail2501Activity$saveEquipmentData$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2501Activity$saveEquipmentData$1 extends RxSubscriber<BaseBean> {
    Detail2501Activity$saveEquipmentData$1(Detail2501Activity param1Detail2501Activity) {
      super((Context)param1Detail2501Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {}
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2501\Detail2501Activity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */