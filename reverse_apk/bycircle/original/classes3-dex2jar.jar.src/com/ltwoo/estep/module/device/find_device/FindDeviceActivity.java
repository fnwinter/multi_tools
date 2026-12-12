package com.ltwoo.estep.module.device.find_device;

import android.app.Activity;
import android.bluetooth.BluetoothGatt;
import android.content.Context;
import android.content.Intent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.activity.result.ActivityResult;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContract;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.fragment.app.FragmentActivity;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.KeyboardUtils;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestBuilder;
import com.bumptech.glide.load.engine.DiskCacheStrategy;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.clj.fastble.BleManager;
import com.clj.fastble.callback.BleGattCallback;
import com.clj.fastble.callback.BleScanCallback;
import com.clj.fastble.data.BleDevice;
import com.clj.fastble.data.BleScanState;
import com.clj.fastble.exception.BleException;
import com.clj.fastble.scan.BleScanRuleConfig;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.dialogs.WaitDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.app.MyApplication;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.DeviceType;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.ActFindDeviceBinding;
import com.ltwoo.estep.databinding.ItemFindDeviceBinding;
import com.ltwoo.estep.module.bicycle.BicycleListBean;
import com.ltwoo.estep.module.device.DeviceListBean;
import com.ltwoo.estep.module.device.detail_2201.Detail2201Activity;
import com.ltwoo.estep.module.device.detail_2202.Detail2202Activity;
import com.ltwoo.estep.module.device.detail_2402.Detail2402Activity;
import com.ltwoo.estep.module.device.detail_2501.Detail2501Activity;
import com.ltwoo.estep.module.device.detail_2502.Detail2502Activity;
import com.ltwoo.estep.module.device.detail_2504.Detail2504Activity;
import com.ltwoo.estep.module.device.detail_2601.Detail2601Activity;
import com.ltwoo.estep.module.device.detail_2601.add_device_info.AddDeviceInfo2601Activity;
import com.ltwoo.estep.module.device.detail_2606.AddDeviceInfo2606Activity;
import com.ltwoo.estep.module.device.detail_2606.Detail2606Activity;
import com.ltwoo.estep.module.device.detail_6300.Detail6300Activity;
import com.ltwoo.estep.module.device.detail_7402.Detail7402Activity;
import com.ltwoo.estep.module.main.MainActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.scwang.smart.refresh.layout.api.RefreshLayout;
import com.wynsbin.vciv.VerificationCodeInputView;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.jvm.internal.TypeIntrinsics;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;
import pub.devrel.easypermissions.EasyPermissions;

@Metadata(d1 = {"\000h\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\020\016\n\002\b\005\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\020\b\n\002\b\002\n\002\020\002\n\000\n\002\030\002\n\002\b\005\n\002\020 \n\002\b\005\n\002\030\002\n\002\b\017\030\0002\b\022\004\022\0020\0020\001:\00289B\007¢\006\004\b\003\020\004J\020\020\034\032\0020\0352\006\020\036\032\0020\037H\007J\b\020 \032\0020\035H\026J\b\020!\032\0020\035H\026J\036\020\"\032\0020\0352\006\020#\032\0020\0322\f\020$\032\b\022\004\022\0020\r0%H\026J\b\020&\032\0020\035H\002J\b\020'\032\0020\035H\026J\b\020(\032\0020\035H\024J\032\020)\032\0020\0352\006\020*\032\0020+2\b\b\002\020,\032\0020\rH\002J\032\020-\032\0020\0352\006\020*\032\0020+2\b\b\002\020,\032\0020\rH\002J\b\020.\032\0020\035H\002J\016\020/\032\0020\0352\006\020*\032\0020+J\016\0200\032\0020\0352\006\020*\032\0020+J\006\0201\032\0020\035J\026\0202\032\0020\0352\006\0203\032\0020\0322\006\0204\032\0020\rJ\020\0205\032\0020\0352\006\020*\032\0020+H\002J\006\0206\032\0020\035J\b\0207\032\0020\035H\002R\022\020\005\032\0060\006R\0020\000X.¢\006\002\n\000R\036\020\007\032\022\022\004\022\0020\t0\bj\b\022\004\022\0020\t`\nX\016¢\006\002\n\000R \020\013\032\b\022\004\022\0020\r0\fX\016¢\006\016\n\000\032\004\b\016\020\017\"\004\b\020\020\021R\034\020\022\032\020\022\f\022\n \025*\004\030\0010\0240\0240\023X\004¢\006\002\n\000R\036\020\026\032\022\022\004\022\0020\r0\bj\b\022\004\022\0020\r`\nX\016¢\006\002\n\000R\024\020\027\032\b\022\004\022\0020\0300\fX\016¢\006\002\n\000R\016\020\031\032\0020\032X\016¢\006\002\n\000R\016\020\033\032\0020\032X\016¢\006\002\n\000¨\006:"}, d2 = {"Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;", "<init>", "()V", "mDeviceAdapter", "Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;", "bindDeviceList", "Ljava/util/ArrayList;", "Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;", "Lkotlin/collections/ArrayList;", "PERMISSION", "", "", "getPERMISSION", "()Ljava/util/List;", "setPERMISSION", "(Ljava/util/List;)V", "enableBluetooth", "Landroidx/activity/result/ActivityResultLauncher;", "Landroid/content/Intent;", "kotlin.jvm.PlatformType", "bikeStrList", "bikeList", "Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;", "deviceHandle", "", "bikeId", "onGetMessage", "", "event", "Lcom/ltwoo/estep/module/device/find_device/BindToBikeEvent;", "initData", "initView", "onPermissionsGranted", "requestCode", "perms", "", "dialogLocationPermissionTip", "initListener", "onDestroy", "connect", "bleDevice", "Lcom/clj/fastble/data/BleDevice;", "password", "gotoDetail", "startScan", "isBinding", "getDeviceId", "getBicycleList", "batchMoveEquipment", "bicycleId", "snNumber", "showPasswordDialog", "showConnectFailDialog", "getEquipmentList", "DeviceAdapter", "OnDeviceClickListener", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class FindDeviceActivity extends BaseBindingActivity<ActFindDeviceBinding> {
  private List<String> PERMISSION = CollectionsKt.mutableListOf((Object[])new String[] { "android.permission.ACCESS_FINE_LOCATION", "android.permission.ACCESS_COARSE_LOCATION" });
  
  private int bikeId;
  
  private List<BicycleListBean.DataBean> bikeList;
  
  private ArrayList<String> bikeStrList;
  
  private ArrayList<BoundDeviceBean> bindDeviceList = new ArrayList<>();
  
  private int deviceHandle;
  
  private final ActivityResultLauncher<Intent> enableBluetooth;
  
  private DeviceAdapter mDeviceAdapter;
  
  public FindDeviceActivity() {
    ActivityResultLauncher<Intent> activityResultLauncher = registerForActivityResult((ActivityResultContract)new ActivityResultContracts.StartActivityForResult(), new FindDeviceActivity$$ExternalSyntheticLambda0(this));
    Intrinsics.checkNotNullExpressionValue(activityResultLauncher, "registerForActivityResult(...)");
    this.enableBluetooth = activityResultLauncher;
    this.bikeStrList = new ArrayList<>();
    this.bikeList = new ArrayList<>();
  }
  
  private final void connect(BleDevice paramBleDevice, String paramString) {
    BleManager.getInstance().connect(paramBleDevice, new FindDeviceActivity$connect$1(paramString));
  }
  
  private final void dialogLocationPermissionTip() {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new FindDeviceActivity$dialogLocationPermissionTip$1(R.layout.dialog_tip)).show();
  }
  
  private static final void enableBluetooth$lambda$0(FindDeviceActivity paramFindDeviceActivity, ActivityResult paramActivityResult) {
    if (paramActivityResult.getResultCode() == -1) {
      ((ActFindDeviceBinding)paramFindDeviceActivity.getBinding()).smartLayout.autoRefresh();
    } else {
      Context context = (Context)paramFindDeviceActivity;
      String str = paramFindDeviceActivity.getString(R.string.enable_bluetooth_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      paramFindDeviceActivity.finish();
    } 
  }
  
  private final void getEquipmentList() {
    RetrofitManager.INSTANCE.getService().getEquipmentList(new HashMap<>()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new FindDeviceActivity$getEquipmentList$1());
  }
  
  private final void gotoDetail(BleDevice paramBleDevice, String paramString) {
    DeviceType.Companion companion = DeviceType.Companion;
    String str = paramBleDevice.getName();
    Intrinsics.checkNotNullExpressionValue(str, "getName(...)");
    DeviceType deviceType = DeviceType.Companion.getType$default(companion, str, null, 2, null);
    BleTool.INSTANCE.setDeviceType(deviceType);
    int i = WhenMappings.$EnumSwitchMapping$0[deviceType.ordinal()];
    boolean bool1 = false;
    boolean bool8 = false;
    boolean bool2 = false;
    boolean bool6 = false;
    boolean bool4 = false;
    boolean bool5 = false;
    boolean bool7 = false;
    boolean bool3 = false;
    switch (i) {
      default:
        return;
      case 14:
        InstructChar.INSTANCE.setCHAR_DEVICE_ID("464646");
        bool1 = bool3;
        if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
          bool1 = true; 
        startActivity((new Intent((Context)this, Detail2402Activity.class)).putExtra("needBinding", bool1).putExtra("password", paramString));
      case 13:
        if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
          bool1 = true; 
        startActivity((new Intent((Context)this, Detail6300Activity.class)).putExtra("needBinding", bool1));
      case 11:
      case 12:
        InstructChar.INSTANCE.setCHAR_DEVICE_ID("464646");
        bool1 = bool8;
        if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
          bool1 = true; 
        startActivity((new Intent((Context)this, Detail7402Activity.class)).putExtra("needBinding", bool1).putExtra("password", paramString));
      case 10:
        InstructChar.INSTANCE.setCHAR_DEVICE_ID("464646");
        bool1 = bool2;
        if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
          bool1 = true; 
        startActivity((new Intent((Context)this, Detail2202Activity.class)).putExtra("needBinding", bool1).putExtra("password", paramString));
      case 9:
        InstructChar.INSTANCE.setCHAR_DEVICE_ID("464646");
        bool1 = bool6;
        if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
          bool1 = true; 
        startActivity((new Intent((Context)this, Detail2201Activity.class)).putExtra("needBinding", bool1).putExtra("password", paramString));
      case 8:
        InstructChar.INSTANCE.setCHAR_DEVICE_ID("464646");
        bool1 = bool4;
        if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
          bool1 = true; 
        startActivity((new Intent((Context)this, Detail2502Activity.class)).putExtra("needBinding", bool1).putExtra("password", paramString));
      case 6:
      case 7:
        InstructChar.INSTANCE.setCHAR_DEVICE_ID("464646");
        bool1 = bool5;
        if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
          bool1 = true; 
        startActivity((new Intent((Context)this, Detail2504Activity.class)).putExtra("needBinding", bool1).putExtra("password", paramString));
      case 3:
      case 4:
      case 5:
        InstructChar.INSTANCE.setCHAR_DEVICE_ID("464646");
        bool1 = bool7;
        if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
          bool1 = true; 
        startActivity((new Intent((Context)this, Detail2501Activity.class)).putExtra("needBinding", bool1).putExtra("password", paramString));
      case 2:
        if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN && this.deviceHandle != 2) {
          startActivity((new Intent((Context)this, AddDeviceInfo2606Activity.class)).putExtra("needBinding", true));
        } else {
          InstructChar.INSTANCE.setCHAR_DEVICE_ID("464646464646");
          startActivity(new Intent((Context)this, Detail2606Activity.class));
        } 
      case 1:
        break;
    } 
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN && this.deviceHandle != 2)
      startActivity((new Intent((Context)this, AddDeviceInfo2601Activity.class)).putExtra("needBinding", true)); 
    InstructChar.INSTANCE.setCHAR_DEVICE_ID("464646464646");
    startActivity(new Intent((Context)this, Detail2601Activity.class));
  }
  
  private static final void initListener$lambda$1(FindDeviceActivity paramFindDeviceActivity, View paramView) {
    paramFindDeviceActivity.finish();
  }
  
  private static final void initListener$lambda$2(FindDeviceActivity paramFindDeviceActivity, RefreshLayout paramRefreshLayout) {
    Intrinsics.checkNotNullParameter(paramRefreshLayout, "it");
    paramFindDeviceActivity.startScan();
  }
  
  private final void showPasswordDialog(BleDevice paramBleDevice) {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new FindDeviceActivity$showPasswordDialog$1(paramBleDevice, R.layout.dialog_input_password)).show();
  }
  
  private final void startScan() {
    Context context = (Context)this;
    if (!ExtensionsKt.isLocServiceEnable(context)) {
      String str = getString(R.string.open_the_location_service);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      ((ActFindDeviceBinding)getBinding()).smartLayout.finishRefresh();
      return;
    } 
    if (!BleManager.getInstance().isBlueEnable()) {
      String str = getString(R.string.enable_bluetooth_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      ((ActFindDeviceBinding)getBinding()).smartLayout.finishRefresh();
      return;
    } 
    BleScanRuleConfig.Builder builder = new BleScanRuleConfig.Builder();
    builder.setDeviceName(true, new String[] { "LT" }).setScanTimeOut(8000L);
    BleManager.getInstance().initScanRule(builder.build());
    BleManager.getInstance().scan(new FindDeviceActivity$startScan$1());
  }
  
  public final void batchMoveEquipment(int paramInt, String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "snNumber");
    HashMap<Object, Object> hashMap = new HashMap<>();
    if (paramInt != 0)
      hashMap.put("bicycleTagId", String.valueOf(paramInt)); 
    hashMap.put("snNumberContent", paramString);
    RetrofitManager.INSTANCE.getService().batchMoveEquipment(hashMap).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new FindDeviceActivity$batchMoveEquipment$1());
  }
  
  public final void getBicycleList() {
    RetrofitManager.INSTANCE.getService().listBicycleTag(new HashMap<>()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new FindDeviceActivity$getBicycleList$1());
  }
  
  public final void getDeviceId(BleDevice paramBleDevice) {
    Intrinsics.checkNotNullParameter(paramBleDevice, "bleDevice");
    RetrofitManager.INSTANCE.getService().getDeviceId(new HashMap<>()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new FindDeviceActivity$getDeviceId$1(paramBleDevice));
  }
  
  public final List<String> getPERMISSION() {
    return this.PERMISSION;
  }
  
  public void initData() {
    ((ActFindDeviceBinding)getBinding()).include.tvTitle.setText(getString(R.string.search_for_devices));
    ArrayList<BoundDeviceBean> arrayList2 = getIntent().getParcelableArrayListExtra("bindDeviceList");
    ArrayList<BoundDeviceBean> arrayList1 = arrayList2;
    if (arrayList2 == null)
      arrayList1 = new ArrayList(); 
    this.bindDeviceList = arrayList1;
    if (ExtensionsKt.isAndroid12()) {
      this.PERMISSION.add("android.permission.BLUETOOTH_SCAN");
      this.PERMISSION.add("android.permission.BLUETOOTH_CONNECT");
    } 
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN) {
      getEquipmentList();
      getBicycleList();
    } 
  }
  
  public void initListener() {
    ((ActFindDeviceBinding)getBinding()).include.ivBack.setOnClickListener(new FindDeviceActivity$$ExternalSyntheticLambda1(this));
    ((ActFindDeviceBinding)getBinding()).smartLayout.setOnRefreshListener(new FindDeviceActivity$$ExternalSyntheticLambda2(this));
    ((ActFindDeviceBinding)getBinding()).smartLayout.setEnableLoadMore(false);
    DeviceAdapter deviceAdapter2 = this.mDeviceAdapter;
    DeviceAdapter deviceAdapter1 = deviceAdapter2;
    if (deviceAdapter2 == null) {
      Intrinsics.throwUninitializedPropertyAccessException("mDeviceAdapter");
      deviceAdapter1 = null;
    } 
    deviceAdapter1.setOnDeviceClickListener(new FindDeviceActivity$initListener$3());
  }
  
  public void initView() {
    RecyclerView recyclerView1 = ((ActFindDeviceBinding)getBinding()).rvDevice;
    Context context = (Context)this;
    recyclerView1.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager(context));
    this.mDeviceAdapter = new DeviceAdapter(new ArrayList<>());
    RecyclerView recyclerView2 = ((ActFindDeviceBinding)getBinding()).rvDevice;
    DeviceAdapter deviceAdapter2 = this.mDeviceAdapter;
    DeviceAdapter deviceAdapter1 = deviceAdapter2;
    if (deviceAdapter2 == null) {
      Intrinsics.throwUninitializedPropertyAccessException("mDeviceAdapter");
      deviceAdapter1 = null;
    } 
    recyclerView2.setAdapter((RecyclerView.Adapter)deviceAdapter1);
    String[] arrayOfString = this.PERMISSION.<String>toArray(new String[0]);
    if (EasyPermissions.hasPermissions(context, Arrays.<String>copyOf(arrayOfString, arrayOfString.length))) {
      this.enableBluetooth.launch(new Intent("android.bluetooth.adapter.action.REQUEST_ENABLE"));
    } else if (!EasyPermissions.hasPermissions(context, new String[] { "android.permission.ACCESS_FINE_LOCATION" })) {
      dialogLocationPermissionTip();
    } else {
      Activity activity = (Activity)this;
      String str = getString(R.string.android_12_ble_permission_hint);
      arrayOfString = this.PERMISSION.<String>toArray(new String[0]);
      EasyPermissions.requestPermissions(activity, str, 0, Arrays.<String>copyOf(arrayOfString, arrayOfString.length));
    } 
  }
  
  public final void isBinding(BleDevice paramBleDevice) {
    Intrinsics.checkNotNullParameter(paramBleDevice, "bleDevice");
    RetrofitManager.INSTANCE.getService().isBindingEquipment(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", paramBleDevice.getName()) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new FindDeviceActivity$isBinding$1(paramBleDevice));
  }
  
  protected void onDestroy() {
    BleManager.getInstance().disconnectAllDevice();
    if (BleManager.getInstance().getScanSate() == BleScanState.STATE_SCANNING)
      BleManager.getInstance().cancelScan(); 
    super.onDestroy();
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onGetMessage(BindToBikeEvent paramBindToBikeEvent) {
    Intrinsics.checkNotNullParameter(paramBindToBikeEvent, "event");
    int i = this.bikeId;
    String str = paramBindToBikeEvent.sn;
    Intrinsics.checkNotNullExpressionValue(str, "sn");
    batchMoveEquipment(i, str);
  }
  
  public void onPermissionsGranted(int paramInt, List<String> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "perms");
    super.onPermissionsGranted(paramInt, paramList);
    if (paramInt == 0 && paramList.containsAll(this.PERMISSION)) {
      this.enableBluetooth.launch(new Intent("android.bluetooth.adapter.action.REQUEST_ENABLE"));
    } else {
      if (!paramList.contains("android.permission.ACCESS_FINE_LOCATION"))
        dialogLocationPermissionTip(); 
      if (!paramList.contains("android.permission.BLUETOOTH_SCAN") || !paramList.contains("android.permission.BLUETOOTH_CONNECT")) {
        Context context = (Context)this;
        String str = getString(R.string.android_12_ble_permission_hint);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(context, str);
        finish();
      } 
    } 
  }
  
  public final void setPERMISSION(List<String> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "<set-?>");
    this.PERMISSION = paramList;
  }
  
  public final void showConnectFailDialog() {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new FindDeviceActivity$showConnectFailDialog$1(R.layout.dialog_tip_2)).show();
  }
  
  @Metadata(d1 = {"\000D\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\004\n\002\020\002\n\002\b\003\n\002\030\002\n\002\b\005\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\035B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ\016\020\n\032\0020\0132\006\020\f\032\0020\002J\006\020\r\032\0020\013J\020\020\020\032\0020\0132\b\020\021\032\004\030\0010\017J*\020\022\032\0020\0132\016\020\023\032\n0\003R\0060\000R\0020\0042\006\020\024\032\0020\0252\b\020\026\032\004\030\0010\002H\024J(\020\027\032\n0\003R\0060\000R\0020\0042\006\020\030\032\0020\0312\006\020\032\032\0020\0332\006\020\034\032\0020\025H\024R\024\020\t\032\b\022\004\022\0020\0020\006X\004¢\006\002\n\000R\020\020\016\032\004\030\0010\017X\016¢\006\002\n\000¨\006\036"}, d2 = {"Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/clj/fastble/data/BleDevice;", "Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;", "Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Ljava/util/List;)V", "bleDeviceList", "addDevice", "", "bleDevice", "clearScanDevice", "mListener", "Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$OnDeviceClickListener;", "setOnDeviceClickListener", "listener", "onBindViewHolder", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class DeviceAdapter extends BaseQuickAdapter<BleDevice, DeviceAdapter.VH> {
    private final List<BleDevice> bleDeviceList;
    
    private FindDeviceActivity.OnDeviceClickListener mListener;
    
    final FindDeviceActivity this$0;
    
    public DeviceAdapter(List<BleDevice> param1List) {
      super(param1List);
      this.bleDeviceList = param1List;
    }
    
    private static final void onBindViewHolder$lambda$2(DeviceAdapter param1DeviceAdapter, BleDevice param1BleDevice, VH param1VH, View param1View) {
      FindDeviceActivity.OnDeviceClickListener onDeviceClickListener = param1DeviceAdapter.mListener;
      if (onDeviceClickListener != null) {
        Intrinsics.checkNotNull(onDeviceClickListener);
        onDeviceClickListener.onConnect(param1BleDevice, param1VH.getBindingAdapterPosition());
      } 
    }
    
    public final void addDevice(BleDevice param1BleDevice) {
      Intrinsics.checkNotNullParameter(param1BleDevice, "bleDevice");
      this.bleDeviceList.add(param1BleDevice);
      notifyDataSetChanged();
    }
    
    public final void clearScanDevice() {
      ArrayList<BleDevice> arrayList = new ArrayList();
      for (BleDevice bleDevice : this.bleDeviceList) {
        if (BleManager.getInstance().isConnected(bleDevice))
          arrayList.add(bleDevice); 
      } 
      this.bleDeviceList.clear();
      this.bleDeviceList.addAll(arrayList);
      notifyDataSetChanged();
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, BleDevice param1BleDevice) {
      String str1;
      String str2;
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemFindDeviceBinding itemFindDeviceBinding = param1VH.getBinding();
      Intrinsics.checkNotNull(param1BleDevice);
      String str3 = param1BleDevice.getName();
      DeviceType.Companion companion = DeviceType.Companion;
      Intrinsics.checkNotNull(str3);
      DeviceType deviceType = DeviceType.Companion.getType$default(companion, str3, null, 2, null);
      switch (WhenMappings.$EnumSwitchMapping$0[deviceType.ordinal()]) {
        default:
          str1 = "";
          str2 = "";
          param1Int = 0;
          break;
        case 14:
          param1Int = R.drawable.ic_2402;
          str1 = FindDeviceActivity.this.getString(R.string.erx_fully_wireless_road_front_derailleur);
          str2 = "FD-ER1202";
          break;
        case 13:
          str1 = FindDeviceActivity.this.getString(R.string.power_meter);
          str2 = "PM-6300";
          param1Int = 0;
          break;
        case 12:
          str1 = FindDeviceActivity.this.getString(R.string.device_name_7402);
          param1Int = R.drawable.ic_7402;
          str2 = "SG-EF1414";
          break;
        case 11:
          str1 = FindDeviceActivity.this.getString(R.string.device_name_7402);
          param1Int = R.drawable.ic_7402;
          str2 = "SG-EF0502";
          break;
        case 10:
          str1 = FindDeviceActivity.this.getString(R.string.device_name_2202);
          param1Int = R.drawable.ic_2501;
          str2 = "RD-ET1202";
          break;
        case 9:
          str1 = FindDeviceActivity.this.getString(R.string.device_name_2201);
          param1Int = R.drawable.ic_2501;
          str2 = "RD-EG1201";
          break;
        case 7:
        case 8:
          str1 = FindDeviceActivity.this.getString(R.string.erx_road_rear_derailleur_gen_s);
          param1Int = R.drawable.ic_2501;
          str2 = "RD-ER1204B-S";
          break;
        case 6:
          str1 = param1BleDevice.getName();
          Intrinsics.checkNotNullExpressionValue(str1, "getName(...)");
          if (StringsKt.contains$default(str1, "250330", false, 2, null)) {
            str1 = FindDeviceActivity.this.getString(R.string.er9_road_rear_derailleur_gen_2a);
            str2 = "RD-ER1103B";
          } else {
            str1 = FindDeviceActivity.this.getString(R.string.erx_road_rear_derailleur_gen_2a);
            str2 = "RD-ER1203B";
          } 
          param1Int = R.drawable.ic_2501;
          break;
        case 5:
          str1 = param1BleDevice.getName();
          Intrinsics.checkNotNullExpressionValue(str1, "getName(...)");
          if (StringsKt.contains$default(str1, "250321", false, 2, null)) {
            str1 = FindDeviceActivity.this.getString(R.string.er9_road_rear_derailleur_gen2);
            str2 = "RD-ER1103A";
          } else {
            str1 = FindDeviceActivity.this.getString(R.string.erx_road_rear_derailleur_gen2);
            str2 = "RD-ER1203A";
          } 
          param1Int = R.drawable.ic_2501;
          break;
        case 4:
          str1 = FindDeviceActivity.this.getString(R.string.erx_full_wireless_road_rear_derailleur_gen_1);
          param1Int = R.drawable.ic_2501;
          str2 = "RD-ER1202";
          break;
        case 3:
          str1 = FindDeviceActivity.this.getString(R.string.device_name_2501);
          param1Int = R.drawable.ic_2501;
          str2 = "RD-ER1201";
          break;
        case 2:
          str1 = FindDeviceActivity.this.getString(R.string.device_name_2601);
          param1Int = R.drawable.ic_2601;
          str2 = "AE-6006";
          break;
        case 1:
          str1 = FindDeviceActivity.this.getString(R.string.device_name_2601);
          param1Int = R.drawable.ic_2601;
          str2 = "AE-6001";
          break;
      } 
      itemFindDeviceBinding.itemDeviceName.setText(str1);
      itemFindDeviceBinding.itemDeviceName2.setText(str2);
      itemFindDeviceBinding.itemDeviceSn.setText(str3);
      if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
        for (BoundDeviceBean boundDeviceBean : FindDeviceActivity.this.bindDeviceList) {
          if (Intrinsics.areEqual(boundDeviceBean.snNumber, param1BleDevice.getName())) {
            itemFindDeviceBinding.ivIsBind.setVisibility(0);
            itemFindDeviceBinding.tvNote.setText(boundDeviceBean.remarkName);
          } 
        }  
      ((RequestBuilder)((RequestBuilder)Glide.with((FragmentActivity)FindDeviceActivity.this).load(Integer.valueOf(param1Int)).skipMemoryCache(true)).diskCacheStrategy(DiskCacheStrategy.NONE)).into(itemFindDeviceBinding.itemDeviceImg);
      ClickUtils.applySingleDebouncing((View)itemFindDeviceBinding.itemDevice, 1000L, new FindDeviceActivity$DeviceAdapter$$ExternalSyntheticLambda0(this, param1BleDevice, param1VH));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    public final void setOnDeviceClickListener(FindDeviceActivity.OnDeviceClickListener param1OnDeviceClickListener) {
      this.mListener = param1OnDeviceClickListener;
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;", "<init>", "(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemFindDeviceBinding binding;
      
      final FindDeviceActivity.DeviceAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemFindDeviceBinding param2ItemFindDeviceBinding) {
        super((View)param2ItemFindDeviceBinding.getRoot());
        this.binding = param2ItemFindDeviceBinding;
      }
      
      public final ItemFindDeviceBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;", "<init>", "(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemFindDeviceBinding binding;
    
    final FindDeviceActivity.DeviceAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemFindDeviceBinding param1ItemFindDeviceBinding) {
      super((View)param1ItemFindDeviceBinding.getRoot());
      this.binding = param1ItemFindDeviceBinding;
    }
    
    public final ItemFindDeviceBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000\036\n\002\030\002\n\002\020\000\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002\bf\030\0002\0020\001J\032\020\002\032\0020\0032\b\020\004\032\004\030\0010\0052\006\020\006\032\0020\007H&J\032\020\b\032\0020\0032\b\020\004\032\004\030\0010\0052\006\020\006\032\0020\007H&¨\006\t"}, d2 = {"Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$OnDeviceClickListener;", "", "onConnect", "", "bleDevice", "Lcom/clj/fastble/data/BleDevice;", "position", "", "onDisConnect", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static interface OnDeviceClickListener {
    void onConnect(BleDevice param1BleDevice, int param1Int);
    
    void onDisConnect(BleDevice param1BleDevice, int param1Int);
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/find_device/FindDeviceActivity$batchMoveEquipment$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FindDeviceActivity$batchMoveEquipment$1 extends RxSubscriber<BaseBean> {
    final FindDeviceActivity this$0;
    
    FindDeviceActivity$batchMoveEquipment$1() {
      super((Context)param1FindDeviceActivity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        FindDeviceActivity findDeviceActivity = FindDeviceActivity.this;
        if (param1BaseBean.code == 202) {
          Context context = (Context)findDeviceActivity;
          String str = param1BaseBean.msg;
          Intrinsics.checkNotNullExpressionValue(str, "msg");
          ExtensionsKt.showToast(context, str);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\0005\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\020\b\n\002\b\002\n\002\020\013\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\030\020\004\032\0020\0032\006\020\005\032\0020\0062\006\020\007\032\0020\bH\026J \020\t\032\0020\0032\006\020\005\032\0020\0062\006\020\n\032\0020\0132\006\020\f\032\0020\rH\026J(\020\016\032\0020\0032\006\020\017\032\0020\0202\006\020\005\032\0020\0062\006\020\n\032\0020\0132\006\020\f\032\0020\rH\026¨\006\021"}, d2 = {"com/ltwoo/estep/module/device/find_device/FindDeviceActivity$connect$1", "Lcom/clj/fastble/callback/BleGattCallback;", "onStartConnect", "", "onConnectFail", "bleDevice", "Lcom/clj/fastble/data/BleDevice;", "exception", "Lcom/clj/fastble/exception/BleException;", "onConnectSuccess", "gatt", "Landroid/bluetooth/BluetoothGatt;", "status", "", "onDisConnected", "isActiveDisConnected", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FindDeviceActivity$connect$1 extends BleGattCallback {
    final String $password;
    
    final FindDeviceActivity this$0;
    
    FindDeviceActivity$connect$1(String param1String) {}
    
    public void onConnectFail(BleDevice param1BleDevice, BleException param1BleException) {
      Intrinsics.checkNotNullParameter(param1BleDevice, "bleDevice");
      Intrinsics.checkNotNullParameter(param1BleException, "exception");
      WaitDialog.dismiss();
      FindDeviceActivity.this.showConnectFailDialog();
    }
    
    public void onConnectSuccess(BleDevice param1BleDevice, BluetoothGatt param1BluetoothGatt, int param1Int) {
      Intrinsics.checkNotNullParameter(param1BleDevice, "bleDevice");
      Intrinsics.checkNotNullParameter(param1BluetoothGatt, "gatt");
      BleTool.INSTANCE.setMBleDevice(param1BleDevice);
      WaitDialog.dismiss();
      FindDeviceActivity.this.gotoDetail(param1BleDevice, this.$password);
    }
    
    public void onDisConnected(boolean param1Boolean, BleDevice param1BleDevice, BluetoothGatt param1BluetoothGatt, int param1Int) {
      Intrinsics.checkNotNullParameter(param1BleDevice, "bleDevice");
      Intrinsics.checkNotNullParameter(param1BluetoothGatt, "gatt");
      BleTool.INSTANCE.setMBleDevice(null);
      WaitDialog.dismiss();
      if (param1Boolean) {
        FindDeviceActivity findDeviceActivity = FindDeviceActivity.this;
        Context context = (Context)findDeviceActivity;
        String str = findDeviceActivity.getString(R.string.device_disconnected);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(context, str);
      } else if (!MyApplication.Companion.getDefault().getIsdfuing()) {
        FindDeviceActivity findDeviceActivity = FindDeviceActivity.this;
        Context context = (Context)findDeviceActivity;
        String str = findDeviceActivity.getString(R.string.device_disconnected_1);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(context, str);
        ExtensionsKt.startActivity((Context)FindDeviceActivity.this, MainActivity.class);
      } 
    }
    
    public void onStartConnect() {
      WaitDialog.show(FindDeviceActivity.this.getString(R.string.loading));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/find_device/FindDeviceActivity$dialogLocationPermissionTip$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FindDeviceActivity$dialogLocationPermissionTip$1 extends OnBindView<CustomDialog> {
    final FindDeviceActivity this$0;
    
    FindDeviceActivity$dialogLocationPermissionTip$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, FindDeviceActivity param1FindDeviceActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      Activity activity = (Activity)param1FindDeviceActivity;
      String str = param1FindDeviceActivity.getString(R.string.opening_location_permission);
      String[] arrayOfString = param1FindDeviceActivity.getPERMISSION().<String>toArray(new String[0]);
      EasyPermissions.requestPermissions(activity, str, 0, Arrays.<String>copyOf(arrayOfString, arrayOfString.length));
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, FindDeviceActivity param1FindDeviceActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1FindDeviceActivity.finish();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      FindDeviceActivity findDeviceActivity = FindDeviceActivity.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(findDeviceActivity.getString(R.string.enable_location_permissions_tips));
      textView.setGravity(17);
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new FindDeviceActivity$dialogLocationPermissionTip$1$$ExternalSyntheticLambda0(param1CustomDialog, findDeviceActivity));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new FindDeviceActivity$dialogLocationPermissionTip$1$$ExternalSyntheticLambda1(param1CustomDialog, findDeviceActivity));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/find_device/FindDeviceActivity$getBicycleList$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/bicycle/BicycleListBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FindDeviceActivity$getBicycleList$1 extends RxSubscriber<BicycleListBean> {
    final FindDeviceActivity this$0;
    
    FindDeviceActivity$getBicycleList$1() {
      super((Context)param1FindDeviceActivity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BicycleListBean param1BicycleListBean) {
      if (param1BicycleListBean != null) {
        FindDeviceActivity findDeviceActivity = FindDeviceActivity.this;
        if (param1BicycleListBean.code == 200) {
          List list = param1BicycleListBean.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          for (BicycleListBean.DataBean dataBean : list) {
            List<BicycleListBean.DataBean> list1 = findDeviceActivity.bikeList;
            Intrinsics.checkNotNull(dataBean);
            list1.add(dataBean);
            findDeviceActivity.bikeStrList.add(dataBean.name);
          } 
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/find_device/FindDeviceActivity$getDeviceId$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/find_device/DeviceIdBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FindDeviceActivity$getDeviceId$1 extends RxSubscriber<DeviceIdBean> {
    final BleDevice $bleDevice;
    
    final FindDeviceActivity this$0;
    
    FindDeviceActivity$getDeviceId$1(BleDevice param1BleDevice) {
      super((Context)param1FindDeviceActivity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DeviceIdBean param1DeviceIdBean) {
      if (param1DeviceIdBean != null) {
        FindDeviceActivity findDeviceActivity = FindDeviceActivity.this;
        BleDevice bleDevice = this.$bleDevice;
        if (param1DeviceIdBean.code == 200) {
          InstructChar.INSTANCE.setCHAR_DEVICE_ID(param1DeviceIdBean.data);
          FindDeviceActivity.connect$default(findDeviceActivity, bleDevice, (String)null, 2, (Object)null);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/find_device/FindDeviceActivity$getEquipmentList$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/DeviceListBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FindDeviceActivity$getEquipmentList$1 extends RxSubscriber<DeviceListBean> {
    final FindDeviceActivity this$0;
    
    FindDeviceActivity$getEquipmentList$1() {
      super((Context)param1FindDeviceActivity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DeviceListBean param1DeviceListBean) {
      if (param1DeviceListBean != null) {
        FindDeviceActivity findDeviceActivity = FindDeviceActivity.this;
        if (param1DeviceListBean.code == 200) {
          List list = param1DeviceListBean.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          for (DeviceListBean.DataBean dataBean : list)
            findDeviceActivity.bindDeviceList.add(new BoundDeviceBean(dataBean.snNumber, dataBean.remarks)); 
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\037\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002*\001\000\b\n\030\0002\0020\001J\032\020\002\032\0020\0032\b\020\004\032\004\030\0010\0052\006\020\006\032\0020\007H\026J\032\020\b\032\0020\0032\b\020\004\032\004\030\0010\0052\006\020\006\032\0020\007H\026¨\006\t"}, d2 = {"com/ltwoo/estep/module/device/find_device/FindDeviceActivity$initListener$3", "Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$OnDeviceClickListener;", "onConnect", "", "bleDevice", "Lcom/clj/fastble/data/BleDevice;", "position", "", "onDisConnect", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FindDeviceActivity$initListener$3 implements OnDeviceClickListener {
    final FindDeviceActivity this$0;
    
    public void onConnect(BleDevice param1BleDevice, int param1Int) {
      if (!BleManager.getInstance().isConnected(param1BleDevice)) {
        BleManager.getInstance().cancelScan();
        Intrinsics.checkNotNull(param1BleDevice);
        FindDeviceActivity findDeviceActivity = FindDeviceActivity.this;
        AppConfig.AppStateEnum appStateEnum = AppConfig.getAppState();
        if (WhenMappings.$EnumSwitchMapping$1[appStateEnum.ordinal()] == 1) {
          findDeviceActivity.isBinding(param1BleDevice);
        } else {
          DeviceType.Companion companion = DeviceType.Companion;
          String str = param1BleDevice.getName();
          Intrinsics.checkNotNullExpressionValue(str, "getName(...)");
          DeviceType deviceType = DeviceType.Companion.getType$default(companion, str, null, 2, null);
          switch (WhenMappings.$EnumSwitchMapping$0[deviceType.ordinal()]) {
            default:
              findDeviceActivity.showPasswordDialog(param1BleDevice);
              return;
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
            case 10:
            case 11:
            case 12:
            case 13:
            case 14:
              findDeviceActivity.showPasswordDialog(param1BleDevice);
              return;
            case 1:
            case 2:
            case 3:
              break;
          } 
          FindDeviceActivity.connect$default(findDeviceActivity, param1BleDevice, (String)null, 2, (Object)null);
        } 
      } 
    }
    
    public void onDisConnect(BleDevice param1BleDevice, int param1Int) {
      if (BleManager.getInstance().isConnected(param1BleDevice))
        BleManager.getInstance().disconnect(param1BleDevice); 
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/find_device/FindDeviceActivity$isBinding$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FindDeviceActivity$isBinding$1 extends RxSubscriber<BaseBean> {
    final BleDevice $bleDevice;
    
    final FindDeviceActivity this$0;
    
    FindDeviceActivity$isBinding$1(BleDevice param1BleDevice) {
      super((Context)param1FindDeviceActivity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        Context context;
        FindDeviceActivity findDeviceActivity = FindDeviceActivity.this;
        BleDevice bleDevice = this.$bleDevice;
        if (param1BaseBean.code == 202) {
          context = (Context)findDeviceActivity;
          String str = param1BaseBean.msg;
          Intrinsics.checkNotNullExpressionValue(str, "msg");
          ExtensionsKt.showToast(context, str);
        } else {
          DeviceType.Companion companion = DeviceType.Companion;
          String str = bleDevice.getName();
          Intrinsics.checkNotNullExpressionValue(str, "getName(...)");
          DeviceType deviceType = DeviceType.Companion.getType$default(companion, str, null, 2, null);
          switch (WhenMappings.$EnumSwitchMapping$0[deviceType.ordinal()]) {
            default:
              context.showPasswordDialog(bleDevice);
              return;
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
            case 10:
            case 11:
            case 12:
            case 13:
              context.showPasswordDialog(bleDevice);
              return;
            case 1:
            case 2:
              break;
          } 
          context.getDeviceId(bleDevice);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/find_device/FindDeviceActivity$showConnectFailDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FindDeviceActivity$showConnectFailDialog$1 extends OnBindView<CustomDialog> {
    final FindDeviceActivity this$0;
    
    FindDeviceActivity$showConnectFailDialog$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      FindDeviceActivity findDeviceActivity = FindDeviceActivity.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(findDeviceActivity.getString(R.string.connect_fail));
      textView.setGravity(17);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new FindDeviceActivity$showConnectFailDialog$1$$ExternalSyntheticLambda0(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/find_device/FindDeviceActivity$showPasswordDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FindDeviceActivity$showPasswordDialog$1 extends OnBindView<CustomDialog> {
    final BleDevice $bleDevice;
    
    final FindDeviceActivity this$0;
    
    FindDeviceActivity$showPasswordDialog$1(BleDevice param1BleDevice, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(Ref.ObjectRef param1ObjectRef, FindDeviceActivity param1FindDeviceActivity, BleDevice param1BleDevice, CustomDialog param1CustomDialog, View param1View) {
      Context context;
      String str;
      if (Intrinsics.areEqual(param1ObjectRef.element, "")) {
        context = (Context)param1FindDeviceActivity;
        str = param1FindDeviceActivity.getString(R.string.input_pwd_dialog_hint);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(context, str);
        return;
      } 
      str.connect(param1BleDevice, (String)((Ref.ObjectRef)context).element);
      if (param1CustomDialog != null)
        param1CustomDialog.dismiss(); 
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      FindDeviceActivity findDeviceActivity = FindDeviceActivity.this;
      BleDevice bleDevice = this.$bleDevice;
      VerificationCodeInputView verificationCodeInputView = (VerificationCodeInputView)param1View.findViewById(R.id.mCodeView);
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_title);
      ((TextView)param1View.findViewById(R.id.tv_pwd_remark)).setVisibility(0);
      textView.setText(findDeviceActivity.getString(R.string.device_password));
      Ref.ObjectRef<String> objectRef = new Ref.ObjectRef();
      objectRef.element = "";
      verificationCodeInputView.setOnInputListener(new FindDeviceActivity$showPasswordDialog$1$onBind$1$1(findDeviceActivity));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new FindDeviceActivity$showPasswordDialog$1$$ExternalSyntheticLambda0(objectRef, findDeviceActivity, bleDevice, param1CustomDialog));
    }
    
    @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/find_device/FindDeviceActivity$showPasswordDialog$1$onBind$1$1", "Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;", "onComplete", "", "code", "", "onInput", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class FindDeviceActivity$showPasswordDialog$1$onBind$1$1 implements VerificationCodeInputView.OnInputListener {
      final Ref.ObjectRef<String> $password;
      
      final FindDeviceActivity this$0;
      
      FindDeviceActivity$showPasswordDialog$1$onBind$1$1(FindDeviceActivity param1FindDeviceActivity) {}
      
      public void onComplete(String param1String) {
        Intrinsics.checkNotNullParameter(param1String, "code");
        this.$password.element = param1String;
        KeyboardUtils.hideSoftInput((Activity)FindDeviceActivity.this);
      }
      
      public void onInput() {}
    }
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/find_device/FindDeviceActivity$showPasswordDialog$1$onBind$1$1", "Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;", "onComplete", "", "code", "", "onInput", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FindDeviceActivity$showPasswordDialog$1$onBind$1$1 implements VerificationCodeInputView.OnInputListener {
    final Ref.ObjectRef<String> $password;
    
    final FindDeviceActivity this$0;
    
    FindDeviceActivity$showPasswordDialog$1$onBind$1$1(FindDeviceActivity param1FindDeviceActivity) {}
    
    public void onComplete(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "code");
      this.$password.element = param1String;
      KeyboardUtils.hideSoftInput((Activity)FindDeviceActivity.this);
    }
    
    public void onInput() {}
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\013\n\002\b\002\n\002\030\002\n\002\b\002\n\002\020 \n\000*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\020\020\006\032\0020\0032\006\020\007\032\0020\bH\026J\026\020\t\032\0020\0032\f\020\n\032\b\022\004\022\0020\b0\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/find_device/FindDeviceActivity$startScan$1", "Lcom/clj/fastble/callback/BleScanCallback;", "onScanStarted", "", "success", "", "onScanning", "bleDevice", "Lcom/clj/fastble/data/BleDevice;", "onScanFinished", "scanResultList", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FindDeviceActivity$startScan$1 extends BleScanCallback {
    final FindDeviceActivity this$0;
    
    public void onScanFinished(List<? extends BleDevice> param1List) {
      Intrinsics.checkNotNullParameter(param1List, "scanResultList");
      FindDeviceActivity.DeviceAdapter deviceAdapter4 = FindDeviceActivity.this.mDeviceAdapter;
      FindDeviceActivity.DeviceAdapter deviceAdapter3 = null;
      FindDeviceActivity.DeviceAdapter deviceAdapter2 = deviceAdapter4;
      if (deviceAdapter4 == null) {
        Intrinsics.throwUninitializedPropertyAccessException("mDeviceAdapter");
        deviceAdapter2 = null;
      } 
      deviceAdapter2.submitList(TypeIntrinsics.asMutableList(param1List));
      FindDeviceActivity.DeviceAdapter deviceAdapter1 = FindDeviceActivity.this.mDeviceAdapter;
      if (deviceAdapter1 == null) {
        Intrinsics.throwUninitializedPropertyAccessException("mDeviceAdapter");
        deviceAdapter1 = deviceAdapter3;
      } 
      deviceAdapter1.setStateViewLayout((Context)FindDeviceActivity.this, R.layout.find_device_empty_view);
      (FindDeviceActivity.access$getBinding(FindDeviceActivity.this)).smartLayout.finishRefresh();
    }
    
    public void onScanStarted(boolean param1Boolean) {
      FindDeviceActivity.DeviceAdapter deviceAdapter2 = FindDeviceActivity.this.mDeviceAdapter;
      FindDeviceActivity.DeviceAdapter deviceAdapter1 = deviceAdapter2;
      if (deviceAdapter2 == null) {
        Intrinsics.throwUninitializedPropertyAccessException("mDeviceAdapter");
        deviceAdapter1 = null;
      } 
      deviceAdapter1.clearScanDevice();
    }
    
    public void onScanning(BleDevice param1BleDevice) {
      Intrinsics.checkNotNullParameter(param1BleDevice, "bleDevice");
      FindDeviceActivity.DeviceAdapter deviceAdapter2 = FindDeviceActivity.this.mDeviceAdapter;
      FindDeviceActivity.DeviceAdapter deviceAdapter1 = deviceAdapter2;
      if (deviceAdapter2 == null) {
        Intrinsics.throwUninitializedPropertyAccessException("mDeviceAdapter");
        deviceAdapter1 = null;
      } 
      deviceAdapter1.addDevice(param1BleDevice);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\find_device\FindDeviceActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */