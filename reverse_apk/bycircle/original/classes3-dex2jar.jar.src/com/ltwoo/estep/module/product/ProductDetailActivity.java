package com.ltwoo.estep.module.product;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.core.view.WindowCompat;
import androidx.core.view.WindowInsetsControllerCompat;
import androidx.fragment.app.FragmentActivity;
import androidx.recyclerview.widget.RecyclerView;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestManager;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.ActProductDetailBinding;
import com.ltwoo.estep.databinding.ItemProductDetailSpecBinding;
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

@Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\005\030\0002\b\022\004\022\0020\0020\001:\001\nB\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\026J\b\020\007\032\0020\006H\026J\b\020\b\032\0020\006H\026J\b\020\t\032\0020\006H\002¨\006\013"}, d2 = {"Lcom/ltwoo/estep/module/product/ProductDetailActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActProductDetailBinding;", "<init>", "()V", "initData", "", "initView", "initListener", "getDetail", "SpecAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class ProductDetailActivity extends BaseBindingActivity<ActProductDetailBinding> {
  private final void getDetail() {
    RetrofitManager.INSTANCE.getService().getProductDetail(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("id", String.valueOf(getIntent().getIntExtra("productId", 0))) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new ProductDetailActivity$getDetail$1());
  }
  
  private static final void initListener$lambda$0(ProductDetailActivity paramProductDetailActivity, View paramView) {
    paramProductDetailActivity.finish();
  }
  
  public void initData() {
    WindowInsetsControllerCompat windowInsetsControllerCompat = WindowCompat.getInsetsController(getWindow(), getWindow().getDecorView());
    Intrinsics.checkNotNullExpressionValue(windowInsetsControllerCompat, "getInsetsController(...)");
    windowInsetsControllerCompat.setAppearanceLightStatusBars(true);
    getWindow().setStatusBarColor(getColor(R.color.productPrimary));
    windowInsetsControllerCompat.setAppearanceLightNavigationBars(true);
  }
  
  public void initListener() {
    ((ActProductDetailBinding)getBinding()).top.ivBack.setOnClickListener(new ProductDetailActivity$$ExternalSyntheticLambda0(this));
  }
  
  public void initView() {
    getDetail();
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/product/ProductDetailBean$DataBean$SpecificationListBean;", "Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter$VH;", "Lcom/ltwoo/estep/module/product/ProductDetailActivity;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/product/ProductDetailActivity;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class SpecAdapter extends BaseQuickAdapter<ProductDetailBean.DataBean.SpecificationListBean, SpecAdapter.VH> {
    final ProductDetailActivity this$0;
    
    public SpecAdapter(List<ProductDetailBean.DataBean.SpecificationListBean> param1List) {
      super(param1List);
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, ProductDetailBean.DataBean.SpecificationListBean param1SpecificationListBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemProductDetailSpecBinding itemProductDetailSpecBinding = param1VH.getBinding();
      TextView textView = itemProductDetailSpecBinding.specTitle;
      Intrinsics.checkNotNull(param1SpecificationListBean);
      textView.setText(param1SpecificationListBean.key);
      itemProductDetailSpecBinding.specValue.setText(param1SpecificationListBean.value);
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemProductDetailSpecBinding;", "<init>", "(Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemProductDetailSpecBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemProductDetailSpecBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemProductDetailSpecBinding binding;
      
      final ProductDetailActivity.SpecAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemProductDetailSpecBinding param2ItemProductDetailSpecBinding) {
        super((View)param2ItemProductDetailSpecBinding.getRoot());
        this.binding = param2ItemProductDetailSpecBinding;
      }
      
      public final ItemProductDetailSpecBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemProductDetailSpecBinding;", "<init>", "(Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemProductDetailSpecBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemProductDetailSpecBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemProductDetailSpecBinding binding;
    
    final ProductDetailActivity.SpecAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemProductDetailSpecBinding param1ItemProductDetailSpecBinding) {
      super((View)param1ItemProductDetailSpecBinding.getRoot());
      this.binding = param1ItemProductDetailSpecBinding;
    }
    
    public final ItemProductDetailSpecBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/product/ProductDetailActivity$getDetail$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/product/ProductDetailBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ProductDetailActivity$getDetail$1 extends RxSubscriber<ProductDetailBean> {
    final ProductDetailActivity this$0;
    
    ProductDetailActivity$getDetail$1() {
      super((Context)param1ProductDetailActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(ProductDetailBean param1ProductDetailBean) {
      if (param1ProductDetailBean != null) {
        ProductDetailActivity productDetailActivity = ProductDetailActivity.this;
        if (param1ProductDetailBean.code == 200 && param1ProductDetailBean.data != null) {
          RequestManager requestManager = Glide.with((FragmentActivity)productDetailActivity);
          String str = param1ProductDetailBean.data.imageUrl;
          Intrinsics.checkNotNullExpressionValue(str, "imageUrl");
          requestManager.load(ExtensionsKt.getNetImg(str)).into((ProductDetailActivity.access$getBinding(productDetailActivity)).productDetailImg);
          (ProductDetailActivity.access$getBinding(productDetailActivity)).productDetailTitle.setText(param1ProductDetailBean.data.productName);
          RecyclerView recyclerView = (ProductDetailActivity.access$getBinding(productDetailActivity)).rvSpec;
          List<ProductDetailBean.DataBean.SpecificationListBean> list = param1ProductDetailBean.data.specificationList;
          Intrinsics.checkNotNullExpressionValue(list, "specificationList");
          recyclerView.setAdapter((RecyclerView.Adapter)new ProductDetailActivity.SpecAdapter(list));
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\product\ProductDetailActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */