package com.ltwoo.estep.module.device.detail_2601.fragment;

import android.graphics.drawable.AnimationDrawable;
import android.graphics.drawable.Drawable;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AnimationUtils;
import androidx.fragment.app.Fragment;
import androidx.viewbinding.ViewBinding;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.ble.BleAnswerEvent;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.Command_2601;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.Frag2601ShifterBinding;
import com.ltwoo.estep.utils.ExtensionsKt;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\0002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\013\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\005\n\002\030\002\n\000\n\002\030\002\n\002\b\002\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\020\020\007\032\0020\b2\006\020\t\032\0020\nH\007J\b\020\013\032\0020\bH\026J\b\020\f\032\0020\bH\026J\b\020\r\032\0020\bH\026J\032\020\016\032\0020\0022\006\020\017\032\0020\0202\b\020\021\032\004\030\0010\022H\024J\b\020\023\032\0020\bH\026R\016\020\005\032\0020\006X\016¢\006\002\n\000¨\006\024"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;", "<init>", "()V", "isReverse", "", "onGetMessage", "", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "initView", "onDestroy", "lazyLoad", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "initListener", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class Shifter2601Fragment extends BaseBindingFragment<Frag2601ShifterBinding> {
  private boolean isReverse;
  
  private static final void initListener$lambda$2(Shifter2601Fragment paramShifter2601Fragment, View paramView) {
    String str1;
    boolean bool = paramShifter2601Fragment.isReverse;
    paramShifter2601Fragment.isReverse = bool ^ true;
    if (!bool) {
      str1 = "46";
    } else {
      str1 = "5A";
    } 
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD();
    String str3 = Command_2601.INSTANCE.getC_534B01();
    BleTool.sendInstruct$default(bleTool, str2 + str3 + str1 + "D281", null, null, 6, null);
  }
  
  private static final void onGetMessage$lambda$0(Shifter2601Fragment paramShifter2601Fragment) {
    ViewBinding viewBinding = paramShifter2601Fragment.getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601ShifterBinding)viewBinding).iv2601ShifterUp.setImageResource(R.drawable.shifter_2601_up_h);
    viewBinding = paramShifter2601Fragment.getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601ShifterBinding)viewBinding).iv2601ShifterUp.setVisibility(0);
    viewBinding = paramShifter2601Fragment.getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601ShifterBinding)viewBinding).iv2601ShifterUp.setAnimation(AnimationUtils.loadAnimation(paramShifter2601Fragment.requireContext(), R.anim.img_bottom_to_top_show));
    viewBinding = paramShifter2601Fragment.getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601ShifterBinding)viewBinding).iv2601ShifterDown.setImageResource(R.drawable.shifter_2601_down);
    viewBinding = paramShifter2601Fragment.getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601ShifterBinding)viewBinding).iv2601ShifterDown.setVisibility(0);
    viewBinding = paramShifter2601Fragment.getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601ShifterBinding)viewBinding).iv2601ShifterDown.setAnimation(AnimationUtils.loadAnimation(paramShifter2601Fragment.requireContext(), R.anim.img_top_to_bottom_show));
  }
  
  private static final void onGetMessage$lambda$1(Shifter2601Fragment paramShifter2601Fragment) {
    ViewBinding viewBinding = paramShifter2601Fragment.getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601ShifterBinding)viewBinding).iv2601ShifterUp.setImageResource(R.drawable.shifter_2601_up);
    viewBinding = paramShifter2601Fragment.getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601ShifterBinding)viewBinding).iv2601ShifterUp.setVisibility(0);
    viewBinding = paramShifter2601Fragment.getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601ShifterBinding)viewBinding).iv2601ShifterUp.setAnimation(AnimationUtils.loadAnimation(paramShifter2601Fragment.requireContext(), R.anim.img_bottom_to_top_show));
    viewBinding = paramShifter2601Fragment.getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601ShifterBinding)viewBinding).iv2601ShifterDown.setImageResource(R.drawable.shifter_2601_down_h);
    viewBinding = paramShifter2601Fragment.getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601ShifterBinding)viewBinding).iv2601ShifterDown.setVisibility(0);
    viewBinding = paramShifter2601Fragment.getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601ShifterBinding)viewBinding).iv2601ShifterDown.setAnimation(AnimationUtils.loadAnimation(paramShifter2601Fragment.requireContext(), R.anim.img_top_to_bottom_show));
  }
  
  public void initListener() {
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((Frag2601ShifterBinding)viewBinding).ivExchange, 500L, new Shifter2601Fragment$$ExternalSyntheticLambda0(this));
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601ShifterBinding)viewBinding).iv2601Anim.setBackgroundResource(R.drawable.shifter_2601_anim);
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    Drawable drawable = ((Frag2601ShifterBinding)viewBinding).iv2601Anim.getBackground();
    Intrinsics.checkNotNull(drawable, "null cannot be cast to non-null type android.graphics.drawable.AnimationDrawable");
    ((AnimationDrawable)drawable).start();
  }
  
  public void lazyLoad() {
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD();
    String str1 = Command_2601.INSTANCE.getC_474B0040BF();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
  }
  
  protected Frag2601ShifterBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    Frag2601ShifterBinding frag2601ShifterBinding = Frag2601ShifterBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(frag2601ShifterBinding, "inflate(...)");
    return frag2601ShifterBinding;
  }
  
  public void onDestroy() {
    EventBus.getDefault().unregister(this);
    super.onDestroy();
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onGetMessage(BleAnswerEvent paramBleAnswerEvent) {
    Intrinsics.checkNotNullParameter(paramBleAnswerEvent, "event");
    if (Intrinsics.areEqual(paramBleAnswerEvent.title, "notify")) {
      ViewBinding viewBinding;
      Log.e(getClass().getName(), paramBleAnswerEvent.content);
      String str1 = paramBleAnswerEvent.content;
      Intrinsics.checkNotNull(str1);
      String str2 = InstructChar.getANSWER_HEAD();
      str2 = str2 + "474B01";
      boolean bool = false;
      if (StringsKt.startsWith$default(str1, str2, false, 2, null)) {
        str1 = str1.substring(str1.length() - 6, str1.length() - 4);
        Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
        if (Intrinsics.areEqual(str1, "46")) {
          bool = true;
        } else {
          Intrinsics.areEqual(str1, "5A");
        } 
        this.isReverse = bool;
        if (!bool) {
          viewBinding = getBinding();
          Intrinsics.checkNotNull(viewBinding);
          ((Frag2601ShifterBinding)viewBinding).iv2601ShifterUp.setVisibility(8);
          viewBinding = getBinding();
          Intrinsics.checkNotNull(viewBinding);
          ((Frag2601ShifterBinding)viewBinding).iv2601ShifterUp.setAnimation(AnimationUtils.loadAnimation(requireContext(), R.anim.img_top_to_bottom_hide));
          viewBinding = getBinding();
          Intrinsics.checkNotNull(viewBinding);
          ((Frag2601ShifterBinding)viewBinding).iv2601ShifterDown.setVisibility(8);
          viewBinding = getBinding();
          Intrinsics.checkNotNull(viewBinding);
          ((Frag2601ShifterBinding)viewBinding).iv2601ShifterDown.setAnimation(AnimationUtils.loadAnimation(requireContext(), R.anim.img_bottom_to_top_hide));
          ThreadUtils.runOnUiThreadDelayed(new Shifter2601Fragment$$ExternalSyntheticLambda1(this), 300L);
        } else {
          viewBinding = getBinding();
          Intrinsics.checkNotNull(viewBinding);
          ((Frag2601ShifterBinding)viewBinding).iv2601ShifterUp.setVisibility(8);
          viewBinding = getBinding();
          Intrinsics.checkNotNull(viewBinding);
          ((Frag2601ShifterBinding)viewBinding).iv2601ShifterUp.setAnimation(AnimationUtils.loadAnimation(requireContext(), R.anim.img_top_to_bottom_hide));
          viewBinding = getBinding();
          Intrinsics.checkNotNull(viewBinding);
          ((Frag2601ShifterBinding)viewBinding).iv2601ShifterDown.setVisibility(8);
          viewBinding = getBinding();
          Intrinsics.checkNotNull(viewBinding);
          ((Frag2601ShifterBinding)viewBinding).iv2601ShifterDown.setAnimation(AnimationUtils.loadAnimation(requireContext(), R.anim.img_bottom_to_top_hide));
          ThreadUtils.runOnUiThreadDelayed(new Shifter2601Fragment$$ExternalSyntheticLambda2(this), 300L);
        } 
      } else {
        str2 = InstructChar.getANSWER_HEAD();
        if (StringsKt.startsWith$default((String)viewBinding, str2 + "534B04", false, 2, null)) {
          Fragment fragment;
          String str4 = viewBinding.substring(viewBinding.length() - 12, viewBinding.length() - 10);
          Intrinsics.checkNotNullExpressionValue(str4, "substring(...)");
          if (Intrinsics.areEqual(str4, "00")) {
            fragment = (Fragment)this;
            str2 = getString(R.string.setting_success);
            Intrinsics.checkNotNullExpressionValue(str2, "getString(...)");
            ExtensionsKt.showToast(fragment, str2);
          } else if (Intrinsics.areEqual(fragment, "01")) {
            fragment = (Fragment)this;
            str2 = getString(R.string.save_failed);
            Intrinsics.checkNotNullExpressionValue(str2, "getString(...)");
            ExtensionsKt.showToast(fragment, str2);
          } 
          BleTool bleTool = BleTool.INSTANCE;
          str2 = InstructChar.getSEND_HEAD();
          String str3 = Command_2601.INSTANCE.getC_474B0040BF();
          BleTool.sendInstruct$default(bleTool, str2 + str3, null, null, 6, null);
        } 
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2601\fragment\Shifter2601Fragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */