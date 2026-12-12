package com.ltwoo.estep.base;

import android.app.Application;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.viewbinding.ViewBinding;
import com.ltwoo.estep.app.MyApplication;
import com.ltwoo.estep.db.AppDatabase;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000B\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\002\b\013\n\002\030\002\n\002\b\005\n\002\020\013\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\f\b&\030\000*\n\b\000\020\001*\004\030\0010\0022\0020\003B\007¢\006\004\b\004\020\005J(\020\027\032\0020\0302\006\020\031\032\0020\0322\n\b\001\020\033\032\004\030\0010\0342\n\b\001\020\035\032\004\030\0010\036H\026J\032\020\037\032\0020 2\006\020!\032\0020\0302\b\020\035\032\004\030\0010\036H\026J\b\020\"\032\0020 H&J\b\020#\032\0020 H&J\b\020$\032\0020 H\026J\020\020%\032\0020 2\006\020&\032\0020\025H\026J\b\020'\032\0020 H\002J\b\020(\032\0020 H&J!\020)\032\0028\0002\006\020\031\032\0020\0322\n\b\001\020*\032\004\030\0010\034H$¢\006\002\020+R\036\020\006\032\004\030\0018\000X\016¢\006\020\n\002\020\013\032\004\b\007\020\b\"\004\b\t\020\nR\030\020\f\032\006\b\002\030\0018\0008Fø\001\000¢\006\006\032\004\b\r\020\bR\032\020\016\032\0020\017X.¢\006\016\n\000\032\004\b\020\020\021\"\004\b\022\020\023R\016\020\024\032\0020\025X\016¢\006\002\n\000R\016\020\026\032\0020\025X\016¢\006\002\n\000\002\004\n\002\b9¨\006,"}, d2 = {"Lcom/ltwoo/estep/base/BaseBindingFragment;", "T", "Landroidx/viewbinding/ViewBinding;", "Landroidx/fragment/app/Fragment;", "<init>", "()V", "_binding", "get_binding", "()Landroidx/viewbinding/ViewBinding;", "set_binding", "(Landroidx/viewbinding/ViewBinding;)V", "Landroidx/viewbinding/ViewBinding;", "binding", "getBinding", "mAppDatabase", "Lcom/ltwoo/estep/db/AppDatabase;", "getMAppDatabase", "()Lcom/ltwoo/estep/db/AppDatabase;", "setMAppDatabase", "(Lcom/ltwoo/estep/db/AppDatabase;)V", "isViewPrepare", "", "hasLoadData", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", "container", "Landroid/view/ViewGroup;", "savedInstanceState", "Landroid/os/Bundle;", "onViewCreated", "", "view", "initView", "initListener", "onDestroyView", "setUserVisibleHint", "isVisibleToUser", "lazyLoadDataIfPrepared", "lazyLoad", "onCreateViewBinding", "parent", "(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroidx/viewbinding/ViewBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public abstract class BaseBindingFragment<T extends ViewBinding> extends Fragment {
  private T _binding;
  
  private boolean hasLoadData;
  
  private boolean isViewPrepare;
  
  protected AppDatabase mAppDatabase;
  
  private final void lazyLoadDataIfPrepared() {
    if (getUserVisibleHint() && this.isViewPrepare && !this.hasLoadData) {
      lazyLoad();
      this.hasLoadData = true;
    } 
  }
  
  public final T getBinding() {
    T t = this._binding;
    Intrinsics.checkNotNull(t);
    return t;
  }
  
  protected final AppDatabase getMAppDatabase() {
    AppDatabase appDatabase = this.mAppDatabase;
    if (appDatabase != null)
      return appDatabase; 
    Intrinsics.throwUninitializedPropertyAccessException("mAppDatabase");
    return null;
  }
  
  public final T get_binding() {
    return this._binding;
  }
  
  public abstract void initListener();
  
  public abstract void initView();
  
  public abstract void lazyLoad();
  
  public View onCreateView(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, Bundle paramBundle) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    paramLayoutInflater = (LayoutInflater)onCreateViewBinding(paramLayoutInflater, paramViewGroup);
    this._binding = (T)paramLayoutInflater;
    Intrinsics.checkNotNull(paramLayoutInflater);
    View view = paramLayoutInflater.getRoot();
    Intrinsics.checkNotNullExpressionValue(view, "getRoot(...)");
    return view;
  }
  
  protected abstract T onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup);
  
  public void onDestroyView() {
    super.onDestroyView();
    this._binding = null;
  }
  
  public void onViewCreated(View paramView, Bundle paramBundle) {
    Intrinsics.checkNotNullParameter(paramView, "view");
    super.onViewCreated(paramView, paramBundle);
    this.isViewPrepare = true;
    Application application = requireActivity().getApplication();
    Intrinsics.checkNotNull(application, "null cannot be cast to non-null type com.ltwoo.estep.app.MyApplication");
    setMAppDatabase(((MyApplication)application).getAppDatabase());
    initView();
    initListener();
    lazyLoadDataIfPrepared();
  }
  
  protected final void setMAppDatabase(AppDatabase paramAppDatabase) {
    Intrinsics.checkNotNullParameter(paramAppDatabase, "<set-?>");
    this.mAppDatabase = paramAppDatabase;
  }
  
  public void setUserVisibleHint(boolean paramBoolean) {
    super.setUserVisibleHint(paramBoolean);
    if (paramBoolean)
      lazyLoadDataIfPrepared(); 
  }
  
  public final void set_binding(T paramT) {
    this._binding = paramT;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\base\BaseBindingFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */