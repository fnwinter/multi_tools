package com.ltwoo.estep.base;

import android.app.Application;
import android.os.Bundle;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import com.ltwoo.estep.app.MyApplication;
import com.ltwoo.estep.db.AppDatabase;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import pub.devrel.easypermissions.EasyPermissions;

@Metadata(d1 = {"\000b\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\005\n\002\020\013\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\005\n\002\020\b\n\002\b\006\n\002\020\021\n\002\020\016\n\000\n\002\020\025\n\002\b\003\n\002\020 \n\002\b\002\b&\030\0002\0020\0012\0020\002B\007¢\006\004\b\003\020\004J&\020\016\032\004\030\0010\0172\006\020\020\032\0020\0212\b\020\022\032\004\030\0010\0232\b\020\024\032\004\030\0010\025H\026J\020\020\026\032\0020\0272\006\020\030\032\0020\fH\026J\032\020\031\032\0020\0272\006\020\032\032\0020\0172\b\020\024\032\004\030\0010\025H\026J\b\020\033\032\0020\027H\002J\b\020\034\032\0020\035H'J\b\020\036\032\0020\027H&J\b\020\037\032\0020\027H&J\b\020 \032\0020\027H&J/\020!\032\0020\0272\006\020\"\032\0020\0352\016\b\001\020#\032\b\022\004\022\0020%0$2\b\b\001\020&\032\0020'H\026¢\006\002\020(J\036\020)\032\0020\0272\006\020\"\032\0020\0352\f\020*\032\b\022\004\022\0020%0+H\026J\036\020,\032\0020\0272\006\020\"\032\0020\0352\f\020*\032\b\022\004\022\0020%0+H\026R\032\020\005\032\0020\006X.¢\006\016\n\000\032\004\b\007\020\b\"\004\b\t\020\nR\016\020\013\032\0020\fX\016¢\006\002\n\000R\016\020\r\032\0020\fX\016¢\006\002\n\000¨\006-"}, d2 = {"Lcom/ltwoo/estep/base/BaseFragment;", "Landroidx/fragment/app/Fragment;", "Lpub/devrel/easypermissions/EasyPermissions$PermissionCallbacks;", "<init>", "()V", "mAppDatabase", "Lcom/ltwoo/estep/db/AppDatabase;", "getMAppDatabase", "()Lcom/ltwoo/estep/db/AppDatabase;", "setMAppDatabase", "(Lcom/ltwoo/estep/db/AppDatabase;)V", "isViewPrepare", "", "hasLoadData", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", "container", "Landroid/view/ViewGroup;", "savedInstanceState", "Landroid/os/Bundle;", "setUserVisibleHint", "", "isVisibleToUser", "onViewCreated", "view", "lazyLoadDataIfPrepared", "getLayoutId", "", "initView", "lazyLoad", "initListener", "onRequestPermissionsResult", "requestCode", "permissions", "", "", "grantResults", "", "(I[Ljava/lang/String;[I)V", "onPermissionsGranted", "perms", "", "onPermissionsDenied", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public abstract class BaseFragment extends Fragment implements EasyPermissions.PermissionCallbacks {
  private boolean hasLoadData;
  
  private boolean isViewPrepare;
  
  protected AppDatabase mAppDatabase;
  
  private final void lazyLoadDataIfPrepared() {
    if (getUserVisibleHint() && this.isViewPrepare && !this.hasLoadData) {
      lazyLoad();
      this.hasLoadData = true;
    } 
  }
  
  public abstract int getLayoutId();
  
  protected final AppDatabase getMAppDatabase() {
    AppDatabase appDatabase = this.mAppDatabase;
    if (appDatabase != null)
      return appDatabase; 
    Intrinsics.throwUninitializedPropertyAccessException("mAppDatabase");
    return null;
  }
  
  public abstract void initListener();
  
  public abstract void initView();
  
  public abstract void lazyLoad();
  
  public View onCreateView(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, Bundle paramBundle) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    return paramLayoutInflater.inflate(getLayoutId(), null);
  }
  
  public void onPermissionsDenied(int paramInt, List<String> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "perms");
  }
  
  public void onPermissionsGranted(int paramInt, List<String> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "perms");
    Log.i("EasyPermissions", "Permissions granted: " + paramList);
  }
  
  public void onRequestPermissionsResult(int paramInt, String[] paramArrayOfString, int[] paramArrayOfint) {
    Intrinsics.checkNotNullParameter(paramArrayOfString, "permissions");
    Intrinsics.checkNotNullParameter(paramArrayOfint, "grantResults");
    super.onRequestPermissionsResult(paramInt, paramArrayOfString, paramArrayOfint);
    EasyPermissions.onRequestPermissionsResult(paramInt, paramArrayOfString, paramArrayOfint, new Object[] { this });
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
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\base\BaseFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */