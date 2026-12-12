package com.ltwoo.estep.module.device.detail_2501.fragment;

import android.graphics.drawable.AnimationDrawable;
import android.graphics.drawable.Drawable;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.viewbinding.ViewBinding;
import com.blankj.utilcode.util.ClickUtils;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.ble.BleAnswerEvent;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.Command_2501;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.Frag2501ShifterBinding;
import com.ltwoo.estep.utils.ExtensionsKt;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\0002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\013\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\005\n\002\030\002\n\000\n\002\030\002\n\002\b\002\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\020\020\007\032\0020\b2\006\020\t\032\0020\nH\007J\b\020\013\032\0020\bH\026J\b\020\f\032\0020\bH\026J\b\020\r\032\0020\bH\026J\032\020\016\032\0020\0022\006\020\017\032\0020\0202\b\020\021\032\004\030\0010\022H\024J\b\020\023\032\0020\bH\026R\016\020\005\032\0020\006X\016¢\006\002\n\000¨\006\024"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;", "<init>", "()V", "isLR", "", "onEvent", "", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "initView", "onDestroy", "lazyLoad", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "initListener", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class Shifter2501Fragment extends BaseBindingFragment<Frag2501ShifterBinding> {
  private boolean isLR;
  
  private static final void initListener$lambda$0(Shifter2501Fragment paramShifter2501Fragment, View paramView) {
    String str2;
    if (paramShifter2501Fragment.isLR) {
      str2 = "00";
    } else {
      str2 = "01";
    } 
    BleTool bleTool = BleTool.INSTANCE;
    String str3 = InstructChar.getSEND_HEAD_2501();
    String str4 = Command_2501.INSTANCE.getC_0D01();
    BleTool.sendInstruct$default(bleTool, str3 + str4 + str2, null, null, 6, null);
    Fragment fragment = (Fragment)paramShifter2501Fragment;
    String str1 = paramShifter2501Fragment.getString(R.string.setting_success);
    Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
    ExtensionsKt.showToast(fragment, str1);
  }
  
  public void initListener() {
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((Frag2501ShifterBinding)viewBinding).ivExchange, 500L, new Shifter2501Fragment$$ExternalSyntheticLambda0(this));
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
  }
  
  public void lazyLoad() {
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD_2501();
    String str1 = Command_2501.INSTANCE.getC_1000();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
  }
  
  protected Frag2501ShifterBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    Frag2501ShifterBinding frag2501ShifterBinding = Frag2501ShifterBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(frag2501ShifterBinding, "inflate(...)");
    return frag2501ShifterBinding;
  }
  
  public void onDestroy() {
    EventBus.getDefault().unregister(this);
    super.onDestroy();
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onEvent(BleAnswerEvent paramBleAnswerEvent) {
    Intrinsics.checkNotNullParameter(paramBleAnswerEvent, "event");
    if (Intrinsics.areEqual(paramBleAnswerEvent.title, "notify")) {
      Log.e(getClass().getName(), paramBleAnswerEvent.content);
      String str1 = paramBleAnswerEvent.content;
      Intrinsics.checkNotNull(str1);
      String str2 = str1.substring(14, 16);
      Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
      if (Intrinsics.areEqual(str2, "10")) {
        str1 = str1.substring(18, 20);
        Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
        boolean bool = Intrinsics.areEqual(str1, "01");
        this.isLR = bool;
        if (bool) {
          ViewBinding viewBinding2 = getBinding();
          Intrinsics.checkNotNull(viewBinding2);
          ((Frag2501ShifterBinding)viewBinding2).ivLeft2501.setBackgroundResource(R.drawable.shifter_back_anim_1);
          viewBinding2 = getBinding();
          Intrinsics.checkNotNull(viewBinding2);
          Drawable drawable2 = ((Frag2501ShifterBinding)viewBinding2).ivLeft2501.getBackground();
          Intrinsics.checkNotNull(drawable2, "null cannot be cast to non-null type android.graphics.drawable.AnimationDrawable");
          ((AnimationDrawable)drawable2).start();
          ViewBinding viewBinding1 = getBinding();
          Intrinsics.checkNotNull(viewBinding1);
          ((Frag2501ShifterBinding)viewBinding1).ivRight2501.setBackgroundResource(R.drawable.shifter_front_anim_1);
          viewBinding1 = getBinding();
          Intrinsics.checkNotNull(viewBinding1);
          Drawable drawable1 = ((Frag2501ShifterBinding)viewBinding1).ivRight2501.getBackground();
          Intrinsics.checkNotNull(drawable1, "null cannot be cast to non-null type android.graphics.drawable.AnimationDrawable");
          ((AnimationDrawable)drawable1).start();
        } else {
          ViewBinding viewBinding2 = getBinding();
          Intrinsics.checkNotNull(viewBinding2);
          ((Frag2501ShifterBinding)viewBinding2).ivLeft2501.setBackgroundResource(R.drawable.shifter_front_anim_2);
          viewBinding2 = getBinding();
          Intrinsics.checkNotNull(viewBinding2);
          Drawable drawable2 = ((Frag2501ShifterBinding)viewBinding2).ivLeft2501.getBackground();
          Intrinsics.checkNotNull(drawable2, "null cannot be cast to non-null type android.graphics.drawable.AnimationDrawable");
          ((AnimationDrawable)drawable2).start();
          ViewBinding viewBinding1 = getBinding();
          Intrinsics.checkNotNull(viewBinding1);
          ((Frag2501ShifterBinding)viewBinding1).ivRight2501.setBackgroundResource(R.drawable.shifter_back_anim_2);
          viewBinding1 = getBinding();
          Intrinsics.checkNotNull(viewBinding1);
          Drawable drawable1 = ((Frag2501ShifterBinding)viewBinding1).ivRight2501.getBackground();
          Intrinsics.checkNotNull(drawable1, "null cannot be cast to non-null type android.graphics.drawable.AnimationDrawable");
          ((AnimationDrawable)drawable1).start();
        } 
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2501\fragment\Shifter2501Fragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */