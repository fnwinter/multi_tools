package com.ltwoo.estep.module.mine.help;

import android.content.Context;
import android.content.Intent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestManager;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.ActHelpBinding;
import com.ltwoo.estep.databinding.ItemHelpListBinding;
import com.ltwoo.estep.databinding.ItemHelpListItemBinding;
import com.ltwoo.estep.utils.ExtensionsKt;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\036\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\020\002\n\002\b\006\030\0002\b\022\004\022\0020\0020\001:\002\f\rB\007¢\006\004\b\003\020\004J\b\020\007\032\0020\bH\026J\b\020\t\032\0020\bH\026J\b\020\n\032\0020\bH\002J\b\020\013\032\0020\bH\026R\024\020\005\032\b\030\0010\006R\0020\000X\016¢\006\002\n\000¨\006\016"}, d2 = {"Lcom/ltwoo/estep/module/mine/help/HelpActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActHelpBinding;", "<init>", "()V", "adapter", "Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;", "initData", "", "initView", "getData", "initListener", "CateAdapter", "CateItemAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class HelpActivity extends BaseBindingActivity<ActHelpBinding> {
  private CateAdapter adapter;
  
  private final void getData() {
    RetrofitManager.INSTANCE.getService().listAllProductCategory(new HashMap<>()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new HelpActivity$getData$1());
  }
  
  private static final void initListener$lambda$0(HelpActivity paramHelpActivity, View paramView) {
    paramHelpActivity.finish();
  }
  
  public void initData() {
    ((ActHelpBinding)getBinding()).include.tvTitle.setText(getString(R.string.tutorial));
    this.adapter = new CateAdapter(new ArrayList<>());
  }
  
  public void initListener() {
    ((ActHelpBinding)getBinding()).include.ivBack.setOnClickListener(new HelpActivity$$ExternalSyntheticLambda0(this));
  }
  
  public void initView() {
    ((ActHelpBinding)getBinding()).rvList.setAdapter((RecyclerView.Adapter)this.adapter);
    getData();
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean;", "Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter$VH;", "Lcom/ltwoo/estep/module/mine/help/HelpActivity;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class CateAdapter extends BaseQuickAdapter<AllProductCateListBean.DataBean, CateAdapter.VH> {
    final HelpActivity this$0;
    
    public CateAdapter(List<AllProductCateListBean.DataBean> param1List) {
      super(param1List);
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, AllProductCateListBean.DataBean param1DataBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemHelpListBinding itemHelpListBinding = param1VH.getBinding();
      TextView textView = itemHelpListBinding.tvTitle;
      Intrinsics.checkNotNull(param1DataBean);
      textView.setText(param1DataBean.categoryName);
      RecyclerView recyclerView = itemHelpListBinding.rvItem;
      HelpActivity helpActivity = HelpActivity.this;
      List<AllProductCateListBean.DataBean.ListBean> list = param1DataBean.list;
      Intrinsics.checkNotNullExpressionValue(list, "list");
      recyclerView.setAdapter((RecyclerView.Adapter)new HelpActivity.CateItemAdapter(list));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemHelpListBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemHelpListBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemHelpListBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemHelpListBinding binding;
      
      final HelpActivity.CateAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemHelpListBinding param2ItemHelpListBinding) {
        super((View)param2ItemHelpListBinding.getRoot());
        this.binding = param2ItemHelpListBinding;
      }
      
      public final ItemHelpListBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemHelpListBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemHelpListBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemHelpListBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemHelpListBinding binding;
    
    final HelpActivity.CateAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemHelpListBinding param1ItemHelpListBinding) {
      super((View)param1ItemHelpListBinding.getRoot());
      this.binding = param1ItemHelpListBinding;
    }
    
    public final ItemHelpListBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean$DataBean$ListBean;", "Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$VH;", "Lcom/ltwoo/estep/module/mine/help/HelpActivity;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class CateItemAdapter extends BaseQuickAdapter<AllProductCateListBean.DataBean.ListBean, CateItemAdapter.VH> {
    final HelpActivity this$0;
    
    public CateItemAdapter(List<AllProductCateListBean.DataBean.ListBean> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(HelpActivity param1HelpActivity, AllProductCateListBean.DataBean.ListBean param1ListBean, View param1View) {
      param1HelpActivity.startActivity((new Intent((Context)param1HelpActivity, TroubleshootingActivity.class)).putExtra("title", param1ListBean.productCategoryName));
    }
    
    private static final void onBindViewHolder$lambda$1(HelpActivity param1HelpActivity, AllProductCateListBean.DataBean.ListBean param1ListBean, View param1View) {
      param1HelpActivity.startActivity((new Intent((Context)param1HelpActivity, TutorialActivity.class)).putExtra("title", param1ListBean.productCategoryName).putExtra("type", param1ListBean.productCategoryType).putExtra("cateId", param1ListBean.productCategoryId));
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, AllProductCateListBean.DataBean.ListBean param1ListBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemHelpListItemBinding itemHelpListItemBinding = param1VH.getBinding();
      TextView textView = itemHelpListItemBinding.tvTitle;
      Intrinsics.checkNotNull(param1ListBean);
      textView.setText(param1ListBean.productCategoryName);
      RequestManager requestManager = Glide.with(getContext());
      String str = param1ListBean.productCategoryImg;
      Intrinsics.checkNotNullExpressionValue(str, "productCategoryImg");
      requestManager.load(ExtensionsKt.getNetImg(str)).into(itemHelpListItemBinding.ivImg);
      if (param1ListBean.productCategoryType == 3) {
        param1VH.itemView.setOnClickListener(new HelpActivity$CateItemAdapter$$ExternalSyntheticLambda0(HelpActivity.this, param1ListBean));
      } else {
        param1VH.itemView.setOnClickListener(new HelpActivity$CateItemAdapter$$ExternalSyntheticLambda1(HelpActivity.this, param1ListBean));
      } 
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemHelpListItemBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemHelpListItemBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemHelpListItemBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemHelpListItemBinding binding;
      
      final HelpActivity.CateItemAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemHelpListItemBinding param2ItemHelpListItemBinding) {
        super((View)param2ItemHelpListItemBinding.getRoot());
        this.binding = param2ItemHelpListItemBinding;
      }
      
      public final ItemHelpListItemBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemHelpListItemBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemHelpListItemBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemHelpListItemBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemHelpListItemBinding binding;
    
    final HelpActivity.CateItemAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemHelpListItemBinding param1ItemHelpListItemBinding) {
      super((View)param1ItemHelpListItemBinding.getRoot());
      this.binding = param1ItemHelpListItemBinding;
    }
    
    public final ItemHelpListItemBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/help/HelpActivity$getData$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class HelpActivity$getData$1 extends RxSubscriber<AllProductCateListBean> {
    final HelpActivity this$0;
    
    HelpActivity$getData$1() {
      super((Context)param1HelpActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(AllProductCateListBean param1AllProductCateListBean) {
      if (param1AllProductCateListBean != null) {
        HelpActivity helpActivity = HelpActivity.this;
        if (param1AllProductCateListBean.code == 200 && param1AllProductCateListBean.data != null) {
          HelpActivity.CateAdapter cateAdapter = helpActivity.adapter;
          Intrinsics.checkNotNull(cateAdapter);
          List<AllProductCateListBean.DataBean> list = param1AllProductCateListBean.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          cateAdapter.submitList(CollectionsKt.toMutableList(list));
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\help\HelpActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */