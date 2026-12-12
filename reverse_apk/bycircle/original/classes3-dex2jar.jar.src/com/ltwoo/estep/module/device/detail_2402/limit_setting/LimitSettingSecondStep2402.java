package com.ltwoo.estep.module.device.detail_2402.limit_setting;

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

@Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\b\n\002\b\005\n\002\020\016\n\002\b\005\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\013\n\002\b\004\n\002\030\002\n\002\b\004\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\020\020\021\032\0020\0222\006\020\023\032\0020\024H\007J\b\020\025\032\0020\026H\002J\b\020\027\032\0020\022H\026J\b\020\030\032\0020\022H\026J\b\020\031\032\0020\022H\026J\020\020\032\032\0020\0222\006\020\005\032\0020\033H\002J\020\020\034\032\0020\0222\006\020\035\032\0020\033H\002J\b\020\036\032\0020\022H\024R\033\020\005\032\0020\0068FX\002¢\006\f\n\004\b\t\020\n\032\004\b\007\020\bR\032\020\013\032\0020\fX\016¢\006\016\n\000\032\004\b\r\020\016\"\004\b\017\020\020¨\006\037"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingSecondStep2402;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;", "<init>", "()V", "type", "", "getType", "()I", "type$delegate", "Lkotlin/Lazy;", "limitValue", "", "getLimitValue", "()Ljava/lang/String;", "setLimitValue", "(Ljava/lang/String;)V", "onEvent", "", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "canFineTuning", "", "initData", "initView", "initListener", "showIndicatorArrow", "Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;", "fineTuning", "controlType", "onDestroy", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class LimitSettingSecondStep2402 extends BaseBindingActivity<ActLimitSettingSecondBinding> {
  private String limitValue = "0";
  
  private final Lazy type$delegate = LazyKt.lazy(new LimitSettingSecondStep2402$$ExternalSyntheticLambda0(this));
  
  private final boolean canFineTuning() {
    int i = getType();
    boolean bool = false;
    if ((i != 0) ? ((i != 1) ? (i == 2 && Integer.parseInt(DeviceConfig2501.getFrontGearDisplay()) != 2) : (Integer.parseInt(DeviceConfig2501.getFrontGearDisplay()) != 1)) : (Integer.parseInt(DeviceConfig2501.getFrontGearDisplay()) != 2))
      bool = true; 
    return bool;
  }
  
  private final void fineTuning(FineTuningControlType paramFineTuningControlType) {
    int i = WhenMappings.$EnumSwitchMapping$0[paramFineTuningControlType.ordinal()];
    if (i != 1) {
      if (i == 2) {
        i = getType();
        if (i != 0) {
          if (i != 1) {
            if (i == 2) {
              BleTool bleTool = BleTool.INSTANCE;
              String str1 = InstructChar.getSEND_HEAD_2501();
              String str2 = Command_2501.INSTANCE.getC_1D0104();
              BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
            } 
          } else {
            BleTool bleTool = BleTool.INSTANCE;
            String str2 = InstructChar.getSEND_HEAD_2501();
            String str1 = Command_2501.INSTANCE.getC_1D0102();
            BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
          } 
        } else {
          BleTool bleTool = BleTool.INSTANCE;
          String str2 = InstructChar.getSEND_HEAD_2501();
          String str1 = Command_2501.INSTANCE.getC_1D0100();
          BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
        } 
      } else {
        throw new NoWhenBranchMatchedException();
      } 
    } else {
      i = getType();
      if (i != 0) {
        if (i != 1) {
          if (i == 2) {
            BleTool bleTool = BleTool.INSTANCE;
            String str2 = InstructChar.getSEND_HEAD_2501();
            String str1 = Command_2501.INSTANCE.getC_1D0105();
            BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
          } 
        } else {
          BleTool bleTool = BleTool.INSTANCE;
          String str2 = InstructChar.getSEND_HEAD_2501();
          String str1 = Command_2501.INSTANCE.getC_1D0103();
          BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
        } 
      } else {
        BleTool bleTool = BleTool.INSTANCE;
        String str2 = InstructChar.getSEND_HEAD_2501();
        String str1 = Command_2501.INSTANCE.getC_1D0101();
        BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
      } 
    } 
  }
  
  private static final void initListener$lambda$1(LimitSettingSecondStep2402 paramLimitSettingSecondStep2402, View paramView) {
    paramLimitSettingSecondStep2402.finish();
  }
  
  private static final void initListener$lambda$2(LimitSettingSecondStep2402 paramLimitSettingSecondStep2402, View paramView) {
    paramLimitSettingSecondStep2402.finish();
    ActivityUtils.finishActivity(LimitSettingFirstStep2402.class);
  }
  
  private static final void initListener$lambda$3(LimitSettingSecondStep2402 paramLimitSettingSecondStep2402) {
    VibrateUtils.vibrate(15L);
    paramLimitSettingSecondStep2402.showIndicatorArrow(FineTuningControlType.REDUCE);
    paramLimitSettingSecondStep2402.fineTuning(FineTuningControlType.REDUCE);
  }
  
  private static final void initListener$lambda$4(LimitSettingSecondStep2402 paramLimitSettingSecondStep2402, View paramView) {
    VibrateUtils.vibrate(15L);
    paramLimitSettingSecondStep2402.showIndicatorArrow(FineTuningControlType.REDUCE);
    paramLimitSettingSecondStep2402.fineTuning(FineTuningControlType.REDUCE);
  }
  
  private static final void initListener$lambda$5(LimitSettingSecondStep2402 paramLimitSettingSecondStep2402) {
    VibrateUtils.vibrate(15L);
    paramLimitSettingSecondStep2402.showIndicatorArrow(FineTuningControlType.ADD);
    paramLimitSettingSecondStep2402.fineTuning(FineTuningControlType.ADD);
  }
  
  private static final void initListener$lambda$6(LimitSettingSecondStep2402 paramLimitSettingSecondStep2402, View paramView) {
    VibrateUtils.vibrate(15L);
    paramLimitSettingSecondStep2402.showIndicatorArrow(FineTuningControlType.ADD);
    paramLimitSettingSecondStep2402.fineTuning(FineTuningControlType.ADD);
  }
  
  private final void showIndicatorArrow(FineTuningControlType paramFineTuningControlType) {
    int i = WhenMappings.$EnumSwitchMapping$0[paramFineTuningControlType.ordinal()];
    if (i != 1) {
      if (i == 2) {
        ((ActLimitSettingSecondBinding)getBinding()).limitLeftArrow.setImageResource(R.drawable.left_indicator_arrow);
        ThreadUtils.runOnUiThreadDelayed(new LimitSettingSecondStep2402$$ExternalSyntheticLambda2(this), 300L);
      } else {
        throw new NoWhenBranchMatchedException();
      } 
    } else {
      ((ActLimitSettingSecondBinding)getBinding()).limitRightArrow.setImageResource(R.drawable.right_indicator_arrow);
      ThreadUtils.runOnUiThreadDelayed(new LimitSettingSecondStep2402$$ExternalSyntheticLambda1(this), 300L);
    } 
  }
  
  private static final void showIndicatorArrow$lambda$7(LimitSettingSecondStep2402 paramLimitSettingSecondStep2402) {
    ((ActLimitSettingSecondBinding)paramLimitSettingSecondStep2402.getBinding()).limitRightArrow.setImageResource(R.drawable.right_indicator_arrow_2);
  }
  
  private static final void showIndicatorArrow$lambda$8(LimitSettingSecondStep2402 paramLimitSettingSecondStep2402) {
    ((ActLimitSettingSecondBinding)paramLimitSettingSecondStep2402.getBinding()).limitLeftArrow.setImageResource(R.drawable.left_indicator_arrow_2);
  }
  
  private static final int type_delegate$lambda$0(LimitSettingSecondStep2402 paramLimitSettingSecondStep2402) {
    return paramLimitSettingSecondStep2402.getIntent().getIntExtra("type", 0);
  }
  
  public final String getLimitValue() {
    return this.limitValue;
  }
  
  public final int getType() {
    return ((Number)this.type$delegate.getValue()).intValue();
  }
  
  public void initData() {
    int i = getType();
    if (i != 0) {
      if (i != 1) {
        if (i == 2) {
          BleTool bleTool = BleTool.INSTANCE;
          String str1 = InstructChar.getSEND_HEAD_2501();
          String str2 = Command_2501.INSTANCE.getC_1D01F2();
          BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
        } 
      } else {
        BleTool bleTool = BleTool.INSTANCE;
        String str1 = InstructChar.getSEND_HEAD_2501();
        String str2 = Command_2501.INSTANCE.getC_1D01F1();
        BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
      } 
    } else {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_1D01F0();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    } 
    ((ActLimitSettingSecondBinding)getBinding()).sbLimit.setEnabled(false);
  }
  
  public void initListener() {
    ((ActLimitSettingSecondBinding)getBinding()).include12.ivBack.setOnClickListener(new LimitSettingSecondStep2402$$ExternalSyntheticLambda3(this));
    ((ActLimitSettingSecondBinding)getBinding()).tvFinish.setOnClickListener(new LimitSettingSecondStep2402$$ExternalSyntheticLambda4(this));
    ((ActLimitSettingSecondBinding)getBinding()).ivReduce.setLongClickRepeatListener(new LimitSettingSecondStep2402$$ExternalSyntheticLambda5(this), 200L);
    ((ActLimitSettingSecondBinding)getBinding()).ivReduce.setOnClickListener(new LimitSettingSecondStep2402$$ExternalSyntheticLambda6(this));
    ((ActLimitSettingSecondBinding)getBinding()).ivAdd.setLongClickRepeatListener(new LimitSettingSecondStep2402$$ExternalSyntheticLambda7(this), 200L);
    ((ActLimitSettingSecondBinding)getBinding()).ivAdd.setOnClickListener(new LimitSettingSecondStep2402$$ExternalSyntheticLambda8(this));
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
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_1D01FE();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    EventBus.getDefault().unregister(this);
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onEvent(BleAnswerEvent paramBleAnswerEvent) {
    Intrinsics.checkNotNullParameter(paramBleAnswerEvent, "event");
    if (Intrinsics.areEqual(paramBleAnswerEvent.title, "notify")) {
      Log.e(getClass().getName(), paramBleAnswerEvent.content);
      String str1 = paramBleAnswerEvent.content;
      Intrinsics.checkNotNullExpressionValue(str1, "content");
      str1 = str1.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
      String str3 = InstructChar.getANSWER_HEAD_2501();
      String str2 = str1;
      if (StringsKt.contains$default(str2, str3 + "11", false, 2, null)) {
        if (!canFineTuning())
          finish(); 
      } else {
        BleTool bleTool;
        String str;
        if (StringsKt.contains$default(str2, str3 + "1D", false, 2, null)) {
          int i = getType();
          if (i != 0) {
            if (i != 1) {
              BleTool bleTool1 = BleTool.INSTANCE;
              str1 = str1.substring(34, 38);
              Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
              this.limitValue = bleTool1.getRealData(str1);
              bleTool1 = BleTool.INSTANCE;
              str1 = InstructChar.getSEND_HEAD_2501();
              str3 = Command_2501.INSTANCE.getC_18020105();
              BleTool.sendInstruct$default(bleTool1, str1 + str3, null, null, 6, null);
            } else {
              BleTool bleTool1 = BleTool.INSTANCE;
              str1 = str1.substring(26, 30);
              Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
              this.limitValue = bleTool1.getRealData(str1);
              bleTool = BleTool.INSTANCE;
              str = InstructChar.getSEND_HEAD_2501();
              str3 = Command_2501.INSTANCE.getC_18020104();
              BleTool.sendInstruct$default(bleTool, str + str3, null, null, 6, null);
            } 
          } else {
            BleTool bleTool1 = BleTool.INSTANCE;
            String str4 = bleTool.substring(30, 34);
            Intrinsics.checkNotNullExpressionValue(str4, "substring(...)");
            this.limitValue = bleTool1.getRealData(str4);
            bleTool = BleTool.INSTANCE;
            str3 = InstructChar.getSEND_HEAD_2501();
            str = Command_2501.INSTANCE.getC_18020103();
            BleTool.sendInstruct$default(bleTool, str3 + str, null, null, 6, null);
          } 
        } else {
          if (StringsKt.contains$default(str, str3 + "18", false, 2, null)) {
            str = bleTool.substring(18, 20);
            Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
            if (Intrinsics.areEqual(str, "01")) {
              str = bleTool.substring(20, 22);
              Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
              if (!Intrinsics.areEqual(str, "03")) {
                str = bleTool.substring(20, 22);
                Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
                if (!Intrinsics.areEqual(str, "04")) {
                  str = bleTool.substring(20, 22);
                  Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
                  if (Intrinsics.areEqual(str, "05")) {
                    BleTool bleTool3 = BleTool.INSTANCE;
                    str3 = bleTool.substring(30, 34);
                    Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
                    String str7 = bleTool3.getRealData(str3);
                    BleTool bleTool4 = BleTool.INSTANCE;
                    String str9 = bleTool.substring(22, 26);
                    Intrinsics.checkNotNullExpressionValue(str9, "substring(...)");
                    String str8 = bleTool4.getRealData(str9);
                    int j = Integer.parseInt(str7);
                    Log.e("FDFineTuneRange", "Fine-tune max: " + j + "   Fine-tune min: " + str8);
                    Log.e("FDFineTuneRange", (String)bleTool);
                    ((ActLimitSettingSecondBinding)getBinding()).sbLimit.setMin(Integer.parseInt(str8));
                    ((ActLimitSettingSecondBinding)getBinding()).sbLimit.setMax(Integer.parseInt(str7));
                    ((ActLimitSettingSecondBinding)getBinding()).tvFrontLimitValue.setText(this.limitValue);
                    ((ActLimitSettingSecondBinding)getBinding()).sbLimit.setProgress(Integer.parseInt(this.limitValue));
                  } 
                  return;
                } 
              } 
            } else {
              return;
            } 
          } else {
            return;
          } 
          BleTool bleTool1 = BleTool.INSTANCE;
          str3 = bleTool.substring(30, 34);
          Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
          String str4 = bleTool1.getRealData(str3);
          BleTool bleTool2 = BleTool.INSTANCE;
          String str6 = bleTool.substring(22, 26);
          Intrinsics.checkNotNullExpressionValue(str6, "substring(...)");
          String str5 = bleTool2.getRealData(str6);
          int i = Integer.parseInt(str4);
          Log.e("FDFineTuneRange", "Fine-tune max: " + i + "   Fine-tune min: " + str5);
          Log.e("FDFineTuneRange", (String)bleTool);
          ((ActLimitSettingSecondBinding)getBinding()).sbLimit.setMin(Integer.parseInt(str5));
          ((ActLimitSettingSecondBinding)getBinding()).sbLimit.setMax(Integer.parseInt(str4));
          ((ActLimitSettingSecondBinding)getBinding()).tvFrontLimitValue.setText(this.limitValue);
          ((ActLimitSettingSecondBinding)getBinding()).sbLimit.setProgress(Integer.parseInt(this.limitValue));
        } 
      } 
    } 
  }
  
  public final void setLimitValue(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    this.limitValue = paramString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2402\limit_setting\LimitSettingSecondStep2402.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */