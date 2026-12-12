package com.ltwoo.estep.module.product;

import android.content.Context;
import android.content.Intent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestManager;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.FragProductListBinding;
import com.ltwoo.estep.databinding.ItemProductBinding;
import com.ltwoo.estep.utils.ExtensionsKt;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000,\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020\b\n\002\b\005\n\002\020\002\n\002\b\005\n\002\030\002\n\000\n\002\030\002\n\002\b\002\030\0002\b\022\004\022\0020\0020\001:\001\023B\017\022\006\020\003\032\0020\004¢\006\004\b\005\020\006J\b\020\t\032\0020\nH\026J\b\020\013\032\0020\nH\026J\b\020\f\032\0020\nH\026J\b\020\r\032\0020\nH\002J\032\020\016\032\0020\0022\006\020\017\032\0020\0202\b\020\021\032\004\030\0010\022H\024R\021\020\003\032\0020\004¢\006\b\n\000\032\004\b\007\020\b¨\006\024"}, d2 = {"Lcom/ltwoo/estep/module/product/ProductListFragment;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/FragProductListBinding;", "productCategoryId", "", "<init>", "(I)V", "getProductCategoryId", "()I", "initView", "", "initListener", "lazyLoad", "getList", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "ProductListAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class ProductListFragment extends BaseBindingFragment<FragProductListBinding> {
  private final int productCategoryId;
  
  public ProductListFragment(int paramInt) {
    this.productCategoryId = paramInt;
  }
  
  private final void getList() {
    RetrofitManager.INSTANCE.getService().getProductList(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("productCategoryId", String.valueOf(this.productCategoryId)) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new ProductListFragment$getList$1(requireContext()));
  }
  
  public final int getProductCategoryId() {
    return this.productCategoryId;
  }
  
  public void initListener() {}
  
  public void initView() {
    getList();
  }
  
  public void lazyLoad() {}
  
  protected FragProductListBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    FragProductListBinding fragProductListBinding = FragProductListBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(fragProductListBinding, "inflate(...)");
    return fragProductListBinding;
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/product/ProductsListBean$DataBean;", "Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter$VH;", "Lcom/ltwoo/estep/module/product/ProductListFragment;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/product/ProductListFragment;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class ProductListAdapter extends BaseQuickAdapter<ProductsListBean.DataBean, ProductListAdapter.VH> {
    final ProductListFragment this$0;
    
    public ProductListAdapter(List<ProductsListBean.DataBean> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(ProductListFragment param1ProductListFragment, ProductsListBean.DataBean param1DataBean, View param1View) {
      param1ProductListFragment.startActivity((new Intent(param1ProductListFragment.requireContext(), ProductDetailActivity.class)).putExtra("productId", param1DataBean.id));
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, ProductsListBean.DataBean param1DataBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemProductBinding itemProductBinding = param1VH.getBinding();
      TextView textView = itemProductBinding.tvProduct;
      if (param1DataBean != null) {
        String str = param1DataBean.productName;
        if (str != null) {
          textView.setText(str);
          RequestManager requestManager1 = Glide.with(ProductListFragment.this.requireContext());
          Intrinsics.checkNotNull(param1DataBean);
          str2 = param1DataBean.imageUrl;
          Intrinsics.checkNotNullExpressionValue(str2, "imageUrl");
          requestManager1.load(ExtensionsKt.getNetImg(str2)).into(itemProductBinding.ivProduct);
          itemProductBinding.getRoot().setOnClickListener(new ProductListFragment$ProductListAdapter$$ExternalSyntheticLambda0(ProductListFragment.this, param1DataBean));
          return;
        } 
      } 
      String str1 = "";
      str2.setText(str1);
      RequestManager requestManager = Glide.with(ProductListFragment.this.requireContext());
      Intrinsics.checkNotNull(param1DataBean);
      String str2 = param1DataBean.imageUrl;
      Intrinsics.checkNotNullExpressionValue(str2, "imageUrl");
      requestManager.load(ExtensionsKt.getNetImg(str2)).into(itemProductBinding.ivProduct);
      itemProductBinding.getRoot().setOnClickListener(new ProductListFragment$ProductListAdapter$$ExternalSyntheticLambda0(ProductListFragment.this, param1DataBean));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemProductBinding;", "<init>", "(Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemProductBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemProductBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemProductBinding binding;
      
      final ProductListFragment.ProductListAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemProductBinding param2ItemProductBinding) {
        super((View)param2ItemProductBinding.getRoot());
        this.binding = param2ItemProductBinding;
      }
      
      public final ItemProductBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemProductBinding;", "<init>", "(Lcom/ltwoo/estep/module/product/ProductListFragment$ProductListAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemProductBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemProductBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemProductBinding binding;
    
    final ProductListFragment.ProductListAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemProductBinding param1ItemProductBinding) {
      super((View)param1ItemProductBinding.getRoot());
      this.binding = param1ItemProductBinding;
    }
    
    public final ItemProductBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/product/ProductListFragment$getList$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/product/ProductsListBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ProductListFragment$getList$1 extends RxSubscriber<ProductsListBean> {
    final ProductListFragment this$0;
    
    ProductListFragment$getList$1(Context param1Context) {
      super(param1Context, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(ProductsListBean param1ProductsListBean) {
      if (param1ProductsListBean != null) {
        ProductListFragment productListFragment = ProductListFragment.this;
        if (param1ProductsListBean.code == 200) {
          List<ProductsListBean.DataBean> list = param1ProductsListBean.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          if (!list.isEmpty()) {
            RecyclerView recyclerView = ((FragProductListBinding)productListFragment.getBinding()).rvProduct;
            List<ProductsListBean.DataBean> list1 = param1ProductsListBean.data;
            Intrinsics.checkNotNullExpressionValue(list1, "data");
            recyclerView.setAdapter((RecyclerView.Adapter)new ProductListFragment.ProductListAdapter(list1));
          } 
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\product\ProductListFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */