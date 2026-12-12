package com.ltwoo.estep.module.device.detail_2501.manage;

import android.app.Activity;
import android.bluetooth.BluetoothGatt;
import android.content.Context;
import android.content.Intent;
import android.util.Log;
import android.view.KeyEvent;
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
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestBuilder;
import com.bumptech.glide.load.engine.DiskCacheStrategy;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.chad.library.adapter4.QuickAdapterHelper;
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
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.ble.BleAnswerEvent;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.Command_2503_B;
import com.ltwoo.estep.ble.DeviceType;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.ActFindDeviceBinding;
import com.ltwoo.estep.databinding.ItemFindDeviceBinding;
import com.ltwoo.estep.module.device.detail_2900.Shifter2900DeviceBean;
import com.ltwoo.estep.module.dfu.ShifterUpdateInfoActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.scwang.smart.refresh.layout.api.RefreshLayout;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.jvm.internal.TypeIntrinsics;
import kotlin.text.CharsKt;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;
import pub.devrel.easypermissions.EasyPermissions;

@Metadata(d1 = {"\000h\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020!\n\002\020\016\n\002\b\b\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\003\n\002\020\b\n\000\n\002\020 \n\002\b\003\n\002\020\013\n\000\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\t\030\0002\b\022\004\022\0020\0020\001:\003123B\007¢\006\004\b\003\020\004J\b\020\027\032\0020\030H\026J\020\020\031\032\0020\0302\006\020\032\032\0020\033H\007J\b\020\034\032\0020\030H\026J\036\020\035\032\0020\0302\006\020\036\032\0020\0372\f\020 \032\b\022\004\022\0020\0130!H\026J\b\020\"\032\0020\030H\002J\b\020#\032\0020\030H\026J\032\020$\032\0020%2\006\020&\032\0020\0372\b\020\032\032\004\030\0010'H\026J\b\020(\032\0020\030H\024J\030\020)\032\0020\0302\006\020*\032\0020+2\006\020,\032\0020%H\002J\b\020-\032\0020\030H\002J\006\020.\032\0020\030J\016\020/\032\0020\0132\006\0200\032\0020\013R\022\020\005\032\0060\006R\0020\000X.¢\006\002\n\000R\022\020\007\032\0060\bR\0020\000X.¢\006\002\n\000R \020\t\032\b\022\004\022\0020\0130\nX\016¢\006\016\n\000\032\004\b\f\020\r\"\004\b\016\020\017R\024\020\020\032\0020\013XD¢\006\b\n\000\032\004\b\021\020\022R\034\020\023\032\020\022\f\022\n \026*\004\030\0010\0250\0250\024X\004¢\006\002\n\000¨\0064"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;", "<init>", "()V", "mDeviceAdapter", "Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;", "mDevice2900Adapter", "Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$Device2900Adapter;", "PERMISSION", "", "", "getPERMISSION", "()Ljava/util/List;", "setPERMISSION", "(Ljava/util/List;)V", "shifterHead", "getShifterHead", "()Ljava/lang/String;", "enableBluetooth", "Landroidx/activity/result/ActivityResultLauncher;", "Landroid/content/Intent;", "kotlin.jvm.PlatformType", "initData", "", "onEvent", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "initView", "onPermissionsGranted", "requestCode", "", "perms", "", "dialogLocationPermissionTip", "initListener", "onKeyDown", "", "keyCode", "Landroid/view/KeyEvent;", "onDestroy", "connect", "bleDevice", "Lcom/clj/fastble/data/BleDevice;", "isRightShifter", "startScan", "showConnectFailDialog", "convertHexToAsciiChunked", "hexString", "DeviceAdapter", "Device2900Adapter", "OnDeviceClickListener", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class SearchShifterActivity extends BaseBindingActivity<ActFindDeviceBinding> {
  private List<String> PERMISSION = CollectionsKt.mutableListOf((Object[])new String[] { "android.permission.ACCESS_FINE_LOCATION", "android.permission.ACCESS_COARSE_LOCATION" });
  
  private final ActivityResultLauncher<Intent> enableBluetooth;
  
  private Device2900Adapter mDevice2900Adapter;
  
  private DeviceAdapter mDeviceAdapter;
  
  private final String shifterHead = "LTOST";
  
  public SearchShifterActivity() {
    ActivityResultLauncher<Intent> activityResultLauncher = registerForActivityResult((ActivityResultContract)new ActivityResultContracts.StartActivityForResult(), new SearchShifterActivity$$ExternalSyntheticLambda2(this));
    Intrinsics.checkNotNullExpressionValue(activityResultLauncher, "registerForActivityResult(...)");
    this.enableBluetooth = activityResultLauncher;
  }
  
  private final void connect(BleDevice paramBleDevice, boolean paramBoolean) {
    BleManager.getInstance().connect(paramBleDevice, new SearchShifterActivity$connect$1(paramBoolean));
  }
  
  private final void dialogLocationPermissionTip() {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new SearchShifterActivity$dialogLocationPermissionTip$1(R.layout.dialog_tip)).show();
  }
  
  private static final void enableBluetooth$lambda$0(SearchShifterActivity paramSearchShifterActivity, ActivityResult paramActivityResult) {
    if (paramActivityResult.getResultCode() == -1) {
      ((ActFindDeviceBinding)paramSearchShifterActivity.getBinding()).smartLayout.autoRefresh();
    } else {
      Context context = (Context)paramSearchShifterActivity;
      String str = paramSearchShifterActivity.getString(R.string.enable_bluetooth_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      paramSearchShifterActivity.finish();
    } 
  }
  
  private static final void initListener$lambda$1(SearchShifterActivity paramSearchShifterActivity, View paramView) {
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2503_B.INSTANCE.getC_2F0100();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    paramSearchShifterActivity.finish();
  }
  
  private static final void initListener$lambda$2(SearchShifterActivity paramSearchShifterActivity, RefreshLayout paramRefreshLayout) {
    Intrinsics.checkNotNullParameter(paramRefreshLayout, "it");
    paramSearchShifterActivity.startScan();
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
    String str1 = this.shifterHead;
    String str2 = DeviceType.TYPE_2300.getTypeName();
    str1 = str1 + str2;
    String str3 = this.shifterHead;
    str2 = DeviceType.TYPE_2902.getTypeName();
    str2 = str3 + str2;
    String str4 = this.shifterHead;
    str3 = DeviceType.TYPE_2101.getTypeName();
    str3 = str4 + str3;
    str4 = this.shifterHead;
    String str5 = DeviceType.TYPE_2103.getTypeName();
    str4 = str4 + str5;
    String str6 = this.shifterHead;
    str5 = DeviceType.TYPE_3001.getTypeName();
    builder.setDeviceName(true, new String[] { str1, str2, str3, str4, str6 + str5 }).setScanTimeOut(8000L);
    BleManager.getInstance().initScanRule(builder.build());
    BleManager.getInstance().scan(new SearchShifterActivity$startScan$1());
  }
  
  public final String convertHexToAsciiChunked(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "hexString");
    List list = StringsKt.chunked(paramString, 2);
    ArrayList<Character> arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
    Iterator<String> iterator = list.iterator();
    while (iterator.hasNext())
      arrayList.add(Character.valueOf((char)Integer.parseInt(iterator.next(), CharsKt.checkRadix(16)))); 
    return CollectionsKt.joinToString$default(arrayList, "", null, null, 0, null, null, 62, null);
  }
  
  public final List<String> getPERMISSION() {
    return this.PERMISSION;
  }
  
  public final String getShifterHead() {
    return this.shifterHead;
  }
  
  public void initData() {
    ((ActFindDeviceBinding)getBinding()).include.tvTitle.setText(getString(R.string.search_for_devices));
    if (ExtensionsKt.isAndroid12()) {
      this.PERMISSION.add("android.permission.BLUETOOTH_SCAN");
      this.PERMISSION.add("android.permission.BLUETOOTH_CONNECT");
    } 
  }
  
  public void initListener() {
    ((ActFindDeviceBinding)getBinding()).include.ivBack.setOnClickListener(new SearchShifterActivity$$ExternalSyntheticLambda0(this));
    ((ActFindDeviceBinding)getBinding()).smartLayout.setOnRefreshListener(new SearchShifterActivity$$ExternalSyntheticLambda1(this));
    ((ActFindDeviceBinding)getBinding()).smartLayout.setEnableLoadMore(false);
    DeviceAdapter deviceAdapter2 = this.mDeviceAdapter;
    DeviceAdapter deviceAdapter1 = deviceAdapter2;
    if (deviceAdapter2 == null) {
      Intrinsics.throwUninitializedPropertyAccessException("mDeviceAdapter");
      deviceAdapter1 = null;
    } 
    deviceAdapter1.setOnDeviceClickListener(new SearchShifterActivity$initListener$3());
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
    RecyclerView recyclerView = ((ActFindDeviceBinding)getBinding()).rvDevice;
    Context context = (Context)this;
    recyclerView.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager(context));
    this.mDeviceAdapter = new DeviceAdapter(new ArrayList<>());
    this.mDevice2900Adapter = new Device2900Adapter(new ArrayList<>());
    DeviceAdapter deviceAdapter2 = this.mDeviceAdapter;
    Device2900Adapter device2900Adapter2 = null;
    DeviceAdapter deviceAdapter1 = deviceAdapter2;
    if (deviceAdapter2 == null) {
      Intrinsics.throwUninitializedPropertyAccessException("mDeviceAdapter");
      deviceAdapter1 = null;
    } 
    QuickAdapterHelper quickAdapterHelper = (new QuickAdapterHelper.Builder(deviceAdapter1)).build();
    Device2900Adapter device2900Adapter1 = this.mDevice2900Adapter;
    if (device2900Adapter1 == null) {
      Intrinsics.throwUninitializedPropertyAccessException("mDevice2900Adapter");
      device2900Adapter1 = device2900Adapter2;
    } 
    quickAdapterHelper.addBeforeAdapter(device2900Adapter1);
    ((ActFindDeviceBinding)getBinding()).rvDevice.setAdapter((RecyclerView.Adapter)quickAdapterHelper.getAdapter());
    String[] arrayOfString = this.PERMISSION.<String>toArray(new String[0]);
    if (EasyPermissions.hasPermissions(context, Arrays.<String>copyOf(arrayOfString, arrayOfString.length))) {
      this.enableBluetooth.launch(new Intent("android.bluetooth.adapter.action.REQUEST_ENABLE"));
    } else if (!EasyPermissions.hasPermissions(context, new String[] { "android.permission.ACCESS_FINE_LOCATION" })) {
      dialogLocationPermissionTip();
    } else {
      Activity activity = (Activity)this;
      String str = getString(R.string.android_12_ble_permission_hint);
      String[] arrayOfString1 = this.PERMISSION.<String>toArray(new String[0]);
      EasyPermissions.requestPermissions(activity, str, 0, Arrays.<String>copyOf(arrayOfString1, arrayOfString1.length));
    } 
  }
  
  protected void onDestroy() {
    EventBus.getDefault().unregister(this);
    BleManager.getInstance().disconnect(BleTool.INSTANCE.getMShifterDevice());
    if (BleManager.getInstance().getScanSate() == BleScanState.STATE_SCANNING)
      BleManager.getInstance().cancelScan(); 
    super.onDestroy();
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onEvent(BleAnswerEvent paramBleAnswerEvent) {
    Intrinsics.checkNotNullParameter(paramBleAnswerEvent, "event");
    if (Intrinsics.areEqual(paramBleAnswerEvent.title, "notify")) {
      Log.e(getClass().getName(), paramBleAnswerEvent.content);
      String str2 = paramBleAnswerEvent.content;
      String str1 = InstructChar.getANSWER_HEAD_2501();
      Intrinsics.checkNotNull(str2);
      CharSequence charSequence1 = str2;
      CharSequence charSequence2 = str1 + "2B";
      str1 = null;
      if (StringsKt.contains$default(charSequence1, charSequence2, false, 2, null)) {
        charSequence1 = str2.substring(18, 42);
        Intrinsics.checkNotNullExpressionValue(charSequence1, "substring(...)");
        charSequence2 = str2.substring(28, 30);
        Intrinsics.checkNotNullExpressionValue(charSequence2, "substring(...)");
        boolean bool = Intrinsics.areEqual(convertHexToAsciiChunked((String)charSequence2), "L");
        charSequence2 = str2.substring(26, 28);
        Intrinsics.checkNotNullExpressionValue(charSequence2, "substring(...)");
        charSequence2 = convertHexToAsciiChunked((String)charSequence2);
        charSequence2 = "v" + charSequence2;
        String str3 = str2.substring(42, 44);
        Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
        str3 = convertHexToAsciiChunked(str3);
        String str4 = str2.substring(44, 46);
        Intrinsics.checkNotNullExpressionValue(str4, "substring(...)");
        str4 = convertHexToAsciiChunked(str4);
        str3 = "v" + str3 + "." + str4;
        str2 = str2.substring(26, 28);
        Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
        if (!Intrinsics.areEqual(str2, "00")) {
          Device2900Adapter device2900Adapter1;
          Device2900Adapter device2900Adapter2 = this.mDevice2900Adapter;
          if (device2900Adapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mDevice2900Adapter");
          } else {
            device2900Adapter1 = device2900Adapter2;
          } 
          String str = convertHexToAsciiChunked((String)charSequence1).toUpperCase(Locale.ROOT);
          Intrinsics.checkNotNullExpressionValue(str, "toUpperCase(...)");
          device2900Adapter1.add(new Shifter2900DeviceBean("LTOST" + str, bool, (String)charSequence2, str3));
        } 
      } 
    } 
  }
  
  public boolean onKeyDown(int paramInt, KeyEvent paramKeyEvent) {
    if (paramInt == 4) {
      Intrinsics.checkNotNull(paramKeyEvent);
      if (paramKeyEvent.getAction() == 0) {
        BleTool bleTool = BleTool.INSTANCE;
        String str1 = InstructChar.getSEND_HEAD_2501();
        String str2 = Command_2503_B.INSTANCE.getC_2F0100();
        BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
      } 
    } 
    return super.onKeyDown(paramInt, paramKeyEvent);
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
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new SearchShifterActivity$showConnectFailDialog$1(R.layout.dialog_tip_2)).show();
  }
  
  @Metadata(d1 = {"\000B\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\030\002\n\000\n\002\020\002\n\002\b\004\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\031B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ\020\020\013\032\0020\f2\b\020\r\032\004\030\0010\nJ*\020\016\032\0020\f2\016\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\b\020\022\032\004\030\0010\002H\024J(\020\023\032\n0\003R\0060\000R\0020\0042\006\020\024\032\0020\0252\006\020\026\032\0020\0272\006\020\030\032\0020\021H\024R\020\020\t\032\004\030\0010\nX\016¢\006\002\n\000¨\006\032"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$Device2900Adapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/device/detail_2900/Shifter2900DeviceBean;", "Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$Device2900Adapter$VH;", "Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Ljava/util/List;)V", "mListener", "Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;", "setOnDeviceClickListener", "", "listener", "onBindViewHolder", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class Device2900Adapter extends BaseQuickAdapter<Shifter2900DeviceBean, Device2900Adapter.VH> {
    private SearchShifterActivity.OnDeviceClickListener mListener;
    
    final SearchShifterActivity this$0;
    
    public Device2900Adapter(List<Shifter2900DeviceBean> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(SearchShifterActivity param1SearchShifterActivity, String param1String, Shifter2900DeviceBean param1Shifter2900DeviceBean, View param1View) {
      param1SearchShifterActivity.startActivity((new Intent((Context)param1SearchShifterActivity, ShifterUpdateInfoActivity.class)).putExtra("snNumber", param1String).putExtra("sVersion", param1Shifter2900DeviceBean.sVersion));
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, Shifter2900DeviceBean param1Shifter2900DeviceBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemFindDeviceBinding itemFindDeviceBinding = param1VH.getBinding();
      Intrinsics.checkNotNull(param1Shifter2900DeviceBean);
      String str3 = param1Shifter2900DeviceBean.deviceName;
      Intrinsics.checkNotNull(str3);
      CharSequence charSequence2 = str3;
      String str2 = SearchShifterActivity.this.getShifterHead();
      String str1 = DeviceType.TYPE_2900.getTypeName();
      CharSequence charSequence1 = str2 + str1;
      param1Int = 0;
      if (StringsKt.contains$default(charSequence2, charSequence1, false, 2, null)) {
        charSequence1 = str3.substring(10, 11);
        Intrinsics.checkNotNullExpressionValue(charSequence1, "substring(...)");
        if (Intrinsics.areEqual(charSequence1, "L")) {
          param1Int = R.drawable.ic_2902_l;
          charSequence1 = "ST-ER1200-L";
        } else {
          param1Int = R.drawable.ic_2902_r;
          charSequence1 = "ST-ER1200-R";
        } 
        str2 = SearchShifterActivity.this.getString(R.string.erx_wireless_hydraulic_hand_shifter_gen_1);
      } else {
        charSequence1 = "";
        str2 = "";
      } 
      itemFindDeviceBinding.itemDeviceName.setText(str2);
      itemFindDeviceBinding.itemDeviceName2.setText(charSequence1);
      itemFindDeviceBinding.itemDeviceSn.setText(charSequence2);
      itemFindDeviceBinding.llRemark.setVisibility(4);
      ((RequestBuilder)((RequestBuilder)Glide.with((FragmentActivity)SearchShifterActivity.this).load(Integer.valueOf(param1Int)).skipMemoryCache(true)).diskCacheStrategy(DiskCacheStrategy.NONE)).into(itemFindDeviceBinding.itemDeviceImg);
      ClickUtils.applySingleDebouncing((View)itemFindDeviceBinding.itemDevice, 1000L, new SearchShifterActivity$Device2900Adapter$$ExternalSyntheticLambda0(SearchShifterActivity.this, str3, param1Shifter2900DeviceBean));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    public final void setOnDeviceClickListener(SearchShifterActivity.OnDeviceClickListener param1OnDeviceClickListener) {
      this.mListener = param1OnDeviceClickListener;
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$Device2900Adapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;", "<init>", "(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$Device2900Adapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemFindDeviceBinding binding;
      
      final SearchShifterActivity.Device2900Adapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemFindDeviceBinding param2ItemFindDeviceBinding) {
        super((View)param2ItemFindDeviceBinding.getRoot());
        this.binding = param2ItemFindDeviceBinding;
      }
      
      public final ItemFindDeviceBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$Device2900Adapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;", "<init>", "(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$Device2900Adapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemFindDeviceBinding binding;
    
    final SearchShifterActivity.Device2900Adapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemFindDeviceBinding param1ItemFindDeviceBinding) {
      super((View)param1ItemFindDeviceBinding.getRoot());
      this.binding = param1ItemFindDeviceBinding;
    }
    
    public final ItemFindDeviceBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000D\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\004\n\002\020\002\n\002\b\003\n\002\030\002\n\002\b\005\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\035B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ\016\020\n\032\0020\0132\006\020\f\032\0020\002J\006\020\r\032\0020\013J\020\020\020\032\0020\0132\b\020\021\032\004\030\0010\017J*\020\022\032\0020\0132\016\020\023\032\n0\003R\0060\000R\0020\0042\006\020\024\032\0020\0252\b\020\026\032\004\030\0010\002H\024J(\020\027\032\n0\003R\0060\000R\0020\0042\006\020\030\032\0020\0312\006\020\032\032\0020\0332\006\020\034\032\0020\025H\024R\024\020\t\032\b\022\004\022\0020\0020\006X\004¢\006\002\n\000R\020\020\016\032\004\030\0010\017X\016¢\006\002\n\000¨\006\036"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/clj/fastble/data/BleDevice;", "Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;", "Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Ljava/util/List;)V", "bleDeviceList", "addDevice", "", "bleDevice", "clearScanDevice", "mListener", "Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;", "setOnDeviceClickListener", "listener", "onBindViewHolder", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class DeviceAdapter extends BaseQuickAdapter<BleDevice, DeviceAdapter.VH> {
    private final List<BleDevice> bleDeviceList;
    
    private SearchShifterActivity.OnDeviceClickListener mListener;
    
    final SearchShifterActivity this$0;
    
    public DeviceAdapter(List<BleDevice> param1List) {
      super(param1List);
      this.bleDeviceList = param1List;
    }
    
    private static final void onBindViewHolder$lambda$1(DeviceAdapter param1DeviceAdapter, BleDevice param1BleDevice, VH param1VH, View param1View) {
      SearchShifterActivity.OnDeviceClickListener onDeviceClickListener = param1DeviceAdapter.mListener;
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
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemFindDeviceBinding itemFindDeviceBinding = param1VH.getBinding();
      Intrinsics.checkNotNull(param1BleDevice);
      String str1 = param1BleDevice.getName();
      Intrinsics.checkNotNull(str1);
      CharSequence charSequence2 = str1;
      String str2 = SearchShifterActivity.this.getShifterHead();
      String str3 = DeviceType.TYPE_2300.getTypeName();
      CharSequence charSequence1 = str2 + str3;
      param1Int = 0;
      if (StringsKt.contains$default(charSequence2, charSequence1, false, 2, null)) {
        str1 = str1.substring(10, 11);
        Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
        if (Intrinsics.areEqual(str1, "L")) {
          param1Int = R.drawable.ic_2300_l;
          charSequence1 = "SW-ER11-01-L";
        } else {
          param1Int = R.drawable.ic_2300_r;
          charSequence1 = "SW-ER11-01-R";
        } 
        str1 = SearchShifterActivity.this.getString(R.string.tt_wireless_end_bar_controller_gen_1);
      } else {
        str3 = SearchShifterActivity.this.getShifterHead();
        charSequence1 = DeviceType.TYPE_2902.getTypeName();
        if (StringsKt.contains$default(charSequence2, str3 + charSequence1, false, 2, null)) {
          str1 = str1.substring(10, 11);
          Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
          if (Intrinsics.areEqual(str1, "L")) {
            param1Int = R.drawable.ic_2902_l;
            charSequence1 = "ST-ER1202-L";
          } else {
            param1Int = R.drawable.ic_2902_r;
            charSequence1 = "ST-ER1202-R";
          } 
          str1 = SearchShifterActivity.this.getString(R.string.erx_wireless_hydraulic_hand_shifter_gen_3);
        } else {
          str3 = SearchShifterActivity.this.getShifterHead();
          charSequence1 = DeviceType.TYPE_2101.getTypeName();
          if (StringsKt.contains$default(charSequence2, str3 + charSequence1, false, 2, null)) {
            str1 = SearchShifterActivity.this.getString(R.string.wireless_finger_dial_gen_1);
            param1Int = R.drawable.ic_2101_r;
            charSequence1 = "SW-ET1201";
          } else {
            charSequence1 = SearchShifterActivity.this.getShifterHead();
            str3 = DeviceType.TYPE_2103.getTypeName();
            if (StringsKt.contains$default(charSequence2, charSequence1 + str3, false, 2, null)) {
              str1 = SearchShifterActivity.this.getString(R.string.wireless_finger_dial_gen_2);
              param1Int = R.drawable.ic_2103_r;
              charSequence1 = "SW-ET1203";
            } else {
              charSequence1 = SearchShifterActivity.this.getShifterHead();
              str3 = DeviceType.TYPE_3001.getTypeName();
              if (StringsKt.contains$default(charSequence2, charSequence1 + str3, false, 2, null)) {
                str1 = str1.substring(10, 11);
                Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
                if (Intrinsics.areEqual(str1, "L")) {
                  param1Int = R.drawable.ic_3001_l;
                  charSequence1 = "ST-ERT1101-L";
                } else {
                  param1Int = R.drawable.ic_3001_r;
                  charSequence1 = "ST-ERT1101-R";
                } 
                str1 = SearchShifterActivity.this.getString(R.string.tt_wireless_dual_control_brake_lever_gen_1);
              } else {
                charSequence1 = "";
                str1 = "";
              } 
            } 
          } 
        } 
      } 
      itemFindDeviceBinding.itemDeviceName.setText(str1);
      itemFindDeviceBinding.itemDeviceName2.setText(charSequence1);
      itemFindDeviceBinding.itemDeviceSn.setText(charSequence2);
      itemFindDeviceBinding.llRemark.setVisibility(4);
      ((RequestBuilder)((RequestBuilder)Glide.with((FragmentActivity)SearchShifterActivity.this).load(Integer.valueOf(param1Int)).skipMemoryCache(true)).diskCacheStrategy(DiskCacheStrategy.NONE)).into(itemFindDeviceBinding.itemDeviceImg);
      ClickUtils.applySingleDebouncing((View)itemFindDeviceBinding.itemDevice, 1000L, new SearchShifterActivity$DeviceAdapter$$ExternalSyntheticLambda0(this, param1BleDevice, param1VH));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    public final void setOnDeviceClickListener(SearchShifterActivity.OnDeviceClickListener param1OnDeviceClickListener) {
      this.mListener = param1OnDeviceClickListener;
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;", "<init>", "(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemFindDeviceBinding binding;
      
      final SearchShifterActivity.DeviceAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemFindDeviceBinding param2ItemFindDeviceBinding) {
        super((View)param2ItemFindDeviceBinding.getRoot());
        this.binding = param2ItemFindDeviceBinding;
      }
      
      public final ItemFindDeviceBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;", "<init>", "(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemFindDeviceBinding binding;
    
    final SearchShifterActivity.DeviceAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemFindDeviceBinding param1ItemFindDeviceBinding) {
      super((View)param1ItemFindDeviceBinding.getRoot());
      this.binding = param1ItemFindDeviceBinding;
    }
    
    public final ItemFindDeviceBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000\036\n\002\030\002\n\002\020\000\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002\bf\030\0002\0020\001J\032\020\002\032\0020\0032\b\020\004\032\004\030\0010\0052\006\020\006\032\0020\007H&J\032\020\b\032\0020\0032\b\020\004\032\004\030\0010\0052\006\020\006\032\0020\007H&¨\006\t"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;", "", "onConnect", "", "bleDevice", "Lcom/clj/fastble/data/BleDevice;", "position", "", "onDisConnect", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static interface OnDeviceClickListener {
    void onConnect(BleDevice param1BleDevice, int param1Int);
    
    void onDisConnect(BleDevice param1BleDevice, int param1Int);
  }
  
  @Metadata(d1 = {"\0005\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\020\b\n\002\b\002\n\002\020\013\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\030\020\004\032\0020\0032\006\020\005\032\0020\0062\006\020\007\032\0020\bH\026J \020\t\032\0020\0032\006\020\005\032\0020\0062\006\020\n\032\0020\0132\006\020\f\032\0020\rH\026J(\020\016\032\0020\0032\006\020\017\032\0020\0202\006\020\005\032\0020\0062\006\020\n\032\0020\0132\006\020\f\032\0020\rH\026¨\006\021"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$connect$1", "Lcom/clj/fastble/callback/BleGattCallback;", "onStartConnect", "", "onConnectFail", "bleDevice", "Lcom/clj/fastble/data/BleDevice;", "exception", "Lcom/clj/fastble/exception/BleException;", "onConnectSuccess", "gatt", "Landroid/bluetooth/BluetoothGatt;", "status", "", "onDisConnected", "isActiveDisConnected", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class SearchShifterActivity$connect$1 extends BleGattCallback {
    final boolean $isRightShifter;
    
    final SearchShifterActivity this$0;
    
    SearchShifterActivity$connect$1(boolean param1Boolean) {}
    
    public void onConnectFail(BleDevice param1BleDevice, BleException param1BleException) {
      Intrinsics.checkNotNullParameter(param1BleDevice, "bleDevice");
      Intrinsics.checkNotNullParameter(param1BleException, "exception");
      WaitDialog.dismiss();
      SearchShifterActivity.this.showConnectFailDialog();
    }
    
    public void onConnectSuccess(BleDevice param1BleDevice, BluetoothGatt param1BluetoothGatt, int param1Int) {
      CharSequence charSequence;
      Intrinsics.checkNotNullParameter(param1BleDevice, "bleDevice");
      Intrinsics.checkNotNullParameter(param1BluetoothGatt, "gatt");
      BleTool.INSTANCE.setMShifterDevice(param1BleDevice);
      WaitDialog.dismiss();
      if (this.$isRightShifter) {
        charSequence = param1BleDevice.getName();
        Intrinsics.checkNotNullExpressionValue(charSequence, "getName(...)");
        CharSequence charSequence1 = "R";
        charSequence = StringsKt.replaceRange(charSequence, 10, 11, charSequence1).toString();
      } else {
        String str = charSequence.getName();
        Intrinsics.checkNotNullExpressionValue(str, "getName(...)");
        charSequence = "L";
        charSequence = StringsKt.replaceRange(str, 10, 11, charSequence).toString();
      } 
      SearchShifterActivity.this.startActivity((new Intent((Context)SearchShifterActivity.this, ShifterUpdateInfoActivity.class)).putExtra("snNumber", (String)charSequence));
    }
    
    public void onDisConnected(boolean param1Boolean, BleDevice param1BleDevice, BluetoothGatt param1BluetoothGatt, int param1Int) {
      Intrinsics.checkNotNullParameter(param1BleDevice, "bleDevice");
      Intrinsics.checkNotNullParameter(param1BluetoothGatt, "gatt");
      BleTool.INSTANCE.setMShifterDevice(null);
      WaitDialog.dismiss();
    }
    
    public void onStartConnect() {
      WaitDialog.show(SearchShifterActivity.this.getString(R.string.loading));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$dialogLocationPermissionTip$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class SearchShifterActivity$dialogLocationPermissionTip$1 extends OnBindView<CustomDialog> {
    final SearchShifterActivity this$0;
    
    SearchShifterActivity$dialogLocationPermissionTip$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, SearchShifterActivity param1SearchShifterActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      Activity activity = (Activity)param1SearchShifterActivity;
      String str = param1SearchShifterActivity.getString(R.string.opening_location_permission);
      String[] arrayOfString = param1SearchShifterActivity.getPERMISSION().<String>toArray(new String[0]);
      EasyPermissions.requestPermissions(activity, str, 0, Arrays.<String>copyOf(arrayOfString, arrayOfString.length));
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, SearchShifterActivity param1SearchShifterActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1SearchShifterActivity.finish();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      SearchShifterActivity searchShifterActivity = SearchShifterActivity.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(searchShifterActivity.getString(R.string.enable_location_permissions_tips));
      textView.setGravity(17);
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new SearchShifterActivity$dialogLocationPermissionTip$1$$ExternalSyntheticLambda0(param1CustomDialog, searchShifterActivity));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new SearchShifterActivity$dialogLocationPermissionTip$1$$ExternalSyntheticLambda1(param1CustomDialog, searchShifterActivity));
    }
  }
  
  @Metadata(d1 = {"\000\037\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002*\001\000\b\n\030\0002\0020\001J\032\020\002\032\0020\0032\b\020\004\032\004\030\0010\0052\006\020\006\032\0020\007H\026J\032\020\b\032\0020\0032\b\020\004\032\004\030\0010\0052\006\020\006\032\0020\007H\026¨\006\t"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3", "Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$OnDeviceClickListener;", "onConnect", "", "bleDevice", "Lcom/clj/fastble/data/BleDevice;", "position", "", "onDisConnect", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class SearchShifterActivity$initListener$3 implements OnDeviceClickListener {
    final SearchShifterActivity this$0;
    
    public void onConnect(BleDevice param1BleDevice, int param1Int) {
      if (!BleManager.getInstance().isConnected(param1BleDevice)) {
        BleManager.getInstance().cancelScan();
        Intrinsics.checkNotNull(param1BleDevice);
        String str1 = param1BleDevice.getName();
        Intrinsics.checkNotNullExpressionValue(str1, "getName(...)");
        str1 = str1.substring(10, 11);
        Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
        if (!Intrinsics.areEqual(str1, "L")) {
          str1 = param1BleDevice.getName();
          Intrinsics.checkNotNullExpressionValue(str1, "getName(...)");
          str1 = str1.substring(10, 11);
          Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
          if (Intrinsics.areEqual(str1, "R")) {
            SearchShifterActivity searchShifterActivity1 = SearchShifterActivity.this;
            String str2 = param1BleDevice.getName();
            Intrinsics.checkNotNullExpressionValue(str2, "getName(...)");
            str2 = str2.substring(10, 11);
            Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
            searchShifterActivity1.connect(param1BleDevice, Intrinsics.areEqual(str2, "R"));
            return;
          } 
          CustomDialog customDialog = CustomDialog.build().setMaskColor(SearchShifterActivity.this.getColor(R.color.dialogMaskColor));
          param1Int = R.layout.dialog_select_shifter;
          customDialog.setCustomView(new SearchShifterActivity$initListener$3$onConnect$1(param1BleDevice, param1Int)).show();
          return;
        } 
      } else {
        return;
      } 
      SearchShifterActivity searchShifterActivity = SearchShifterActivity.this;
      String str = param1BleDevice.getName();
      Intrinsics.checkNotNullExpressionValue(str, "getName(...)");
      str = str.substring(10, 11);
      Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
      searchShifterActivity.connect(param1BleDevice, Intrinsics.areEqual(str, "R"));
    }
    
    public void onDisConnect(BleDevice param1BleDevice, int param1Int) {
      if (BleManager.getInstance().isConnected(param1BleDevice))
        BleManager.getInstance().disconnect(param1BleDevice); 
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class SearchShifterActivity$initListener$3$onConnect$1 extends OnBindView<CustomDialog> {
      final BleDevice $bleDevice;
      
      final SearchShifterActivity this$0;
      
      SearchShifterActivity$initListener$3$onConnect$1(BleDevice param1BleDevice, int param1Int) {
        super(param1Int);
      }
      
      private static final void onBind$lambda$4$lambda$0(ImageView param1ImageView1, ImageView param1ImageView2, Ref.ObjectRef param1ObjectRef, View param1View) {
        param1ImageView1.setImageResource(R.drawable.ic_tt_l_2);
        param1ImageView2.setImageResource(R.drawable.ic_tt_r_1);
        param1ObjectRef.element = Boolean.valueOf(false);
      }
      
      private static final void onBind$lambda$4$lambda$1(ImageView param1ImageView1, ImageView param1ImageView2, Ref.ObjectRef param1ObjectRef, View param1View) {
        param1ImageView1.setImageResource(R.drawable.ic_tt_l_1);
        param1ImageView2.setImageResource(R.drawable.ic_tt_r_2);
        param1ObjectRef.element = Boolean.valueOf(true);
      }
      
      private static final void onBind$lambda$4$lambda$2(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
      }
      
      private static final void onBind$lambda$4$lambda$3(Ref.ObjectRef param1ObjectRef, CustomDialog param1CustomDialog, SearchShifterActivity param1SearchShifterActivity, BleDevice param1BleDevice, View param1View) {
        if (param1ObjectRef.element != null) {
          Intrinsics.checkNotNull(param1CustomDialog);
          param1CustomDialog.dismiss();
          Intrinsics.checkNotNull(param1BleDevice);
          Object object = param1ObjectRef.element;
          Intrinsics.checkNotNull(object);
          param1SearchShifterActivity.connect(param1BleDevice, ((Boolean)object).booleanValue());
        } else {
          Context context = (Context)param1SearchShifterActivity;
          String str = param1SearchShifterActivity.getString(R.string.choice_type_hint);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context, str);
        } 
      }
      
      public void onBind(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1View);
        SearchShifterActivity searchShifterActivity = SearchShifterActivity.this;
        BleDevice bleDevice = this.$bleDevice;
        Ref.ObjectRef objectRef = new Ref.ObjectRef();
        ImageView imageView2 = (ImageView)param1View.findViewById(R.id.dialog_img_1);
        ImageView imageView1 = (ImageView)param1View.findViewById(R.id.dialog_img_2);
        TextView textView2 = (TextView)param1View.findViewById(R.id.tv_left);
        TextView textView1 = (TextView)param1View.findViewById(R.id.tv_right);
        textView2.setText("L");
        textView1.setText("R");
        imageView2.setImageResource(R.drawable.ic_tt_l_1);
        imageView1.setImageResource(R.drawable.ic_tt_r_1);
        imageView2.setOnClickListener(new SearchShifterActivity$initListener$3$onConnect$1$$ExternalSyntheticLambda0(imageView2, imageView1, objectRef));
        imageView1.setOnClickListener(new SearchShifterActivity$initListener$3$onConnect$1$$ExternalSyntheticLambda1(imageView2, imageView1, objectRef));
        ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new SearchShifterActivity$initListener$3$onConnect$1$$ExternalSyntheticLambda2(param1CustomDialog));
        ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new SearchShifterActivity$initListener$3$onConnect$1$$ExternalSyntheticLambda3(objectRef, param1CustomDialog, searchShifterActivity, bleDevice));
      }
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$initListener$3$onConnect$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class SearchShifterActivity$initListener$3$onConnect$1 extends OnBindView<CustomDialog> {
    final BleDevice $bleDevice;
    
    final SearchShifterActivity this$0;
    
    SearchShifterActivity$initListener$3$onConnect$1(BleDevice param1BleDevice, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$4$lambda$0(ImageView param1ImageView1, ImageView param1ImageView2, Ref.ObjectRef param1ObjectRef, View param1View) {
      param1ImageView1.setImageResource(R.drawable.ic_tt_l_2);
      param1ImageView2.setImageResource(R.drawable.ic_tt_r_1);
      param1ObjectRef.element = Boolean.valueOf(false);
    }
    
    private static final void onBind$lambda$4$lambda$1(ImageView param1ImageView1, ImageView param1ImageView2, Ref.ObjectRef param1ObjectRef, View param1View) {
      param1ImageView1.setImageResource(R.drawable.ic_tt_l_1);
      param1ImageView2.setImageResource(R.drawable.ic_tt_r_2);
      param1ObjectRef.element = Boolean.valueOf(true);
    }
    
    private static final void onBind$lambda$4$lambda$2(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$4$lambda$3(Ref.ObjectRef param1ObjectRef, CustomDialog param1CustomDialog, SearchShifterActivity param1SearchShifterActivity, BleDevice param1BleDevice, View param1View) {
      if (param1ObjectRef.element != null) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
        Intrinsics.checkNotNull(param1BleDevice);
        Object object = param1ObjectRef.element;
        Intrinsics.checkNotNull(object);
        param1SearchShifterActivity.connect(param1BleDevice, ((Boolean)object).booleanValue());
      } else {
        Context context = (Context)param1SearchShifterActivity;
        String str = param1SearchShifterActivity.getString(R.string.choice_type_hint);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(context, str);
      } 
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      SearchShifterActivity searchShifterActivity = SearchShifterActivity.this;
      BleDevice bleDevice = this.$bleDevice;
      Ref.ObjectRef objectRef = new Ref.ObjectRef();
      ImageView imageView2 = (ImageView)param1View.findViewById(R.id.dialog_img_1);
      ImageView imageView1 = (ImageView)param1View.findViewById(R.id.dialog_img_2);
      TextView textView2 = (TextView)param1View.findViewById(R.id.tv_left);
      TextView textView1 = (TextView)param1View.findViewById(R.id.tv_right);
      textView2.setText("L");
      textView1.setText("R");
      imageView2.setImageResource(R.drawable.ic_tt_l_1);
      imageView1.setImageResource(R.drawable.ic_tt_r_1);
      imageView2.setOnClickListener(new SearchShifterActivity$initListener$3$onConnect$1$$ExternalSyntheticLambda0(imageView2, imageView1, objectRef));
      imageView1.setOnClickListener(new SearchShifterActivity$initListener$3$onConnect$1$$ExternalSyntheticLambda1(imageView2, imageView1, objectRef));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new SearchShifterActivity$initListener$3$onConnect$1$$ExternalSyntheticLambda2(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new SearchShifterActivity$initListener$3$onConnect$1$$ExternalSyntheticLambda3(objectRef, param1CustomDialog, searchShifterActivity, bleDevice));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$showConnectFailDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class SearchShifterActivity$showConnectFailDialog$1 extends OnBindView<CustomDialog> {
    final SearchShifterActivity this$0;
    
    SearchShifterActivity$showConnectFailDialog$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      SearchShifterActivity searchShifterActivity = SearchShifterActivity.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(searchShifterActivity.getString(R.string.connect_fail));
      textView.setGravity(17);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new SearchShifterActivity$showConnectFailDialog$1$$ExternalSyntheticLambda0(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\013\n\002\b\002\n\002\030\002\n\002\b\003\n\002\020 \n\000*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\020\020\006\032\0020\0032\006\020\007\032\0020\bH\026J\020\020\t\032\0020\0032\006\020\007\032\0020\bH\026J\026\020\n\032\0020\0032\f\020\013\032\b\022\004\022\0020\b0\fH\026¨\006\r"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$startScan$1", "Lcom/clj/fastble/callback/BleScanCallback;", "onScanStarted", "", "success", "", "onLeScan", "bleDevice", "Lcom/clj/fastble/data/BleDevice;", "onScanning", "onScanFinished", "scanResultList", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class SearchShifterActivity$startScan$1 extends BleScanCallback {
    final SearchShifterActivity this$0;
    
    public void onLeScan(BleDevice param1BleDevice) {
      Intrinsics.checkNotNullParameter(param1BleDevice, "bleDevice");
      super.onLeScan(param1BleDevice);
    }
    
    public void onScanFinished(List<? extends BleDevice> param1List) {
      Intrinsics.checkNotNullParameter(param1List, "scanResultList");
      SearchShifterActivity.DeviceAdapter deviceAdapter4 = SearchShifterActivity.this.mDeviceAdapter;
      SearchShifterActivity.DeviceAdapter deviceAdapter3 = null;
      SearchShifterActivity.DeviceAdapter deviceAdapter2 = deviceAdapter4;
      if (deviceAdapter4 == null) {
        Intrinsics.throwUninitializedPropertyAccessException("mDeviceAdapter");
        deviceAdapter2 = null;
      } 
      deviceAdapter2.submitList(TypeIntrinsics.asMutableList(param1List));
      SearchShifterActivity.DeviceAdapter deviceAdapter1 = SearchShifterActivity.this.mDeviceAdapter;
      if (deviceAdapter1 == null) {
        Intrinsics.throwUninitializedPropertyAccessException("mDeviceAdapter");
        deviceAdapter1 = deviceAdapter3;
      } 
      deviceAdapter1.setStateViewLayout((Context)SearchShifterActivity.this, R.layout.find_device_empty_view);
      (SearchShifterActivity.access$getBinding(SearchShifterActivity.this)).smartLayout.finishRefresh();
    }
    
    public void onScanStarted(boolean param1Boolean) {
      SearchShifterActivity.DeviceAdapter deviceAdapter2 = SearchShifterActivity.this.mDeviceAdapter;
      SearchShifterActivity.Device2900Adapter device2900Adapter2 = null;
      SearchShifterActivity.DeviceAdapter deviceAdapter1 = deviceAdapter2;
      if (deviceAdapter2 == null) {
        Intrinsics.throwUninitializedPropertyAccessException("mDeviceAdapter");
        deviceAdapter1 = null;
      } 
      deviceAdapter1.submitList(new ArrayList());
      SearchShifterActivity.Device2900Adapter device2900Adapter1 = SearchShifterActivity.this.mDevice2900Adapter;
      if (device2900Adapter1 == null) {
        Intrinsics.throwUninitializedPropertyAccessException("mDevice2900Adapter");
        device2900Adapter1 = device2900Adapter2;
      } 
      device2900Adapter1.submitList(new ArrayList());
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2503_B.INSTANCE.getC_2B00();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    }
    
    public void onScanning(BleDevice param1BleDevice) {
      Intrinsics.checkNotNullParameter(param1BleDevice, "bleDevice");
      SearchShifterActivity.DeviceAdapter deviceAdapter2 = SearchShifterActivity.this.mDeviceAdapter;
      SearchShifterActivity.DeviceAdapter deviceAdapter1 = deviceAdapter2;
      if (deviceAdapter2 == null) {
        Intrinsics.throwUninitializedPropertyAccessException("mDeviceAdapter");
        deviceAdapter1 = null;
      } 
      deviceAdapter1.addDevice(param1BleDevice);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2501\manage\SearchShifterActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */