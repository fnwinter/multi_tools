package com.ltwoo.estep.module.device.detail_2501.limit_setting;

import android.content.Context;
import android.content.Intent;
import android.util.Log;
import android.view.View;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import androidx.core.content.ContextCompat;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.Observer;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.blankj.utilcode.util.VibrateUtils;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.ble.BleAnswerEvent;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.Command_2501;
import com.ltwoo.estep.ble.DeviceType;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.ActLimitSettingFirstBinding;
import com.ltwoo.estep.module.device.detail_2501.DeviceConfig2501;
import com.ltwoo.estep.module.device.detail_2503.limit_setting.LimitSettingSecondStep2503;
import kotlin.Function;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.FunctionAdapter;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\0004\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\b\n\002\b\005\n\002\030\002\n\002\020\013\n\002\b\003\n\002\020\002\n\002\b\003\n\002\030\002\n\002\b\004\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\020\032\0020\021H\026J\b\020\022\032\0020\021H\026J\020\020\023\032\0020\0212\006\020\024\032\0020\025H\007J\b\020\026\032\0020\021H\002J\b\020\027\032\0020\021H\026J\b\020\030\032\0020\021H\024R\033\020\005\032\0020\0068FX\002¢\006\f\n\004\b\t\020\n\032\004\b\007\020\bR\027\020\013\032\b\022\004\022\0020\r0\f¢\006\b\n\000\032\004\b\016\020\017¨\006\031"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingFirstStepActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;", "<init>", "()V", "type", "", "getType", "()I", "type$delegate", "Lkotlin/Lazy;", "nextBtnObserve", "Landroidx/lifecycle/MutableLiveData;", "", "getNextBtnObserve", "()Landroidx/lifecycle/MutableLiveData;", "initData", "", "initView", "onEvent", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "setNextBtnValue", "initListener", "onDestroy", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class LimitSettingFirstStepActivity extends BaseBindingActivity<ActLimitSettingFirstBinding> {
  private final MutableLiveData<Boolean> nextBtnObserve = new MutableLiveData();
  
  private final Lazy type$delegate = LazyKt.lazy(new LimitSettingFirstStepActivity$$ExternalSyntheticLambda7(this));
  
  private static final Unit initListener$lambda$2(LimitSettingFirstStepActivity paramLimitSettingFirstStepActivity, Boolean paramBoolean) {
    ((ActLimitSettingFirstBinding)paramLimitSettingFirstStepActivity.getBinding()).tvNext.setEnabled(paramBoolean.booleanValue());
    if (paramBoolean.booleanValue()) {
      ((ActLimitSettingFirstBinding)paramLimitSettingFirstStepActivity.getBinding()).tvNext.setBackgroundResource(R.drawable.btn_confirm_shape);
      ((ActLimitSettingFirstBinding)paramLimitSettingFirstStepActivity.getBinding()).tvNext.setTextColor(ContextCompat.getColor((Context)paramLimitSettingFirstStepActivity, R.color.white));
    } else {
      ((ActLimitSettingFirstBinding)paramLimitSettingFirstStepActivity.getBinding()).tvNext.setBackgroundResource(R.drawable.btn_grey_shape_solid);
      ((ActLimitSettingFirstBinding)paramLimitSettingFirstStepActivity.getBinding()).tvNext.setTextColor(ContextCompat.getColor((Context)paramLimitSettingFirstStepActivity, R.color.textDisable));
    } 
    return Unit.INSTANCE;
  }
  
  private static final void initListener$lambda$3(LimitSettingFirstStepActivity paramLimitSettingFirstStepActivity, View paramView) {
    paramLimitSettingFirstStepActivity.finish();
  }
  
  private static final void initListener$lambda$4(LimitSettingFirstStepActivity paramLimitSettingFirstStepActivity, View paramView) {
    Intent intent;
    int i;
    DeviceType deviceType = BleTool.INSTANCE.getDeviceType();
    if (deviceType == null) {
      i = -1;
    } else {
      i = WhenMappings.$EnumSwitchMapping$0[deviceType.ordinal()];
    } 
    if (i != 1 && i != 2 && i != 3 && i != 4) {
      intent = (new Intent((Context)paramLimitSettingFirstStepActivity, LimitSettingSecondStepActivity.class)).putExtra("type", paramLimitSettingFirstStepActivity.getType());
    } else {
      intent = (new Intent((Context)paramLimitSettingFirstStepActivity, LimitSettingSecondStep2503.class)).putExtra("type", paramLimitSettingFirstStepActivity.getType());
    } 
    paramLimitSettingFirstStepActivity.startActivity(intent);
  }
  
  private static final void initListener$lambda$5(View paramView) {
    VibrateUtils.vibrate(15L);
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2501.INSTANCE.getC_000100();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
  }
  
  private static final void initListener$lambda$6(View paramView) {
    VibrateUtils.vibrate(15L);
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2501.INSTANCE.getC_010100();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
  }
  
  private static final void initListener$lambda$7(View paramView) {
    VibrateUtils.vibrate(15L);
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_000101();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
  }
  
  private static final void initListener$lambda$8(View paramView) {
    VibrateUtils.vibrate(15L);
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2501.INSTANCE.getC_010101();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
  }
  
  private static final void initView$lambda$1() {
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_1100();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
  }
  
  private final void setNextBtnValue() {
    int i = getType();
    boolean bool2 = false;
    boolean bool3 = false;
    boolean bool1 = false;
    if (i != 0) {
      if (i != 1) {
        if (i == 2) {
          MutableLiveData<Boolean> mutableLiveData = this.nextBtnObserve;
          boolean bool = bool1;
          if (Integer.parseInt(DeviceConfig2501.getBackGearDisplay()) == 1) {
            bool = bool1;
            if (Integer.parseInt(DeviceConfig2501.getFrontGearDisplay()) == 2)
              bool = true; 
          } 
          mutableLiveData.postValue(Boolean.valueOf(bool));
        } 
      } else {
        MutableLiveData<Boolean> mutableLiveData = this.nextBtnObserve;
        boolean bool = bool2;
        if (Integer.parseInt(DeviceConfig2501.getBackGearDisplay()) == 1) {
          bool = bool2;
          if (Integer.parseInt(DeviceConfig2501.getFrontGearDisplay()) == 1)
            bool = true; 
        } 
        mutableLiveData.postValue(Boolean.valueOf(bool));
      } 
    } else {
      MutableLiveData<Boolean> mutableLiveData = this.nextBtnObserve;
      boolean bool = bool3;
      if (Integer.parseInt(DeviceConfig2501.getBackGearDisplay()) == DeviceConfig2501.INSTANCE.getSpeed()) {
        bool = bool3;
        if (Integer.parseInt(DeviceConfig2501.getFrontGearDisplay()) == 2)
          bool = true; 
      } 
      mutableLiveData.postValue(Boolean.valueOf(bool));
    } 
  }
  
  private static final int type_delegate$lambda$0(LimitSettingFirstStepActivity paramLimitSettingFirstStepActivity) {
    return paramLimitSettingFirstStepActivity.getIntent().getIntExtra("type", 0);
  }
  
  public final MutableLiveData<Boolean> getNextBtnObserve() {
    return this.nextBtnObserve;
  }
  
  public final int getType() {
    return ((Number)this.type$delegate.getValue()).intValue();
  }
  
  public void initData() {}
  
  public void initListener() {
    this.nextBtnObserve.observe((LifecycleOwner)this, new LimitSettingFirstStepActivity$sam$androidx_lifecycle_Observer$0(new LimitSettingFirstStepActivity$$ExternalSyntheticLambda0(this)));
    ((ActLimitSettingFirstBinding)getBinding()).include11.ivBack.setOnClickListener(new LimitSettingFirstStepActivity$$ExternalSyntheticLambda1(this));
    ((ActLimitSettingFirstBinding)getBinding()).tvNext.setOnClickListener(new LimitSettingFirstStepActivity$$ExternalSyntheticLambda2(this));
    ClickUtils.applySingleDebouncing((View)((ActLimitSettingFirstBinding)getBinding()).rdGearUp, 300L, new LimitSettingFirstStepActivity$$ExternalSyntheticLambda3());
    ClickUtils.applySingleDebouncing((View)((ActLimitSettingFirstBinding)getBinding()).rdGearDown, 300L, new LimitSettingFirstStepActivity$$ExternalSyntheticLambda4());
    ClickUtils.applySingleDebouncing((View)((ActLimitSettingFirstBinding)getBinding()).fdGearUp, 300L, new LimitSettingFirstStepActivity$$ExternalSyntheticLambda5());
    ClickUtils.applySingleDebouncing((View)((ActLimitSettingFirstBinding)getBinding()).fdGearDown, 300L, new LimitSettingFirstStepActivity$$ExternalSyntheticLambda6());
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
    Animation animation = AnimationUtils.loadAnimation((Context)this, R.anim.limit_setting_twinkle);
    Intrinsics.checkNotNullExpressionValue(animation, "loadAnimation(...)");
    int i = getType();
    if (i != 0) {
      if (i != 1) {
        if (i == 2) {
          ((ActLimitSettingFirstBinding)getBinding()).include11.tvTitle.setText(getString(R.string.chain_limit));
          ((ActLimitSettingFirstBinding)getBinding()).ivRdBigArrow.setVisibility(0);
          ((ActLimitSettingFirstBinding)getBinding()).ivFdBigArrow.setVisibility(0);
          ((ActLimitSettingFirstBinding)getBinding()).ivRdBigArrow.startAnimation(animation);
          ((ActLimitSettingFirstBinding)getBinding()).ivFdBigArrow.startAnimation(animation);
        } 
      } else {
        ((ActLimitSettingFirstBinding)getBinding()).include11.tvTitle.setText(getString(R.string.low_limit));
        ((ActLimitSettingFirstBinding)getBinding()).ivRdBigArrow.setVisibility(0);
        ((ActLimitSettingFirstBinding)getBinding()).ivFdSmallArrow.setVisibility(0);
        ((ActLimitSettingFirstBinding)getBinding()).ivRdBigArrow.startAnimation(animation);
        ((ActLimitSettingFirstBinding)getBinding()).ivFdSmallArrow.startAnimation(animation);
      } 
    } else {
      ((ActLimitSettingFirstBinding)getBinding()).include11.tvTitle.setText(getString(R.string.high_limit));
      ((ActLimitSettingFirstBinding)getBinding()).ivRdSmallArrow.setVisibility(0);
      ((ActLimitSettingFirstBinding)getBinding()).ivFdBigArrow.setVisibility(0);
      ((ActLimitSettingFirstBinding)getBinding()).ivRdSmallArrow.startAnimation(animation);
      ((ActLimitSettingFirstBinding)getBinding()).ivFdBigArrow.startAnimation(animation);
    } 
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_0900();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    ThreadUtils.runOnUiThreadDelayed(new LimitSettingFirstStepActivity$$ExternalSyntheticLambda8(), 200L);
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
      DeviceConfig2501 deviceConfig2501;
      Log.e(getClass().getName(), paramBleAnswerEvent.content);
      String str1 = paramBleAnswerEvent.content;
      String str3 = InstructChar.getANSWER_HEAD_2501();
      Intrinsics.checkNotNull(str1);
      String str2 = str1;
      if (StringsKt.contains$default(str2, str3 + "09", false, 2, null)) {
        deviceConfig2501 = DeviceConfig2501.INSTANCE;
        bleTool = BleTool.INSTANCE;
        str1 = str1.substring(18, 20);
        Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
        deviceConfig2501.setCurrentBackGear(Integer.parseInt(bleTool.getRealData(str1)));
        int i = Integer.parseInt(DeviceConfig2501.getBackGearDisplay());
        ((ActLimitSettingFirstBinding)getBinding()).tvBackGear.setText(String.valueOf(i));
        ((ActLimitSettingFirstBinding)getBinding()).gvBack.setMaxNum(DeviceConfig2501.INSTANCE.getSpeed());
        ((ActLimitSettingFirstBinding)getBinding()).gvBack.setSelectGear(i);
        setNextBtnValue();
      } else if (StringsKt.contains$default((CharSequence)bleTool, deviceConfig2501 + "11", false, 2, null)) {
        DeviceConfig2501 deviceConfig25011 = DeviceConfig2501.INSTANCE;
        BleTool bleTool1 = BleTool.INSTANCE;
        str1 = str1.substring(18, 20);
        Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
        deviceConfig25011.setCurrentFrontGear(Integer.parseInt(bleTool1.getRealData(str1)));
        str1 = DeviceConfig2501.getFrontGearDisplay();
        ((ActLimitSettingFirstBinding)getBinding()).tvFrontGear.setText(str1);
        ((ActLimitSettingFirstBinding)getBinding()).gvFront.setSelectGear(Integer.parseInt(str1));
        setNextBtnValue();
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2501\limit_setting\LimitSettingFirstStepActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */