package com.ltwoo.estep.module.device.detail_2402.limit_setting;

import android.content.Context;
import android.content.Intent;
import android.util.Log;
import android.view.View;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import androidx.lifecycle.MutableLiveData;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.blankj.utilcode.util.VibrateUtils;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.ble.BleAnswerEvent;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.Command_2501;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.ActLimitSettingFirstBinding;
import com.ltwoo.estep.module.device.detail_2501.DeviceConfig2501;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\0004\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\b\n\002\b\005\n\002\030\002\n\002\020\013\n\002\b\003\n\002\020\002\n\002\b\004\n\002\030\002\n\002\b\003\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\020\032\0020\021H\026J\b\020\022\032\0020\021H\026J\b\020\023\032\0020\021H\002J\020\020\024\032\0020\0212\006\020\025\032\0020\026H\007J\b\020\027\032\0020\021H\026J\b\020\030\032\0020\021H\024R\033\020\005\032\0020\0068FX\002¢\006\f\n\004\b\t\020\n\032\004\b\007\020\bR\027\020\013\032\b\022\004\022\0020\r0\f¢\006\b\n\000\032\004\b\016\020\017¨\006\031"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;", "<init>", "()V", "type", "", "getType", "()I", "type$delegate", "Lkotlin/Lazy;", "nextBtnObserve", "Landroidx/lifecycle/MutableLiveData;", "", "getNextBtnObserve", "()Landroidx/lifecycle/MutableLiveData;", "initData", "", "initView", "setNextBtnValue", "onEvent", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "initListener", "onDestroy", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class LimitSettingFirstStep2402 extends BaseBindingActivity<ActLimitSettingFirstBinding> {
  private final MutableLiveData<Boolean> nextBtnObserve = new MutableLiveData();
  
  private final Lazy type$delegate = LazyKt.lazy(new LimitSettingFirstStep2402$$ExternalSyntheticLambda1(this));
  
  private static final void initListener$lambda$2(LimitSettingFirstStep2402 paramLimitSettingFirstStep2402, View paramView) {
    paramLimitSettingFirstStep2402.finish();
  }
  
  private static final void initListener$lambda$3(LimitSettingFirstStep2402 paramLimitSettingFirstStep2402, View paramView) {
    paramLimitSettingFirstStep2402.startActivity((new Intent((Context)paramLimitSettingFirstStep2402, LimitSettingSecondStep2402.class)).putExtra("type", paramLimitSettingFirstStep2402.getType()));
  }
  
  private static final void initListener$lambda$4(View paramView) {
    VibrateUtils.vibrate(15L);
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2501.INSTANCE.getC_000101();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
  }
  
  private static final void initListener$lambda$5(View paramView) {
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
    boolean bool3 = false;
    boolean bool1 = false;
    boolean bool2 = false;
    if (i != 0) {
      if (i != 1) {
        if (i == 2) {
          MutableLiveData<Boolean> mutableLiveData = this.nextBtnObserve;
          bool1 = bool2;
          if (Integer.parseInt(DeviceConfig2501.getFrontGearDisplay()) == 2)
            bool1 = true; 
          mutableLiveData.postValue(Boolean.valueOf(bool1));
        } 
      } else {
        MutableLiveData<Boolean> mutableLiveData = this.nextBtnObserve;
        bool1 = bool3;
        if (Integer.parseInt(DeviceConfig2501.getFrontGearDisplay()) == 1)
          bool1 = true; 
        mutableLiveData.postValue(Boolean.valueOf(bool1));
      } 
    } else {
      MutableLiveData<Boolean> mutableLiveData = this.nextBtnObserve;
      if (Integer.parseInt(DeviceConfig2501.getFrontGearDisplay()) == 2)
        bool1 = true; 
      mutableLiveData.postValue(Boolean.valueOf(bool1));
    } 
  }
  
  private static final int type_delegate$lambda$0(LimitSettingFirstStep2402 paramLimitSettingFirstStep2402) {
    return paramLimitSettingFirstStep2402.getIntent().getIntExtra("type", 0);
  }
  
  public final MutableLiveData<Boolean> getNextBtnObserve() {
    return this.nextBtnObserve;
  }
  
  public final int getType() {
    return ((Number)this.type$delegate.getValue()).intValue();
  }
  
  public void initData() {}
  
  public void initListener() {
    ((ActLimitSettingFirstBinding)getBinding()).include11.ivBack.setOnClickListener(new LimitSettingFirstStep2402$$ExternalSyntheticLambda2(this));
    ((ActLimitSettingFirstBinding)getBinding()).tvNext.setOnClickListener(new LimitSettingFirstStep2402$$ExternalSyntheticLambda3(this));
    ClickUtils.applySingleDebouncing((View)((ActLimitSettingFirstBinding)getBinding()).fdGearUp, 300L, new LimitSettingFirstStep2402$$ExternalSyntheticLambda4());
    ClickUtils.applySingleDebouncing((View)((ActLimitSettingFirstBinding)getBinding()).fdGearDown, 300L, new LimitSettingFirstStep2402$$ExternalSyntheticLambda5());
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
    ThreadUtils.runOnUiThreadDelayed(new LimitSettingFirstStep2402$$ExternalSyntheticLambda0(), 200L);
    ((ActLimitSettingFirstBinding)getBinding()).rdGearUp.setVisibility(8);
    ((ActLimitSettingFirstBinding)getBinding()).rdGearDown.setVisibility(8);
  }
  
  protected void onDestroy() {
    super.onDestroy();
    EventBus.getDefault().unregister(this);
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onEvent(BleAnswerEvent paramBleAnswerEvent) {
    Intrinsics.checkNotNullParameter(paramBleAnswerEvent, "event");
    Log.e(getClass().getName(), paramBleAnswerEvent.content);
    String str1 = paramBleAnswerEvent.content;
    String str2 = InstructChar.getANSWER_HEAD_2501();
    Intrinsics.checkNotNull(str1);
    if (Intrinsics.areEqual(paramBleAnswerEvent.title, "notify") && StringsKt.contains$default(str1, str2 + "11", false, 2, null)) {
      DeviceConfig2501 deviceConfig2501 = DeviceConfig2501.INSTANCE;
      BleTool bleTool = BleTool.INSTANCE;
      str1 = str1.substring(18, 20);
      Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
      deviceConfig2501.setCurrentFrontGear(Integer.parseInt(bleTool.getRealData(str1)));
      str1 = DeviceConfig2501.getFrontGearDisplay();
      ((ActLimitSettingFirstBinding)getBinding()).tvFrontGear.setText(str1);
      ((ActLimitSettingFirstBinding)getBinding()).gvFront.setSelectGear(Integer.parseInt(str1));
      setNextBtnValue();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2402\limit_setting\LimitSettingFirstStep2402.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */