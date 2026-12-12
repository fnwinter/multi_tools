package com.ltwoo.estep.module.device.detail_2601.manage;

import android.content.Context;
import android.content.Intent;
import android.util.Log;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import com.aigestudio.wheelpicker.WheelPicker;
import com.blankj.utilcode.util.ActivityUtils;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.LogUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.clj.fastble.callback.BleWriteCallback;
import com.clj.fastble.data.BleDevice;
import com.clj.fastble.exception.BleException;
import com.clj.fastble.utils.HexUtil;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.BaseDialog;
import com.kongzue.dialogx.interfaces.DialogLifecycleCallback;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.ble.BleAnswerEvent;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.Command_2601;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.Act2601DeviceManageBinding;
import com.ltwoo.estep.db.AppDatabase;
import com.ltwoo.estep.db.GearDataDao;
import com.ltwoo.estep.module.device.detail_2601.Detail2601Activity;
import com.ltwoo.estep.module.device.detail_2601.event.DefaultGearDistanceEvent;
import com.ltwoo.estep.module.device.detail_2601.event.DisConnectBleTimeEvent;
import com.ltwoo.estep.module.dfu.RDUpdateInfoActivity;
import com.ltwoo.estep.module.main.GearDataListBean;
import com.ltwoo.estep.module.main.WebViewActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.utils.TipEnum;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.functions.Consumer;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\0006\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\004\n\002\020\b\n\002\b\005\n\002\020 \n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\006\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\022\032\0020\023H\026J\020\020\024\032\0020\0232\006\020\025\032\0020\026H\007J\b\020\027\032\0020\023H\026J\b\020\030\032\0020\023H\026J\020\020\031\032\0020\0232\006\020\032\032\0020\006H\002J\b\020\033\032\0020\023H\024R\016\020\005\032\0020\006X\016¢\006\002\n\000R\016\020\007\032\0020\006X\016¢\006\002\n\000R\016\020\b\032\0020\006X\016¢\006\002\n\000R\016\020\t\032\0020\006X\016¢\006\002\n\000R\016\020\n\032\0020\013X\016¢\006\002\n\000R\016\020\f\032\0020\006X\016¢\006\002\n\000R\016\020\r\032\0020\006X\016¢\006\002\n\000R\016\020\016\032\0020\013X\016¢\006\002\n\000R\016\020\017\032\0020\013X\016¢\006\002\n\000R\024\020\020\032\b\022\004\022\0020\0060\021X\016¢\006\002\n\000¨\006\034"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;", "<init>", "()V", "updateContent", "", "downUrl", "newVersion", "oldVersion", "updateType", "", "dmId", "dbcId", "bikeGear", "currentGear", "defaultGearList", "", "initData", "", "onGetMessage", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "initView", "initListener", "getSoftRollVersion", "snNumber", "onDestroy", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class DeviceManage2601Activity extends BaseBindingActivity<Act2601DeviceManageBinding> {
  private int bikeGear;
  
  private int currentGear = 1;
  
  private String dbcId = "";
  
  private List<String> defaultGearList = CollectionsKt.emptyList();
  
  private String dmId = "";
  
  private String downUrl = "";
  
  private String newVersion = "";
  
  private String oldVersion = "";
  
  private String updateContent = "";
  
  private int updateType;
  
  private final void getSoftRollVersion(String paramString) {
    if (Intrinsics.areEqual(this.oldVersion, ""))
      return; 
    RetrofitManager.INSTANCE.getService().getSoftRollVersion(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", paramString), TuplesKt.to("srVersion", this.oldVersion) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage2601Activity$getSoftRollVersion$1());
  }
  
  private static final void initListener$lambda$1(DeviceManage2601Activity paramDeviceManage2601Activity, View paramView) {
    AppConfig.AppStateEnum appStateEnum = AppConfig.getAppState();
    int i = WhenMappings.$EnumSwitchMapping$0[appStateEnum.ordinal()];
    if (i != 1 && i != 2) {
      if (i == 3 || i == 4) {
        ExtensionsKt.showMenuTipDialog$default((Context)paramDeviceManage2601Activity, null, 1, null);
        return;
      } 
      throw new NoWhenBranchMatchedException();
    } 
    paramDeviceManage2601Activity.startActivity((new Intent((Context)paramDeviceManage2601Activity, WebViewActivity.class)).putExtra("title", paramDeviceManage2601Activity.getString(R.string.instructions)).putExtra("url", AppConfig.getManual_html_url()));
  }
  
  private static final void initListener$lambda$2(DeviceManage2601Activity paramDeviceManage2601Activity, View paramView) {
    CustomDialog.build().setMaskColor(paramDeviceManage2601Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2601Activity$initListener$2$1(R.layout.dialog_tip)).show();
  }
  
  private static final void initListener$lambda$3(DeviceManage2601Activity paramDeviceManage2601Activity, View paramView) {
    ArrayList<String> arrayList = new ArrayList();
    for (byte b = 2; b < 14; b++)
      arrayList.add(b + "S"); 
    CustomDialog.build().setMaskColor(paramDeviceManage2601Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2601Activity$initListener$3$1(paramDeviceManage2601Activity, R.layout.dialog_menu)).setDialogLifecycleCallback(new DeviceManage2601Activity$initListener$3$2(paramDeviceManage2601Activity)).show();
  }
  
  private static final void initListener$lambda$4(DeviceManage2601Activity paramDeviceManage2601Activity, View paramView) {
    paramDeviceManage2601Activity.finish();
  }
  
  private static final void initListener$lambda$5(DeviceManage2601Activity paramDeviceManage2601Activity, View paramView) {
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN && BleTool.INSTANCE.isBind()) {
      paramDeviceManage2601Activity.startActivity((new Intent((Context)paramDeviceManage2601Activity, RDUpdateInfoActivity.class)).putExtra("updateContent", paramDeviceManage2601Activity.updateContent).putExtra("downUrl", paramDeviceManage2601Activity.downUrl).putExtra("updateType", paramDeviceManage2601Activity.updateType).putExtra("oldVersion", paramDeviceManage2601Activity.oldVersion).putExtra("newVersion", paramDeviceManage2601Activity.newVersion));
    } else {
      ExtensionsKt.showMenuTipDialog((Context)paramDeviceManage2601Activity, TipEnum.NOT_LOGIN);
    } 
  }
  
  private static final void initListener$lambda$6(View paramView) {
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD();
    String str2 = Command_2601.INSTANCE.getC_474F0040BF();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
  }
  
  private static final void onGetMessage$lambda$0(String paramString, DeviceManage2601Activity paramDeviceManage2601Activity) {
    Intrinsics.checkNotNull(paramString);
    String str = InstructChar.getANSWER_HEAD();
    if (StringsKt.startsWith$default(paramString, str + "474F", false, 2, null)) {
      paramString = paramString.substring(paramString.length() - 12, paramString.length() - 4);
      Intrinsics.checkNotNullExpressionValue(paramString, "substring(...)");
      ((Act2601DeviceManageBinding)paramDeviceManage2601Activity.getBinding()).tvShiftTimes.setText(String.valueOf(Integer.parseInt(paramString, 16)));
    } 
  }
  
  public void initData() {
    ((Act2601DeviceManageBinding)getBinding()).include2.tvTitle.setText(getString(R.string.firmware_management));
  }
  
  public void initListener() {
    ((Act2601DeviceManageBinding)getBinding()).deviceInstructions.setOnClickListener(new DeviceManage2601Activity$$ExternalSyntheticLambda1(this));
    ((Act2601DeviceManageBinding)getBinding()).clReset.setOnClickListener(new DeviceManage2601Activity$$ExternalSyntheticLambda2(this));
    ((Act2601DeviceManageBinding)getBinding()).clSpeed.setOnClickListener(new DeviceManage2601Activity$$ExternalSyntheticLambda3(this));
    ((Act2601DeviceManageBinding)getBinding()).include2.ivBack.setOnClickListener(new DeviceManage2601Activity$$ExternalSyntheticLambda4(this));
    ((Act2601DeviceManageBinding)getBinding()).deviceUpdate.setOnClickListener(new DeviceManage2601Activity$$ExternalSyntheticLambda5(this));
    ClickUtils.applySingleDebouncing((View)((Act2601DeviceManageBinding)getBinding()).refreshShiftTimes, 1000L, new DeviceManage2601Activity$$ExternalSyntheticLambda6());
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
    String str2 = getIntent().getStringExtra("version");
    Intrinsics.checkNotNull(str2);
    this.oldVersion = str2;
    str2 = getIntent().getStringExtra("dmId");
    Intrinsics.checkNotNull(str2);
    this.dmId = str2;
    str2 = getIntent().getStringExtra("dbcId");
    Intrinsics.checkNotNull(str2);
    this.dbcId = str2;
    this.bikeGear = getIntent().getIntExtra("bikeGear", 0);
    this.currentGear = getIntent().getIntExtra("currentGear", 1);
    if (!Intrinsics.areEqual(getIntent().getStringExtra("defaultGear"), "")) {
      str2 = getIntent().getStringExtra("defaultGear");
      Intrinsics.checkNotNull(str2);
      this.defaultGearList = ExtensionsKt.stringToList(str2);
    } 
    if (!this.defaultGearList.isEmpty()) {
      ((Act2601DeviceManageBinding)getBinding()).clSpeed.setEnabled(false);
      ((Act2601DeviceManageBinding)getBinding()).speedArrow.setVisibility(8);
    } 
    TextView textView = ((Act2601DeviceManageBinding)getBinding()).tvSpeed;
    int i = this.bikeGear;
    textView.setText(i + "S");
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN && BleTool.INSTANCE.isBind()) {
      BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
      Intrinsics.checkNotNull(bleDevice);
      String str = bleDevice.getName();
      Intrinsics.checkNotNullExpressionValue(str, "getName(...)");
      getSoftRollVersion(str);
    } 
    BleTool bleTool = BleTool.INSTANCE;
    String str3 = InstructChar.getSEND_HEAD();
    String str1 = Command_2601.INSTANCE.getC_474F0040BF();
    BleTool.sendInstruct$default(bleTool, str3 + str1, null, null, 6, null);
  }
  
  protected void onDestroy() {
    EventBus.getDefault().unregister(this);
    super.onDestroy();
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onGetMessage(BleAnswerEvent paramBleAnswerEvent) {
    Intrinsics.checkNotNullParameter(paramBleAnswerEvent, "event");
    if (Intrinsics.areEqual(paramBleAnswerEvent.title, "notify")) {
      Log.e("event", paramBleAnswerEvent.content);
      runOnUiThread(new DeviceManage2601Activity$$ExternalSyntheticLambda0(paramBleAnswerEvent.content, this));
    } 
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$getSoftRollVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2601Activity$getSoftRollVersion$1 extends RxSubscriber<DeviceCheckUpdateBean> {
    final DeviceManage2601Activity this$0;
    
    DeviceManage2601Activity$getSoftRollVersion$1() {
      super((Context)param1DeviceManage2601Activity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DeviceCheckUpdateBean param1DeviceCheckUpdateBean) {
      if (param1DeviceCheckUpdateBean != null) {
        DeviceManage2601Activity deviceManage2601Activity = DeviceManage2601Activity.this;
        if (param1DeviceCheckUpdateBean.code == 200)
          if (param1DeviceCheckUpdateBean.data == null) {
            (DeviceManage2601Activity.access$getBinding(deviceManage2601Activity)).tvNew.setVisibility(8);
          } else {
            (DeviceManage2601Activity.access$getBinding(deviceManage2601Activity)).tvNew.setVisibility(0);
            deviceManage2601Activity.updateContent = param1DeviceCheckUpdateBean.data.content;
            deviceManage2601Activity.downUrl = param1DeviceCheckUpdateBean.data.downUrl;
            deviceManage2601Activity.updateType = param1DeviceCheckUpdateBean.data.updateType;
            deviceManage2601Activity.newVersion = param1DeviceCheckUpdateBean.data.version;
          }  
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$2$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2601Activity$initListener$2$1 extends OnBindView<CustomDialog> {
    final DeviceManage2601Activity this$0;
    
    DeviceManage2601Activity$initListener$2$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, DeviceManage2601Activity param1DeviceManage2601Activity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      GearDataDao gearDataDao = param1DeviceManage2601Activity.getMAppDatabase().gearDataDao();
      Intrinsics.checkNotNull(gearDataDao);
      gearDataDao.searchGearFromId(Integer.parseInt(param1DeviceManage2601Activity.dmId)).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new DeviceManage2601Activity$initListener$2$1$onBind$1$2$1());
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage2601Activity deviceManage2601Activity = DeviceManage2601Activity.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(deviceManage2601Activity.getString(R.string.fine_tuning_reset_hint));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2601Activity$initListener$2$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2601Activity$initListener$2$1$$ExternalSyntheticLambda1(param1CustomDialog, deviceManage2601Activity));
    }
    
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    static final class DeviceManage2601Activity$initListener$2$1$onBind$1$2$1<T> implements Consumer {
      final DeviceManage2601Activity this$0;
      
      public final void accept(List<GearDataListBean.DataBean> param1List) {
        Intrinsics.checkNotNullParameter(param1List, "data");
        if (param1List.isEmpty()) {
          BleTool bleTool = BleTool.INSTANCE;
          String str1 = InstructChar.getSEND_HEAD();
          String str2 = Command_2601.INSTANCE.getC_52440040BF();
          BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
          Log.e("FineTuningModeActivity", "Restore defaults from hardware");
        } else {
          Log.e("FineTuningModeActivity", "Restore defaults from server");
          EventBus.getDefault().post(new DefaultGearDistanceEvent());
        } 
        DeviceManage2601Activity.this.finish();
      }
    }
  }
  
  @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
  static final class DeviceManage2601Activity$initListener$2$1$onBind$1$2$1<T> implements Consumer {
    final DeviceManage2601Activity this$0;
    
    public final void accept(List<GearDataListBean.DataBean> param1List) {
      Intrinsics.checkNotNullParameter(param1List, "data");
      if (param1List.isEmpty()) {
        BleTool bleTool = BleTool.INSTANCE;
        String str1 = InstructChar.getSEND_HEAD();
        String str2 = Command_2601.INSTANCE.getC_52440040BF();
        BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
        Log.e("FineTuningModeActivity", "Restore defaults from hardware");
      } else {
        Log.e("FineTuningModeActivity", "Restore defaults from server");
        EventBus.getDefault().post(new DefaultGearDistanceEvent());
      } 
      DeviceManage2601Activity.this.finish();
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2601Activity$initListener$3$1 extends OnBindView<CustomDialog> {
    final ArrayList<String> $list;
    
    final DeviceManage2601Activity this$0;
    
    DeviceManage2601Activity$initListener$3$1(DeviceManage2601Activity param1DeviceManage2601Activity, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(ArrayList<ArrayList> param1ArrayList, WheelPicker param1WheelPicker, DeviceManage2601Activity param1DeviceManage2601Activity, CustomDialog param1CustomDialog, View param1View) {
      param1ArrayList = param1ArrayList.get(param1WheelPicker.getCurrentItemPosition());
      Intrinsics.checkNotNullExpressionValue(param1ArrayList, "get(...)");
      String str1 = Integer.toHexString(Integer.parseInt(StringsKt.replace$default((String)param1ArrayList, "S", "", false, 4, null)));
      Intrinsics.checkNotNullExpressionValue(str1, "toHexString(...)");
      String str2 = str1.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str2, "toUpperCase(...)");
      if (param1DeviceManage2601Activity.currentGear != param1DeviceManage2601Activity.bikeGear) {
        Context context = (Context)param1DeviceManage2601Activity;
        str2 = param1DeviceManage2601Activity.getString(R.string.set_speed_hint);
        Intrinsics.checkNotNullExpressionValue(str2, "getString(...)");
        ExtensionsKt.showToast(context, str2);
        return;
      } 
      String str3 = param1DeviceManage2601Activity.dbcId;
      boolean bool = Intrinsics.areEqual(str3, "1");
      str1 = "02";
      if (!bool && Intrinsics.areEqual(str3, "2"))
        str1 = "01"; 
      BleTool bleTool = BleTool.INSTANCE;
      str3 = InstructChar.getSEND_HEAD();
      BleTool.sendInstruct$default(bleTool, str3 + "5354060" + str2 + str1 + "000000000C40", new DeviceManage2601Activity$initListener$3$1$onBind$1$2$1(param1CustomDialog), null, 4, null);
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      ArrayList<String> arrayList = this.$list;
      DeviceManage2601Activity deviceManage2601Activity = DeviceManage2601Activity.this;
      WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
      wheelPicker.setData(arrayList);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2601Activity$initListener$3$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.menu_title)).setText(deviceManage2601Activity.getString(R.string.choice_speed));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2601Activity$initListener$3$1$$ExternalSyntheticLambda1(arrayList, wheelPicker, deviceManage2601Activity, param1CustomDialog));
    }
    
    @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1$onBind$1$2$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceManage2601Activity$initListener$3$1$onBind$1$2$1 extends BleWriteCallback {
      final CustomDialog $dialog;
      
      final DeviceManage2601Activity this$0;
      
      DeviceManage2601Activity$initListener$3$1$onBind$1$2$1(CustomDialog param1CustomDialog) {}
      
      public void onWriteFailure(BleException param1BleException) {}
      
      public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
        LogUtils.eTag("onSuccessWhite", new Object[] { HexUtil.formatHexString(param1ArrayOfbyte, true) });
        EventBus.getDefault().post(new DisConnectBleTimeEvent(AppConfig.INSTANCE.getSysTime()));
        DeviceManage2601Activity deviceManage2601Activity = DeviceManage2601Activity.this;
        Context context = (Context)deviceManage2601Activity;
        String str = deviceManage2601Activity.getString(R.string.setting_success);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(context, str);
        CustomDialog customDialog = this.$dialog;
        Intrinsics.checkNotNull(customDialog);
        customDialog.dismiss();
        DeviceManage2601Activity.this.finish();
        ActivityUtils.finishActivity(Detail2601Activity.class);
      }
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1$onBind$1$2$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2601Activity$initListener$3$1$onBind$1$2$1 extends BleWriteCallback {
    final CustomDialog $dialog;
    
    final DeviceManage2601Activity this$0;
    
    DeviceManage2601Activity$initListener$3$1$onBind$1$2$1(CustomDialog param1CustomDialog) {}
    
    public void onWriteFailure(BleException param1BleException) {}
    
    public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
      LogUtils.eTag("onSuccessWhite", new Object[] { HexUtil.formatHexString(param1ArrayOfbyte, true) });
      EventBus.getDefault().post(new DisConnectBleTimeEvent(AppConfig.INSTANCE.getSysTime()));
      DeviceManage2601Activity deviceManage2601Activity = DeviceManage2601Activity.this;
      Context context = (Context)deviceManage2601Activity;
      String str = deviceManage2601Activity.getString(R.string.setting_success);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      CustomDialog customDialog = this.$dialog;
      Intrinsics.checkNotNull(customDialog);
      customDialog.dismiss();
      DeviceManage2601Activity.this.finish();
      ActivityUtils.finishActivity(Detail2601Activity.class);
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onShow", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2601Activity$initListener$3$2 extends DialogLifecycleCallback<CustomDialog> {
    final ArrayList<String> $list;
    
    final DeviceManage2601Activity this$0;
    
    DeviceManage2601Activity$initListener$3$2(DeviceManage2601Activity param1DeviceManage2601Activity) {}
    
    private static final void onShow$lambda$1(CustomDialog param1CustomDialog, Ref.IntRef param1IntRef) {
      Intrinsics.checkNotNull(param1CustomDialog);
      ((WheelPicker)param1CustomDialog.getCustomView().findViewById(R.id.wp_menu)).setSelectedItemPosition(param1IntRef.element);
    }
    
    public void onShow(CustomDialog param1CustomDialog) {
      super.onShow((BaseDialog)param1CustomDialog);
      Ref.IntRef intRef = new Ref.IntRef();
      ArrayList<String> arrayList = this.$list;
      DeviceManage2601Activity deviceManage2601Activity = DeviceManage2601Activity.this;
      Iterator<String> iterator = arrayList.iterator();
      for (byte b = 0; iterator.hasNext(); b++) {
        String str = (String)iterator.next();
        if (b)
          CollectionsKt.throwIndexOverflow(); 
        str = str;
        int i = deviceManage2601Activity.bikeGear;
        if (Intrinsics.areEqual(i + "S", str))
          intRef.element = b; 
      } 
      ThreadUtils.runOnUiThreadDelayed(new DeviceManage2601Activity$initListener$3$2$$ExternalSyntheticLambda0(param1CustomDialog, intRef), 100L);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2601\manage\DeviceManage2601Activity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */