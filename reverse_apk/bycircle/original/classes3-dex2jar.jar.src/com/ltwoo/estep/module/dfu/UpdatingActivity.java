package com.ltwoo.estep.module.dfu;

import android.app.NotificationManager;
import android.content.Context;
import android.os.Handler;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import com.blankj.utilcode.util.FileUtils;
import com.clj.fastble.data.BleDevice;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.liulishuo.okdownload.DownloadListener;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.SpeedCalculator;
import com.liulishuo.okdownload.core.breakpoint.BlockInfo;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.cause.EndCause;
import com.liulishuo.okdownload.core.listener.DownloadListener4WithSpeed;
import com.liulishuo.okdownload.core.listener.assist.Listener4SpeedAssistExtend;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.app.MyApplication;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.DeviceType;
import com.ltwoo.estep.databinding.ActUpdatingBinding;
import com.ltwoo.estep.module.device.detail_2201.Detail2201Activity;
import com.ltwoo.estep.module.device.detail_2201.DeviceManage2201Activity;
import com.ltwoo.estep.module.device.detail_2202.DeviceManage2202Activity;
import com.ltwoo.estep.module.device.detail_2402.Detail2402Activity;
import com.ltwoo.estep.module.device.detail_2402.DeviceManage2402Activity;
import com.ltwoo.estep.module.device.detail_2501.Detail2501Activity;
import com.ltwoo.estep.module.device.detail_2501.manage.DeviceManage2501Activity;
import com.ltwoo.estep.module.device.detail_2501.manage.SearchShifterActivity;
import com.ltwoo.estep.module.device.detail_2502.Detail2502Activity;
import com.ltwoo.estep.module.device.detail_2504.Detail2504Activity;
import com.ltwoo.estep.module.device.detail_2601.Detail2601Activity;
import com.ltwoo.estep.module.device.detail_2601.manage.DeviceManage2601Activity;
import com.ltwoo.estep.module.device.detail_2606.Detail2606Activity;
import com.ltwoo.estep.module.device.detail_2606.DeviceManage2606Activity;
import com.ltwoo.estep.module.device.detail_7402.Detail7402Activity;
import com.ltwoo.estep.module.device.detail_7402.DeviceManage7402Activity;
import com.ltwoo.estep.utils.DownLoadUtil;
import com.ltwoo.estep.utils.ExtensionsKt;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import no.nordicsemi.android.dfu.DfuProgressListener;

@Metadata(d1 = {"\000@\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\013\n\000\n\002\020\016\n\002\b\005\n\002\030\002\n\002\b\013\n\002\020\002\n\002\b\r\n\002\020\b\n\000\n\002\020\007\n\002\b\021\030\0002\b\022\004\022\0020\0020\0012\0020\003B\007¢\006\004\b\004\020\005J\b\020\032\032\0020\033H\026J\b\020\034\032\0020\033H\026J\b\020\035\032\0020\033H\026J\b\020\036\032\0020\033H\002J\b\020\037\032\0020\033H\026J\b\020 \032\0020\033H\002J\020\020!\032\0020\0332\006\020\"\032\0020\tH\026J\020\020#\032\0020\0332\006\020\"\032\0020\tH\026J\020\020$\032\0020\0332\006\020\"\032\0020\tH\027J\020\020%\032\0020\0332\006\020\"\032\0020\tH\026J\020\020&\032\0020\0332\006\020\"\032\0020\tH\026J8\020'\032\0020\0332\006\020\"\032\0020\t2\006\020(\032\0020)2\006\020*\032\0020+2\006\020,\032\0020+2\006\020-\032\0020)2\006\020.\032\0020)H\027J\020\020/\032\0020\0332\006\020\"\032\0020\tH\026J\022\0200\032\0020\0332\b\020\"\032\004\030\0010\tH\026J\020\0201\032\0020\0332\006\020\"\032\0020\tH\026J\020\0202\032\0020\0332\006\020\"\032\0020\tH\026J\020\0203\032\0020\0332\006\020\"\032\0020\tH\026J*\0204\032\0020\0332\006\020\"\032\0020\t2\006\0205\032\0020)2\006\0206\032\0020)2\b\0207\032\004\030\0010\tH\026J\b\0208\032\0020\033H\024J\b\0209\032\0020\033H\024J\b\020:\032\0020\033H\024J\006\020;\032\0020\033R\016\020\006\032\0020\007X\016¢\006\002\n\000R\032\020\b\032\0020\tX\016¢\006\016\n\000\032\004\b\n\020\013\"\004\b\f\020\rR\034\020\016\032\004\030\0010\017X\016¢\006\016\n\000\032\004\b\020\020\021\"\004\b\022\020\023R\032\020\024\032\0020\tX\016¢\006\016\n\000\032\004\b\025\020\013\"\004\b\026\020\rR\032\020\027\032\0020\tX\016¢\006\016\n\000\032\004\b\030\020\013\"\004\b\031\020\r¨\006<"}, d2 = {"Lcom/ltwoo/estep/module/dfu/UpdatingActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActUpdatingBinding;", "Lno/nordicsemi/android/dfu/DfuProgressListener;", "<init>", "()V", "resumed", "", "downUrl", "", "getDownUrl", "()Ljava/lang/String;", "setDownUrl", "(Ljava/lang/String;)V", "mBle", "Lcom/clj/fastble/data/BleDevice;", "getMBle", "()Lcom/clj/fastble/data/BleDevice;", "setMBle", "(Lcom/clj/fastble/data/BleDevice;)V", "type", "getType", "setType", "deviceName", "getDeviceName", "setDeviceName", "initView", "", "initData", "onBackPressed", "showBackDialog", "initListener", "downloadFile", "onDeviceConnecting", "deviceAddress", "onDeviceConnected", "onDfuProcessStarting", "onDfuProcessStarted", "onEnablingDfuMode", "onProgressChanged", "percent", "", "speed", "", "avgSpeed", "currentPart", "partsTotal", "onFirmwareValidating", "onDeviceDisconnecting", "onDeviceDisconnected", "onDfuCompleted", "onDfuAborted", "onError", "error", "errorType", "message", "onResume", "onPause", "onDestroy", "updateEquipmentVersion", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class UpdatingActivity extends BaseBindingActivity<ActUpdatingBinding> implements DfuProgressListener {
  private String deviceName = "";
  
  private String downUrl = "";
  
  private BleDevice mBle;
  
  private boolean resumed;
  
  private String type = "";
  
  private final void downloadFile() {
    DownLoadUtil.INSTANCE.createDownloadTask(this.downUrl, AppConfig.getUpdateFilePath(), AppConfig.getUpdateDfuFileName()).enqueue((DownloadListener)new UpdatingActivity$downloadFile$1());
  }
  
  private static final void initListener$lambda$0(UpdatingActivity paramUpdatingActivity, View paramView) {
    if (!MyApplication.Companion.getDefault().getIsdfuing()) {
      paramUpdatingActivity.finish();
    } else {
      paramUpdatingActivity.showBackDialog();
    } 
  }
  
  private static final void initListener$lambda$1(UpdatingActivity paramUpdatingActivity, View paramView) {
    paramUpdatingActivity.finish();
  }
  
  private static final void onDfuAborted$lambda$3(UpdatingActivity paramUpdatingActivity) {
    Context context = (Context)paramUpdatingActivity;
    String str = paramUpdatingActivity.getString(R.string.dfu_aborted);
    Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
    ExtensionsKt.showToast(context, str);
    Object object = paramUpdatingActivity.getSystemService("notification");
    Intrinsics.checkNotNull(object, "null cannot be cast to non-null type android.app.NotificationManager");
    ((NotificationManager)object).cancel(283);
  }
  
  private static final void onDfuCompleted$lambda$2(UpdatingActivity paramUpdatingActivity) {
    Context context = (Context)paramUpdatingActivity;
    String str = paramUpdatingActivity.getString(R.string.update_finish);
    Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
    ExtensionsKt.showToast(context, str);
    Object object = paramUpdatingActivity.getSystemService("notification");
    Intrinsics.checkNotNull(object, "null cannot be cast to non-null type android.app.NotificationManager");
    ((NotificationManager)object).cancel(283);
  }
  
  private final void showBackDialog() {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new UpdatingActivity$showBackDialog$1(R.layout.dialog_tip)).show();
  }
  
  public final String getDeviceName() {
    return this.deviceName;
  }
  
  public final String getDownUrl() {
    return this.downUrl;
  }
  
  public final BleDevice getMBle() {
    return this.mBle;
  }
  
  public final String getType() {
    return this.type;
  }
  
  public void initData() {
    String str2 = getIntent().getStringExtra("type");
    String str1 = str2;
    if (str2 == null)
      str1 = "RD"; 
    this.type = str1;
    boolean bool = Intrinsics.areEqual(str1, "shifter");
    int i = -1;
    if (bool) {
      ExtensionsKt.finishSpeciallyActivity$default(ShifterUpdateInfoActivity.class, false, 2, null);
      DeviceType deviceType = BleTool.INSTANCE.getDeviceType();
      if (deviceType != null)
        i = WhenMappings.$EnumSwitchMapping$0[deviceType.ordinal()]; 
      if (i != 1) {
        if (i != 2) {
          if (i != 3) {
            if (i != 4) {
              ExtensionsKt.finishSpeciallyActivity$default(DeviceManage2501Activity.class, false, 2, null);
            } else {
              ExtensionsKt.finishSpeciallyActivity$default(DeviceManage2402Activity.class, false, 2, null);
            } 
          } else {
            ExtensionsKt.finishSpeciallyActivity$default(DeviceManage7402Activity.class, false, 2, null);
          } 
        } else {
          ExtensionsKt.finishSpeciallyActivity$default(DeviceManage2202Activity.class, false, 2, null);
        } 
      } else {
        ExtensionsKt.finishSpeciallyActivity$default(DeviceManage2201Activity.class, false, 2, null);
      } 
      this.mBle = BleTool.INSTANCE.getMShifterDevice();
    } else {
      this.mBle = BleTool.INSTANCE.getMBleDevice();
      DeviceType deviceType = BleTool.INSTANCE.getDeviceType();
      if (deviceType != null)
        i = WhenMappings.$EnumSwitchMapping$0[deviceType.ordinal()]; 
      if (i != 1) {
        if (i != 3) {
          if (i != 4) {
            if (i != 5) {
              if (i != 6) {
                ExtensionsKt.finishSpeciallyActivity$default(RDUpdateInfoActivity.class, false, 2, null);
                ExtensionsKt.finishSpeciallyActivity$default(DeviceManage2501Activity.class, false, 2, null);
              } else {
                ExtensionsKt.finishSpeciallyActivity$default(RDUpdateInfoActivity.class, false, 2, null);
                ExtensionsKt.finishSpeciallyActivity$default(DeviceManage2606Activity.class, false, 2, null);
              } 
            } else {
              ExtensionsKt.finishSpeciallyActivity$default(RDUpdateInfoActivity.class, false, 2, null);
              ExtensionsKt.finishSpeciallyActivity$default(DeviceManage2601Activity.class, false, 2, null);
            } 
          } else {
            ExtensionsKt.finishSpeciallyActivity$default(RDUpdateInfoActivity.class, false, 2, null);
            ExtensionsKt.finishSpeciallyActivity$default(DeviceManage2402Activity.class, false, 2, null);
          } 
        } else {
          ExtensionsKt.finishSpeciallyActivity$default(RDUpdateInfoActivity.class, false, 2, null);
          ExtensionsKt.finishSpeciallyActivity$default(DeviceManage7402Activity.class, false, 2, null);
        } 
      } else {
        ExtensionsKt.finishSpeciallyActivity$default(RDUpdateInfoActivity.class, false, 2, null);
        ExtensionsKt.finishSpeciallyActivity$default(DeviceManage2201Activity.class, false, 2, null);
      } 
    } 
    BleDevice bleDevice = this.mBle;
    Intrinsics.checkNotNull(bleDevice);
    this.deviceName = bleDevice.getName();
  }
  
  public void initListener() {
    ((ActUpdatingBinding)getBinding()).include5.ivBack.setOnClickListener(new UpdatingActivity$$ExternalSyntheticLambda2(this));
    ((ActUpdatingBinding)getBinding()).tvFinish.setOnClickListener(new UpdatingActivity$$ExternalSyntheticLambda3(this));
  }
  
  public void initView() {
    MyApplication.Companion.getDefault().setIsdfuing(true);
    ((ActUpdatingBinding)getBinding()).include5.tvTitle.setText(getString(R.string.update_device));
    TextView textView = ((ActUpdatingBinding)getBinding()).tvUpdatingContent;
    String str2 = getString(R.string.underway);
    String str3 = getString(R.string.updating_txt_2);
    textView.setText(str2 + str3);
    str2 = getIntent().getStringExtra("downUrl");
    String str1 = str2;
    if (str2 == null)
      str1 = ""; 
    this.downUrl = str1;
    downloadFile();
    DfuUtils.getInstance().setDfuProgressListener((Context)this, this);
  }
  
  public void onBackPressed() {
    if (!MyApplication.Companion.getDefault().getIsdfuing()) {
      finish();
      super.onBackPressed();
    } else {
      showBackDialog();
    } 
  }
  
  protected void onDestroy() {
    super.onDestroy();
    MyApplication.Companion.getDefault().setIsdfuing(false);
    DfuUtils.getInstance().dispose((Context)this, this);
    BleTool.INSTANCE.reset();
  }
  
  public void onDeviceConnected(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
  }
  
  public void onDeviceConnecting(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
    TextView textView = ((ActUpdatingBinding)getBinding()).tvUpdatingContent;
    String str2 = getString(R.string.underway);
    String str1 = getString(R.string.updating_txt_3);
    textView.setText(str2 + str1);
  }
  
  public void onDeviceDisconnected(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
  }
  
  public void onDeviceDisconnecting(String paramString) {}
  
  public void onDfuAborted(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
    (new Handler()).postDelayed(new UpdatingActivity$$ExternalSyntheticLambda1(this), 200L);
  }
  
  public void onDfuCompleted(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
    ((ActUpdatingBinding)getBinding()).tvUpdatingContent.setText(getString(R.string.update_finish));
    ((ActUpdatingBinding)getBinding()).ivDfuBanner3.setImageResource(R.drawable.dfu_update_5);
    ((ActUpdatingBinding)getBinding()).ivUpdating3.setImageResource(R.drawable.ic_check);
    ((ActUpdatingBinding)getBinding()).tvUpdating3.setTextColor(getColor(R.color.white));
    boolean bool = StringsKt.contains$default(this.deviceName, "LTOST", false, 2, null);
    int i = -1;
    if (bool) {
      if (StringsKt.contains$default(this.deviceName, DeviceType.TYPE_2300.getTypeName(), false, 2, null) || StringsKt.contains$default(this.deviceName, DeviceType.TYPE_2902.getTypeName(), false, 2, null) || StringsKt.contains$default(this.deviceName, DeviceType.TYPE_2101.getTypeName(), false, 2, null) || StringsKt.contains$default(this.deviceName, DeviceType.TYPE_2103.getTypeName(), false, 2, null) || StringsKt.contains$default(this.deviceName, DeviceType.TYPE_3001.getTypeName(), false, 2, null)) {
        ExtensionsKt.finishSpeciallyActivity$default(SearchShifterActivity.class, false, 2, null);
        DeviceType deviceType = BleTool.INSTANCE.getDeviceType();
        if (deviceType != null)
          i = WhenMappings.$EnumSwitchMapping$0[deviceType.ordinal()]; 
        if (i != 1) {
          if (i != 3) {
            if (i != 4) {
              if (i != 7 && i != 8) {
                if (i != 9) {
                  ExtensionsKt.finishSpeciallyActivity$default(Detail2501Activity.class, false, 2, null);
                } else {
                  ExtensionsKt.finishSpeciallyActivity$default(Detail2502Activity.class, false, 2, null);
                } 
              } else {
                ExtensionsKt.finishSpeciallyActivity$default(Detail2504Activity.class, false, 2, null);
              } 
            } else {
              ExtensionsKt.finishSpeciallyActivity$default(Detail2402Activity.class, false, 2, null);
            } 
          } else {
            ExtensionsKt.finishSpeciallyActivity$default(Detail7402Activity.class, false, 2, null);
          } 
        } else {
          ExtensionsKt.finishSpeciallyActivity$default(Detail2201Activity.class, false, 2, null);
        } 
        ((ActUpdatingBinding)getBinding()).tvFinish.setBackgroundResource(R.drawable.btn_confirm_shape);
        ((ActUpdatingBinding)getBinding()).tvFinish.setText(getString(R.string.update_finish));
        ((ActUpdatingBinding)getBinding()).tvFinish.setEnabled(true);
        MyApplication.Companion.getDefault().setIsdfuing(false);
      } 
    } else {
      updateEquipmentVersion();
      DeviceType deviceType = BleTool.INSTANCE.getDeviceType();
      if (deviceType != null)
        i = WhenMappings.$EnumSwitchMapping$0[deviceType.ordinal()]; 
      switch (i) {
        default:
          ExtensionsKt.finishSpeciallyActivity$default(Detail2501Activity.class, false, 2, null);
          break;
        case 9:
          ExtensionsKt.finishSpeciallyActivity$default(Detail2502Activity.class, false, 2, null);
          break;
        case 7:
        case 8:
          ExtensionsKt.finishSpeciallyActivity$default(Detail2504Activity.class, false, 2, null);
          break;
        case 6:
          ExtensionsKt.finishSpeciallyActivity$default(Detail2606Activity.class, false, 2, null);
          break;
        case 5:
          ExtensionsKt.finishSpeciallyActivity$default(Detail2601Activity.class, false, 2, null);
          break;
        case 4:
          ExtensionsKt.finishSpeciallyActivity$default(Detail2402Activity.class, false, 2, null);
          break;
        case 3:
          ExtensionsKt.finishSpeciallyActivity$default(Detail7402Activity.class, false, 2, null);
          break;
        case 1:
          ExtensionsKt.finishSpeciallyActivity$default(Detail2201Activity.class, false, 2, null);
          break;
      } 
      ((ActUpdatingBinding)getBinding()).tvFinish.setBackgroundResource(R.drawable.btn_confirm_shape);
      ((ActUpdatingBinding)getBinding()).tvFinish.setText(getString(R.string.update_finish));
      ((ActUpdatingBinding)getBinding()).tvFinish.setEnabled(true);
      MyApplication.Companion.getDefault().setIsdfuing(false);
    } 
    paramString = AppConfig.getUpdateFilePath();
    String str = AppConfig.getUpdateDfuFileName();
    FileUtils.delete(paramString + "/" + str);
    if (this.resumed)
      (new Handler()).postDelayed(new UpdatingActivity$$ExternalSyntheticLambda0(this), 200L); 
  }
  
  public void onDfuProcessStarted(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
  }
  
  public void onDfuProcessStarting(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
    TextView textView2 = ((ActUpdatingBinding)getBinding()).tvUpdatingContent;
    String str = getString(R.string.underway);
    paramString = getString(R.string.updating_txt_4);
    textView2.setText(str + paramString);
    ((ActUpdatingBinding)getBinding()).ivDfuBanner2.setImageResource(R.drawable.dfu_update_3);
    ((ActUpdatingBinding)getBinding()).ivUpdating2.setImageResource(R.drawable.ic_check);
    ((ActUpdatingBinding)getBinding()).tvUpdating2.setTextColor(ContextCompat.getColor((Context)this, R.color.white));
    ((ActUpdatingBinding)getBinding()).ivDfuArrow.setImageResource(R.drawable.dfu_next);
    TextView textView1 = ((ActUpdatingBinding)getBinding()).tvUpdating2;
    paramString = getString(R.string.updating_txt_4);
    textView1.setText(paramString + " 0%");
  }
  
  public void onEnablingDfuMode(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
  }
  
  public void onError(String paramString1, int paramInt1, int paramInt2, String paramString2) {
    Intrinsics.checkNotNullParameter(paramString1, "deviceAddress");
    ((ActUpdatingBinding)getBinding()).tvUpdating3.setTextColor(getColor(R.color.dfuDark));
    ((ActUpdatingBinding)getBinding()).tvUpdatingContent.setText(getString(R.string.dfu_update_error));
    ((ActUpdatingBinding)getBinding()).tvFinish.setEnabled(true);
    MyApplication.Companion.getDefault().setIsdfuing(false);
    ((ActUpdatingBinding)getBinding()).tvFinish.setBackgroundResource(R.drawable.btn_confirm_shape);
    ((ActUpdatingBinding)getBinding()).tvFinish.setText(getString(R.string.fail));
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new UpdatingActivity$onError$1(paramInt2, paramString2, this, R.layout.dialog_tip_2)).show();
  }
  
  public void onFirmwareValidating(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
  }
  
  protected void onPause() {
    super.onPause();
    this.resumed = false;
  }
  
  public void onProgressChanged(String paramString, int paramInt1, float paramFloat1, float paramFloat2, int paramInt2, int paramInt3) {
    Intrinsics.checkNotNullParameter(paramString, "deviceAddress");
    TextView textView = ((ActUpdatingBinding)getBinding()).tvUpdating2;
    String str = getString(R.string.updating_txt_4);
    textView.setText(str + " (" + paramInt1 + "%)");
  }
  
  protected void onResume() {
    super.onResume();
    this.resumed = true;
  }
  
  public final void setDeviceName(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    this.deviceName = paramString;
  }
  
  public final void setDownUrl(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    this.downUrl = paramString;
  }
  
  public final void setMBle(BleDevice paramBleDevice) {
    this.mBle = paramBleDevice;
  }
  
  public final void setType(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    this.type = paramString;
  }
  
  public final void updateEquipmentVersion() {
    RetrofitManager.INSTANCE.getService().updateEquipmentVersion(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", this.deviceName) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new UpdatingActivity$updateEquipmentVersion$1(this));
  }
  
  @Metadata(d1 = {"\000e\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\002\n\002\020\b\n\000\n\002\020%\n\002\020\016\n\002\020!\n\002\b\005\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\020\013\n\000\n\002\030\002\n\002\b\002\n\002\020\t\n\002\b\004\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J2\020\006\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\030\020\t\032\024\022\004\022\0020\013\022\n\022\b\022\004\022\0020\0130\f0\nH\026J:\020\r\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\006\020\016\032\0020\b2\030\020\017\032\024\022\004\022\0020\013\022\n\022\b\022\004\022\0020\0130\f0\nH\026J*\020\020\032\0020\0032\006\020\004\032\0020\0052\006\020\021\032\0020\0222\b\020\023\032\004\030\0010\0242\006\020\025\032\0020\026H\026J(\020\027\032\0020\0032\006\020\004\032\0020\0052\006\020\030\032\0020\0312\006\020\032\032\0020\0332\006\020\034\032\0020\035H\026J(\020\036\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\006\020\037\032\0020 2\006\020!\032\0020\026H\026J \020\"\032\0020\0032\006\020\004\032\0020\0052\006\020#\032\0020 2\006\020\025\032\0020\026H\026J*\020$\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\b\020\030\032\004\030\0010%2\006\020!\032\0020\026H\026¨\006&"}, d2 = {"com/ltwoo/estep/module/dfu/UpdatingActivity$downloadFile$1", "Lcom/liulishuo/okdownload/core/listener/DownloadListener4WithSpeed;", "taskStart", "", "task", "Lcom/liulishuo/okdownload/DownloadTask;", "connectStart", "blockIndex", "", "requestHeaderFields", "", "", "", "connectEnd", "responseCode", "responseHeaderFields", "taskEnd", "cause", "Lcom/liulishuo/okdownload/core/cause/EndCause;", "realCause", "Ljava/lang/Exception;", "taskSpeed", "Lcom/liulishuo/okdownload/SpeedCalculator;", "infoReady", "info", "Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;", "fromBreakpoint", "", "model", "Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;", "progressBlock", "currentBlockOffset", "", "blockSpeed", "progress", "currentOffset", "blockEnd", "Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class UpdatingActivity$downloadFile$1 extends DownloadListener4WithSpeed {
    final UpdatingActivity this$0;
    
    public void blockEnd(DownloadTask param1DownloadTask, int param1Int, BlockInfo param1BlockInfo, SpeedCalculator param1SpeedCalculator) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1SpeedCalculator, "blockSpeed");
    }
    
    public void connectEnd(DownloadTask param1DownloadTask, int param1Int1, int param1Int2, Map<String, List<String>> param1Map) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1Map, "responseHeaderFields");
    }
    
    public void connectStart(DownloadTask param1DownloadTask, int param1Int, Map<String, List<String>> param1Map) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1Map, "requestHeaderFields");
    }
    
    public void infoReady(DownloadTask param1DownloadTask, BreakpointInfo param1BreakpointInfo, boolean param1Boolean, Listener4SpeedAssistExtend.Listener4SpeedModel param1Listener4SpeedModel) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1BreakpointInfo, "info");
      Intrinsics.checkNotNullParameter(param1Listener4SpeedModel, "model");
    }
    
    public void progress(DownloadTask param1DownloadTask, long param1Long, SpeedCalculator param1SpeedCalculator) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1SpeedCalculator, "taskSpeed");
    }
    
    public void progressBlock(DownloadTask param1DownloadTask, int param1Int, long param1Long, SpeedCalculator param1SpeedCalculator) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1SpeedCalculator, "blockSpeed");
    }
    
    public void taskEnd(DownloadTask param1DownloadTask, EndCause param1EndCause, Exception param1Exception, SpeedCalculator param1SpeedCalculator) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1EndCause, "cause");
      Intrinsics.checkNotNullParameter(param1SpeedCalculator, "taskSpeed");
      if (param1EndCause == EndCause.COMPLETED) {
        (UpdatingActivity.access$getBinding(UpdatingActivity.this)).ivUpdating1.setImageResource(R.drawable.ic_check);
        (UpdatingActivity.access$getBinding(UpdatingActivity.this)).tvUpdating1.setTextColor(ContextCompat.getColor((Context)UpdatingActivity.this, R.color.white));
        (UpdatingActivity.access$getBinding(UpdatingActivity.this)).ivDfuBanner1.setImageResource(R.drawable.dfu_update_1);
        String str1 = AppConfig.getUpdateFilePath();
        String str2 = AppConfig.getUpdateDfuFileName();
        if (FileUtils.isFileExists(str1 + "/" + str2)) {
          DfuUtils dfuUtils = DfuUtils.getInstance();
          UpdatingActivity updatingActivity = UpdatingActivity.this;
          Context context = (Context)updatingActivity;
          BleDevice bleDevice = updatingActivity.getMBle();
          Intrinsics.checkNotNull(bleDevice);
          String str6 = bleDevice.getMac();
          String str5 = UpdatingActivity.this.getDeviceName();
          String str3 = AppConfig.getUpdateFilePath();
          String str4 = AppConfig.getUpdateDfuFileName();
          dfuUtils.startUpdate(context, str6, str5, str3 + "/" + str4);
        } 
      } else {
        (UpdatingActivity.access$getBinding(UpdatingActivity.this)).tvUpdatingContent.setText(UpdatingActivity.this.getString(R.string.download_error));
        UpdatingActivity updatingActivity = UpdatingActivity.this;
        Context context = (Context)updatingActivity;
        String str = updatingActivity.getString(R.string.download_error);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(context, str);
        (UpdatingActivity.access$getBinding(UpdatingActivity.this)).tvFinish.setEnabled(true);
        MyApplication.Companion.getDefault().setIsdfuing(false);
        (UpdatingActivity.access$getBinding(UpdatingActivity.this)).tvFinish.setBackgroundResource(R.drawable.btn_confirm_shape);
        (UpdatingActivity.access$getBinding(UpdatingActivity.this)).tvFinish.setText(UpdatingActivity.this.getString(R.string.fail));
      } 
    }
    
    public void taskStart(DownloadTask param1DownloadTask) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/dfu/UpdatingActivity$onError$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class UpdatingActivity$onError$1 extends OnBindView<CustomDialog> {
    final int $error;
    
    final int $errorType;
    
    final String $message;
    
    final UpdatingActivity this$0;
    
    UpdatingActivity$onError$1(int param1Int2, String param1String, UpdatingActivity param1UpdatingActivity, int param1Int3) {
      super(param1Int3);
    }
    
    private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, UpdatingActivity param1UpdatingActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1UpdatingActivity.finish();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      int i = this.$error;
      int j = this.$errorType;
      String str = this.$message;
      UpdatingActivity updatingActivity = UpdatingActivity.this;
      ((TextView)param1View.findViewById(R.id.dialog_title)).setText("Error");
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText("Error Code:" + i + "\nError Type:" + j + "\nError Content:" + str);
      textView.setGravity(8388611);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new UpdatingActivity$onError$1$$ExternalSyntheticLambda0(param1CustomDialog, updatingActivity));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/dfu/UpdatingActivity$showBackDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class UpdatingActivity$showBackDialog$1 extends OnBindView<CustomDialog> {
    final UpdatingActivity this$0;
    
    UpdatingActivity$showBackDialog$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, UpdatingActivity param1UpdatingActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1UpdatingActivity.finish();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      UpdatingActivity updatingActivity = UpdatingActivity.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(updatingActivity.getString(R.string.upgrade_in_progress_tip));
      textView.setGravity(17);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new UpdatingActivity$showBackDialog$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new UpdatingActivity$showBackDialog$1$$ExternalSyntheticLambda1(param1CustomDialog, updatingActivity));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/dfu/UpdatingActivity$updateEquipmentVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class UpdatingActivity$updateEquipmentVersion$1 extends RxSubscriber<BaseBean> {
    UpdatingActivity$updateEquipmentVersion$1(UpdatingActivity param1UpdatingActivity) {
      super((Context)param1UpdatingActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null)
        int i = param1BaseBean.code; 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\dfu\UpdatingActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */