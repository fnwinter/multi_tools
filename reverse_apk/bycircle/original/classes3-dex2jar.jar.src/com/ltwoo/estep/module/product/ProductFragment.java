package com.ltwoo.estep.module.product;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import androidx.lifecycle.LifecycleOwner;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import com.blankj.utilcode.util.BarUtils;
import com.blankj.utilcode.util.ClickUtils;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestManager;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.FragProductBinding;
import com.ltwoo.estep.databinding.ItemProductCategoryBinding;
import com.ltwoo.estep.databinding.ItemProductListBinding;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.youth.banner.adapter.BannerAdapter;
import com.youth.banner.adapter.BannerImageAdapter;
import com.youth.banner.holder.BannerImageHolder;
import com.youth.banner.indicator.CircleIndicator;
import com.youth.banner.indicator.Indicator;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.HashMap;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000&\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\004\n\002\030\002\n\000\n\002\030\002\n\002\b\004\030\0002\b\022\004\022\0020\0020\001:\002\017\020B\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\026J\b\020\007\032\0020\006H\026J\b\020\b\032\0020\006H\026J\032\020\t\032\0020\0022\006\020\n\032\0020\0132\b\020\f\032\004\030\0010\rH\024J\b\020\016\032\0020\006H\002¨\006\021"}, d2 = {"Lcom/ltwoo/estep/module/product/ProductFragment;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/FragProductBinding;", "<init>", "()V", "initView", "", "initListener", "lazyLoad", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "getIndex", "CateAdapter", "IndexListAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class ProductFragment extends BaseBindingFragment<FragProductBinding> {
  private final void getIndex() {
    RetrofitManager.INSTANCE.getService().productIndex(new HashMap<>()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new ProductFragment$getIndex$1(requireContext()));
  }
  
  public void initListener() {}
  
  public void initView() {
    BarUtils.setStatusBarColor((Activity)requireActivity(), ContextCompat.getColor(requireContext(), R.color.colorTransparent));
  }
  
  public void lazyLoad() {
    getIndex();
  }
  
  protected FragProductBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    FragProductBinding fragProductBinding = FragProductBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(fragProductBinding, "inflate(...)");
    return fragProductBinding;
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/product/ProductFragment$CateAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/product/ProductIndexBean$DataBean$CategoryListBean;", "Lcom/ltwoo/estep/module/product/ProductFragment$CateAdapter$VH;", "Lcom/ltwoo/estep/module/product/ProductFragment;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/product/ProductFragment;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class CateAdapter extends BaseQuickAdapter<ProductIndexBean.DataBean.CategoryListBean, CateAdapter.VH> {
    final ProductFragment this$0;
    
    public CateAdapter(List<ProductIndexBean.DataBean.CategoryListBean> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(ProductFragment param1ProductFragment, CateAdapter param1CateAdapter, ProductIndexBean.DataBean.CategoryListBean param1CategoryListBean, View param1View) {
      param1ProductFragment.startActivity((new Intent(param1CateAdapter.getContext(), ProductListActivity.class)).putExtra("cateId", param1CategoryListBean.id).putExtra("title", param1CategoryListBean.categoryName));
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, ProductIndexBean.DataBean.CategoryListBean param1CategoryListBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemProductCategoryBinding itemProductCategoryBinding = param1VH.getBinding();
      TextView textView = itemProductCategoryBinding.tvCate;
      Intrinsics.checkNotNull(param1CategoryListBean);
      textView.setText(param1CategoryListBean.categoryName);
      RequestManager requestManager = Glide.with(getContext());
      String str = param1CategoryListBean.imageUrl;
      Intrinsics.checkNotNullExpressionValue(str, "imageUrl");
      requestManager.load(ExtensionsKt.getNetImg(str)).into(itemProductCategoryBinding.ivCate);
      ClickUtils.applySingleDebouncing(param1VH.itemView, 500L, new ProductFragment$CateAdapter$$ExternalSyntheticLambda0(ProductFragment.this, this, param1CategoryListBean));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/product/ProductFragment$CateAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemProductCategoryBinding;", "<init>", "(Lcom/ltwoo/estep/module/product/ProductFragment$CateAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemProductCategoryBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemProductCategoryBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemProductCategoryBinding binding;
      
      final ProductFragment.CateAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemProductCategoryBinding param2ItemProductCategoryBinding) {
        super((View)param2ItemProductCategoryBinding.getRoot());
        this.binding = param2ItemProductCategoryBinding;
      }
      
      public final ItemProductCategoryBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/product/ProductFragment$CateAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemProductCategoryBinding;", "<init>", "(Lcom/ltwoo/estep/module/product/ProductFragment$CateAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemProductCategoryBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemProductCategoryBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemProductCategoryBinding binding;
    
    final ProductFragment.CateAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemProductCategoryBinding param1ItemProductCategoryBinding) {
      super((View)param1ItemProductCategoryBinding.getRoot());
      this.binding = param1ItemProductCategoryBinding;
    }
    
    public final ItemProductCategoryBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/product/BannerListBean;", "Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter$VH;", "Lcom/ltwoo/estep/module/product/ProductFragment;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/product/ProductFragment;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class IndexListAdapter extends BaseQuickAdapter<BannerListBean, IndexListAdapter.VH> {
    final ProductFragment this$0;
    
    public IndexListAdapter(List<BannerListBean> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(BannerListBean param1BannerListBean, IndexListAdapter param1IndexListAdapter, ProductFragment param1ProductFragment, View param1View) {
      if (param1BannerListBean.operateType == 1) {
        Intent intent = new Intent(param1IndexListAdapter.getContext(), ProductDetailActivity.class);
        intent.putExtra("productId", param1BannerListBean.productId);
        param1ProductFragment.startActivity(intent);
      } else if (param1BannerListBean.operateType == 2) {
        param1ProductFragment.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(param1BannerListBean.operateUrl)));
      } 
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, BannerListBean param1BannerListBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemProductListBinding itemProductListBinding = param1VH.getBinding();
      RequestManager requestManager = Glide.with(getContext());
      Intrinsics.checkNotNull(param1BannerListBean);
      String str = param1BannerListBean.imageUrl;
      Intrinsics.checkNotNullExpressionValue(str, "imageUrl");
      requestManager.load(ExtensionsKt.getNetImg(str)).into(itemProductListBinding.ivIndexProduct);
      ClickUtils.applySingleDebouncing(param1VH.itemView, 500L, new ProductFragment$IndexListAdapter$$ExternalSyntheticLambda0(param1BannerListBean, this, ProductFragment.this));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemProductListBinding;", "<init>", "(Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemProductListBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemProductListBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemProductListBinding binding;
      
      final ProductFragment.IndexListAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemProductListBinding param2ItemProductListBinding) {
        super((View)param2ItemProductListBinding.getRoot());
        this.binding = param2ItemProductListBinding;
      }
      
      public final ItemProductListBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemProductListBinding;", "<init>", "(Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemProductListBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemProductListBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemProductListBinding binding;
    
    final ProductFragment.IndexListAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemProductListBinding param1ItemProductListBinding) {
      super((View)param1ItemProductListBinding.getRoot());
      this.binding = param1ItemProductListBinding;
    }
    
    public final ItemProductListBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/product/ProductFragment$getIndex$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/product/ProductIndexBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ProductFragment$getIndex$1 extends RxSubscriber<ProductIndexBean> {
    final ProductFragment this$0;
    
    ProductFragment$getIndex$1(Context param1Context) {
      super(param1Context, false);
    }
    
    private static final void _onNext$lambda$1$lambda$0(ProductFragment param1ProductFragment, Object param1Object, int param1Int) {
      Intrinsics.checkNotNull(param1Object, "null cannot be cast to non-null type com.ltwoo.estep.module.product.BannerListBean");
      param1Object = param1Object;
      if (((BannerListBean)param1Object).operateType == 1) {
        Intent intent = new Intent(param1ProductFragment.requireContext(), ProductDetailActivity.class);
        intent.putExtra("productId", ((BannerListBean)param1Object).productId);
        param1ProductFragment.startActivity(intent);
      } else if (((BannerListBean)param1Object).operateType == 2) {
        param1ProductFragment.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(((BannerListBean)param1Object).operateUrl)));
      } 
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(ProductIndexBean param1ProductIndexBean) {
      if (param1ProductIndexBean != null) {
        ProductFragment productFragment = ProductFragment.this;
        if (param1ProductIndexBean.code == 200 && param1ProductIndexBean.data != null) {
          (((FragProductBinding)productFragment.getBinding()).banner.getLayoutParams()).height = (int)(((FragProductBinding)productFragment.getBinding()).banner.getWidth() / 1.56F);
          ((FragProductBinding)productFragment.getBinding()).banner.setAdapter((BannerAdapter)new ProductFragment$getIndex$1$_onNext$1$1(param1ProductIndexBean.data.firstBannerList)).addBannerLifecycleObserver((LifecycleOwner)productFragment).setIndicator((Indicator)new CircleIndicator(productFragment.requireContext())).setOnBannerListener(new ProductFragment$getIndex$1$$ExternalSyntheticLambda0(productFragment));
          RecyclerView recyclerView = ((FragProductBinding)productFragment.getBinding()).rvProductCate;
          List<ProductIndexBean.DataBean.CategoryListBean> list1 = param1ProductIndexBean.data.categoryList;
          Intrinsics.checkNotNullExpressionValue(list1, "categoryList");
          recyclerView.setAdapter((RecyclerView.Adapter)new ProductFragment.CateAdapter(list1));
          recyclerView = ((FragProductBinding)productFragment.getBinding()).rvProductList;
          List<BannerListBean> list = param1ProductIndexBean.data.secondBannerList;
          Intrinsics.checkNotNullExpressionValue(list, "secondBannerList");
          recyclerView.setAdapter((RecyclerView.Adapter)new ProductFragment.IndexListAdapter(list));
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
    
    @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\002\n\002\020\b\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J*\020\003\032\0020\0042\b\020\005\032\004\030\0010\0062\006\020\007\032\0020\0022\006\020\b\032\0020\t2\006\020\n\032\0020\tH\026¨\006\013"}, d2 = {"com/ltwoo/estep/module/product/ProductFragment$getIndex$1$_onNext$1$1", "Lcom/youth/banner/adapter/BannerImageAdapter;", "Lcom/ltwoo/estep/module/product/BannerListBean;", "onBindView", "", "holder", "Lcom/youth/banner/holder/BannerImageHolder;", "data", "position", "", "size", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class ProductFragment$getIndex$1$_onNext$1$1 extends BannerImageAdapter<BannerListBean> {
      ProductFragment$getIndex$1$_onNext$1$1(List<BannerListBean> param1List) {
        super(param1List);
      }
      
      public void onBindView(BannerImageHolder param1BannerImageHolder, BannerListBean param1BannerListBean, int param1Int1, int param1Int2) {
        Intrinsics.checkNotNullParameter(param1BannerListBean, "data");
        if (param1BannerImageHolder != null) {
          ImageView imageView = param1BannerImageHolder.imageView;
          if (imageView != null) {
            RequestManager requestManager = Glide.with((View)imageView);
            String str = param1BannerListBean.imageUrl;
            Intrinsics.checkNotNullExpressionValue(str, "imageUrl");
            requestManager.load(ExtensionsKt.getNetImg(str)).into(imageView);
          } 
        } 
      }
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\002\n\002\020\b\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J*\020\003\032\0020\0042\b\020\005\032\004\030\0010\0062\006\020\007\032\0020\0022\006\020\b\032\0020\t2\006\020\n\032\0020\tH\026¨\006\013"}, d2 = {"com/ltwoo/estep/module/product/ProductFragment$getIndex$1$_onNext$1$1", "Lcom/youth/banner/adapter/BannerImageAdapter;", "Lcom/ltwoo/estep/module/product/BannerListBean;", "onBindView", "", "holder", "Lcom/youth/banner/holder/BannerImageHolder;", "data", "position", "", "size", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ProductFragment$getIndex$1$_onNext$1$1 extends BannerImageAdapter<BannerListBean> {
    ProductFragment$getIndex$1$_onNext$1$1(List<BannerListBean> param1List) {
      super(param1List);
    }
    
    public void onBindView(BannerImageHolder param1BannerImageHolder, BannerListBean param1BannerListBean, int param1Int1, int param1Int2) {
      Intrinsics.checkNotNullParameter(param1BannerListBean, "data");
      if (param1BannerImageHolder != null) {
        ImageView imageView = param1BannerImageHolder.imageView;
        if (imageView != null) {
          RequestManager requestManager = Glide.with((View)imageView);
          String str = param1BannerListBean.imageUrl;
          Intrinsics.checkNotNullExpressionValue(str, "imageUrl");
          requestManager.load(ExtensionsKt.getNetImg(str)).into(imageView);
        } 
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\product\ProductFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */