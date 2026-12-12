package com.ltwoo.estep.module.community.post_list;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.FragPostListBinding;
import com.scwang.smart.refresh.layout.api.RefreshLayout;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.HashMap;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\0004\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020\016\n\002\b\003\n\002\020\b\n\002\b\003\n\002\020\002\n\002\b\004\n\002\030\002\n\000\n\002\030\002\n\002\b\002\030\0002\b\022\004\022\0020\0020\001B\021\022\b\b\002\020\003\032\0020\004¢\006\004\b\005\020\006J\b\020\013\032\0020\fH\026J\b\020\r\032\0020\fH\026J\b\020\016\032\0020\fH\026J\032\020\017\032\0020\0022\006\020\020\032\0020\0212\b\020\022\032\004\030\0010\023H\024J\b\020\024\032\0020\fH\002R\016\020\007\032\0020\bXD¢\006\002\n\000R\016\020\t\032\0020\bX\016¢\006\002\n\000R\016\020\n\032\0020\004X\016¢\006\002\n\000¨\006\025"}, d2 = {"Lcom/ltwoo/estep/module/community/post_list/PostListFragment;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/FragPostListBinding;", "postListType", "", "<init>", "(Ljava/lang/String;)V", "pageSize", "", "page", "listType", "initView", "", "initListener", "lazyLoad", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "getPostList", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class PostListFragment extends BaseBindingFragment<FragPostListBinding> {
  private String listType;
  
  private int page = 1;
  
  private final int pageSize = 1;
  
  public PostListFragment() {
    this((String)null, 1, (DefaultConstructorMarker)null);
  }
  
  public PostListFragment(String paramString) {
    this.listType = paramString;
  }
  
  private final void getPostList() {
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    HashMap<Object, Object> hashMap2 = hashMap1;
    hashMap2.put("type", this.listType);
    hashMap2.put("page", String.valueOf(this.page));
    hashMap2.put("pageSize", String.valueOf(this.pageSize));
    RetrofitManager.INSTANCE.getService().postsListIndex(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new PostListFragment$getPostList$1(requireContext()));
  }
  
  private static final void initListener$lambda$0(PostListFragment paramPostListFragment, RefreshLayout paramRefreshLayout) {
    Intrinsics.checkNotNullParameter(paramRefreshLayout, "it");
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN) {
      paramPostListFragment.page = 1;
      paramPostListFragment.getPostList();
    } 
  }
  
  private static final void initListener$lambda$1(PostListFragment paramPostListFragment, RefreshLayout paramRefreshLayout) {
    Intrinsics.checkNotNullParameter(paramRefreshLayout, "it");
    if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN) {
      paramPostListFragment.page++;
      paramPostListFragment.getPostList();
    } 
  }
  
  public void initListener() {
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((FragPostListBinding)viewBinding).postSrl.setOnRefreshListener(new PostListFragment$$ExternalSyntheticLambda0(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((FragPostListBinding)viewBinding).postSrl.setOnLoadMoreListener(new PostListFragment$$ExternalSyntheticLambda1(this));
  }
  
  public void initView() {
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((FragPostListBinding)viewBinding).rvCommunity.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager(requireContext()));
    getPostList();
  }
  
  public void lazyLoad() {}
  
  protected FragPostListBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    FragPostListBinding fragPostListBinding = FragPostListBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(fragPostListBinding, "inflate(...)");
    return fragPostListBinding;
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/community/post_list/PostListFragment$getPostList$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/community/post_list/PostsListIndexBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class PostListFragment$getPostList$1 extends RxSubscriber<PostsListIndexBean> {
    final PostListFragment this$0;
    
    PostListFragment$getPostList$1(Context param1Context) {
      super(param1Context, false);
    }
    
    protected void _onError(String param1String) {
      ViewBinding viewBinding = PostListFragment.this.getBinding();
      Intrinsics.checkNotNull(viewBinding);
      ((FragPostListBinding)viewBinding).postSrl.finishRefresh(false);
    }
    
    protected void _onNext(PostsListIndexBean param1PostsListIndexBean) {
      if (param1PostsListIndexBean != null) {
        PostListFragment postListFragment = PostListFragment.this;
        ViewBinding viewBinding = postListFragment.getBinding();
        Intrinsics.checkNotNull(viewBinding);
        ((FragPostListBinding)viewBinding).postSrl.finishRefresh();
        viewBinding = postListFragment.getBinding();
        Intrinsics.checkNotNull(viewBinding);
        ((FragPostListBinding)viewBinding).postSrl.finishLoadMore();
        if (param1PostsListIndexBean.code == 200) {
          List<PostsListIndexBean.DataBean> list = param1PostsListIndexBean.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          if (!list.isEmpty()) {
            if (postListFragment.page != 1) {
              List<PostsListIndexBean.DataBean> list1 = param1PostsListIndexBean.data;
              Intrinsics.checkNotNullExpressionValue(list1, "data");
              for (PostsListIndexBean.DataBean dataBean : list1);
            } 
          } else {
            ((PostListFragment)dataBean).page = ((PostListFragment)dataBean).page - 1;
          } 
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\community\post_list\PostListFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */