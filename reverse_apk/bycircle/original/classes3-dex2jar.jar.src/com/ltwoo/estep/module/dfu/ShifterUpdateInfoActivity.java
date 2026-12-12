package com.ltwoo.estep.module.dfu;

import android.content.Context;
import android.content.Intent;
import android.view.KeyEvent;
import android.view.View;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import com.blankj.utilcode.util.LogUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.bumptech.glide.Glide;
import com.clj.fastble.BleManager;
import com.clj.fastble.callback.BleNotifyCallback;
import com.clj.fastble.callback.BleWriteCallback;
import com.clj.fastble.data.BleDevice;
import com.clj.fastble.exception.BleException;
import com.clj.fastble.utils.HexUtil;
import com.kongzue.dialogx.dialogs.WaitDialog;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.ApiService;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.ble.BleDefinedUUIDs;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.ByteTransformUtil;
import com.ltwoo.estep.ble.Command_2501;
import com.ltwoo.estep.ble.Command_2503_B;
import com.ltwoo.estep.ble.DeviceType;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.ActDeviceUpdateInfoBinding;
import com.ltwoo.estep.module.device.detail_2601.manage.DeviceCheckUpdateBean;
import com.ltwoo.estep.utils.ExtensionsKt;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

@Metadata(d1 = {"\000H\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\005\n\002\020\013\n\002\b\004\n\002\020\002\n\002\b\006\n\002\030\002\n\002\b\003\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\033\032\0020\034H\026J\b\020\035\032\0020\034H\026J\b\020\036\032\0020\034H\024J\b\020\037\032\0020\034H\026J\032\020 \032\0020\0272\006\020!\032\0020\t2\b\020\"\032\004\030\0010#H\026J\020\020$\032\0020\0342\006\020%\032\0020\006H\002R\016\020\005\032\0020\006X\016¢\006\002\n\000R\016\020\007\032\0020\006X\016¢\006\002\n\000R\016\020\b\032\0020\tX\016¢\006\002\n\000R\016\020\n\032\0020\006X\016¢\006\002\n\000R\016\020\013\032\0020\006X\016¢\006\002\n\000R\023\020\f\032\004\030\0010\r¢\006\b\n\000\032\004\b\016\020\017R\032\020\020\032\0020\021X\016¢\006\016\n\000\032\004\b\022\020\023\"\004\b\024\020\025R\032\020\026\032\0020\027X\016¢\006\016\n\000\032\004\b\026\020\030\"\004\b\031\020\032¨\006&"}, d2 = {"Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;", "<init>", "()V", "updateContent", "", "downUrl", "updateType", "", "oldVersion", "newVersion", "mBle", "Lcom/clj/fastble/data/BleDevice;", "getMBle", "()Lcom/clj/fastble/data/BleDevice;", "deviceType", "Lcom/ltwoo/estep/ble/DeviceType;", "getDeviceType", "()Lcom/ltwoo/estep/ble/DeviceType;", "setDeviceType", "(Lcom/ltwoo/estep/ble/DeviceType;)V", "isForceUpgrade", "", "()Z", "setForceUpgrade", "(Z)V", "initData", "", "initView", "onDestroy", "initListener", "onKeyDown", "keyCode", "event", "Landroid/view/KeyEvent;", "getSoftRollVersion", "snNumber", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class ShifterUpdateInfoActivity extends BaseBindingActivity<ActDeviceUpdateInfoBinding> {
  private DeviceType deviceType = DeviceType.TYPE_2300;
  
  private String downUrl = "";
  
  private boolean isForceUpgrade;
  
  private final BleDevice mBle = BleTool.INSTANCE.getMShifterDevice();
  
  private String newVersion = "";
  
  private String oldVersion = "";
  
  private String updateContent = "";
  
  private int updateType;
  
  private final void getSoftRollVersion(String paramString) {
    if (Intrinsics.areEqual(this.oldVersion, ""))
      return; 
    String str = paramString.substring(0, 9);
    Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
    ApiService apiService = RetrofitManager.INSTANCE.getService();
    Pair pair2 = TuplesKt.to("deviceType", str);
    Pair pair1 = TuplesKt.to("srVersion", this.oldVersion);
    paramString = paramString.substring(9, 11);
    Intrinsics.checkNotNullExpressionValue(paramString, "substring(...)");
    apiService.getShifterVersion(MapsKt.hashMapOf(new Pair[] { pair2, pair1, TuplesKt.to("hardwareNum", paramString) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new ShifterUpdateInfoActivity$getSoftRollVersion$1());
  }
  
  private static final void initListener$lambda$0(ShifterUpdateInfoActivity paramShifterUpdateInfoActivity, View paramView) {
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2503_B.INSTANCE.getC_2F0100();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    paramShifterUpdateInfoActivity.finish();
  }
  
  private static final void initListener$lambda$1(ShifterUpdateInfoActivity paramShifterUpdateInfoActivity, View paramView) {
    if (paramShifterUpdateInfoActivity.deviceType == DeviceType.TYPE_2900) {
      paramShifterUpdateInfoActivity.startActivity((new Intent((Context)paramShifterUpdateInfoActivity, Shifter2900UpdatingActivity.class)).putExtra("downUrl", paramShifterUpdateInfoActivity.downUrl));
    } else {
      paramShifterUpdateInfoActivity.startActivity((new Intent((Context)paramShifterUpdateInfoActivity, ShifterDFUActivity.class)).putExtra("downUrl", paramShifterUpdateInfoActivity.downUrl));
    } 
  }
  
  public final DeviceType getDeviceType() {
    return this.deviceType;
  }
  
  public final BleDevice getMBle() {
    return this.mBle;
  }
  
  public void initData() {
    ((ActDeviceUpdateInfoBinding)getBinding()).include4.tvTitle.setText(getString(R.string.update_device));
    String str = getIntent().getStringExtra("snNumber");
    Intrinsics.checkNotNull(str);
    this.deviceType = DeviceType.Companion.getType$default(DeviceType.Companion, str, null, 2, null);
    this.isForceUpgrade = getIntent().getBooleanExtra("isForceUpgrade", false);
    if (this.deviceType == DeviceType.TYPE_2900) {
      TextView textView;
      if (this.isForceUpgrade) {
        ((ActDeviceUpdateInfoBinding)getBinding()).llContent.setVisibility(0);
        ((ActDeviceUpdateInfoBinding)getBinding()).tvNewVersion.setVisibility(0);
        ((ActDeviceUpdateInfoBinding)getBinding()).tvUpdate.setVisibility(0);
        ((ActDeviceUpdateInfoBinding)getBinding()).tvVersionTitle.setText(getString(R.string.new_version_found));
        Glide.with((FragmentActivity)this).load(Integer.valueOf(R.drawable.need_update)).into(((ActDeviceUpdateInfoBinding)getBinding()).firmwareUpdateIcon);
        str = getIntent().getStringExtra("updateContent");
        Intrinsics.checkNotNull(str);
        this.updateContent = str;
        str = getIntent().getStringExtra("downUrl");
        Intrinsics.checkNotNull(str);
        this.downUrl = str;
        this.updateType = getIntent().getIntExtra("updateType", 1);
        str = getIntent().getStringExtra("newVersion");
        Intrinsics.checkNotNull(str);
        this.newVersion = str;
        textView = ((ActDeviceUpdateInfoBinding)getBinding()).tvNewVersion;
        String str1 = getString(R.string.latest_version);
        String str2 = this.newVersion;
        textView.setText(str1 + ": " + str2);
        ((ActDeviceUpdateInfoBinding)getBinding()).tvUpdateContent.setText(ExtensionsKt.replaceBr(this.updateContent));
      } else {
        String str1 = getIntent().getStringExtra("sVersion");
        Intrinsics.checkNotNull(str1);
        this.oldVersion = str1;
        TextView textView1 = ((ActDeviceUpdateInfoBinding)getBinding()).tvOldVersion;
        String str2 = getString(R.string.current_version);
        str1 = this.oldVersion;
        textView1.setText(str2 + ": " + str1);
        getSoftRollVersion((String)textView);
      } 
    } else {
      BleManager.getInstance().notify(this.mBle, BleDefinedUUIDs.Service.NORDIC_UART.toString(), BleDefinedUUIDs.Characteristic.TX_CHARACTERISTIC.toString(), new ShifterUpdateInfoActivity$initData$1());
    } 
  }
  
  public void initListener() {
    ((ActDeviceUpdateInfoBinding)getBinding()).include4.ivBack.setOnClickListener(new ShifterUpdateInfoActivity$$ExternalSyntheticLambda0(this));
    ((ActDeviceUpdateInfoBinding)getBinding()).tvUpdate.setOnClickListener(new ShifterUpdateInfoActivity$$ExternalSyntheticLambda1(this));
  }
  
  public void initView() {}
  
  public final boolean isForceUpgrade() {
    return this.isForceUpgrade;
  }
  
  protected void onDestroy() {
    super.onDestroy();
    BleManager.getInstance().stopNotify(this.mBle, BleDefinedUUIDs.Service.NORDIC_UART.toString(), BleDefinedUUIDs.Characteristic.TX_CHARACTERISTIC.toString());
  }
  
  public boolean onKeyDown(int paramInt, KeyEvent paramKeyEvent) {
    if (paramInt == 4) {
      Intrinsics.checkNotNull(paramKeyEvent);
      if (paramKeyEvent.getAction() == 0) {
        BleTool bleTool = BleTool.INSTANCE;
        String str2 = InstructChar.getSEND_HEAD_2501();
        String str1 = Command_2503_B.INSTANCE.getC_2F0100();
        BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
      } 
    } 
    return super.onKeyDown(paramInt, paramKeyEvent);
  }
  
  public final void setDeviceType(DeviceType paramDeviceType) {
    Intrinsics.checkNotNullParameter(paramDeviceType, "<set-?>");
    this.deviceType = paramDeviceType;
  }
  
  public final void setForceUpgrade(boolean paramBoolean) {
    this.isForceUpgrade = paramBoolean;
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$getSoftRollVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ShifterUpdateInfoActivity$getSoftRollVersion$1 extends RxSubscriber<DeviceCheckUpdateBean> {
    final ShifterUpdateInfoActivity this$0;
    
    ShifterUpdateInfoActivity$getSoftRollVersion$1() {
      super((Context)param1ShifterUpdateInfoActivity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DeviceCheckUpdateBean param1DeviceCheckUpdateBean) {
      if (param1DeviceCheckUpdateBean != null) {
        ShifterUpdateInfoActivity shifterUpdateInfoActivity = ShifterUpdateInfoActivity.this;
        if (param1DeviceCheckUpdateBean.code == 200) {
          if (param1DeviceCheckUpdateBean.data != null) {
            shifterUpdateInfoActivity.updateContent = param1DeviceCheckUpdateBean.data.content;
            shifterUpdateInfoActivity.downUrl = param1DeviceCheckUpdateBean.data.downUrl;
            shifterUpdateInfoActivity.updateType = param1DeviceCheckUpdateBean.data.updateType;
            shifterUpdateInfoActivity.newVersion = param1DeviceCheckUpdateBean.data.version;
            TextView textView = (ShifterUpdateInfoActivity.access$getBinding(shifterUpdateInfoActivity)).tvNewVersion;
            String str1 = shifterUpdateInfoActivity.getString(R.string.latest_version);
            String str2 = shifterUpdateInfoActivity.newVersion;
            textView.setText(str1 + ": " + str2);
            (ShifterUpdateInfoActivity.access$getBinding(shifterUpdateInfoActivity)).tvUpdateContent.setText(ExtensionsKt.replaceBr(shifterUpdateInfoActivity.updateContent));
          } 
          if (shifterUpdateInfoActivity.updateType == 0) {
            (ShifterUpdateInfoActivity.access$getBinding(shifterUpdateInfoActivity)).llContent.setVisibility(8);
            (ShifterUpdateInfoActivity.access$getBinding(shifterUpdateInfoActivity)).tvNewVersion.setVisibility(8);
            (ShifterUpdateInfoActivity.access$getBinding(shifterUpdateInfoActivity)).tvUpdate.setVisibility(8);
            (ShifterUpdateInfoActivity.access$getBinding(shifterUpdateInfoActivity)).tvVersionTitle.setText(shifterUpdateInfoActivity.getString(R.string.currently_the_latest_version));
            Glide.with((FragmentActivity)shifterUpdateInfoActivity).load(Integer.valueOf(R.drawable.newest)).into((ShifterUpdateInfoActivity.access$getBinding(shifterUpdateInfoActivity)).firmwareUpdateIcon);
          } else {
            (ShifterUpdateInfoActivity.access$getBinding(shifterUpdateInfoActivity)).llContent.setVisibility(0);
            (ShifterUpdateInfoActivity.access$getBinding(shifterUpdateInfoActivity)).tvNewVersion.setVisibility(0);
            (ShifterUpdateInfoActivity.access$getBinding(shifterUpdateInfoActivity)).tvUpdate.setVisibility(0);
            (ShifterUpdateInfoActivity.access$getBinding(shifterUpdateInfoActivity)).tvVersionTitle.setText(shifterUpdateInfoActivity.getString(R.string.new_version_found));
            Glide.with((FragmentActivity)shifterUpdateInfoActivity).load(Integer.valueOf(R.drawable.need_update)).into((ShifterUpdateInfoActivity.access$getBinding(shifterUpdateInfoActivity)).firmwareUpdateIcon);
          } 
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000!\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\020\022\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\022\020\004\032\0020\0032\b\020\005\032\004\030\0010\006H\026J\022\020\007\032\0020\0032\b\020\b\032\004\030\0010\tH\026¨\006\n"}, d2 = {"com/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1", "Lcom/clj/fastble/callback/BleNotifyCallback;", "onNotifySuccess", "", "onNotifyFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "onCharacteristicChanged", "data", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ShifterUpdateInfoActivity$initData$1 extends BleNotifyCallback {
    final ShifterUpdateInfoActivity this$0;
    
    private static final void onNotifySuccess$lambda$0(ShifterUpdateInfoActivity param1ShifterUpdateInfoActivity) {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_0B00();
      str2 = str1 + str2;
      ShifterUpdateInfoActivity$initData$1$onNotifySuccess$1$1 shifterUpdateInfoActivity$initData$1$onNotifySuccess$1$1 = new ShifterUpdateInfoActivity$initData$1$onNotifySuccess$1$1();
      BleDevice bleDevice = param1ShifterUpdateInfoActivity.getMBle();
      Intrinsics.checkNotNull(bleDevice);
      bleTool.sendInstruct(str2, shifterUpdateInfoActivity$initData$1$onNotifySuccess$1$1, bleDevice);
    }
    
    public void onCharacteristicChanged(byte[] param1ArrayOfbyte) {
      String str1 = ByteTransformUtil.bytesToHex(param1ArrayOfbyte);
      Intrinsics.checkNotNullExpressionValue(str1, "bytesToHex(...)");
      str1 = str1.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
      CharSequence charSequence1 = str1;
      String str2 = InstructChar.getANSWER_HEAD_2501();
      CharSequence charSequence2 = str2 + "0B01";
      byte b = 0;
      if (StringsKt.contains$default(charSequence1, charSequence2, false, 2, null)) {
        BleTool bleTool = BleTool.INSTANCE;
        str1 = str1.substring(18, 20);
        Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
        CharSequence charSequence = ExtensionsKt.addZeroForNum(bleTool.getRealData(str1), 3);
        str1 = "";
        while (b < charSequence.length()) {
          char c = charSequence.charAt(b);
          str1 = str1 + "." + c;
          b++;
        } 
        ShifterUpdateInfoActivity shifterUpdateInfoActivity2 = ShifterUpdateInfoActivity.this;
        str1 = str1.substring(1);
        Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
        shifterUpdateInfoActivity2.oldVersion = "v" + str1;
        TextView textView = (ShifterUpdateInfoActivity.access$getBinding(ShifterUpdateInfoActivity.this)).tvOldVersion;
        charSequence2 = ShifterUpdateInfoActivity.this.getString(R.string.current_version);
        str1 = ShifterUpdateInfoActivity.this.oldVersion;
        textView.setText(charSequence2 + ": " + str1);
        ShifterUpdateInfoActivity shifterUpdateInfoActivity1 = ShifterUpdateInfoActivity.this;
        String str = shifterUpdateInfoActivity1.getIntent().getStringExtra("snNumber");
        Intrinsics.checkNotNull(str);
        shifterUpdateInfoActivity1.getSoftRollVersion(str);
      } 
    }
    
    public void onNotifyFailure(BleException param1BleException) {}
    
    public void onNotifySuccess() {
      ThreadUtils.runOnUiThreadDelayed(new ShifterUpdateInfoActivity$initData$1$$ExternalSyntheticLambda0(ShifterUpdateInfoActivity.this), 100L);
    }
    
    @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J \020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\006\020\007\032\0020\bH\026J\020\020\t\032\0020\0032\006\020\n\032\0020\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1$onNotifySuccess$1$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class ShifterUpdateInfoActivity$initData$1$onNotifySuccess$1$1 extends BleWriteCallback {
      public void onWriteFailure(BleException param1BleException) {
        Intrinsics.checkNotNullParameter(param1BleException, "exception");
        WaitDialog.dismiss();
      }
      
      public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
        Intrinsics.checkNotNullParameter(param1ArrayOfbyte, "justWrite");
        LogUtils.eTag("onSuccessWhite", new Object[] { HexUtil.formatHexString(param1ArrayOfbyte, true) });
      }
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J \020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\006\020\007\032\0020\bH\026J\020\020\t\032\0020\0032\006\020\n\032\0020\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1$onNotifySuccess$1$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ShifterUpdateInfoActivity$initData$1$onNotifySuccess$1$1 extends BleWriteCallback {
    public void onWriteFailure(BleException param1BleException) {
      Intrinsics.checkNotNullParameter(param1BleException, "exception");
      WaitDialog.dismiss();
    }
    
    public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
      Intrinsics.checkNotNullParameter(param1ArrayOfbyte, "justWrite");
      LogUtils.eTag("onSuccessWhite", new Object[] { HexUtil.formatHexString(param1ArrayOfbyte, true) });
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\dfu\ShifterUpdateInfoActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */