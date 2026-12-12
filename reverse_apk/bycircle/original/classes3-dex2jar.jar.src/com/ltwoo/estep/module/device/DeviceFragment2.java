package com.ltwoo.estep.module.device;

import android.app.Activity;
import android.bluetooth.BluetoothGatt;
import android.content.Context;
import android.content.Intent;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.activity.OnBackPressedCallback;
import androidx.activity.result.ActivityResult;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContract;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.Fragment;
import androidx.lifecycle.LifecycleOwner;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import com.aigestudio.wheelpicker.WheelPicker;
import com.blankj.utilcode.util.AppUtils;
import com.blankj.utilcode.util.BarUtils;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.blankj.utilcode.util.ToastUtils;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestManager;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.clj.fastble.BleManager;
import com.clj.fastble.callback.BleScanAndConnectCallback;
import com.clj.fastble.data.BleDevice;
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
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.ble.BleDefinedUUIDs;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.DeviceType;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.FragDeviceNewBinding;
import com.ltwoo.estep.databinding.FragMainBinding;
import com.ltwoo.estep.databinding.ItemDeviceNewBinding;
import com.ltwoo.estep.db.GearDataDao;
import com.ltwoo.estep.module.bicycle.BicycleListBean;
import com.ltwoo.estep.module.device.detail_2201.Detail2201Activity;
import com.ltwoo.estep.module.device.detail_2202.Detail2202Activity;
import com.ltwoo.estep.module.device.detail_2202.SoftRollTwoVersionBean;
import com.ltwoo.estep.module.device.detail_2402.Detail2402Activity;
import com.ltwoo.estep.module.device.detail_2501.Detail2501Activity;
import com.ltwoo.estep.module.device.detail_2502.Detail2502Activity;
import com.ltwoo.estep.module.device.detail_2504.Detail2504Activity;
import com.ltwoo.estep.module.device.detail_2601.Detail2601Activity;
import com.ltwoo.estep.module.device.detail_2601.event.DisConnectBleTimeEvent;
import com.ltwoo.estep.module.device.detail_2601.manage.DeviceCheckUpdateBean;
import com.ltwoo.estep.module.device.detail_2606.Detail2606Activity;
import com.ltwoo.estep.module.device.detail_7402.Detail7402Activity;
import com.ltwoo.estep.module.dfu.RDUpdateInfoActivity;
import com.ltwoo.estep.module.main.GearDataListBean;
import com.ltwoo.estep.module.main.MainActivity;
import com.ltwoo.estep.module.main.MainFragment;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.view.DeviceBottomBarPopup;
import com.lxj.xpopup.XPopup;
import com.lxj.xpopup.core.BasePopupView;
import com.lxj.xpopup.enums.PopupAnimation;
import com.lxj.xpopup.interfaces.XPopupCallback;
import com.scwang.smart.refresh.layout.SmartRefreshLayout;
import com.scwang.smart.refresh.layout.api.RefreshLayout;
import com.tencent.mmkv.MMKV;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.functions.Consumer;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.UUID;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\000\001\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\016\n\000\n\002\020\b\n\000\n\002\030\002\n\002\b\005\n\002\020\013\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\002\n\002\020\002\n\000\n\002\020\t\n\002\b\005\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\b\n\002\030\002\n\000\n\002\030\002\n\002\b\030\030\0002\b\022\004\022\0020\0020\001:\001PB\007¢\006\004\b\003\020\004J\b\020\036\032\0020\037H\002J\020\020,\032\0020\0372\006\020-\032\0020.H\007J\b\020/\032\0020\037H\002J\b\0200\032\0020\037H\026J\b\0201\032\0020\037H\026J\b\0202\032\0020\037H\002J\b\0203\032\0020\037H\026J\b\0204\032\0020\037H\026J\032\0205\032\0020\0022\006\0206\032\002072\b\0208\032\004\030\00109H\024J\b\020;\032\0020\037H\026J\016\020<\032\0020\0372\006\020=\032\0020\nJ\026\020>\032\0020\0372\006\020?\032\0020\n2\006\020@\032\0020\nJ\016\020A\032\0020\0372\006\020B\032\0020\006J\006\020C\032\0020\037J\030\020D\032\0020\0372\006\020B\032\0020\0062\006\020E\032\0020\024H\002J\030\020F\032\0020\0372\006\020G\032\0020\n2\006\020H\032\0020\nH\002J\030\020I\032\0020\0372\006\020G\032\0020\n2\006\020J\032\0020\nH\002J\b\020K\032\0020\037H\002J\006\020L\032\0020\037J\026\020M\032\0020\0372\006\020N\032\0020\f2\006\020O\032\0020\nR\016\020\005\032\0020\006X.¢\006\002\n\000R\016\020\007\032\0020\bX.¢\006\002\n\000R\016\020\t\032\0020\nX\016¢\006\002\n\000R\016\020\013\032\0020\fX\016¢\006\002\n\000R\036\020\r\032\0060\016R\0020\000X.¢\006\016\n\000\032\004\b\017\020\020\"\004\b\021\020\022R\016\020\023\032\0020\024X\016¢\006\002\n\000R\020\020\025\032\004\030\0010\026X\016¢\006\002\n\000R\034\020\027\032\020\022\f\022\n \031*\004\030\0010\n0\n0\030X\004¢\006\002\n\000R\034\020\032\032\020\022\f\022\n \031*\004\030\0010\n0\n0\030X\004¢\006\002\n\000R\034\020\033\032\020\022\f\022\n \031*\004\030\0010\0340\0340\030X\004¢\006\002\n\000R\034\020\035\032\020\022\f\022\n \031*\004\030\0010\n0\n0\030X\004¢\006\002\n\000R\032\020 \032\0020!X\016¢\006\016\n\000\032\004\b\"\020#\"\004\b$\020%R\036\020&\032\022\022\004\022\0020\n0'j\b\022\004\022\0020\n`(X\016¢\006\002\n\000R\024\020)\032\b\022\004\022\0020+0*X\016¢\006\002\n\000R\016\020:\032\0020!X\016¢\006\002\n\000¨\006Q"}, d2 = {"Lcom/ltwoo/estep/module/device/DeviceFragment2;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/FragDeviceNewBinding;", "<init>", "()V", "deviceBean", "Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;", "deviceUpdateBean", "Lcom/ltwoo/estep/module/device/DeviceUpdateBean;", "defaultGear", "", "bikeGear", "", "equipmentAdapter", "Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;", "getEquipmentAdapter", "()Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;", "setEquipmentAdapter", "(Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;)V", "isChoiceMode", "", "bottomBarPopupView", "Lcom/ltwoo/estep/view/DeviceBottomBarPopup;", "requestBluetoothConnect", "Landroidx/activity/result/ActivityResultLauncher;", "kotlin.jvm.PlatformType", "requestBluetoothScan", "enableBluetooth", "Landroid/content/Intent;", "requestLocation", "searchDefaultGearDataAndConnectBle", "", "disConnectBleTime", "", "getDisConnectBleTime", "()J", "setDisConnectBleTime", "(J)V", "bikeStrList", "Ljava/util/ArrayList;", "Lkotlin/collections/ArrayList;", "bikeList", "", "Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;", "disConnectBleTimeEvent", "event", "Lcom/ltwoo/estep/module/device/detail_2601/event/DisConnectBleTimeEvent;", "getEquipmentList", "initView", "onStart", "clearAdapter", "onDestroy", "lazyLoad", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "exitTime", "initListener", "relieveEquipment", "snList", "customEquipmentName", "name", "id", "connectDevice", "item", "showConnectFailDialog", "showDeviceUpdateDialog", "isForceUpdate", "getSoftRollVersion", "snNumber", "srVersion", "getSoftRollTwoVersion", "oldVersion", "hasBlePermission", "getBicycleList", "batchMoveEquipment", "bicycleId", "snNumberContent", "DeviceAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class DeviceFragment2 extends BaseBindingFragment<FragDeviceNewBinding> {
  private int bikeGear;
  
  private List<BicycleListBean.DataBean> bikeList;
  
  private ArrayList<String> bikeStrList;
  
  private DeviceBottomBarPopup bottomBarPopupView;
  
  private String defaultGear = "";
  
  private DeviceListBean.DataBean deviceBean;
  
  private DeviceUpdateBean deviceUpdateBean;
  
  private long disConnectBleTime;
  
  private final ActivityResultLauncher<Intent> enableBluetooth;
  
  public DeviceAdapter equipmentAdapter;
  
  private long exitTime;
  
  private boolean isChoiceMode;
  
  private final ActivityResultLauncher<String> requestBluetoothConnect;
  
  private final ActivityResultLauncher<String> requestBluetoothScan;
  
  private final ActivityResultLauncher<String> requestLocation;
  
  public DeviceFragment2() {
    ActivityResultLauncher<String> activityResultLauncher = registerForActivityResult((ActivityResultContract)new ActivityResultContracts.RequestPermission(), new DeviceFragment2$$ExternalSyntheticLambda0(this));
    Intrinsics.checkNotNullExpressionValue(activityResultLauncher, "registerForActivityResult(...)");
    this.requestBluetoothConnect = activityResultLauncher;
    activityResultLauncher = registerForActivityResult((ActivityResultContract)new ActivityResultContracts.RequestPermission(), new DeviceFragment2$$ExternalSyntheticLambda1(this));
    Intrinsics.checkNotNullExpressionValue(activityResultLauncher, "registerForActivityResult(...)");
    this.requestBluetoothScan = activityResultLauncher;
    activityResultLauncher = registerForActivityResult((ActivityResultContract)new ActivityResultContracts.StartActivityForResult(), new DeviceFragment2$$ExternalSyntheticLambda2(this));
    Intrinsics.checkNotNullExpressionValue(activityResultLauncher, "registerForActivityResult(...)");
    this.enableBluetooth = (ActivityResultLauncher)activityResultLauncher;
    activityResultLauncher = registerForActivityResult((ActivityResultContract)new ActivityResultContracts.RequestPermission(), new DeviceFragment2$$ExternalSyntheticLambda3(this));
    Intrinsics.checkNotNullExpressionValue(activityResultLauncher, "registerForActivityResult(...)");
    this.requestLocation = activityResultLauncher;
    this.bikeStrList = new ArrayList<>();
    this.bikeList = new ArrayList<>();
  }
  
  private final void clearAdapter() {
    getEquipmentAdapter().submitList(new ArrayList());
  }
  
  private static final void enableBluetooth$lambda$2(DeviceFragment2 paramDeviceFragment2, ActivityResult paramActivityResult) {
    if (paramActivityResult.getResultCode() == -1) {
      if (ExtensionsKt.isAndroid12()) {
        Context context = paramDeviceFragment2.requireContext();
        Intrinsics.checkNotNullExpressionValue(context, "requireContext(...)");
        if (!ExtensionsKt.hasPermission(context, "android.permission.BLUETOOTH_SCAN")) {
          paramDeviceFragment2.requestBluetoothScan.launch("android.permission.BLUETOOTH_SCAN");
        } else {
          paramDeviceFragment2.searchDefaultGearDataAndConnectBle();
        } 
      } else {
        Context context = paramDeviceFragment2.requireContext();
        Intrinsics.checkNotNullExpressionValue(context, "requireContext(...)");
        if (!ExtensionsKt.hasPermission(context, "android.permission.ACCESS_FINE_LOCATION")) {
          paramDeviceFragment2.requestLocation.launch("android.permission.ACCESS_FINE_LOCATION");
        } else {
          paramDeviceFragment2.searchDefaultGearDataAndConnectBle();
        } 
      } 
    } else {
      Fragment fragment = (Fragment)paramDeviceFragment2;
      String str = paramDeviceFragment2.getString(R.string.enable_bluetooth_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(fragment, str);
    } 
  }
  
  private final void getEquipmentList() {
    RetrofitManager.INSTANCE.getService().getEquipmentList(new HashMap<>()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceFragment2$getEquipmentList$1(requireContext()));
  }
  
  private final void getSoftRollTwoVersion(String paramString1, String paramString2) {
    RetrofitManager.INSTANCE.getService().getSoftRollTwoVersion(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", paramString1) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceFragment2$getSoftRollTwoVersion$1(paramString2, requireContext()));
  }
  
  private final void getSoftRollVersion(String paramString1, String paramString2) {
    RetrofitManager.INSTANCE.getService().getSoftRollVersion(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", paramString1), TuplesKt.to("srVersion", paramString2) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceFragment2$getSoftRollVersion$1(paramString2, requireContext()));
  }
  
  private final void hasBlePermission() {
    Context context = requireContext();
    Intrinsics.checkNotNullExpressionValue(context, "requireContext(...)");
    if (ExtensionsKt.isLocServiceEnable(context)) {
      if (ExtensionsKt.isAndroid12()) {
        context = requireContext();
        Intrinsics.checkNotNullExpressionValue(context, "requireContext(...)");
        if (ExtensionsKt.hasPermission(context, "android.permission.BLUETOOTH_CONNECT")) {
          this.enableBluetooth.launch(new Intent("android.bluetooth.adapter.action.REQUEST_ENABLE"));
        } else {
          this.requestBluetoothConnect.launch("android.permission.BLUETOOTH_CONNECT");
        } 
      } else {
        this.enableBluetooth.launch(new Intent("android.bluetooth.adapter.action.REQUEST_ENABLE"));
      } 
    } else {
      Fragment fragment = (Fragment)this;
      String str = getString(R.string.open_the_location_service);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(fragment, str);
    } 
  }
  
  private static final void initListener$lambda$5(DeviceFragment2 paramDeviceFragment2, View paramView) {
    DeviceBottomBarPopup deviceBottomBarPopup = paramDeviceFragment2.bottomBarPopupView;
    Intrinsics.checkNotNull(deviceBottomBarPopup);
    deviceBottomBarPopup.dismiss();
  }
  
  private static final void initListener$lambda$6(DeviceFragment2 paramDeviceFragment2, RefreshLayout paramRefreshLayout) {
    Intrinsics.checkNotNullParameter(paramRefreshLayout, "it");
    paramDeviceFragment2.getEquipmentList();
  }
  
  private static final void onStart$lambda$4(DeviceFragment2 paramDeviceFragment2) {
    Log.e(paramDeviceFragment2.getClass().getName(), "onStart");
    if (paramDeviceFragment2.isAdded()) {
      BleTool.INSTANCE.setMBleDevice(null);
      AppConfig.AppStateEnum appStateEnum = AppConfig.getAppState();
      int i = WhenMappings.$EnumSwitchMapping$0[appStateEnum.ordinal()];
      if (i != 1) {
        if (i != 2) {
          if (i != 3) {
            if (i == 4) {
              paramDeviceFragment2.clearAdapter();
            } else {
              throw new NoWhenBranchMatchedException();
            } 
          } else {
            paramDeviceFragment2.clearAdapter();
          } 
        } else {
          paramDeviceFragment2.clearAdapter();
        } 
      } else {
        paramDeviceFragment2.getEquipmentList();
      } 
    } 
  }
  
  private static final void requestBluetoothConnect$lambda$0(DeviceFragment2 paramDeviceFragment2, Boolean paramBoolean) {
    if (paramBoolean.booleanValue()) {
      paramDeviceFragment2.enableBluetooth.launch(new Intent("android.bluetooth.adapter.action.REQUEST_ENABLE"));
    } else {
      Fragment fragment = (Fragment)paramDeviceFragment2;
      String str = paramDeviceFragment2.getString(R.string.android_12_ble_permission_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(fragment, str);
    } 
  }
  
  private static final void requestBluetoothScan$lambda$1(DeviceFragment2 paramDeviceFragment2, Boolean paramBoolean) {
    if (paramBoolean.booleanValue()) {
      Context context = paramDeviceFragment2.requireContext();
      Intrinsics.checkNotNullExpressionValue(context, "requireContext(...)");
      if (!ExtensionsKt.hasPermission(context, "android.permission.ACCESS_FINE_LOCATION")) {
        paramDeviceFragment2.requestLocation.launch("android.permission.ACCESS_FINE_LOCATION");
      } else {
        paramDeviceFragment2.searchDefaultGearDataAndConnectBle();
      } 
    } else {
      Fragment fragment = (Fragment)paramDeviceFragment2;
      String str = paramDeviceFragment2.getString(R.string.android_12_ble_permission_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(fragment, str);
    } 
  }
  
  private static final void requestLocation$lambda$3(DeviceFragment2 paramDeviceFragment2, Boolean paramBoolean) {
    if (paramBoolean.booleanValue()) {
      paramDeviceFragment2.searchDefaultGearDataAndConnectBle();
    } else {
      Fragment fragment = (Fragment)paramDeviceFragment2;
      String str = paramDeviceFragment2.getString(R.string.opening_location_permission);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(fragment, str);
    } 
  }
  
  private final void searchDefaultGearDataAndConnectBle() {
    GearDataDao gearDataDao = getMAppDatabase().gearDataDao();
    Intrinsics.checkNotNull(gearDataDao);
    DeviceListBean.DataBean dataBean2 = this.deviceBean;
    DeviceListBean.DataBean dataBean1 = dataBean2;
    if (dataBean2 == null) {
      Intrinsics.throwUninitializedPropertyAccessException("deviceBean");
      dataBean1 = null;
    } 
    gearDataDao.searchGearFromId(dataBean1.dmId).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new DeviceFragment2$searchDefaultGearDataAndConnectBle$1());
  }
  
  private final void showDeviceUpdateDialog(DeviceListBean.DataBean paramDataBean, boolean paramBoolean) {
    CustomDialog.build().setMaskColor(requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new DeviceFragment2$showDeviceUpdateDialog$1(this, paramDataBean, R.layout.dialog_device_update_msg)).show();
  }
  
  public final void batchMoveEquipment(int paramInt, String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "snNumberContent");
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    HashMap<Object, Object> hashMap2 = hashMap1;
    hashMap2.put("bicycleTagId", String.valueOf(paramInt));
    hashMap2.put("snNumberContent", paramString);
    RetrofitManager.INSTANCE.getService().batchMoveEquipment(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceFragment2$batchMoveEquipment$1(requireContext()));
  }
  
  public final void connectDevice(DeviceListBean.DataBean paramDataBean) {
    Intrinsics.checkNotNullParameter(paramDataBean, "item");
    BleScanRuleConfig bleScanRuleConfig = (new BleScanRuleConfig.Builder()).setServiceUuids(new UUID[] { BleDefinedUUIDs.Service.NORDIC_UART }).setDeviceName(false, new String[] { paramDataBean.snNumber }).setScanTimeOut(10000L).build();
    BleManager.getInstance().initScanRule(bleScanRuleConfig);
    BleManager.getInstance().scanAndConnect(new DeviceFragment2$connectDevice$1(paramDataBean));
  }
  
  public final void customEquipmentName(String paramString1, String paramString2) {
    Intrinsics.checkNotNullParameter(paramString1, "name");
    Intrinsics.checkNotNullParameter(paramString2, "id");
    HashMap<Object, Object> hashMap2 = new HashMap<>();
    HashMap<Object, Object> hashMap1 = hashMap2;
    hashMap1.put("remarks", paramString1);
    hashMap1.put("id", paramString2);
    RetrofitManager.INSTANCE.getService().customEquipmentName(hashMap2).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceFragment2$customEquipmentName$1(requireContext()));
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void disConnectBleTimeEvent(DisConnectBleTimeEvent paramDisConnectBleTimeEvent) {
    Intrinsics.checkNotNullParameter(paramDisConnectBleTimeEvent, "event");
    this.disConnectBleTime = paramDisConnectBleTimeEvent.time;
  }
  
  public final void getBicycleList() {
    RetrofitManager.INSTANCE.getService().listBicycleTag(new HashMap<>()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceFragment2$getBicycleList$1(requireContext()));
  }
  
  public final long getDisConnectBleTime() {
    return this.disConnectBleTime;
  }
  
  public final DeviceAdapter getEquipmentAdapter() {
    DeviceAdapter deviceAdapter = this.equipmentAdapter;
    if (deviceAdapter != null)
      return deviceAdapter; 
    Intrinsics.throwUninitializedPropertyAccessException("equipmentAdapter");
    return null;
  }
  
  public void initListener() {
    Fragment fragment = getParentFragment();
    Intrinsics.checkNotNull(fragment, "null cannot be cast to non-null type com.ltwoo.estep.module.main.MainFragment");
    ((FragMainBinding)((MainFragment)fragment).getBinding()).ivClose.setOnClickListener(new DeviceFragment2$$ExternalSyntheticLambda5(this));
    ((FragDeviceNewBinding)getBinding()).refreshLayout.setOnRefreshListener(new DeviceFragment2$$ExternalSyntheticLambda6(this));
  }
  
  public void initView() {
    requireActivity().getOnBackPressedDispatcher().addCallback((LifecycleOwner)this, new DeviceFragment2$initView$1());
    EventBus.getDefault().register(this);
    ((FragDeviceNewBinding)getBinding()).rvDevice.setLayoutManager((RecyclerView.LayoutManager)new GridLayoutManager(requireContext(), 2));
    setEquipmentAdapter(new DeviceAdapter(new ArrayList<>()));
    ((FragDeviceNewBinding)getBinding()).rvDevice.setAdapter((RecyclerView.Adapter)getEquipmentAdapter());
    SmartRefreshLayout smartRefreshLayout = ((FragDeviceNewBinding)getBinding()).refreshLayout;
    Boolean bool = Boolean.valueOf(false);
    smartRefreshLayout.setEnableLoadMore(false);
    if (Intrinsics.areEqual(MMKV.defaultMMKV().getString("token", ""), ""))
      ((FragDeviceNewBinding)getBinding()).refreshLayout.setEnableRefresh(false); 
    Context context = requireContext();
    Intrinsics.checkNotNullExpressionValue(context, "requireContext(...)");
    this.bottomBarPopupView = new DeviceBottomBarPopup(context, new DeviceFragment2$initView$2());
    (new XPopup.Builder(requireContext())).popupAnimation(PopupAnimation.TranslateFromBottom).enableDrag(false).hasShadowBg(bool).isClickThrough(true).isTouchThrough(true).dismissOnTouchOutside(bool).isViewMode(true).setPopupCallback(new DeviceFragment2$initView$3()).asCustom((BasePopupView)this.bottomBarPopupView);
  }
  
  public void lazyLoad() {}
  
  protected FragDeviceNewBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    FragDeviceNewBinding fragDeviceNewBinding = FragDeviceNewBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(fragDeviceNewBinding, "inflate(...)");
    return fragDeviceNewBinding;
  }
  
  public void onDestroy() {
    super.onDestroy();
    EventBus.getDefault().unregister(this);
  }
  
  public void onStart() {
    super.onStart();
    ThreadUtils.runOnUiThreadDelayed(new DeviceFragment2$$ExternalSyntheticLambda4(this), 500L);
  }
  
  public final void relieveEquipment(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "snList");
    HashMap<Object, Object> hashMap = new HashMap<>();
    hashMap.put("snNumbers", paramString);
    RetrofitManager.INSTANCE.getService().batchRelieveEquipment(hashMap).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceFragment2$relieveEquipment$1(requireContext()));
  }
  
  public final void setDisConnectBleTime(long paramLong) {
    this.disConnectBleTime = paramLong;
  }
  
  public final void setEquipmentAdapter(DeviceAdapter paramDeviceAdapter) {
    Intrinsics.checkNotNullParameter(paramDeviceAdapter, "<set-?>");
    this.equipmentAdapter = paramDeviceAdapter;
  }
  
  public final void showConnectFailDialog() {
    CustomDialog.build().setMaskColor(requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new DeviceFragment2$showConnectFailDialog$1(R.layout.dialog_tip_2)).show();
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\004\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\026B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J\b\020\017\032\0020\nH\002J(\020\020\032\n0\003R\0060\000R\0020\0042\006\020\021\032\0020\0222\006\020\023\032\0020\0242\006\020\025\032\0020\rH\024¨\006\027"}, d2 = {"Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;", "Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter$VH;", "Lcom/ltwoo/estep/module/device/DeviceFragment2;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/device/DeviceFragment2;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "countSelectNum", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class DeviceAdapter extends BaseQuickAdapter<DeviceListBean.DataBean, DeviceAdapter.VH> {
    final DeviceFragment2 this$0;
    
    public DeviceAdapter(List<DeviceListBean.DataBean> param1List) {
      super(param1List);
    }
    
    private final void countSelectNum() {
      Iterator iterator = getItems().iterator();
      byte b = 0;
      while (iterator.hasNext()) {
        if (((DeviceListBean.DataBean)iterator.next()).isCheck.booleanValue())
          b++; 
      } 
      Fragment fragment = DeviceFragment2.this.getParentFragment();
      Intrinsics.checkNotNull(fragment, "null cannot be cast to non-null type com.ltwoo.estep.module.main.MainFragment");
      ((FragMainBinding)((MainFragment)fragment).getBinding()).tvSelectNum.setText(DeviceFragment2.this.getString(R.string.select_count, new Object[] { Integer.valueOf(b) }));
      DeviceBottomBarPopup deviceBottomBarPopup = DeviceFragment2.this.bottomBarPopupView;
      if (deviceBottomBarPopup != null)
        deviceBottomBarPopup.setSelectedNum(b); 
    }
    
    private static final void onBindViewHolder$lambda$0(DeviceFragment2 param1DeviceFragment2, DeviceListBean.DataBean param1DataBean, DeviceAdapter param1DeviceAdapter, int param1Int, View param1View) {
      if (param1DeviceFragment2.isChoiceMode) {
        param1DataBean.isCheck = Boolean.valueOf(param1DataBean.isCheck.booleanValue() ^ true);
        param1DeviceAdapter.notifyItemChanged(param1Int);
        param1DeviceAdapter.countSelectNum();
      } else if (AppConfig.INSTANCE.getSysTime() - param1DeviceFragment2.getDisConnectBleTime() >= 2500L) {
        param1DeviceFragment2.deviceBean = param1DataBean;
        param1Int = param1DataBean.updateType;
        if (param1Int != 0) {
          if (param1Int != 1) {
            if (param1Int == 2) {
              param1DataBean.needUpdate = Boolean.valueOf(true);
              param1DeviceFragment2.showDeviceUpdateDialog(param1DataBean, true);
            } 
          } else {
            param1DeviceFragment2.showDeviceUpdateDialog(param1DataBean, false);
          } 
        } else {
          param1DeviceFragment2.hasBlePermission();
        } 
      } 
    }
    
    private static final boolean onBindViewHolder$lambda$1(DeviceFragment2 param1DeviceFragment2, DeviceListBean.DataBean param1DataBean, ItemDeviceNewBinding param1ItemDeviceNewBinding, DeviceAdapter param1DeviceAdapter, View param1View) {
      if (param1DeviceFragment2.isChoiceMode)
        return true; 
      param1DeviceFragment2.isChoiceMode = true;
      param1DataBean.isCheck = Boolean.valueOf(true);
      param1ItemDeviceNewBinding.ivCheck.setVisibility(0);
      param1ItemDeviceNewBinding.ivCheck.setImageResource(R.drawable.ic_uncheck);
      param1ItemDeviceNewBinding.ivNew.setVisibility(4);
      param1ItemDeviceNewBinding.tvVersion.setVisibility(4);
      DeviceBottomBarPopup deviceBottomBarPopup = param1DeviceFragment2.bottomBarPopupView;
      if (deviceBottomBarPopup != null)
        deviceBottomBarPopup.show(); 
      param1DeviceAdapter.notifyDataSetChanged();
      param1DeviceAdapter.countSelectNum();
      return true;
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, DeviceListBean.DataBean param1DataBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemDeviceNewBinding itemDeviceNewBinding = param1VH.getBinding();
      Intrinsics.checkNotNull(param1DataBean);
      if (param1DataBean.remarks != null && !Intrinsics.areEqual(param1DataBean.remarks, "")) {
        itemDeviceNewBinding.itemDeviceName.setText(param1DataBean.remarks);
      } else {
        itemDeviceNewBinding.itemDeviceName.setText(param1DataBean.name);
      } 
      itemDeviceNewBinding.itemDeviceName.setSelected(true);
      itemDeviceNewBinding.itemDeviceSn.setText(param1DataBean.snNumber);
      itemDeviceNewBinding.tvVersion.setText(param1DataBean.version);
      if (param1DataBean.updateType == 0) {
        itemDeviceNewBinding.ivNew.setVisibility(8);
      } else {
        itemDeviceNewBinding.ivNew.setVisibility(0);
      } 
      RequestManager requestManager = Glide.with(DeviceFragment2.this.requireContext());
      String str2 = AppConfig.getBASE_FILE_URL();
      String str1 = param1DataBean.img;
      requestManager.load(str2 + str1).into(itemDeviceNewBinding.itemDeviceImg);
      ClickUtils.applySingleDebouncing((View)itemDeviceNewBinding.itemDevice, 500L, new DeviceFragment2$DeviceAdapter$$ExternalSyntheticLambda0(DeviceFragment2.this, param1DataBean, this, param1Int));
      itemDeviceNewBinding.itemDevice.setOnLongClickListener(new DeviceFragment2$DeviceAdapter$$ExternalSyntheticLambda1(DeviceFragment2.this, param1DataBean, itemDeviceNewBinding, this));
      boolean bool = DeviceFragment2.this.isChoiceMode;
      param1Int = 4;
      if (bool) {
        itemDeviceNewBinding.ivCheck.setVisibility(0);
        itemDeviceNewBinding.ivNew.setVisibility(4);
        itemDeviceNewBinding.tvVersion.setVisibility(4);
        if (param1DataBean.isCheck.booleanValue()) {
          itemDeviceNewBinding.ivCheck.setImageResource(R.drawable.ic_check);
        } else {
          itemDeviceNewBinding.ivCheck.setImageResource(R.drawable.ic_uncheck);
        } 
      } else {
        itemDeviceNewBinding.ivCheck.setVisibility(4);
        ImageView imageView = itemDeviceNewBinding.ivNew;
        if (param1DataBean.updateType != 0)
          param1Int = 0; 
        imageView.setVisibility(param1Int);
        itemDeviceNewBinding.tvVersion.setVisibility(0);
      } 
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;", "<init>", "(Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemDeviceNewBinding binding;
      
      final DeviceFragment2.DeviceAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemDeviceNewBinding param2ItemDeviceNewBinding) {
        super((View)param2ItemDeviceNewBinding.getRoot());
        this.binding = param2ItemDeviceNewBinding;
      }
      
      public final ItemDeviceNewBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;", "<init>", "(Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemDeviceNewBinding binding;
    
    final DeviceFragment2.DeviceAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemDeviceNewBinding param1ItemDeviceNewBinding) {
      super((View)param1ItemDeviceNewBinding.getRoot());
      this.binding = param1ItemDeviceNewBinding;
    }
    
    public final ItemDeviceNewBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$batchMoveEquipment$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment2$batchMoveEquipment$1 extends RxSubscriber<BaseBean> {
    final DeviceFragment2 this$0;
    
    DeviceFragment2$batchMoveEquipment$1(Context param1Context) {
      super(param1Context, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
        DeviceBottomBarPopup deviceBottomBarPopup = deviceFragment2.bottomBarPopupView;
        if (deviceBottomBarPopup != null)
          deviceBottomBarPopup.dismiss(); 
        Fragment fragment = (Fragment)deviceFragment2;
        String str = param1BaseBean.msg;
        Intrinsics.checkNotNullExpressionValue(str, "msg");
        ExtensionsKt.showToast(fragment, str);
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\0007\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\020\b\n\002\b\002\n\002\020\013\n\002\b\007*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\034\020\004\032\0020\0032\b\020\005\032\004\030\0010\0062\b\020\007\032\004\030\0010\bH\026J\"\020\t\032\0020\0032\006\020\005\032\0020\0062\b\020\n\032\004\030\0010\0132\006\020\f\032\0020\rH\026J,\020\016\032\0020\0032\006\020\017\032\0020\0202\b\020\021\032\004\030\0010\0062\b\020\n\032\004\030\0010\0132\006\020\f\032\0020\rH\026J\020\020\022\032\0020\0032\006\020\023\032\0020\020H\026J\022\020\024\032\0020\0032\b\020\005\032\004\030\0010\006H\026J\022\020\025\032\0020\0032\b\020\026\032\004\030\0010\006H\026¨\006\027"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1", "Lcom/clj/fastble/callback/BleScanAndConnectCallback;", "onStartConnect", "", "onConnectFail", "bleDevice", "Lcom/clj/fastble/data/BleDevice;", "exception", "Lcom/clj/fastble/exception/BleException;", "onConnectSuccess", "gatt", "Landroid/bluetooth/BluetoothGatt;", "status", "", "onDisConnected", "isActiveDisConnected", "", "device", "onScanStarted", "success", "onScanning", "onScanFinished", "scanResult", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment2$connectDevice$1 extends BleScanAndConnectCallback {
    final DeviceListBean.DataBean $item;
    
    final DeviceFragment2 this$0;
    
    DeviceFragment2$connectDevice$1(DeviceListBean.DataBean param1DataBean) {}
    
    public void onConnectFail(BleDevice param1BleDevice, BleException param1BleException) {
      WaitDialog.dismiss();
      DeviceFragment2.this.showConnectFailDialog();
    }
    
    public void onConnectSuccess(BleDevice param1BleDevice, BluetoothGatt param1BluetoothGatt, int param1Int) {
      BluetoothGatt bluetoothGatt;
      Intrinsics.checkNotNullParameter(param1BleDevice, "bleDevice");
      WaitDialog.dismiss();
      InstructChar.INSTANCE.setCHAR_DEVICE_ID(this.$item.deviceId);
      BleTool.INSTANCE.setMBleDevice(param1BleDevice);
      BleTool.INSTANCE.setBind(true);
      DeviceType.Companion companion = DeviceType.Companion;
      String str = this.$item.snNumber;
      Intrinsics.checkNotNullExpressionValue(str, "snNumber");
      param1BluetoothGatt = null;
      DeviceType deviceType = DeviceType.Companion.getType$default(companion, str, null, 2, null);
      BleTool.INSTANCE.setDeviceType(deviceType);
      if (this.$item.needUpdate.booleanValue()) {
        DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
        Intent intent2 = new Intent(DeviceFragment2.this.requireContext(), RDUpdateInfoActivity.class);
        DeviceUpdateBean deviceUpdateBean2 = DeviceFragment2.this.deviceUpdateBean;
        DeviceUpdateBean deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        intent2 = intent2.putExtra("updateType", deviceUpdateBean1.getUpdateType());
        deviceUpdateBean2 = DeviceFragment2.this.deviceUpdateBean;
        deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        intent2 = intent2.putExtra("updateContent", deviceUpdateBean1.getUpdateContent());
        deviceUpdateBean2 = DeviceFragment2.this.deviceUpdateBean;
        deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        intent2 = intent2.putExtra("downUrl", deviceUpdateBean1.getDownUrl());
        deviceUpdateBean2 = DeviceFragment2.this.deviceUpdateBean;
        deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        intent2 = intent2.putExtra("oldVersion", deviceUpdateBean1.getOldVersion());
        deviceUpdateBean2 = DeviceFragment2.this.deviceUpdateBean;
        deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        intent2 = intent2.putExtra("newVersion", deviceUpdateBean1.getNewVersion());
        deviceUpdateBean2 = DeviceFragment2.this.deviceUpdateBean;
        deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        Intent intent1 = intent2.putExtra("childVersion", deviceUpdateBean1.getChildVersion());
        deviceUpdateBean1 = DeviceFragment2.this.deviceUpdateBean;
        if (deviceUpdateBean1 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          bluetoothGatt = param1BluetoothGatt;
        } 
        deviceFragment2.startActivity(intent1.putExtra("upgradeCategory", bluetoothGatt.getUpgradeCategory()).putExtra("isFromHome", true));
      } 
      switch (WhenMappings.$EnumSwitchMapping$0[bluetoothGatt.ordinal()]) {
        default:
          return;
        case 12:
          DeviceFragment2.this.startActivity((new Intent(DeviceFragment2.this.requireContext(), Detail2402Activity.class)).putExtra("needBinding", false).putExtra("model", this.$item.model).putExtra("password", this.$item.password).putExtra("title", this.$item.snNumber));
        case 11:
          DeviceFragment2.this.startActivity((new Intent(DeviceFragment2.this.requireContext(), Detail7402Activity.class)).putExtra("needBinding", false).putExtra("model", this.$item.model).putExtra("password", this.$item.password).putExtra("title", this.$item.snNumber));
        case 10:
          DeviceFragment2.this.startActivity((new Intent(DeviceFragment2.this.requireContext(), Detail2202Activity.class)).putExtra("needBinding", false).putExtra("model", this.$item.model).putExtra("password", this.$item.password).putExtra("title", this.$item.snNumber));
        case 9:
          DeviceFragment2.this.startActivity((new Intent(DeviceFragment2.this.requireContext(), Detail2201Activity.class)).putExtra("needBinding", false).putExtra("model", this.$item.model).putExtra("password", this.$item.password).putExtra("title", this.$item.snNumber));
        case 7:
        case 8:
          DeviceFragment2.this.startActivity((new Intent(DeviceFragment2.this.requireContext(), Detail2504Activity.class)).putExtra("needBinding", false).putExtra("model", this.$item.model).putExtra("password", this.$item.password).putExtra("title", this.$item.snNumber));
        case 6:
          DeviceFragment2.this.startActivity((new Intent(DeviceFragment2.this.requireContext(), Detail2502Activity.class)).putExtra("needBinding", false).putExtra("model", this.$item.model).putExtra("password", this.$item.password).putExtra("title", this.$item.snNumber));
        case 3:
        case 4:
        case 5:
          DeviceFragment2.this.startActivity((new Intent(DeviceFragment2.this.requireContext(), Detail2501Activity.class)).putExtra("needBinding", false).putExtra("model", this.$item.model).putExtra("password", this.$item.password).putExtra("title", this.$item.snNumber));
        case 2:
          DeviceFragment2.this.startActivity((new Intent(DeviceFragment2.this.requireContext(), Detail2606Activity.class)).putExtra("needBinding", false).putExtra("dmId", String.valueOf(this.$item.dmId)).putExtra("dbcId", String.valueOf(this.$item.dbcId)).putExtra("model", this.$item.model).putExtra("defaultGear", DeviceFragment2.this.defaultGear).putExtra("bikeGear", DeviceFragment2.this.bikeGear));
        case 1:
          break;
      } 
      DeviceFragment2.this.startActivity((new Intent(DeviceFragment2.this.requireContext(), Detail2601Activity.class)).putExtra("needBinding", false).putExtra("dmId", String.valueOf(this.$item.dmId)).putExtra("dbcId", String.valueOf(this.$item.dbcId)).putExtra("model", this.$item.model).putExtra("defaultGear", DeviceFragment2.this.defaultGear).putExtra("bikeGear", DeviceFragment2.this.bikeGear));
    }
    
    public void onDisConnected(boolean param1Boolean, BleDevice param1BleDevice, BluetoothGatt param1BluetoothGatt, int param1Int) {
      WaitDialog.dismiss();
      BleTool.INSTANCE.setMBleDevice(null);
      if (param1Boolean) {
        DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
        Fragment fragment = (Fragment)deviceFragment2;
        String str = deviceFragment2.getString(R.string.device_disconnected);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(fragment, str);
      } else if (!MyApplication.Companion.getDefault().getIsdfuing()) {
        DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
        Fragment fragment = (Fragment)deviceFragment2;
        String str = deviceFragment2.getString(R.string.device_disconnected_1);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(fragment, str);
        Context context = DeviceFragment2.this.requireContext();
        Intrinsics.checkNotNullExpressionValue(context, "requireContext(...)");
        ExtensionsKt.startActivity(context, MainActivity.class);
      } 
    }
    
    public void onScanFinished(BleDevice param1BleDevice) {
      if (param1BleDevice == null) {
        WaitDialog.dismiss();
        DeviceFragment2.this.showConnectFailDialog();
      } 
    }
    
    public void onScanStarted(boolean param1Boolean) {
      WaitDialog.show(DeviceFragment2.this.getString(R.string.connecting));
    }
    
    public void onScanning(BleDevice param1BleDevice) {}
    
    public void onStartConnect() {}
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$customEquipmentName$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment2$customEquipmentName$1 extends RxSubscriber<BaseBean> {
    final DeviceFragment2 this$0;
    
    DeviceFragment2$customEquipmentName$1(Context param1Context) {
      super(param1Context, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        Fragment fragment;
        DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
        int i = param1BaseBean.code;
        if (i != 200) {
          Fragment fragment1;
          String str;
          if (i != 202) {
            fragment1 = (Fragment)deviceFragment2;
            str = deviceFragment2.getString(R.string.fail);
            Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
            ExtensionsKt.showToast(fragment1, str);
          } else {
            fragment = (Fragment)str;
            String str1 = ((BaseBean)fragment1).msg;
            Intrinsics.checkNotNullExpressionValue(str1, "msg");
            ExtensionsKt.showToast(fragment, str1);
          } 
        } else {
          fragment.getEquipmentList();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/bicycle/BicycleListBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment2$getBicycleList$1 extends RxSubscriber<BicycleListBean> {
    final DeviceFragment2 this$0;
    
    DeviceFragment2$getBicycleList$1(Context param1Context) {
      super(param1Context, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BicycleListBean param1BicycleListBean) {
      if (param1BicycleListBean != null) {
        DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
        if (param1BicycleListBean.code == 200) {
          if (param1BicycleListBean.data.isEmpty())
            ExtensionsKt.showToast((Fragment)deviceFragment2, "No bike available"); 
          deviceFragment2.bikeList.clear();
          deviceFragment2.bikeStrList.clear();
          List list = param1BicycleListBean.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          for (BicycleListBean.DataBean dataBean : list) {
            List<BicycleListBean.DataBean> list1 = deviceFragment2.bikeList;
            Intrinsics.checkNotNull(dataBean);
            list1.add(dataBean);
            deviceFragment2.bikeStrList.add(dataBean.name);
          } 
          CustomDialog.build().setMaskColor(deviceFragment2.requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new DeviceFragment2$getBicycleList$1$_onNext$1$2(R.layout.dialog_menu)).show();
        } else {
          Fragment fragment = (Fragment)deviceFragment2;
          String str = param1BicycleListBean.msg;
          Intrinsics.checkNotNullExpressionValue(str, "msg");
          ExtensionsKt.showToast(fragment, str);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1$_onNext$1$2", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceFragment2$getBicycleList$1$_onNext$1$2 extends OnBindView<CustomDialog> {
      final DeviceFragment2 this$0;
      
      DeviceFragment2$getBicycleList$1$_onNext$1$2(int param1Int) {
        super(param1Int);
      }
      
      private static final void onBind$lambda$3$lambda$0(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
      }
      
      private static final void onBind$lambda$3$lambda$2(CustomDialog param1CustomDialog, DeviceFragment2 param1DeviceFragment2, WheelPicker param1WheelPicker, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
        Iterator<DeviceListBean.DataBean> iterator = param1DeviceFragment2.getEquipmentAdapter().getItems().iterator();
        String str = "";
        while (iterator.hasNext()) {
          DeviceListBean.DataBean dataBean = iterator.next();
          if (dataBean.isCheck.booleanValue()) {
            String str1 = dataBean.snNumber;
            str = str + "," + str1;
          } 
        } 
        int i = (param1DeviceFragment2.bikeList.get(param1WheelPicker.getCurrentItemPosition())).id;
        str = str.substring(1);
        Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
        param1DeviceFragment2.batchMoveEquipment(i, str);
      }
      
      public void onBind(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1View);
        DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
        WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
        wheelPicker.setData(deviceFragment2.bikeStrList);
        ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceFragment2$getBicycleList$1$_onNext$1$2$$ExternalSyntheticLambda0(param1CustomDialog));
        ((TextView)param1View.findViewById(R.id.menu_title)).setText(deviceFragment2.getString(R.string.my_bike));
        ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceFragment2$getBicycleList$1$_onNext$1$2$$ExternalSyntheticLambda1(param1CustomDialog, deviceFragment2, wheelPicker));
      }
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1$_onNext$1$2", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment2$getBicycleList$1$_onNext$1$2 extends OnBindView<CustomDialog> {
    final DeviceFragment2 this$0;
    
    DeviceFragment2$getBicycleList$1$_onNext$1$2(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$3$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$3$lambda$2(CustomDialog param1CustomDialog, DeviceFragment2 param1DeviceFragment2, WheelPicker param1WheelPicker, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      Iterator<DeviceListBean.DataBean> iterator = param1DeviceFragment2.getEquipmentAdapter().getItems().iterator();
      String str = "";
      while (iterator.hasNext()) {
        DeviceListBean.DataBean dataBean = iterator.next();
        if (dataBean.isCheck.booleanValue()) {
          String str1 = dataBean.snNumber;
          str = str + "," + str1;
        } 
      } 
      int i = (param1DeviceFragment2.bikeList.get(param1WheelPicker.getCurrentItemPosition())).id;
      str = str.substring(1);
      Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
      param1DeviceFragment2.batchMoveEquipment(i, str);
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
      WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
      wheelPicker.setData(deviceFragment2.bikeStrList);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceFragment2$getBicycleList$1$_onNext$1$2$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.menu_title)).setText(deviceFragment2.getString(R.string.my_bike));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceFragment2$getBicycleList$1$_onNext$1$2$$ExternalSyntheticLambda1(param1CustomDialog, deviceFragment2, wheelPicker));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$getEquipmentList$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/DeviceListBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment2$getEquipmentList$1 extends RxSubscriber<DeviceListBean> {
    final DeviceFragment2 this$0;
    
    DeviceFragment2$getEquipmentList$1(Context param1Context) {
      super(param1Context, false);
    }
    
    protected void _onError(String param1String) {
      ((FragDeviceNewBinding)DeviceFragment2.this.getBinding()).refreshLayout.finishRefresh(false);
    }
    
    protected void _onNext(DeviceListBean param1DeviceListBean) {
      if (param1DeviceListBean != null) {
        DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
        ((FragDeviceNewBinding)deviceFragment2.getBinding()).refreshLayout.finishRefresh();
        DeviceBottomBarPopup deviceBottomBarPopup = deviceFragment2.bottomBarPopupView;
        if (deviceBottomBarPopup != null)
          deviceBottomBarPopup.dismiss(); 
        if (param1DeviceListBean.code == 200) {
          List<DeviceListBean.DataBean> list = param1DeviceListBean.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          if (!list.isEmpty()) {
            deviceFragment2.getEquipmentAdapter().submitList(param1DeviceListBean.data);
          } else {
            deviceFragment2.clearAdapter();
          } 
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$getSoftRollTwoVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment2$getSoftRollTwoVersion$1 extends RxSubscriber<SoftRollTwoVersionBean> {
    final String $oldVersion;
    
    final DeviceFragment2 this$0;
    
    DeviceFragment2$getSoftRollTwoVersion$1(String param1String, Context param1Context) {
      super(param1Context, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(SoftRollTwoVersionBean param1SoftRollTwoVersionBean) {
      if (param1SoftRollTwoVersionBean != null) {
        DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
        String str = this.$oldVersion;
        Integer integer = param1SoftRollTwoVersionBean.code;
        if (integer != null && integer.intValue() == 200 && param1SoftRollTwoVersionBean.data != null) {
          String str1 = param1SoftRollTwoVersionBean.data.content;
          String str2 = param1SoftRollTwoVersionBean.data.downUrl;
          Integer integer2 = param1SoftRollTwoVersionBean.data.updateType;
          Intrinsics.checkNotNullExpressionValue(integer2, "updateType");
          int i = integer2.intValue();
          String str3 = param1SoftRollTwoVersionBean.data.version;
          String str4 = param1SoftRollTwoVersionBean.data.childVersion;
          Integer integer1 = param1SoftRollTwoVersionBean.data.upgradeCategory;
          Intrinsics.checkNotNullExpressionValue(integer1, "upgradeCategory");
          deviceFragment2.deviceUpdateBean = new DeviceUpdateBean(str1, str2, i, str, str3, str4, integer1.intValue());
          deviceFragment2.hasBlePermission();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$getSoftRollVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment2$getSoftRollVersion$1 extends RxSubscriber<DeviceCheckUpdateBean> {
    final String $srVersion;
    
    final DeviceFragment2 this$0;
    
    DeviceFragment2$getSoftRollVersion$1(String param1String, Context param1Context) {
      super(param1Context, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DeviceCheckUpdateBean param1DeviceCheckUpdateBean) {
      if (param1DeviceCheckUpdateBean != null) {
        DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
        String str = this.$srVersion;
        if (param1DeviceCheckUpdateBean.code == 200 && param1DeviceCheckUpdateBean.data != null) {
          deviceFragment2.deviceUpdateBean = new DeviceUpdateBean(param1DeviceCheckUpdateBean.data.content, param1DeviceCheckUpdateBean.data.downUrl, param1DeviceCheckUpdateBean.data.updateType, str, param1DeviceCheckUpdateBean.data.version);
          deviceFragment2.hasBlePermission();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\021\n\000\n\002\030\002\n\000\n\002\020\002\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026¨\006\004"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$initView$1", "Landroidx/activity/OnBackPressedCallback;", "handleOnBackPressed", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment2$initView$1 extends OnBackPressedCallback {
    final DeviceFragment2 this$0;
    
    DeviceFragment2$initView$1() {
      super(true);
    }
    
    public void handleOnBackPressed() {
      if (DeviceFragment2.this.isChoiceMode) {
        DeviceBottomBarPopup deviceBottomBarPopup = DeviceFragment2.this.bottomBarPopupView;
        Intrinsics.checkNotNull(deviceBottomBarPopup);
        deviceBottomBarPopup.dismiss();
      } else if (System.currentTimeMillis() - DeviceFragment2.this.exitTime > 2000L) {
        DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
        Fragment fragment = (Fragment)deviceFragment2;
        String str = deviceFragment2.getString(R.string.close_app_hint);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(fragment, str);
        DeviceFragment2.this.exitTime = System.currentTimeMillis();
      } else {
        AppUtils.exitApp();
      } 
    }
  }
  
  @Metadata(d1 = {"\000\023\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\003*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\b\020\004\032\0020\003H\026J\b\020\005\032\0020\003H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$initView$2", "Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;", "onDelete", "", "onReName", "onMove", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment2$initView$2 implements DeviceBottomBarPopup.OnDeleteListener {
    final DeviceFragment2 this$0;
    
    public void onDelete() {
      Iterator iterator = DeviceFragment2.this.getEquipmentAdapter().getItems().iterator();
      int i = 0;
      while (iterator.hasNext()) {
        if (((DeviceListBean.DataBean)iterator.next()).isCheck.booleanValue())
          i = 1; 
      } 
      if (!i) {
        ToastUtils.showShort(DeviceFragment2.this.getString(R.string.please_select_the_device_to_unbind), new Object[0]);
      } else {
        CustomDialog customDialog = CustomDialog.build().setMaskColor(DeviceFragment2.this.requireContext().getColor(R.color.dialogMaskColor));
        i = R.layout.dialog_tip;
        customDialog.setCustomView(new DeviceFragment2$initView$2$onDelete$2(i)).show();
      } 
    }
    
    public void onMove() {
      DeviceFragment2.this.getBicycleList();
    }
    
    public void onReName() {
      CustomDialog customDialog = CustomDialog.build().setMaskColor(DeviceFragment2.this.requireContext().getColor(R.color.dialogMaskColor));
      int i = R.layout.dialog_input;
      customDialog.setCustomView(new DeviceFragment2$initView$2$onReName$1(i)).show();
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$initView$2$onDelete$2", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceFragment2$initView$2$onDelete$2 extends OnBindView<CustomDialog> {
      final DeviceFragment2 this$0;
      
      DeviceFragment2$initView$2$onDelete$2(int param1Int) {
        super(param1Int);
      }
      
      private static final void onBind$lambda$3$lambda$0(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
      }
      
      private static final void onBind$lambda$3$lambda$2(CustomDialog param1CustomDialog, DeviceFragment2 param1DeviceFragment2, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
        StringBuilder stringBuilder = new StringBuilder();
        for (DeviceListBean.DataBean dataBean : param1DeviceFragment2.getEquipmentAdapter().getItems()) {
          if (dataBean.isCheck.booleanValue())
            stringBuilder.append(dataBean.snNumber).append(","); 
        } 
        stringBuilder.deleteCharAt(stringBuilder.length() - 1);
        DeviceBottomBarPopup deviceBottomBarPopup = param1DeviceFragment2.bottomBarPopupView;
        Intrinsics.checkNotNull(deviceBottomBarPopup);
        deviceBottomBarPopup.dismiss();
        String str = stringBuilder.toString();
        Intrinsics.checkNotNullExpressionValue(str, "toString(...)");
        param1DeviceFragment2.relieveEquipment(str);
      }
      
      public void onBind(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1View);
        DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
        TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
        textView.setText(deviceFragment2.getString(R.string.unbinding_device_hint));
        textView.setGravity(17);
        ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceFragment2$initView$2$onDelete$2$$ExternalSyntheticLambda0(param1CustomDialog));
        ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceFragment2$initView$2$onDelete$2$$ExternalSyntheticLambda1(param1CustomDialog, deviceFragment2));
      }
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$initView$2$onReName$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceFragment2$initView$2$onReName$1 extends OnBindView<CustomDialog> {
      final DeviceFragment2 this$0;
      
      DeviceFragment2$initView$2$onReName$1(int param1Int) {
        super(param1Int);
      }
      
      private static final void onBind$lambda$3$lambda$1(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
      }
      
      private static final void onBind$lambda$3$lambda$2(Ref.ObjectRef param1ObjectRef, DeviceFragment2 param1DeviceFragment2, EditText param1EditText, CustomDialog param1CustomDialog, View param1View) {
        Fragment fragment;
        String str1;
        if (param1ObjectRef.element == null) {
          fragment = (Fragment)param1DeviceFragment2;
          str1 = param1DeviceFragment2.getString(R.string.select_the_device_to_rename);
          Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
          ExtensionsKt.showToast(fragment, str1);
          return;
        } 
        String str2 = param1EditText.getText().toString();
        DeviceListBean.DataBean dataBean = (DeviceListBean.DataBean)((Ref.ObjectRef)fragment).element;
        if (dataBean != null) {
          Integer integer = Integer.valueOf(dataBean.id);
        } else {
          dataBean = null;
        } 
        str1.customEquipmentName(str2, String.valueOf(dataBean));
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
      }
      
      public void onBind(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1View);
        DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
        Ref.ObjectRef objectRef = new Ref.ObjectRef();
        for (DeviceListBean.DataBean dataBean1 : deviceFragment2.getEquipmentAdapter().getItems()) {
          if (dataBean1.isCheck.booleanValue())
            objectRef.element = dataBean1; 
        } 
        EditText editText = (EditText)param1View.findViewById(R.id.et_content);
        DeviceListBean.DataBean dataBean = (DeviceListBean.DataBean)objectRef.element;
        if (dataBean != null) {
          String str = dataBean.remarks;
        } else {
          dataBean = null;
        } 
        editText.setText((CharSequence)dataBean);
        ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new DeviceFragment2$initView$2$onReName$1$$ExternalSyntheticLambda0(param1CustomDialog));
        ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceFragment2$initView$2$onReName$1$$ExternalSyntheticLambda1(objectRef, deviceFragment2, editText, param1CustomDialog));
      }
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$initView$2$onDelete$2", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment2$initView$2$onDelete$2 extends OnBindView<CustomDialog> {
    final DeviceFragment2 this$0;
    
    DeviceFragment2$initView$2$onDelete$2(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$3$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$3$lambda$2(CustomDialog param1CustomDialog, DeviceFragment2 param1DeviceFragment2, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      StringBuilder stringBuilder = new StringBuilder();
      for (DeviceListBean.DataBean dataBean : param1DeviceFragment2.getEquipmentAdapter().getItems()) {
        if (dataBean.isCheck.booleanValue())
          stringBuilder.append(dataBean.snNumber).append(","); 
      } 
      stringBuilder.deleteCharAt(stringBuilder.length() - 1);
      DeviceBottomBarPopup deviceBottomBarPopup = param1DeviceFragment2.bottomBarPopupView;
      Intrinsics.checkNotNull(deviceBottomBarPopup);
      deviceBottomBarPopup.dismiss();
      String str = stringBuilder.toString();
      Intrinsics.checkNotNullExpressionValue(str, "toString(...)");
      param1DeviceFragment2.relieveEquipment(str);
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(deviceFragment2.getString(R.string.unbinding_device_hint));
      textView.setGravity(17);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceFragment2$initView$2$onDelete$2$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceFragment2$initView$2$onDelete$2$$ExternalSyntheticLambda1(param1CustomDialog, deviceFragment2));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$initView$2$onReName$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment2$initView$2$onReName$1 extends OnBindView<CustomDialog> {
    final DeviceFragment2 this$0;
    
    DeviceFragment2$initView$2$onReName$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$3$lambda$1(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$3$lambda$2(Ref.ObjectRef param1ObjectRef, DeviceFragment2 param1DeviceFragment2, EditText param1EditText, CustomDialog param1CustomDialog, View param1View) {
      Fragment fragment;
      String str1;
      if (param1ObjectRef.element == null) {
        fragment = (Fragment)param1DeviceFragment2;
        str1 = param1DeviceFragment2.getString(R.string.select_the_device_to_rename);
        Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
        ExtensionsKt.showToast(fragment, str1);
        return;
      } 
      String str2 = param1EditText.getText().toString();
      DeviceListBean.DataBean dataBean = (DeviceListBean.DataBean)((Ref.ObjectRef)fragment).element;
      if (dataBean != null) {
        Integer integer = Integer.valueOf(dataBean.id);
      } else {
        dataBean = null;
      } 
      str1.customEquipmentName(str2, String.valueOf(dataBean));
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
      Ref.ObjectRef objectRef = new Ref.ObjectRef();
      for (DeviceListBean.DataBean dataBean1 : deviceFragment2.getEquipmentAdapter().getItems()) {
        if (dataBean1.isCheck.booleanValue())
          objectRef.element = dataBean1; 
      } 
      EditText editText = (EditText)param1View.findViewById(R.id.et_content);
      DeviceListBean.DataBean dataBean = (DeviceListBean.DataBean)objectRef.element;
      if (dataBean != null) {
        String str = dataBean.remarks;
      } else {
        dataBean = null;
      } 
      editText.setText((CharSequence)dataBean);
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new DeviceFragment2$initView$2$onReName$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceFragment2$initView$2$onReName$1$$ExternalSyntheticLambda1(objectRef, deviceFragment2, editText, param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\0001\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\005\n\002\020\013\n\002\b\002\n\002\020\b\n\002\b\003\n\002\020\007\n\002\b\003*\001\000\b\n\030\0002\0020\001J\022\020\002\032\0020\0032\b\020\004\032\004\030\0010\005H\026J\022\020\006\032\0020\0032\b\020\004\032\004\030\0010\005H\026J\022\020\007\032\0020\0032\b\020\004\032\004\030\0010\005H\026J\022\020\b\032\0020\0032\b\020\004\032\004\030\0010\005H\026J\022\020\t\032\0020\0032\b\020\004\032\004\030\0010\005H\026J\022\020\n\032\0020\0132\b\020\004\032\004\030\0010\005H\026J\032\020\f\032\0020\0032\b\020\004\032\004\030\0010\0052\006\020\r\032\0020\016H\026J*\020\017\032\0020\0032\b\020\004\032\004\030\0010\0052\006\020\020\032\0020\0162\006\020\021\032\0020\0222\006\020\023\032\0020\013H\026J\022\020\024\032\0020\0032\b\020\004\032\004\030\0010\005H\026¨\006\025"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$initView$3", "Lcom/lxj/xpopup/interfaces/XPopupCallback;", "onCreated", "", "popupView", "Lcom/lxj/xpopup/core/BasePopupView;", "beforeShow", "onShow", "onDismiss", "beforeDismiss", "onBackPressed", "", "onKeyBoardStateChanged", "height", "", "onDrag", "value", "percent", "", "upOrLeft", "onClickOutside", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment2$initView$3 implements XPopupCallback {
    final DeviceFragment2 this$0;
    
    private static final void beforeDismiss$lambda$3$lambda$2(ConstraintLayout param1ConstraintLayout) {
      param1ConstraintLayout.setVisibility(8);
    }
    
    public void beforeDismiss(BasePopupView param1BasePopupView) {
      ((FragDeviceNewBinding)DeviceFragment2.this.getBinding()).refreshLayout.setEnableRefresh(true);
      DeviceFragment2.this.isChoiceMode = false;
      Iterator iterator = DeviceFragment2.this.getEquipmentAdapter().getItems().iterator();
      while (iterator.hasNext())
        ((DeviceListBean.DataBean)iterator.next()).isCheck = Boolean.valueOf(false); 
      DeviceFragment2.this.getEquipmentAdapter().notifyDataSetChanged();
      Fragment fragment = DeviceFragment2.this.getParentFragment();
      Intrinsics.checkNotNull(fragment, "null cannot be cast to non-null type com.ltwoo.estep.module.main.MainFragment");
      ((FragMainBinding)((MainFragment)fragment).getBinding()).llUnLogin.setEnabled(true);
      BarUtils.setStatusBarColor((Activity)DeviceFragment2.this.requireActivity(), ContextCompat.getColor(DeviceFragment2.this.requireContext(), R.color.colorTransparent));
      fragment = DeviceFragment2.this.getParentFragment();
      Intrinsics.checkNotNull(fragment, "null cannot be cast to non-null type com.ltwoo.estep.module.main.MainFragment");
      ConstraintLayout constraintLayout = ((FragMainBinding)((MainFragment)fragment).getBinding()).clChoiceBar;
      constraintLayout.setTranslationY(0.0F);
      constraintLayout.animate().translationY(-(constraintLayout.getHeight())).setDuration(XPopup.getAnimationDuration()).withEndAction(new DeviceFragment2$initView$3$$ExternalSyntheticLambda0(constraintLayout)).start();
    }
    
    public void beforeShow(BasePopupView param1BasePopupView) {
      Fragment fragment = DeviceFragment2.this.getParentFragment();
      Intrinsics.checkNotNull(fragment, "null cannot be cast to non-null type com.ltwoo.estep.module.main.MainFragment");
      ((FragMainBinding)((MainFragment)fragment).getBinding()).llUnLogin.setEnabled(false);
      ((FragDeviceNewBinding)DeviceFragment2.this.getBinding()).refreshLayout.setEnableRefresh(false);
      BarUtils.setStatusBarColor((Activity)DeviceFragment2.this.requireActivity(), ContextCompat.getColor(DeviceFragment2.this.requireContext(), R.color.color27));
      fragment = DeviceFragment2.this.getParentFragment();
      Intrinsics.checkNotNull(fragment, "null cannot be cast to non-null type com.ltwoo.estep.module.main.MainFragment");
      ConstraintLayout constraintLayout = ((FragMainBinding)((MainFragment)fragment).getBinding()).clChoiceBar;
      constraintLayout.setTranslationY(-(constraintLayout.getHeight()));
      constraintLayout.setVisibility(0);
      constraintLayout.animate().translationY(0.0F).setDuration(XPopup.getAnimationDuration()).start();
    }
    
    public boolean onBackPressed(BasePopupView param1BasePopupView) {
      return false;
    }
    
    public void onClickOutside(BasePopupView param1BasePopupView) {}
    
    public void onCreated(BasePopupView param1BasePopupView) {}
    
    public void onDismiss(BasePopupView param1BasePopupView) {}
    
    public void onDrag(BasePopupView param1BasePopupView, int param1Int, float param1Float, boolean param1Boolean) {}
    
    public void onKeyBoardStateChanged(BasePopupView param1BasePopupView, int param1Int) {}
    
    public void onShow(BasePopupView param1BasePopupView) {}
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$relieveEquipment$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment2$relieveEquipment$1 extends RxSubscriber<BaseBean> {
    final DeviceFragment2 this$0;
    
    DeviceFragment2$relieveEquipment$1(Context param1Context) {
      super(param1Context, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        Fragment fragment;
        DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
        int i = param1BaseBean.code;
        if (i != 200) {
          Fragment fragment1;
          String str;
          if (i != 202) {
            fragment1 = (Fragment)deviceFragment2;
            str = deviceFragment2.getString(R.string.unbinding_the_device_failed);
            Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
            ExtensionsKt.showToast(fragment1, str);
          } else {
            fragment = (Fragment)str;
            String str1 = ((BaseBean)fragment1).msg;
            Intrinsics.checkNotNullExpressionValue(str1, "msg");
            ExtensionsKt.showToast(fragment, str1);
          } 
        } else {
          Fragment fragment1 = fragment;
          String str = fragment.getString(R.string.unbinding_the_device_success);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(fragment1, str);
          fragment.getEquipmentList();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
  static final class DeviceFragment2$searchDefaultGearDataAndConnectBle$1<T> implements Consumer {
    final DeviceFragment2 this$0;
    
    public final void accept(List<GearDataListBean.DataBean> param1List) {
      Intrinsics.checkNotNullParameter(param1List, "data");
      boolean bool = param1List.isEmpty();
      String str = "";
      if (bool) {
        DeviceFragment2.this.defaultGear = "";
        DeviceFragment2.this.bikeGear = 0;
      } else {
        DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
        String str1 = ((GearDataListBean.DataBean)param1List.get(0)).value;
        if (str1 != null)
          str = str1; 
        deviceFragment2.defaultGear = str;
        DeviceFragment2.this.bikeGear = ((GearDataListBean.DataBean)param1List.get(0)).gear;
      } 
      if (DeviceFragment2.this.isAdded()) {
        DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
        DeviceListBean.DataBean dataBean2 = deviceFragment2.deviceBean;
        DeviceListBean.DataBean dataBean1 = dataBean2;
        if (dataBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceBean");
          dataBean1 = null;
        } 
        deviceFragment2.connectDevice(dataBean1);
      } 
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$showConnectFailDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment2$showConnectFailDialog$1 extends OnBindView<CustomDialog> {
    final DeviceFragment2 this$0;
    
    DeviceFragment2$showConnectFailDialog$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(deviceFragment2.getString(R.string.connect_fail));
      textView.setGravity(17);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceFragment2$showConnectFailDialog$1$$ExternalSyntheticLambda0(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment2$showDeviceUpdateDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment2$showDeviceUpdateDialog$1 extends OnBindView<CustomDialog> {
    final boolean $isForceUpdate;
    
    final DeviceListBean.DataBean $item;
    
    final DeviceFragment2 this$0;
    
    DeviceFragment2$showDeviceUpdateDialog$1(DeviceFragment2 param1DeviceFragment2, DeviceListBean.DataBean param1DataBean, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(DeviceFragment2 param1DeviceFragment2, CustomDialog param1CustomDialog, View param1View) {
      param1DeviceFragment2.hasBlePermission();
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, DeviceListBean.DataBean param1DataBean, DeviceFragment2 param1DeviceFragment2, View param1View) {
      String str2;
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1DataBean.needUpdate = Boolean.valueOf(true);
      DeviceType.Companion companion = DeviceType.Companion;
      String str1 = param1DataBean.code;
      Intrinsics.checkNotNullExpressionValue(str1, "code");
      if (DeviceType.Companion.getType$default(companion, str1, null, 2, null) == DeviceType.TYPE_2202) {
        str1 = param1DataBean.snNumber;
        Intrinsics.checkNotNullExpressionValue(str1, "snNumber");
        str2 = param1DataBean.version;
        Intrinsics.checkNotNullExpressionValue(str2, "version");
        param1DeviceFragment2.getSoftRollTwoVersion(str1, str2);
      } else {
        str1 = ((DeviceListBean.DataBean)str2).snNumber;
        Intrinsics.checkNotNullExpressionValue(str1, "snNumber");
        str2 = ((DeviceListBean.DataBean)str2).version;
        Intrinsics.checkNotNullExpressionValue(str2, "version");
        param1DeviceFragment2.getSoftRollVersion(str1, str2);
      } 
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      boolean bool = this.$isForceUpdate;
      DeviceFragment2 deviceFragment2 = DeviceFragment2.this;
      DeviceListBean.DataBean dataBean = this.$item;
      TextView textView = (TextView)param1View.findViewById(R.id.tv_cancel);
      if (bool)
        textView.setVisibility(8); 
      textView.setOnClickListener(new DeviceFragment2$showDeviceUpdateDialog$1$$ExternalSyntheticLambda0(deviceFragment2, param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.tv_update)).setOnClickListener(new DeviceFragment2$showDeviceUpdateDialog$1$$ExternalSyntheticLambda1(param1CustomDialog, dataBean, deviceFragment2));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\DeviceFragment2.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */