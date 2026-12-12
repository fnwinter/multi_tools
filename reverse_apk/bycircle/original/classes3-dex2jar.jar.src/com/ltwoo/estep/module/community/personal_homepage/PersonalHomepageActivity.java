package com.ltwoo.estep.module.community.personal_homepage;

import android.app.Activity;
import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.blankj.utilcode.util.BarUtils;
import com.bumptech.glide.Glide;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.databinding.ActPersonalHomepageBinding;
import com.ltwoo.estep.databinding.ItemUserPostsBinding;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\004\030\0002\b\022\004\022\0020\0020\001:\001\tB\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\026J\b\020\007\032\0020\006H\026J\b\020\b\032\0020\006H\026¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;", "<init>", "()V", "initData", "", "initView", "initListener", "PostsAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class PersonalHomepageActivity extends BaseBindingActivity<ActPersonalHomepageBinding> {
  private static final void initListener$lambda$0(PersonalHomepageActivity paramPersonalHomepageActivity, View paramView) {
    paramPersonalHomepageActivity.finish();
  }
  
  public void initData() {}
  
  public void initListener() {
    ((ActPersonalHomepageBinding)getBinding()).ivBack.setOnClickListener(new PersonalHomepageActivity$$ExternalSyntheticLambda0(this));
  }
  
  public void initView() {
    BarUtils.transparentStatusBar((Activity)this);
    Glide.with((FragmentActivity)this).load(Integer.valueOf(R.drawable.ic_logo)).into(((ActPersonalHomepageBinding)getBinding()).userHomeBg);
    ((ActPersonalHomepageBinding)getBinding()).rvUserPosts.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager((Context)this));
    ((ActPersonalHomepageBinding)getBinding()).rvUserPosts.setAdapter((RecyclerView.Adapter)new PostsAdapter(CollectionsKt.mutableListOf((Object[])new String[] { "1", "2", "3" })));
  }
  
  @Metadata(d1 = {"\0004\n\002\030\002\n\002\030\002\n\002\020\016\n\002\030\002\n\000\n\002\020!\n\002\b\004\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\000\n\002\020\002\n\002\b\005\030\0002\016\022\004\022\0020\002\022\004\022\0020\0030\001:\001\024B\025\022\f\020\004\032\b\022\004\022\0020\0020\005¢\006\004\b\006\020\007J \020\b\032\0020\0032\006\020\t\032\0020\n2\006\020\013\032\0020\f2\006\020\r\032\0020\016H\024J\"\020\017\032\0020\0202\006\020\021\032\0020\0032\006\020\022\032\0020\0162\b\020\023\032\004\030\0010\002H\024¨\006\025"}, d2 = {"Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "", "Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter$VH;", "data", "", "<init>", "(Ljava/util/List;)V", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "", "onBindViewHolder", "", "helper", "position", "item", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class PostsAdapter extends BaseQuickAdapter<String, PostsAdapter.VH> {
    public PostsAdapter(List<String> param1List) {
      super(param1List);
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, String param1String) {
      Intrinsics.checkNotNullParameter(param1VH, "helper");
      ItemUserPostsBinding itemUserPostsBinding = param1VH.getBinding();
      param1Int = param1VH.getBindingAdapterPosition();
      if (param1Int != 0) {
        if (param1Int != 1) {
          if (param1Int == 2)
            itemUserPostsBinding.itemPostImage.setList(CollectionsKt.mutableListOf((Object[])new String[] { "1", "2", "3" })); 
        } else {
          itemUserPostsBinding.itemPostImage.setList(CollectionsKt.mutableListOf((Object[])new String[] { "1", "2" }));
        } 
      } else {
        itemUserPostsBinding.itemPostImage.setList(CollectionsKt.mutableListOf((Object[])new String[] { "1" }));
      } 
      TextView textView = itemUserPostsBinding.itemPostContent;
      CharSequence charSequence = param1String;
      textView.setText(charSequence);
      itemUserPostsBinding.itemPostTime.setText(charSequence);
      itemUserPostsBinding.itemPostLocation.setText(charSequence);
      itemUserPostsBinding.itemPostStatus.setText(charSequence);
      itemUserPostsBinding.itemPostType.setText(charSequence);
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;", "<init>", "(Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class VH extends RecyclerView.ViewHolder {
      private final ItemUserPostsBinding binding;
      
      public VH(ViewGroup param2ViewGroup, ItemUserPostsBinding param2ItemUserPostsBinding) {
        super((View)param2ItemUserPostsBinding.getRoot());
        this.binding = param2ItemUserPostsBinding;
      }
      
      public final ItemUserPostsBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/community/personal_homepage/PersonalHomepageActivity$PostsAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;", "<init>", "(Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class VH extends RecyclerView.ViewHolder {
    private final ItemUserPostsBinding binding;
    
    public VH(ViewGroup param1ViewGroup, ItemUserPostsBinding param1ItemUserPostsBinding) {
      super((View)param1ItemUserPostsBinding.getRoot());
      this.binding = param1ItemUserPostsBinding;
    }
    
    public final ItemUserPostsBinding getBinding() {
      return this.binding;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\community\personal_homepage\PersonalHomepageActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */