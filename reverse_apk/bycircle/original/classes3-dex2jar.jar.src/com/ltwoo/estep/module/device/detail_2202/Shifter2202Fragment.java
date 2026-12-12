package com.ltwoo.estep.module.device.detail_2202;

import android.graphics.drawable.AnimationDrawable;
import android.graphics.drawable.Drawable;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.viewbinding.ViewBinding;
import com.blankj.utilcode.util.ClickUtils;
import com.bumptech.glide.Glide;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.ble.BleAnswerEvent;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.Command_2501;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.Frag2202ShifterBinding;
import com.ltwoo.estep.utils.ExtensionsKt;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\0004\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\013\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\004\n\002\030\002\n\000\n\002\030\002\n\002\b\002\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\007\032\0020\bH\026J\020\020\t\032\0020\b2\006\020\n\032\0020\013H\007J\b\020\f\032\0020\bH\026J\b\020\r\032\0020\bH\026J\032\020\016\032\0020\0022\006\020\017\032\0020\0202\b\020\021\032\004\030\0010\022H\024J\b\020\023\032\0020\bH\026R\016\020\005\032\0020\006X\016¢\006\002\n\000¨\006\024"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2202/Shifter2202Fragment;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;", "<init>", "()V", "openUpDown", "", "initView", "", "onEvent", "event", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "lazyLoad", "onDestroy", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "initListener", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class Shifter2202Fragment extends BaseBindingFragment<Frag2202ShifterBinding> {
  private boolean openUpDown;
  
  private static final void initListener$lambda$0(Shifter2202Fragment paramShifter2202Fragment, View paramView) {
    String str2;
    if (paramShifter2202Fragment.openUpDown) {
      str2 = "00";
    } else {
      str2 = "01";
    } 
    BleTool bleTool = BleTool.INSTANCE;
    String str4 = InstructChar.getSEND_HEAD_2501();
    String str3 = Command_2501.INSTANCE.getC_0F01();
    BleTool.sendInstruct$default(bleTool, str4 + str3 + str2, null, null, 6, null);
    Fragment fragment = (Fragment)paramShifter2202Fragment;
    String str1 = paramShifter2202Fragment.getString(R.string.setting_success);
    Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
    ExtensionsKt.showToast(fragment, str1);
  }
  
  public void initListener() {
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((Frag2202ShifterBinding)viewBinding).ivExchange, 500L, new Shifter2202Fragment$$ExternalSyntheticLambda0(this));
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2202ShifterBinding)viewBinding).iv2601Anim.setBackgroundResource(R.drawable.shifter_back_anim_2);
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    Drawable drawable = ((Frag2202ShifterBinding)viewBinding).iv2601Anim.getBackground();
    Intrinsics.checkNotNull(drawable, "null cannot be cast to non-null type android.graphics.drawable.AnimationDrawable");
    ((AnimationDrawable)drawable).start();
  }
  
  public void lazyLoad() {
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD_2501();
    String str2 = Command_2501.INSTANCE.getC_1000();
    BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
  }
  
  protected Frag2202ShifterBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    Frag2202ShifterBinding frag2202ShifterBinding = Frag2202ShifterBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(frag2202ShifterBinding, "inflate(...)");
    return frag2202ShifterBinding;
  }
  
  public void onDestroy() {
    super.onDestroy();
    EventBus.getDefault().unregister(this);
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onEvent(BleAnswerEvent paramBleAnswerEvent) {
    Intrinsics.checkNotNullParameter(paramBleAnswerEvent, "event");
    if (Intrinsics.areEqual(paramBleAnswerEvent.title, "notify")) {
      Log.e(getClass().getName(), paramBleAnswerEvent.content);
      String str2 = paramBleAnswerEvent.content;
      Intrinsics.checkNotNull(str2);
      String str1 = str2.substring(14, 16);
      Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
      if (Intrinsics.areEqual(str1, "10")) {
        str1 = str2.substring(22, 24);
        Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
        boolean bool = Intrinsics.areEqual(str1, "01");
        this.openUpDown = bool;
        if (bool) {
          Glide.with((Fragment)this).load(Integer.valueOf(R.drawable.ic_2103_shifter_2)).into(((Frag2202ShifterBinding)getBinding()).ivShifter);
        } else {
          Glide.with((Fragment)this).load(Integer.valueOf(R.drawable.ic_2103_shifter)).into(((Frag2202ShifterBinding)getBinding()).ivShifter);
        } 
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2202\Shifter2202Fragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */