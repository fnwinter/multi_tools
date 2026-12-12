package com.ltwoo.estep.module.device.detail_2501.limit_setting;

import android.util.Log;
import android.view.View;
import androidx.fragment.app.FragmentActivity;
import com.blankj.utilcode.util.ActivityUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.blankj.utilcode.util.VibrateUtils;
import com.bumptech.glide.Glide;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.ble.BleAnswerEvent;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.Command_2501;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.ActLimitSettingSecondBinding;
import com.ltwoo.estep.module.device.detail_2501.DeviceConfig2501;
import com.ltwoo.estep.module.device.detail_2501.fragment.FineTuningControlType;
import java.util.Locale;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\0004\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\b\n\002\b\t\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\013\n\002\b\004\n\002\030\002\n\002\b\004\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\020\020\017\032\0020\0202\006\020\021\032\0020\022H\007J\b\020\023\032\0020\024H\002J\b\020\025\032\0020\020H\026J\b\020\026\032\0020\020H\026J\b\020\027\032\0020\020H\026J\020\020\030\032\0020\0202\006\020\005\032\0020\031H\002J\020\020\032\032\0020\0202\006\020\033\032\0020\031H\002J\b\020\034\032\0020\020H\024R\033\020\005\032\0020\0068FX\002¢\006\f\n\004\b\t\020\n\032\004\b\007\020\bR\032\020\013\032\0020\006X\016¢\006\016\n\000\032\004\b\f\020\b\"\004\b\r\020\016¨\006\035"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingSecondStepActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;", "<init>", "()V", "type", "", "getType", "()I", "type$delegate", "Lkotlin/Lazy;", "firmware_version", "getFirmware_version", "setFirmware_version", "(I)V", "onEvent", "", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "canFineTuning", "", "initData", "initView", "initListener", "showIndicatorArrow", "Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;", "fineTuning", "controlType", "onDestroy", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class LimitSettingSecondStepActivity extends BaseBindingActivity<ActLimitSettingSecondBinding> {
  private int firmware_version = 12;
  
  private final Lazy type$delegate = LazyKt.lazy(new LimitSettingSecondStepActivity$$ExternalSyntheticLambda0(this));
  
  private final boolean canFineTuning() {
    int i = getType();
    boolean bool = false;
    if (i != 0) {
      if (i != 1) {
        if (i == 2) {
          boolean bool1 = bool;
          if (Integer.parseInt(DeviceConfig2501.getBackGearDisplay()) == 1) {
            if (Integer.parseInt(DeviceConfig2501.getFrontGearDisplay()) != 2)
              return bool; 
          } else {
            return bool1;
          } 
        } 
      } else {
        boolean bool1 = bool;
        if (Integer.parseInt(DeviceConfig2501.getBackGearDisplay()) == 1) {
          if (Integer.parseInt(DeviceConfig2501.getFrontGearDisplay()) != 1)
            return bool; 
        } else {
          return bool1;
        } 
      } 
    } else {
      boolean bool1 = bool;
      if (Integer.parseInt(DeviceConfig2501.getBackGearDisplay()) == DeviceConfig2501.INSTANCE.getSpeed()) {
        if (Integer.parseInt(DeviceConfig2501.getFrontGearDisplay()) != 2)
          return bool; 
      } else {
        return bool1;
      } 
    } 
    return true;
  }
  
  private final void fineTuning(FineTuningControlType paramFineTuningControlType) {
    int i = WhenMappings.$EnumSwitchMapping$0[paramFineTuningControlType.ordinal()];
    if (i != 1) {
      if (i == 2) {
        if (this.firmware_version == 13) {
          BleTool bleTool = BleTool.INSTANCE;
          String str2 = InstructChar.getSEND_HEAD_2501();
          String str1 = Command_2501.INSTANCE.getC_050101();
          BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
        } else {
          BleTool bleTool = BleTool.INSTANCE;
          String str1 = InstructChar.getSEND_HEAD_2501();
          String str2 = Command_2501.INSTANCE.getC_1D0100();
          BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
        } 
      } else {
        throw new NoWhenBranchMatchedException();
      } 
    } else if (this.firmware_version == 13) {
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_040101();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    } else {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_1D0101();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    } 
  }
  
  private static final void initListener$lambda$1(LimitSettingSecondStepActivity paramLimitSettingSecondStepActivity, View paramView) {
    paramLimitSettingSecondStepActivity.finish();
  }
  
  private static final void initListener$lambda$2(LimitSettingSecondStepActivity paramLimitSettingSecondStepActivity, View paramView) {
    paramLimitSettingSecondStepActivity.finish();
    ActivityUtils.finishActivity(LimitSettingFirstStepActivity.class);
  }
  
  private static final void initListener$lambda$3(LimitSettingSecondStepActivity paramLimitSettingSecondStepActivity) {
    VibrateUtils.vibrate(15L);
    paramLimitSettingSecondStepActivity.showIndicatorArrow(FineTuningControlType.REDUCE);
    paramLimitSettingSecondStepActivity.fineTuning(FineTuningControlType.REDUCE);
  }
  
  private static final void initListener$lambda$4(LimitSettingSecondStepActivity paramLimitSettingSecondStepActivity, View paramView) {
    VibrateUtils.vibrate(15L);
    paramLimitSettingSecondStepActivity.showIndicatorArrow(FineTuningControlType.REDUCE);
    paramLimitSettingSecondStepActivity.fineTuning(FineTuningControlType.REDUCE);
  }
  
  private static final void initListener$lambda$5(LimitSettingSecondStepActivity paramLimitSettingSecondStepActivity) {
    VibrateUtils.vibrate(15L);
    paramLimitSettingSecondStepActivity.showIndicatorArrow(FineTuningControlType.ADD);
    paramLimitSettingSecondStepActivity.fineTuning(FineTuningControlType.ADD);
  }
  
  private static final void initListener$lambda$6(LimitSettingSecondStepActivity paramLimitSettingSecondStepActivity, View paramView) {
    VibrateUtils.vibrate(15L);
    paramLimitSettingSecondStepActivity.showIndicatorArrow(FineTuningControlType.ADD);
    paramLimitSettingSecondStepActivity.fineTuning(FineTuningControlType.ADD);
  }
  
  private final void showIndicatorArrow(FineTuningControlType paramFineTuningControlType) {
    int i = WhenMappings.$EnumSwitchMapping$0[paramFineTuningControlType.ordinal()];
    if (i != 1) {
      if (i == 2) {
        ((ActLimitSettingSecondBinding)getBinding()).limitLeftArrow.setImageResource(R.drawable.left_indicator_arrow);
        ThreadUtils.runOnUiThreadDelayed(new LimitSettingSecondStepActivity$$ExternalSyntheticLambda2(this), 300L);
      } else {
        throw new NoWhenBranchMatchedException();
      } 
    } else {
      ((ActLimitSettingSecondBinding)getBinding()).limitRightArrow.setImageResource(R.drawable.right_indicator_arrow);
      ThreadUtils.runOnUiThreadDelayed(new LimitSettingSecondStepActivity$$ExternalSyntheticLambda1(this), 300L);
    } 
  }
  
  private static final void showIndicatorArrow$lambda$7(LimitSettingSecondStepActivity paramLimitSettingSecondStepActivity) {
    ((ActLimitSettingSecondBinding)paramLimitSettingSecondStepActivity.getBinding()).limitRightArrow.setImageResource(R.drawable.right_indicator_arrow_2);
  }
  
  private static final void showIndicatorArrow$lambda$8(LimitSettingSecondStepActivity paramLimitSettingSecondStepActivity) {
    ((ActLimitSettingSecondBinding)paramLimitSettingSecondStepActivity.getBinding()).limitLeftArrow.setImageResource(R.drawable.left_indicator_arrow_2);
  }
  
  private static final int type_delegate$lambda$0(LimitSettingSecondStepActivity paramLimitSettingSecondStepActivity) {
    return paramLimitSettingSecondStepActivity.getIntent().getIntExtra("type", 0);
  }
  
  public final int getFirmware_version() {
    return this.firmware_version;
  }
  
  public final int getType() {
    return ((Number)this.type$delegate.getValue()).intValue();
  }
  
  public void initData() {
    this.firmware_version = Integer.parseInt(DeviceConfig2501.INSTANCE.getFirmware_version());
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_1D01FF();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    ((ActLimitSettingSecondBinding)getBinding()).sbLimit.setEnabled(false);
  }
  
  public void initListener() {
    ((ActLimitSettingSecondBinding)getBinding()).include12.ivBack.setOnClickListener(new LimitSettingSecondStepActivity$$ExternalSyntheticLambda3(this));
    ((ActLimitSettingSecondBinding)getBinding()).tvFinish.setOnClickListener(new LimitSettingSecondStepActivity$$ExternalSyntheticLambda4(this));
    ((ActLimitSettingSecondBinding)getBinding()).ivReduce.setLongClickRepeatListener(new LimitSettingSecondStepActivity$$ExternalSyntheticLambda5(this), 200L);
    ((ActLimitSettingSecondBinding)getBinding()).ivReduce.setOnClickListener(new LimitSettingSecondStepActivity$$ExternalSyntheticLambda6(this));
    ((ActLimitSettingSecondBinding)getBinding()).ivAdd.setLongClickRepeatListener(new LimitSettingSecondStepActivity$$ExternalSyntheticLambda7(this), 200L);
    ((ActLimitSettingSecondBinding)getBinding()).ivAdd.setOnClickListener(new LimitSettingSecondStepActivity$$ExternalSyntheticLambda8(this));
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
    int i = getType();
    if (i != 0) {
      if (i != 1) {
        ((ActLimitSettingSecondBinding)getBinding()).include12.tvTitle.setText(getString(R.string.chain_limit));
        Glide.with((FragmentActivity)this).load(Integer.valueOf(R.drawable.ic_fd_limit_setting_3)).into(((ActLimitSettingSecondBinding)getBinding()).ivLimitSettingImg);
        ((ActLimitSettingSecondBinding)getBinding()).tvLimitSettingTip.setText(getString(R.string.limit_setting_second_txt));
      } else {
        ((ActLimitSettingSecondBinding)getBinding()).include12.tvTitle.setText(getString(R.string.low_limit));
        Glide.with((FragmentActivity)this).load(Integer.valueOf(R.drawable.ic_fd_limit_setting)).into(((ActLimitSettingSecondBinding)getBinding()).ivLimitSettingImg);
        ((ActLimitSettingSecondBinding)getBinding()).tvLimitSettingTip.setText(getString(R.string.limit_setting_second_txt));
      } 
    } else {
      ((ActLimitSettingSecondBinding)getBinding()).include12.tvTitle.setText(getString(R.string.high_limit));
      Glide.with((FragmentActivity)this).load(Integer.valueOf(R.drawable.ic_fd_limit_setting_2)).into(((ActLimitSettingSecondBinding)getBinding()).ivLimitSettingImg);
      ((ActLimitSettingSecondBinding)getBinding()).tvLimitSettingTip.setText(getString(R.string.limit_setting_second_txt_2));
    } 
  }
  
  protected void onDestroy() {
    super.onDestroy();
    EventBus.getDefault().unregister(this);
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onEvent(BleAnswerEvent paramBleAnswerEvent) {
    Intrinsics.checkNotNullParameter(paramBleAnswerEvent, "event");
    if (Intrinsics.areEqual(paramBleAnswerEvent.title, "notify")) {
      BleTool bleTool;
      Log.e(getClass().getName(), paramBleAnswerEvent.content);
      String str1 = paramBleAnswerEvent.content;
      Intrinsics.checkNotNullExpressionValue(str1, "content");
      str1 = str1.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
      String str2 = InstructChar.getANSWER_HEAD_2501();
      String str5 = str1;
      boolean bool = StringsKt.contains$default(str5, str2 + "11", false, 2, null);
      String str3 = "0";
      String str4 = "120";
      if (bool) {
        if (!canFineTuning()) {
          finish();
        } else {
          String str;
          int i = getType();
          if (i != 0) {
            if (i != 1) {
              BleTool bleTool1 = BleTool.INSTANCE;
              str3 = str1.substring(34, 38);
              Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
              String str6 = bleTool1.getRealData(str3);
              bleTool = BleTool.INSTANCE;
              str3 = str1.substring(22, 26);
              Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
              str3 = String.valueOf(Integer.parseInt(bleTool.getRealData(str3)) - 25);
              bleTool = BleTool.INSTANCE;
              str1 = str1.substring(22, 26);
              Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
              str1 = bleTool.getRealData(str1);
            } else {
              bleTool = BleTool.INSTANCE;
              str2 = str1.substring(30, 34);
              Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
              str2 = bleTool.getRealData(str2);
              bleTool = BleTool.INSTANCE;
              str1 = str1.substring(34, 38);
              Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
              str1 = bleTool.getRealData(str1);
            } 
          } else {
            BleTool bleTool1 = BleTool.INSTANCE;
            str2 = str1.substring(34, 38);
            Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
            str2 = bleTool1.getRealData(str2);
            bleTool1 = BleTool.INSTANCE;
            str1 = str1.substring(30, 34);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            str = bleTool1.getRealData(str1);
            str1 = "120";
          } 
          if (Integer.parseInt(str1) > 100)
            str1 = str4; 
          ((ActLimitSettingSecondBinding)getBinding()).tvFrontLimitValue.setText(str2);
          ((ActLimitSettingSecondBinding)getBinding()).sbLimit.setMin(Integer.parseInt(str));
          ((ActLimitSettingSecondBinding)getBinding()).sbLimit.setMax(Integer.parseInt(str1));
          ((ActLimitSettingSecondBinding)getBinding()).sbLimit.setProgress(Integer.parseInt(str2));
        } 
      } else if (StringsKt.contains$default((CharSequence)bleTool, str2 + "09", false, 2, null)) {
        if (!canFineTuning())
          finish(); 
      } else if (StringsKt.contains$default((CharSequence)bleTool, str2 + "1D", false, 2, null)) {
        String str6;
        String str7;
        int i = getType();
        if (i != 0) {
          if (i != 1) {
            BleTool bleTool1 = BleTool.INSTANCE;
            str3 = str1.substring(34, 38);
            Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
            str6 = bleTool1.getRealData(str3);
            bleTool = BleTool.INSTANCE;
            str3 = str1.substring(22, 26);
            Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
            str3 = String.valueOf(Integer.parseInt(bleTool.getRealData(str3)) - 25);
            bleTool = BleTool.INSTANCE;
            str1 = str1.substring(22, 26);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            str1 = bleTool.getRealData(str1);
          } else {
            BleTool bleTool1 = BleTool.INSTANCE;
            String str = str1.substring(26, 30);
            Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
            str6 = bleTool1.getRealData(str);
            BleTool bleTool2 = BleTool.INSTANCE;
            str1 = str1.substring(18, 22);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            str1 = bleTool2.getRealData(str1);
          } 
        } else {
          BleTool bleTool1 = BleTool.INSTANCE;
          str3 = str1.substring(30, 34);
          Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
          str6 = bleTool1.getRealData(str3);
          BleTool bleTool2 = BleTool.INSTANCE;
          str1 = str1.substring(22, 26);
          Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
          str7 = bleTool2.getRealData(str1);
          str1 = "120";
        } 
        if (Integer.parseInt(str1) <= 100)
          str4 = str1; 
        ((ActLimitSettingSecondBinding)getBinding()).tvFrontLimitValue.setText(str6);
        ((ActLimitSettingSecondBinding)getBinding()).sbLimit.setMin(Integer.parseInt(str7));
        ((ActLimitSettingSecondBinding)getBinding()).sbLimit.setMax(Integer.parseInt(str4));
        ((ActLimitSettingSecondBinding)getBinding()).sbLimit.setProgress(Integer.parseInt(str6));
      } 
    } 
  }
  
  public final void setFirmware_version(int paramInt) {
    this.firmware_version = paramInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2501\limit_setting\LimitSettingSecondStepActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */