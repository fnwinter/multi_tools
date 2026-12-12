package com.ltwoo.estep.module.device.detail_2202;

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
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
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
import com.kongzue.dialogx.dialogs.TipDialog;
import com.kongzue.dialogx.dialogs.WaitDialog;
import com.kongzue.dialogx.interfaces.BaseDialog;
import com.kongzue.dialogx.interfaces.DialogLifecycleCallback;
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
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.Act2202DeviceDetailBinding;
import com.ltwoo.estep.module.device.detail_2501.DeviceConfig2501;
import com.ltwoo.estep.module.device.detail_2501.event.PasswordEvent;
import com.ltwoo.estep.module.device.detail_2501.fragment.RearDerailleur2501Fragment;
import com.ltwoo.estep.module.device.detail_2501.fragment.Shifter2501Fragment;
import com.ltwoo.estep.module.device.find_device.BindToBikeEvent;
import com.ltwoo.estep.module.device.find_device.FindDeviceActivity;
import com.ltwoo.estep.module.dfu.RDUpdateInfoActivity;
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
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.CharsKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;
import pub.devrel.easypermissions.EasyPermissions;

@Metadata(d1 = {"\000N\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\005\n\002\020\013\n\000\n\002\020\b\n\002\b\003\n\002\020\021\n\002\b\004\n\002\030\002\n\002\b\006\n\002\020\002\n\002\b\003\n\002\020 \n\002\b\005\n\002\030\002\n\002\b\024\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\034\032\0020\fH\002J\b\020\035\032\0020\036H\002J\036\020\037\032\0020\0362\006\020 \032\0020\0162\f\020!\032\b\022\004\022\0020\0060\"H\026J\036\020#\032\0020\0362\006\020 \032\0020\0162\f\020!\032\b\022\004\022\0020\0060\"H\026J\b\020$\032\0020\036H\002J\b\020%\032\0020\036H\002J\020\020&\032\0020\0362\006\020'\032\0020(H\007J\b\020)\032\0020\036H\027J\b\020/\032\0020\036H\002J\b\0205\032\0020\036H\026J\b\0206\032\0020\036H\026J\006\0207\032\0020\036J\006\0208\032\0020\036J\b\0209\032\0020\036H\002J\b\020:\032\0020\036H\024J\b\020;\032\0020\036H\026R\032\020\005\032\0020\006X\016¢\006\016\n\000\032\004\b\007\020\b\"\004\b\t\020\nR\016\020\013\032\0020\fX\016¢\006\002\n\000R\016\020\r\032\0020\016X\016¢\006\002\n\000R\016\020\017\032\0020\016X\016¢\006\002\n\000R\016\020\020\032\0020\006X\016¢\006\002\n\000R\031\020\021\032\b\022\004\022\0020\0060\022¢\006\n\n\002\020\025\032\004\b\023\020\024R\032\020\026\032\0020\027X\016¢\006\016\n\000\032\004\b\030\020\031\"\004\b\032\020\033R\032\020*\032\0020\016X\016¢\006\016\n\000\032\004\b+\020,\"\004\b-\020.R\032\0200\032\0020\fX\016¢\006\016\n\000\032\004\b1\0202\"\004\b3\0204¨\006<"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;", "<init>", "()V", "tempPassword", "", "getTempPassword", "()Ljava/lang/String;", "setTempPassword", "(Ljava/lang/String;)V", "needBinding", "", "backShiftTimes", "", "frontShiftTimes", "childVersion", "PERMISSION", "", "getPERMISSION", "()[Ljava/lang/String;", "[Ljava/lang/String;", "tab3", "Landroidx/fragment/app/Fragment;", "getTab3", "()Landroidx/fragment/app/Fragment;", "setTab3", "(Landroidx/fragment/app/Fragment;)V", "hasPermission", "checkPermission", "", "onPermissionsDenied", "requestCode", "perms", "", "onPermissionsGranted", "setLog", "android11CheckExternalStorageManager", "onEvent", "event", "Lcom/ltwoo/estep/module/device/detail_2501/event/PasswordEvent;", "initData", "tryCount", "getTryCount", "()I", "setTryCount", "(I)V", "getFirmwareVersion", "jumpToForceUpgrade", "getJumpToForceUpgrade", "()Z", "setJumpToForceUpgrade", "(Z)V", "initView", "initListener", "addEquipment", "saveEquipmentData", "getSoftRollTwoVersion", "onDestroy", "finish", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class Detail2202Activity extends BaseBindingActivity<Act2202DeviceDetailBinding> {
  private final String[] PERMISSION = new String[] { "android.permission.WRITE_EXTERNAL_STORAGE" };
  
  private int backShiftTimes;
  
  private String childVersion = "0.0";
  
  private int frontShiftTimes;
  
  private boolean jumpToForceUpgrade = true;
  
  private boolean needBinding;
  
  private Fragment tab3 = (Fragment)new Shifter2202Fragment();
  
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
    ThreadUtils.runOnUiThreadDelayed(new Detail2202Activity$$ExternalSyntheticLambda0(this), 100L);
  }
  
  private static final void getFirmwareVersion$lambda$0(Detail2202Activity paramDetail2202Activity) {
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_200100();
    BleTool.sendInstruct$default(bleTool, str1 + str2, new Detail2202Activity$getFirmwareVersion$1$1(), null, 4, null);
  }
  
  private final void getSoftRollTwoVersion() {
    ApiService apiService = RetrofitManager.INSTANCE.getService();
    BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
    Intrinsics.checkNotNull(bleDevice);
    apiService.getSoftRollTwoVersion(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", bleDevice.getName()), TuplesKt.to("forceUpgrade", "1") })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new Detail2202Activity$getSoftRollTwoVersion$1());
  }
  
  private final boolean hasPermission() {
    Context context = (Context)this;
    String[] arrayOfString = this.PERMISSION;
    return EasyPermissions.hasPermissions(context, Arrays.<String>copyOf(arrayOfString, arrayOfString.length));
  }
  
  private static final void initListener$lambda$2(Detail2202Activity paramDetail2202Activity, View paramView) {
    paramDetail2202Activity.finish();
  }
  
  private static final void initListener$lambda$3(Detail2202Activity paramDetail2202Activity, View paramView) {
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2501.INSTANCE.getC_210100();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    paramDetail2202Activity.startActivity((new Intent((Context)paramDetail2202Activity, DeviceManage2202Activity.class)).putExtra("version", ((Act2202DeviceDetailBinding)paramDetail2202Activity.getBinding()).deviceVersion.getText().toString()));
  }
  
  private static final Unit initListener$lambda$4(Detail2202Activity paramDetail2202Activity, int paramInt1, int paramInt2, boolean paramBoolean1, boolean paramBoolean2) {
    if (paramInt1 != -1)
      ((Act2202DeviceDetailBinding)paramDetail2202Activity.getBinding()).vpCtrl.setCurrentItem(paramInt2); 
    if (paramInt2 != 0 && paramBoolean2) {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_210100();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    } 
    return Unit.INSTANCE;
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
    //   48: checkcast com/ltwoo/estep/databinding/Act2202DeviceDetailBinding
    //   51: getfield deviceName : Landroid/widget/TextView;
    //   54: invokevirtual getText : ()Ljava/lang/CharSequence;
    //   57: invokevirtual toString : ()Ljava/lang/String;
    //   60: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   65: pop
    //   66: aload_3
    //   67: ldc_w 'version'
    //   70: aload_0
    //   71: invokevirtual getBinding : ()Landroidx/viewbinding/ViewBinding;
    //   74: checkcast com/ltwoo/estep/databinding/Act2202DeviceDetailBinding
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
    //   160: aload_3
    //   161: ldc_w 'childVersion'
    //   164: aload_0
    //   165: getfield childVersion : Ljava/lang/String;
    //   168: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   173: pop
    //   174: getstatic com/ltwoo/estep/api/RetrofitManager.INSTANCE : Lcom/ltwoo/estep/api/RetrofitManager;
    //   177: invokevirtual getService : ()Lcom/ltwoo/estep/api/ApiService;
    //   180: aload #4
    //   182: invokeinterface addEquipment : (Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    //   187: invokestatic io : ()Lio/reactivex/rxjava3/core/Scheduler;
    //   190: invokevirtual subscribeOn : (Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    //   193: invokestatic mainThread : ()Lio/reactivex/rxjava3/core/Scheduler;
    //   196: invokevirtual observeOn : (Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    //   199: new com/ltwoo/estep/module/device/detail_2202/Detail2202Activity$addEquipment$1
    //   202: dup
    //   203: aload_0
    //   204: invokespecial <init> : (Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)V
    //   207: checkcast io/reactivex/rxjava3/core/Observer
    //   210: invokevirtual subscribe : (Lio/reactivex/rxjava3/core/Observer;)V
    //   213: return
  }
  
  public void finish() {
    if (WaitDialog.getInstance().isShow())
      WaitDialog.dismiss(); 
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_210100();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    BleManager.getInstance().clearCharacterCallback(BleTool.INSTANCE.getMBleDevice());
    if (BleManager.getInstance().isConnected(BleTool.INSTANCE.getMBleDevice()))
      BleManager.getInstance().disconnect(BleTool.INSTANCE.getMBleDevice()); 
    if (this.needBinding)
      ActivityUtils.finishActivity(FindDeviceActivity.class); 
    DeviceConfig2501.INSTANCE.reset();
    BleTool.INSTANCE.reset();
    super.finish();
  }
  
  public final boolean getJumpToForceUpgrade() {
    return this.jumpToForceUpgrade;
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
    EventBus.getDefault().register(this);
    if (AppConfig.getEnvironment() == AppConfig.EnvironmentEnum.DEBUG)
      if (!hasPermission()) {
        checkPermission();
      } else {
        android11CheckExternalStorageManager();
      }  
    BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
    Intrinsics.checkNotNull(bleDevice);
    String str4 = bleDevice.getName();
    String str2 = str4;
    if (str4 == null)
      str2 = "000000"; 
    TextView textView2 = ((Act2202DeviceDetailBinding)getBinding()).include.tvTitle;
    str4 = getString(R.string.device_detail_title);
    str2 = str2.substring(str2.length() - 6, str2.length());
    Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
    textView2.setText(str4 + "-" + str2);
    TextView textView1 = ((Act2202DeviceDetailBinding)getBinding()).deviceName;
    str2 = getIntent().getStringExtra("model");
    if (str2 == null)
      str2 = "RD-ET1202"; 
    textView1.setText(str2);
    Intent intent = getIntent();
    byte b = 0;
    this.needBinding = intent.getBooleanExtra("needBinding", false);
    BleTool bleTool = BleTool.INSTANCE;
    String str3 = getIntent().getStringExtra("password");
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
    ((Act2202DeviceDetailBinding)getBinding()).include.ivBack.setOnClickListener(new Detail2202Activity$$ExternalSyntheticLambda2(this));
    ClickUtils.applySingleDebouncing((View)((Act2202DeviceDetailBinding)getBinding()).ivManage, 1000L, new Detail2202Activity$$ExternalSyntheticLambda3(this));
    DslTabLayout dslTabLayout = ((Act2202DeviceDetailBinding)getBinding()).dslTabLayout;
    if (dslTabLayout != null)
      DslTabLayout.observeIndexChange$default(dslTabLayout, null, new Detail2202Activity$$ExternalSyntheticLambda4(this), 1, null); 
  }
  
  public void initView() {
    WaitDialog.show(getString(R.string.loading)).setOnBackPressedListener(new Detail2202Activity$$ExternalSyntheticLambda1());
    BleManager.getInstance().notify(BleTool.INSTANCE.getMBleDevice(), BleDefinedUUIDs.Service.NORDIC_UART.toString(), BleDefinedUUIDs.Characteristic.TX_CHARACTERISTIC.toString(), new Detail2202Activity$initView$2());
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
    RetrofitManager.INSTANCE.getService().saveEquipmentData(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new Detail2202Activity$saveEquipmentData$1(this));
  }
  
  public final void setJumpToForceUpgrade(boolean paramBoolean) {
    this.jumpToForceUpgrade = paramBoolean;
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
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/Detail2202Activity$addEquipment$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2202Activity$addEquipment$1 extends RxSubscriber<BaseBean> {
    final Detail2202Activity this$0;
    
    Detail2202Activity$addEquipment$1() {
      super((Context)param1Detail2202Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        Context context;
        Detail2202Activity detail2202Activity = Detail2202Activity.this;
        int i = param1BaseBean.code;
        if (i != 200) {
          Context context1;
          String str;
          if (i != 202) {
            context1 = (Context)detail2202Activity;
            str = detail2202Activity.getString(R.string.binding_device_failed_hint);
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
          EventBus eventBus = EventBus.getDefault();
          BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
          Intrinsics.checkNotNull(bleDevice);
          eventBus.post(new BindToBikeEvent(bleDevice.getName()));
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/Detail2202Activity$getFirmwareVersion$1$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2202Activity$getFirmwareVersion$1$1 extends BleWriteCallback {
    final Detail2202Activity this$0;
    
    public void onWriteFailure(BleException param1BleException) {
      int i = Detail2202Activity.this.getTryCount();
      Detail2202Activity.this.setTryCount(i + 1);
      Detail2202Activity.this.getFirmwareVersion();
    }
    
    public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_0B00();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/Detail2202Activity$getSoftRollTwoVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2202Activity$getSoftRollTwoVersion$1 extends RxSubscriber<SoftRollTwoVersionBean> {
    final Detail2202Activity this$0;
    
    Detail2202Activity$getSoftRollTwoVersion$1() {
      super((Context)param1Detail2202Activity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(SoftRollTwoVersionBean param1SoftRollTwoVersionBean) {
      if (param1SoftRollTwoVersionBean != null) {
        Detail2202Activity detail2202Activity = Detail2202Activity.this;
        Integer integer = param1SoftRollTwoVersionBean.code;
        if (integer != null && integer.intValue() == 200 && param1SoftRollTwoVersionBean.data != null) {
          detail2202Activity.setJumpToForceUpgrade(false);
          Intent intent = (new Intent((Context)detail2202Activity, RDUpdateInfoActivity.class)).putExtra("updateContent", param1SoftRollTwoVersionBean.data.content).putExtra("downUrl", param1SoftRollTwoVersionBean.data.downUrl);
          Integer integer2 = param1SoftRollTwoVersionBean.data.updateType;
          Intrinsics.checkNotNullExpressionValue(integer2, "updateType");
          intent = intent.putExtra("updateType", integer2.intValue()).putExtra("oldVersion", (Detail2202Activity.access$getBinding(detail2202Activity)).deviceVersion.getText().toString()).putExtra("newVersion", param1SoftRollTwoVersionBean.data.version).putExtra("childVersion", detail2202Activity.childVersion);
          Integer integer1 = param1SoftRollTwoVersionBean.data.upgradeCategory;
          Intrinsics.checkNotNullExpressionValue(integer1, "upgradeCategory");
          detail2202Activity.startActivity(intent.putExtra("upgradeCategory", integer1.intValue()));
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000!\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\020\022\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\022\020\004\032\0020\0032\b\020\005\032\004\030\0010\006H\026J\022\020\007\032\0020\0032\b\020\b\032\004\030\0010\tH\027¨\006\n"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2", "Lcom/clj/fastble/callback/BleNotifyCallback;", "onNotifySuccess", "", "onNotifyFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "onCharacteristicChanged", "data", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2202Activity$initView$2 extends BleNotifyCallback {
    final Detail2202Activity this$0;
    
    private static final void onCharacteristicChanged$lambda$3(byte[] param1ArrayOfbyte, Detail2202Activity param1Detail2202Activity) {
      LogUtils.eTag("onSuccessChar", new Object[] { ByteTransformUtil.bytesToHex(param1ArrayOfbyte) });
      String str1 = ByteTransformUtil.bytesToHex(param1ArrayOfbyte);
      Intrinsics.checkNotNullExpressionValue(str1, "bytesToHex(...)");
      String str2 = str1.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str2, "toUpperCase(...)");
      String str3 = str2;
      if (StringsKt.contains$default(str3, "EEEEEE", false, 2, null)) {
        TipDialog.show(param1Detail2202Activity.getString(R.string.password_error), WaitDialog.TYPE.ERROR, 500L).setDialogLifecycleCallback(new Detail2202Activity$initView$2$onCharacteristicChanged$1$1());
      } else {
        String str = InstructChar.getANSWER_HEAD_2501();
        if (StringsKt.contains$default(str3, str + "0009", false, 2, null) || StringsKt.contains$default(str3, str + "0109", false, 2, null) || StringsKt.contains$default(str3, str + "0209", false, 2, null) || StringsKt.contains$default(str3, str + "0309", false, 2, null) || StringsKt.contains$default(str3, str + "0409", false, 2, null) || StringsKt.contains$default(str3, str + "0509", false, 2, null) || StringsKt.contains$default(str3, str + "0609", false, 2, null) || StringsKt.contains$default(str3, str + "09", false, 2, null)) {
          EventBus.getDefault().post(new BleAnswerEvent("notify", str2));
          if (StringsKt.contains$default(str3, "0000000000000000000000", false, 2, null) && AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN && param1Detail2202Activity.getJumpToForceUpgrade())
            param1Detail2202Activity.getSoftRollTwoVersion(); 
          return;
        } 
        if (StringsKt.contains$default(str3, str + "0A01", false, 2, null)) {
          BleTool bleTool = BleTool.INSTANCE;
          str2 = str2.substring(18, 20);
          Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
          int i = Integer.parseInt(bleTool.getRealData(str2));
          (Detail2202Activity.access$getBinding(param1Detail2202Activity)).batteryTxt.setText(i + "%");
          if (i > 100) {
            (Detail2202Activity.access$getBinding(param1Detail2202Activity)).batteryTxt.setVisibility(8);
          } else {
            (Detail2202Activity.access$getBinding(param1Detail2202Activity)).batteryTxt.setVisibility(0);
          } 
          if (i > 100) {
            (Detail2202Activity.access$getBinding(param1Detail2202Activity)).ivBattery.setImageResource(R.drawable.ic_battery_charging);
          } else if (81 <= i && i < 101) {
            (Detail2202Activity.access$getBinding(param1Detail2202Activity)).ivBattery.setImageResource(R.drawable.ic_battery_100);
          } else if (61 <= i && i < 81) {
            (Detail2202Activity.access$getBinding(param1Detail2202Activity)).ivBattery.setImageResource(R.drawable.ic_battery_75);
          } else if (31 <= i && i < 61) {
            (Detail2202Activity.access$getBinding(param1Detail2202Activity)).ivBattery.setImageResource(R.drawable.ic_battery_50);
          } else if (5 <= i && i < 31) {
            (Detail2202Activity.access$getBinding(param1Detail2202Activity)).ivBattery.setImageResource(R.drawable.ic_battery_30);
            Animation animation = AnimationUtils.loadAnimation((Context)param1Detail2202Activity, R.anim.big_to_small);
            Intrinsics.checkNotNullExpressionValue(animation, "loadAnimation(...)");
            (Detail2202Activity.access$getBinding(param1Detail2202Activity)).ivBattery.startAnimation(animation);
          } else if (i >= 0 && i < 6) {
            (Detail2202Activity.access$getBinding(param1Detail2202Activity)).ivBattery.setImageResource(R.drawable.ic_battery_25);
            Animation animation = AnimationUtils.loadAnimation((Context)param1Detail2202Activity, R.anim.big_to_small);
            Intrinsics.checkNotNullExpressionValue(animation, "loadAnimation(...)");
            (Detail2202Activity.access$getBinding(param1Detail2202Activity)).ivBattery.startAnimation(animation);
          } 
        } else {
          List<? extends Fragment> list;
          ViewPagerForScrollView viewPagerForScrollView;
          boolean bool = StringsKt.contains$default(str3, str + "0B01", false, 2, null);
          str1 = "";
          if (bool) {
            BleTool bleTool = BleTool.INSTANCE;
            str2 = str2.substring(18, 20);
            Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
            str2 = bleTool.getRealData(str2);
            DeviceConfig2501.INSTANCE.setFirmware_version(str2);
            str2 = ExtensionsKt.addZeroForNum(str2, 3);
            for (byte b = 0; b < str2.length(); b++) {
              char c = str2.charAt(b);
              str1 = str1 + "." + c;
            } 
            TextView textView = (Detail2202Activity.access$getBinding(param1Detail2202Activity)).deviceVersion;
            str1 = str1.substring(1);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            textView.setText("v" + str1);
            list = CollectionsKt.listOf((Object[])new Fragment[] { (Fragment)new RearDerailleur2501Fragment(), param1Detail2202Activity.getTab3() });
            ViewPager1Delegate.Companion companion = ViewPager1Delegate.Companion;
            viewPagerForScrollView = (Detail2202Activity.access$getBinding(param1Detail2202Activity)).vpCtrl;
            Intrinsics.checkNotNullExpressionValue(viewPagerForScrollView, "vpCtrl");
            ViewPager1Delegate.Companion.install$default(companion, (ViewPager)viewPagerForScrollView, (Detail2202Activity.access$getBinding(param1Detail2202Activity)).dslTabLayout, null, 4, null);
            (Detail2202Activity.access$getBinding(param1Detail2202Activity)).vpCtrl.setOffscreenPageLimit(1);
            (Detail2202Activity.access$getBinding(param1Detail2202Activity)).vpCtrl.setAdapter((PagerAdapter)new Detail2202Activity$initView$2$onCharacteristicChanged$1$3(list, param1Detail2202Activity.getSupportFragmentManager()));
            BuildersKt.launch$default((CoroutineScope)LifecycleOwnerKt.getLifecycleScope((LifecycleOwner)param1Detail2202Activity), null, null, new Detail2202Activity$initView$2$onCharacteristicChanged$1$4(null), 3, null);
          } else if (StringsKt.contains$default((CharSequence)viewPagerForScrollView, str + "10", false, 2, null)) {
            EventBus.getDefault().post(new BleAnswerEvent("notify", (String)list));
          } else if (StringsKt.contains$default((CharSequence)viewPagerForScrollView, str + "11", false, 2, null)) {
            EventBus.getDefault().post(new BleAnswerEvent("notify", (String)list));
          } else {
            String str4;
            String str5;
            BleTool bleTool;
            if (StringsKt.contains$default((CharSequence)viewPagerForScrollView, str + "14", false, 2, null)) {
              BleTool bleTool2 = BleTool.INSTANCE;
              String str7 = list.substring(22, 26);
              Intrinsics.checkNotNullExpressionValue(str7, "substring(...)");
              int i = Integer.parseInt(bleTool2.getRealData(str7));
              bleTool = BleTool.INSTANCE;
              String str6 = list.substring(18, 22);
              Intrinsics.checkNotNullExpressionValue(str6, "substring(...)");
              param1Detail2202Activity.backShiftTimes = i + Integer.parseInt(bleTool.getRealData(str6)) * 65536;
              EventBus.getDefault().post(new BleAnswerEvent("notify", (String)list));
              BleTool bleTool1 = BleTool.INSTANCE;
              str4 = InstructChar.getSEND_HEAD_2501();
              str5 = Command_2501.INSTANCE.getC_1500();
              BleTool.sendInstruct$default(bleTool1, str4 + str5, null, null, 6, null);
            } else {
              String str6;
              BleTool bleTool1;
              if (StringsKt.contains$default((CharSequence)bleTool, str + "15", false, 2, null)) {
                BleTool bleTool2 = BleTool.INSTANCE;
                String str7 = str5.substring(22, 26);
                Intrinsics.checkNotNullExpressionValue(str7, "substring(...)");
                int i = Integer.parseInt(bleTool2.getRealData(str7));
                bleTool1 = BleTool.INSTANCE;
                str6 = str5.substring(18, 22);
                Intrinsics.checkNotNullExpressionValue(str6, "substring(...)");
                ((Detail2202Activity)str4).frontShiftTimes = i + Integer.parseInt(bleTool1.getRealData(str6)) * 65536;
                if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
                  str4.saveEquipmentData(); 
                EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
              } else {
                String str7;
                if (StringsKt.contains$default((CharSequence)bleTool1, str + "17", false, 2, null)) {
                  if (StringsKt.contains$default((CharSequence)bleTool1, "FFFFFF", false, 2, null)) {
                    str5 = str4.getTempPassword();
                    int i = str5.length();
                    for (byte b = 0; b < i; b++) {
                      str7 = Integer.toString(str5.charAt(b), CharsKt.checkRadix(16));
                      Intrinsics.checkNotNullExpressionValue(str7, "toString(...)");
                      str6 = str6 + str7;
                    } 
                    BleTool.INSTANCE.setPassword(str4.getTempPassword());
                    InstructChar.INSTANCE.setSEND_PASSWORD(str6);
                    Context context = (Context)str4;
                    str4 = str4.getString(R.string.success);
                    Intrinsics.checkNotNullExpressionValue(str4, "getString(...)");
                    ExtensionsKt.showToast(context, str4);
                  } 
                } else if (StringsKt.contains$default(str7, str + "18", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str7, str + "19", false, 2, null)) {
                  ActivityUtils.finishActivity(DeviceManage2202Activity.class);
                  str4.finish();
                } else if (StringsKt.contains$default(str7, str + "1A", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str7, str + "1B", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str7, str + "20", false, 2, null)) {
                  BleTool bleTool2 = BleTool.INSTANCE;
                  str4 = str5.substring(18, 20);
                  Intrinsics.checkNotNullExpressionValue(str4, "substring(...)");
                  int i = Integer.parseInt(bleTool2.getRealData(str4));
                  DeviceConfig2501.INSTANCE.setSpeed(i);
                } else if (StringsKt.contains$default(str7, str + "21", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str7, str + "22", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else if (StringsKt.contains$default(str7, str + "23", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str5));
                } else {
                  BleTool bleTool2;
                  if (StringsKt.contains$default(str7, str + "26", false, 2, null)) {
                    BleTool bleTool3 = BleTool.INSTANCE;
                    str7 = str5.substring(18, 20);
                    Intrinsics.checkNotNullExpressionValue(str7, "substring(...)");
                    String str8 = bleTool3.getRealData(str7);
                    bleTool2 = BleTool.INSTANCE;
                    str5 = str5.substring(20, 22);
                    Intrinsics.checkNotNullExpressionValue(str5, "substring(...)");
                    str5 = bleTool2.getRealData(str5);
                    ((Detail2202Activity)str4).childVersion = "v" + str8 + "." + str5;
                    if (((Detail2202Activity)str4).needBinding)
                      str4.addEquipment(); 
                  } else if (StringsKt.contains$default((CharSequence)bleTool2, str + "27", false, 2, null)) {
                    str6 = str5.substring(18, 20);
                    Intrinsics.checkNotNullExpressionValue(str6, "substring(...)");
                    if (Intrinsics.areEqual(str6, "00")) {
                      str6 = str5.substring(20, 22);
                      Intrinsics.checkNotNullExpressionValue(str6, "substring(...)");
                      if (Intrinsics.areEqual(str6, "01")) {
                        str4.setTab3((Fragment)new Shifter2501Fragment());
                        BleTool.INSTANCE.setShifterType("01");
                      } else if (Intrinsics.areEqual(str6, "02")) {
                        str4.setTab3((Fragment)new Shifter2202Fragment());
                        BleTool.INSTANCE.setShifterType("02");
                      } else {
                        str4.setTab3((Fragment)new Shifter2202Fragment());
                        BleTool.INSTANCE.setShifterType("02");
                      } 
                    } 
                  } 
                } 
              } 
            } 
          } 
        } 
      } 
    }
    
    private static final void onNotifySuccess$lambda$0() {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_270100();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    }
    
    private static final void onNotifySuccess$lambda$1(Detail2202Activity param1Detail2202Activity) {
      param1Detail2202Activity.getFirmwareVersion();
    }
    
    public void onCharacteristicChanged(byte[] param1ArrayOfbyte) {
      Detail2202Activity detail2202Activity = Detail2202Activity.this;
      detail2202Activity.runOnUiThread(new Detail2202Activity$initView$2$$ExternalSyntheticLambda2(param1ArrayOfbyte, detail2202Activity));
    }
    
    public void onNotifyFailure(BleException param1BleException) {
      WaitDialog.dismiss();
    }
    
    public void onNotifySuccess() {
      LogUtils.eTag("onSuccess", new Object[] { "notify success" });
      ThreadUtils.runOnUiThreadDelayed(new Detail2202Activity$initView$2$$ExternalSyntheticLambda0(), 100L);
      ThreadUtils.runOnUiThreadDelayed(new Detail2202Activity$initView$2$$ExternalSyntheticLambda1(Detail2202Activity.this), 500L);
    }
    
    @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2$onCharacteristicChanged$1$1", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/WaitDialog;", "onDismiss", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Detail2202Activity$initView$2$onCharacteristicChanged$1$1 extends DialogLifecycleCallback<WaitDialog> {
      final Detail2202Activity this$0;
      
      public void onDismiss(WaitDialog param1WaitDialog) {
        super.onDismiss((BaseDialog)param1WaitDialog);
        Detail2202Activity.this.finish();
      }
    }
    
    @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\005H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2$onCharacteristicChanged$1$3", "Landroidx/fragment/app/FragmentStatePagerAdapter;", "getItem", "Landroidx/fragment/app/Fragment;", "position", "", "getCount", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Detail2202Activity$initView$2$onCharacteristicChanged$1$3 extends FragmentStatePagerAdapter {
      final List<Fragment> $fragmentList;
      
      Detail2202Activity$initView$2$onCharacteristicChanged$1$3(List<? extends Fragment> param1List, FragmentManager param1FragmentManager) {
        super(param1FragmentManager);
      }
      
      public int getCount() {
        return this.$fragmentList.size();
      }
      
      public Fragment getItem(int param1Int) {
        return this.$fragmentList.get(param1Int);
      }
    }
    
    @Metadata(d1 = {"\000\n\n\000\n\002\020\002\n\002\030\002\020\000\032\0020\001*\0020\002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.ltwoo.estep.module.device.detail_2202.Detail2202Activity$initView$2$onCharacteristicChanged$1$4", f = "Detail2202Activity.kt", i = {}, l = {300, 305, 307, 309}, m = "invokeSuspend", n = {}, s = {})
    static final class Detail2202Activity$initView$2$onCharacteristicChanged$1$4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
      int label;
      
      Detail2202Activity$initView$2$onCharacteristicChanged$1$4(Continuation<? super Detail2202Activity$initView$2$onCharacteristicChanged$1$4> param1Continuation) {
        super(2, param1Continuation);
      }
      
      public final Continuation<Unit> create(Object param1Object, Continuation<?> param1Continuation) {
        return (Continuation<Unit>)new Detail2202Activity$initView$2$onCharacteristicChanged$1$4((Continuation)param1Continuation);
      }
      
      public final Object invoke(CoroutineScope param1CoroutineScope, Continuation<? super Unit> param1Continuation) {
        return ((Detail2202Activity$initView$2$onCharacteristicChanged$1$4)create(param1CoroutineScope, param1Continuation)).invokeSuspend(Unit.INSTANCE);
      }
      
      public final Object invokeSuspend(Object param1Object) {
        Object object = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i != 0) {
          if (i != 1) {
            if (i != 2) {
              if (i != 3) {
                if (i == 4) {
                  ResultKt.throwOnFailure(param1Object);
                } else {
                  throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                } 
              } else {
                ResultKt.throwOnFailure(param1Object);
                param1Object = BleTool.INSTANCE;
                String str2 = InstructChar.getSEND_HEAD_2501();
                String str1 = Command_2501.INSTANCE.getC_0A00();
                BleTool.sendInstruct$default((BleTool)param1Object, str2 + str1, null, null, 6, null);
                param1Object = this;
                this.label = 4;
              } 
            } else {
              ResultKt.throwOnFailure(param1Object);
              param1Object = BleTool.INSTANCE;
              String str1 = InstructChar.getSEND_HEAD_2501();
              String str2 = Command_2501.INSTANCE.getC_0A00();
              BleTool.sendInstruct$default((BleTool)param1Object, str1 + str2, null, null, 6, null);
              param1Object = this;
              this.label = 3;
            } 
          } else {
            ResultKt.throwOnFailure(param1Object);
            WaitDialog.dismiss();
            BleTool bleTool = BleTool.INSTANCE;
            String str1 = InstructChar.getSEND_HEAD_2501();
            param1Object = Command_2501.INSTANCE.getC_0A00();
            BleTool.sendInstruct$default(bleTool, str1 + param1Object, null, null, 6, null);
            param1Object = this;
            this.label = 2;
          } 
        } else {
          ResultKt.throwOnFailure(param1Object);
          BleTool bleTool = BleTool.INSTANCE;
          param1Object = InstructChar.getSEND_HEAD_2501();
          String str1 = Command_2501.INSTANCE.getC_2600();
          BleTool.sendInstruct$default(bleTool, param1Object + str1, null, null, 6, null);
          param1Object = this;
          this.label = 1;
          if (DelayKt.delay(100L, (Continuation)param1Object) == object)
            return object; 
          WaitDialog.dismiss();
          bleTool = BleTool.INSTANCE;
          str1 = InstructChar.getSEND_HEAD_2501();
          param1Object = Command_2501.INSTANCE.getC_0A00();
          BleTool.sendInstruct$default(bleTool, str1 + param1Object, null, null, 6, null);
          param1Object = this;
          this.label = 2;
        } 
        object = BleTool.INSTANCE;
        param1Object = InstructChar.getSEND_HEAD_2501();
        String str = Command_2501.INSTANCE.getC_1400();
        BleTool.sendInstruct$default((BleTool)object, param1Object + str, null, null, 6, null);
        return Unit.INSTANCE;
      }
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2$onCharacteristicChanged$1$1", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/WaitDialog;", "onDismiss", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2202Activity$initView$2$onCharacteristicChanged$1$1 extends DialogLifecycleCallback<WaitDialog> {
    final Detail2202Activity this$0;
    
    public void onDismiss(WaitDialog param1WaitDialog) {
      super.onDismiss((BaseDialog)param1WaitDialog);
      Detail2202Activity.this.finish();
    }
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\005H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2$onCharacteristicChanged$1$3", "Landroidx/fragment/app/FragmentStatePagerAdapter;", "getItem", "Landroidx/fragment/app/Fragment;", "position", "", "getCount", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2202Activity$initView$2$onCharacteristicChanged$1$3 extends FragmentStatePagerAdapter {
    final List<Fragment> $fragmentList;
    
    Detail2202Activity$initView$2$onCharacteristicChanged$1$3(List<? extends Fragment> param1List, FragmentManager param1FragmentManager) {
      super(param1FragmentManager);
    }
    
    public int getCount() {
      return this.$fragmentList.size();
    }
    
    public Fragment getItem(int param1Int) {
      return this.$fragmentList.get(param1Int);
    }
  }
  
  @Metadata(d1 = {"\000\n\n\000\n\002\020\002\n\002\030\002\020\000\032\0020\001*\0020\002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
  @DebugMetadata(c = "com.ltwoo.estep.module.device.detail_2202.Detail2202Activity$initView$2$onCharacteristicChanged$1$4", f = "Detail2202Activity.kt", i = {}, l = {300, 305, 307, 309}, m = "invokeSuspend", n = {}, s = {})
  static final class Detail2202Activity$initView$2$onCharacteristicChanged$1$4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    int label;
    
    Detail2202Activity$initView$2$onCharacteristicChanged$1$4(Continuation<? super Detail2202Activity$initView$2$onCharacteristicChanged$1$4> param1Continuation) {
      super(2, param1Continuation);
    }
    
    public final Continuation<Unit> create(Object param1Object, Continuation<?> param1Continuation) {
      return (Continuation<Unit>)new Detail2202Activity$initView$2$onCharacteristicChanged$1$4((Continuation)param1Continuation);
    }
    
    public final Object invoke(CoroutineScope param1CoroutineScope, Continuation<? super Unit> param1Continuation) {
      return ((Detail2202Activity$initView$2$onCharacteristicChanged$1$4)create(param1CoroutineScope, param1Continuation)).invokeSuspend(Unit.INSTANCE);
    }
    
    public final Object invokeSuspend(Object param1Object) {
      Object object = IntrinsicsKt.getCOROUTINE_SUSPENDED();
      int i = this.label;
      if (i != 0) {
        if (i != 1) {
          if (i != 2) {
            if (i != 3) {
              if (i == 4) {
                ResultKt.throwOnFailure(param1Object);
              } else {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
              } 
            } else {
              ResultKt.throwOnFailure(param1Object);
              param1Object = BleTool.INSTANCE;
              String str2 = InstructChar.getSEND_HEAD_2501();
              String str1 = Command_2501.INSTANCE.getC_0A00();
              BleTool.sendInstruct$default((BleTool)param1Object, str2 + str1, null, null, 6, null);
              param1Object = this;
              this.label = 4;
            } 
          } else {
            ResultKt.throwOnFailure(param1Object);
            param1Object = BleTool.INSTANCE;
            String str1 = InstructChar.getSEND_HEAD_2501();
            String str2 = Command_2501.INSTANCE.getC_0A00();
            BleTool.sendInstruct$default((BleTool)param1Object, str1 + str2, null, null, 6, null);
            param1Object = this;
            this.label = 3;
          } 
        } else {
          ResultKt.throwOnFailure(param1Object);
          WaitDialog.dismiss();
          BleTool bleTool = BleTool.INSTANCE;
          String str1 = InstructChar.getSEND_HEAD_2501();
          param1Object = Command_2501.INSTANCE.getC_0A00();
          BleTool.sendInstruct$default(bleTool, str1 + param1Object, null, null, 6, null);
          param1Object = this;
          this.label = 2;
        } 
      } else {
        ResultKt.throwOnFailure(param1Object);
        BleTool bleTool = BleTool.INSTANCE;
        param1Object = InstructChar.getSEND_HEAD_2501();
        String str1 = Command_2501.INSTANCE.getC_2600();
        BleTool.sendInstruct$default(bleTool, param1Object + str1, null, null, 6, null);
        param1Object = this;
        this.label = 1;
        if (DelayKt.delay(100L, (Continuation)param1Object) == object)
          return object; 
        WaitDialog.dismiss();
        bleTool = BleTool.INSTANCE;
        str1 = InstructChar.getSEND_HEAD_2501();
        param1Object = Command_2501.INSTANCE.getC_0A00();
        BleTool.sendInstruct$default(bleTool, str1 + param1Object, null, null, 6, null);
        param1Object = this;
        this.label = 2;
      } 
      object = BleTool.INSTANCE;
      param1Object = InstructChar.getSEND_HEAD_2501();
      String str = Command_2501.INSTANCE.getC_1400();
      BleTool.sendInstruct$default((BleTool)object, param1Object + str, null, null, 6, null);
      return Unit.INSTANCE;
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2202/Detail2202Activity$saveEquipmentData$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2202Activity$saveEquipmentData$1 extends RxSubscriber<BaseBean> {
    Detail2202Activity$saveEquipmentData$1(Detail2202Activity param1Detail2202Activity) {
      super((Context)param1Detail2202Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {}
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2202\Detail2202Activity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */