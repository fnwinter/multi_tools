package com.ltwoo.estep.module.device.detail_2402;

import android.content.Intent;
import android.util.Log;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.blankj.utilcode.util.VibrateUtils;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.R;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.Command_2501;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.Frag2501FrontBinding;
import com.ltwoo.estep.module.device.detail_2501.fragment.FineTuningControlType;
import com.ltwoo.estep.module.device.detail_2501.fragment.FrontDerailleur2501Fragment;
import com.ltwoo.estep.module.device.detail_2501.fragment.TempRevokeBean;
import com.ltwoo.estep.module.device.detail_2501.limit_setting.LimitSettingActivity;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\022\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\000\030\0002\0020\001B\007¢\006\004\b\002\020\003J\b\020\004\032\0020\005H\026¨\006\006"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2402/FD2402Fragment;", "Lcom/ltwoo/estep/module/device/detail_2501/fragment/FrontDerailleur2501Fragment;", "<init>", "()V", "initListener", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class FD2402Fragment extends FrontDerailleur2501Fragment {
  private static final void initListener$lambda$0(FD2402Fragment paramFD2402Fragment, View paramView) {
    paramFD2402Fragment.startActivity(new Intent(paramFD2402Fragment.requireContext(), LimitSettingActivity.class));
  }
  
  private static final void initListener$lambda$1(FD2402Fragment paramFD2402Fragment, View paramView) {
    CustomDialog.build().setMaskColor(paramFD2402Fragment.requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new FD2402Fragment$initListener$2$1(R.layout.dialog_tip)).show();
  }
  
  private static final void initListener$lambda$2(View paramView) {
    VibrateUtils.vibrate(15L);
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_000101();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
  }
  
  private static final void initListener$lambda$3(View paramView) {
    VibrateUtils.vibrate(15L);
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_010101();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
  }
  
  private static final void initListener$lambda$4(FD2402Fragment paramFD2402Fragment) {
    VibrateUtils.vibrate(15L);
    paramFD2402Fragment.showIndicatorArrow(FineTuningControlType.REDUCE);
    paramFD2402Fragment.fineTuning(FineTuningControlType.REDUCE);
  }
  
  private static final void initListener$lambda$5(FD2402Fragment paramFD2402Fragment, View paramView) {
    VibrateUtils.vibrate(15L);
    paramFD2402Fragment.showIndicatorArrow(FineTuningControlType.REDUCE);
    paramFD2402Fragment.fineTuning(FineTuningControlType.REDUCE);
  }
  
  private static final void initListener$lambda$6(FD2402Fragment paramFD2402Fragment) {
    VibrateUtils.vibrate(15L);
    paramFD2402Fragment.showIndicatorArrow(FineTuningControlType.ADD);
    paramFD2402Fragment.fineTuning(FineTuningControlType.ADD);
  }
  
  private static final void initListener$lambda$7(FD2402Fragment paramFD2402Fragment, View paramView) {
    VibrateUtils.vibrate(15L);
    paramFD2402Fragment.showIndicatorArrow(FineTuningControlType.ADD);
    paramFD2402Fragment.fineTuning(FineTuningControlType.ADD);
  }
  
  private static final void initListener$lambda$8(FD2402Fragment paramFD2402Fragment, View paramView) {
    CustomDialog.build().setMaskColor(paramFD2402Fragment.requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new FD2402Fragment$initListener$9$1(R.layout.dialog_tip)).show();
  }
  
  public void initListener() {
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501FrontBinding)viewBinding).limitSetting.setOnClickListener(new FD2402Fragment$$ExternalSyntheticLambda0(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501FrontBinding)viewBinding).ivCalibration.setOnClickListener(new FD2402Fragment$$ExternalSyntheticLambda1(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((Frag2501FrontBinding)viewBinding).gearUp, 300L, new FD2402Fragment$$ExternalSyntheticLambda2());
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((Frag2501FrontBinding)viewBinding).gearDown, 300L, new FD2402Fragment$$ExternalSyntheticLambda3());
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501FrontBinding)viewBinding).ivReduce.setLongClickRepeatListener(new FD2402Fragment$$ExternalSyntheticLambda4(this), 200L);
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501FrontBinding)viewBinding).ivReduce.setOnClickListener(new FD2402Fragment$$ExternalSyntheticLambda5(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501FrontBinding)viewBinding).ivAdd.setLongClickRepeatListener(new FD2402Fragment$$ExternalSyntheticLambda6(this), 200L);
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2501FrontBinding)viewBinding).ivAdd.setOnClickListener(new FD2402Fragment$$ExternalSyntheticLambda7(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((Frag2501FrontBinding)viewBinding).ivRevoke, 500L, new FD2402Fragment$$ExternalSyntheticLambda8(this));
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2402/FD2402Fragment$initListener$2$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FD2402Fragment$initListener$2$1 extends OnBindView<CustomDialog> {
    final FD2402Fragment this$0;
    
    FD2402Fragment$initListener$2$1(int param1Int) {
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
      FD2402Fragment fD2402Fragment = FD2402Fragment.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(fD2402Fragment.getString(R.string.calibration_hint_txt));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new FD2402Fragment$initListener$2$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new FD2402Fragment$initListener$2$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2402/FD2402Fragment$initListener$9$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FD2402Fragment$initListener$9$1 extends OnBindView<CustomDialog> {
    final FD2402Fragment this$0;
    
    FD2402Fragment$initListener$9$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$4$lambda$2(CustomDialog param1CustomDialog, FD2402Fragment param1FD2402Fragment, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      String str2 = ((TempRevokeBean)param1FD2402Fragment.getTempRevokeList().get(0)).allFineTuningValue;
      String str1 = ((TempRevokeBean)param1FD2402Fragment.getTempRevokeList().get(0)).isPositive;
      for (TempRevokeBean tempRevokeBean : param1FD2402Fragment.getTempRevokeList()) {
        Log.e("tempRevokeList", tempRevokeBean.toString());
        ThreadUtils.runOnUiThreadDelayed(new FD2402Fragment$initListener$9$1$$ExternalSyntheticLambda2(tempRevokeBean, str1, str2), 100L);
      } 
    }
    
    private static final void onBind$lambda$4$lambda$2$lambda$1$lambda$0(TempRevokeBean param1TempRevokeBean, String param1String1, String param1String2) {
      BleTool bleTool = BleTool.INSTANCE;
      String str3 = InstructChar.getSEND_HEAD_2501();
      String str2 = Command_2501.INSTANCE.getC_1A0600();
      String str4 = param1TempRevokeBean.currentGear;
      String str1 = param1TempRevokeBean.singleFineTuningValue;
      BleTool.sendInstruct$default(bleTool, str3 + str2 + str4 + str1 + param1String1 + param1String2, null, null, 6, null);
    }
    
    private static final void onBind$lambda$4$lambda$3(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      FD2402Fragment fD2402Fragment = FD2402Fragment.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(fD2402Fragment.getString(R.string.restore_to_the_last_saved_fine_tuning_setting));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new FD2402Fragment$initListener$9$1$$ExternalSyntheticLambda0(param1CustomDialog, fD2402Fragment));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new FD2402Fragment$initListener$9$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2402\FD2402Fragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */