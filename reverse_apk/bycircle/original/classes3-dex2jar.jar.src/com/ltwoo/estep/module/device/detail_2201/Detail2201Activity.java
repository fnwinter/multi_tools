package com.ltwoo.estep.module.device.detail_2201;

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
import com.ltwoo.estep.databinding.Act2201DeviceDetailBinding;
import com.ltwoo.estep.module.device.detail_2501.DeviceConfig2501;
import com.ltwoo.estep.module.device.detail_2501.event.PasswordEvent;
import com.ltwoo.estep.module.device.detail_2501.fragment.RearDerailleur2501Fragment;
import com.ltwoo.estep.module.device.detail_2501.fragment.Shifter2501Fragment;
import com.ltwoo.estep.module.device.detail_2501.fragment.Shifter2501Fragment2;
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
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.CharsKt;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;
import pub.devrel.easypermissions.EasyPermissions;

@Metadata(d1 = {"\000N\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\005\n\002\020\013\n\000\n\002\020\b\n\002\b\002\n\002\030\002\n\002\b\005\n\002\020\021\n\002\b\005\n\002\020\002\n\002\b\003\n\002\020 \n\002\b\005\n\002\030\002\n\002\b\016\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\033\032\0020\fH\002J\b\020\034\032\0020\035H\002J\036\020\036\032\0020\0352\006\020\037\032\0020\0162\f\020 \032\b\022\004\022\0020\0060!H\026J\036\020\"\032\0020\0352\006\020\037\032\0020\0162\f\020 \032\b\022\004\022\0020\0060!H\026J\b\020#\032\0020\035H\002J\b\020$\032\0020\035H\002J\020\020%\032\0020\0352\006\020&\032\0020'H\007J\b\020(\032\0020\035H\027J\b\020.\032\0020\035H\002J\b\020/\032\0020\035H\026J\b\0200\032\0020\035H\026J\006\0201\032\0020\035J\006\0202\032\0020\035J\b\0203\032\0020\035H\026J\b\0204\032\0020\035H\024R\032\020\005\032\0020\006X\016¢\006\016\n\000\032\004\b\007\020\b\"\004\b\t\020\nR\016\020\013\032\0020\fX\016¢\006\002\n\000R\016\020\r\032\0020\016X\016¢\006\002\n\000R\016\020\017\032\0020\016X\016¢\006\002\n\000R\032\020\020\032\0020\021X\016¢\006\016\n\000\032\004\b\022\020\023\"\004\b\024\020\025R\031\020\026\032\b\022\004\022\0020\0060\027¢\006\n\n\002\020\032\032\004\b\030\020\031R\032\020)\032\0020\016X\016¢\006\016\n\000\032\004\b*\020+\"\004\b,\020-¨\0065"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;", "<init>", "()V", "tempPassword", "", "getTempPassword", "()Ljava/lang/String;", "setTempPassword", "(Ljava/lang/String;)V", "needBinding", "", "backShiftTimes", "", "frontShiftTimes", "tab3", "Landroidx/fragment/app/Fragment;", "getTab3", "()Landroidx/fragment/app/Fragment;", "setTab3", "(Landroidx/fragment/app/Fragment;)V", "PERMISSION", "", "getPERMISSION", "()[Ljava/lang/String;", "[Ljava/lang/String;", "hasPermission", "checkPermission", "", "onPermissionsDenied", "requestCode", "perms", "", "onPermissionsGranted", "setLog", "android11CheckExternalStorageManager", "onEvent", "event", "Lcom/ltwoo/estep/module/device/detail_2501/event/PasswordEvent;", "initData", "tryCount", "getTryCount", "()I", "setTryCount", "(I)V", "getFirmwareVersion", "initView", "initListener", "addEquipment", "saveEquipmentData", "finish", "onDestroy", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class Detail2201Activity extends BaseBindingActivity<Act2201DeviceDetailBinding> {
  private final String[] PERMISSION = new String[] { "android.permission.WRITE_EXTERNAL_STORAGE" };
  
  private int backShiftTimes;
  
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
    ThreadUtils.runOnUiThreadDelayed(new Detail2201Activity$$ExternalSyntheticLambda0(this), 100L);
  }
  
  private static final void getFirmwareVersion$lambda$0(Detail2201Activity paramDetail2201Activity) {
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2501.INSTANCE.getC_200100();
    BleTool.sendInstruct$default(bleTool, str2 + str1, new Detail2201Activity$getFirmwareVersion$1$1(), null, 4, null);
  }
  
  private final boolean hasPermission() {
    Context context = (Context)this;
    String[] arrayOfString = this.PERMISSION;
    return EasyPermissions.hasPermissions(context, Arrays.<String>copyOf(arrayOfString, arrayOfString.length));
  }
  
  private static final void initListener$lambda$2(Detail2201Activity paramDetail2201Activity, View paramView) {
    paramDetail2201Activity.finish();
  }
  
  private static final void initListener$lambda$3(Detail2201Activity paramDetail2201Activity, View paramView) {
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_210100();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    paramDetail2201Activity.startActivity((new Intent((Context)paramDetail2201Activity, DeviceManage2201Activity.class)).putExtra("version", ((Act2201DeviceDetailBinding)paramDetail2201Activity.getBinding()).deviceVersion.getText().toString()));
  }
  
  private static final Unit initListener$lambda$4(Detail2201Activity paramDetail2201Activity, int paramInt1, int paramInt2, boolean paramBoolean1, boolean paramBoolean2) {
    if (paramInt1 != -1)
      ((Act2201DeviceDetailBinding)paramDetail2201Activity.getBinding()).vpCtrl.setCurrentItem(paramInt2); 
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
    //   7: astore_3
    //   8: aload_3
    //   9: checkcast java/util/Map
    //   12: astore #4
    //   14: getstatic com/ltwoo/estep/ble/BleTool.INSTANCE : Lcom/ltwoo/estep/ble/BleTool;
    //   17: invokevirtual getMBleDevice : ()Lcom/clj/fastble/data/BleDevice;
    //   20: astore_1
    //   21: aload_1
    //   22: invokestatic checkNotNull : (Ljava/lang/Object;)V
    //   25: aload #4
    //   27: ldc_w 'snNumber'
    //   30: aload_1
    //   31: invokevirtual getName : ()Ljava/lang/String;
    //   34: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   39: pop
    //   40: aload #4
    //   42: ldc_w 'name'
    //   45: aload_0
    //   46: invokevirtual getBinding : ()Landroidx/viewbinding/ViewBinding;
    //   49: checkcast com/ltwoo/estep/databinding/Act2201DeviceDetailBinding
    //   52: getfield deviceName : Landroid/widget/TextView;
    //   55: invokevirtual getText : ()Ljava/lang/CharSequence;
    //   58: invokevirtual toString : ()Ljava/lang/String;
    //   61: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   66: pop
    //   67: aload #4
    //   69: ldc_w 'version'
    //   72: aload_0
    //   73: invokevirtual getBinding : ()Landroidx/viewbinding/ViewBinding;
    //   76: checkcast com/ltwoo/estep/databinding/Act2201DeviceDetailBinding
    //   79: getfield deviceVersion : Landroid/widget/TextView;
    //   82: invokevirtual getText : ()Ljava/lang/CharSequence;
    //   85: invokevirtual toString : ()Ljava/lang/String;
    //   88: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   93: pop
    //   94: aload #4
    //   96: ldc_w 'deviceId'
    //   99: getstatic com/ltwoo/estep/ble/InstructChar.INSTANCE : Lcom/ltwoo/estep/ble/InstructChar;
    //   102: invokevirtual getCHAR_DEVICE_ID : ()Ljava/lang/String;
    //   105: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   110: pop
    //   111: getstatic com/ltwoo/estep/ble/BleTool.INSTANCE : Lcom/ltwoo/estep/ble/BleTool;
    //   114: invokevirtual getMBleDevice : ()Lcom/clj/fastble/data/BleDevice;
    //   117: astore_1
    //   118: aload_1
    //   119: ifnull -> 133
    //   122: aload_1
    //   123: invokevirtual getMac : ()Ljava/lang/String;
    //   126: astore_2
    //   127: aload_2
    //   128: astore_1
    //   129: aload_2
    //   130: ifnonnull -> 136
    //   133: ldc ''
    //   135: astore_1
    //   136: aload #4
    //   138: ldc_w 'mac'
    //   141: aload_1
    //   142: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   147: pop
    //   148: aload #4
    //   150: ldc_w 'password'
    //   153: getstatic com/ltwoo/estep/ble/BleTool.INSTANCE : Lcom/ltwoo/estep/ble/BleTool;
    //   156: invokevirtual getPassword : ()Ljava/lang/String;
    //   159: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   164: pop
    //   165: getstatic com/ltwoo/estep/api/RetrofitManager.INSTANCE : Lcom/ltwoo/estep/api/RetrofitManager;
    //   168: invokevirtual getService : ()Lcom/ltwoo/estep/api/ApiService;
    //   171: aload_3
    //   172: invokeinterface addEquipment : (Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    //   177: invokestatic io : ()Lio/reactivex/rxjava3/core/Scheduler;
    //   180: invokevirtual subscribeOn : (Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    //   183: invokestatic mainThread : ()Lio/reactivex/rxjava3/core/Scheduler;
    //   186: invokevirtual observeOn : (Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    //   189: new com/ltwoo/estep/module/device/detail_2201/Detail2201Activity$addEquipment$1
    //   192: dup
    //   193: aload_0
    //   194: invokespecial <init> : (Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)V
    //   197: checkcast io/reactivex/rxjava3/core/Observer
    //   200: invokevirtual subscribe : (Lio/reactivex/rxjava3/core/Observer;)V
    //   203: return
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
    TextView textView = ((Act2201DeviceDetailBinding)getBinding()).include.tvTitle;
    String str5 = getString(R.string.device_detail_title);
    str2 = str2.substring(str2.length() - 6, str2.length());
    Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
    textView.setText(str5 + "-" + str2);
    textView = ((Act2201DeviceDetailBinding)getBinding()).deviceName;
    str2 = getIntent().getStringExtra("model");
    if (str2 == null)
      str2 = "RD-EG1201"; 
    textView.setText(str2);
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
    ((Act2201DeviceDetailBinding)getBinding()).include.ivBack.setOnClickListener(new Detail2201Activity$$ExternalSyntheticLambda1(this));
    ClickUtils.applySingleDebouncing((View)((Act2201DeviceDetailBinding)getBinding()).ivManage, 1000L, new Detail2201Activity$$ExternalSyntheticLambda2(this));
    DslTabLayout.observeIndexChange$default(((Act2201DeviceDetailBinding)getBinding()).dslTabLayout, null, new Detail2201Activity$$ExternalSyntheticLambda3(this), 1, null);
  }
  
  public void initView() {
    WaitDialog.show(getString(R.string.loading)).setOnBackPressedListener(new Detail2201Activity$$ExternalSyntheticLambda4());
    BleManager.getInstance().notify(BleTool.INSTANCE.getMBleDevice(), BleDefinedUUIDs.Service.NORDIC_UART.toString(), BleDefinedUUIDs.Characteristic.TX_CHARACTERISTIC.toString(), new Detail2201Activity$initView$2());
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
    RetrofitManager.INSTANCE.getService().saveEquipmentData(hashMap2).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new Detail2201Activity$saveEquipmentData$1(this));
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
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/Detail2201Activity$addEquipment$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2201Activity$addEquipment$1 extends RxSubscriber<BaseBean> {
    final Detail2201Activity this$0;
    
    Detail2201Activity$addEquipment$1() {
      super((Context)param1Detail2201Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        Context context;
        Detail2201Activity detail2201Activity = Detail2201Activity.this;
        int i = param1BaseBean.code;
        if (i != 200) {
          Context context1;
          String str;
          if (i != 202) {
            context1 = (Context)detail2201Activity;
            str = detail2201Activity.getString(R.string.binding_device_failed_hint);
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
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/Detail2201Activity$getFirmwareVersion$1$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2201Activity$getFirmwareVersion$1$1 extends BleWriteCallback {
    final Detail2201Activity this$0;
    
    public void onWriteFailure(BleException param1BleException) {
      int i = Detail2201Activity.this.getTryCount();
      Detail2201Activity.this.setTryCount(i + 1);
      Detail2201Activity.this.getFirmwareVersion();
    }
    
    public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_0B00();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    }
  }
  
  @Metadata(d1 = {"\000!\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\020\022\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\022\020\004\032\0020\0032\b\020\005\032\004\030\0010\006H\026J\022\020\007\032\0020\0032\b\020\b\032\004\030\0010\tH\027¨\006\n"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2", "Lcom/clj/fastble/callback/BleNotifyCallback;", "onNotifySuccess", "", "onNotifyFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "onCharacteristicChanged", "data", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2201Activity$initView$2 extends BleNotifyCallback {
    final Detail2201Activity this$0;
    
    private static final void onCharacteristicChanged$lambda$4(byte[] param1ArrayOfbyte, Detail2201Activity param1Detail2201Activity) {
      LogUtils.eTag("onSuccessChar", new Object[] { ByteTransformUtil.bytesToHex(param1ArrayOfbyte) });
      String str1 = ByteTransformUtil.bytesToHex(param1ArrayOfbyte);
      Intrinsics.checkNotNullExpressionValue(str1, "bytesToHex(...)");
      String str2 = str1.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str2, "toUpperCase(...)");
      String str3 = str2;
      str1 = "EEEEEE";
      int i = 0;
      if (StringsKt.contains$default(str3, str1, false, 2, null)) {
        TipDialog.show(param1Detail2201Activity.getString(R.string.password_error), WaitDialog.TYPE.ERROR, 500L).setDialogLifecycleCallback(new Detail2201Activity$initView$2$onCharacteristicChanged$1$1());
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
          (Detail2201Activity.access$getBinding(param1Detail2201Activity)).batteryTxt.setText(i + "%");
          if (i > 100) {
            (Detail2201Activity.access$getBinding(param1Detail2201Activity)).batteryTxt.setVisibility(8);
          } else {
            (Detail2201Activity.access$getBinding(param1Detail2201Activity)).batteryTxt.setVisibility(0);
          } 
          if (i > 100) {
            (Detail2201Activity.access$getBinding(param1Detail2201Activity)).ivBattery.setImageResource(R.drawable.ic_battery_charging);
          } else if (81 <= i && i < 101) {
            (Detail2201Activity.access$getBinding(param1Detail2201Activity)).ivBattery.setImageResource(R.drawable.ic_battery_100);
          } else if (61 <= i && i < 81) {
            (Detail2201Activity.access$getBinding(param1Detail2201Activity)).ivBattery.setImageResource(R.drawable.ic_battery_75);
          } else if (31 <= i && i < 61) {
            (Detail2201Activity.access$getBinding(param1Detail2201Activity)).ivBattery.setImageResource(R.drawable.ic_battery_50);
          } else if (5 <= i && i < 31) {
            (Detail2201Activity.access$getBinding(param1Detail2201Activity)).ivBattery.setImageResource(R.drawable.ic_battery_30);
            Animation animation = AnimationUtils.loadAnimation((Context)param1Detail2201Activity, R.anim.big_to_small);
            Intrinsics.checkNotNullExpressionValue(animation, "loadAnimation(...)");
            (Detail2201Activity.access$getBinding(param1Detail2201Activity)).ivBattery.startAnimation(animation);
          } else if (i >= 0 && i < 6) {
            (Detail2201Activity.access$getBinding(param1Detail2201Activity)).ivBattery.setImageResource(R.drawable.ic_battery_25);
            Animation animation = AnimationUtils.loadAnimation((Context)param1Detail2201Activity, R.anim.big_to_small);
            Intrinsics.checkNotNullExpressionValue(animation, "loadAnimation(...)");
            (Detail2201Activity.access$getBinding(param1Detail2201Activity)).ivBattery.startAnimation(animation);
          } 
        } else {
          BleTool bleTool;
          String str4;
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
            TextView textView = (Detail2201Activity.access$getBinding(param1Detail2201Activity)).deviceVersion;
            str1 = str1.substring(1);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            textView.setText("v" + str1);
            if (param1Detail2201Activity.needBinding)
              param1Detail2201Activity.addEquipment(); 
            list = CollectionsKt.listOf((Object[])new Fragment[] { (Fragment)new RearDerailleur2501Fragment(), param1Detail2201Activity.getTab3() });
            ViewPager1Delegate.Companion companion = ViewPager1Delegate.Companion;
            ViewPagerForScrollView viewPagerForScrollView = (Detail2201Activity.access$getBinding(param1Detail2201Activity)).vpCtrl;
            Intrinsics.checkNotNullExpressionValue(viewPagerForScrollView, "vpCtrl");
            ViewPager1Delegate.Companion.install$default(companion, (ViewPager)viewPagerForScrollView, (Detail2201Activity.access$getBinding(param1Detail2201Activity)).dslTabLayout, null, 4, null);
            (Detail2201Activity.access$getBinding(param1Detail2201Activity)).vpCtrl.setOffscreenPageLimit(1);
            (Detail2201Activity.access$getBinding(param1Detail2201Activity)).vpCtrl.setAdapter((PagerAdapter)new Detail2201Activity$initView$2$onCharacteristicChanged$1$3(list, param1Detail2201Activity.getSupportFragmentManager()));
            bleTool = BleTool.INSTANCE;
            String str5 = InstructChar.getSEND_HEAD_2501();
            str4 = Command_2501.INSTANCE.getC_0A00();
            BleTool.sendInstruct$default(bleTool, str5 + str4, null, null, 6, null);
            WaitDialog.dismiss();
            ThreadUtils.runOnUiThreadDelayed(new Detail2201Activity$initView$2$$ExternalSyntheticLambda1(), 100L);
          } else if (StringsKt.contains$default((CharSequence)list, str + "27", false, 2, null)) {
            str1 = str4.substring(18, 20);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            if (Intrinsics.areEqual(str1, "00")) {
              str1 = str4.substring(20, 22);
              Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
              if (Intrinsics.areEqual(str1, "01")) {
                bleTool.setTab3((Fragment)new Shifter2501Fragment());
                (Detail2201Activity.access$getBinding((Detail2201Activity)bleTool)).tvShifter.setText(bleTool.getString(R.string.detail_2501_tab_3));
                BleTool.INSTANCE.setShifterType("01");
              } else if (Intrinsics.areEqual(str1, "02")) {
                bleTool.setTab3((Fragment)new Shifter2501Fragment2());
                (Detail2201Activity.access$getBinding((Detail2201Activity)bleTool)).tvShifter.setText(bleTool.getString(R.string.detail_2601_tab_2));
                BleTool.INSTANCE.setShifterType("02");
              } else {
                bleTool.setTab3((Fragment)new Shifter2501Fragment());
                (Detail2201Activity.access$getBinding((Detail2201Activity)bleTool)).tvShifter.setText(bleTool.getString(R.string.detail_2501_tab_3));
                BleTool.INSTANCE.setShifterType("01");
              } 
            } else {
              str1 = str4.substring(18, 20);
              Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
              if (Intrinsics.areEqual(str1, "01"))
                CustomDialog.build().setCancelable(false).setMaskColor(bleTool.getColor(R.color.dialogMaskColor)).setCustomView(new Detail2201Activity$initView$2$onCharacteristicChanged$1$5(R.layout.dialog_tip_2)).show(); 
            } 
          } else if (StringsKt.contains$default((CharSequence)list, str + "10", false, 2, null)) {
            EventBus.getDefault().post(new BleAnswerEvent("notify", str4));
          } else if (StringsKt.contains$default((CharSequence)list, str + "11", false, 2, null)) {
            EventBus.getDefault().post(new BleAnswerEvent("notify", str4));
          } else {
            BleTool bleTool1;
            if (StringsKt.contains$default((CharSequence)list, str + "14", false, 2, null)) {
              bleTool1 = BleTool.INSTANCE;
              str1 = str4.substring(22, 26);
              Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
              i = Integer.parseInt(bleTool1.getRealData(str1));
              bleTool1 = BleTool.INSTANCE;
              str1 = str4.substring(18, 22);
              Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
              ((Detail2201Activity)bleTool).backShiftTimes = i + Integer.parseInt(bleTool1.getRealData(str1)) * 65536;
              EventBus.getDefault().post(new BleAnswerEvent("notify", str4));
              bleTool = BleTool.INSTANCE;
              str4 = InstructChar.getSEND_HEAD_2501();
              str1 = Command_2501.INSTANCE.getC_1500();
              BleTool.sendInstruct$default(bleTool, str4 + str1, null, null, 6, null);
            } else {
              String str5;
              BleTool bleTool2;
              if (StringsKt.contains$default((CharSequence)bleTool1, str + "15", false, 2, null)) {
                BleTool bleTool3 = BleTool.INSTANCE;
                String str6 = str4.substring(22, 26);
                Intrinsics.checkNotNullExpressionValue(str6, "substring(...)");
                i = Integer.parseInt(bleTool3.getRealData(str6));
                bleTool2 = BleTool.INSTANCE;
                str5 = str4.substring(18, 22);
                Intrinsics.checkNotNullExpressionValue(str5, "substring(...)");
                ((Detail2201Activity)bleTool).frontShiftTimes = i + Integer.parseInt(bleTool2.getRealData(str5)) * 65536;
                if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
                  bleTool.saveEquipmentData(); 
                EventBus.getDefault().post(new BleAnswerEvent("notify", str4));
              } else {
                String str6;
                String str7;
                if (StringsKt.contains$default((CharSequence)bleTool2, str + "17", false, 2, null)) {
                  if (StringsKt.contains$default((CharSequence)bleTool2, "FFFFFF", false, 2, null)) {
                    str4 = bleTool.getTempPassword();
                    int j = str4.length();
                    while (i < j) {
                      str7 = Integer.toString(str4.charAt(i), CharsKt.checkRadix(16));
                      Intrinsics.checkNotNullExpressionValue(str7, "toString(...)");
                      str5 = str5 + str7;
                      i++;
                    } 
                    BleTool.INSTANCE.setPassword(bleTool.getTempPassword());
                    InstructChar.INSTANCE.setSEND_PASSWORD(str5);
                    Context context = (Context)bleTool;
                    str6 = bleTool.getString(R.string.success);
                    Intrinsics.checkNotNullExpressionValue(str6, "getString(...)");
                    ExtensionsKt.showToast(context, str6);
                  } 
                } else if (StringsKt.contains$default(str7, str + "18", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str4));
                } else if (StringsKt.contains$default(str7, str + "19", false, 2, null)) {
                  ActivityUtils.finishActivity(DeviceManage2201Activity.class);
                  str6.finish();
                } else if (StringsKt.contains$default(str7, str + "1A", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str4));
                } else if (StringsKt.contains$default(str7, str + "1B", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str4));
                } else if (StringsKt.contains$default(str7, str + "20", false, 2, null)) {
                  BleTool bleTool3 = BleTool.INSTANCE;
                  str6 = str4.substring(18, 20);
                  Intrinsics.checkNotNullExpressionValue(str6, "substring(...)");
                  i = Integer.parseInt(bleTool3.getRealData(str6));
                  DeviceConfig2501.INSTANCE.setSpeed(i);
                } else if (StringsKt.contains$default(str7, str + "21", false, 2, null)) {
                  EventBus.getDefault().post(new BleAnswerEvent("notify", str4));
                } 
              } 
            } 
          } 
        } 
      } 
    }
    
    private static final void onCharacteristicChanged$lambda$4$lambda$3() {
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_1400();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    }
    
    private static final void onNotifySuccess$lambda$0() {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_270100();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    }
    
    private static final void onNotifySuccess$lambda$1(Detail2201Activity param1Detail2201Activity) {
      param1Detail2201Activity.getFirmwareVersion();
    }
    
    public void onCharacteristicChanged(byte[] param1ArrayOfbyte) {
      Detail2201Activity detail2201Activity = Detail2201Activity.this;
      detail2201Activity.runOnUiThread(new Detail2201Activity$initView$2$$ExternalSyntheticLambda0(param1ArrayOfbyte, detail2201Activity));
    }
    
    public void onNotifyFailure(BleException param1BleException) {
      WaitDialog.dismiss();
    }
    
    public void onNotifySuccess() {
      LogUtils.eTag("onSuccess", new Object[] { "notify success" });
      ThreadUtils.runOnUiThreadDelayed(new Detail2201Activity$initView$2$$ExternalSyntheticLambda2(), 100L);
      ThreadUtils.runOnUiThreadDelayed(new Detail2201Activity$initView$2$$ExternalSyntheticLambda3(Detail2201Activity.this), 500L);
    }
    
    @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$onCharacteristicChanged$1$1", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/WaitDialog;", "onDismiss", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Detail2201Activity$initView$2$onCharacteristicChanged$1$1 extends DialogLifecycleCallback<WaitDialog> {
      final Detail2201Activity this$0;
      
      public void onDismiss(WaitDialog param1WaitDialog) {
        super.onDismiss((BaseDialog)param1WaitDialog);
        Detail2201Activity.this.finish();
      }
    }
    
    @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\005H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$onCharacteristicChanged$1$3", "Landroidx/fragment/app/FragmentStatePagerAdapter;", "getItem", "Landroidx/fragment/app/Fragment;", "position", "", "getCount", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Detail2201Activity$initView$2$onCharacteristicChanged$1$3 extends FragmentStatePagerAdapter {
      final List<Fragment> $fragmentList;
      
      Detail2201Activity$initView$2$onCharacteristicChanged$1$3(List<? extends Fragment> param1List, FragmentManager param1FragmentManager) {
        super(param1FragmentManager);
      }
      
      public int getCount() {
        return this.$fragmentList.size();
      }
      
      public Fragment getItem(int param1Int) {
        return this.$fragmentList.get(param1Int);
      }
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$onCharacteristicChanged$1$5", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Detail2201Activity$initView$2$onCharacteristicChanged$1$5 extends OnBindView<CustomDialog> {
      final Detail2201Activity this$0;
      
      Detail2201Activity$initView$2$onCharacteristicChanged$1$5(int param1Int) {
        super(param1Int);
      }
      
      private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, Detail2201Activity param1Detail2201Activity, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
        ActivityUtils.finishActivity(DeviceManage2201Activity.class);
        param1Detail2201Activity.finish();
      }
      
      public void onBind(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1View);
        Detail2201Activity detail2201Activity = Detail2201Activity.this;
        ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(detail2201Activity.getString(R.string.setting_success_and_reconnect));
        ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new Detail2201Activity$initView$2$onCharacteristicChanged$1$5$$ExternalSyntheticLambda0(param1CustomDialog, detail2201Activity));
      }
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$onCharacteristicChanged$1$1", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/WaitDialog;", "onDismiss", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2201Activity$initView$2$onCharacteristicChanged$1$1 extends DialogLifecycleCallback<WaitDialog> {
    final Detail2201Activity this$0;
    
    public void onDismiss(WaitDialog param1WaitDialog) {
      super.onDismiss((BaseDialog)param1WaitDialog);
      Detail2201Activity.this.finish();
    }
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\005H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$onCharacteristicChanged$1$3", "Landroidx/fragment/app/FragmentStatePagerAdapter;", "getItem", "Landroidx/fragment/app/Fragment;", "position", "", "getCount", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2201Activity$initView$2$onCharacteristicChanged$1$3 extends FragmentStatePagerAdapter {
    final List<Fragment> $fragmentList;
    
    Detail2201Activity$initView$2$onCharacteristicChanged$1$3(List<? extends Fragment> param1List, FragmentManager param1FragmentManager) {
      super(param1FragmentManager);
    }
    
    public int getCount() {
      return this.$fragmentList.size();
    }
    
    public Fragment getItem(int param1Int) {
      return this.$fragmentList.get(param1Int);
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$onCharacteristicChanged$1$5", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2201Activity$initView$2$onCharacteristicChanged$1$5 extends OnBindView<CustomDialog> {
    final Detail2201Activity this$0;
    
    Detail2201Activity$initView$2$onCharacteristicChanged$1$5(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, Detail2201Activity param1Detail2201Activity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      ActivityUtils.finishActivity(DeviceManage2201Activity.class);
      param1Detail2201Activity.finish();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      Detail2201Activity detail2201Activity = Detail2201Activity.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(detail2201Activity.getString(R.string.setting_success_and_reconnect));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new Detail2201Activity$initView$2$onCharacteristicChanged$1$5$$ExternalSyntheticLambda0(param1CustomDialog, detail2201Activity));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2201/Detail2201Activity$saveEquipmentData$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Detail2201Activity$saveEquipmentData$1 extends RxSubscriber<BaseBean> {
    Detail2201Activity$saveEquipmentData$1(Detail2201Activity param1Detail2201Activity) {
      super((Context)param1Detail2201Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {}
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2201\Detail2201Activity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */