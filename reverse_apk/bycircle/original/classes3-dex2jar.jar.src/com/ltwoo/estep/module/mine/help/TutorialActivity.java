package com.ltwoo.estep.module.mine.help;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.ActTutorialBinding;
import com.ltwoo.estep.databinding.ItemTutorialBinding;
import com.ltwoo.estep.module.main.WebViewActivity;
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

@Metadata(d1 = {"\000\036\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\b\n\000\n\002\020\002\n\002\b\005\030\0002\b\022\004\022\0020\0020\001:\001\fB\007¢\006\004\b\003\020\004J\b\020\007\032\0020\bH\026J\b\020\t\032\0020\bH\026J\b\020\n\032\0020\bH\002J\b\020\013\032\0020\bH\026R\016\020\005\032\0020\006X\016¢\006\002\n\000¨\006\r"}, d2 = {"Lcom/ltwoo/estep/module/mine/help/TutorialActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActTutorialBinding;", "<init>", "()V", "productCategoryType", "", "initData", "", "initView", "getDetail", "initListener", "ItemAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class TutorialActivity extends BaseBindingActivity<ActTutorialBinding> {
  private int productCategoryType = 1;
  
  private final void getDetail() {
    RetrofitManager.INSTANCE.getService().listByCategory(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("categoryId", String.valueOf(getIntent().getIntExtra("cateId", 0))) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new TutorialActivity$getDetail$1());
  }
  
  private static final void initListener$lambda$0(TutorialActivity paramTutorialActivity, View paramView) {
    paramTutorialActivity.finish();
  }
  
  public void initData() {
    ((ActTutorialBinding)getBinding()).include.tvTitle.setText(getIntent().getStringExtra("title"));
    this.productCategoryType = getIntent().getIntExtra("type", 1);
  }
  
  public void initListener() {
    ((ActTutorialBinding)getBinding()).include.ivBack.setOnClickListener(new TutorialActivity$$ExternalSyntheticLambda0(this));
  }
  
  public void initView() {
    getDetail();
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/mine/help/ListByCategoryBean$DataBean;", "Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter$VH;", "Lcom/ltwoo/estep/module/mine/help/TutorialActivity;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/mine/help/TutorialActivity;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class ItemAdapter extends BaseQuickAdapter<ListByCategoryBean.DataBean, ItemAdapter.VH> {
    final TutorialActivity this$0;
    
    public ItemAdapter(List<ListByCategoryBean.DataBean> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(TutorialActivity param1TutorialActivity, ListByCategoryBean.DataBean param1DataBean, ItemAdapter param1ItemAdapter, View param1View) {
      int i = param1TutorialActivity.productCategoryType;
      if (i != 1) {
        if (i == 2)
          param1TutorialActivity.startActivity((new Intent(param1ItemAdapter.getContext(), WebViewActivity.class)).putExtra("title", param1DataBean.itemName).putExtra("url", param1DataBean.itemUrl)); 
      } else {
        Intent intent = new Intent("android.intent.action.VIEW");
        String str = param1DataBean.itemUrl;
        Intrinsics.checkNotNullExpressionValue(str, "itemUrl");
        intent.setData(Uri.parse(str));
        if (intent.resolveActivity(param1TutorialActivity.getPackageManager()) != null)
          param1TutorialActivity.startActivity(intent); 
      } 
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, ListByCategoryBean.DataBean param1DataBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemTutorialBinding itemTutorialBinding = param1VH.getBinding();
      TextView textView = itemTutorialBinding.itemTitle;
      Intrinsics.checkNotNull(param1DataBean);
      textView.setText(param1DataBean.itemName);
      param1Int = TutorialActivity.this.productCategoryType;
      if (param1Int != 1) {
        if (param1Int != 2) {
          itemTutorialBinding.ivPlay.setImageResource(R.drawable.ic_play);
        } else {
          itemTutorialBinding.ivPlay.setImageResource(R.drawable.ic_next);
        } 
      } else {
        itemTutorialBinding.ivPlay.setImageResource(R.drawable.ic_play);
      } 
      param1VH.itemView.setOnClickListener(new TutorialActivity$ItemAdapter$$ExternalSyntheticLambda0(TutorialActivity.this, param1DataBean, this));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemTutorialBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemTutorialBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemTutorialBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemTutorialBinding binding;
      
      final TutorialActivity.ItemAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemTutorialBinding param2ItemTutorialBinding) {
        super((View)param2ItemTutorialBinding.getRoot());
        this.binding = param2ItemTutorialBinding;
      }
      
      public final ItemTutorialBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemTutorialBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemTutorialBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemTutorialBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemTutorialBinding binding;
    
    final TutorialActivity.ItemAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemTutorialBinding param1ItemTutorialBinding) {
      super((View)param1ItemTutorialBinding.getRoot());
      this.binding = param1ItemTutorialBinding;
    }
    
    public final ItemTutorialBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/help/TutorialActivity$getDetail$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/mine/help/ListByCategoryBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class TutorialActivity$getDetail$1 extends RxSubscriber<ListByCategoryBean> {
    final TutorialActivity this$0;
    
    TutorialActivity$getDetail$1() {
      super((Context)param1TutorialActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(ListByCategoryBean param1ListByCategoryBean) {
      if (param1ListByCategoryBean != null) {
        TutorialActivity tutorialActivity = TutorialActivity.this;
        if (param1ListByCategoryBean.code == 200 && param1ListByCategoryBean.data != null) {
          RecyclerView recyclerView = (TutorialActivity.access$getBinding(tutorialActivity)).rvList;
          List<ListByCategoryBean.DataBean> list = param1ListByCategoryBean.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          recyclerView.setAdapter((RecyclerView.Adapter)new TutorialActivity.ItemAdapter(list));
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\help\TutorialActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */