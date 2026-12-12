package com.ltwoo.estep.module.mine.help;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.ActTroubleshootingBinding;
import com.ltwoo.estep.databinding.ItemFaqBinding;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

@Metadata(d1 = {"\000 \n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\016\n\002\b\004\030\0002\b\022\004\022\0020\0020\001:\001\fB\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\026J\020\020\007\032\0020\0062\006\020\b\032\0020\tH\002J\b\020\n\032\0020\006H\026J\b\020\013\032\0020\006H\026¨\006\r"}, d2 = {"Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;", "<init>", "()V", "initData", "", "getList", "keyword", "", "initView", "initListener", "FaqAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class TroubleshootingActivity extends BaseBindingActivity<ActTroubleshootingBinding> {
  private final void getList(String paramString) {
    RetrofitManager.INSTANCE.getService().faqSearch(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("keyword", paramString) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new TroubleshootingActivity$getList$1());
  }
  
  private static final void initListener$lambda$0(TroubleshootingActivity paramTroubleshootingActivity, View paramView) {
    paramTroubleshootingActivity.getList(((ActTroubleshootingBinding)paramTroubleshootingActivity.getBinding()).etContent.getText().toString());
  }
  
  private static final void initListener$lambda$1(TroubleshootingActivity paramTroubleshootingActivity, View paramView) {
    paramTroubleshootingActivity.finish();
  }
  
  public void initData() {
    ((ActTroubleshootingBinding)getBinding()).include.tvTitle.setText(getIntent().getStringExtra("title"));
    getList("");
  }
  
  public void initListener() {
    ((ActTroubleshootingBinding)getBinding()).tvSearch.setOnClickListener(new TroubleshootingActivity$$ExternalSyntheticLambda0(this));
    ((ActTroubleshootingBinding)getBinding()).include.ivBack.setOnClickListener(new TroubleshootingActivity$$ExternalSyntheticLambda1(this));
  }
  
  public void initView() {}
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;", "Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter$VH;", "Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class FaqAdapter extends BaseQuickAdapter<FaqSearchListBean.DataBean, FaqAdapter.VH> {
    final TroubleshootingActivity this$0;
    
    public FaqAdapter(List<FaqSearchListBean.DataBean> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(FaqSearchListBean.DataBean param1DataBean, FaqAdapter param1FaqAdapter, int param1Int, View param1View) {
      param1DataBean.isShow ^= 0x1;
      param1FaqAdapter.notifyItemChanged(param1Int);
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, FaqSearchListBean.DataBean param1DataBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemFaqBinding itemFaqBinding = param1VH.getBinding();
      TextView textView2 = itemFaqBinding.tvQuestion;
      Intrinsics.checkNotNull(param1DataBean);
      String str1 = param1DataBean.question;
      textView2.setText((param1Int + 1) + ". " + str1);
      TextView textView1 = itemFaqBinding.tvAnswer;
      String str2 = param1DataBean.answer;
      Intrinsics.checkNotNullExpressionValue(str2, "answer");
      textView1.setText(StringsKt.replace$default(str2, "<br/>", "\n", false, 4, null));
      if (param1DataBean.isShow) {
        itemFaqBinding.tvAnswer.setVisibility(0);
      } else {
        itemFaqBinding.tvAnswer.setVisibility(8);
      } 
      param1VH.itemView.setOnClickListener(new TroubleshootingActivity$FaqAdapter$$ExternalSyntheticLambda0(param1DataBean, this, param1Int));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemFaqBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemFaqBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemFaqBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemFaqBinding binding;
      
      final TroubleshootingActivity.FaqAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemFaqBinding param2ItemFaqBinding) {
        super((View)param2ItemFaqBinding.getRoot());
        this.binding = param2ItemFaqBinding;
      }
      
      public final ItemFaqBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemFaqBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/help/TroubleshootingActivity$FaqAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemFaqBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemFaqBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemFaqBinding binding;
    
    final TroubleshootingActivity.FaqAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemFaqBinding param1ItemFaqBinding) {
      super((View)param1ItemFaqBinding.getRoot());
      this.binding = param1ItemFaqBinding;
    }
    
    public final ItemFaqBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/help/TroubleshootingActivity$getList$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class TroubleshootingActivity$getList$1 extends RxSubscriber<FaqSearchListBean> {
    final TroubleshootingActivity this$0;
    
    TroubleshootingActivity$getList$1() {
      super((Context)param1TroubleshootingActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(FaqSearchListBean param1FaqSearchListBean) {
      if (param1FaqSearchListBean != null) {
        TroubleshootingActivity troubleshootingActivity = TroubleshootingActivity.this;
        if (param1FaqSearchListBean.code == 200 && param1FaqSearchListBean.data != null) {
          RecyclerView recyclerView = (TroubleshootingActivity.access$getBinding(troubleshootingActivity)).rvList;
          List<FaqSearchListBean.DataBean> list = param1FaqSearchListBean.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          recyclerView.setAdapter((RecyclerView.Adapter)new TroubleshootingActivity.FaqAdapter(CollectionsKt.toMutableList(list)));
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\help\TroubleshootingActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */