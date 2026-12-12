package com.ltwoo.estep.module.mine.feedback;

import android.app.Activity;
import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.blankj.utilcode.util.EncodeUtils;
import com.blankj.utilcode.util.TimeUtils;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestManager;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.ActFeedbackListBinding;
import com.ltwoo.estep.databinding.ItemFeedbackBinding;
import com.ltwoo.estep.databinding.ItemPicBinding;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.utils.PreviewImageLoader;
import com.previewlibrary.GPreviewBuilder;
import com.previewlibrary.ZoomMediaLoader;
import com.previewlibrary.loader.IZoomMediaLoader;
import com.scwang.smart.refresh.layout.api.RefreshLayout;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.TypeIntrinsics;

@Metadata(d1 = {"\0002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\b\n\000\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\t\030\0002\b\022\004\022\0020\0020\001:\002\025\026B\007¢\006\004\b\003\020\004J\b\020\r\032\0020\016H\026J\b\020\017\032\0020\016H\026J\b\020\020\032\0020\016H\026J\006\020\021\032\0020\016J\006\020\022\032\0020\016J\b\020\023\032\0020\016H\002J\006\020\024\032\0020\016R\016\020\005\032\0020\006X\016¢\006\002\n\000R\036\020\007\032\022\022\004\022\0020\t0\bj\b\022\004\022\0020\t`\nX\004¢\006\002\n\000R\022\020\013\032\0060\fR\0020\000X.¢\006\002\n\000¨\006\027"}, d2 = {"Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;", "<init>", "()V", "mCurrentPage", "", "list", "Ljava/util/ArrayList;", "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;", "Lkotlin/collections/ArrayList;", "listAdapter", "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;", "initData", "", "initView", "initListener", "onRefresh", "onLoadMore", "onRefreshComplete", "feedbackList", "FeedbackListAdapter", "PicListAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class FeedbackListActivity extends BaseBindingActivity<ActFeedbackListBinding> {
  private final ArrayList<FeedbackListBean.DataBean> list = new ArrayList<>();
  
  private FeedbackListAdapter listAdapter;
  
  private int mCurrentPage = 1;
  
  private static final void initListener$lambda$0(FeedbackListActivity paramFeedbackListActivity, View paramView) {
    paramFeedbackListActivity.finish();
  }
  
  private static final void initListener$lambda$1(FeedbackListActivity paramFeedbackListActivity, RefreshLayout paramRefreshLayout) {
    Intrinsics.checkNotNullParameter(paramRefreshLayout, "it");
    paramFeedbackListActivity.onRefresh();
  }
  
  private static final void initListener$lambda$2(FeedbackListActivity paramFeedbackListActivity, RefreshLayout paramRefreshLayout) {
    Intrinsics.checkNotNullParameter(paramRefreshLayout, "it");
    paramFeedbackListActivity.onLoadMore();
  }
  
  private final void onRefreshComplete() {
    ((ActFeedbackListBinding)getBinding()).feedbackSmart.finishRefresh();
    ((ActFeedbackListBinding)getBinding()).feedbackSmart.finishLoadMore();
  }
  
  public final void feedbackList() {
    HashMap<Object, Object> hashMap = new HashMap<>();
    hashMap.put("page", String.valueOf(this.mCurrentPage));
    RetrofitManager.INSTANCE.getService().feedbackList(hashMap).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new FeedbackListActivity$feedbackList$1());
  }
  
  public void initData() {}
  
  public void initListener() {
    ((ActFeedbackListBinding)getBinding()).include8.ivBack.setOnClickListener(new FeedbackListActivity$$ExternalSyntheticLambda0(this));
    ((ActFeedbackListBinding)getBinding()).feedbackSmart.setOnRefreshListener(new FeedbackListActivity$$ExternalSyntheticLambda1(this));
    ((ActFeedbackListBinding)getBinding()).feedbackSmart.setOnLoadMoreListener(new FeedbackListActivity$$ExternalSyntheticLambda2(this));
  }
  
  public void initView() {
    ((ActFeedbackListBinding)getBinding()).include8.tvTitle.setText(getString(R.string.menu_my_feedback));
    ((ActFeedbackListBinding)getBinding()).rvFeedback.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager((Context)this));
    this.listAdapter = new FeedbackListAdapter(new ArrayList<>());
    RecyclerView recyclerView = ((ActFeedbackListBinding)getBinding()).rvFeedback;
    FeedbackListAdapter feedbackListAdapter2 = this.listAdapter;
    FeedbackListAdapter feedbackListAdapter1 = feedbackListAdapter2;
    if (feedbackListAdapter2 == null) {
      Intrinsics.throwUninitializedPropertyAccessException("listAdapter");
      feedbackListAdapter1 = null;
    } 
    recyclerView.setAdapter((RecyclerView.Adapter)feedbackListAdapter1);
    feedbackList();
  }
  
  public final void onLoadMore() {
    this.mCurrentPage++;
    feedbackList();
  }
  
  public final void onRefresh() {
    this.mCurrentPage = 1;
    this.list.clear();
    feedbackList();
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;", "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter$VH;", "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class FeedbackListAdapter extends BaseQuickAdapter<FeedbackListBean.DataBean, FeedbackListAdapter.VH> {
    final FeedbackListActivity this$0;
    
    public FeedbackListAdapter(List<FeedbackListBean.DataBean> param1List) {
      super(param1List);
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, FeedbackListBean.DataBean param1DataBean) {
      String str;
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemFeedbackBinding itemFeedbackBinding = param1VH.getBinding();
      TextView textView = itemFeedbackBinding.tvTime1;
      Intrinsics.checkNotNull(param1DataBean);
      long l1 = param1DataBean.createTime;
      long l2 = 1000L;
      textView.setText(TimeUtils.millis2String(l1 * l2, "yyyy/MM/dd HH:mm"));
      if (param1DataBean.feedbackTime != 0) {
        itemFeedbackBinding.tvTime2.setVisibility(0);
        itemFeedbackBinding.tvTime2.setText(TimeUtils.millis2String(param1DataBean.feedbackTime * l2, "yyyy/MM/dd HH:mm"));
      } else {
        itemFeedbackBinding.tvTime2.setVisibility(8);
      } 
      try {
        str = ExtensionsKt.byteToString(EncodeUtils.base64Decode(param1DataBean.content));
      } catch (Exception exception) {
        str = param1DataBean.content;
      } 
      itemFeedbackBinding.tvContent.setText("：" + str);
      itemFeedbackBinding.replyContent.setText(param1DataBean.feedbackContent);
      LinearLayoutManager linearLayoutManager = new LinearLayoutManager((Context)FeedbackListActivity.this);
      linearLayoutManager.setOrientation(0);
      itemFeedbackBinding.rvPic.setLayoutManager((RecyclerView.LayoutManager)linearLayoutManager);
      ArrayList arrayList = new ArrayList();
      List<String> list = arrayList;
      if (param1DataBean.img != null) {
        list = arrayList;
        if (!Intrinsics.areEqual(param1DataBean.img, "")) {
          String str1 = param1DataBean.img;
          Intrinsics.checkNotNullExpressionValue(str1, "img");
          list = ExtensionsKt.stringToList(str1);
          Intrinsics.checkNotNull(list, "null cannot be cast to non-null type kotlin.collections.MutableList<kotlin.String>");
          list = TypeIntrinsics.asMutableList(list);
        } 
      } 
      FeedbackListActivity.PicListAdapter picListAdapter = new FeedbackListActivity.PicListAdapter(list);
      itemFeedbackBinding.rvPic.setAdapter((RecyclerView.Adapter)picListAdapter);
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemFeedbackBinding binding;
      
      final FeedbackListActivity.FeedbackListAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemFeedbackBinding param2ItemFeedbackBinding) {
        super((View)param2ItemFeedbackBinding.getRoot());
        this.binding = param2ItemFeedbackBinding;
      }
      
      public final ItemFeedbackBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemFeedbackBinding binding;
    
    final FeedbackListActivity.FeedbackListAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemFeedbackBinding param1ItemFeedbackBinding) {
      super((View)param1ItemFeedbackBinding.getRoot());
      this.binding = param1ItemFeedbackBinding;
    }
    
    public final ItemFeedbackBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\020\016\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "", "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter$VH;", "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class PicListAdapter extends BaseQuickAdapter<String, PicListAdapter.VH> {
    final FeedbackListActivity this$0;
    
    public PicListAdapter(List<String> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(FeedbackListActivity param1FeedbackListActivity, String param1String, View param1View) {
      ZoomMediaLoader.getInstance().init((IZoomMediaLoader)new PreviewImageLoader());
      GPreviewBuilder.from((Activity)param1FeedbackListActivity).setSingleData(new PicBean(ExtensionsKt.getNetImg(param1String))).setCurrentIndex(0).setSingleFling(true).setDrag(false).setType(GPreviewBuilder.IndicatorType.Dot).start();
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, String param1String) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemPicBinding itemPicBinding = param1VH.getBinding();
      RequestManager requestManager = Glide.with((FragmentActivity)FeedbackListActivity.this);
      Intrinsics.checkNotNull(param1String);
      requestManager.load(ExtensionsKt.getNetImg(param1String)).into((ImageView)itemPicBinding.ivImage);
      param1VH.itemView.setOnClickListener(new FeedbackListActivity$PicListAdapter$$ExternalSyntheticLambda0(FeedbackListActivity.this, param1String));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemPicBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemPicBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemPicBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemPicBinding binding;
      
      final FeedbackListActivity.PicListAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemPicBinding param2ItemPicBinding) {
        super((View)param2ItemPicBinding.getRoot());
        this.binding = param2ItemPicBinding;
      }
      
      public final ItemPicBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemPicBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemPicBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemPicBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemPicBinding binding;
    
    final FeedbackListActivity.PicListAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemPicBinding param1ItemPicBinding) {
      super((View)param1ItemPicBinding.getRoot());
      this.binding = param1ItemPicBinding;
    }
    
    public final ItemPicBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/feedback/FeedbackListActivity$feedbackList$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class FeedbackListActivity$feedbackList$1 extends RxSubscriber<FeedbackListBean> {
    final FeedbackListActivity this$0;
    
    FeedbackListActivity$feedbackList$1() {
      super((Context)param1FeedbackListActivity, false);
    }
    
    protected void _onError(String param1String) {
      (FeedbackListActivity.access$getBinding(FeedbackListActivity.this)).feedbackSmart.finishRefresh(false);
    }
    
    protected void _onNext(FeedbackListBean param1FeedbackListBean) {
      if (param1FeedbackListBean != null) {
        FeedbackListActivity feedbackListActivity = FeedbackListActivity.this;
        feedbackListActivity.onRefreshComplete();
        if (param1FeedbackListBean.code == 200) {
          FeedbackListActivity.FeedbackListAdapter feedbackListAdapter;
          List<FeedbackListBean.DataBean> list = param1FeedbackListBean.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          if (!list.isEmpty()) {
            int i = feedbackListActivity.mCurrentPage;
            list = null;
            if (i == 1) {
              FeedbackListActivity.FeedbackListAdapter feedbackListAdapter1;
              feedbackListActivity.list.clear();
              feedbackListAdapter = feedbackListActivity.listAdapter;
              if (feedbackListAdapter == null) {
                Intrinsics.throwUninitializedPropertyAccessException("listAdapter");
              } else {
                feedbackListAdapter1 = feedbackListAdapter;
              } 
              feedbackListAdapter1.submitList(param1FeedbackListBean.data);
            } else {
              List<FeedbackListBean.DataBean> list1 = param1FeedbackListBean.data;
              Intrinsics.checkNotNullExpressionValue(list1, "data");
              for (FeedbackListBean.DataBean dataBean : list1) {
                FeedbackListActivity.FeedbackListAdapter feedbackListAdapter2 = ((FeedbackListActivity)feedbackListAdapter).listAdapter;
                FeedbackListActivity.FeedbackListAdapter feedbackListAdapter1 = feedbackListAdapter2;
                if (feedbackListAdapter2 == null) {
                  Intrinsics.throwUninitializedPropertyAccessException("listAdapter");
                  feedbackListAdapter1 = null;
                } 
                Intrinsics.checkNotNull(dataBean);
                feedbackListAdapter1.add(dataBean);
              } 
            } 
          } else {
            ((FeedbackListActivity)feedbackListAdapter).mCurrentPage = ((FeedbackListActivity)feedbackListAdapter).mCurrentPage - 1;
          } 
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\feedback\FeedbackListActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */