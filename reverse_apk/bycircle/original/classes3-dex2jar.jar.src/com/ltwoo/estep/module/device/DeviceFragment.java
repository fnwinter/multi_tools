package com.ltwoo.estep.module.device;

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
import androidx.activity.result.ActivityResult;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContract;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestBuilder;
import com.bumptech.glide.RequestManager;
import com.bumptech.glide.request.RequestOptions;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.clj.fastble.BleManager;
import com.clj.fastble.callback.BleScanAndConnectCallback;
import com.clj.fastble.data.BleDevice;
import com.clj.fastble.exception.BleException;
import com.clj.fastble.scan.BleScanRuleConfig;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.dialogs.WaitDialog;
import com.kongzue.dialogx.interfaces.BaseDialog;
import com.kongzue.dialogx.interfaces.DialogLifecycleCallback;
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
import com.ltwoo.estep.databinding.FragDeviceBinding;
import com.ltwoo.estep.databinding.ItemDeviceBinding;
import com.ltwoo.estep.db.GearDataDao;
import com.ltwoo.estep.module.device.detail_2201.Detail2201Activity;
import com.ltwoo.estep.module.device.detail_2202.Detail2202Activity;
import com.ltwoo.estep.module.device.detail_2202.SoftRollTwoVersionBean;
import com.ltwoo.estep.module.device.detail_2601.Detail2601Activity;
import com.ltwoo.estep.module.device.detail_2601.event.DisConnectBleTimeEvent;
import com.ltwoo.estep.module.device.detail_2601.manage.DeviceCheckUpdateBean;
import com.ltwoo.estep.module.device.detail_2606.Detail2606Activity;
import com.ltwoo.estep.module.device.detail_7402.Detail7402Activity;
import com.ltwoo.estep.module.device.find_device.BoundDeviceBean;
import com.ltwoo.estep.module.device.find_device.FindDeviceActivity;
import com.ltwoo.estep.module.dfu.RDUpdateInfoActivity;
import com.ltwoo.estep.module.login.PhoneLoginActivity;
import com.ltwoo.estep.module.main.GearDataListBean;
import com.ltwoo.estep.module.main.MainActivity;
import com.ltwoo.estep.module.mine.MineActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.scwang.smart.refresh.layout.api.RefreshLayout;
import com.tencent.mmkv.MMKV;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.functions.Consumer;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.UUID;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\000l\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\020\b\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\002\n\002\020\002\n\000\n\002\020\t\n\002\b\006\n\002\030\002\n\002\b\b\n\002\030\002\n\000\n\002\030\002\n\002\b\013\n\002\020\013\n\002\b\b\030\0002\b\022\004\022\0020\0020\001:\001?B\007¢\006\004\b\003\020\004J\b\020\027\032\0020\030H\002J\020\020\037\032\0020\0302\006\020 \032\0020!H\007J\b\020\"\032\0020\030H\002J\b\020#\032\0020\030H\026J\b\020$\032\0020\030H\026J\b\020%\032\0020\030H\002J\b\020&\032\0020\030H\026J\b\020'\032\0020\030H\026J\032\020(\032\0020\0022\006\020)\032\0020*2\b\020+\032\004\030\0010,H\024J\b\020-\032\0020\030H\026J\016\020.\032\0020\0302\006\020/\032\0020\006J\026\0200\032\0020\0302\006\0201\032\0020\0062\006\0202\032\0020\006J\016\0203\032\0020\0302\006\0204\032\0020\bJ\006\0205\032\0020\030J\030\0206\032\0020\0302\006\0204\032\0020\b2\006\0207\032\00208H\002J\030\0209\032\0020\0302\006\020:\032\0020\0062\006\020;\032\0020\006H\002J\030\020<\032\0020\0302\006\020:\032\0020\0062\006\020=\032\0020\006H\002J\b\020>\032\0020\030H\002R\016\020\005\032\0020\006X\016¢\006\002\n\000R\016\020\007\032\0020\bX.¢\006\002\n\000R\016\020\t\032\0020\nX.¢\006\002\n\000R\016\020\013\032\0020\006X\016¢\006\002\n\000R\016\020\f\032\0020\rX\016¢\006\002\n\000R\022\020\016\032\0060\017R\0020\000X.¢\006\002\n\000R\034\020\020\032\020\022\f\022\n \022*\004\030\0010\0060\0060\021X\004¢\006\002\n\000R\034\020\023\032\020\022\f\022\n \022*\004\030\0010\0060\0060\021X\004¢\006\002\n\000R\034\020\024\032\020\022\f\022\n \022*\004\030\0010\0250\0250\021X\004¢\006\002\n\000R\034\020\026\032\020\022\f\022\n \022*\004\030\0010\0060\0060\021X\004¢\006\002\n\000R\032\020\031\032\0020\032X\016¢\006\016\n\000\032\004\b\033\020\034\"\004\b\035\020\036¨\006@"}, d2 = {"Lcom/ltwoo/estep/module/device/DeviceFragment;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/FragDeviceBinding;", "<init>", "()V", "dbcId", "", "deviceBean", "Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;", "deviceUpdateBean", "Lcom/ltwoo/estep/module/device/DeviceUpdateBean;", "defaultGear", "bikeGear", "", "equipmentAdapter", "Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;", "requestBluetoothConnect", "Landroidx/activity/result/ActivityResultLauncher;", "kotlin.jvm.PlatformType", "requestBluetoothScan", "enableBluetooth", "Landroid/content/Intent;", "requestLocation", "searchDefaultGearDataAndConnectBle", "", "disConnectBleTime", "", "getDisConnectBleTime", "()J", "setDisConnectBleTime", "(J)V", "disConnectBleTimeEvent", "event", "Lcom/ltwoo/estep/module/device/detail_2601/event/DisConnectBleTimeEvent;", "getEquipmentList", "initView", "onStart", "clearAdapter", "onDestroy", "lazyLoad", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "initListener", "relieveEquipment", "sn", "customEquipmentName", "name", "id", "connectDevice", "item", "showConnectFailDialog", "showDeviceUpdateDialog", "isForceUpdate", "", "getSoftRollVersion", "snNumber", "srVersion", "getSoftRollTwoVersion", "oldVersion", "hasBlePermission", "DeviceAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class DeviceFragment extends BaseBindingFragment<FragDeviceBinding> {
  private int bikeGear;
  
  private String dbcId = "";
  
  private String defaultGear = "";
  
  private DeviceListBean.DataBean deviceBean;
  
  private DeviceUpdateBean deviceUpdateBean;
  
  private long disConnectBleTime;
  
  private final ActivityResultLauncher<Intent> enableBluetooth;
  
  private DeviceAdapter equipmentAdapter;
  
  private final ActivityResultLauncher<String> requestBluetoothConnect;
  
  private final ActivityResultLauncher<String> requestBluetoothScan;
  
  private final ActivityResultLauncher<String> requestLocation;
  
  public DeviceFragment() {
    ActivityResultLauncher<String> activityResultLauncher = registerForActivityResult((ActivityResultContract)new ActivityResultContracts.RequestPermission(), new DeviceFragment$$ExternalSyntheticLambda6(this));
    Intrinsics.checkNotNullExpressionValue(activityResultLauncher, "registerForActivityResult(...)");
    this.requestBluetoothConnect = activityResultLauncher;
    activityResultLauncher = registerForActivityResult((ActivityResultContract)new ActivityResultContracts.RequestPermission(), new DeviceFragment$$ExternalSyntheticLambda7(this));
    Intrinsics.checkNotNullExpressionValue(activityResultLauncher, "registerForActivityResult(...)");
    this.requestBluetoothScan = activityResultLauncher;
    activityResultLauncher = registerForActivityResult((ActivityResultContract)new ActivityResultContracts.StartActivityForResult(), new DeviceFragment$$ExternalSyntheticLambda8(this));
    Intrinsics.checkNotNullExpressionValue(activityResultLauncher, "registerForActivityResult(...)");
    this.enableBluetooth = (ActivityResultLauncher)activityResultLauncher;
    activityResultLauncher = registerForActivityResult((ActivityResultContract)new ActivityResultContracts.RequestPermission(), new DeviceFragment$$ExternalSyntheticLambda9(this));
    Intrinsics.checkNotNullExpressionValue(activityResultLauncher, "registerForActivityResult(...)");
    this.requestLocation = activityResultLauncher;
  }
  
  private final void clearAdapter() {
    DeviceAdapter deviceAdapter2 = this.equipmentAdapter;
    DeviceAdapter deviceAdapter1 = deviceAdapter2;
    if (deviceAdapter2 == null) {
      Intrinsics.throwUninitializedPropertyAccessException("equipmentAdapter");
      deviceAdapter1 = null;
    } 
    deviceAdapter1.submitList(new ArrayList());
  }
  
  private static final void enableBluetooth$lambda$2(DeviceFragment paramDeviceFragment, ActivityResult paramActivityResult) {
    if (paramActivityResult.getResultCode() == -1) {
      if (ExtensionsKt.isAndroid12()) {
        Context context = paramDeviceFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(context, "requireContext(...)");
        if (!ExtensionsKt.hasPermission(context, "android.permission.BLUETOOTH_SCAN")) {
          paramDeviceFragment.requestBluetoothScan.launch("android.permission.BLUETOOTH_SCAN");
        } else {
          paramDeviceFragment.searchDefaultGearDataAndConnectBle();
        } 
      } else {
        Context context = paramDeviceFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(context, "requireContext(...)");
        if (!ExtensionsKt.hasPermission(context, "android.permission.ACCESS_FINE_LOCATION")) {
          paramDeviceFragment.requestLocation.launch("android.permission.ACCESS_FINE_LOCATION");
        } else {
          paramDeviceFragment.searchDefaultGearDataAndConnectBle();
        } 
      } 
    } else {
      Fragment fragment = (Fragment)paramDeviceFragment;
      String str = paramDeviceFragment.getString(R.string.enable_bluetooth_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(fragment, str);
    } 
  }
  
  private final void getEquipmentList() {
    RetrofitManager.INSTANCE.getService().getEquipmentList(new HashMap<>()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceFragment$getEquipmentList$1(requireContext()));
  }
  
  private final void getSoftRollTwoVersion(String paramString1, String paramString2) {
    RetrofitManager.INSTANCE.getService().getSoftRollTwoVersion(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", paramString1) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceFragment$getSoftRollTwoVersion$1(paramString2, requireContext()));
  }
  
  private final void getSoftRollVersion(String paramString1, String paramString2) {
    RetrofitManager.INSTANCE.getService().getSoftRollVersion(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", paramString1), TuplesKt.to("srVersion", paramString2) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceFragment$getSoftRollVersion$1(paramString2, requireContext()));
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
  
  private static final void initListener$lambda$10(DeviceFragment paramDeviceFragment, RefreshLayout paramRefreshLayout) {
    Intrinsics.checkNotNullParameter(paramRefreshLayout, "it");
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN) {
      ViewBinding viewBinding = paramDeviceFragment.getBinding();
      Intrinsics.checkNotNull(viewBinding);
      ((FragDeviceBinding)viewBinding).fragDeviceCl.setBackgroundResource(0);
      viewBinding = paramDeviceFragment.getBinding();
      Intrinsics.checkNotNull(viewBinding);
      ((FragDeviceBinding)viewBinding).tvUnLogin.setVisibility(8);
    } 
    paramDeviceFragment.getEquipmentList();
  }
  
  private static final void initListener$lambda$9(DeviceFragment paramDeviceFragment, View paramView) {
    ArrayList<BoundDeviceBean> arrayList = new ArrayList();
    DeviceAdapter deviceAdapter2 = paramDeviceFragment.equipmentAdapter;
    DeviceAdapter deviceAdapter1 = deviceAdapter2;
    if (deviceAdapter2 == null) {
      Intrinsics.throwUninitializedPropertyAccessException("equipmentAdapter");
      deviceAdapter1 = null;
    } 
    for (DeviceListBean.DataBean dataBean : deviceAdapter1.getItems())
      arrayList.add(new BoundDeviceBean(dataBean.snNumber, dataBean.remarks)); 
    paramDeviceFragment.startActivity((new Intent(paramDeviceFragment.requireContext(), FindDeviceActivity.class)).putParcelableArrayListExtra("bindDeviceList", arrayList));
  }
  
  private static final void onStart$lambda$7(DeviceFragment paramDeviceFragment) {
    Log.e(paramDeviceFragment.getClass().getName(), "onStart");
    if (paramDeviceFragment.isAdded()) {
      ViewBinding viewBinding;
      BleTool.INSTANCE.setMBleDevice(null);
      AppConfig.AppStateEnum appStateEnum = AppConfig.getAppState();
      int i = WhenMappings.$EnumSwitchMapping$0[appStateEnum.ordinal()];
      if (i != 1) {
        if (i != 2) {
          if (i != 3) {
            if (i == 4) {
              paramDeviceFragment.clearAdapter();
              ViewBinding viewBinding1 = paramDeviceFragment.getBinding();
              Intrinsics.checkNotNull(viewBinding1);
              ((FragDeviceBinding)viewBinding1).tvUnLogin.setVisibility(0);
              viewBinding1 = paramDeviceFragment.getBinding();
              Intrinsics.checkNotNull(viewBinding1);
              ((FragDeviceBinding)viewBinding1).tvUnLogin.setText(paramDeviceFragment.getString(R.string.offline));
              RequestBuilder requestBuilder = Glide.with((Fragment)paramDeviceFragment).load(Integer.valueOf(R.drawable.ic_logo)).apply((new RequestOptions()).centerCrop());
              viewBinding1 = paramDeviceFragment.getBinding();
              Intrinsics.checkNotNull(viewBinding1);
              requestBuilder.into(((FragDeviceBinding)viewBinding1).ivUserImg);
              viewBinding = paramDeviceFragment.getBinding();
              Intrinsics.checkNotNull(viewBinding);
              ((FragDeviceBinding)viewBinding).fragDeviceCl.setBackgroundResource(R.drawable.none_device_bg);
            } else {
              throw new NoWhenBranchMatchedException();
            } 
          } else {
            viewBinding.clearAdapter();
            ViewBinding viewBinding2 = viewBinding.getBinding();
            Intrinsics.checkNotNull(viewBinding2);
            ((FragDeviceBinding)viewBinding2).tvUnLogin.setVisibility(0);
            viewBinding2 = viewBinding.getBinding();
            Intrinsics.checkNotNull(viewBinding2);
            ((FragDeviceBinding)viewBinding2).tvUnLogin.setText(viewBinding.getString(R.string.offline));
            RequestManager requestManager = Glide.with((Fragment)viewBinding);
            String str = MMKV.defaultMMKV().decodeString("avatar", "");
            Intrinsics.checkNotNull(str);
            RequestBuilder requestBuilder = ((RequestBuilder)requestManager.load(ExtensionsKt.getNetImg(str)).error(R.drawable.ic_logo)).apply((new RequestOptions()).centerCrop());
            ViewBinding viewBinding3 = viewBinding.getBinding();
            Intrinsics.checkNotNull(viewBinding3);
            requestBuilder.into(((FragDeviceBinding)viewBinding3).ivUserImg);
            ViewBinding viewBinding1 = viewBinding.getBinding();
            Intrinsics.checkNotNull(viewBinding1);
            ClickUtils.applySingleDebouncing((View)((FragDeviceBinding)viewBinding1).llUnLogin, 1000L, new DeviceFragment$$ExternalSyntheticLambda2((DeviceFragment)viewBinding));
            viewBinding = viewBinding.getBinding();
            Intrinsics.checkNotNull(viewBinding);
            ((FragDeviceBinding)viewBinding).fragDeviceCl.setBackgroundResource(R.drawable.none_device_bg);
          } 
        } else {
          ViewBinding viewBinding2 = viewBinding.getBinding();
          Intrinsics.checkNotNull(viewBinding2);
          ((FragDeviceBinding)viewBinding2).tvUnLogin.setVisibility(0);
          viewBinding.clearAdapter();
          RequestBuilder requestBuilder = Glide.with((Fragment)viewBinding).load(Integer.valueOf(R.drawable.ic_logo)).apply((new RequestOptions()).centerCrop());
          ViewBinding viewBinding3 = viewBinding.getBinding();
          Intrinsics.checkNotNull(viewBinding3);
          requestBuilder.into(((FragDeviceBinding)viewBinding3).ivUserImg);
          ViewBinding viewBinding1 = viewBinding.getBinding();
          Intrinsics.checkNotNull(viewBinding1);
          ClickUtils.applySingleDebouncing((View)((FragDeviceBinding)viewBinding1).llUnLogin, 1000L, new DeviceFragment$$ExternalSyntheticLambda1((DeviceFragment)viewBinding));
          viewBinding = viewBinding.getBinding();
          Intrinsics.checkNotNull(viewBinding);
          ((FragDeviceBinding)viewBinding).fragDeviceCl.setBackgroundResource(R.drawable.none_device_bg);
        } 
      } else {
        ViewBinding viewBinding2 = viewBinding.getBinding();
        Intrinsics.checkNotNull(viewBinding2);
        ((FragDeviceBinding)viewBinding2).tvUnLogin.setVisibility(8);
        viewBinding2 = viewBinding.getBinding();
        Intrinsics.checkNotNull(viewBinding2);
        ((FragDeviceBinding)viewBinding2).fragDeviceCl.setBackgroundResource(0);
        viewBinding.getEquipmentList();
        RequestManager requestManager = Glide.with((Fragment)viewBinding);
        String str = MMKV.defaultMMKV().decodeString("avatar", "");
        Intrinsics.checkNotNull(str);
        RequestBuilder requestBuilder = (RequestBuilder)requestManager.load(ExtensionsKt.getNetImg(str)).apply((new RequestOptions()).centerCrop()).error(R.drawable.ic_logo);
        ViewBinding viewBinding1 = viewBinding.getBinding();
        Intrinsics.checkNotNull(viewBinding1);
        requestBuilder.into(((FragDeviceBinding)viewBinding1).ivUserImg);
        viewBinding1 = viewBinding.getBinding();
        Intrinsics.checkNotNull(viewBinding1);
        ClickUtils.applySingleDebouncing((View)((FragDeviceBinding)viewBinding1).llUnLogin, 1000L, new DeviceFragment$$ExternalSyntheticLambda0((DeviceFragment)viewBinding));
      } 
    } 
  }
  
  private static final void onStart$lambda$7$lambda$4(DeviceFragment paramDeviceFragment, View paramView) {
    paramDeviceFragment.startActivity(new Intent(paramDeviceFragment.requireContext(), MineActivity.class));
  }
  
  private static final void onStart$lambda$7$lambda$5(DeviceFragment paramDeviceFragment, View paramView) {
    paramDeviceFragment.startActivity(new Intent(paramDeviceFragment.requireContext(), PhoneLoginActivity.class));
  }
  
  private static final void onStart$lambda$7$lambda$6(DeviceFragment paramDeviceFragment, View paramView) {
    paramDeviceFragment.startActivity(new Intent(paramDeviceFragment.requireContext(), MineActivity.class));
  }
  
  private static final void requestBluetoothConnect$lambda$0(DeviceFragment paramDeviceFragment, Boolean paramBoolean) {
    if (paramBoolean.booleanValue()) {
      paramDeviceFragment.enableBluetooth.launch(new Intent("android.bluetooth.adapter.action.REQUEST_ENABLE"));
    } else {
      Fragment fragment = (Fragment)paramDeviceFragment;
      String str = paramDeviceFragment.getString(R.string.android_12_ble_permission_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(fragment, str);
    } 
  }
  
  private static final void requestBluetoothScan$lambda$1(DeviceFragment paramDeviceFragment, Boolean paramBoolean) {
    if (paramBoolean.booleanValue()) {
      Context context = paramDeviceFragment.requireContext();
      Intrinsics.checkNotNullExpressionValue(context, "requireContext(...)");
      if (!ExtensionsKt.hasPermission(context, "android.permission.ACCESS_FINE_LOCATION")) {
        paramDeviceFragment.requestLocation.launch("android.permission.ACCESS_FINE_LOCATION");
      } else {
        paramDeviceFragment.searchDefaultGearDataAndConnectBle();
      } 
    } else {
      Fragment fragment = (Fragment)paramDeviceFragment;
      String str = paramDeviceFragment.getString(R.string.android_12_ble_permission_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(fragment, str);
    } 
  }
  
  private static final void requestLocation$lambda$3(DeviceFragment paramDeviceFragment, Boolean paramBoolean) {
    if (paramBoolean.booleanValue()) {
      paramDeviceFragment.searchDefaultGearDataAndConnectBle();
    } else {
      Fragment fragment = (Fragment)paramDeviceFragment;
      String str = paramDeviceFragment.getString(R.string.opening_location_permission);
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
    gearDataDao.searchGearFromId(dataBean1.dmId).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new DeviceFragment$searchDefaultGearDataAndConnectBle$1());
  }
  
  private final void showDeviceUpdateDialog(DeviceListBean.DataBean paramDataBean, boolean paramBoolean) {
    CustomDialog.build().setMaskColor(requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new DeviceFragment$showDeviceUpdateDialog$1(this, paramDataBean, R.layout.dialog_device_update_msg)).show();
  }
  
  public final void connectDevice(DeviceListBean.DataBean paramDataBean) {
    Intrinsics.checkNotNullParameter(paramDataBean, "item");
    BleScanRuleConfig bleScanRuleConfig = (new BleScanRuleConfig.Builder()).setServiceUuids(new UUID[] { BleDefinedUUIDs.Service.NORDIC_UART }).setDeviceName(false, new String[] { paramDataBean.snNumber }).setScanTimeOut(10000L).build();
    BleManager.getInstance().initScanRule(bleScanRuleConfig);
    BleManager.getInstance().scanAndConnect(new DeviceFragment$connectDevice$1(paramDataBean));
  }
  
  public final void customEquipmentName(String paramString1, String paramString2) {
    Intrinsics.checkNotNullParameter(paramString1, "name");
    Intrinsics.checkNotNullParameter(paramString2, "id");
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    HashMap<Object, Object> hashMap2 = hashMap1;
    hashMap2.put("remarks", paramString1);
    hashMap2.put("id", paramString2);
    RetrofitManager.INSTANCE.getService().customEquipmentName(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceFragment$customEquipmentName$1(requireContext()));
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void disConnectBleTimeEvent(DisConnectBleTimeEvent paramDisConnectBleTimeEvent) {
    Intrinsics.checkNotNullParameter(paramDisConnectBleTimeEvent, "event");
    this.disConnectBleTime = paramDisConnectBleTimeEvent.time;
  }
  
  public final long getDisConnectBleTime() {
    return this.disConnectBleTime;
  }
  
  public void initListener() {
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((FragDeviceBinding)viewBinding).ivAddDevice, 200L, new DeviceFragment$$ExternalSyntheticLambda3(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((FragDeviceBinding)viewBinding).refreshLayout.setOnRefreshListener(new DeviceFragment$$ExternalSyntheticLambda4(this));
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
    ViewBinding viewBinding2 = getBinding();
    Intrinsics.checkNotNull(viewBinding2);
    ((FragDeviceBinding)viewBinding2).include9.tvTitle.setText(getString(R.string.my_devices_list));
    viewBinding2 = getBinding();
    Intrinsics.checkNotNull(viewBinding2);
    ((FragDeviceBinding)viewBinding2).rvDevice.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager(requireContext()));
    this.equipmentAdapter = new DeviceAdapter(new ArrayList<>());
    viewBinding2 = getBinding();
    Intrinsics.checkNotNull(viewBinding2);
    RecyclerView recyclerView = ((FragDeviceBinding)viewBinding2).rvDevice;
    DeviceAdapter deviceAdapter2 = this.equipmentAdapter;
    DeviceAdapter deviceAdapter1 = deviceAdapter2;
    if (deviceAdapter2 == null) {
      Intrinsics.throwUninitializedPropertyAccessException("equipmentAdapter");
      deviceAdapter1 = null;
    } 
    recyclerView.setAdapter((RecyclerView.Adapter)deviceAdapter1);
    ViewBinding viewBinding1 = getBinding();
    Intrinsics.checkNotNull(viewBinding1);
    ((FragDeviceBinding)viewBinding1).refreshLayout.setEnableLoadMore(false);
    if (Intrinsics.areEqual(MMKV.defaultMMKV().getString("token", ""), "")) {
      viewBinding1 = getBinding();
      Intrinsics.checkNotNull(viewBinding1);
      ((FragDeviceBinding)viewBinding1).refreshLayout.setEnableRefresh(false);
    } 
  }
  
  public void lazyLoad() {}
  
  protected FragDeviceBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    FragDeviceBinding fragDeviceBinding = FragDeviceBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(fragDeviceBinding, "inflate(...)");
    return fragDeviceBinding;
  }
  
  public void onDestroy() {
    super.onDestroy();
    EventBus.getDefault().unregister(this);
  }
  
  public void onStart() {
    super.onStart();
    ThreadUtils.runOnUiThreadDelayed(new DeviceFragment$$ExternalSyntheticLambda5(this), 500L);
  }
  
  public final void relieveEquipment(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "sn");
    HashMap<Object, Object> hashMap = new HashMap<>();
    hashMap.put("snNumber", paramString);
    RetrofitManager.INSTANCE.getService().relieveEquipment(hashMap).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceFragment$relieveEquipment$1(requireContext()));
  }
  
  public final void setDisConnectBleTime(long paramLong) {
    this.disConnectBleTime = paramLong;
  }
  
  public final void showConnectFailDialog() {
    CustomDialog.build().setMaskColor(requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new DeviceFragment$showConnectFailDialog$1(R.layout.dialog_tip_2)).show();
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;", "Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$VH;", "Lcom/ltwoo/estep/module/device/DeviceFragment;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/device/DeviceFragment;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class DeviceAdapter extends BaseQuickAdapter<DeviceListBean.DataBean, DeviceAdapter.VH> {
    final DeviceFragment this$0;
    
    public DeviceAdapter(List<DeviceListBean.DataBean> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(DeviceFragment param1DeviceFragment, DeviceListBean.DataBean param1DataBean, View param1View) {
      if (AppConfig.INSTANCE.getSysTime() - param1DeviceFragment.getDisConnectBleTime() >= 2500L) {
        param1DeviceFragment.deviceBean = param1DataBean;
        int i = param1DataBean.updateType;
        if (i != 0) {
          if (i != 1) {
            if (i == 2) {
              param1DataBean.needUpdate = Boolean.valueOf(true);
              param1DeviceFragment.showDeviceUpdateDialog(param1DataBean, true);
            } 
          } else {
            param1DeviceFragment.showDeviceUpdateDialog(param1DataBean, false);
          } 
        } else {
          param1DeviceFragment.hasBlePermission();
        } 
      } 
    }
    
    private static final void onBindViewHolder$lambda$1(DeviceFragment param1DeviceFragment, DeviceListBean.DataBean param1DataBean, View param1View) {
      CustomDialog.build().setMaskColor(param1DeviceFragment.requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new DeviceFragment$DeviceAdapter$onBindViewHolder$2$1(param1DeviceFragment, R.layout.dialog_input)).show();
    }
    
    private static final void onBindViewHolder$lambda$2(DeviceFragment param1DeviceFragment, DeviceListBean.DataBean param1DataBean, ItemDeviceBinding param1ItemDeviceBinding, View param1View) {
      CustomDialog.build().setMaskColor(param1DeviceFragment.requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new DeviceFragment$DeviceAdapter$onBindViewHolder$3$1(param1DataBean, R.layout.dialog_tip)).setDialogLifecycleCallback(new DeviceFragment$DeviceAdapter$onBindViewHolder$3$2(param1ItemDeviceBinding)).show();
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, DeviceListBean.DataBean param1DataBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemDeviceBinding itemDeviceBinding = param1VH.getBinding();
      TextView textView = itemDeviceBinding.itemDeviceName;
      Intrinsics.checkNotNull(param1DataBean);
      textView.setText(param1DataBean.name);
      itemDeviceBinding.itemDeviceSn.setText(param1DataBean.snNumber);
      itemDeviceBinding.itemDeviceName2.setText(param1DataBean.model);
      itemDeviceBinding.tvNote.setText(param1DataBean.remarks);
      if (param1DataBean.updateType == 0) {
        itemDeviceBinding.llNew.setVisibility(8);
      } else {
        itemDeviceBinding.llNew.setVisibility(0);
      } 
      RequestManager requestManager = Glide.with(DeviceFragment.this.requireContext());
      String str1 = AppConfig.getBASE_FILE_URL();
      String str2 = param1DataBean.img;
      requestManager.load(str1 + str2).into(itemDeviceBinding.itemDeviceImg);
      ClickUtils.applySingleDebouncing((View)itemDeviceBinding.itemDevice, 500L, new DeviceFragment$DeviceAdapter$$ExternalSyntheticLambda0(DeviceFragment.this, param1DataBean));
      ClickUtils.applySingleDebouncing((View)itemDeviceBinding.llRemark, 200L, new DeviceFragment$DeviceAdapter$$ExternalSyntheticLambda1(DeviceFragment.this, param1DataBean));
      ClickUtils.applySingleDebouncing((View)itemDeviceBinding.deleteLayout, 500L, new DeviceFragment$DeviceAdapter$$ExternalSyntheticLambda2(DeviceFragment.this, param1DataBean, itemDeviceBinding));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemDeviceBinding;", "<init>", "(Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemDeviceBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemDeviceBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemDeviceBinding binding;
      
      final DeviceFragment.DeviceAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemDeviceBinding param2ItemDeviceBinding) {
        super((View)param2ItemDeviceBinding.getRoot());
        this.binding = param2ItemDeviceBinding;
      }
      
      public final ItemDeviceBinding getBinding() {
        return this.binding;
      }
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$2$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceFragment$DeviceAdapter$onBindViewHolder$2$1 extends OnBindView<CustomDialog> {
      final DeviceListBean.DataBean $item;
      
      final DeviceFragment this$0;
      
      DeviceFragment$DeviceAdapter$onBindViewHolder$2$1(DeviceFragment param2DeviceFragment, int param2Int) {
        super(param2Int);
      }
      
      private static final void onBind$lambda$2$lambda$0(CustomDialog param2CustomDialog, View param2View) {
        Intrinsics.checkNotNull(param2CustomDialog);
        param2CustomDialog.dismiss();
      }
      
      private static final void onBind$lambda$2$lambda$1(DeviceFragment param2DeviceFragment, EditText param2EditText, DeviceListBean.DataBean param2DataBean, CustomDialog param2CustomDialog, View param2View) {
        param2DeviceFragment.customEquipmentName(param2EditText.getText().toString(), String.valueOf(param2DataBean.id));
        Intrinsics.checkNotNull(param2CustomDialog);
        param2CustomDialog.dismiss();
      }
      
      public void onBind(CustomDialog param2CustomDialog, View param2View) {
        Intrinsics.checkNotNull(param2View);
        DeviceListBean.DataBean dataBean = this.$item;
        DeviceFragment deviceFragment = DeviceFragment.this;
        EditText editText = (EditText)param2View.findViewById(R.id.et_content);
        editText.setText(dataBean.remarks);
        ((TextView)param2View.findViewById(R.id.tv_cancel)).setOnClickListener(new DeviceFragment$DeviceAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda0(param2CustomDialog));
        ((TextView)param2View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceFragment$DeviceAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda1(deviceFragment, editText, dataBean, param2CustomDialog));
      }
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$3$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceFragment$DeviceAdapter$onBindViewHolder$3$1 extends OnBindView<CustomDialog> {
      final DeviceListBean.DataBean $item;
      
      final DeviceFragment this$0;
      
      DeviceFragment$DeviceAdapter$onBindViewHolder$3$1(DeviceListBean.DataBean param2DataBean, int param2Int) {
        super(param2Int);
      }
      
      private static final void onBind$lambda$2$lambda$0(CustomDialog param2CustomDialog, View param2View) {
        Intrinsics.checkNotNull(param2CustomDialog);
        param2CustomDialog.dismiss();
      }
      
      private static final void onBind$lambda$2$lambda$1(CustomDialog param2CustomDialog, DeviceFragment param2DeviceFragment, DeviceListBean.DataBean param2DataBean, View param2View) {
        Intrinsics.checkNotNull(param2CustomDialog);
        param2CustomDialog.dismiss();
        String str = param2DataBean.snNumber;
        Intrinsics.checkNotNullExpressionValue(str, "snNumber");
        param2DeviceFragment.relieveEquipment(str);
      }
      
      public void onBind(CustomDialog param2CustomDialog, View param2View) {
        Intrinsics.checkNotNull(param2View);
        DeviceFragment deviceFragment = DeviceFragment.this;
        DeviceListBean.DataBean dataBean = this.$item;
        TextView textView = (TextView)param2View.findViewById(R.id.dialog_tip);
        textView.setText(deviceFragment.getString(R.string.unbinding_device_hint));
        textView.setGravity(17);
        ((ImageView)param2View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceFragment$DeviceAdapter$onBindViewHolder$3$1$$ExternalSyntheticLambda0(param2CustomDialog));
        ((ImageView)param2View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceFragment$DeviceAdapter$onBindViewHolder$3$1$$ExternalSyntheticLambda1(param2CustomDialog, deviceFragment, dataBean));
      }
    }
    
    @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$3$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onDismiss", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceFragment$DeviceAdapter$onBindViewHolder$3$2 extends DialogLifecycleCallback<CustomDialog> {
      final ItemDeviceBinding $itemView;
      
      DeviceFragment$DeviceAdapter$onBindViewHolder$3$2(ItemDeviceBinding param2ItemDeviceBinding) {}
      
      public void onDismiss(CustomDialog param2CustomDialog) {
        super.onDismiss((BaseDialog)param2CustomDialog);
        this.$itemView.swipeLayout.close(true);
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemDeviceBinding;", "<init>", "(Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemDeviceBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemDeviceBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemDeviceBinding binding;
    
    final DeviceFragment.DeviceAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemDeviceBinding param1ItemDeviceBinding) {
      super((View)param1ItemDeviceBinding.getRoot());
      this.binding = param1ItemDeviceBinding;
    }
    
    public final ItemDeviceBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$2$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment$DeviceAdapter$onBindViewHolder$2$1 extends OnBindView<CustomDialog> {
    final DeviceListBean.DataBean $item;
    
    final DeviceFragment this$0;
    
    DeviceFragment$DeviceAdapter$onBindViewHolder$2$1(DeviceFragment param1DeviceFragment, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(DeviceFragment param1DeviceFragment, EditText param1EditText, DeviceListBean.DataBean param1DataBean, CustomDialog param1CustomDialog, View param1View) {
      param1DeviceFragment.customEquipmentName(param1EditText.getText().toString(), String.valueOf(param1DataBean.id));
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceListBean.DataBean dataBean = this.$item;
      DeviceFragment deviceFragment = DeviceFragment.this;
      EditText editText = (EditText)param1View.findViewById(R.id.et_content);
      editText.setText(dataBean.remarks);
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new DeviceFragment$DeviceAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceFragment$DeviceAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda1(deviceFragment, editText, dataBean, param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$3$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment$DeviceAdapter$onBindViewHolder$3$1 extends OnBindView<CustomDialog> {
    final DeviceListBean.DataBean $item;
    
    final DeviceFragment this$0;
    
    DeviceFragment$DeviceAdapter$onBindViewHolder$3$1(DeviceListBean.DataBean param1DataBean, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, DeviceFragment param1DeviceFragment, DeviceListBean.DataBean param1DataBean, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      String str = param1DataBean.snNumber;
      Intrinsics.checkNotNullExpressionValue(str, "snNumber");
      param1DeviceFragment.relieveEquipment(str);
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceFragment deviceFragment = DeviceFragment.this;
      DeviceListBean.DataBean dataBean = this.$item;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(deviceFragment.getString(R.string.unbinding_device_hint));
      textView.setGravity(17);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceFragment$DeviceAdapter$onBindViewHolder$3$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceFragment$DeviceAdapter$onBindViewHolder$3$1$$ExternalSyntheticLambda1(param1CustomDialog, deviceFragment, dataBean));
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter$onBindViewHolder$3$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onDismiss", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment$DeviceAdapter$onBindViewHolder$3$2 extends DialogLifecycleCallback<CustomDialog> {
    final ItemDeviceBinding $itemView;
    
    DeviceFragment$DeviceAdapter$onBindViewHolder$3$2(ItemDeviceBinding param1ItemDeviceBinding) {}
    
    public void onDismiss(CustomDialog param1CustomDialog) {
      super.onDismiss((BaseDialog)param1CustomDialog);
      this.$itemView.swipeLayout.close(true);
    }
  }
  
  @Metadata(d1 = {"\0007\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\020\b\n\002\b\002\n\002\020\013\n\002\b\007*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\034\020\004\032\0020\0032\b\020\005\032\004\030\0010\0062\b\020\007\032\004\030\0010\bH\026J\"\020\t\032\0020\0032\006\020\005\032\0020\0062\b\020\n\032\004\030\0010\0132\006\020\f\032\0020\rH\026J,\020\016\032\0020\0032\006\020\017\032\0020\0202\b\020\021\032\004\030\0010\0062\b\020\n\032\004\030\0010\0132\006\020\f\032\0020\rH\026J\020\020\022\032\0020\0032\006\020\023\032\0020\020H\026J\022\020\024\032\0020\0032\b\020\005\032\004\030\0010\006H\026J\022\020\025\032\0020\0032\b\020\026\032\004\030\0010\006H\026¨\006\027"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment$connectDevice$1", "Lcom/clj/fastble/callback/BleScanAndConnectCallback;", "onStartConnect", "", "onConnectFail", "bleDevice", "Lcom/clj/fastble/data/BleDevice;", "exception", "Lcom/clj/fastble/exception/BleException;", "onConnectSuccess", "gatt", "Landroid/bluetooth/BluetoothGatt;", "status", "", "onDisConnected", "isActiveDisConnected", "", "device", "onScanStarted", "success", "onScanning", "onScanFinished", "scanResult", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment$connectDevice$1 extends BleScanAndConnectCallback {
    final DeviceListBean.DataBean $item;
    
    final DeviceFragment this$0;
    
    DeviceFragment$connectDevice$1(DeviceListBean.DataBean param1DataBean) {}
    
    public void onConnectFail(BleDevice param1BleDevice, BleException param1BleException) {
      WaitDialog.dismiss();
      DeviceFragment.this.showConnectFailDialog();
    }
    
    public void onConnectSuccess(BleDevice param1BleDevice, BluetoothGatt param1BluetoothGatt, int param1Int) {
      Intrinsics.checkNotNullParameter(param1BleDevice, "bleDevice");
      WaitDialog.dismiss();
      InstructChar.INSTANCE.setCHAR_DEVICE_ID(this.$item.deviceId);
      BleTool.INSTANCE.setMBleDevice(param1BleDevice);
      BleTool.INSTANCE.setBind(true);
      boolean bool = this.$item.needUpdate.booleanValue();
      param1BluetoothGatt = null;
      if (bool) {
        BluetoothGatt bluetoothGatt;
        DeviceFragment deviceFragment = DeviceFragment.this;
        Intent intent2 = new Intent(DeviceFragment.this.requireContext(), RDUpdateInfoActivity.class);
        DeviceUpdateBean deviceUpdateBean2 = DeviceFragment.this.deviceUpdateBean;
        DeviceUpdateBean deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        intent2 = intent2.putExtra("updateType", deviceUpdateBean1.getUpdateType());
        deviceUpdateBean2 = DeviceFragment.this.deviceUpdateBean;
        deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        intent2 = intent2.putExtra("updateContent", deviceUpdateBean1.getUpdateContent());
        deviceUpdateBean2 = DeviceFragment.this.deviceUpdateBean;
        deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        intent2 = intent2.putExtra("downUrl", deviceUpdateBean1.getDownUrl());
        deviceUpdateBean2 = DeviceFragment.this.deviceUpdateBean;
        deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        intent2 = intent2.putExtra("oldVersion", deviceUpdateBean1.getOldVersion());
        deviceUpdateBean2 = DeviceFragment.this.deviceUpdateBean;
        deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        intent2 = intent2.putExtra("newVersion", deviceUpdateBean1.getNewVersion());
        deviceUpdateBean2 = DeviceFragment.this.deviceUpdateBean;
        deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        Intent intent1 = intent2.putExtra("childVersion", deviceUpdateBean1.getChildVersion());
        deviceUpdateBean1 = DeviceFragment.this.deviceUpdateBean;
        if (deviceUpdateBean1 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          bluetoothGatt = param1BluetoothGatt;
        } 
        deviceFragment.startActivity(intent1.putExtra("upgradeCategory", bluetoothGatt.getUpgradeCategory()).putExtra("isFromHome", true));
      } else {
        String str = this.$item.snNumber;
        Intrinsics.checkNotNullExpressionValue(str, "snNumber");
        if (!StringsKt.contains$default(str, "LTOED2601", false, 2, null)) {
          str = this.$item.snNumber;
          Intrinsics.checkNotNullExpressionValue(str, "snNumber");
          if (StringsKt.contains$default(str, "LTOED00", false, 2, null))
            DeviceFragment.this.startActivity((new Intent(DeviceFragment.this.requireContext(), Detail2601Activity.class)).putExtra("needBinding", false).putExtra("dmId", String.valueOf(this.$item.dmId)).putExtra("dbcId", DeviceFragment.this.dbcId).putExtra("model", this.$item.model).putExtra("defaultGear", DeviceFragment.this.defaultGear).putExtra("bikeGear", DeviceFragment.this.bikeGear)); 
          str = this.$item.snNumber;
          Intrinsics.checkNotNullExpressionValue(str, "snNumber");
          if (StringsKt.contains$default(str, "LTOED2606", false, 2, null)) {
            DeviceFragment.this.startActivity((new Intent(DeviceFragment.this.requireContext(), Detail2606Activity.class)).putExtra("needBinding", false).putExtra("dmId", String.valueOf(this.$item.dmId)).putExtra("dbcId", DeviceFragment.this.dbcId).putExtra("model", this.$item.model).putExtra("defaultGear", DeviceFragment.this.defaultGear).putExtra("bikeGear", DeviceFragment.this.bikeGear));
          } else {
            str = this.$item.snNumber;
            Intrinsics.checkNotNullExpressionValue(str, "snNumber");
            if (!StringsKt.contains$default(str, "2501", false, 2, null)) {
              str = this.$item.snNumber;
              Intrinsics.checkNotNullExpressionValue(str, "snNumber");
              if (!StringsKt.contains$default(str, "2503", false, 2, null)) {
                str = this.$item.snNumber;
                Intrinsics.checkNotNullExpressionValue(str, "snNumber");
                if (StringsKt.contains$default(str, "2504", false, 2, null)) {
                  str = this.$item.snNumber;
                  Intrinsics.checkNotNullExpressionValue(str, "snNumber");
                } 
                str = this.$item.snNumber;
                Intrinsics.checkNotNullExpressionValue(str, "snNumber");
                if (StringsKt.contains$default(str, "LTOED2201", false, 2, null)) {
                  DeviceFragment.this.startActivity((new Intent(DeviceFragment.this.requireContext(), Detail2201Activity.class)).putExtra("needBinding", false).putExtra("model", this.$item.model).putExtra("password", this.$item.password).putExtra("title", this.$item.snNumber));
                } else {
                  str = this.$item.snNumber;
                  Intrinsics.checkNotNullExpressionValue(str, "snNumber");
                  if (StringsKt.contains$default(str, "LTOED2202", false, 2, null)) {
                    DeviceFragment.this.startActivity((new Intent(DeviceFragment.this.requireContext(), Detail2202Activity.class)).putExtra("needBinding", false).putExtra("model", this.$item.model).putExtra("password", this.$item.password).putExtra("title", this.$item.snNumber));
                  } else {
                    str = this.$item.snNumber;
                    Intrinsics.checkNotNullExpressionValue(str, "snNumber");
                    if (StringsKt.contains$default(str, "LTOED7402", false, 2, null))
                      DeviceFragment.this.startActivity((new Intent(DeviceFragment.this.requireContext(), Detail7402Activity.class)).putExtra("needBinding", false).putExtra("model", this.$item.model).putExtra("password", this.$item.password).putExtra("title", this.$item.snNumber)); 
                  } 
                } 
                return;
              } 
            } 
            str = this.$item.snNumber;
            Intrinsics.checkNotNullExpressionValue(str, "snNumber");
          } 
          return;
        } 
        DeviceFragment.this.startActivity((new Intent(DeviceFragment.this.requireContext(), Detail2601Activity.class)).putExtra("needBinding", false).putExtra("dmId", String.valueOf(this.$item.dmId)).putExtra("dbcId", DeviceFragment.this.dbcId).putExtra("model", this.$item.model).putExtra("defaultGear", DeviceFragment.this.defaultGear).putExtra("bikeGear", DeviceFragment.this.bikeGear));
      } 
    }
    
    public void onDisConnected(boolean param1Boolean, BleDevice param1BleDevice, BluetoothGatt param1BluetoothGatt, int param1Int) {
      WaitDialog.dismiss();
      BleTool.INSTANCE.setMBleDevice(null);
      if (param1Boolean) {
        DeviceFragment deviceFragment = DeviceFragment.this;
        Fragment fragment = (Fragment)deviceFragment;
        String str = deviceFragment.getString(R.string.device_disconnected);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(fragment, str);
      } else if (!MyApplication.Companion.getDefault().getIsdfuing()) {
        DeviceFragment deviceFragment = DeviceFragment.this;
        Fragment fragment = (Fragment)deviceFragment;
        String str = deviceFragment.getString(R.string.device_disconnected_1);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(fragment, str);
        Context context = DeviceFragment.this.requireContext();
        Intrinsics.checkNotNullExpressionValue(context, "requireContext(...)");
        ExtensionsKt.startActivity(context, MainActivity.class);
      } 
    }
    
    public void onScanFinished(BleDevice param1BleDevice) {
      if (param1BleDevice == null) {
        WaitDialog.dismiss();
        DeviceFragment.this.showConnectFailDialog();
      } 
    }
    
    public void onScanStarted(boolean param1Boolean) {
      WaitDialog.show(DeviceFragment.this.getString(R.string.connecting));
    }
    
    public void onScanning(BleDevice param1BleDevice) {}
    
    public void onStartConnect() {}
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment$customEquipmentName$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment$customEquipmentName$1 extends RxSubscriber<BaseBean> {
    final DeviceFragment this$0;
    
    DeviceFragment$customEquipmentName$1(Context param1Context) {
      super(param1Context, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        Fragment fragment;
        DeviceFragment deviceFragment = DeviceFragment.this;
        int i = param1BaseBean.code;
        if (i != 200) {
          Fragment fragment1;
          String str;
          if (i != 202) {
            fragment1 = (Fragment)deviceFragment;
            str = deviceFragment.getString(R.string.fail);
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
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment$getEquipmentList$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/DeviceListBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment$getEquipmentList$1 extends RxSubscriber<DeviceListBean> {
    final DeviceFragment this$0;
    
    DeviceFragment$getEquipmentList$1(Context param1Context) {
      super(param1Context, false);
    }
    
    protected void _onError(String param1String) {
      ViewBinding viewBinding = DeviceFragment.this.getBinding();
      Intrinsics.checkNotNull(viewBinding);
      ((FragDeviceBinding)viewBinding).refreshLayout.finishRefresh(false);
    }
    
    protected void _onNext(DeviceListBean param1DeviceListBean) {
      if (param1DeviceListBean != null) {
        DeviceFragment deviceFragment = DeviceFragment.this;
        ViewBinding viewBinding = deviceFragment.getBinding();
        Intrinsics.checkNotNull(viewBinding);
        ((FragDeviceBinding)viewBinding).refreshLayout.finishRefresh();
        if (param1DeviceListBean.code == 200) {
          DeviceFragment.DeviceAdapter deviceAdapter;
          List<DeviceListBean.DataBean> list = param1DeviceListBean.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          if (!list.isEmpty()) {
            DeviceFragment.DeviceAdapter deviceAdapter1 = deviceFragment.equipmentAdapter;
            deviceAdapter = deviceAdapter1;
            if (deviceAdapter1 == null) {
              Intrinsics.throwUninitializedPropertyAccessException("equipmentAdapter");
              deviceAdapter = null;
            } 
            deviceAdapter.submitList(param1DeviceListBean.data);
          } else {
            deviceAdapter.clearAdapter();
            ViewBinding viewBinding1 = deviceAdapter.getBinding();
            Intrinsics.checkNotNull(viewBinding1);
            ((FragDeviceBinding)viewBinding1).fragDeviceCl.setBackgroundResource(R.drawable.none_device_bg);
          } 
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment$getSoftRollTwoVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment$getSoftRollTwoVersion$1 extends RxSubscriber<SoftRollTwoVersionBean> {
    final String $oldVersion;
    
    final DeviceFragment this$0;
    
    DeviceFragment$getSoftRollTwoVersion$1(String param1String, Context param1Context) {
      super(param1Context, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(SoftRollTwoVersionBean param1SoftRollTwoVersionBean) {
      if (param1SoftRollTwoVersionBean != null) {
        DeviceFragment deviceFragment = DeviceFragment.this;
        String str = this.$oldVersion;
        Integer integer = param1SoftRollTwoVersionBean.code;
        if (integer != null && integer.intValue() == 200 && param1SoftRollTwoVersionBean.data != null) {
          String str1 = param1SoftRollTwoVersionBean.data.content;
          String str2 = param1SoftRollTwoVersionBean.data.downUrl;
          Integer integer2 = param1SoftRollTwoVersionBean.data.updateType;
          Intrinsics.checkNotNullExpressionValue(integer2, "updateType");
          int i = integer2.intValue();
          String str4 = param1SoftRollTwoVersionBean.data.version;
          String str3 = param1SoftRollTwoVersionBean.data.childVersion;
          Integer integer1 = param1SoftRollTwoVersionBean.data.upgradeCategory;
          Intrinsics.checkNotNullExpressionValue(integer1, "upgradeCategory");
          deviceFragment.deviceUpdateBean = new DeviceUpdateBean(str1, str2, i, str, str4, str3, integer1.intValue());
          deviceFragment.hasBlePermission();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment$getSoftRollVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment$getSoftRollVersion$1 extends RxSubscriber<DeviceCheckUpdateBean> {
    final String $srVersion;
    
    final DeviceFragment this$0;
    
    DeviceFragment$getSoftRollVersion$1(String param1String, Context param1Context) {
      super(param1Context, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DeviceCheckUpdateBean param1DeviceCheckUpdateBean) {
      if (param1DeviceCheckUpdateBean != null) {
        DeviceFragment deviceFragment = DeviceFragment.this;
        String str = this.$srVersion;
        if (param1DeviceCheckUpdateBean.code == 200 && param1DeviceCheckUpdateBean.data != null) {
          deviceFragment.deviceUpdateBean = new DeviceUpdateBean(param1DeviceCheckUpdateBean.data.content, param1DeviceCheckUpdateBean.data.downUrl, param1DeviceCheckUpdateBean.data.updateType, str, param1DeviceCheckUpdateBean.data.version);
          deviceFragment.hasBlePermission();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment$relieveEquipment$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment$relieveEquipment$1 extends RxSubscriber<BaseBean> {
    final DeviceFragment this$0;
    
    DeviceFragment$relieveEquipment$1(Context param1Context) {
      super(param1Context, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        Fragment fragment;
        DeviceFragment deviceFragment = DeviceFragment.this;
        int i = param1BaseBean.code;
        if (i != 200) {
          Fragment fragment1;
          String str;
          if (i != 202) {
            fragment1 = (Fragment)deviceFragment;
            str = deviceFragment.getString(R.string.unbinding_the_device_failed);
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
  static final class DeviceFragment$searchDefaultGearDataAndConnectBle$1<T> implements Consumer {
    final DeviceFragment this$0;
    
    public final void accept(List<GearDataListBean.DataBean> param1List) {
      Intrinsics.checkNotNullParameter(param1List, "data");
      boolean bool = param1List.isEmpty();
      String str = "";
      if (bool) {
        DeviceFragment.this.defaultGear = "";
        DeviceFragment.this.bikeGear = 0;
      } else {
        DeviceFragment deviceFragment = DeviceFragment.this;
        String str1 = ((GearDataListBean.DataBean)param1List.get(0)).value;
        if (str1 != null)
          str = str1; 
        deviceFragment.defaultGear = str;
        DeviceFragment.this.bikeGear = ((GearDataListBean.DataBean)param1List.get(0)).gear;
      } 
      if (DeviceFragment.this.isAdded()) {
        DeviceFragment deviceFragment = DeviceFragment.this;
        DeviceListBean.DataBean dataBean2 = deviceFragment.deviceBean;
        DeviceListBean.DataBean dataBean1 = dataBean2;
        if (dataBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceBean");
          dataBean1 = null;
        } 
        deviceFragment.connectDevice(dataBean1);
      } 
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment$showConnectFailDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment$showConnectFailDialog$1 extends OnBindView<CustomDialog> {
    final DeviceFragment this$0;
    
    DeviceFragment$showConnectFailDialog$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceFragment deviceFragment = DeviceFragment.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(deviceFragment.getString(R.string.connect_fail));
      textView.setGravity(17);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceFragment$showConnectFailDialog$1$$ExternalSyntheticLambda0(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/DeviceFragment$showDeviceUpdateDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceFragment$showDeviceUpdateDialog$1 extends OnBindView<CustomDialog> {
    final boolean $isForceUpdate;
    
    final DeviceListBean.DataBean $item;
    
    final DeviceFragment this$0;
    
    DeviceFragment$showDeviceUpdateDialog$1(DeviceFragment param1DeviceFragment, DeviceListBean.DataBean param1DataBean, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(DeviceFragment param1DeviceFragment, CustomDialog param1CustomDialog, View param1View) {
      param1DeviceFragment.hasBlePermission();
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, DeviceListBean.DataBean param1DataBean, DeviceFragment param1DeviceFragment, View param1View) {
      String str2;
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      BleTool bleTool = BleTool.INSTANCE;
      DeviceType.Companion companion1 = DeviceType.Companion;
      String str3 = param1DataBean.code;
      Intrinsics.checkNotNullExpressionValue(str3, "code");
      bleTool.setDeviceType(DeviceType.Companion.getType$default(companion1, str3, null, 2, null));
      param1DataBean.needUpdate = Boolean.valueOf(true);
      DeviceType.Companion companion2 = DeviceType.Companion;
      String str1 = param1DataBean.code;
      Intrinsics.checkNotNullExpressionValue(str1, "code");
      if (DeviceType.Companion.getType$default(companion2, str1, null, 2, null) == DeviceType.TYPE_2202) {
        str1 = param1DataBean.snNumber;
        Intrinsics.checkNotNullExpressionValue(str1, "snNumber");
        str2 = param1DataBean.version;
        Intrinsics.checkNotNullExpressionValue(str2, "version");
        param1DeviceFragment.getSoftRollTwoVersion(str1, str2);
      } else {
        str1 = ((DeviceListBean.DataBean)str2).snNumber;
        Intrinsics.checkNotNullExpressionValue(str1, "snNumber");
        str2 = ((DeviceListBean.DataBean)str2).version;
        Intrinsics.checkNotNullExpressionValue(str2, "version");
        param1DeviceFragment.getSoftRollVersion(str1, str2);
      } 
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      boolean bool = this.$isForceUpdate;
      DeviceFragment deviceFragment = DeviceFragment.this;
      DeviceListBean.DataBean dataBean = this.$item;
      TextView textView = (TextView)param1View.findViewById(R.id.tv_cancel);
      if (bool)
        textView.setVisibility(8); 
      textView.setOnClickListener(new DeviceFragment$showDeviceUpdateDialog$1$$ExternalSyntheticLambda0(deviceFragment, param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.tv_update)).setOnClickListener(new DeviceFragment$showDeviceUpdateDialog$1$$ExternalSyntheticLambda1(param1CustomDialog, dataBean, deviceFragment));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\DeviceFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */