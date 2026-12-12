package com.ltwoo.estep.module.community;

import android.content.Intent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentTransaction;
import androidx.viewbinding.ViewBinding;
import com.angcyo.tablayout.DslTabLayout;
import com.blankj.utilcode.util.ClickUtils;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.databinding.FragCommunityBinding;
import com.ltwoo.estep.module.community.message.CommMsgFragment;
import com.ltwoo.estep.module.community.personal_homepage.PersonalHomepageActivity;
import com.ltwoo.estep.module.community.post_list.AddPostActivity;
import com.ltwoo.estep.module.community.post_list.PostListFragment;
import com.ltwoo.estep.utils.ExtensionsKt;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\002\n\002\030\002\n\002\b\004\n\002\030\002\n\000\n\002\030\002\n\000\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\t\032\0020\nH\026J\020\020\013\032\0020\n2\006\020\f\032\0020\rH\002J\020\020\016\032\0020\n2\006\020\017\032\0020\020H\002J\b\020\021\032\0020\nH\026J\b\020\022\032\0020\nH\026J\032\020\023\032\0020\0022\006\020\024\032\0020\0252\b\020\026\032\004\030\0010\027H\024R\020\020\005\032\004\030\0010\006X\016¢\006\002\n\000R\020\020\007\032\004\030\0010\006X\016¢\006\002\n\000R\020\020\b\032\004\030\0010\006X\016¢\006\002\n\000¨\006\030"}, d2 = {"Lcom/ltwoo/estep/module/community/CommunityFragment;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/FragCommunityBinding;", "<init>", "()V", "mTab0", "Landroidx/fragment/app/Fragment;", "mTab1", "mTab2", "initView", "", "setSelect", "i", "", "hideFragment", "transaction", "Landroidx/fragment/app/FragmentTransaction;", "initListener", "lazyLoad", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class CommunityFragment extends BaseBindingFragment<FragCommunityBinding> {
  private Fragment mTab0;
  
  private Fragment mTab1;
  
  private Fragment mTab2;
  
  private final void hideFragment(FragmentTransaction paramFragmentTransaction) {
    Fragment fragment = this.mTab0;
    if (fragment != null) {
      Intrinsics.checkNotNull(fragment);
      paramFragmentTransaction.hide(fragment);
    } 
    fragment = this.mTab1;
    if (fragment != null) {
      Intrinsics.checkNotNull(fragment);
      paramFragmentTransaction.hide(fragment);
    } 
    fragment = this.mTab2;
    if (fragment != null) {
      Intrinsics.checkNotNull(fragment);
      paramFragmentTransaction.hide(fragment);
    } 
  }
  
  private static final void initListener$lambda$0(CommunityFragment paramCommunityFragment, View paramView) {
    paramCommunityFragment.startActivity(new Intent(paramCommunityFragment.requireContext(), AddPostActivity.class));
  }
  
  private static final void initListener$lambda$1(CommunityFragment paramCommunityFragment, View paramView) {
    CustomDialog customDialog = CustomDialog.build().setCustomView(new CommunityFragment$initListener$2$1(R.layout.dialog_comm_menu));
    ViewBinding viewBinding = paramCommunityFragment.getBinding();
    Intrinsics.checkNotNull(viewBinding);
    customDialog.setAlignBaseViewGravity((View)((FragCommunityBinding)viewBinding).ivCommMenu, 80).show();
  }
  
  private static final Unit initListener$lambda$2(CommunityFragment paramCommunityFragment, int paramInt1, int paramInt2, boolean paramBoolean1, boolean paramBoolean2) {
    if (paramInt1 != -1)
      paramCommunityFragment.setSelect(paramInt2); 
    return Unit.INSTANCE;
  }
  
  private final void setSelect(int paramInt) {
    FragmentTransaction fragmentTransaction = getChildFragmentManager().beginTransaction();
    Intrinsics.checkNotNullExpressionValue(fragmentTransaction, "beginTransaction(...)");
    hideFragment(fragmentTransaction);
    if (paramInt != 0) {
      if (paramInt != 1) {
        if (paramInt == 2) {
          Fragment fragment = this.mTab2;
          if (fragment == null) {
            this.mTab2 = (Fragment)new CommMsgFragment();
            paramInt = R.id.fl_comm_content;
            fragment = this.mTab2;
            Intrinsics.checkNotNull(fragment);
            fragmentTransaction.add(paramInt, fragment, CommMsgFragment.class.getName());
          } else {
            Intrinsics.checkNotNull(fragment);
            fragmentTransaction.show(fragment);
          } 
        } 
      } else {
        Fragment fragment = this.mTab1;
        if (fragment == null) {
          this.mTab1 = (Fragment)new PostListFragment("2");
          paramInt = R.id.fl_comm_content;
          fragment = this.mTab1;
          Intrinsics.checkNotNull(fragment);
          fragmentTransaction.add(paramInt, fragment, PostListFragment.class.getName());
        } else {
          Intrinsics.checkNotNull(fragment);
          fragmentTransaction.show(fragment);
        } 
      } 
    } else {
      Fragment fragment = this.mTab0;
      if (fragment == null) {
        this.mTab0 = (Fragment)new PostListFragment("1");
        paramInt = R.id.fl_comm_content;
        fragment = this.mTab0;
        Intrinsics.checkNotNull(fragment);
        fragmentTransaction.add(paramInt, fragment, PostListFragment.class.getName());
      } else {
        Intrinsics.checkNotNull(fragment);
        fragmentTransaction.show(fragment);
      } 
    } 
    fragmentTransaction.commitAllowingStateLoss();
  }
  
  public void initListener() {
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((FragCommunityBinding)viewBinding).ivCommPost, 300L, new CommunityFragment$$ExternalSyntheticLambda0(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((FragCommunityBinding)viewBinding).ivCommMenu, 300L, new CommunityFragment$$ExternalSyntheticLambda1(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    DslTabLayout dslTabLayout = ((FragCommunityBinding)viewBinding).dslTabLayout;
    if (dslTabLayout != null)
      DslTabLayout.observeIndexChange$default(dslTabLayout, null, new CommunityFragment$$ExternalSyntheticLambda2(this), 1, null); 
  }
  
  public void initView() {
    setSelect(0);
  }
  
  public void lazyLoad() {}
  
  protected FragCommunityBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    FragCommunityBinding fragCommunityBinding = FragCommunityBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(fragCommunityBinding, "inflate(...)");
    return fragCommunityBinding;
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/community/CommunityFragment$initListener$2$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class CommunityFragment$initListener$2$1 extends OnBindView<CustomDialog> {
    final CommunityFragment this$0;
    
    CommunityFragment$initListener$2$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, CommunityFragment param1CommunityFragment, View param1View) {
      if (param1CustomDialog != null)
        param1CustomDialog.dismiss(); 
      param1CommunityFragment.startActivity(new Intent(param1CommunityFragment.requireContext(), PersonalHomepageActivity.class));
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, CommunityFragment param1CommunityFragment, View param1View) {
      if (param1CustomDialog != null)
        param1CustomDialog.dismiss(); 
      ExtensionsKt.showToast((Fragment)param1CommunityFragment, "follow");
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      CommunityFragment communityFragment = CommunityFragment.this;
      ((LinearLayout)param1View.findViewById(R.id.ll_comm_menu_home)).setOnClickListener(new CommunityFragment$initListener$2$1$$ExternalSyntheticLambda0(param1CustomDialog, communityFragment));
      ((LinearLayout)param1View.findViewById(R.id.ll_comm_menu_follow)).setOnClickListener(new CommunityFragment$initListener$2$1$$ExternalSyntheticLambda1(param1CustomDialog, communityFragment));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\community\CommunityFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */