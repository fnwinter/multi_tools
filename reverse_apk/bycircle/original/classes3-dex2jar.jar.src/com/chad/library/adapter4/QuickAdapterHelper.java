package com.chad.library.adapter4;

import androidx.recyclerview.widget.ConcatAdapter;
import androidx.recyclerview.widget.RecyclerView;
import com.chad.library.adapter4.loadState.LoadState;
import com.chad.library.adapter4.loadState.leading.DefaultLeadingLoadStateAdapter;
import com.chad.library.adapter4.loadState.leading.LeadingLoadStateAdapter;
import com.chad.library.adapter4.loadState.trailing.DefaultTrailingLoadStateAdapter;
import com.chad.library.adapter4.loadState.trailing.TrailingLoadStateAdapter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000X\n\002\030\002\n\002\020\000\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\003\n\002\020 \n\002\b\007\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\t\n\002\030\002\n\002\030\002\n\002\b\b\n\002\020\b\n\002\b\006\030\0002\0020\001:\0014B;\b\002\022\016\020\002\032\n\022\002\b\003\022\002\b\0030\003\022\f\020\004\032\b\022\002\b\003\030\0010\005\022\f\020\006\032\b\022\002\b\003\030\0010\007\022\006\020\b\032\0020\t¢\006\002\020\nJ\026\020-\032\0020\0002\016\020\013\032\n\022\002\b\003\022\002\b\0030\003J\036\020-\032\0020\0002\006\020.\032\0020/2\016\020\013\032\n\022\002\b\003\022\002\b\0030\003J\026\0200\032\0020\0002\016\020\013\032\n\022\002\b\003\022\002\b\0030\003J\036\0200\032\0020\0002\006\020.\032\0020/2\016\020\013\032\n\022\002\b\003\022\002\b\0030\003J\006\0201\032\0020\000J\006\0202\032\0020\000J\026\0203\032\0020\0002\016\020\013\032\n\022\002\b\003\022\002\b\0030\003R\021\020\013\032\0020\f8F¢\006\006\032\004\b\r\020\016R\037\020\017\032\020\022\f\022\n\022\002\b\003\022\002\b\0030\0030\0208F¢\006\006\032\004\b\021\020\022R\037\020\023\032\020\022\f\022\n\022\002\b\003\022\002\b\0030\0030\0208F¢\006\006\032\004\b\024\020\022R\031\020\002\032\n\022\002\b\003\022\002\b\0030\003¢\006\b\n\000\032\004\b\025\020\026R\020\020\027\032\004\030\0010\030X\016¢\006\002\n\000R\020\020\031\032\004\030\0010\030X\016¢\006\002\n\000R$\020\034\032\0020\0332\006\020\032\032\0020\0338F@FX\016¢\006\f\032\004\b\035\020\036\"\004\b\037\020 R\027\020\004\032\b\022\002\b\003\030\0010\005¢\006\b\n\000\032\004\b!\020\"R\016\020#\032\0020\fX\004¢\006\002\n\000R.\020$\032\"\022\f\022\n\022\002\b\003\022\002\b\0030\0030%j\020\022\f\022\n\022\002\b\003\022\002\b\0030\003`&X\004¢\006\002\n\000R.\020'\032\"\022\f\022\n\022\002\b\003\022\002\b\0030\0030%j\020\022\f\022\n\022\002\b\003\022\002\b\0030\003`&X\004¢\006\002\n\000R$\020(\032\0020\0332\006\020\032\032\0020\0338F@FX\016¢\006\f\032\004\b)\020\036\"\004\b*\020 R\027\020\006\032\b\022\002\b\003\030\0010\007¢\006\b\n\000\032\004\b+\020,¨\0065"}, d2 = {"Lcom/chad/library/adapter4/QuickAdapterHelper;", "", "contentAdapter", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "leadingLoadStateAdapter", "Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;", "trailingLoadStateAdapter", "Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;", "config", "Landroidx/recyclerview/widget/ConcatAdapter$Config;", "(Lcom/chad/library/adapter4/BaseQuickAdapter;Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;Landroidx/recyclerview/widget/ConcatAdapter$Config;)V", "adapter", "Landroidx/recyclerview/widget/ConcatAdapter;", "getAdapter", "()Landroidx/recyclerview/widget/ConcatAdapter;", "afterAdapterList", "", "getAfterAdapterList", "()Ljava/util/List;", "beforeAdapterList", "getBeforeAdapterList", "getContentAdapter", "()Lcom/chad/library/adapter4/BaseQuickAdapter;", "firstAdapterOnViewAttachChangeListener", "Lcom/chad/library/adapter4/BaseQuickAdapter$OnViewAttachStateChangeListener;", "lastAdapterOnViewAttachChangeListener", "value", "Lcom/chad/library/adapter4/loadState/LoadState;", "leadingLoadState", "getLeadingLoadState", "()Lcom/chad/library/adapter4/loadState/LoadState;", "setLeadingLoadState", "(Lcom/chad/library/adapter4/loadState/LoadState;)V", "getLeadingLoadStateAdapter", "()Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;", "mAdapter", "mAfterList", "Ljava/util/ArrayList;", "Lkotlin/collections/ArrayList;", "mBeforeList", "trailingLoadState", "getTrailingLoadState", "setTrailingLoadState", "getTrailingLoadStateAdapter", "()Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;", "addAfterAdapter", "index", "", "addBeforeAdapter", "clearAfterAdapters", "clearBeforeAdapters", "removeAdapter", "Builder", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class QuickAdapterHelper {
  private final BaseQuickAdapter<?, ?> contentAdapter;
  
  private BaseQuickAdapter.OnViewAttachStateChangeListener firstAdapterOnViewAttachChangeListener;
  
  private BaseQuickAdapter.OnViewAttachStateChangeListener lastAdapterOnViewAttachChangeListener;
  
  private final LeadingLoadStateAdapter<?> leadingLoadStateAdapter;
  
  private final ConcatAdapter mAdapter;
  
  private final ArrayList<BaseQuickAdapter<?, ?>> mAfterList;
  
  private final ArrayList<BaseQuickAdapter<?, ?>> mBeforeList;
  
  private final TrailingLoadStateAdapter<?> trailingLoadStateAdapter;
  
  private QuickAdapterHelper(BaseQuickAdapter<?, ?> paramBaseQuickAdapter, LeadingLoadStateAdapter<?> paramLeadingLoadStateAdapter, TrailingLoadStateAdapter<?> paramTrailingLoadStateAdapter, ConcatAdapter.Config paramConfig) {
    this.contentAdapter = paramBaseQuickAdapter;
    this.leadingLoadStateAdapter = paramLeadingLoadStateAdapter;
    this.trailingLoadStateAdapter = paramTrailingLoadStateAdapter;
    this.mBeforeList = new ArrayList<>(0);
    this.mAfterList = new ArrayList<>(0);
    ConcatAdapter concatAdapter = new ConcatAdapter(paramConfig, new RecyclerView.Adapter[0]);
    this.mAdapter = concatAdapter;
    if (paramLeadingLoadStateAdapter != null) {
      concatAdapter.addAdapter((RecyclerView.Adapter)paramLeadingLoadStateAdapter);
      QuickAdapterHelper$1$1 quickAdapterHelper$1$1 = new QuickAdapterHelper$1$1();
      paramBaseQuickAdapter.addOnViewAttachStateChangeListener(quickAdapterHelper$1$1);
      this.firstAdapterOnViewAttachChangeListener = quickAdapterHelper$1$1;
    } 
    concatAdapter.addAdapter(paramBaseQuickAdapter);
    if (paramTrailingLoadStateAdapter != null) {
      concatAdapter.addAdapter((RecyclerView.Adapter)paramTrailingLoadStateAdapter);
      QuickAdapterHelper$2$1 quickAdapterHelper$2$1 = new QuickAdapterHelper$2$1();
      paramBaseQuickAdapter.addOnViewAttachStateChangeListener(quickAdapterHelper$2$1);
      this.lastAdapterOnViewAttachChangeListener = quickAdapterHelper$2$1;
    } 
  }
  
  public final QuickAdapterHelper addAfterAdapter(int paramInt, BaseQuickAdapter<?, ?> paramBaseQuickAdapter) {
    Intrinsics.checkNotNullParameter(paramBaseQuickAdapter, "adapter");
    QuickAdapterHelper quickAdapterHelper = this;
    if (paramInt >= 0 && paramInt <= this.mAfterList.size()) {
      if (paramInt == this.mAfterList.size()) {
        addAfterAdapter(paramBaseQuickAdapter);
      } else {
        int i;
        int j;
        if (this.trailingLoadStateAdapter == null) {
          i = this.mAdapter.getAdapters().size();
          j = this.mAfterList.size();
        } else {
          i = this.mAdapter.getAdapters().size() - 1;
          j = this.mAfterList.size();
        } 
        if (this.mAdapter.addAdapter(i - j + paramInt, paramBaseQuickAdapter))
          this.mAfterList.add(paramBaseQuickAdapter); 
      } 
      return this;
    } 
    throw new IndexOutOfBoundsException("Index must be between 0 and " + this.mAfterList.size() + ". Given:" + paramInt);
  }
  
  public final QuickAdapterHelper addAfterAdapter(BaseQuickAdapter<?, ?> paramBaseQuickAdapter) {
    boolean bool;
    Intrinsics.checkNotNullParameter(paramBaseQuickAdapter, "adapter");
    QuickAdapterHelper quickAdapterHelper = this;
    BaseQuickAdapter.OnViewAttachStateChangeListener onViewAttachStateChangeListener = this.lastAdapterOnViewAttachChangeListener;
    if (onViewAttachStateChangeListener != null) {
      if (this.mAfterList.isEmpty()) {
        this.contentAdapter.removeOnViewAttachStateChangeListener(onViewAttachStateChangeListener);
      } else {
        ((BaseQuickAdapter)CollectionsKt.last(this.mAfterList)).removeOnViewAttachStateChangeListener(onViewAttachStateChangeListener);
      } 
      paramBaseQuickAdapter.addOnViewAttachStateChangeListener(onViewAttachStateChangeListener);
    } 
    if (this.trailingLoadStateAdapter == null) {
      bool = this.mAdapter.addAdapter(paramBaseQuickAdapter);
    } else {
      ConcatAdapter concatAdapter = this.mAdapter;
      bool = concatAdapter.addAdapter(concatAdapter.getAdapters().size() - 1, paramBaseQuickAdapter);
    } 
    if (bool)
      this.mAfterList.add(paramBaseQuickAdapter); 
    return this;
  }
  
  public final QuickAdapterHelper addBeforeAdapter(int paramInt, BaseQuickAdapter<?, ?> paramBaseQuickAdapter) {
    Intrinsics.checkNotNullParameter(paramBaseQuickAdapter, "adapter");
    QuickAdapterHelper quickAdapterHelper = this;
    if (paramInt >= 0 && paramInt <= this.mBeforeList.size()) {
      if (paramInt == 0) {
        BaseQuickAdapter.OnViewAttachStateChangeListener onViewAttachStateChangeListener = this.firstAdapterOnViewAttachChangeListener;
        if (onViewAttachStateChangeListener != null) {
          if (this.mBeforeList.isEmpty()) {
            this.contentAdapter.removeOnViewAttachStateChangeListener(onViewAttachStateChangeListener);
          } else {
            ((BaseQuickAdapter)CollectionsKt.first(this.mBeforeList)).removeOnViewAttachStateChangeListener(onViewAttachStateChangeListener);
          } 
          paramBaseQuickAdapter.addOnViewAttachStateChangeListener(onViewAttachStateChangeListener);
        } 
      } 
      if (this.leadingLoadStateAdapter != null)
        paramInt++; 
      if (this.mAdapter.addAdapter(paramInt, paramBaseQuickAdapter))
        this.mBeforeList.add(paramBaseQuickAdapter); 
      return this;
    } 
    throw new IndexOutOfBoundsException("Index must be between 0 and " + this.mBeforeList.size() + ". Given:" + paramInt);
  }
  
  public final QuickAdapterHelper addBeforeAdapter(BaseQuickAdapter<?, ?> paramBaseQuickAdapter) {
    Intrinsics.checkNotNullParameter(paramBaseQuickAdapter, "adapter");
    QuickAdapterHelper quickAdapterHelper = this;
    addBeforeAdapter(this.mBeforeList.size(), paramBaseQuickAdapter);
    return this;
  }
  
  public final QuickAdapterHelper clearAfterAdapters() {
    QuickAdapterHelper quickAdapterHelper = this;
    for (BaseQuickAdapter<?, ?> baseQuickAdapter : this.mAfterList) {
      this.mAdapter.removeAdapter(baseQuickAdapter);
      BaseQuickAdapter.OnViewAttachStateChangeListener onViewAttachStateChangeListener = this.lastAdapterOnViewAttachChangeListener;
      if (onViewAttachStateChangeListener != null)
        baseQuickAdapter.removeOnViewAttachStateChangeListener(onViewAttachStateChangeListener); 
    } 
    this.mAfterList.clear();
    return this;
  }
  
  public final QuickAdapterHelper clearBeforeAdapters() {
    QuickAdapterHelper quickAdapterHelper = this;
    for (BaseQuickAdapter<?, ?> baseQuickAdapter : this.mBeforeList) {
      this.mAdapter.removeAdapter(baseQuickAdapter);
      BaseQuickAdapter.OnViewAttachStateChangeListener onViewAttachStateChangeListener = this.firstAdapterOnViewAttachChangeListener;
      if (onViewAttachStateChangeListener != null)
        baseQuickAdapter.removeOnViewAttachStateChangeListener(onViewAttachStateChangeListener); 
    } 
    this.mBeforeList.clear();
    return this;
  }
  
  public final ConcatAdapter getAdapter() {
    return this.mAdapter;
  }
  
  public final List<BaseQuickAdapter<?, ?>> getAfterAdapterList() {
    List<BaseQuickAdapter<?, ?>> list = Collections.unmodifiableList(this.mAfterList);
    Intrinsics.checkNotNullExpressionValue(list, "unmodifiableList(...)");
    return list;
  }
  
  public final List<BaseQuickAdapter<?, ?>> getBeforeAdapterList() {
    List<BaseQuickAdapter<?, ?>> list = Collections.unmodifiableList(this.mBeforeList);
    Intrinsics.checkNotNullExpressionValue(list, "unmodifiableList(...)");
    return list;
  }
  
  public final BaseQuickAdapter<?, ?> getContentAdapter() {
    return this.contentAdapter;
  }
  
  public final LoadState getLeadingLoadState() {
    LeadingLoadStateAdapter<?> leadingLoadStateAdapter = this.leadingLoadStateAdapter;
    if (leadingLoadStateAdapter != null) {
      LoadState loadState2 = leadingLoadStateAdapter.getLoadState();
      LoadState loadState1 = loadState2;
      return (loadState2 == null) ? (LoadState)new LoadState.NotLoading(false) : loadState1;
    } 
    return (LoadState)new LoadState.NotLoading(false);
  }
  
  public final LeadingLoadStateAdapter<?> getLeadingLoadStateAdapter() {
    return this.leadingLoadStateAdapter;
  }
  
  public final LoadState getTrailingLoadState() {
    TrailingLoadStateAdapter<?> trailingLoadStateAdapter = this.trailingLoadStateAdapter;
    if (trailingLoadStateAdapter != null) {
      LoadState loadState2 = trailingLoadStateAdapter.getLoadState();
      LoadState loadState1 = loadState2;
      return (loadState2 == null) ? (LoadState)new LoadState.NotLoading(false) : loadState1;
    } 
    return (LoadState)new LoadState.NotLoading(false);
  }
  
  public final TrailingLoadStateAdapter<?> getTrailingLoadStateAdapter() {
    return this.trailingLoadStateAdapter;
  }
  
  public final QuickAdapterHelper removeAdapter(BaseQuickAdapter<?, ?> paramBaseQuickAdapter) {
    Intrinsics.checkNotNullParameter(paramBaseQuickAdapter, "adapter");
    QuickAdapterHelper quickAdapterHelper = this;
    if (!Intrinsics.areEqual(paramBaseQuickAdapter, this.contentAdapter)) {
      this.mAdapter.removeAdapter(paramBaseQuickAdapter);
      this.mBeforeList.remove(paramBaseQuickAdapter);
      this.mAfterList.remove(paramBaseQuickAdapter);
      BaseQuickAdapter.OnViewAttachStateChangeListener onViewAttachStateChangeListener = this.firstAdapterOnViewAttachChangeListener;
      if (onViewAttachStateChangeListener != null) {
        paramBaseQuickAdapter.removeOnViewAttachStateChangeListener(onViewAttachStateChangeListener);
        if (this.mBeforeList.isEmpty()) {
          this.contentAdapter.addOnViewAttachStateChangeListener(onViewAttachStateChangeListener);
        } else {
          ((BaseQuickAdapter)CollectionsKt.first(this.mBeforeList)).addOnViewAttachStateChangeListener(onViewAttachStateChangeListener);
        } 
      } 
      onViewAttachStateChangeListener = this.lastAdapterOnViewAttachChangeListener;
      if (onViewAttachStateChangeListener != null) {
        paramBaseQuickAdapter.removeOnViewAttachStateChangeListener(onViewAttachStateChangeListener);
        if (this.mAfterList.isEmpty()) {
          this.contentAdapter.addOnViewAttachStateChangeListener(onViewAttachStateChangeListener);
        } else {
          ((BaseQuickAdapter)CollectionsKt.last(this.mAfterList)).addOnViewAttachStateChangeListener(onViewAttachStateChangeListener);
        } 
      } 
    } 
    return this;
  }
  
  public final void setLeadingLoadState(LoadState paramLoadState) {
    Intrinsics.checkNotNullParameter(paramLoadState, "value");
    LeadingLoadStateAdapter<?> leadingLoadStateAdapter = this.leadingLoadStateAdapter;
    if (leadingLoadStateAdapter != null)
      leadingLoadStateAdapter.setLoadState(paramLoadState); 
  }
  
  public final void setTrailingLoadState(LoadState paramLoadState) {
    Intrinsics.checkNotNullParameter(paramLoadState, "value");
    TrailingLoadStateAdapter<?> trailingLoadStateAdapter = this.trailingLoadStateAdapter;
    if (trailingLoadStateAdapter != null)
      trailingLoadStateAdapter.setLoadState(paramLoadState); 
  }
  
  @Metadata(d1 = {"\000@\n\002\030\002\n\002\020\000\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\004\n\002\030\002\n\002\b\003\n\002\030\002\n\000\030\0002\0020\001B\025\022\016\020\002\032\n\022\002\b\003\022\002\b\0030\003¢\006\002\020\004J\016\020\013\032\0020\f2\006\020\r\032\0020\016J\006\020\017\032\0020\fJ\016\020\020\032\0020\0002\006\020\005\032\0020\006J\020\020\021\032\0020\0002\b\020\022\032\004\030\0010\023J\024\020\021\032\0020\0002\f\020\024\032\b\022\002\b\003\030\0010\bJ\020\020\025\032\0020\0002\b\020\026\032\004\030\0010\027J\024\020\025\032\0020\0002\f\020\024\032\b\022\002\b\003\030\0010\nR\016\020\005\032\0020\006X\016¢\006\002\n\000R\026\020\002\032\n\022\002\b\003\022\002\b\0030\003X\004¢\006\002\n\000R\024\020\007\032\b\022\002\b\003\030\0010\bX\016¢\006\002\n\000R\024\020\t\032\b\022\002\b\003\030\0010\nX\016¢\006\002\n\000¨\006\030"}, d2 = {"Lcom/chad/library/adapter4/QuickAdapterHelper$Builder;", "", "contentAdapter", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "(Lcom/chad/library/adapter4/BaseQuickAdapter;)V", "config", "Landroidx/recyclerview/widget/ConcatAdapter$Config;", "leadingLoadStateAdapter", "Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;", "trailingLoadStateAdapter", "Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;", "attachTo", "Lcom/chad/library/adapter4/QuickAdapterHelper;", "recyclerView", "Landroidx/recyclerview/widget/RecyclerView;", "build", "setConfig", "setLeadingLoadStateAdapter", "loadListener", "Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter$OnLeadingListener;", "loadStateAdapter", "setTrailingLoadStateAdapter", "loadMoreListener", "Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class Builder {
    private ConcatAdapter.Config config;
    
    private final BaseQuickAdapter<?, ?> contentAdapter;
    
    private LeadingLoadStateAdapter<?> leadingLoadStateAdapter;
    
    private TrailingLoadStateAdapter<?> trailingLoadStateAdapter;
    
    public Builder(BaseQuickAdapter<?, ?> param1BaseQuickAdapter) {
      this.contentAdapter = param1BaseQuickAdapter;
      ConcatAdapter.Config config = ConcatAdapter.Config.DEFAULT;
      Intrinsics.checkNotNullExpressionValue(config, "DEFAULT");
      this.config = config;
    }
    
    public final QuickAdapterHelper attachTo(RecyclerView param1RecyclerView) {
      Intrinsics.checkNotNullParameter(param1RecyclerView, "recyclerView");
      QuickAdapterHelper quickAdapterHelper = new QuickAdapterHelper(this.contentAdapter, this.leadingLoadStateAdapter, this.trailingLoadStateAdapter, this.config, null);
      param1RecyclerView.setAdapter((RecyclerView.Adapter)quickAdapterHelper.getAdapter());
      return quickAdapterHelper;
    }
    
    public final QuickAdapterHelper build() {
      return new QuickAdapterHelper(this.contentAdapter, this.leadingLoadStateAdapter, this.trailingLoadStateAdapter, this.config, null);
    }
    
    public final Builder setConfig(ConcatAdapter.Config param1Config) {
      Intrinsics.checkNotNullParameter(param1Config, "config");
      Builder builder = this;
      this.config = param1Config;
      return this;
    }
    
    public final Builder setLeadingLoadStateAdapter(LeadingLoadStateAdapter.OnLeadingListener param1OnLeadingListener) {
      DefaultLeadingLoadStateAdapter defaultLeadingLoadStateAdapter = new DefaultLeadingLoadStateAdapter();
      defaultLeadingLoadStateAdapter.setOnLeadingListener(param1OnLeadingListener);
      return setLeadingLoadStateAdapter((LeadingLoadStateAdapter)defaultLeadingLoadStateAdapter);
    }
    
    public final Builder setLeadingLoadStateAdapter(LeadingLoadStateAdapter<?> param1LeadingLoadStateAdapter) {
      Builder builder = this;
      this.leadingLoadStateAdapter = param1LeadingLoadStateAdapter;
      return this;
    }
    
    public final Builder setTrailingLoadStateAdapter(TrailingLoadStateAdapter.OnTrailingListener param1OnTrailingListener) {
      DefaultTrailingLoadStateAdapter defaultTrailingLoadStateAdapter = new DefaultTrailingLoadStateAdapter(false, 1, null);
      defaultTrailingLoadStateAdapter.setOnLoadMoreListener(param1OnTrailingListener);
      return setTrailingLoadStateAdapter((TrailingLoadStateAdapter)defaultTrailingLoadStateAdapter);
    }
    
    public final Builder setTrailingLoadStateAdapter(TrailingLoadStateAdapter<?> param1TrailingLoadStateAdapter) {
      Builder builder = this;
      this.trailingLoadStateAdapter = param1TrailingLoadStateAdapter;
      return this;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\QuickAdapterHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */