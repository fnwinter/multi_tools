package com.ltwoo.estep.module.device.detail_2501.fragment;

import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import com.angcyo.tablayout.DslTabLayout;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.blankj.utilcode.util.VibrateUtils;
import com.bumptech.glide.Glide;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.ble.BleAnswerEvent;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.Command_2501;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.Frag2501RearBinding;
import com.ltwoo.estep.module.device.detail_2501.DeviceConfig2501;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Unit;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\000\\\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\013\n\000\n\002\020\b\n\002\b\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020\002\n\002\b\002\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\004\n\002\030\002\n\000\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\002\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\017\032\0020\020H\026J\020\020\021\032\0020\0202\006\020\022\032\0020\023H\002J\020\020\024\032\0020\0202\006\020\025\032\0020\026H\007J\b\020\027\032\0020\020H\026J\b\020\030\032\0020\020H\026J\032\020\031\032\0020\0022\006\020\032\032\0020\0332\b\020\034\032\004\030\0010\035H\024J\b\020\036\032\0020\020H\027J\020\020\037\032\0020\0202\006\020 \032\0020!H\002J\020\020\"\032\0020\0202\006\020 \032\0020!H\002R\016\020\005\032\0020\006X\016¢\006\002\n\000R\016\020\007\032\0020\bX\016¢\006\002\n\000R\016\020\t\032\0020\bX\016¢\006\002\n\000R\036\020\n\032\022\022\004\022\0020\f0\013j\b\022\004\022\0020\f`\rX\016¢\006\002\n\000R\016\020\016\032\0020\bX\016¢\006\002\n\000¨\006#"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/Frag2501RearBinding;", "<init>", "()V", "isSingleFineTuning", "", "currentGear", "", "seekBarProgress", "tempRevokeList", "Ljava/util/ArrayList;", "Lcom/ltwoo/estep/module/device/detail_2501/fragment/TempRevokeBean;", "Lkotlin/collections/ArrayList;", "revokeTimes", "initView", "", "addRevokeData", "str", "", "onEvent", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "onDestroy", "lazyLoad", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "initListener", "fineTuning", "type", "Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;", "showIndicatorArrow", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class RearDerailleur2501Fragment extends BaseBindingFragment<Frag2501RearBinding> {
  private int currentGear = 1;
  
  private boolean isSingleFineTuning = true;
  
  private int revokeTimes;
  
  private int seekBarProgress;
  
  private ArrayList<TempRevokeBean> tempRevokeList = new ArrayList<>();
  
  private final void addRevokeData(String paramString) {
    String str3 = paramString.substring(18, 20);
    Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
    String str2 = paramString.substring(24, 28);
    Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
    String str1 = paramString.substring(28, 30);
    Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
    paramString = paramString.substring(30, 32);
    Intrinsics.checkNotNullExpressionValue(paramString, "substring(...)");
    Iterator<TempRevokeBean> iterator = this.tempRevokeList.iterator();
    boolean bool = false;
    while (iterator.hasNext()) {
      if (Intrinsics.areEqual(((TempRevokeBean)iterator.next()).currentGear, str3))
        bool = true; 
    } 
    if (!bool)
      this.tempRevokeList.add(new TempRevokeBean(str3, str2, str1, paramString)); 
  }
  
  private final void fineTuning(FineTuningControlType paramFineTuningControlType) {
    BleTool bleTool;
    if (this.isSingleFineTuning) {
      int i = WhenMappings.$EnumSwitchMapping$0[paramFineTuningControlType.ordinal()];
      if (i != 1) {
        if (i == 2) {
          BleTool bleTool1 = BleTool.INSTANCE;
          String str1 = InstructChar.getSEND_HEAD_2501();
          String str2 = Command_2501.INSTANCE.getC_050100();
          BleTool.sendInstruct$default(bleTool1, str1 + str2, null, null, 6, null);
        } else {
          throw new NoWhenBranchMatchedException();
        } 
      } else {
        bleTool = BleTool.INSTANCE;
        String str2 = InstructChar.getSEND_HEAD_2501();
        String str1 = Command_2501.INSTANCE.getC_040100();
        BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
      } 
    } else {
      int i = WhenMappings.$EnumSwitchMapping$0[bleTool.ordinal()];
      if (i != 1) {
        if (i == 2) {
          BleTool bleTool1 = BleTool.INSTANCE;
          String str2 = InstructChar.getSEND_HEAD_2501();
          String str1 = Command_2501.INSTANCE.getC_030100();
          BleTool.sendInstruct$default(bleTool1, str2 + str1, null, null, 6, null);
        } else {
          throw new NoWhenBranchMatchedException();
        } 
      } else {
        BleTool bleTool1 = BleTool.INSTANCE;
        String str1 = InstructChar.getSEND_HEAD_2501();
        String str2 = Command_2501.INSTANCE.getC_020100();
        BleTool.sendInstruct$default(bleTool1, str1 + str2, null, null, 6, null);
      } 
    } 
  }
  
  private static final void initListener$lambda$1(RearDerailleur2501Fragment paramRearDerailleur2501Fragment, View paramView) {
    CustomDialog.build().setMaskColor(paramRearDerailleur2501Fragment.requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new RearDerailleur2501Fragment$initListener$1$1(R.layout.dialog_tip)).show();
  }
  
  private static final void initListener$lambda$10(RearDerailleur2501Fragment paramRearDerailleur2501Fragment, View paramView) {
    CustomDialog.build().setMaskColor(paramRearDerailleur2501Fragment.requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new RearDerailleur2501Fragment$initListener$9$1(R.layout.dialog_tip)).show();
  }
  
  private static final void initListener$lambda$2(RearDerailleur2501Fragment paramRearDerailleur2501Fragment, View paramView) {
    if (paramRearDerailleur2501Fragment.currentGear > 1) {
      VibrateUtils.vibrate(15L);
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_000100();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    } 
  }
  
  private static final void initListener$lambda$3(RearDerailleur2501Fragment paramRearDerailleur2501Fragment, View paramView) {
    if (paramRearDerailleur2501Fragment.currentGear < DeviceConfig2501.INSTANCE.getSpeed()) {
      VibrateUtils.vibrate(15L);
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_010100();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    } 
  }
  
  private static final void initListener$lambda$4(RearDerailleur2501Fragment paramRearDerailleur2501Fragment) {
    VibrateUtils.vibrate(15L);
    paramRearDerailleur2501Fragment.showIndicatorArrow(FineTuningControlType.REDUCE);
    paramRearDerailleur2501Fragment.fineTuning(FineTuningControlType.REDUCE);
  }
  
  private static final void initListener$lambda$5(RearDerailleur2501Fragment paramRearDerailleur2501Fragment, View paramView) {
    VibrateUtils.vibrate(15L);
    paramRearDerailleur2501Fragment.showIndicatorArrow(FineTuningControlType.REDUCE);
    paramRearDerailleur2501Fragment.fineTuning(FineTuningControlType.REDUCE);
  }
  
  private static final void initListener$lambda$6(RearDerailleur2501Fragment paramRearDerailleur2501Fragment) {
    VibrateUtils.vibrate(15L);
    paramRearDerailleur2501Fragment.showIndicatorArrow(FineTuningControlType.ADD);
    paramRearDerailleur2501Fragment.fineTuning(FineTuningControlType.ADD);
  }
  
  private static final void initListener$lambda$7(RearDerailleur2501Fragment paramRearDerailleur2501Fragment, View paramView) {
    VibrateUtils.vibrate(15L);
    paramRearDerailleur2501Fragment.showIndicatorArrow(FineTuningControlType.ADD);
    paramRearDerailleur2501Fragment.fineTuning(FineTuningControlType.ADD);
  }
  
  private static final Unit initListener$lambda$9(RearDerailleur2501Fragment paramRearDerailleur2501Fragment, int paramInt1, int paramInt2, boolean paramBoolean1, boolean paramBoolean2) {
    boolean bool;
    if (paramInt2 == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    paramRearDerailleur2501Fragment.isSingleFineTuning = bool;
    if (paramInt1 != -1 && !paramBoolean1) {
      if (paramBoolean2) {
        BleTool bleTool = BleTool.INSTANCE;
        String str2 = InstructChar.getSEND_HEAD_2501();
        String str1 = Command_2501.INSTANCE.getC_0900();
        BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
      } 
      if (!paramRearDerailleur2501Fragment.isSingleFineTuning) {
        CustomDialog.build().setMaskColor(paramRearDerailleur2501Fragment.requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new RearDerailleur2501Fragment$initListener$8$1(R.layout.dialog_tip_img)).show();
      } else {
        ViewBinding viewBinding2 = paramRearDerailleur2501Fragment.getBinding();
        Intrinsics.checkNotNull(viewBinding2);
        ((Frag2501RearBinding)viewBinding2).linearLayout3.setVisibility(0);
        viewBinding2 = paramRearDerailleur2501Fragment.getBinding();
        Intrinsics.checkNotNull(viewBinding2);
        ((Frag2501RearBinding)viewBinding2).gearUp.setImageResource(R.drawable.up_gear);
        viewBinding2 = paramRearDerailleur2501Fragment.getBinding();
        Intrinsics.checkNotNull(viewBinding2);
        ((Frag2501RearBinding)viewBinding2).gearUp.setEnabled(true);
        viewBinding2 = paramRearDerailleur2501Fragment.getBinding();
        Intrinsics.checkNotNull(viewBinding2);
        ((Frag2501RearBinding)viewBinding2).gearDown.setImageResource(R.drawable.down_gear);
        viewBinding2 = paramRearDerailleur2501Fragment.getBinding();
        Intrinsics.checkNotNull(viewBinding2);
        ((Frag2501RearBinding)viewBinding2).gearDown.setEnabled(true);
        ViewBinding viewBinding1 = paramRearDerailleur2501Fragment.getBinding();
        Intrinsics.checkNotNull(viewBinding1);
        ((Frag2501RearBinding)viewBinding1).gvBack.setSelectImg(R.drawable.gear_view_select_bg);
        BleTool bleTool = BleTool.INSTANCE;
        String str2 = InstructChar.getSEND_HEAD_2501();
        String str1 = Command_2501.INSTANCE.getC_210100();
        BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
        ThreadUtils.runOnUiThreadDelayed(new RearDerailleur2501Fragment$$ExternalSyntheticLambda0(), 100L);
      } 
    } 
    return Unit.INSTANCE;
  }
  
  private static final void initListener$lambda$9$lambda$8() {
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2501.INSTANCE.getC_18020000();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
  }
  
  private final void showIndicatorArrow(FineTuningControlType paramFineTuningControlType) {
    ViewBinding viewBinding2 = getBinding();
    Intrinsics.checkNotNull(viewBinding2);
    if (((Frag2501RearBinding)viewBinding2).backIndicatorArrow.getVisibility() == 0)
      return; 
    int i = WhenMappings.$EnumSwitchMapping$0[paramFineTuningControlType.ordinal()];
    if (i != 1) {
      if (i == 2) {
        ViewBinding viewBinding = getBinding();
        Intrinsics.checkNotNull(viewBinding);
        ((Frag2501RearBinding)viewBinding).backIndicatorArrow.setImageResource(R.drawable.right_indicator_arrow);
      } else {
        throw new NoWhenBranchMatchedException();
      } 
    } else {
      ViewBinding viewBinding = getBinding();
      Intrinsics.checkNotNull(viewBinding);
      ((Frag2501RearBinding)viewBinding).backIndicatorArrow.setImageResource(R.drawable.left_indicator_arrow);
    } 
    ViewBinding viewBinding1 = getBinding();
    Intrinsics.checkNotNull(viewBinding1);
    ((Frag2501RearBinding)viewBinding1).backIndicatorArrow.setVisibility(0);
    ThreadUtils.runOnUiThreadDelayed(new RearDerailleur2501Fragment$$ExternalSyntheticLambda1(this), 500L);
  }
  
  private static final void showIndicatorArrow$lambda$11(RearDerailleur2501Fragment paramRearDerailleur2501Fragment) {
    ViewBinding viewBinding = paramRearDerailleur2501Fragment.getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501RearBinding)viewBinding).backIndicatorArrow.setVisibility(4);
  }
  
  public void initListener() {
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501RearBinding)viewBinding).ivCalibration.setOnClickListener(new RearDerailleur2501Fragment$$ExternalSyntheticLambda2(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((Frag2501RearBinding)viewBinding).gearUp, 300L, new RearDerailleur2501Fragment$$ExternalSyntheticLambda3(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((Frag2501RearBinding)viewBinding).gearDown, 300L, new RearDerailleur2501Fragment$$ExternalSyntheticLambda4(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501RearBinding)viewBinding).ivReduce.setLongClickRepeatListener(new RearDerailleur2501Fragment$$ExternalSyntheticLambda5(this), 200L);
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501RearBinding)viewBinding).ivReduce.setOnClickListener(new RearDerailleur2501Fragment$$ExternalSyntheticLambda6(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501RearBinding)viewBinding).ivAdd.setLongClickRepeatListener(new RearDerailleur2501Fragment$$ExternalSyntheticLambda7(this), 200L);
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501RearBinding)viewBinding).ivAdd.setOnClickListener(new RearDerailleur2501Fragment$$ExternalSyntheticLambda8(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    DslTabLayout.observeIndexChange$default(((Frag2501RearBinding)viewBinding).dslFineTuning, null, new RearDerailleur2501Fragment$$ExternalSyntheticLambda9(this), 1, null);
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((Frag2501RearBinding)viewBinding).ivRevoke, 500L, new RearDerailleur2501Fragment$$ExternalSyntheticLambda10(this));
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    TextView textView = ((Frag2501RearBinding)viewBinding).tvBackFineTuningValue;
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    textView.setText(String.valueOf(((Frag2501RearBinding)viewBinding).sbFineTuning.getProgress()));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501RearBinding)viewBinding).sbFineTuning.setEnabled(false);
  }
  
  public void lazyLoad() {
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2501.INSTANCE.getC_0900();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
  }
  
  protected Frag2501RearBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    Frag2501RearBinding frag2501RearBinding = Frag2501RearBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(frag2501RearBinding, "inflate(...)");
    return frag2501RearBinding;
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
      String str2 = paramBleAnswerEvent.content;
      String str3 = InstructChar.getANSWER_HEAD_2501();
      Intrinsics.checkNotNull(str2);
      String str1 = str2;
      if (StringsKt.contains$default(str1, str3 + "09", false, 2, null)) {
        DeviceConfig2501 deviceConfig2501 = DeviceConfig2501.INSTANCE;
        bleTool = BleTool.INSTANCE;
        String str = str2.substring(18, 20);
        Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
        deviceConfig2501.setCurrentBackGear(Integer.parseInt(bleTool.getRealData(str)));
        int i = Integer.parseInt(DeviceConfig2501.getBackGearDisplay());
        ViewBinding viewBinding = getBinding();
        Intrinsics.checkNotNull(viewBinding);
        ((Frag2501RearBinding)viewBinding).tvBackGear.setText(String.valueOf(i));
        this.currentGear = i;
        viewBinding = getBinding();
        Intrinsics.checkNotNull(viewBinding);
        ((Frag2501RearBinding)viewBinding).gvBack.setMaxNum(DeviceConfig2501.INSTANCE.getSpeed());
        viewBinding = getBinding();
        Intrinsics.checkNotNull(viewBinding);
        ((Frag2501RearBinding)viewBinding).gvBack.setSelectGear(i);
        if (this.isSingleFineTuning) {
          bleTool = BleTool.INSTANCE;
          String str4 = str2.substring(24, 28);
          Intrinsics.checkNotNullExpressionValue(str4, "substring(...)");
          str4 = bleTool.getRealData(str4);
          this.seekBarProgress = Integer.parseInt(str4);
          ViewBinding viewBinding1 = getBinding();
          Intrinsics.checkNotNull(viewBinding1);
          ((Frag2501RearBinding)viewBinding1).tvBackFineTuningValue.setText(str4);
        } else {
          String str4;
          String str5 = str2.substring(28, 30);
          Intrinsics.checkNotNullExpressionValue(str5, "substring(...)");
          boolean bool = Intrinsics.areEqual(str5, "00");
          bleTool = BleTool.INSTANCE;
          str5 = str2.substring(30, 32);
          Intrinsics.checkNotNullExpressionValue(str5, "substring(...)");
          String str6 = bleTool.getRealData(str5);
          i = Integer.parseInt(str6);
          if (!bool)
            i = -i; 
          this.seekBarProgress = i;
          ViewBinding viewBinding1 = getBinding();
          Intrinsics.checkNotNull(viewBinding1);
          TextView textView = ((Frag2501RearBinding)viewBinding1).tvBackFineTuningValue;
          if (bool) {
            str4 = "+";
          } else {
            str4 = "-";
          } 
          textView.setText(str4 + str6);
        } 
        bleTool = BleTool.INSTANCE;
        str = InstructChar.getSEND_HEAD_2501();
        str1 = Command_2501.INSTANCE.getC_18020000();
        BleTool.sendInstruct$default(bleTool, str + str1, null, null, 6, null);
        addRevokeData(str2);
      } else {
        ViewBinding viewBinding1;
        ViewBinding viewBinding2;
        String str;
        if (StringsKt.contains$default(str1, bleTool + "1808", false, 2, null)) {
          str1 = str2.substring(18, 20);
          Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
          if (Intrinsics.areEqual(str1, "00")) {
            bleTool = BleTool.INSTANCE;
            str1 = str2.substring(30, 34);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            str1 = bleTool.getRealData(str1);
            bleTool = BleTool.INSTANCE;
            String str4 = str2.substring(26, 30);
            Intrinsics.checkNotNullExpressionValue(str4, "substring(...)");
            str4 = bleTool.getRealData(str4);
            bleTool = BleTool.INSTANCE;
            String str5 = str2.substring(22, 26);
            Intrinsics.checkNotNullExpressionValue(str5, "substring(...)");
            str = bleTool.getRealData(str5);
            Log.e("TargetGearAngle", str4);
            if (this.isSingleFineTuning) {
              viewBinding2 = getBinding();
              Intrinsics.checkNotNull(viewBinding2);
              ((Frag2501RearBinding)viewBinding2).sbFineTuning.setMax(Integer.parseInt(str1));
              viewBinding2 = getBinding();
              Intrinsics.checkNotNull(viewBinding2);
              ((Frag2501RearBinding)viewBinding2).sbFineTuning.setMin(Integer.parseInt(str));
              viewBinding2 = getBinding();
              Intrinsics.checkNotNull(viewBinding2);
              ((Frag2501RearBinding)viewBinding2).sbFineTuning.setProgress(this.seekBarProgress);
              int i = Integer.parseInt(str1);
              Log.e("RDFineTuneRange", "Fine-tune max: " + i + "   Fine-tune min: " + str);
            } else {
              BleTool bleTool1 = BleTool.INSTANCE;
              String str6 = viewBinding2.substring(20, 22);
              Intrinsics.checkNotNullExpressionValue(str6, "substring(...)");
              str6 = bleTool1.getRealData(str6);
              if (Intrinsics.areEqual(str6, "1")) {
                ViewBinding viewBinding = getBinding();
                Intrinsics.checkNotNull(viewBinding);
                ((Frag2501RearBinding)viewBinding).sbFineTuning.setMin(-(Integer.parseInt(str4) - Integer.parseInt(str)));
              } 
              if (Intrinsics.areEqual(str6, String.valueOf(DeviceConfig2501.INSTANCE.getSpeed()))) {
                viewBinding2 = getBinding();
                Intrinsics.checkNotNull(viewBinding2);
                ((Frag2501RearBinding)viewBinding2).sbFineTuning.setMax(Integer.parseInt(str1) - Integer.parseInt(str4));
                ViewBinding viewBinding = getBinding();
                Intrinsics.checkNotNull(viewBinding);
                ((Frag2501RearBinding)viewBinding).sbFineTuning.setProgress(this.seekBarProgress);
              } 
              viewBinding1 = getBinding();
              Intrinsics.checkNotNull(viewBinding1);
              int j = ((Frag2501RearBinding)viewBinding1).sbFineTuning.getMax();
              viewBinding1 = getBinding();
              Intrinsics.checkNotNull(viewBinding1);
              int i = ((Frag2501RearBinding)viewBinding1).sbFineTuning.getMin();
              Log.e("RDFineTuneRange", "Fine-tune max: " + j + "   Fine-tune min: " + i);
            } 
          } 
        } else {
          String str4;
          String str5;
          BleTool bleTool1;
          if (StringsKt.contains$default((CharSequence)viewBinding1, str + "1A", false, 2, null)) {
            str4 = viewBinding2.substring(18, 20);
            Intrinsics.checkNotNullExpressionValue(str4, "substring(...)");
            if (Intrinsics.areEqual(str4, "01")) {
              this.revokeTimes++;
              str4 = viewBinding2.substring(20, 22);
              Intrinsics.checkNotNullExpressionValue(str4, "substring(...)");
              if (Intrinsics.areEqual(str4, "01") && this.revokeTimes == this.tempRevokeList.size()) {
                this.revokeTimes = 0;
                bleTool1 = BleTool.INSTANCE;
                str4 = InstructChar.getSEND_HEAD_2501();
                str5 = Command_2501.INSTANCE.getC_0900();
                BleTool.sendInstruct$default(bleTool1, str4 + str5, null, null, 6, null);
              } 
            } 
          } else if (StringsKt.contains$default(str4, bleTool1 + "21", false, 2, null)) {
            str4 = str5.substring(18, 20);
            Intrinsics.checkNotNullExpressionValue(str4, "substring(...)");
            if (Intrinsics.areEqual(str4, "00")) {
              ViewBinding viewBinding = getBinding();
              Intrinsics.checkNotNull(viewBinding);
              ((Frag2501RearBinding)viewBinding).dslFineTuning.setCurrentItem(0, true, true);
            } 
          } 
        } 
      } 
    } 
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$1$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class RearDerailleur2501Fragment$initListener$1$1 extends OnBindView<CustomDialog> {
    RearDerailleur2501Fragment$initListener$1$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_060100();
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
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText("");
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new RearDerailleur2501Fragment$initListener$1$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new RearDerailleur2501Fragment$initListener$1$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class RearDerailleur2501Fragment$initListener$8$1 extends OnBindView<CustomDialog> {
    final RearDerailleur2501Fragment this$0;
    
    RearDerailleur2501Fragment$initListener$8$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(RearDerailleur2501Fragment param1RearDerailleur2501Fragment, CustomDialog param1CustomDialog, View param1View) {
      ViewBinding viewBinding2 = param1RearDerailleur2501Fragment.getBinding();
      Intrinsics.checkNotNull(viewBinding2);
      ((Frag2501RearBinding)viewBinding2).linearLayout3.setVisibility(4);
      viewBinding2 = param1RearDerailleur2501Fragment.getBinding();
      Intrinsics.checkNotNull(viewBinding2);
      ((Frag2501RearBinding)viewBinding2).gearUp.setImageResource(R.drawable.up_gear_grey);
      viewBinding2 = param1RearDerailleur2501Fragment.getBinding();
      Intrinsics.checkNotNull(viewBinding2);
      ((Frag2501RearBinding)viewBinding2).gearUp.setEnabled(false);
      viewBinding2 = param1RearDerailleur2501Fragment.getBinding();
      Intrinsics.checkNotNull(viewBinding2);
      ((Frag2501RearBinding)viewBinding2).gearDown.setImageResource(R.drawable.down_gear_grey);
      viewBinding2 = param1RearDerailleur2501Fragment.getBinding();
      Intrinsics.checkNotNull(viewBinding2);
      ((Frag2501RearBinding)viewBinding2).gearDown.setEnabled(false);
      ViewBinding viewBinding1 = param1RearDerailleur2501Fragment.getBinding();
      Intrinsics.checkNotNull(viewBinding1);
      ((Frag2501RearBinding)viewBinding1).gvBack.setSelectImg(R.drawable.gear_view_select_grey_bg);
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str1 = Command_2501.INSTANCE.getC_210101();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(RearDerailleur2501Fragment param1RearDerailleur2501Fragment, CustomDialog param1CustomDialog, View param1View) {
      ViewBinding viewBinding = param1RearDerailleur2501Fragment.getBinding();
      Intrinsics.checkNotNull(viewBinding);
      ((Frag2501RearBinding)viewBinding).dslFineTuning.setCurrentItem(0, true, true);
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      RearDerailleur2501Fragment rearDerailleur2501Fragment = RearDerailleur2501Fragment.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      ImageView imageView = (ImageView)param1View.findViewById(R.id.dialog_img);
      switch (DeviceConfig2501.INSTANCE.getSpeed()) {
        case 13:
          textView.setText(rearDerailleur2501Fragment.getString(R.string.eighth_calibration_hint));
          Glide.with(rearDerailleur2501Fragment.requireContext()).load(Integer.valueOf(R.drawable.gear_calibration_7)).into(imageView);
          break;
        case 12:
          textView.setText(rearDerailleur2501Fragment.getString(R.string.seventh_calibration_hint));
          Glide.with(rearDerailleur2501Fragment.requireContext()).load(Integer.valueOf(R.drawable.gear_calibration_1)).into(imageView);
          break;
        case 11:
          textView.setText(rearDerailleur2501Fragment.getString(R.string.sixth_calibration_hint));
          Glide.with(rearDerailleur2501Fragment.requireContext()).load(Integer.valueOf(R.drawable.gear_calibration_2)).into(imageView);
          break;
        case 10:
          textView.setText(rearDerailleur2501Fragment.getString(R.string.fifth_calibration_hint));
          Glide.with(rearDerailleur2501Fragment.requireContext()).load(Integer.valueOf(R.drawable.gear_calibration_3)).into(imageView);
          break;
        case 9:
          textView.setText(rearDerailleur2501Fragment.getString(R.string.fourth_calibration_hint));
          Glide.with(rearDerailleur2501Fragment.requireContext()).load(Integer.valueOf(R.drawable.gear_calibration_4)).into(imageView);
          break;
        case 8:
          textView.setText(rearDerailleur2501Fragment.getString(R.string.third_calibration_hint));
          Glide.with(rearDerailleur2501Fragment.requireContext()).load(Integer.valueOf(R.drawable.gear_calibration_5)).into(imageView);
          break;
        case 7:
          textView.setText(rearDerailleur2501Fragment.getString(R.string.second_calibration_hint));
          Glide.with(rearDerailleur2501Fragment.requireContext()).load(Integer.valueOf(R.drawable.gear_calibration_6)).into(imageView);
          break;
      } 
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new RearDerailleur2501Fragment$initListener$8$1$$ExternalSyntheticLambda0(rearDerailleur2501Fragment, param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new RearDerailleur2501Fragment$initListener$8$1$$ExternalSyntheticLambda1(rearDerailleur2501Fragment, param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$9$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class RearDerailleur2501Fragment$initListener$9$1 extends OnBindView<CustomDialog> {
    final RearDerailleur2501Fragment this$0;
    
    RearDerailleur2501Fragment$initListener$9$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$4$lambda$2(CustomDialog param1CustomDialog, RearDerailleur2501Fragment param1RearDerailleur2501Fragment, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      String str2 = (param1RearDerailleur2501Fragment.tempRevokeList.get(0)).allFineTuningValue;
      String str1 = (param1RearDerailleur2501Fragment.tempRevokeList.get(0)).isPositive;
      for (TempRevokeBean tempRevokeBean : param1RearDerailleur2501Fragment.tempRevokeList) {
        Log.e("tempRevokeList", tempRevokeBean.toString());
        ThreadUtils.runOnUiThreadDelayed(new RearDerailleur2501Fragment$initListener$9$1$$ExternalSyntheticLambda0(tempRevokeBean, str1, str2), 100L);
      } 
    }
    
    private static final void onBind$lambda$4$lambda$2$lambda$1$lambda$0(TempRevokeBean param1TempRevokeBean, String param1String1, String param1String2) {
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD_2501();
      String str4 = Command_2501.INSTANCE.getC_1A0601();
      String str3 = param1TempRevokeBean.currentGear;
      String str1 = param1TempRevokeBean.singleFineTuningValue;
      BleTool.sendInstruct$default(bleTool, str2 + str4 + str3 + str1 + param1String1 + param1String2, null, null, 6, null);
    }
    
    private static final void onBind$lambda$4$lambda$3(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      RearDerailleur2501Fragment rearDerailleur2501Fragment = RearDerailleur2501Fragment.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(rearDerailleur2501Fragment.getString(R.string.restore_to_the_last_saved_fine_tuning_setting));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new RearDerailleur2501Fragment$initListener$9$1$$ExternalSyntheticLambda1(param1CustomDialog, rearDerailleur2501Fragment));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new RearDerailleur2501Fragment$initListener$9$1$$ExternalSyntheticLambda2(param1CustomDialog));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2501\fragment\RearDerailleur2501Fragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */