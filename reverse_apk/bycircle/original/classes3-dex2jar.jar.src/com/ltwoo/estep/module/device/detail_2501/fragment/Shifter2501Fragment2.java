package com.ltwoo.estep.module.device.detail_2501.fragment;

import android.graphics.drawable.AnimationDrawable;
import android.graphics.drawable.Drawable;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import androidx.viewbinding.ViewBinding;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.databinding.FragShifterBinding;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000&\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\002\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\026J\b\020\007\032\0020\006H\026J\032\020\b\032\0020\0022\006\020\t\032\0020\n2\b\020\013\032\004\030\0010\fH\024J\b\020\r\032\0020\006H\026¨\006\016"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment2;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/FragShifterBinding;", "<init>", "()V", "initView", "", "lazyLoad", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "initListener", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class Shifter2501Fragment2 extends BaseBindingFragment<FragShifterBinding> {
  public void initListener() {}
  
  public void initView() {
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((FragShifterBinding)viewBinding).iv2601Anim.setBackgroundResource(R.drawable.shifter_2601_anim);
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    Drawable drawable = ((FragShifterBinding)viewBinding).iv2601Anim.getBackground();
    Intrinsics.checkNotNull(drawable, "null cannot be cast to non-null type android.graphics.drawable.AnimationDrawable");
    ((AnimationDrawable)drawable).start();
  }
  
  public void lazyLoad() {}
  
  protected FragShifterBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    FragShifterBinding fragShifterBinding = FragShifterBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(fragShifterBinding, "inflate(...)");
    return fragShifterBinding;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2501\fragment\Shifter2501Fragment2.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */