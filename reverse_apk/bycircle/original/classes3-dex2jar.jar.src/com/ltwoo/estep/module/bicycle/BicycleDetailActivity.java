package com.ltwoo.estep.module.bicycle;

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
import androidx.recyclerview.widget.RecyclerView;
import com.blankj.utilcode.util.ClickUtils;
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
import com.kongzue.dialogx.interfaces.BaseDialog;
import com.kongzue.dialogx.interfaces.DialogLifecycleCallback;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.ApiService;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.app.MyApplication;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.ble.BleDefinedUUIDs;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.ActBicycleDetailBinding;
import com.ltwoo.estep.databinding.ItemBicycleDeviceBinding;
import com.ltwoo.estep.db.GearDataDao;
import com.ltwoo.estep.module.device.DeviceListBean;
import com.ltwoo.estep.module.device.DeviceUpdateBean;
import com.ltwoo.estep.module.device.detail_2201.Detail2201Activity;
import com.ltwoo.estep.module.device.detail_2202.Detail2202Activity;
import com.ltwoo.estep.module.device.detail_2202.SoftRollTwoVersionBean;
import com.ltwoo.estep.module.device.detail_2601.Detail2601Activity;
import com.ltwoo.estep.module.device.detail_2601.manage.DeviceCheckUpdateBean;
import com.ltwoo.estep.module.device.detail_2606.Detail2606Activity;
import com.ltwoo.estep.module.device.detail_7402.Detail7402Activity;
import com.ltwoo.estep.module.dfu.RDUpdateInfoActivity;
import com.ltwoo.estep.module.main.GearDataListBean;
import com.ltwoo.estep.module.main.MainActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.functions.Consumer;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.HashMap;
import java.util.List;
import java.util.UUID;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

@Metadata(d1 = {"\000P\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\016\n\000\n\002\020\b\n\000\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\002\n\002\020\002\n\002\b\005\n\002\020\t\n\002\b\f\n\002\020\013\n\002\b\b\030\0002\b\022\004\022\0020\0020\001:\001/B\007¢\006\004\b\003\020\004J\b\020\024\032\0020\025H\002J\b\020\026\032\0020\025H\026J\b\020\027\032\0020\025H\026J\b\020\030\032\0020\025H\026J\b\020\031\032\0020\025H\002J\026\020 \032\0020\0252\006\020!\032\0020\n2\006\020\"\032\0020\nJ\016\020#\032\0020\0252\006\020$\032\0020\006J\006\020%\032\0020\025J\030\020&\032\0020\0252\006\020$\032\0020\0062\006\020'\032\0020(H\002J\030\020)\032\0020\0252\006\020*\032\0020\n2\006\020+\032\0020\nH\002J\030\020,\032\0020\0252\006\020*\032\0020\n2\006\020-\032\0020\nH\002J\b\020.\032\0020\025H\002R\016\020\005\032\0020\006X.¢\006\002\n\000R\016\020\007\032\0020\bX.¢\006\002\n\000R\016\020\t\032\0020\nX\016¢\006\002\n\000R\016\020\013\032\0020\fX\016¢\006\002\n\000R\034\020\r\032\020\022\f\022\n \017*\004\030\0010\n0\n0\016X\004¢\006\002\n\000R\034\020\020\032\020\022\f\022\n \017*\004\030\0010\n0\n0\016X\004¢\006\002\n\000R\034\020\021\032\020\022\f\022\n \017*\004\030\0010\0220\0220\016X\004¢\006\002\n\000R\034\020\023\032\020\022\f\022\n \017*\004\030\0010\n0\n0\016X\004¢\006\002\n\000R\032\020\032\032\0020\033X\016¢\006\016\n\000\032\004\b\034\020\035\"\004\b\036\020\037¨\0060"}, d2 = {"Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;", "<init>", "()V", "deviceBean", "Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;", "deviceUpdateBean", "Lcom/ltwoo/estep/module/device/DeviceUpdateBean;", "defaultGear", "", "bikeGear", "", "requestBluetoothConnect", "Landroidx/activity/result/ActivityResultLauncher;", "kotlin.jvm.PlatformType", "requestBluetoothScan", "enableBluetooth", "Landroid/content/Intent;", "requestLocation", "searchDefaultGearDataAndConnectBle", "", "initData", "initView", "initListener", "getBikeList", "disConnectBleTime", "", "getDisConnectBleTime", "()J", "setDisConnectBleTime", "(J)V", "removeEquipment", "eId", "bicycleTagId", "connectDevice", "item", "showConnectFailDialog", "showDeviceUpdateDialog", "isForceUpdate", "", "getSoftRollVersion", "snNumber", "srVersion", "getSoftRollTwoVersion", "oldVersion", "hasBlePermission", "DeviceAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class BicycleDetailActivity extends BaseBindingActivity<ActBicycleDetailBinding> {
  private int bikeGear;
  
  private String defaultGear = "";
  
  private DeviceListBean.DataBean deviceBean;
  
  private DeviceUpdateBean deviceUpdateBean;
  
  private long disConnectBleTime;
  
  private final ActivityResultLauncher<Intent> enableBluetooth;
  
  private final ActivityResultLauncher<String> requestBluetoothConnect;
  
  private final ActivityResultLauncher<String> requestBluetoothScan;
  
  private final ActivityResultLauncher<String> requestLocation;
  
  public BicycleDetailActivity() {
    ActivityResultLauncher<String> activityResultLauncher = registerForActivityResult((ActivityResultContract)new ActivityResultContracts.RequestPermission(), new BicycleDetailActivity$$ExternalSyntheticLambda0(this));
    Intrinsics.checkNotNullExpressionValue(activityResultLauncher, "registerForActivityResult(...)");
    this.requestBluetoothConnect = activityResultLauncher;
    activityResultLauncher = registerForActivityResult((ActivityResultContract)new ActivityResultContracts.RequestPermission(), new BicycleDetailActivity$$ExternalSyntheticLambda1(this));
    Intrinsics.checkNotNullExpressionValue(activityResultLauncher, "registerForActivityResult(...)");
    this.requestBluetoothScan = activityResultLauncher;
    activityResultLauncher = registerForActivityResult((ActivityResultContract)new ActivityResultContracts.StartActivityForResult(), new BicycleDetailActivity$$ExternalSyntheticLambda2(this));
    Intrinsics.checkNotNullExpressionValue(activityResultLauncher, "registerForActivityResult(...)");
    this.enableBluetooth = (ActivityResultLauncher)activityResultLauncher;
    activityResultLauncher = registerForActivityResult((ActivityResultContract)new ActivityResultContracts.RequestPermission(), new BicycleDetailActivity$$ExternalSyntheticLambda3(this));
    Intrinsics.checkNotNullExpressionValue(activityResultLauncher, "registerForActivityResult(...)");
    this.requestLocation = activityResultLauncher;
  }
  
  private static final void enableBluetooth$lambda$2(BicycleDetailActivity paramBicycleDetailActivity, ActivityResult paramActivityResult) {
    if (paramActivityResult.getResultCode() == -1) {
      if (ExtensionsKt.isAndroid12()) {
        if (!ExtensionsKt.hasPermission((Context)paramBicycleDetailActivity, "android.permission.BLUETOOTH_SCAN")) {
          paramBicycleDetailActivity.requestBluetoothScan.launch("android.permission.BLUETOOTH_SCAN");
        } else {
          paramBicycleDetailActivity.searchDefaultGearDataAndConnectBle();
        } 
      } else if (!ExtensionsKt.hasPermission((Context)paramBicycleDetailActivity, "android.permission.ACCESS_FINE_LOCATION")) {
        paramBicycleDetailActivity.requestLocation.launch("android.permission.ACCESS_FINE_LOCATION");
      } else {
        paramBicycleDetailActivity.searchDefaultGearDataAndConnectBle();
      } 
    } else {
      Context context = (Context)paramBicycleDetailActivity;
      String str = paramBicycleDetailActivity.getString(R.string.enable_bluetooth_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
    } 
  }
  
  private final void getBikeList() {
    ApiService apiService = RetrofitManager.INSTANCE.getService();
    String str = getIntent().getStringExtra("bicycleId");
    Intrinsics.checkNotNull(str);
    apiService.getBicycleTagById(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("id", str) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new BicycleDetailActivity$getBikeList$1());
  }
  
  private final void getSoftRollTwoVersion(String paramString1, String paramString2) {
    RetrofitManager.INSTANCE.getService().getSoftRollTwoVersion(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", paramString1) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new BicycleDetailActivity$getSoftRollTwoVersion$1(paramString2));
  }
  
  private final void getSoftRollVersion(String paramString1, String paramString2) {
    RetrofitManager.INSTANCE.getService().getSoftRollVersion(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", paramString1), TuplesKt.to("srVersion", paramString2) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new BicycleDetailActivity$getSoftRollVersion$1(paramString2));
  }
  
  private final void hasBlePermission() {
    Context context = (Context)this;
    if (ExtensionsKt.isLocServiceEnable(context)) {
      if (ExtensionsKt.isAndroid12()) {
        if (ExtensionsKt.hasPermission(context, "android.permission.BLUETOOTH_CONNECT")) {
          this.enableBluetooth.launch(new Intent("android.bluetooth.adapter.action.REQUEST_ENABLE"));
        } else {
          this.requestBluetoothConnect.launch("android.permission.BLUETOOTH_CONNECT");
        } 
      } else {
        this.enableBluetooth.launch(new Intent("android.bluetooth.adapter.action.REQUEST_ENABLE"));
      } 
    } else {
      String str = getString(R.string.open_the_location_service);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
    } 
  }
  
  private static final void initListener$lambda$4(BicycleDetailActivity paramBicycleDetailActivity, View paramView) {
    paramBicycleDetailActivity.finish();
  }
  
  private static final void requestBluetoothConnect$lambda$0(BicycleDetailActivity paramBicycleDetailActivity, Boolean paramBoolean) {
    if (paramBoolean.booleanValue()) {
      paramBicycleDetailActivity.enableBluetooth.launch(new Intent("android.bluetooth.adapter.action.REQUEST_ENABLE"));
    } else {
      Context context = (Context)paramBicycleDetailActivity;
      String str = paramBicycleDetailActivity.getString(R.string.android_12_ble_permission_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
    } 
  }
  
  private static final void requestBluetoothScan$lambda$1(BicycleDetailActivity paramBicycleDetailActivity, Boolean paramBoolean) {
    if (paramBoolean.booleanValue()) {
      if (!ExtensionsKt.hasPermission((Context)paramBicycleDetailActivity, "android.permission.ACCESS_FINE_LOCATION")) {
        paramBicycleDetailActivity.requestLocation.launch("android.permission.ACCESS_FINE_LOCATION");
      } else {
        paramBicycleDetailActivity.searchDefaultGearDataAndConnectBle();
      } 
    } else {
      Context context = (Context)paramBicycleDetailActivity;
      String str = paramBicycleDetailActivity.getString(R.string.android_12_ble_permission_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
    } 
  }
  
  private static final void requestLocation$lambda$3(BicycleDetailActivity paramBicycleDetailActivity, Boolean paramBoolean) {
    if (paramBoolean.booleanValue()) {
      paramBicycleDetailActivity.searchDefaultGearDataAndConnectBle();
    } else {
      Context context = (Context)paramBicycleDetailActivity;
      String str = paramBicycleDetailActivity.getString(R.string.opening_location_permission);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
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
    gearDataDao.searchGearFromId(dataBean1.dmId).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new BicycleDetailActivity$searchDefaultGearDataAndConnectBle$1());
  }
  
  private final void showDeviceUpdateDialog(DeviceListBean.DataBean paramDataBean, boolean paramBoolean) {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new BicycleDetailActivity$showDeviceUpdateDialog$1(this, paramDataBean, R.layout.dialog_device_update_msg)).show();
  }
  
  public final void connectDevice(DeviceListBean.DataBean paramDataBean) {
    Intrinsics.checkNotNullParameter(paramDataBean, "item");
    BleScanRuleConfig bleScanRuleConfig = (new BleScanRuleConfig.Builder()).setServiceUuids(new UUID[] { BleDefinedUUIDs.Service.NORDIC_UART }).setDeviceName(false, new String[] { paramDataBean.snNumber }).setScanTimeOut(10000L).build();
    BleManager.getInstance().initScanRule(bleScanRuleConfig);
    BleManager.getInstance().scanAndConnect(new BicycleDetailActivity$connectDevice$1(paramDataBean));
  }
  
  public final long getDisConnectBleTime() {
    return this.disConnectBleTime;
  }
  
  public void initData() {
    ((ActBicycleDetailBinding)getBinding()).include.tvTitle.setText(getIntent().getStringExtra("title"));
  }
  
  public void initListener() {
    ((ActBicycleDetailBinding)getBinding()).include.ivBack.setOnClickListener(new BicycleDetailActivity$$ExternalSyntheticLambda4(this));
  }
  
  public void initView() {
    getBikeList();
  }
  
  public final void removeEquipment(String paramString1, String paramString2) {
    Intrinsics.checkNotNullParameter(paramString1, "eId");
    Intrinsics.checkNotNullParameter(paramString2, "bicycleTagId");
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    HashMap<Object, Object> hashMap2 = hashMap1;
    hashMap2.put("eId", paramString1);
    hashMap2.put("bicycleTagId", paramString2);
    RetrofitManager.INSTANCE.getService().removeEquipment(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new BicycleDetailActivity$removeEquipment$1());
  }
  
  public final void setDisConnectBleTime(long paramLong) {
    this.disConnectBleTime = paramLong;
  }
  
  public final void showConnectFailDialog() {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new BicycleDetailActivity$showConnectFailDialog$1(R.layout.dialog_tip_2)).show();
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;", "Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$VH;", "Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class DeviceAdapter extends BaseQuickAdapter<DeviceListBean.DataBean, DeviceAdapter.VH> {
    final BicycleDetailActivity this$0;
    
    public DeviceAdapter(List<DeviceListBean.DataBean> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(BicycleDetailActivity param1BicycleDetailActivity, DeviceListBean.DataBean param1DataBean, View param1View) {
      if (AppConfig.INSTANCE.getSysTime() - param1BicycleDetailActivity.getDisConnectBleTime() >= 2500L) {
        param1BicycleDetailActivity.deviceBean = param1DataBean;
        int i = param1DataBean.updateType;
        if (i != 0) {
          if (i != 1) {
            if (i == 2) {
              param1DataBean.needUpdate = Boolean.valueOf(true);
              param1BicycleDetailActivity.showDeviceUpdateDialog(param1DataBean, true);
            } 
          } else {
            param1BicycleDetailActivity.showDeviceUpdateDialog(param1DataBean, false);
          } 
        } else {
          param1BicycleDetailActivity.hasBlePermission();
        } 
      } 
    }
    
    private static final void onBindViewHolder$lambda$1(BicycleDetailActivity param1BicycleDetailActivity, DeviceListBean.DataBean param1DataBean, ItemBicycleDeviceBinding param1ItemBicycleDeviceBinding, View param1View) {
      CustomDialog.build().setMaskColor(param1BicycleDetailActivity.getColor(R.color.dialogMaskColor)).setCustomView(new BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1(param1DataBean, R.layout.dialog_tip)).setDialogLifecycleCallback(new BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$2(param1ItemBicycleDeviceBinding)).show();
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, DeviceListBean.DataBean param1DataBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemBicycleDeviceBinding itemBicycleDeviceBinding = param1VH.getBinding();
      TextView textView = itemBicycleDeviceBinding.itemName;
      Intrinsics.checkNotNull(param1DataBean);
      String str = param1DataBean.name;
      if (str == null)
        str = ""; 
      textView.setText(str);
      itemBicycleDeviceBinding.tvVersion.setText(param1DataBean.version);
      RequestManager requestManager = Glide.with(getContext());
      str = param1DataBean.img;
      Intrinsics.checkNotNullExpressionValue(str, "img");
      requestManager.load(ExtensionsKt.getNetImg(str)).into(itemBicycleDeviceBinding.itemImg);
      if (param1DataBean.updateType == 0) {
        itemBicycleDeviceBinding.ivNew.setVisibility(8);
      } else {
        itemBicycleDeviceBinding.ivNew.setVisibility(0);
      } 
      ClickUtils.applySingleDebouncing((View)itemBicycleDeviceBinding.itemDevice, 500L, new BicycleDetailActivity$DeviceAdapter$$ExternalSyntheticLambda0(BicycleDetailActivity.this, param1DataBean));
      ClickUtils.applySingleDebouncing((View)itemBicycleDeviceBinding.deleteLayout, 500L, new BicycleDetailActivity$DeviceAdapter$$ExternalSyntheticLambda1(BicycleDetailActivity.this, param1DataBean, itemBicycleDeviceBinding));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;", "<init>", "(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemBicycleDeviceBinding binding;
      
      final BicycleDetailActivity.DeviceAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemBicycleDeviceBinding param2ItemBicycleDeviceBinding) {
        super((View)param2ItemBicycleDeviceBinding.getRoot());
        this.binding = param2ItemBicycleDeviceBinding;
      }
      
      public final ItemBicycleDeviceBinding getBinding() {
        return this.binding;
      }
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1 extends OnBindView<CustomDialog> {
      final DeviceListBean.DataBean $item;
      
      final BicycleDetailActivity this$0;
      
      BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1(DeviceListBean.DataBean param2DataBean, int param2Int) {
        super(param2Int);
      }
      
      private static final void onBind$lambda$2$lambda$0(CustomDialog param2CustomDialog, View param2View) {
        Intrinsics.checkNotNull(param2CustomDialog);
        param2CustomDialog.dismiss();
      }
      
      private static final void onBind$lambda$2$lambda$1(CustomDialog param2CustomDialog, BicycleDetailActivity param2BicycleDetailActivity, DeviceListBean.DataBean param2DataBean, View param2View) {
        Intrinsics.checkNotNull(param2CustomDialog);
        param2CustomDialog.dismiss();
        int i = param2DataBean.id;
        String str = param2BicycleDetailActivity.getIntent().getStringExtra("bicycleId");
        Intrinsics.checkNotNull(str);
        param2BicycleDetailActivity.removeEquipment(String.valueOf(i), str);
      }
      
      public void onBind(CustomDialog param2CustomDialog, View param2View) {
        Intrinsics.checkNotNull(param2View);
        BicycleDetailActivity bicycleDetailActivity = BicycleDetailActivity.this;
        DeviceListBean.DataBean dataBean = this.$item;
        TextView textView = (TextView)param2View.findViewById(R.id.dialog_tip);
        textView.setText(bicycleDetailActivity.getString(R.string.unbinding_device_hint));
        textView.setGravity(17);
        ((ImageView)param2View.findViewById(R.id.iv_cancel)).setOnClickListener(new BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda0(param2CustomDialog));
        ((ImageView)param2View.findViewById(R.id.iv_confirm)).setOnClickListener(new BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda1(param2CustomDialog, bicycleDetailActivity, dataBean));
      }
    }
    
    @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onDismiss", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$2 extends DialogLifecycleCallback<CustomDialog> {
      final ItemBicycleDeviceBinding $itemView;
      
      BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$2(ItemBicycleDeviceBinding param2ItemBicycleDeviceBinding) {}
      
      public void onDismiss(CustomDialog param2CustomDialog) {
        super.onDismiss((BaseDialog)param2CustomDialog);
        this.$itemView.swipeLayout.close(true);
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;", "<init>", "(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemBicycleDeviceBinding binding;
    
    final BicycleDetailActivity.DeviceAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemBicycleDeviceBinding param1ItemBicycleDeviceBinding) {
      super((View)param1ItemBicycleDeviceBinding.getRoot());
      this.binding = param1ItemBicycleDeviceBinding;
    }
    
    public final ItemBicycleDeviceBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1 extends OnBindView<CustomDialog> {
    final DeviceListBean.DataBean $item;
    
    final BicycleDetailActivity this$0;
    
    BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1(DeviceListBean.DataBean param1DataBean, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, BicycleDetailActivity param1BicycleDetailActivity, DeviceListBean.DataBean param1DataBean, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      int i = param1DataBean.id;
      String str = param1BicycleDetailActivity.getIntent().getStringExtra("bicycleId");
      Intrinsics.checkNotNull(str);
      param1BicycleDetailActivity.removeEquipment(String.valueOf(i), str);
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      BicycleDetailActivity bicycleDetailActivity = BicycleDetailActivity.this;
      DeviceListBean.DataBean dataBean = this.$item;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(bicycleDetailActivity.getString(R.string.unbinding_device_hint));
      textView.setGravity(17);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$1$$ExternalSyntheticLambda1(param1CustomDialog, bicycleDetailActivity, dataBean));
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onDismiss", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$2 extends DialogLifecycleCallback<CustomDialog> {
    final ItemBicycleDeviceBinding $itemView;
    
    BicycleDetailActivity$DeviceAdapter$onBindViewHolder$2$2(ItemBicycleDeviceBinding param1ItemBicycleDeviceBinding) {}
    
    public void onDismiss(CustomDialog param1CustomDialog) {
      super.onDismiss((BaseDialog)param1CustomDialog);
      this.$itemView.swipeLayout.close(true);
    }
  }
  
  @Metadata(d1 = {"\0007\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\020\b\n\002\b\002\n\002\020\013\n\002\b\007*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\034\020\004\032\0020\0032\b\020\005\032\004\030\0010\0062\b\020\007\032\004\030\0010\bH\026J\"\020\t\032\0020\0032\006\020\005\032\0020\0062\b\020\n\032\004\030\0010\0132\006\020\f\032\0020\rH\026J,\020\016\032\0020\0032\006\020\017\032\0020\0202\b\020\021\032\004\030\0010\0062\b\020\n\032\004\030\0010\0132\006\020\f\032\0020\rH\026J\020\020\022\032\0020\0032\006\020\023\032\0020\020H\026J\022\020\024\032\0020\0032\b\020\005\032\004\030\0010\006H\026J\022\020\025\032\0020\0032\b\020\026\032\004\030\0010\006H\026¨\006\027"}, d2 = {"com/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1", "Lcom/clj/fastble/callback/BleScanAndConnectCallback;", "onStartConnect", "", "onConnectFail", "bleDevice", "Lcom/clj/fastble/data/BleDevice;", "exception", "Lcom/clj/fastble/exception/BleException;", "onConnectSuccess", "gatt", "Landroid/bluetooth/BluetoothGatt;", "status", "", "onDisConnected", "isActiveDisConnected", "", "device", "onScanStarted", "success", "onScanning", "onScanFinished", "scanResult", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class BicycleDetailActivity$connectDevice$1 extends BleScanAndConnectCallback {
    final DeviceListBean.DataBean $item;
    
    final BicycleDetailActivity this$0;
    
    BicycleDetailActivity$connectDevice$1(DeviceListBean.DataBean param1DataBean) {}
    
    public void onConnectFail(BleDevice param1BleDevice, BleException param1BleException) {
      WaitDialog.dismiss();
      BicycleDetailActivity.this.showConnectFailDialog();
    }
    
    public void onConnectSuccess(BleDevice param1BleDevice, BluetoothGatt param1BluetoothGatt, int param1Int) {
      BluetoothGatt bluetoothGatt;
      Intrinsics.checkNotNullParameter(param1BleDevice, "bleDevice");
      WaitDialog.dismiss();
      InstructChar.INSTANCE.setCHAR_DEVICE_ID(this.$item.deviceId);
      BleTool.INSTANCE.setMBleDevice(param1BleDevice);
      BleTool.INSTANCE.setBind(true);
      boolean bool = this.$item.needUpdate.booleanValue();
      param1BluetoothGatt = null;
      if (bool) {
        BicycleDetailActivity bicycleDetailActivity = BicycleDetailActivity.this;
        Intent intent2 = new Intent((Context)BicycleDetailActivity.this, RDUpdateInfoActivity.class);
        DeviceUpdateBean deviceUpdateBean2 = BicycleDetailActivity.this.deviceUpdateBean;
        DeviceUpdateBean deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        intent2 = intent2.putExtra("updateType", deviceUpdateBean1.getUpdateType());
        deviceUpdateBean2 = BicycleDetailActivity.this.deviceUpdateBean;
        deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        intent2 = intent2.putExtra("updateContent", deviceUpdateBean1.getUpdateContent());
        deviceUpdateBean2 = BicycleDetailActivity.this.deviceUpdateBean;
        deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        intent2 = intent2.putExtra("downUrl", deviceUpdateBean1.getDownUrl());
        deviceUpdateBean2 = BicycleDetailActivity.this.deviceUpdateBean;
        deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        intent2 = intent2.putExtra("oldVersion", deviceUpdateBean1.getOldVersion());
        deviceUpdateBean2 = BicycleDetailActivity.this.deviceUpdateBean;
        deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        intent2 = intent2.putExtra("newVersion", deviceUpdateBean1.getNewVersion());
        deviceUpdateBean2 = BicycleDetailActivity.this.deviceUpdateBean;
        deviceUpdateBean1 = deviceUpdateBean2;
        if (deviceUpdateBean2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          deviceUpdateBean1 = null;
        } 
        Intent intent1 = intent2.putExtra("childVersion", deviceUpdateBean1.getChildVersion());
        deviceUpdateBean1 = BicycleDetailActivity.this.deviceUpdateBean;
        if (deviceUpdateBean1 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("deviceUpdateBean");
          bluetoothGatt = param1BluetoothGatt;
        } 
        bicycleDetailActivity.startActivity(intent1.putExtra("upgradeCategory", bluetoothGatt.getUpgradeCategory()).putExtra("isFromHome", true));
      } else {
        String str = this.$item.snNumber;
        Intrinsics.checkNotNullExpressionValue(str, "snNumber");
        if (!StringsKt.contains$default(str, "LTOED2601", false, 2, null)) {
          str = this.$item.snNumber;
          Intrinsics.checkNotNullExpressionValue(str, "snNumber");
          if (StringsKt.contains$default(str, "LTOED00", false, 2, null))
            BicycleDetailActivity.this.startActivity((new Intent((Context)BicycleDetailActivity.this, Detail2601Activity.class)).putExtra("needBinding", false).putExtra("dmId", String.valueOf(this.$item.dmId)).putExtra("dbcId", String.valueOf(this.$item.dbcId)).putExtra("model", this.$item.model).putExtra("defaultGear", BicycleDetailActivity.this.defaultGear).putExtra("bikeGear", BicycleDetailActivity.this.bikeGear)); 
          str = this.$item.snNumber;
          Intrinsics.checkNotNullExpressionValue(str, "snNumber");
          if (StringsKt.contains$default(str, "LTOED2606", false, 2, null)) {
            BicycleDetailActivity.this.startActivity((new Intent((Context)BicycleDetailActivity.this, Detail2606Activity.class)).putExtra("needBinding", false).putExtra("dmId", String.valueOf(this.$item.dmId)).putExtra("dbcId", String.valueOf(this.$item.dbcId)).putExtra("model", this.$item.model).putExtra("defaultGear", BicycleDetailActivity.this.defaultGear).putExtra("bikeGear", BicycleDetailActivity.this.bikeGear));
          } else {
            str = this.$item.snNumber;
            Intrinsics.checkNotNullExpressionValue(str, "snNumber");
            if (!StringsKt.contains$default(str, "2501", false, 2, null)) {
              str = bluetoothGatt.getName();
              Intrinsics.checkNotNullExpressionValue(str, "getName(...)");
              if (StringsKt.contains$default(str, "2503", false, 2, null)) {
                String str2 = bluetoothGatt.getName();
                Intrinsics.checkNotNullExpressionValue(str2, "getName(...)");
              } 
              str1 = this.$item.snNumber;
              Intrinsics.checkNotNullExpressionValue(str1, "snNumber");
              if (StringsKt.contains$default(str1, "LTOED2201", false, 2, null)) {
                BicycleDetailActivity.this.startActivity((new Intent((Context)BicycleDetailActivity.this, Detail2201Activity.class)).putExtra("needBinding", false).putExtra("model", this.$item.model).putExtra("password", this.$item.password).putExtra("title", this.$item.snNumber));
              } else {
                str1 = this.$item.snNumber;
                Intrinsics.checkNotNullExpressionValue(str1, "snNumber");
                if (StringsKt.contains$default(str1, "LTOED2202", false, 2, null)) {
                  BicycleDetailActivity.this.startActivity((new Intent((Context)BicycleDetailActivity.this, Detail2202Activity.class)).putExtra("needBinding", false).putExtra("model", this.$item.model).putExtra("password", this.$item.password).putExtra("title", this.$item.snNumber));
                } else {
                  str1 = this.$item.snNumber;
                  Intrinsics.checkNotNullExpressionValue(str1, "snNumber");
                  if (StringsKt.contains$default(str1, "LTOED7402", false, 2, null))
                    BicycleDetailActivity.this.startActivity((new Intent((Context)BicycleDetailActivity.this, Detail7402Activity.class)).putExtra("needBinding", false).putExtra("model", this.$item.model).putExtra("password", this.$item.password).putExtra("title", this.$item.snNumber)); 
                } 
              } 
              return;
            } 
            String str1 = str1.getName();
            Intrinsics.checkNotNullExpressionValue(str1, "getName(...)");
          } 
          return;
        } 
        BicycleDetailActivity.this.startActivity((new Intent((Context)BicycleDetailActivity.this, Detail2601Activity.class)).putExtra("needBinding", false).putExtra("dmId", String.valueOf(this.$item.dmId)).putExtra("dbcId", String.valueOf(this.$item.dbcId)).putExtra("model", this.$item.model).putExtra("defaultGear", BicycleDetailActivity.this.defaultGear).putExtra("bikeGear", BicycleDetailActivity.this.bikeGear));
      } 
    }
    
    public void onDisConnected(boolean param1Boolean, BleDevice param1BleDevice, BluetoothGatt param1BluetoothGatt, int param1Int) {
      WaitDialog.dismiss();
      BleTool.INSTANCE.setMBleDevice(null);
      if (param1Boolean) {
        BicycleDetailActivity bicycleDetailActivity = BicycleDetailActivity.this;
        Context context = (Context)bicycleDetailActivity;
        String str = bicycleDetailActivity.getString(R.string.device_disconnected);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(context, str);
      } else if (!MyApplication.Companion.getDefault().getIsdfuing()) {
        BicycleDetailActivity bicycleDetailActivity = BicycleDetailActivity.this;
        Context context = (Context)bicycleDetailActivity;
        String str = bicycleDetailActivity.getString(R.string.device_disconnected_1);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(context, str);
        ExtensionsKt.startActivity((Context)BicycleDetailActivity.this, MainActivity.class);
      } 
    }
    
    public void onScanFinished(BleDevice param1BleDevice) {
      if (param1BleDevice == null) {
        WaitDialog.dismiss();
        BicycleDetailActivity.this.showConnectFailDialog();
      } 
    }
    
    public void onScanStarted(boolean param1Boolean) {
      WaitDialog.show(BicycleDetailActivity.this.getString(R.string.connecting));
    }
    
    public void onScanning(BleDevice param1BleDevice) {}
    
    public void onStartConnect() {}
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/bicycle/BicycleDetailActivity$getBikeList$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/bicycle/BicycleDetailBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class BicycleDetailActivity$getBikeList$1 extends RxSubscriber<BicycleDetailBean> {
    final BicycleDetailActivity this$0;
    
    BicycleDetailActivity$getBikeList$1() {
      super((Context)param1BicycleDetailActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BicycleDetailBean param1BicycleDetailBean) {
      if (param1BicycleDetailBean != null) {
        BicycleDetailActivity bicycleDetailActivity = BicycleDetailActivity.this;
        if (param1BicycleDetailBean.code == 200) {
          RecyclerView recyclerView = (BicycleDetailActivity.access$getBinding(bicycleDetailActivity)).rvDevice;
          List<DeviceListBean.DataBean> list = param1BicycleDetailBean.data.equipmentViewList;
          Intrinsics.checkNotNullExpressionValue(list, "equipmentViewList");
          recyclerView.setAdapter((RecyclerView.Adapter)new BicycleDetailActivity.DeviceAdapter(list));
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/bicycle/BicycleDetailActivity$getSoftRollTwoVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class BicycleDetailActivity$getSoftRollTwoVersion$1 extends RxSubscriber<SoftRollTwoVersionBean> {
    final String $oldVersion;
    
    final BicycleDetailActivity this$0;
    
    BicycleDetailActivity$getSoftRollTwoVersion$1(String param1String) {
      super((Context)param1BicycleDetailActivity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(SoftRollTwoVersionBean param1SoftRollTwoVersionBean) {
      if (param1SoftRollTwoVersionBean != null) {
        BicycleDetailActivity bicycleDetailActivity = BicycleDetailActivity.this;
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
          bicycleDetailActivity.deviceUpdateBean = new DeviceUpdateBean(str1, str2, i, str, str4, str3, integer1.intValue());
          bicycleDetailActivity.hasBlePermission();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/bicycle/BicycleDetailActivity$getSoftRollVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class BicycleDetailActivity$getSoftRollVersion$1 extends RxSubscriber<DeviceCheckUpdateBean> {
    final String $srVersion;
    
    final BicycleDetailActivity this$0;
    
    BicycleDetailActivity$getSoftRollVersion$1(String param1String) {
      super((Context)param1BicycleDetailActivity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DeviceCheckUpdateBean param1DeviceCheckUpdateBean) {
      if (param1DeviceCheckUpdateBean != null) {
        BicycleDetailActivity bicycleDetailActivity = BicycleDetailActivity.this;
        String str = this.$srVersion;
        if (param1DeviceCheckUpdateBean.code == 200 && param1DeviceCheckUpdateBean.data != null) {
          bicycleDetailActivity.deviceUpdateBean = new DeviceUpdateBean(param1DeviceCheckUpdateBean.data.content, param1DeviceCheckUpdateBean.data.downUrl, param1DeviceCheckUpdateBean.data.updateType, str, param1DeviceCheckUpdateBean.data.version);
          bicycleDetailActivity.hasBlePermission();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/bicycle/BicycleDetailActivity$removeEquipment$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class BicycleDetailActivity$removeEquipment$1 extends RxSubscriber<BaseBean> {
    final BicycleDetailActivity this$0;
    
    BicycleDetailActivity$removeEquipment$1() {
      super((Context)param1BicycleDetailActivity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        Context context;
        BicycleDetailActivity bicycleDetailActivity = BicycleDetailActivity.this;
        int i = param1BaseBean.code;
        if (i != 200) {
          Context context1;
          String str;
          if (i != 202) {
            context1 = (Context)bicycleDetailActivity;
            str = bicycleDetailActivity.getString(R.string.unbinding_the_device_failed);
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
          String str = context.getString(R.string.unbinding_the_device_success);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context1, str);
          context.getBikeList();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
  static final class BicycleDetailActivity$searchDefaultGearDataAndConnectBle$1<T> implements Consumer {
    final BicycleDetailActivity this$0;
    
    public final void accept(List<GearDataListBean.DataBean> param1List) {
      Intrinsics.checkNotNullParameter(param1List, "data");
      boolean bool = param1List.isEmpty();
      String str = "";
      if (bool) {
        BicycleDetailActivity.this.defaultGear = "";
        BicycleDetailActivity.this.bikeGear = 0;
      } else {
        BicycleDetailActivity bicycleDetailActivity1 = BicycleDetailActivity.this;
        String str1 = ((GearDataListBean.DataBean)param1List.get(0)).value;
        if (str1 != null)
          str = str1; 
        bicycleDetailActivity1.defaultGear = str;
        BicycleDetailActivity.this.bikeGear = ((GearDataListBean.DataBean)param1List.get(0)).gear;
      } 
      BicycleDetailActivity bicycleDetailActivity = BicycleDetailActivity.this;
      DeviceListBean.DataBean dataBean2 = bicycleDetailActivity.deviceBean;
      DeviceListBean.DataBean dataBean1 = dataBean2;
      if (dataBean2 == null) {
        Intrinsics.throwUninitializedPropertyAccessException("deviceBean");
        dataBean1 = null;
      } 
      bicycleDetailActivity.connectDevice(dataBean1);
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/bicycle/BicycleDetailActivity$showConnectFailDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class BicycleDetailActivity$showConnectFailDialog$1 extends OnBindView<CustomDialog> {
    final BicycleDetailActivity this$0;
    
    BicycleDetailActivity$showConnectFailDialog$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      BicycleDetailActivity bicycleDetailActivity = BicycleDetailActivity.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(bicycleDetailActivity.getString(R.string.connect_fail));
      textView.setGravity(17);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new BicycleDetailActivity$showConnectFailDialog$1$$ExternalSyntheticLambda0(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class BicycleDetailActivity$showDeviceUpdateDialog$1 extends OnBindView<CustomDialog> {
    final boolean $isForceUpdate;
    
    final DeviceListBean.DataBean $item;
    
    final BicycleDetailActivity this$0;
    
    BicycleDetailActivity$showDeviceUpdateDialog$1(BicycleDetailActivity param1BicycleDetailActivity, DeviceListBean.DataBean param1DataBean, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(BicycleDetailActivity param1BicycleDetailActivity, CustomDialog param1CustomDialog, View param1View) {
      param1BicycleDetailActivity.hasBlePermission();
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, DeviceListBean.DataBean param1DataBean, BicycleDetailActivity param1BicycleDetailActivity, View param1View) {
      // Byte code:
      //   0: aload_0
      //   1: invokestatic checkNotNull : (Ljava/lang/Object;)V
      //   4: aload_0
      //   5: invokevirtual dismiss : ()V
      //   8: aload_1
      //   9: getfield snNumber : Ljava/lang/String;
      //   12: astore_0
      //   13: aload_0
      //   14: ldc 'snNumber'
      //   16: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
      //   19: aload_0
      //   20: checkcast java/lang/CharSequence
      //   23: ldc 'LTOED2601'
      //   25: checkcast java/lang/CharSequence
      //   28: iconst_0
      //   29: iconst_2
      //   30: aconst_null
      //   31: invokestatic contains$default : (Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
      //   34: ifne -> 315
      //   37: aload_1
      //   38: getfield snNumber : Ljava/lang/String;
      //   41: astore_0
      //   42: aload_0
      //   43: ldc 'snNumber'
      //   45: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
      //   48: aload_0
      //   49: checkcast java/lang/CharSequence
      //   52: ldc 'LTOED00'
      //   54: checkcast java/lang/CharSequence
      //   57: iconst_0
      //   58: iconst_2
      //   59: aconst_null
      //   60: invokestatic contains$default : (Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
      //   63: ifeq -> 69
      //   66: goto -> 315
      //   69: aload_1
      //   70: getfield snNumber : Ljava/lang/String;
      //   73: astore_0
      //   74: aload_0
      //   75: ldc 'snNumber'
      //   77: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
      //   80: aload_0
      //   81: checkcast java/lang/CharSequence
      //   84: ldc 'LTOED2606'
      //   86: checkcast java/lang/CharSequence
      //   89: iconst_0
      //   90: iconst_2
      //   91: aconst_null
      //   92: invokestatic contains$default : (Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
      //   95: ifeq -> 110
      //   98: getstatic com/ltwoo/estep/ble/BleTool.INSTANCE : Lcom/ltwoo/estep/ble/BleTool;
      //   101: getstatic com/ltwoo/estep/ble/DeviceType.TYPE_2606 : Lcom/ltwoo/estep/ble/DeviceType;
      //   104: invokevirtual setDeviceType : (Lcom/ltwoo/estep/ble/DeviceType;)V
      //   107: goto -> 324
      //   110: aload_1
      //   111: getfield snNumber : Ljava/lang/String;
      //   114: astore_0
      //   115: aload_0
      //   116: ldc 'snNumber'
      //   118: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
      //   121: aload_0
      //   122: checkcast java/lang/CharSequence
      //   125: ldc '2501'
      //   127: checkcast java/lang/CharSequence
      //   130: iconst_0
      //   131: iconst_2
      //   132: aconst_null
      //   133: invokestatic contains$default : (Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
      //   136: ifeq -> 151
      //   139: getstatic com/ltwoo/estep/ble/BleTool.INSTANCE : Lcom/ltwoo/estep/ble/BleTool;
      //   142: getstatic com/ltwoo/estep/ble/DeviceType.TYPE_2501 : Lcom/ltwoo/estep/ble/DeviceType;
      //   145: invokevirtual setDeviceType : (Lcom/ltwoo/estep/ble/DeviceType;)V
      //   148: goto -> 324
      //   151: aload_1
      //   152: getfield snNumber : Ljava/lang/String;
      //   155: astore_0
      //   156: aload_0
      //   157: ldc 'snNumber'
      //   159: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
      //   162: aload_0
      //   163: checkcast java/lang/CharSequence
      //   166: ldc '2503'
      //   168: checkcast java/lang/CharSequence
      //   171: iconst_0
      //   172: iconst_2
      //   173: aconst_null
      //   174: invokestatic contains$default : (Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
      //   177: ifeq -> 192
      //   180: getstatic com/ltwoo/estep/ble/BleTool.INSTANCE : Lcom/ltwoo/estep/ble/BleTool;
      //   183: getstatic com/ltwoo/estep/ble/DeviceType.TYPE_2503 : Lcom/ltwoo/estep/ble/DeviceType;
      //   186: invokevirtual setDeviceType : (Lcom/ltwoo/estep/ble/DeviceType;)V
      //   189: goto -> 324
      //   192: aload_1
      //   193: getfield snNumber : Ljava/lang/String;
      //   196: astore_0
      //   197: aload_0
      //   198: ldc 'snNumber'
      //   200: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
      //   203: aload_0
      //   204: checkcast java/lang/CharSequence
      //   207: ldc 'LTOED2201'
      //   209: checkcast java/lang/CharSequence
      //   212: iconst_0
      //   213: iconst_2
      //   214: aconst_null
      //   215: invokestatic contains$default : (Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
      //   218: ifeq -> 233
      //   221: getstatic com/ltwoo/estep/ble/BleTool.INSTANCE : Lcom/ltwoo/estep/ble/BleTool;
      //   224: getstatic com/ltwoo/estep/ble/DeviceType.TYPE_2201 : Lcom/ltwoo/estep/ble/DeviceType;
      //   227: invokevirtual setDeviceType : (Lcom/ltwoo/estep/ble/DeviceType;)V
      //   230: goto -> 324
      //   233: aload_1
      //   234: getfield snNumber : Ljava/lang/String;
      //   237: astore_0
      //   238: aload_0
      //   239: ldc 'snNumber'
      //   241: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
      //   244: aload_0
      //   245: checkcast java/lang/CharSequence
      //   248: ldc 'LTOED2202'
      //   250: checkcast java/lang/CharSequence
      //   253: iconst_0
      //   254: iconst_2
      //   255: aconst_null
      //   256: invokestatic contains$default : (Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
      //   259: ifeq -> 274
      //   262: getstatic com/ltwoo/estep/ble/BleTool.INSTANCE : Lcom/ltwoo/estep/ble/BleTool;
      //   265: getstatic com/ltwoo/estep/ble/DeviceType.TYPE_2202 : Lcom/ltwoo/estep/ble/DeviceType;
      //   268: invokevirtual setDeviceType : (Lcom/ltwoo/estep/ble/DeviceType;)V
      //   271: goto -> 324
      //   274: aload_1
      //   275: getfield snNumber : Ljava/lang/String;
      //   278: astore_0
      //   279: aload_0
      //   280: ldc 'snNumber'
      //   282: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
      //   285: aload_0
      //   286: checkcast java/lang/CharSequence
      //   289: ldc 'LTOED7402'
      //   291: checkcast java/lang/CharSequence
      //   294: iconst_0
      //   295: iconst_2
      //   296: aconst_null
      //   297: invokestatic contains$default : (Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
      //   300: ifeq -> 324
      //   303: getstatic com/ltwoo/estep/ble/BleTool.INSTANCE : Lcom/ltwoo/estep/ble/BleTool;
      //   306: getstatic com/ltwoo/estep/ble/DeviceType.TYPE_7402 : Lcom/ltwoo/estep/ble/DeviceType;
      //   309: invokevirtual setDeviceType : (Lcom/ltwoo/estep/ble/DeviceType;)V
      //   312: goto -> 324
      //   315: getstatic com/ltwoo/estep/ble/BleTool.INSTANCE : Lcom/ltwoo/estep/ble/BleTool;
      //   318: getstatic com/ltwoo/estep/ble/DeviceType.TYPE_2601 : Lcom/ltwoo/estep/ble/DeviceType;
      //   321: invokevirtual setDeviceType : (Lcom/ltwoo/estep/ble/DeviceType;)V
      //   324: aload_1
      //   325: iconst_1
      //   326: invokestatic valueOf : (Z)Ljava/lang/Boolean;
      //   329: putfield needUpdate : Ljava/lang/Boolean;
      //   332: aload_1
      //   333: getfield snNumber : Ljava/lang/String;
      //   336: astore_0
      //   337: aload_0
      //   338: ldc 'snNumber'
      //   340: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
      //   343: aload_0
      //   344: checkcast java/lang/CharSequence
      //   347: ldc 'LTOED2202'
      //   349: checkcast java/lang/CharSequence
      //   352: iconst_0
      //   353: iconst_2
      //   354: aconst_null
      //   355: invokestatic contains$default : (Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
      //   358: ifeq -> 392
      //   361: aload_1
      //   362: getfield snNumber : Ljava/lang/String;
      //   365: astore_0
      //   366: aload_0
      //   367: ldc 'snNumber'
      //   369: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
      //   372: aload_1
      //   373: getfield version : Ljava/lang/String;
      //   376: astore_1
      //   377: aload_1
      //   378: ldc 'version'
      //   380: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
      //   383: aload_2
      //   384: aload_0
      //   385: aload_1
      //   386: invokestatic access$getSoftRollTwoVersion : (Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/String;Ljava/lang/String;)V
      //   389: goto -> 420
      //   392: aload_1
      //   393: getfield snNumber : Ljava/lang/String;
      //   396: astore_0
      //   397: aload_0
      //   398: ldc 'snNumber'
      //   400: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
      //   403: aload_1
      //   404: getfield version : Ljava/lang/String;
      //   407: astore_1
      //   408: aload_1
      //   409: ldc 'version'
      //   411: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
      //   414: aload_2
      //   415: aload_0
      //   416: aload_1
      //   417: invokestatic access$getSoftRollVersion : (Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/String;Ljava/lang/String;)V
      //   420: return
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      boolean bool = this.$isForceUpdate;
      BicycleDetailActivity bicycleDetailActivity = BicycleDetailActivity.this;
      DeviceListBean.DataBean dataBean = this.$item;
      TextView textView = (TextView)param1View.findViewById(R.id.tv_cancel);
      if (bool)
        textView.setVisibility(8); 
      textView.setOnClickListener(new BicycleDetailActivity$showDeviceUpdateDialog$1$$ExternalSyntheticLambda0(bicycleDetailActivity, param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.tv_update)).setOnClickListener(new BicycleDetailActivity$showDeviceUpdateDialog$1$$ExternalSyntheticLambda1(param1CustomDialog, dataBean, bicycleDetailActivity));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\bicycle\BicycleDetailActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */