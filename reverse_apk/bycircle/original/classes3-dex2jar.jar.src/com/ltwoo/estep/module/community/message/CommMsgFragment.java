package com.ltwoo.estep.module.community.message;

import android.content.Intent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.viewbinding.ViewBinding;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.databinding.FragCommMsgBinding;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000$\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\004\n\002\030\002\n\000\n\002\030\002\n\000\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\026J\b\020\007\032\0020\006H\026J\b\020\b\032\0020\006H\026J\032\020\t\032\0020\0022\006\020\n\032\0020\0132\b\020\f\032\004\030\0010\rH\024¨\006\016"}, d2 = {"Lcom/ltwoo/estep/module/community/message/CommMsgFragment;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/FragCommMsgBinding;", "<init>", "()V", "initView", "", "initListener", "lazyLoad", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class CommMsgFragment extends BaseBindingFragment<FragCommMsgBinding> {
  private static final void initListener$lambda$0(View paramView) {}
  
  private static final void initListener$lambda$1(View paramView) {}
  
  private static final void initListener$lambda$2(CommMsgFragment paramCommMsgFragment, View paramView) {
    paramCommMsgFragment.startActivity(new Intent(paramCommMsgFragment.requireContext(), ReplyActivity.class));
  }
  
  public void initListener() {
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((FragCommMsgBinding)viewBinding).clNotify.setOnClickListener(new CommMsgFragment$$ExternalSyntheticLambda0());
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((FragCommMsgBinding)viewBinding).clZan.setOnClickListener(new CommMsgFragment$$ExternalSyntheticLambda1());
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((FragCommMsgBinding)viewBinding).clReply.setOnClickListener(new CommMsgFragment$$ExternalSyntheticLambda2(this));
  }
  
  public void initView() {}
  
  public void lazyLoad() {}
  
  protected FragCommMsgBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    FragCommMsgBinding fragCommMsgBinding = FragCommMsgBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(fragCommMsgBinding, "inflate(...)");
    return fragCommMsgBinding;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\community\message\CommMsgFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */