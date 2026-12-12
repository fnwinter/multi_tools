package com.ltwoo.estep.module.device.detail_2501.manage;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.util.Log;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import com.aigestudio.wheelpicker.WheelPicker;
import com.blankj.utilcode.util.ActivityUtils;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.KeyboardUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.clj.fastble.callback.BleWriteCallback;
import com.clj.fastble.data.BleDevice;
import com.clj.fastble.exception.BleException;
import com.kongzue.dialogx.dialogs.CustomDialog;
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
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.Command_2501;
import com.ltwoo.estep.ble.Command_2503_B;
import com.ltwoo.estep.ble.DeviceType;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.Act2501DeviceManageBinding;
import com.ltwoo.estep.module.device.detail_2202.SoftRollTwoVersionBean;
import com.ltwoo.estep.module.device.detail_2501.Detail2501Activity;
import com.ltwoo.estep.module.device.detail_2501.DeviceConfig2501;
import com.ltwoo.estep.module.device.detail_2501.event.PasswordEvent;
import com.ltwoo.estep.module.device.detail_2504.Detail2504Activity;
import com.ltwoo.estep.module.device.detail_2601.manage.DeviceCheckUpdateBean;
import com.ltwoo.estep.module.dfu.FDUpdateInfoActivity;
import com.ltwoo.estep.module.dfu.RDUpdateInfoActivity;
import com.ltwoo.estep.module.dfu.ShifterUpdateInfoActivity;
import com.ltwoo.estep.module.main.WebViewActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.utils.TipEnum;
import com.wynsbin.vciv.VerificationCodeInputView;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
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
import kotlin.jvm.internal.Ref;
import kotlin.text.CharsKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\0000\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\004\n\002\020\b\n\002\b\005\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\021\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\020\032\0020\021H\026J\020\020\022\032\0020\0212\006\020\023\032\0020\024H\007J\b\020\025\032\0020\021H\026J\b\020\026\032\0020\021H\026J\020\020\027\032\0020\0212\006\020\030\032\0020\006H\002J\030\020\031\032\0020\0212\006\020\032\032\0020\0062\006\020\033\032\0020\006H\002J\020\020\034\032\0020\0212\006\020\030\032\0020\006H\002J\016\020\035\032\0020\0212\006\020\036\032\0020\006J\026\020\037\032\0020\0212\006\020 \032\0020\0062\006\020!\032\0020\006J\016\020\"\032\0020\0212\006\020#\032\0020\013J\b\020$\032\0020\021H\024R\016\020\005\032\0020\006X\016¢\006\002\n\000R\016\020\007\032\0020\006X\016¢\006\002\n\000R\016\020\b\032\0020\006X\016¢\006\002\n\000R\016\020\t\032\0020\006X\016¢\006\002\n\000R\016\020\n\032\0020\013X\016¢\006\002\n\000R\016\020\f\032\0020\013X\016¢\006\002\n\000R\016\020\r\032\0020\013X\016¢\006\002\n\000R\016\020\016\032\0020\006X\016¢\006\002\n\000R\016\020\017\032\0020\006X\016¢\006\002\n\000¨\006%"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/Act2501DeviceManageBinding;", "<init>", "()V", "updateContent", "", "downUrl", "newVersion", "oldVersion", "updateType", "", "backShiftTimes", "frontShiftTimes", "shift_level", "shift_speed", "initData", "", "onEvent", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "initView", "initListener", "forceUpgradeDeviceTypes", "snNumber", "getForceUpgradeVersion", "deviceType", "hardwareNum", "getSoftRollVersion", "saveEquipmentData", "speed", "updatePassword", "oldPwd", "newPwd", "showShiftSpeedDialog", "version", "onDestroy", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class DeviceManage2501Activity extends BaseBindingActivity<Act2501DeviceManageBinding> {
  private int backShiftTimes;
  
  private String downUrl = "";
  
  private int frontShiftTimes;
  
  private String newVersion = "";
  
  private String oldVersion = "";
  
  private String shift_level = "";
  
  private String shift_speed = "";
  
  private String updateContent = "";
  
  private int updateType;
  
  private final void forceUpgradeDeviceTypes(String paramString) {
    RetrofitManager.INSTANCE.getService().forceUpgradeDeviceTypes(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", paramString) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage2501Activity$forceUpgradeDeviceTypes$1());
  }
  
  private final void getForceUpgradeVersion(String paramString1, String paramString2) {
    RetrofitManager.INSTANCE.getService().getForceUpgradeVersion(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("deviceType", paramString1), TuplesKt.to("hardwareNum", paramString2) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage2501Activity$getForceUpgradeVersion$1(paramString1));
  }
  
  private final void getSoftRollVersion(String paramString) {
    if (Intrinsics.areEqual(this.oldVersion, ""))
      return; 
    RetrofitManager.INSTANCE.getService().getSoftRollVersion(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("snNumber", paramString), TuplesKt.to("srVersion", this.oldVersion) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage2501Activity$getSoftRollVersion$1());
  }
  
  private static final void initListener$lambda$1(DeviceManage2501Activity paramDeviceManage2501Activity, View paramView) {
    paramDeviceManage2501Activity.finish();
  }
  
  private static final void initListener$lambda$10(DeviceManage2501Activity paramDeviceManage2501Activity, View paramView) {
    String str;
    if (((Act2501DeviceManageBinding)paramDeviceManage2501Activity.getBinding()).sbOneTouch.isChecked()) {
      ((Act2501DeviceManageBinding)paramDeviceManage2501Activity.getBinding()).sbOneTouch.setCheckedNoEvent(true);
      ((Act2501DeviceManageBinding)paramDeviceManage2501Activity.getBinding()).sbOneTouch.setThumbDrawableRes(R.drawable.switch_thumb);
      BleTool bleTool = BleTool.INSTANCE;
      str = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_1B0101();
      BleTool.sendInstruct$default(bleTool, str + str1, null, null, 6, null);
    } else {
      ((Act2501DeviceManageBinding)str.getBinding()).sbOneTouch.setCheckedNoEvent(false);
      ((Act2501DeviceManageBinding)str.getBinding()).sbOneTouch.setThumbDrawableRes(R.drawable.switch_thumb_2);
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      str = Command_2501.INSTANCE.getC_1B0100();
      BleTool.sendInstruct$default(bleTool, str1 + str, null, null, 6, null);
    } 
  }
  
  private static final void initListener$lambda$11(DeviceManage2501Activity paramDeviceManage2501Activity, View paramView) {
    String str;
    if (((Act2501DeviceManageBinding)paramDeviceManage2501Activity.getBinding()).swGearProtect.isChecked()) {
      ((Act2501DeviceManageBinding)paramDeviceManage2501Activity.getBinding()).swGearProtect.setCheckedNoEvent(true);
      ((Act2501DeviceManageBinding)paramDeviceManage2501Activity.getBinding()).swGearProtect.setThumbDrawableRes(R.drawable.switch_thumb);
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      str = Command_2501.INSTANCE.getC_120101();
      BleTool.sendInstruct$default(bleTool, str1 + str, null, null, 6, null);
    } else {
      ((Act2501DeviceManageBinding)str.getBinding()).swGearProtect.setCheckedNoEvent(false);
      ((Act2501DeviceManageBinding)str.getBinding()).swGearProtect.setThumbDrawableRes(R.drawable.switch_thumb_2);
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_120100();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    } 
  }
  
  private static final void initListener$lambda$12(DeviceManage2501Activity paramDeviceManage2501Activity, View paramView) {
    paramDeviceManage2501Activity.showShiftSpeedDialog(Integer.parseInt(DeviceConfig2501.INSTANCE.getFirmware_version()));
  }
  
  private static final void initListener$lambda$13(DeviceManage2501Activity paramDeviceManage2501Activity, View paramView) {
    CustomDialog.build().setMaskColor(paramDeviceManage2501Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2501Activity$initListener$13$1(R.layout.dialog_select_shifter)).show();
  }
  
  private static final void initListener$lambda$14(DeviceManage2501Activity paramDeviceManage2501Activity, View paramView) {
    CustomDialog.build().setMaskColor(paramDeviceManage2501Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2501Activity$initListener$14$1(R.layout.dialog_tip)).show();
  }
  
  private static final void initListener$lambda$15(DeviceManage2501Activity paramDeviceManage2501Activity, View paramView) {
    // Byte code:
    //   0: getstatic com/ltwoo/estep/ble/BleTool.INSTANCE : Lcom/ltwoo/estep/ble/BleTool;
    //   3: invokevirtual getMBleDevice : ()Lcom/clj/fastble/data/BleDevice;
    //   6: astore_1
    //   7: aload_1
    //   8: ifnull -> 22
    //   11: aload_1
    //   12: invokevirtual getName : ()Ljava/lang/String;
    //   15: astore_2
    //   16: aload_2
    //   17: astore_1
    //   18: aload_2
    //   19: ifnonnull -> 25
    //   22: ldc ''
    //   24: astore_1
    //   25: aload_0
    //   26: aload_1
    //   27: invokespecial forceUpgradeDeviceTypes : (Ljava/lang/String;)V
    //   30: return
  }
  
  private static final void initListener$lambda$2(DeviceManage2501Activity paramDeviceManage2501Activity, View paramView) {
    AppConfig.AppStateEnum appStateEnum = AppConfig.getAppState();
    int i = WhenMappings.$EnumSwitchMapping$1[appStateEnum.ordinal()];
    if (i != 1 && i != 2) {
      if (i == 3 || i == 4) {
        ExtensionsKt.showMenuTipDialog$default((Context)paramDeviceManage2501Activity, null, 1, null);
        return;
      } 
      throw new NoWhenBranchMatchedException();
    } 
    paramDeviceManage2501Activity.startActivity((new Intent((Context)paramDeviceManage2501Activity, WebViewActivity.class)).putExtra("title", paramDeviceManage2501Activity.getString(R.string.instructions)).putExtra("url", AppConfig.getManual_html_url()));
  }
  
  private static final void initListener$lambda$3(DeviceManage2501Activity paramDeviceManage2501Activity, View paramView) {
    AppConfig.AppStateEnum appStateEnum = AppConfig.getAppState();
    int i = WhenMappings.$EnumSwitchMapping$1[appStateEnum.ordinal()];
    if (i != 1) {
      if (i != 2) {
        ExtensionsKt.showMenuTipDialog$default((Context)paramDeviceManage2501Activity, null, 1, null);
      } else {
        ExtensionsKt.showMenuTipDialog((Context)paramDeviceManage2501Activity, TipEnum.NOT_LOGIN);
      } 
    } else {
      CustomDialog.build().setMaskColor(paramDeviceManage2501Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2501Activity$initListener$3$1(R.layout.dialog_input_password)).show();
    } 
  }
  
  private static final void initListener$lambda$4(DeviceManage2501Activity paramDeviceManage2501Activity, View paramView) {
    ArrayList<String> arrayList = new ArrayList();
    for (byte b = 10; b < 13; b++)
      arrayList.add(b + "S"); 
    CustomDialog.build().setMaskColor(paramDeviceManage2501Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2501Activity$initListener$4$1(paramDeviceManage2501Activity, R.layout.dialog_menu)).setDialogLifecycleCallback(new DeviceManage2501Activity$initListener$4$2(arrayList)).show();
  }
  
  private static final void initListener$lambda$5(DeviceManage2501Activity paramDeviceManage2501Activity, View paramView) {
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN && BleTool.INSTANCE.isBind()) {
      paramDeviceManage2501Activity.startActivity((new Intent((Context)paramDeviceManage2501Activity, RDUpdateInfoActivity.class)).putExtra("updateContent", paramDeviceManage2501Activity.updateContent).putExtra("downUrl", paramDeviceManage2501Activity.downUrl).putExtra("updateType", paramDeviceManage2501Activity.updateType).putExtra("oldVersion", paramDeviceManage2501Activity.oldVersion).putExtra("newVersion", paramDeviceManage2501Activity.newVersion));
    } else {
      ExtensionsKt.showMenuTipDialog((Context)paramDeviceManage2501Activity, TipEnum.NOT_LOGIN);
    } 
  }
  
  private static final void initListener$lambda$6(DeviceManage2501Activity paramDeviceManage2501Activity, View paramView) {
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN && BleTool.INSTANCE.isBind()) {
      ExtensionsKt.startActivity((Context)paramDeviceManage2501Activity, FDUpdateInfoActivity.class);
    } else {
      ExtensionsKt.showMenuTipDialog((Context)paramDeviceManage2501Activity, TipEnum.NOT_LOGIN);
    } 
  }
  
  private static final void initListener$lambda$7(DeviceManage2501Activity paramDeviceManage2501Activity, View paramView) {
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN || AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_NOT_LOGIN) {
      CustomDialog.build().setMaskColor(paramDeviceManage2501Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2501Activity$initListener$7$1(R.layout.dialog_tip_2)).setDialogLifecycleCallback(new DeviceManage2501Activity$initListener$7$2()).show();
      return;
    } 
    ExtensionsKt.showMenuTipDialog$default((Context)paramDeviceManage2501Activity, null, 1, null);
  }
  
  private static final void initListener$lambda$8(View paramView) {
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_1400();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
  }
  
  private static final void initListener$lambda$9(DeviceManage2501Activity paramDeviceManage2501Activity, View paramView) {
    CustomDialog.build().setMaskColor(paramDeviceManage2501Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2501Activity$initListener$9$1(R.layout.dialog_tip)).show();
  }
  
  private static final void onEvent$lambda$0(String paramString1, DeviceManage2501Activity paramDeviceManage2501Activity, String paramString2) {
    BleTool bleTool;
    Intrinsics.checkNotNull(paramString1);
    String str = paramString1.substring(14, 16);
    Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
    if (Intrinsics.areEqual(str, "11")) {
      paramString1 = paramString1.substring(28, 30);
      Intrinsics.checkNotNullExpressionValue(paramString1, "substring(...)");
      if (Intrinsics.areEqual(paramString1, "00")) {
        ((Act2501DeviceManageBinding)paramDeviceManage2501Activity.getBinding()).sbOneTouch.setCheckedNoEvent(false);
        ((Act2501DeviceManageBinding)paramDeviceManage2501Activity.getBinding()).sbOneTouch.setThumbDrawableRes(R.drawable.switch_thumb_2);
      } else {
        ((Act2501DeviceManageBinding)paramDeviceManage2501Activity.getBinding()).sbOneTouch.setCheckedNoEvent(true);
        ((Act2501DeviceManageBinding)paramDeviceManage2501Activity.getBinding()).sbOneTouch.setThumbDrawableRes(R.drawable.switch_thumb);
      } 
      bleTool = BleTool.INSTANCE;
      paramString1 = InstructChar.getSEND_HEAD_2501();
      paramString2 = Command_2501.INSTANCE.getC_0900();
      BleTool.sendInstruct$default(bleTool, paramString1 + paramString2, null, null, 6, null);
    } else {
      String str1;
      str = paramString1;
      if (StringsKt.contains$default(str, paramString2 + "09", false, 2, null)) {
        DeviceType deviceType1 = BleTool.INSTANCE.getDeviceType();
        DeviceType deviceType2 = DeviceType.TYPE_2501;
        paramString2 = "";
        if ((deviceType1 == deviceType2 && Integer.parseInt(DeviceConfig2501.INSTANCE.getFirmware_version()) == 13) || BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2503 || BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2504 || BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2504_B || BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2503_B) {
          str1 = paramString1.substring(36, 38);
          Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
          ((DeviceManage2501Activity)bleTool).shift_level = str1;
          str1 = paramString1.substring(38, 40);
          Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
          ((DeviceManage2501Activity)bleTool).shift_speed = str1;
          str1 = ((DeviceManage2501Activity)bleTool).shift_level;
          switch (str1.hashCode()) {
            case 1538:
              if (!str1.equals("02"))
                break; 
              paramString2 = bleTool.getString(R.string.high_txt);
              break;
            case 1537:
              if (!str1.equals("01"))
                break; 
              paramString2 = bleTool.getString(R.string.middle_txt);
              break;
            case 1536:
              if (!str1.equals("00"))
                break; 
              paramString2 = bleTool.getString(R.string.low_txt);
              break;
          } 
          Intrinsics.checkNotNull(paramString2);
          ((Act2501DeviceManageBinding)bleTool.getBinding()).tvShiftSpeed.setText(paramString2);
        } else {
          str1 = paramString1.substring(36, 38);
          Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
          switch (str1.hashCode()) {
            case 1538:
              if (!str1.equals("02"))
                break; 
              paramString2 = bleTool.getString(R.string.high_txt);
              break;
            case 1537:
              if (!str1.equals("01"))
                break; 
              paramString2 = bleTool.getString(R.string.middle_txt);
              break;
            case 1536:
              if (!str1.equals("00"))
                break; 
              paramString2 = bleTool.getString(R.string.low_txt);
              break;
          } 
          Intrinsics.checkNotNull(paramString2);
          ((Act2501DeviceManageBinding)bleTool.getBinding()).tvShiftSpeed.setText(paramString2);
        } 
        paramString1 = paramString1.substring(32, 34);
        Intrinsics.checkNotNullExpressionValue(paramString1, "substring(...)");
        if (Intrinsics.areEqual(paramString1, "00")) {
          ((Act2501DeviceManageBinding)bleTool.getBinding()).swGearProtect.setCheckedNoEvent(false);
          ((Act2501DeviceManageBinding)bleTool.getBinding()).swGearProtect.setThumbDrawableRes(R.drawable.switch_thumb_2);
        } else {
          ((Act2501DeviceManageBinding)bleTool.getBinding()).swGearProtect.setCheckedNoEvent(true);
          ((Act2501DeviceManageBinding)bleTool.getBinding()).swGearProtect.setThumbDrawableRes(R.drawable.switch_thumb);
        } 
      } else {
        BleTool bleTool1;
        if (StringsKt.contains$default(str1, paramString2 + "14", false, 2, null)) {
          bleTool1 = BleTool.INSTANCE;
          str1 = paramString1.substring(22, 26);
          Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
          int i = Integer.parseInt(bleTool1.getRealData(str1));
          bleTool1 = BleTool.INSTANCE;
          paramString1 = paramString1.substring(18, 22);
          Intrinsics.checkNotNullExpressionValue(paramString1, "substring(...)");
          ((DeviceManage2501Activity)bleTool).backShiftTimes = i + Integer.parseInt(bleTool1.getRealData(paramString1)) * 65536;
        } else {
          String str2;
          if (StringsKt.contains$default(str1, bleTool1 + "15", false, 2, null)) {
            bleTool1 = BleTool.INSTANCE;
            str1 = paramString1.substring(22, 26);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            int i = Integer.parseInt(bleTool1.getRealData(str1));
            bleTool1 = BleTool.INSTANCE;
            paramString1 = paramString1.substring(18, 22);
            Intrinsics.checkNotNullExpressionValue(paramString1, "substring(...)");
            ((DeviceManage2501Activity)bleTool).frontShiftTimes = i + Integer.parseInt(bleTool1.getRealData(paramString1)) * 65536;
            ((Act2501DeviceManageBinding)bleTool.getBinding()).tv2501ShiftTimes.setText(String.valueOf(((DeviceManage2501Activity)bleTool).backShiftTimes + ((DeviceManage2501Activity)bleTool).frontShiftTimes));
            bleTool1 = BleTool.INSTANCE;
            paramString1 = InstructChar.getSEND_HEAD_2501();
            str2 = Command_2501.INSTANCE.getC_1100();
            BleTool.sendInstruct$default(bleTool1, paramString1 + str2, null, null, 6, null);
          } else if (StringsKt.contains$default(str1, bleTool1 + "2F01FF", false, 2, null)) {
            ExtensionsKt.finishSpeciallyActivity(ShifterUpdateInfoActivity.class, true);
            ExtensionsKt.finishSpeciallyActivity(SearchShifterActivity.class, true);
            Context context = (Context)str2;
            str2 = str2.getString(R.string.shifter_connection_timed_out);
            Intrinsics.checkNotNullExpressionValue(str2, "getString(...)");
            ExtensionsKt.showToast(context, str2);
          } 
        } 
      } 
    } 
  }
  
  public void initData() {
    ((Act2501DeviceManageBinding)getBinding()).include2.tvTitle.setText(getString(R.string.firmware_management));
    TextView textView = ((Act2501DeviceManageBinding)getBinding()).tv2501Speed;
    int i = DeviceConfig2501.INSTANCE.getSpeed();
    textView.setText(i + "S");
    DeviceType deviceType = BleTool.INSTANCE.getDeviceType();
    if (deviceType == null) {
      i = -1;
    } else {
      i = WhenMappings.$EnumSwitchMapping$0[deviceType.ordinal()];
    } 
    if (i != 1 && i != 2 && i != 3) {
      i = 0;
    } else {
      i = 8;
    } 
    ((Act2501DeviceManageBinding)getBinding()).clDeviceFrontUpdate.setVisibility(i);
    ((Act2501DeviceManageBinding)getBinding()).clOneTouch.setVisibility(i);
    ((Act2501DeviceManageBinding)getBinding()).clGearProtect.setVisibility(i);
    BuildersKt.launch$default((CoroutineScope)LifecycleOwnerKt.getLifecycleScope((LifecycleOwner)this), null, null, new DeviceManage2501Activity$initData$1(null), 3, null);
  }
  
  public void initListener() {
    ((Act2501DeviceManageBinding)getBinding()).include2.ivBack.setOnClickListener(new DeviceManage2501Activity$$ExternalSyntheticLambda7(this));
    ((Act2501DeviceManageBinding)getBinding()).deviceInstructions.setOnClickListener(new DeviceManage2501Activity$$ExternalSyntheticLambda13(this));
    ((Act2501DeviceManageBinding)getBinding()).clAlterDevicePwd.setOnClickListener(new DeviceManage2501Activity$$ExternalSyntheticLambda14(this));
    ((Act2501DeviceManageBinding)getBinding()).clSpeed.setOnClickListener(new DeviceManage2501Activity$$ExternalSyntheticLambda15(this));
    ((Act2501DeviceManageBinding)getBinding()).clDeviceUpdate.setOnClickListener(new DeviceManage2501Activity$$ExternalSyntheticLambda1(this));
    ((Act2501DeviceManageBinding)getBinding()).clDeviceFrontUpdate.setOnClickListener(new DeviceManage2501Activity$$ExternalSyntheticLambda2(this));
    ClickUtils.applySingleDebouncing((View)((Act2501DeviceManageBinding)getBinding()).clShifterDeviceUpdate, 500L, new DeviceManage2501Activity$$ExternalSyntheticLambda3(this));
    ClickUtils.applySingleDebouncing((View)((Act2501DeviceManageBinding)getBinding()).ivRefreshTimes, 1000L, new DeviceManage2501Activity$$ExternalSyntheticLambda4());
    ClickUtils.applySingleDebouncing((View)((Act2501DeviceManageBinding)getBinding()).clReset, 1000L, new DeviceManage2501Activity$$ExternalSyntheticLambda5(this));
    ClickUtils.applySingleDebouncing((View)((Act2501DeviceManageBinding)getBinding()).sbOneTouch, 500L, new DeviceManage2501Activity$$ExternalSyntheticLambda6(this));
    ClickUtils.applySingleDebouncing((View)((Act2501DeviceManageBinding)getBinding()).swGearProtect, 500L, new DeviceManage2501Activity$$ExternalSyntheticLambda8(this));
    ClickUtils.applySingleDebouncing((View)((Act2501DeviceManageBinding)getBinding()).deviceShiftSpeed, 500L, new DeviceManage2501Activity$$ExternalSyntheticLambda9(this));
    ClickUtils.applySingleDebouncing((View)((Act2501DeviceManageBinding)getBinding()).triggerShifterSwitch, 500L, new DeviceManage2501Activity$$ExternalSyntheticLambda10(this));
    ((Act2501DeviceManageBinding)getBinding()).fdMechanicalHighPositionReset.setOnClickListener(new DeviceManage2501Activity$$ExternalSyntheticLambda11(this));
    if (BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2503_B || BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2504_B) {
      ((Act2501DeviceManageBinding)getBinding()).toolBox.setVisibility(0);
      ((Act2501DeviceManageBinding)getBinding()).toolBox.setOnClickListener(new DeviceManage2501Activity$$ExternalSyntheticLambda12(this));
    } 
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
    String str = getIntent().getStringExtra("version");
    Intrinsics.checkNotNull(str);
    this.oldVersion = str;
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN && BleTool.INSTANCE.isBind()) {
      BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
      Intrinsics.checkNotNull(bleDevice);
      String str1 = bleDevice.getName();
      Intrinsics.checkNotNullExpressionValue(str1, "getName(...)");
      getSoftRollVersion(str1);
    } 
  }
  
  protected void onDestroy() {
    EventBus.getDefault().unregister(this);
    super.onDestroy();
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onEvent(BleAnswerEvent paramBleAnswerEvent) {
    Intrinsics.checkNotNullParameter(paramBleAnswerEvent, "event");
    if (Intrinsics.areEqual(paramBleAnswerEvent.title, "notify")) {
      Log.e(getClass().getName(), paramBleAnswerEvent.content);
      runOnUiThread(new DeviceManage2501Activity$$ExternalSyntheticLambda0(paramBleAnswerEvent.content, this, InstructChar.getANSWER_HEAD_2501()));
    } 
  }
  
  public final void saveEquipmentData(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "speed");
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    HashMap<Object, Object> hashMap2 = hashMap1;
    BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
    Intrinsics.checkNotNull(bleDevice);
    hashMap2.put("snNumber", bleDevice.getName());
    hashMap2.put("quickSeparation", paramString);
    RetrofitManager.INSTANCE.getService().saveEquipmentData(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage2501Activity$saveEquipmentData$1(this));
  }
  
  public final void showShiftSpeedDialog(int paramInt) {
    if ((paramInt == 13 && BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2501) || BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2503 || BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2504 || BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2504_B || BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2503_B) {
      ArrayList<String> arrayList1 = CollectionsKt.arrayListOf((Object[])new String[] { getString(R.string.no_limit), getString(R.string.txt_1_gears), getString(R.string.txt_2_gears), getString(R.string.txt_3_gears) });
      CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2501Activity$showShiftSpeedDialog$1(arrayList1, R.layout.dialog_speed_2201)).setDialogLifecycleCallback(new DeviceManage2501Activity$showShiftSpeedDialog$2(this)).show();
      return;
    } 
    ArrayList<String> arrayList = CollectionsKt.arrayListOf((Object[])new String[] { getString(R.string.low_txt), getString(R.string.middle_txt), getString(R.string.high_txt) });
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2501Activity$showShiftSpeedDialog$3(this, R.layout.dialog_menu)).setDialogLifecycleCallback(new DeviceManage2501Activity$showShiftSpeedDialog$4(this)).show();
  }
  
  public final void updatePassword(String paramString1, String paramString2) {
    Intrinsics.checkNotNullParameter(paramString1, "oldPwd");
    Intrinsics.checkNotNullParameter(paramString2, "newPwd");
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    HashMap<Object, Object> hashMap2 = hashMap1;
    BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
    Intrinsics.checkNotNull(bleDevice);
    hashMap2.put("snNumber", bleDevice.getName());
    hashMap2.put("oldPassword", paramString1);
    hashMap2.put("newPassword", paramString2);
    RetrofitManager.INSTANCE.getService().updatePassword(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new DeviceManage2501Activity$updatePassword$1(paramString2));
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$forceUpgradeDeviceTypes$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$forceUpgradeDeviceTypes$1 extends RxSubscriber<forceUpgradeDeviceTypeListBean> {
    final DeviceManage2501Activity this$0;
    
    DeviceManage2501Activity$forceUpgradeDeviceTypes$1() {
      super((Context)param1DeviceManage2501Activity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(forceUpgradeDeviceTypeListBean param1forceUpgradeDeviceTypeListBean) {
      if (param1forceUpgradeDeviceTypeListBean != null) {
        DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
        if (param1forceUpgradeDeviceTypeListBean.code == 200) {
          List<forceUpgradeDeviceTypeListBean.DataBean> list = param1forceUpgradeDeviceTypeListBean.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          if (!list.isEmpty()) {
            list = new ArrayList<>();
            List<forceUpgradeDeviceTypeListBean.DataBean> list1 = param1forceUpgradeDeviceTypeListBean.data;
            Intrinsics.checkNotNullExpressionValue(list1, "data");
            for (forceUpgradeDeviceTypeListBean.DataBean dataBean : list1) {
              String str1;
              String str2 = dataBean.deviceType;
              Intrinsics.checkNotNullExpressionValue(str2, "deviceType");
              if (!StringsKt.startsWith$default(str2, "2401", false, 2, null)) {
                str2 = dataBean.deviceType;
                Intrinsics.checkNotNullExpressionValue(str2, "deviceType");
                if (!StringsKt.startsWith$default(str2, "2404", false, 2, null)) {
                  str2 = dataBean.deviceType;
                  str1 = dataBean.hardwareNum;
                  list.add(str2 + "-" + str1);
                  continue;
                } 
              } 
              list.add(((forceUpgradeDeviceTypeListBean.DataBean)str1).deviceType);
            } 
            CustomDialog.build().setMaskColor(deviceManage2501Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2501Activity$forceUpgradeDeviceTypes$1$_onNext$1$2(deviceManage2501Activity, param1forceUpgradeDeviceTypeListBean, R.layout.dialog_first_aid)).show();
          } 
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$forceUpgradeDeviceTypes$1$_onNext$1$2", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceManage2501Activity$forceUpgradeDeviceTypes$1$_onNext$1$2 extends OnBindView<CustomDialog> {
      final ArrayList<String> $strData;
      
      final forceUpgradeDeviceTypeListBean $t;
      
      final DeviceManage2501Activity this$0;
      
      DeviceManage2501Activity$forceUpgradeDeviceTypes$1$_onNext$1$2(DeviceManage2501Activity param1DeviceManage2501Activity, forceUpgradeDeviceTypeListBean param1forceUpgradeDeviceTypeListBean, int param1Int) {
        super(param1Int);
      }
      
      private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, DeviceManage2501Activity param1DeviceManage2501Activity, forceUpgradeDeviceTypeListBean param1forceUpgradeDeviceTypeListBean, WheelPicker param1WheelPicker, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
        String str1 = ((forceUpgradeDeviceTypeListBean.DataBean)param1forceUpgradeDeviceTypeListBean.data.get(param1WheelPicker.getCurrentItemPosition())).deviceType;
        Intrinsics.checkNotNullExpressionValue(str1, "deviceType");
        String str2 = ((forceUpgradeDeviceTypeListBean.DataBean)param1forceUpgradeDeviceTypeListBean.data.get(param1WheelPicker.getCurrentItemPosition())).hardwareNum;
        Intrinsics.checkNotNullExpressionValue(str2, "hardwareNum");
        param1DeviceManage2501Activity.getForceUpgradeVersion(str1, str2);
      }
      
      private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
      }
      
      public void onBind(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1View);
        ArrayList<String> arrayList = this.$strData;
        DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
        forceUpgradeDeviceTypeListBean forceUpgradeDeviceTypeListBean1 = this.$t;
        WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
        wheelPicker.setData(arrayList);
        ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2501Activity$forceUpgradeDeviceTypes$1$_onNext$1$2$$ExternalSyntheticLambda0(param1CustomDialog, deviceManage2501Activity, forceUpgradeDeviceTypeListBean1, wheelPicker));
        ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2501Activity$forceUpgradeDeviceTypes$1$_onNext$1$2$$ExternalSyntheticLambda1(param1CustomDialog));
      }
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$forceUpgradeDeviceTypes$1$_onNext$1$2", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$forceUpgradeDeviceTypes$1$_onNext$1$2 extends OnBindView<CustomDialog> {
    final ArrayList<String> $strData;
    
    final forceUpgradeDeviceTypeListBean $t;
    
    final DeviceManage2501Activity this$0;
    
    DeviceManage2501Activity$forceUpgradeDeviceTypes$1$_onNext$1$2(DeviceManage2501Activity param1DeviceManage2501Activity, forceUpgradeDeviceTypeListBean param1forceUpgradeDeviceTypeListBean, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, DeviceManage2501Activity param1DeviceManage2501Activity, forceUpgradeDeviceTypeListBean param1forceUpgradeDeviceTypeListBean, WheelPicker param1WheelPicker, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      String str1 = ((forceUpgradeDeviceTypeListBean.DataBean)param1forceUpgradeDeviceTypeListBean.data.get(param1WheelPicker.getCurrentItemPosition())).deviceType;
      Intrinsics.checkNotNullExpressionValue(str1, "deviceType");
      String str2 = ((forceUpgradeDeviceTypeListBean.DataBean)param1forceUpgradeDeviceTypeListBean.data.get(param1WheelPicker.getCurrentItemPosition())).hardwareNum;
      Intrinsics.checkNotNullExpressionValue(str2, "hardwareNum");
      param1DeviceManage2501Activity.getForceUpgradeVersion(str1, str2);
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      ArrayList<String> arrayList = this.$strData;
      DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
      forceUpgradeDeviceTypeListBean forceUpgradeDeviceTypeListBean1 = this.$t;
      WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
      wheelPicker.setData(arrayList);
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2501Activity$forceUpgradeDeviceTypes$1$_onNext$1$2$$ExternalSyntheticLambda0(param1CustomDialog, deviceManage2501Activity, forceUpgradeDeviceTypeListBean1, wheelPicker));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2501Activity$forceUpgradeDeviceTypes$1$_onNext$1$2$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$getForceUpgradeVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$getForceUpgradeVersion$1 extends RxSubscriber<SoftRollTwoVersionBean> {
    final String $deviceType;
    
    final DeviceManage2501Activity this$0;
    
    DeviceManage2501Activity$getForceUpgradeVersion$1(String param1String) {
      super((Context)param1DeviceManage2501Activity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(SoftRollTwoVersionBean param1SoftRollTwoVersionBean) {
      if (param1SoftRollTwoVersionBean != null) {
        String str = this.$deviceType;
        DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
        Integer integer = param1SoftRollTwoVersionBean.code;
        if (integer != null && integer.intValue() == 200 && param1SoftRollTwoVersionBean.data != null) {
          Integer integer1;
          if (Intrinsics.areEqual(str, DeviceType.TYPE_2900.getTypeName())) {
            BuildersKt.launch$default((CoroutineScope)LifecycleOwnerKt.getLifecycleScope((LifecycleOwner)deviceManage2501Activity), null, null, new DeviceManage2501Activity$getForceUpgradeVersion$1$_onNext$1$1(null), 3, null);
            Intent intent = new Intent((Context)deviceManage2501Activity, ShifterUpdateInfoActivity.class);
            str = DeviceType.TYPE_2900.getTypeName();
            intent = intent.putExtra("snNumber", "LTOST" + str).putExtra("updateContent", param1SoftRollTwoVersionBean.data.content).putExtra("downUrl", param1SoftRollTwoVersionBean.data.downUrl);
            integer1 = param1SoftRollTwoVersionBean.data.updateType;
            Intrinsics.checkNotNullExpressionValue(integer1, "updateType");
            deviceManage2501Activity.startActivity(intent.putExtra("updateType", integer1.intValue()).putExtra("newVersion", param1SoftRollTwoVersionBean.data.version).putExtra("isForceUpgrade", true));
          } else if (Intrinsics.areEqual(integer1, DeviceType.TYPE_2401.getTypeName()) || Intrinsics.areEqual(integer1, DeviceType.TYPE_2404.getTypeName())) {
            Intent intent = (new Intent((Context)deviceManage2501Activity, FDUpdateInfoActivity.class)).putExtra("isForceUpgrade", true).putExtra("updateContent", param1SoftRollTwoVersionBean.data.content).putExtra("downUrl", param1SoftRollTwoVersionBean.data.downUrl);
            integer1 = param1SoftRollTwoVersionBean.data.updateType;
            Intrinsics.checkNotNullExpressionValue(integer1, "updateType");
            deviceManage2501Activity.startActivity(intent.putExtra("updateType", integer1.intValue()).putExtra("newVersion", param1SoftRollTwoVersionBean.data.version));
          } 
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
    
    @Metadata(d1 = {"\000\n\n\000\n\002\020\002\n\002\030\002\020\000\032\0020\001*\0020\002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.ltwoo.estep.module.device.detail_2501.manage.DeviceManage2501Activity$getForceUpgradeVersion$1$_onNext$1$1", f = "DeviceManage2501Activity.kt", i = {}, l = {632}, m = "invokeSuspend", n = {}, s = {})
    static final class DeviceManage2501Activity$getForceUpgradeVersion$1$_onNext$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
      int label;
      
      DeviceManage2501Activity$getForceUpgradeVersion$1$_onNext$1$1(Continuation<? super DeviceManage2501Activity$getForceUpgradeVersion$1$_onNext$1$1> param1Continuation) {
        super(2, param1Continuation);
      }
      
      public final Continuation<Unit> create(Object param1Object, Continuation<?> param1Continuation) {
        return (Continuation<Unit>)new DeviceManage2501Activity$getForceUpgradeVersion$1$_onNext$1$1((Continuation)param1Continuation);
      }
      
      public final Object invoke(CoroutineScope param1CoroutineScope, Continuation<? super Unit> param1Continuation) {
        return ((DeviceManage2501Activity$getForceUpgradeVersion$1$_onNext$1$1)create(param1CoroutineScope, param1Continuation)).invokeSuspend(Unit.INSTANCE);
      }
      
      public final Object invokeSuspend(Object param1Object) {
        Object object = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i != 0) {
          if (i == 1) {
            ResultKt.throwOnFailure(param1Object);
          } else {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
          } 
        } else {
          ResultKt.throwOnFailure(param1Object);
          BleTool bleTool1 = BleTool.INSTANCE;
          String str = InstructChar.getSEND_HEAD_2501();
          param1Object = Command_2503_B.INSTANCE.getC_2E00();
          BleTool.sendInstruct$default(bleTool1, str + param1Object, null, null, 6, null);
          param1Object = this;
          this.label = 1;
          if (DelayKt.delay(100L, (Continuation)param1Object) == object)
            return object; 
        } 
        BleTool bleTool = BleTool.INSTANCE;
        object = InstructChar.getSEND_HEAD_2501();
        param1Object = Command_2503_B.INSTANCE.getC_2F0101();
        BleTool.sendInstruct$default(bleTool, object + param1Object, null, null, 6, null);
        return Unit.INSTANCE;
      }
    }
  }
  
  @Metadata(d1 = {"\000\n\n\000\n\002\020\002\n\002\030\002\020\000\032\0020\001*\0020\002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
  @DebugMetadata(c = "com.ltwoo.estep.module.device.detail_2501.manage.DeviceManage2501Activity$getForceUpgradeVersion$1$_onNext$1$1", f = "DeviceManage2501Activity.kt", i = {}, l = {632}, m = "invokeSuspend", n = {}, s = {})
  static final class DeviceManage2501Activity$getForceUpgradeVersion$1$_onNext$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    int label;
    
    DeviceManage2501Activity$getForceUpgradeVersion$1$_onNext$1$1(Continuation<? super DeviceManage2501Activity$getForceUpgradeVersion$1$_onNext$1$1> param1Continuation) {
      super(2, param1Continuation);
    }
    
    public final Continuation<Unit> create(Object param1Object, Continuation<?> param1Continuation) {
      return (Continuation<Unit>)new DeviceManage2501Activity$getForceUpgradeVersion$1$_onNext$1$1((Continuation)param1Continuation);
    }
    
    public final Object invoke(CoroutineScope param1CoroutineScope, Continuation<? super Unit> param1Continuation) {
      return ((DeviceManage2501Activity$getForceUpgradeVersion$1$_onNext$1$1)create(param1CoroutineScope, param1Continuation)).invokeSuspend(Unit.INSTANCE);
    }
    
    public final Object invokeSuspend(Object param1Object) {
      Object object = IntrinsicsKt.getCOROUTINE_SUSPENDED();
      int i = this.label;
      if (i != 0) {
        if (i == 1) {
          ResultKt.throwOnFailure(param1Object);
        } else {
          throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        } 
      } else {
        ResultKt.throwOnFailure(param1Object);
        BleTool bleTool1 = BleTool.INSTANCE;
        String str = InstructChar.getSEND_HEAD_2501();
        param1Object = Command_2503_B.INSTANCE.getC_2E00();
        BleTool.sendInstruct$default(bleTool1, str + param1Object, null, null, 6, null);
        param1Object = this;
        this.label = 1;
        if (DelayKt.delay(100L, (Continuation)param1Object) == object)
          return object; 
      } 
      BleTool bleTool = BleTool.INSTANCE;
      object = InstructChar.getSEND_HEAD_2501();
      param1Object = Command_2503_B.INSTANCE.getC_2F0101();
      BleTool.sendInstruct$default(bleTool, object + param1Object, null, null, 6, null);
      return Unit.INSTANCE;
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$getSoftRollVersion$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$getSoftRollVersion$1 extends RxSubscriber<DeviceCheckUpdateBean> {
    final DeviceManage2501Activity this$0;
    
    DeviceManage2501Activity$getSoftRollVersion$1() {
      super((Context)param1DeviceManage2501Activity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DeviceCheckUpdateBean param1DeviceCheckUpdateBean) {
      if (param1DeviceCheckUpdateBean != null) {
        DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
        if (param1DeviceCheckUpdateBean.code == 200)
          if (param1DeviceCheckUpdateBean.data == null) {
            (DeviceManage2501Activity.access$getBinding(deviceManage2501Activity)).tvNew.setVisibility(8);
          } else {
            (DeviceManage2501Activity.access$getBinding(deviceManage2501Activity)).tvNew.setVisibility(0);
            deviceManage2501Activity.updateContent = param1DeviceCheckUpdateBean.data.content;
            deviceManage2501Activity.downUrl = param1DeviceCheckUpdateBean.data.downUrl;
            deviceManage2501Activity.updateType = param1DeviceCheckUpdateBean.data.updateType;
            deviceManage2501Activity.newVersion = param1DeviceCheckUpdateBean.data.version;
          }  
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\n\n\000\n\002\020\002\n\002\030\002\020\000\032\0020\001*\0020\002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
  @DebugMetadata(c = "com.ltwoo.estep.module.device.detail_2501.manage.DeviceManage2501Activity$initData$1", f = "DeviceManage2501Activity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
  static final class DeviceManage2501Activity$initData$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    int label;
    
    DeviceManage2501Activity$initData$1(Continuation<? super DeviceManage2501Activity$initData$1> param1Continuation) {
      super(2, param1Continuation);
    }
    
    public final Continuation<Unit> create(Object param1Object, Continuation<?> param1Continuation) {
      return (Continuation<Unit>)new DeviceManage2501Activity$initData$1((Continuation)param1Continuation);
    }
    
    public final Object invoke(CoroutineScope param1CoroutineScope, Continuation<? super Unit> param1Continuation) {
      return ((DeviceManage2501Activity$initData$1)create(param1CoroutineScope, param1Continuation)).invokeSuspend(Unit.INSTANCE);
    }
    
    public final Object invokeSuspend(Object param1Object) {
      IntrinsicsKt.getCOROUTINE_SUSPENDED();
      if (this.label == 0) {
        ResultKt.throwOnFailure(param1Object);
        BleTool bleTool = BleTool.INSTANCE;
        String str = InstructChar.getSEND_HEAD_2501();
        param1Object = Command_2501.INSTANCE.getC_1400();
        BleTool.sendInstruct$default(bleTool, str + param1Object, null, null, 6, null);
        return Unit.INSTANCE;
      } 
      throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$13$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$initListener$13$1 extends OnBindView<CustomDialog> {
    DeviceManage2501Activity$initListener$13$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$4$lambda$0(ImageView param1ImageView1, ImageView param1ImageView2, Ref.ObjectRef param1ObjectRef, View param1View) {
      param1ImageView1.setImageResource(R.drawable.ic_shifter_m_1);
      param1ImageView2.setImageResource(R.drawable.ic_shifter_s_2);
      param1ObjectRef.element = "01";
    }
    
    private static final void onBind$lambda$4$lambda$1(ImageView param1ImageView1, ImageView param1ImageView2, Ref.ObjectRef param1ObjectRef, View param1View) {
      param1ImageView1.setImageResource(R.drawable.ic_shifter_m_2);
      param1ImageView2.setImageResource(R.drawable.ic_shifter_s_1);
      param1ObjectRef.element = "02";
    }
    
    private static final void onBind$lambda$4$lambda$2(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$4$lambda$3(CustomDialog param1CustomDialog, Ref.ObjectRef param1ObjectRef, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_2701();
      Object object = param1ObjectRef.element;
      BleTool.sendInstruct$default(bleTool, str1 + str2 + object, null, null, 6, null);
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      ImageView imageView2 = (ImageView)param1View.findViewById(R.id.dialog_img_1);
      ImageView imageView1 = (ImageView)param1View.findViewById(R.id.dialog_img_2);
      if (Intrinsics.areEqual(BleTool.INSTANCE.getShifterType(), "01")) {
        imageView2.setImageResource(R.drawable.ic_shifter_m_1);
        imageView1.setImageResource(R.drawable.ic_shifter_s_2);
      } else {
        imageView1.setImageResource(R.drawable.ic_shifter_m_2);
        imageView2.setImageResource(R.drawable.ic_shifter_s_1);
      } 
      Ref.ObjectRef objectRef = new Ref.ObjectRef();
      objectRef.element = "01";
      imageView2.setOnClickListener(new DeviceManage2501Activity$initListener$13$1$$ExternalSyntheticLambda0(imageView2, imageView1, objectRef));
      imageView1.setOnClickListener(new DeviceManage2501Activity$initListener$13$1$$ExternalSyntheticLambda1(imageView1, imageView2, objectRef));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2501Activity$initListener$13$1$$ExternalSyntheticLambda2(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2501Activity$initListener$13$1$$ExternalSyntheticLambda3(param1CustomDialog, objectRef));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$14$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$initListener$14$1 extends OnBindView<CustomDialog> {
    DeviceManage2501Activity$initListener$14$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_060101();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText("Reset mechanical high position?");
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2501Activity$initListener$14$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2501Activity$initListener$14$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$3$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$initListener$3$1 extends OnBindView<CustomDialog> {
    final DeviceManage2501Activity this$0;
    
    DeviceManage2501Activity$initListener$3$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(Ref.ObjectRef param1ObjectRef, DeviceManage2501Activity param1DeviceManage2501Activity, CustomDialog param1CustomDialog, View param1View) {
      if (((String)param1ObjectRef.element).length() == 3) {
        param1DeviceManage2501Activity.updatePassword(BleTool.INSTANCE.getPassword(), (String)param1ObjectRef.element);
        if (param1CustomDialog != null)
          param1CustomDialog.dismiss(); 
      } 
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
      VerificationCodeInputView verificationCodeInputView = (VerificationCodeInputView)param1View.findViewById(R.id.mCodeView);
      ((TextView)param1View.findViewById(R.id.dialog_title)).setText(deviceManage2501Activity.getString(R.string.new_device_password));
      Ref.ObjectRef<String> objectRef = new Ref.ObjectRef();
      objectRef.element = "";
      verificationCodeInputView.setOnInputListener(new DeviceManage2501Activity$initListener$3$1$onBind$1$1(deviceManage2501Activity));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceManage2501Activity$initListener$3$1$$ExternalSyntheticLambda0(objectRef, deviceManage2501Activity, param1CustomDialog));
    }
    
    @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$3$1$onBind$1$1", "Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;", "onComplete", "", "code", "", "onInput", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceManage2501Activity$initListener$3$1$onBind$1$1 implements VerificationCodeInputView.OnInputListener {
      final Ref.ObjectRef<String> $password;
      
      final DeviceManage2501Activity this$0;
      
      DeviceManage2501Activity$initListener$3$1$onBind$1$1(DeviceManage2501Activity param1DeviceManage2501Activity) {}
      
      public void onComplete(String param1String) {
        Intrinsics.checkNotNullParameter(param1String, "code");
        this.$password.element = param1String;
        KeyboardUtils.hideSoftInput((Activity)DeviceManage2501Activity.this);
      }
      
      public void onInput() {}
    }
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$3$1$onBind$1$1", "Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;", "onComplete", "", "code", "", "onInput", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$initListener$3$1$onBind$1$1 implements VerificationCodeInputView.OnInputListener {
    final Ref.ObjectRef<String> $password;
    
    final DeviceManage2501Activity this$0;
    
    DeviceManage2501Activity$initListener$3$1$onBind$1$1(DeviceManage2501Activity param1DeviceManage2501Activity) {}
    
    public void onComplete(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "code");
      this.$password.element = param1String;
      KeyboardUtils.hideSoftInput((Activity)DeviceManage2501Activity.this);
    }
    
    public void onInput() {}
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$initListener$4$1 extends OnBindView<CustomDialog> {
    final ArrayList<String> $list;
    
    final DeviceManage2501Activity this$0;
    
    DeviceManage2501Activity$initListener$4$1(DeviceManage2501Activity param1DeviceManage2501Activity, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(ArrayList<View> param1ArrayList, WheelPicker param1WheelPicker, DeviceManage2501Activity param1DeviceManage2501Activity, CustomDialog param1CustomDialog, View param1View) {
      param1View = param1ArrayList.get(param1WheelPicker.getCurrentItemPosition());
      Intrinsics.checkNotNullExpressionValue(param1View, "get(...)");
      int i = Integer.parseInt(StringsKt.replace$default((String)param1View, "S", "", false, 4, null));
      if (i == 10 && Integer.parseInt(DeviceConfig2501.INSTANCE.getFirmware_version()) < 7 && BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2501) {
        CustomDialog.build().setMaskColor(param1DeviceManage2501Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2501Activity$initListener$4$1$onBind$1$2$1(R.layout.dialog_tip_2)).show();
      } else {
        CustomDialog.build().setMaskColor(param1DeviceManage2501Activity.getColor(R.color.dialogMaskColor)).setCustomView(new DeviceManage2501Activity$initListener$4$1$onBind$1$2$2((ArrayList)param1ArrayList, param1WheelPicker, param1CustomDialog, i, R.layout.dialog_new_speed)).show();
      } 
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      ArrayList<String> arrayList = this.$list;
      DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
      WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
      wheelPicker.setData(arrayList);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2501Activity$initListener$4$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.menu_title)).setText(deviceManage2501Activity.getString(R.string.choice_speed));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2501Activity$initListener$4$1$$ExternalSyntheticLambda1(arrayList, wheelPicker, deviceManage2501Activity, param1CustomDialog));
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "child_dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceManage2501Activity$initListener$4$1$onBind$1$2$1 extends OnBindView<CustomDialog> {
      final DeviceManage2501Activity this$0;
      
      DeviceManage2501Activity$initListener$4$1$onBind$1$2$1(int param1Int) {
        super(param1Int);
      }
      
      private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
      }
      
      public void onBind(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1View);
        DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
        TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
        textView.setText(deviceManage2501Activity.getString(R.string.firmware_version_not_supported));
        textView.setGravity(17);
        ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceManage2501Activity$initListener$4$1$onBind$1$2$1$$ExternalSyntheticLambda0(param1CustomDialog));
      }
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\027¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "childDialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceManage2501Activity$initListener$4$1$onBind$1$2$2 extends OnBindView<CustomDialog> {
      final int $choiceGear;
      
      final CustomDialog $dialog;
      
      final ArrayList<String> $list;
      
      final WheelPicker $wp;
      
      final DeviceManage2501Activity this$0;
      
      DeviceManage2501Activity$initListener$4$1$onBind$1$2$2(ArrayList<String> param1ArrayList, WheelPicker param1WheelPicker, CustomDialog param1CustomDialog, int param1Int1, int param1Int2) {
        super(param1Int2);
      }
      
      private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog1, CustomDialog param1CustomDialog2, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog1);
        param1CustomDialog1.dismiss();
        Intrinsics.checkNotNull(param1CustomDialog2);
        param1CustomDialog2.dismiss();
      }
      
      private static final void onBind$lambda$2$lambda$1(int param1Int, DeviceManage2501Activity param1DeviceManage2501Activity, CustomDialog param1CustomDialog, View param1View) {
        String str1 = Integer.toHexString(param1Int);
        Intrinsics.checkNotNullExpressionValue(str1, "toHexString(...)");
        str1 = str1.toUpperCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
        String str2 = "0" + str1;
        BleTool bleTool = BleTool.INSTANCE;
        String str3 = InstructChar.getSEND_HEAD_2501();
        str1 = Command_2501.INSTANCE.getC_2001();
        BleTool.sendInstruct$default(bleTool, str3 + str1 + str2, new DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1(param1Int, param1CustomDialog), null, 4, null);
      }
      
      public void onBind(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1View);
        DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
        ArrayList<String> arrayList = this.$list;
        WheelPicker wheelPicker = this.$wp;
        CustomDialog customDialog = this.$dialog;
        int i = this.$choiceGear;
        TextView textView = (TextView)param1View.findViewById(R.id.tv_content);
        String str1 = deviceManage2501Activity.getString(R.string.new_speed_hint_2501_1);
        arrayList = (ArrayList<String>)arrayList.get(wheelPicker.getCurrentItemPosition());
        Intrinsics.checkNotNullExpressionValue(arrayList, "get(...)");
        String str2 = StringsKt.replace$default((String)arrayList, "S", "", false, 4, null);
        String str3 = deviceManage2501Activity.getString(R.string.new_speed_hint_2501_2);
        textView.setText(str1 + " " + str2 + " " + str3);
        ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$$ExternalSyntheticLambda0(param1CustomDialog, customDialog));
        ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$$ExternalSyntheticLambda1(i, deviceManage2501Activity, customDialog));
      }
      
      @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
      public static final class DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1 extends BleWriteCallback {
        final int $choiceGear;
        
        final CustomDialog $dialog;
        
        final DeviceManage2501Activity this$0;
        
        DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1(int param1Int, CustomDialog param1CustomDialog) {}
        
        private static final void onWriteSuccess$lambda$0(CustomDialog param1CustomDialog, DeviceManage2501Activity param1DeviceManage2501Activity) {
          Intrinsics.checkNotNull(param1CustomDialog);
          param1CustomDialog.dismiss();
          param1DeviceManage2501Activity.finish();
          if (BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2504 || BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2504_B) {
            ActivityUtils.finishActivity(Detail2504Activity.class);
            return;
          } 
          ActivityUtils.finishActivity(Detail2501Activity.class);
        }
        
        public void onWriteFailure(BleException param1BleException) {}
        
        public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
          if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
            DeviceManage2501Activity.this.saveEquipmentData(String.valueOf(this.$choiceGear)); 
          ThreadUtils.runOnUiThreadDelayed(new DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1$$ExternalSyntheticLambda0(this.$dialog, DeviceManage2501Activity.this), 200L);
        }
      }
    }
    
    @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1 extends BleWriteCallback {
      final int $choiceGear;
      
      final CustomDialog $dialog;
      
      final DeviceManage2501Activity this$0;
      
      DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1(int param1Int, CustomDialog param1CustomDialog) {}
      
      private static final void onWriteSuccess$lambda$0(CustomDialog param1CustomDialog, DeviceManage2501Activity param1DeviceManage2501Activity) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
        param1DeviceManage2501Activity.finish();
        if (BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2504 || BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2504_B) {
          ActivityUtils.finishActivity(Detail2504Activity.class);
          return;
        } 
        ActivityUtils.finishActivity(Detail2501Activity.class);
      }
      
      public void onWriteFailure(BleException param1BleException) {}
      
      public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
        if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
          DeviceManage2501Activity.this.saveEquipmentData(String.valueOf(this.$choiceGear)); 
        ThreadUtils.runOnUiThreadDelayed(new DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1$$ExternalSyntheticLambda0(this.$dialog, DeviceManage2501Activity.this), 200L);
      }
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "child_dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$initListener$4$1$onBind$1$2$1 extends OnBindView<CustomDialog> {
    final DeviceManage2501Activity this$0;
    
    DeviceManage2501Activity$initListener$4$1$onBind$1$2$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(deviceManage2501Activity.getString(R.string.firmware_version_not_supported));
      textView.setGravity(17);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceManage2501Activity$initListener$4$1$onBind$1$2$1$$ExternalSyntheticLambda0(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\027¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "childDialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$initListener$4$1$onBind$1$2$2 extends OnBindView<CustomDialog> {
    final int $choiceGear;
    
    final CustomDialog $dialog;
    
    final ArrayList<String> $list;
    
    final WheelPicker $wp;
    
    final DeviceManage2501Activity this$0;
    
    DeviceManage2501Activity$initListener$4$1$onBind$1$2$2(ArrayList<String> param1ArrayList, WheelPicker param1WheelPicker, CustomDialog param1CustomDialog, int param1Int1, int param1Int2) {
      super(param1Int2);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog1, CustomDialog param1CustomDialog2, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog1);
      param1CustomDialog1.dismiss();
      Intrinsics.checkNotNull(param1CustomDialog2);
      param1CustomDialog2.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(int param1Int, DeviceManage2501Activity param1DeviceManage2501Activity, CustomDialog param1CustomDialog, View param1View) {
      String str1 = Integer.toHexString(param1Int);
      Intrinsics.checkNotNullExpressionValue(str1, "toHexString(...)");
      str1 = str1.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
      String str2 = "0" + str1;
      BleTool bleTool = BleTool.INSTANCE;
      String str3 = InstructChar.getSEND_HEAD_2501();
      str1 = Command_2501.INSTANCE.getC_2001();
      BleTool.sendInstruct$default(bleTool, str3 + str1 + str2, new DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1(param1Int, param1CustomDialog), null, 4, null);
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
      ArrayList<String> arrayList = this.$list;
      WheelPicker wheelPicker = this.$wp;
      CustomDialog customDialog = this.$dialog;
      int i = this.$choiceGear;
      TextView textView = (TextView)param1View.findViewById(R.id.tv_content);
      String str1 = deviceManage2501Activity.getString(R.string.new_speed_hint_2501_1);
      arrayList = (ArrayList<String>)arrayList.get(wheelPicker.getCurrentItemPosition());
      Intrinsics.checkNotNullExpressionValue(arrayList, "get(...)");
      String str2 = StringsKt.replace$default((String)arrayList, "S", "", false, 4, null);
      String str3 = deviceManage2501Activity.getString(R.string.new_speed_hint_2501_2);
      textView.setText(str1 + " " + str2 + " " + str3);
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$$ExternalSyntheticLambda0(param1CustomDialog, customDialog));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$$ExternalSyntheticLambda1(i, deviceManage2501Activity, customDialog));
    }
    
    @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1 extends BleWriteCallback {
      final int $choiceGear;
      
      final CustomDialog $dialog;
      
      final DeviceManage2501Activity this$0;
      
      DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1(int param1Int, CustomDialog param1CustomDialog) {}
      
      private static final void onWriteSuccess$lambda$0(CustomDialog param1CustomDialog, DeviceManage2501Activity param1DeviceManage2501Activity) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
        param1DeviceManage2501Activity.finish();
        if (BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2504 || BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2504_B) {
          ActivityUtils.finishActivity(Detail2504Activity.class);
          return;
        } 
        ActivityUtils.finishActivity(Detail2501Activity.class);
      }
      
      public void onWriteFailure(BleException param1BleException) {}
      
      public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
        if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
          DeviceManage2501Activity.this.saveEquipmentData(String.valueOf(this.$choiceGear)); 
        ThreadUtils.runOnUiThreadDelayed(new DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1$$ExternalSyntheticLambda0(this.$dialog, DeviceManage2501Activity.this), 200L);
      }
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1 extends BleWriteCallback {
    final int $choiceGear;
    
    final CustomDialog $dialog;
    
    final DeviceManage2501Activity this$0;
    
    DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1(int param1Int, CustomDialog param1CustomDialog) {}
    
    private static final void onWriteSuccess$lambda$0(CustomDialog param1CustomDialog, DeviceManage2501Activity param1DeviceManage2501Activity) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1DeviceManage2501Activity.finish();
      if (BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2504 || BleTool.INSTANCE.getDeviceType() == DeviceType.TYPE_2504_B) {
        ActivityUtils.finishActivity(Detail2504Activity.class);
        return;
      } 
      ActivityUtils.finishActivity(Detail2501Activity.class);
    }
    
    public void onWriteFailure(BleException param1BleException) {}
    
    public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
      if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
        DeviceManage2501Activity.this.saveEquipmentData(String.valueOf(this.$choiceGear)); 
      ThreadUtils.runOnUiThreadDelayed(new DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1$$ExternalSyntheticLambda0(this.$dialog, DeviceManage2501Activity.this), 200L);
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onShow", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$initListener$4$2 extends DialogLifecycleCallback<CustomDialog> {
    final ArrayList<String> $list;
    
    DeviceManage2501Activity$initListener$4$2(ArrayList<String> param1ArrayList) {}
    
    private static final void onShow$lambda$1(CustomDialog param1CustomDialog, Ref.IntRef param1IntRef) {
      Intrinsics.checkNotNull(param1CustomDialog);
      ((WheelPicker)param1CustomDialog.getCustomView().findViewById(R.id.wp_menu)).setSelectedItemPosition(param1IntRef.element);
    }
    
    public void onShow(CustomDialog param1CustomDialog) {
      super.onShow((BaseDialog)param1CustomDialog);
      Ref.IntRef intRef = new Ref.IntRef();
      Iterator<String> iterator = this.$list.iterator();
      for (byte b = 0; iterator.hasNext(); b++) {
        String str = (String)iterator.next();
        if (b)
          CollectionsKt.throwIndexOverflow(); 
        str = str;
        int i = DeviceConfig2501.INSTANCE.getSpeed();
        if (Intrinsics.areEqual(i + "S", str))
          intRef.element = b; 
      } 
      ThreadUtils.runOnUiThreadDelayed(new DeviceManage2501Activity$initListener$4$2$$ExternalSyntheticLambda0(param1CustomDialog, intRef), 100L);
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$7$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$initListener$7$1 extends OnBindView<CustomDialog> {
    final DeviceManage2501Activity this$0;
    
    DeviceManage2501Activity$initListener$7$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(DeviceManage2501Activity param1DeviceManage2501Activity, CustomDialog param1CustomDialog, View param1View) {
      ExtensionsKt.startActivity((Context)param1DeviceManage2501Activity, SearchShifterActivity.class);
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(deviceManage2501Activity.getString(R.string.wake_up_to_enter_bluetooth_mode));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new DeviceManage2501Activity$initListener$7$1$$ExternalSyntheticLambda0(deviceManage2501Activity, param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$7$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onShow", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$initListener$7$2 extends DialogLifecycleCallback<CustomDialog> {
    public void onShow(CustomDialog param1CustomDialog) {
      super.onShow((BaseDialog)param1CustomDialog);
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2503_B.INSTANCE.getC_2F0101();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$9$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$initListener$9$1 extends OnBindView<CustomDialog> {
    final DeviceManage2501Activity this$0;
    
    DeviceManage2501Activity$initListener$9$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_1900();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(deviceManage2501Activity.getString(R.string.fine_tuning_reset_hint));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2501Activity$initListener$9$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2501Activity$initListener$9$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$saveEquipmentData$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$saveEquipmentData$1 extends RxSubscriber<BaseBean> {
    DeviceManage2501Activity$saveEquipmentData$1(DeviceManage2501Activity param1DeviceManage2501Activity) {
      super((Context)param1DeviceManage2501Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {}
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$showShiftSpeedDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$showShiftSpeedDialog$1 extends OnBindView<CustomDialog> {
    final ArrayList<String> $list;
    
    final DeviceManage2501Activity this$0;
    
    DeviceManage2501Activity$showShiftSpeedDialog$1(ArrayList<String> param1ArrayList, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$5$lambda$0(Ref.ObjectRef param1ObjectRef, TextView param1TextView1, TextView param1TextView2, TextView param1TextView3, View param1View) {
      param1ObjectRef.element = "00";
      param1TextView1.setBackgroundResource(R.drawable.btn_confirm_shape);
      param1TextView2.setBackgroundResource(R.drawable.btn_grey_shape_stroke);
      param1TextView3.setBackgroundResource(R.drawable.btn_grey_shape_stroke);
    }
    
    private static final void onBind$lambda$5$lambda$1(Ref.ObjectRef param1ObjectRef, TextView param1TextView1, TextView param1TextView2, TextView param1TextView3, View param1View) {
      param1ObjectRef.element = "01";
      param1TextView1.setBackgroundResource(R.drawable.btn_confirm_shape);
      param1TextView2.setBackgroundResource(R.drawable.btn_grey_shape_stroke);
      param1TextView3.setBackgroundResource(R.drawable.btn_grey_shape_stroke);
    }
    
    private static final void onBind$lambda$5$lambda$2(Ref.ObjectRef param1ObjectRef, TextView param1TextView1, TextView param1TextView2, TextView param1TextView3, View param1View) {
      param1ObjectRef.element = "02";
      param1TextView1.setBackgroundResource(R.drawable.btn_confirm_shape);
      param1TextView2.setBackgroundResource(R.drawable.btn_grey_shape_stroke);
      param1TextView3.setBackgroundResource(R.drawable.btn_grey_shape_stroke);
    }
    
    private static final void onBind$lambda$5$lambda$3(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$5$lambda$4(Ref.ObjectRef param1ObjectRef, WheelPicker param1WheelPicker, CustomDialog param1CustomDialog, View param1View) {
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_1E02();
      Object object = param1ObjectRef.element;
      int i = param1WheelPicker.getCurrentItemPosition();
      BleTool.sendInstruct$default(bleTool, str2 + str1 + object + "0" + i, null, null, 6, null);
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
      ArrayList<String> arrayList = this.$list;
      Ref.ObjectRef objectRef = new Ref.ObjectRef();
      objectRef.element = deviceManage2501Activity.shift_level;
      TextView textView3 = (TextView)param1View.findViewById(R.id.tv_low);
      TextView textView2 = (TextView)param1View.findViewById(R.id.tv_middle);
      TextView textView1 = (TextView)param1View.findViewById(R.id.tv_high);
      String str = deviceManage2501Activity.shift_level;
      switch (str.hashCode()) {
        case 1538:
          if (!str.equals("02"))
            break; 
          textView1.setBackgroundResource(R.drawable.btn_confirm_shape);
          break;
        case 1537:
          if (!str.equals("01"))
            break; 
          textView2.setBackgroundResource(R.drawable.btn_confirm_shape);
          break;
        case 1536:
          if (!str.equals("00"))
            break; 
          textView3.setBackgroundResource(R.drawable.btn_confirm_shape);
          break;
      } 
      textView3.setOnClickListener(new DeviceManage2501Activity$showShiftSpeedDialog$1$$ExternalSyntheticLambda0(objectRef, textView3, textView2, textView1));
      textView2.setOnClickListener(new DeviceManage2501Activity$showShiftSpeedDialog$1$$ExternalSyntheticLambda1(objectRef, textView2, textView3, textView1));
      textView1.setOnClickListener(new DeviceManage2501Activity$showShiftSpeedDialog$1$$ExternalSyntheticLambda2(objectRef, textView1, textView2, textView3));
      WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
      wheelPicker.setData(arrayList);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2501Activity$showShiftSpeedDialog$1$$ExternalSyntheticLambda3(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.menu_title)).setText(deviceManage2501Activity.getString(R.string.continuous_shift_speed));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2501Activity$showShiftSpeedDialog$1$$ExternalSyntheticLambda4(objectRef, wheelPicker, param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$showShiftSpeedDialog$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onShow", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$showShiftSpeedDialog$2 extends DialogLifecycleCallback<CustomDialog> {
    final ArrayList<String> $list;
    
    final DeviceManage2501Activity this$0;
    
    DeviceManage2501Activity$showShiftSpeedDialog$2(DeviceManage2501Activity param1DeviceManage2501Activity) {}
    
    private static final void onShow$lambda$1(CustomDialog param1CustomDialog, Ref.IntRef param1IntRef) {
      Intrinsics.checkNotNull(param1CustomDialog);
      ((WheelPicker)param1CustomDialog.getCustomView().findViewById(R.id.wp_menu)).setSelectedItemPosition(param1IntRef.element);
    }
    
    public void onShow(CustomDialog param1CustomDialog) {
      super.onShow((BaseDialog)param1CustomDialog);
      Ref.IntRef intRef = new Ref.IntRef();
      ArrayList<String> arrayList = this.$list;
      DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
      Iterator<String> iterator = arrayList.iterator();
      for (byte b = 0; iterator.hasNext(); b++) {
        String str = (String)iterator.next();
        if (b)
          CollectionsKt.throwIndexOverflow(); 
        str = str;
        if (b == Integer.parseInt(deviceManage2501Activity.shift_speed))
          intRef.element = b; 
      } 
      ThreadUtils.runOnUiThreadDelayed(new DeviceManage2501Activity$showShiftSpeedDialog$2$$ExternalSyntheticLambda0(param1CustomDialog, intRef), 100L);
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$showShiftSpeedDialog$3", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$showShiftSpeedDialog$3 extends OnBindView<CustomDialog> {
    final ArrayList<String> $list;
    
    final DeviceManage2501Activity this$0;
    
    DeviceManage2501Activity$showShiftSpeedDialog$3(DeviceManage2501Activity param1DeviceManage2501Activity, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(WheelPicker param1WheelPicker, CustomDialog param1CustomDialog, View param1View) {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_1E01();
      int i = param1WheelPicker.getCurrentItemPosition();
      BleTool.sendInstruct$default(bleTool, str1 + str2 + "0" + i, null, null, 6, null);
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      ArrayList<String> arrayList = this.$list;
      DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
      WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
      wheelPicker.setData(arrayList);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new DeviceManage2501Activity$showShiftSpeedDialog$3$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.menu_title)).setText(deviceManage2501Activity.getString(R.string.continuous_shift_speed));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new DeviceManage2501Activity$showShiftSpeedDialog$3$$ExternalSyntheticLambda1(wheelPicker, param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$showShiftSpeedDialog$4", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onShow", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$showShiftSpeedDialog$4 extends DialogLifecycleCallback<CustomDialog> {
    final ArrayList<String> $list;
    
    final DeviceManage2501Activity this$0;
    
    DeviceManage2501Activity$showShiftSpeedDialog$4(DeviceManage2501Activity param1DeviceManage2501Activity) {}
    
    private static final void onShow$lambda$1(CustomDialog param1CustomDialog, Ref.IntRef param1IntRef) {
      Intrinsics.checkNotNull(param1CustomDialog);
      ((WheelPicker)param1CustomDialog.getCustomView().findViewById(R.id.wp_menu)).setSelectedItemPosition(param1IntRef.element);
    }
    
    public void onShow(CustomDialog param1CustomDialog) {
      super.onShow((BaseDialog)param1CustomDialog);
      Ref.IntRef intRef = new Ref.IntRef();
      ArrayList<String> arrayList = this.$list;
      DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
      Iterator<String> iterator = arrayList.iterator();
      for (byte b = 0; iterator.hasNext(); b++) {
        String str = (String)iterator.next();
        if (b)
          CollectionsKt.throwIndexOverflow(); 
        if (Intrinsics.areEqual(str, (DeviceManage2501Activity.access$getBinding(deviceManage2501Activity)).tvShiftSpeed.getText().toString()))
          intRef.element = b; 
      } 
      ThreadUtils.runOnUiThreadDelayed(new DeviceManage2501Activity$showShiftSpeedDialog$4$$ExternalSyntheticLambda0(param1CustomDialog, intRef), 100L);
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$updatePassword$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DeviceManage2501Activity$updatePassword$1 extends RxSubscriber<BaseBean> {
    final String $newPwd;
    
    final DeviceManage2501Activity this$0;
    
    DeviceManage2501Activity$updatePassword$1(String param1String) {
      super((Context)param1DeviceManage2501Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        String str2;
        String str1 = this.$newPwd;
        DeviceManage2501Activity deviceManage2501Activity = DeviceManage2501Activity.this;
        if (param1BaseBean.code == 200) {
          str2 = str1;
          String str = "";
          for (byte b = 0; b < str2.length(); b++) {
            String str3 = Integer.toString(str2.charAt(b), CharsKt.checkRadix(16));
            Intrinsics.checkNotNullExpressionValue(str3, "toString(...)");
            str = str + str3;
          } 
          EventBus.getDefault().post(new PasswordEvent(str1));
          BleTool bleTool = BleTool.INSTANCE;
          str2 = InstructChar.getSEND_HEAD_2501();
          str1 = Command_2501.INSTANCE.getC_1703();
          BleTool.sendInstruct$default(bleTool, str2 + str1 + str, null, null, 6, null);
        } else {
          Context context = (Context)str2;
          str1 = str2.getString(R.string.fail);
          Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
          ExtensionsKt.showToast(context, str1);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2501\manage\DeviceManage2501Activity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */