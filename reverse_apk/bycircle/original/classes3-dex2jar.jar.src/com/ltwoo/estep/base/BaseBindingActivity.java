package com.ltwoo.estep.base;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Bundle;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.viewbinding.ViewBinding;
import com.blankj.utilcode.util.ScreenUtils;
import com.hjq.language.MultiLanguages;
import com.ltwoo.estep.R;
import com.ltwoo.estep.app.MyApplication;
import com.ltwoo.estep.db.AppDatabase;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import pub.devrel.easypermissions.AppSettingsDialog;
import pub.devrel.easypermissions.EasyPermissions;

@Metadata(d1 = {"\000b\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\t\n\002\030\002\n\002\b\005\n\002\020\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\005\n\002\030\002\n\000\n\002\030\002\n\002\b\003\n\002\020\b\n\000\n\002\020\021\n\002\020\016\n\000\n\002\020\025\n\002\b\003\n\002\020 \n\002\b\004\b&\030\000*\b\b\000\020\001*\0020\0022\0020\0032\0020\004B\007¢\006\004\b\005\020\006J\022\020\023\032\0020\0242\b\020\025\032\004\030\0010\026H\024J\r\020\027\032\0028\000H\002¢\006\002\020\tJ\016\020\030\032\b\022\004\022\0028\0000\031H\002J\b\020\032\032\0020\024H&J\b\020\033\032\0020\024H&J\b\020\034\032\0020\024H&J\026\020\035\032\0020\0242\006\020\036\032\0020\0372\006\020 \032\0020!J\026\020\"\032\0020\0242\006\020\036\032\0020\0372\006\020 \032\0020!J/\020#\032\0020\0242\006\020$\032\0020%2\016\b\001\020&\032\b\022\004\022\0020(0'2\b\b\001\020)\032\0020*H\026¢\006\002\020+J\036\020,\032\0020\0242\006\020$\032\0020%2\f\020-\032\b\022\004\022\0020(0.H\026J\036\020/\032\0020\0242\006\020$\032\0020%2\f\020-\032\b\022\004\022\0020(0.H\026J\020\0200\032\0020\0242\006\0201\032\0020!H\024R\034\020\007\032\0028\000X.¢\006\020\n\002\020\f\032\004\b\b\020\t\"\004\b\n\020\013R\032\020\r\032\0020\016X.¢\006\016\n\000\032\004\b\017\020\020\"\004\b\021\020\022¨\0062"}, d2 = {"Lcom/ltwoo/estep/base/BaseBindingActivity;", "T", "Landroidx/viewbinding/ViewBinding;", "Landroidx/appcompat/app/AppCompatActivity;", "Lpub/devrel/easypermissions/EasyPermissions$PermissionCallbacks;", "<init>", "()V", "binding", "getBinding", "()Landroidx/viewbinding/ViewBinding;", "setBinding", "(Landroidx/viewbinding/ViewBinding;)V", "Landroidx/viewbinding/ViewBinding;", "mAppDatabase", "Lcom/ltwoo/estep/db/AppDatabase;", "getMAppDatabase", "()Lcom/ltwoo/estep/db/AppDatabase;", "setMAppDatabase", "(Lcom/ltwoo/estep/db/AppDatabase;)V", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "createBinding", "getVBClass", "Ljava/lang/Class;", "initData", "initView", "initListener", "openKeyBord", "mEditText", "Landroid/widget/EditText;", "mContext", "Landroid/content/Context;", "closeKeyBord", "onRequestPermissionsResult", "requestCode", "", "permissions", "", "", "grantResults", "", "(I[Ljava/lang/String;[I)V", "onPermissionsGranted", "perms", "", "onPermissionsDenied", "attachBaseContext", "newBase", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public abstract class BaseBindingActivity<T extends ViewBinding> extends AppCompatActivity implements EasyPermissions.PermissionCallbacks {
  protected T binding;
  
  protected AppDatabase mAppDatabase;
  
  private final T createBinding() {
    Object object = getVBClass().getMethod("inflate", new Class[] { LayoutInflater.class }).invoke(null, new Object[] { getLayoutInflater() });
    Intrinsics.checkNotNull(object, "null cannot be cast to non-null type T of com.ltwoo.estep.base.BaseBindingActivity");
    return (T)object;
  }
  
  private final Class<T> getVBClass() {
    Type type = getClass().getGenericSuperclass();
    Intrinsics.checkNotNull(type, "null cannot be cast to non-null type java.lang.reflect.ParameterizedType");
    type = ((ParameterizedType)type).getActualTypeArguments()[0];
    Intrinsics.checkNotNull(type, "null cannot be cast to non-null type java.lang.Class<T of com.ltwoo.estep.base.BaseBindingActivity>");
    return (Class<T>)type;
  }
  
  protected void attachBaseContext(Context paramContext) {
    Intrinsics.checkNotNullParameter(paramContext, "newBase");
    super.attachBaseContext(MultiLanguages.attach(paramContext));
  }
  
  public final void closeKeyBord(EditText paramEditText, Context paramContext) {
    Intrinsics.checkNotNullParameter(paramEditText, "mEditText");
    Intrinsics.checkNotNullParameter(paramContext, "mContext");
    Object object = paramContext.getSystemService("input_method");
    Intrinsics.checkNotNull(object, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
    ((InputMethodManager)object).hideSoftInputFromWindow(paramEditText.getWindowToken(), 0);
  }
  
  protected final T getBinding() {
    T t = this.binding;
    if (t != null)
      return t; 
    Intrinsics.throwUninitializedPropertyAccessException("binding");
    return null;
  }
  
  protected final AppDatabase getMAppDatabase() {
    AppDatabase appDatabase = this.mAppDatabase;
    if (appDatabase != null)
      return appDatabase; 
    Intrinsics.throwUninitializedPropertyAccessException("mAppDatabase");
    return null;
  }
  
  public abstract void initData();
  
  public abstract void initListener();
  
  public abstract void initView();
  
  protected void onCreate(Bundle paramBundle) {
    getWindow().addFlags(-2147483648);
    getWindow().setNavigationBarColor(getColor(R.color.colorPrimary));
    getWindow().setStatusBarColor(getColor(R.color.statusBarColor));
    ScreenUtils.setPortrait((Activity)this);
    super.onCreate(paramBundle);
    try {
      setBinding(createBinding());
      setContentView(getBinding().getRoot());
    } catch (NoSuchMethodException noSuchMethodException) {
      noSuchMethodException.printStackTrace();
    } catch (IllegalAccessException illegalAccessException) {
      illegalAccessException.printStackTrace();
    } catch (InvocationTargetException invocationTargetException) {
      invocationTargetException.printStackTrace();
    } 
    Application application = getApplication();
    Intrinsics.checkNotNull(application, "null cannot be cast to non-null type com.ltwoo.estep.app.MyApplication");
    setMAppDatabase(((MyApplication)application).getAppDatabase());
    initData();
    initView();
    initListener();
  }
  
  public void onPermissionsDenied(int paramInt, List<String> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "perms");
    StringBuffer stringBuffer = new StringBuffer();
    Iterator<String> iterator = paramList.iterator();
    while (iterator.hasNext()) {
      stringBuffer.append(iterator.next());
      stringBuffer.append("\n");
    } 
    stringBuffer.replace(stringBuffer.length() - 2, stringBuffer.length(), "");
    Activity activity = (Activity)this;
    if (EasyPermissions.somePermissionPermanentlyDenied(activity, paramList)) {
      Toast.makeText((Context)this, "Permission denied for " + stringBuffer + " and will not be asked again", 0).show();
      (new AppSettingsDialog.Builder(activity)).setRationale("This feature requires " + stringBuffer + " permission to work. Open settings?").setPositiveButton("OK").setNegativeButton("Cancel").build().show();
    } 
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
  
  public final void openKeyBord(EditText paramEditText, Context paramContext) {
    Intrinsics.checkNotNullParameter(paramEditText, "mEditText");
    Intrinsics.checkNotNullParameter(paramContext, "mContext");
    Object object = paramContext.getSystemService("input_method");
    Intrinsics.checkNotNull(object, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
    object = object;
    object.showSoftInput((View)paramEditText, 2);
    object.toggleSoftInput(2, 1);
  }
  
  protected final void setBinding(T paramT) {
    Intrinsics.checkNotNullParameter(paramT, "<set-?>");
    this.binding = paramT;
  }
  
  protected final void setMAppDatabase(AppDatabase paramAppDatabase) {
    Intrinsics.checkNotNullParameter(paramAppDatabase, "<set-?>");
    this.mAppDatabase = paramAppDatabase;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\base\BaseBindingActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */