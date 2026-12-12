package com.ltwoo.estep.module.device.detail_2501.fragment;

import android.content.Intent;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import androidx.viewbinding.ViewBinding;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.blankj.utilcode.util.VibrateUtils;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.dialogs.WaitDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.ble.BleAnswerEvent;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.Command_2501;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.Frag2501FrontBinding;
import com.ltwoo.estep.module.device.detail_2501.DeviceConfig2501;
import com.ltwoo.estep.module.device.detail_2501.limit_setting.LimitSettingActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\000\\\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\005\n\002\020\b\n\000\n\002\020\013\n\002\b\004\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\005\n\002\020\016\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\002\b\026\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\024\032\0020\025H\026J\020\020\026\032\0020\0252\006\020\027\032\0020\030H\007J\b\020\031\032\0020\020H\002J\b\020\032\032\0020\025H\026J\b\020\033\032\0020\025H\026J\020\020\034\032\0020\0252\006\020\035\032\0020\036H\002J\b\020\037\032\0020\025H\027J\032\020 \032\0020\0022\006\020!\032\0020\"2\b\020#\032\004\030\0010$H\024J\016\020%\032\0020\0252\006\020&\032\0020'J\016\020(\032\0020\0252\006\020&\032\0020'R*\020\005\032\022\022\004\022\0020\0070\006j\b\022\004\022\0020\007`\bX\016¢\006\016\n\000\032\004\b\t\020\n\"\004\b\013\020\fR\016\020\r\032\0020\016X\016¢\006\002\n\000R\032\020\017\032\0020\020X\016¢\006\016\n\000\032\004\b\017\020\021\"\004\b\022\020\023¨\006)"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/fragment/FrontDerailleur2501Fragment;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/Frag2501FrontBinding;", "<init>", "()V", "tempRevokeList", "Ljava/util/ArrayList;", "Lcom/ltwoo/estep/module/device/detail_2501/fragment/TempRevokeBean;", "Lkotlin/collections/ArrayList;", "getTempRevokeList", "()Ljava/util/ArrayList;", "setTempRevokeList", "(Ljava/util/ArrayList;)V", "revokeTimes", "", "isLimits", "", "()Z", "setLimits", "(Z)V", "initView", "", "onEvent", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "isLimitsSetting", "onDestroy", "lazyLoad", "addRevokeData", "str", "", "initListener", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "fineTuning", "type", "Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;", "showIndicatorArrow", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public class FrontDerailleur2501Fragment extends BaseBindingFragment<Frag2501FrontBinding> {
  private boolean isLimits;
  
  private int revokeTimes;
  
  private ArrayList<TempRevokeBean> tempRevokeList = new ArrayList<>();
  
  private final void addRevokeData(String paramString) {
    String str2 = paramString.substring(18, 20);
    Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
    String str3 = paramString.substring(20, 24);
    Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
    String str1 = paramString.substring(24, 26);
    Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
    paramString = paramString.substring(26, 28);
    Intrinsics.checkNotNullExpressionValue(paramString, "substring(...)");
    Iterator<TempRevokeBean> iterator = this.tempRevokeList.iterator();
    boolean bool = false;
    while (iterator.hasNext()) {
      if (Intrinsics.areEqual(((TempRevokeBean)iterator.next()).currentGear, str2))
        bool = true; 
    } 
    if (!bool)
      this.tempRevokeList.add(new TempRevokeBean(str2, str3, str1, paramString)); 
  }
  
  private static final void initListener$lambda$10(FrontDerailleur2501Fragment paramFrontDerailleur2501Fragment, View paramView) {
    CustomDialog.build().setMaskColor(paramFrontDerailleur2501Fragment.requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new FrontDerailleur2501Fragment$initListener$9$1(R.layout.dialog_tip)).show();
  }
  
  private static final void initListener$lambda$2(FrontDerailleur2501Fragment paramFrontDerailleur2501Fragment, View paramView) {
    paramFrontDerailleur2501Fragment.startActivity(new Intent(paramFrontDerailleur2501Fragment.requireContext(), LimitSettingActivity.class));
  }
  
  private static final void initListener$lambda$3(FrontDerailleur2501Fragment paramFrontDerailleur2501Fragment, View paramView) {
    CustomDialog.build().setMaskColor(paramFrontDerailleur2501Fragment.requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new FrontDerailleur2501Fragment$initListener$2$1(R.layout.dialog_tip)).show();
  }
  
  private static final void initListener$lambda$4(View paramView) {
    VibrateUtils.vibrate(15L);
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_000101();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
  }
  
  private static final void initListener$lambda$5(View paramView) {
    VibrateUtils.vibrate(15L);
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_010101();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
  }
  
  private static final void initListener$lambda$6(FrontDerailleur2501Fragment paramFrontDerailleur2501Fragment) {
    String str;
    if (paramFrontDerailleur2501Fragment.isLimitsSetting()) {
      Fragment fragment = (Fragment)paramFrontDerailleur2501Fragment;
      str = paramFrontDerailleur2501Fragment.getString(R.string.limit_adjustment_and_cannot_fine_tuning);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(fragment, str);
      return;
    } 
    VibrateUtils.vibrate(15L);
    str.showIndicatorArrow(FineTuningControlType.REDUCE);
    str.fineTuning(FineTuningControlType.REDUCE);
  }
  
  private static final void initListener$lambda$7(FrontDerailleur2501Fragment paramFrontDerailleur2501Fragment, View paramView) {
    String str;
    if (paramFrontDerailleur2501Fragment.isLimitsSetting()) {
      Fragment fragment = (Fragment)paramFrontDerailleur2501Fragment;
      str = paramFrontDerailleur2501Fragment.getString(R.string.limit_adjustment_and_cannot_fine_tuning);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(fragment, str);
      return;
    } 
    VibrateUtils.vibrate(15L);
    str.showIndicatorArrow(FineTuningControlType.REDUCE);
    str.fineTuning(FineTuningControlType.REDUCE);
  }
  
  private static final void initListener$lambda$8(FrontDerailleur2501Fragment paramFrontDerailleur2501Fragment) {
    String str;
    if (paramFrontDerailleur2501Fragment.isLimitsSetting()) {
      Fragment fragment = (Fragment)paramFrontDerailleur2501Fragment;
      str = paramFrontDerailleur2501Fragment.getString(R.string.limit_adjustment_and_cannot_fine_tuning);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(fragment, str);
      return;
    } 
    VibrateUtils.vibrate(15L);
    str.showIndicatorArrow(FineTuningControlType.ADD);
    str.fineTuning(FineTuningControlType.ADD);
  }
  
  private static final void initListener$lambda$9(FrontDerailleur2501Fragment paramFrontDerailleur2501Fragment, View paramView) {
    String str;
    if (paramFrontDerailleur2501Fragment.isLimitsSetting()) {
      Fragment fragment = (Fragment)paramFrontDerailleur2501Fragment;
      str = paramFrontDerailleur2501Fragment.getString(R.string.limit_adjustment_and_cannot_fine_tuning);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(fragment, str);
      return;
    } 
    VibrateUtils.vibrate(15L);
    str.showIndicatorArrow(FineTuningControlType.ADD);
    str.fineTuning(FineTuningControlType.ADD);
  }
  
  private final boolean isLimitsSetting() {
    // Byte code:
    //   0: invokestatic getBackGearDisplay : ()Ljava/lang/String;
    //   3: invokestatic parseInt : (Ljava/lang/String;)I
    //   6: istore_1
    //   7: getstatic com/ltwoo/estep/module/device/detail_2501/DeviceConfig2501.INSTANCE : Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    //   10: invokevirtual getSpeed : ()I
    //   13: istore_2
    //   14: iconst_1
    //   15: istore #4
    //   17: iload_1
    //   18: iload_2
    //   19: if_icmpne -> 35
    //   22: iload #4
    //   24: istore_3
    //   25: invokestatic getFrontGearDisplay : ()Ljava/lang/String;
    //   28: invokestatic parseInt : (Ljava/lang/String;)I
    //   31: iconst_2
    //   32: if_icmpeq -> 86
    //   35: invokestatic getBackGearDisplay : ()Ljava/lang/String;
    //   38: invokestatic parseInt : (Ljava/lang/String;)I
    //   41: iconst_1
    //   42: if_icmpne -> 58
    //   45: iload #4
    //   47: istore_3
    //   48: invokestatic getFrontGearDisplay : ()Ljava/lang/String;
    //   51: invokestatic parseInt : (Ljava/lang/String;)I
    //   54: iconst_1
    //   55: if_icmpeq -> 86
    //   58: invokestatic getBackGearDisplay : ()Ljava/lang/String;
    //   61: invokestatic parseInt : (Ljava/lang/String;)I
    //   64: iconst_1
    //   65: if_icmpne -> 84
    //   68: invokestatic getFrontGearDisplay : ()Ljava/lang/String;
    //   71: invokestatic parseInt : (Ljava/lang/String;)I
    //   74: iconst_2
    //   75: if_icmpne -> 84
    //   78: iload #4
    //   80: istore_3
    //   81: goto -> 86
    //   84: iconst_0
    //   85: istore_3
    //   86: aload_0
    //   87: iload_3
    //   88: putfield isLimits : Z
    //   91: iload_3
    //   92: ireturn
  }
  
  private static final void lazyLoad$lambda$0() {
    WaitDialog.dismiss();
  }
  
  private static final void showIndicatorArrow$lambda$11(FrontDerailleur2501Fragment paramFrontDerailleur2501Fragment) {
    ViewBinding viewBinding = paramFrontDerailleur2501Fragment.getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501FrontBinding)viewBinding).frontIndicatorArrow.setVisibility(4);
  }
  
  public final void fineTuning(FineTuningControlType paramFineTuningControlType) {
    Intrinsics.checkNotNullParameter(paramFineTuningControlType, "type");
    int i = WhenMappings.$EnumSwitchMapping$0[paramFineTuningControlType.ordinal()];
    if (i != 1) {
      if (i == 2) {
        BleTool bleTool = BleTool.INSTANCE;
        String str1 = InstructChar.getSEND_HEAD_2501();
        String str2 = Command_2501.INSTANCE.getC_050101();
        BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
      } else {
        throw new NoWhenBranchMatchedException();
      } 
    } else {
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_040101();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    } 
  }
  
  public final ArrayList<TempRevokeBean> getTempRevokeList() {
    return this.tempRevokeList;
  }
  
  public void initListener() {
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501FrontBinding)viewBinding).limitSetting.setOnClickListener(new FrontDerailleur2501Fragment$$ExternalSyntheticLambda2(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501FrontBinding)viewBinding).ivCalibration.setOnClickListener(new FrontDerailleur2501Fragment$$ExternalSyntheticLambda3(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((Frag2501FrontBinding)viewBinding).gearUp, 300L, new FrontDerailleur2501Fragment$$ExternalSyntheticLambda4());
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((Frag2501FrontBinding)viewBinding).gearDown, 300L, new FrontDerailleur2501Fragment$$ExternalSyntheticLambda5());
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501FrontBinding)viewBinding).ivReduce.setLongClickRepeatListener(new FrontDerailleur2501Fragment$$ExternalSyntheticLambda6(this), 200L);
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501FrontBinding)viewBinding).ivReduce.setOnClickListener(new FrontDerailleur2501Fragment$$ExternalSyntheticLambda7(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501FrontBinding)viewBinding).ivAdd.setLongClickRepeatListener(new FrontDerailleur2501Fragment$$ExternalSyntheticLambda8(this), 200L);
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501FrontBinding)viewBinding).ivAdd.setOnClickListener(new FrontDerailleur2501Fragment$$ExternalSyntheticLambda9(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((Frag2501FrontBinding)viewBinding).ivRevoke, 500L, new FrontDerailleur2501Fragment$$ExternalSyntheticLambda10(this));
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
    ((Frag2501FrontBinding)getBinding()).tvFrontFineTuningValue.setText(String.valueOf(((Frag2501FrontBinding)getBinding()).sbFineTuning.getProgress()));
    ((Frag2501FrontBinding)getBinding()).sbFineTuning.setEnabled(false);
  }
  
  public final boolean isLimits() {
    return this.isLimits;
  }
  
  public void lazyLoad() {
    WaitDialog.show(getString(R.string.loading));
    (new Handler(Looper.getMainLooper())).postDelayed(new FrontDerailleur2501Fragment$$ExternalSyntheticLambda1(), 1000L);
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_1100();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
  }
  
  protected Frag2501FrontBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    Frag2501FrontBinding frag2501FrontBinding = Frag2501FrontBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(frag2501FrontBinding, "inflate(...)");
    return frag2501FrontBinding;
  }
  
  public void onDestroy() {
    EventBus.getDefault().unregister(this);
    super.onDestroy();
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onEvent(BleAnswerEvent paramBleAnswerEvent) {
    Intrinsics.checkNotNullParameter(paramBleAnswerEvent, "event");
    if (Intrinsics.areEqual(paramBleAnswerEvent.title, "notify")) {
      BleTool bleTool;
      Log.e(getClass().getName(), paramBleAnswerEvent.content);
      String str1 = paramBleAnswerEvent.content;
      String str3 = InstructChar.getANSWER_HEAD_2501();
      Intrinsics.checkNotNull(str1);
      String str2 = str1;
      if (StringsKt.contains$default(str2, str3 + "11", false, 2, null)) {
        DeviceConfig2501 deviceConfig2501 = DeviceConfig2501.INSTANCE;
        BleTool bleTool2 = BleTool.INSTANCE;
        String str6 = str1.substring(18, 20);
        Intrinsics.checkNotNullExpressionValue(str6, "substring(...)");
        deviceConfig2501.setCurrentFrontGear(Integer.parseInt(bleTool2.getRealData(str6)));
        String str4 = DeviceConfig2501.getFrontGearDisplay();
        ViewBinding viewBinding2 = getBinding();
        Intrinsics.checkNotNull(viewBinding2);
        ((Frag2501FrontBinding)viewBinding2).tvFrontGear.setText(str4);
        viewBinding2 = getBinding();
        Intrinsics.checkNotNull(viewBinding2);
        ((Frag2501FrontBinding)viewBinding2).gvFront.setSelectGear(Integer.parseInt(str4));
        BleTool bleTool1 = BleTool.INSTANCE;
        String str5 = str1.substring(20, 24);
        Intrinsics.checkNotNullExpressionValue(str5, "substring(...)");
        str5 = bleTool1.getRealData(str5);
        ViewBinding viewBinding1 = getBinding();
        Intrinsics.checkNotNull(viewBinding1);
        ((Frag2501FrontBinding)viewBinding1).tvFrontFineTuningValue.setText(str5);
        bleTool = BleTool.INSTANCE;
        str6 = InstructChar.getSEND_HEAD_2501();
        str2 = Command_2501.INSTANCE.getC_18020100();
        BleTool.sendInstruct$default(bleTool, str6 + str2, null, null, 6, null);
        addRevokeData(str1);
      } else {
        ViewBinding viewBinding;
        String str4;
        String str5;
        if (StringsKt.contains$default(str2, bleTool + "1808", false, 2, null)) {
          str2 = str1.substring(18, 20);
          Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
          if (Intrinsics.areEqual(str2, "01")) {
            BleTool bleTool1 = BleTool.INSTANCE;
            String str6 = str1.substring(30, 34);
            Intrinsics.checkNotNullExpressionValue(str6, "substring(...)");
            str4 = bleTool1.getRealData(str6);
            BleTool bleTool2 = BleTool.INSTANCE;
            String str8 = str1.substring(26, 30);
            Intrinsics.checkNotNullExpressionValue(str8, "substring(...)");
            str5 = bleTool2.getRealData(str8);
            BleTool bleTool3 = BleTool.INSTANCE;
            str1 = str1.substring(22, 26);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            String str7 = bleTool3.getRealData(str1);
            Log.e("TargetGearAngle", str5);
            int i = Integer.parseInt(str4);
            Log.e("FDFineTuneRange", "Fine-tune max: " + i + "   Fine-tune min: " + str7);
            viewBinding = getBinding();
            Intrinsics.checkNotNull(viewBinding);
            ((Frag2501FrontBinding)viewBinding).sbFineTuning.setMin(Integer.parseInt(str7));
            viewBinding = getBinding();
            Intrinsics.checkNotNull(viewBinding);
            ((Frag2501FrontBinding)viewBinding).sbFineTuning.setMax(Integer.parseInt(str4));
            viewBinding = getBinding();
            Intrinsics.checkNotNull(viewBinding);
            ((Frag2501FrontBinding)viewBinding).sbFineTuning.setProgress(Integer.parseInt(str5));
          } 
        } else {
          String str;
          BleTool bleTool1;
          if (StringsKt.contains$default(str4, str5 + "1A", false, 2, null)) {
            str4 = viewBinding.substring(18, 20);
            Intrinsics.checkNotNullExpressionValue(str4, "substring(...)");
            if (Intrinsics.areEqual(str4, "00")) {
              this.revokeTimes++;
              str = viewBinding.substring(20, 22);
              Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
              if (Intrinsics.areEqual(str, "01") && this.revokeTimes == this.tempRevokeList.size()) {
                this.revokeTimes = 0;
                bleTool1 = BleTool.INSTANCE;
                str = InstructChar.getSEND_HEAD_2501();
                str4 = Command_2501.INSTANCE.getC_1100();
                BleTool.sendInstruct$default(bleTool1, str + str4, null, null, 6, null);
              } 
            } 
          } else if (StringsKt.contains$default(str4, bleTool1 + "1D", false, 2, null) && AppConfig.getEnvironment() == AppConfig.EnvironmentEnum.DEBUG) {
            ((Frag2501FrontBinding)getBinding()).tvLianxianzhi.setVisibility(0);
            TextView textView = ((Frag2501FrontBinding)getBinding()).tvLianxianzhi;
            bleTool1 = BleTool.INSTANCE;
            str = str.substring(34, 38);
            Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
            str = bleTool1.getRealData(str);
            textView.setText("Chainline: " + str);
          } 
        } 
      } 
    } 
  }
  
  public final void setLimits(boolean paramBoolean) {
    this.isLimits = paramBoolean;
  }
  
  public final void setTempRevokeList(ArrayList<TempRevokeBean> paramArrayList) {
    Intrinsics.checkNotNullParameter(paramArrayList, "<set-?>");
    this.tempRevokeList = paramArrayList;
  }
  
  public final void showIndicatorArrow(FineTuningControlType paramFineTuningControlType) {
    Intrinsics.checkNotNullParameter(paramFineTuningControlType, "type");
    ViewBinding viewBinding2 = getBinding();
    Intrinsics.checkNotNull(viewBinding2);
    if (((Frag2501FrontBinding)viewBinding2).frontIndicatorArrow.getVisibility() == 0)
      return; 
    int i = WhenMappings.$EnumSwitchMapping$0[paramFineTuningControlType.ordinal()];
    if (i != 1) {
      if (i == 2) {
        ViewBinding viewBinding = getBinding();
        Intrinsics.checkNotNull(viewBinding);
        ((Frag2501FrontBinding)viewBinding).frontIndicatorArrow.setImageResource(R.drawable.left_indicator_arrow);
      } else {
        throw new NoWhenBranchMatchedException();
      } 
    } else {
      ViewBinding viewBinding = getBinding();
      Intrinsics.checkNotNull(viewBinding);
      ((Frag2501FrontBinding)viewBinding).frontIndicatorArrow.setImageResource(R.drawable.right_indicator_arrow);
    } 
    ViewBinding viewBinding1 = getBinding();
    Intrinsics.checkNotNull(viewBinding1);
    ((Frag2501FrontBinding)viewBinding1).frontIndicatorArrow.setVisibility(0);
    ThreadUtils.runOnUiThreadDelayed(new FrontDerailleur2501Fragment$$ExternalSyntheticLambda0(this), 500L);
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/fragment/FrontDerailleur2501Fragment$initListener$2$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FrontDerailleur2501Fragment$initListener$2$1 extends OnBindView<CustomDialog> {
    final FrontDerailleur2501Fragment this$0;
    
    FrontDerailleur2501Fragment$initListener$2$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_060101();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      FrontDerailleur2501Fragment frontDerailleur2501Fragment = FrontDerailleur2501Fragment.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(frontDerailleur2501Fragment.getString(R.string.calibration_hint_txt));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new FrontDerailleur2501Fragment$initListener$2$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new FrontDerailleur2501Fragment$initListener$2$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/fragment/FrontDerailleur2501Fragment$initListener$9$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FrontDerailleur2501Fragment$initListener$9$1 extends OnBindView<CustomDialog> {
    final FrontDerailleur2501Fragment this$0;
    
    FrontDerailleur2501Fragment$initListener$9$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$4$lambda$2(CustomDialog param1CustomDialog, FrontDerailleur2501Fragment param1FrontDerailleur2501Fragment, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      String str2 = ((TempRevokeBean)param1FrontDerailleur2501Fragment.getTempRevokeList().get(0)).allFineTuningValue;
      String str1 = ((TempRevokeBean)param1FrontDerailleur2501Fragment.getTempRevokeList().get(0)).isPositive;
      for (TempRevokeBean tempRevokeBean : param1FrontDerailleur2501Fragment.getTempRevokeList()) {
        Log.e("tempRevokeList", tempRevokeBean.toString());
        ThreadUtils.runOnUiThreadDelayed(new FrontDerailleur2501Fragment$initListener$9$1$$ExternalSyntheticLambda2(tempRevokeBean, str1, str2), 100L);
      } 
    }
    
    private static final void onBind$lambda$4$lambda$2$lambda$1$lambda$0(TempRevokeBean param1TempRevokeBean, String param1String1, String param1String2) {
      BleTool bleTool = BleTool.INSTANCE;
      String str4 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_1A0600();
      String str3 = param1TempRevokeBean.currentGear;
      String str1 = param1TempRevokeBean.singleFineTuningValue;
      BleTool.sendInstruct$default(bleTool, str4 + str2 + str3 + str1 + param1String1 + param1String2, null, null, 6, null);
    }
    
    private static final void onBind$lambda$4$lambda$3(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      FrontDerailleur2501Fragment frontDerailleur2501Fragment = FrontDerailleur2501Fragment.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(frontDerailleur2501Fragment.getString(R.string.restore_to_the_last_saved_fine_tuning_setting));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new FrontDerailleur2501Fragment$initListener$9$1$$ExternalSyntheticLambda0(param1CustomDialog, frontDerailleur2501Fragment));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new FrontDerailleur2501Fragment$initListener$9$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2501\fragment\FrontDerailleur2501Fragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */