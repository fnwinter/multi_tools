package com.ltwoo.estep.module.product;

import android.content.Context;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import androidx.core.view.WindowCompat;
import androidx.core.view.WindowInsetsControllerCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentStatePagerAdapter;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;
import com.angcyo.tablayout.DslTabLayout;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.ActProductListBinding;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000&\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\002\n\002\030\002\n\000\n\002\020\013\n\002\b\004\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\026J\026\020\007\032\0020\0062\006\020\b\032\0020\t2\006\020\n\032\0020\013J\b\020\f\032\0020\006H\026J\b\020\r\032\0020\006H\026J\b\020\016\032\0020\006H\002¨\006\017"}, d2 = {"Lcom/ltwoo/estep/module/product/ProductListActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActProductListBinding;", "<init>", "()V", "initData", "", "updateTabView", "tab", "Landroid/view/View;", "isSelected", "", "initView", "initListener", "getCate", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class ProductListActivity extends BaseBindingActivity<ActProductListBinding> {
  private final void getCate() {
    RetrofitManager.INSTANCE.getService().getCategoriesByCondition(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("pId", String.valueOf(getIntent().getIntExtra("cateId", 0))) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new ProductListActivity$getCate$1());
  }
  
  private static final void initListener$lambda$0(ProductListActivity paramProductListActivity, View paramView) {
    paramProductListActivity.finish();
  }
  
  private static final Unit initListener$lambda$3(ProductListActivity paramProductListActivity, int paramInt1, int paramInt2, boolean paramBoolean1, boolean paramBoolean2) {
    if (paramInt1 != -1) {
      ((ActProductListBinding)paramProductListActivity.getBinding()).productVp.setCurrentItem(paramInt2);
      View view = ((ActProductListBinding)paramProductListActivity.getBinding()).tabLayout.getChildAt(paramInt1);
      if (view != null)
        paramProductListActivity.updateTabView(view, false); 
      view = ((ActProductListBinding)paramProductListActivity.getBinding()).tabLayout.getCurrentItemView();
      if (view != null)
        paramProductListActivity.updateTabView(view, true); 
    } 
    return Unit.INSTANCE;
  }
  
  public void initData() {
    WindowInsetsControllerCompat windowInsetsControllerCompat = WindowCompat.getInsetsController(getWindow(), getWindow().getDecorView());
    Intrinsics.checkNotNullExpressionValue(windowInsetsControllerCompat, "getInsetsController(...)");
    windowInsetsControllerCompat.setAppearanceLightStatusBars(true);
    getWindow().setStatusBarColor(getColor(R.color.productPrimary));
    windowInsetsControllerCompat.setAppearanceLightNavigationBars(true);
    ((ActProductListBinding)getBinding()).top.tvTitle.setText(getIntent().getStringExtra("title"));
  }
  
  public void initListener() {
    ((ActProductListBinding)getBinding()).top.ivBack.setOnClickListener(new ProductListActivity$$ExternalSyntheticLambda0(this));
    DslTabLayout.observeIndexChange$default(((ActProductListBinding)getBinding()).tabLayout, null, new ProductListActivity$$ExternalSyntheticLambda1(this), 1, null);
    ((ActProductListBinding)getBinding()).productVp.addOnPageChangeListener(new ProductListActivity$initListener$3());
  }
  
  public void initView() {
    getCate();
  }
  
  public final void updateTabView(View paramView, boolean paramBoolean) {
    TextView textView;
    Intrinsics.checkNotNullParameter(paramView, "tab");
    LinearLayout linearLayout = (LinearLayout)paramView.findViewById(R.id.ll);
    if (paramBoolean) {
      TextView textView1 = (TextView)paramView.findViewById(R.id.content_1);
      if (textView1 != null)
        textView1.setTextColor(ContextCompat.getColor((Context)this, R.color.white)); 
      textView = (TextView)paramView.findViewById(R.id.content_2);
      if (textView != null)
        textView.setTextColor(ContextCompat.getColor((Context)this, R.color.white)); 
      Intrinsics.checkNotNull(linearLayout);
      linearLayout.setBackgroundResource(R.drawable.product_type_shape_black);
    } else {
      TextView textView1 = (TextView)textView.findViewById(R.id.content_1);
      if (textView1 != null)
        textView1.setTextColor(ContextCompat.getColor((Context)this, R.color.black)); 
      textView = (TextView)textView.findViewById(R.id.content_2);
      if (textView != null)
        textView.setTextColor(ContextCompat.getColor((Context)this, R.color.black)); 
      Intrinsics.checkNotNull(linearLayout);
      linearLayout.setBackgroundResource(R.drawable.product_type_shape_gery);
    } 
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/product/ProductListActivity$getCate$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/product/CategoriesByConditionBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ProductListActivity$getCate$1 extends RxSubscriber<CategoriesByConditionBean> {
    final ProductListActivity this$0;
    
    ProductListActivity$getCate$1() {
      super((Context)param1ProductListActivity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(CategoriesByConditionBean param1CategoriesByConditionBean) {
      if (param1CategoriesByConditionBean != null) {
        ProductListActivity productListActivity = ProductListActivity.this;
        if (param1CategoriesByConditionBean.code == 200) {
          List<CategoriesByConditionBean.DataBean> list = param1CategoriesByConditionBean.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          if (!list.isEmpty()) {
            list = new ArrayList<>();
            List<CategoriesByConditionBean.DataBean> list1 = param1CategoriesByConditionBean.data;
            Intrinsics.checkNotNullExpressionValue(list1, "data");
            for (CategoriesByConditionBean.DataBean dataBean : list1) {
              View view1 = productListActivity.getLayoutInflater().inflate(R.layout.item_product_type, null);
              TextView textView = (TextView)view1.findViewById(R.id.content_1);
              if (textView != null)
                textView.setText(dataBean.categoryName); 
              textView = (TextView)view1.findViewById(R.id.content_2);
              if (textView != null)
                textView.setText(dataBean.speedClass); 
              (ProductListActivity.access$getBinding(productListActivity)).tabLayout.addView(view1);
              list.add(new ProductListFragment(dataBean.id));
            } 
            (ProductListActivity.access$getBinding(productListActivity)).productVp.setAdapter((PagerAdapter)new ProductListActivity$getCate$1$_onNext$1$2((List)list, productListActivity.getSupportFragmentManager()));
            View view = (ProductListActivity.access$getBinding(productListActivity)).tabLayout.getChildAt(0);
            if (view != null)
              productListActivity.updateTabView(view, true); 
          } 
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
    
    @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\005H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/product/ProductListActivity$getCate$1$_onNext$1$2", "Landroidx/fragment/app/FragmentStatePagerAdapter;", "getItem", "Landroidx/fragment/app/Fragment;", "position", "", "getCount", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class ProductListActivity$getCate$1$_onNext$1$2 extends FragmentStatePagerAdapter {
      final List<ProductListFragment> $fragmentList;
      
      ProductListActivity$getCate$1$_onNext$1$2(List<ProductListFragment> param1List, FragmentManager param1FragmentManager) {
        super(param1FragmentManager);
      }
      
      public int getCount() {
        return this.$fragmentList.size();
      }
      
      public Fragment getItem(int param1Int) {
        return (Fragment)this.$fragmentList.get(param1Int);
      }
    }
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\005H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/product/ProductListActivity$getCate$1$_onNext$1$2", "Landroidx/fragment/app/FragmentStatePagerAdapter;", "getItem", "Landroidx/fragment/app/Fragment;", "position", "", "getCount", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ProductListActivity$getCate$1$_onNext$1$2 extends FragmentStatePagerAdapter {
    final List<ProductListFragment> $fragmentList;
    
    ProductListActivity$getCate$1$_onNext$1$2(List<ProductListFragment> param1List, FragmentManager param1FragmentManager) {
      super(param1FragmentManager);
    }
    
    public int getCount() {
      return this.$fragmentList.size();
    }
    
    public Fragment getItem(int param1Int) {
      return (Fragment)this.$fragmentList.get(param1Int);
    }
  }
  
  @Metadata(d1 = {"\000\037\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\000\n\002\020\007\n\002\b\005*\001\000\b\n\030\0002\0020\001J \020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0072\006\020\b\032\0020\005H\026J\020\020\t\032\0020\0032\006\020\004\032\0020\005H\026J\020\020\n\032\0020\0032\006\020\013\032\0020\005H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/product/ProductListActivity$initListener$3", "Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;", "onPageScrolled", "", "position", "", "positionOffset", "", "positionOffsetPixels", "onPageSelected", "onPageScrollStateChanged", "state", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ProductListActivity$initListener$3 implements ViewPager.OnPageChangeListener {
    final ProductListActivity this$0;
    
    public void onPageScrollStateChanged(int param1Int) {}
    
    public void onPageScrolled(int param1Int1, float param1Float, int param1Int2) {}
    
    public void onPageSelected(int param1Int) {
      (ProductListActivity.access$getBinding(ProductListActivity.this)).tabLayout.onPageSelected(param1Int);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\product\ProductListActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */