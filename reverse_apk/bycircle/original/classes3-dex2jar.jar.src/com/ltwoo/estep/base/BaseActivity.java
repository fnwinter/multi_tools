package com.ltwoo.estep.base;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import com.blankj.utilcode.util.NetworkUtils;
import com.blankj.utilcode.util.ScreenUtils;
import com.hjq.language.MultiLanguages;
import com.ltwoo.estep.R;
import com.ltwoo.estep.app.MyApplication;
import com.ltwoo.estep.db.AppDatabase;
import com.ltwoo.estep.utils.ExtensionsKt;
import io.reactivex.rxjava3.disposables.CompositeDisposable;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import pub.devrel.easypermissions.AppSettingsDialog;
import pub.devrel.easypermissions.EasyPermissions;

@Metadata(d1 = {"\000c\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\005\n\002\030\002\n\002\b\003\n\002\b\003\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\006\n\002\030\002\n\000\n\002\030\002\n\002\b\005\n\002\020\021\n\002\020\016\n\000\n\002\020\025\n\002\b\003\n\002\020 \n\002\b\004*\001\020\b&\030\0002\0020\0012\0020\002B\007¢\006\004\b\003\020\004J\022\020\022\032\0020\0232\b\020\024\032\004\030\0010\025H\024J\b\020\026\032\0020\027H&J\b\020\030\032\0020\023H&J\b\020\031\032\0020\023H&J\b\020\032\032\0020\023H&J\b\020\033\032\0020\023H&J\026\020\034\032\0020\0232\006\020\035\032\0020\0362\006\020\037\032\0020 J\026\020!\032\0020\0232\006\020\035\032\0020\0362\006\020\037\032\0020 J\b\020\"\032\0020\023H\024J/\020#\032\0020\0232\006\020$\032\0020\0272\016\b\001\020%\032\b\022\004\022\0020'0&2\b\b\001\020(\032\0020)H\026¢\006\002\020*J\036\020+\032\0020\0232\006\020$\032\0020\0272\f\020,\032\b\022\004\022\0020'0-H\026J\036\020.\032\0020\0232\006\020$\032\0020\0272\f\020,\032\b\022\004\022\0020'0-H\026J\020\020/\032\0020\0232\006\0200\032\0020 H\024R\032\020\005\032\0020\006X.¢\006\016\n\000\032\004\b\007\020\b\"\004\b\t\020\nR\021\020\013\032\0020\f¢\006\b\n\000\032\004\b\r\020\016R\020\020\017\032\0020\020X\004¢\006\004\n\002\020\021¨\0061"}, d2 = {"Lcom/ltwoo/estep/base/BaseActivity;", "Landroidx/appcompat/app/AppCompatActivity;", "Lpub/devrel/easypermissions/EasyPermissions$PermissionCallbacks;", "<init>", "()V", "mAppDatabase", "Lcom/ltwoo/estep/db/AppDatabase;", "getMAppDatabase", "()Lcom/ltwoo/estep/db/AppDatabase;", "setMAppDatabase", "(Lcom/ltwoo/estep/db/AppDatabase;)V", "cd", "Lio/reactivex/rxjava3/disposables/CompositeDisposable;", "getCd", "()Lio/reactivex/rxjava3/disposables/CompositeDisposable;", "networkListener", "com/ltwoo/estep/base/BaseActivity$networkListener$1", "Lcom/ltwoo/estep/base/BaseActivity$networkListener$1;", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "layoutId", "", "initData", "initView", "initListener", "start", "openKeyBord", "mEditText", "Landroid/widget/EditText;", "mContext", "Landroid/content/Context;", "closeKeyBord", "onDestroy", "onRequestPermissionsResult", "requestCode", "permissions", "", "", "grantResults", "", "(I[Ljava/lang/String;[I)V", "onPermissionsGranted", "perms", "", "onPermissionsDenied", "attachBaseContext", "newBase", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public abstract class BaseActivity extends AppCompatActivity implements EasyPermissions.PermissionCallbacks {
  private final CompositeDisposable cd = new CompositeDisposable();
  
  protected AppDatabase mAppDatabase;
  
  private final BaseActivity$networkListener$1 networkListener = new BaseActivity$networkListener$1();
  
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
  
  public final CompositeDisposable getCd() {
    return this.cd;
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
  
  public abstract int layoutId();
  
  protected void onCreate(Bundle paramBundle) {
    getWindow().addFlags(-2147483648);
    getWindow().setNavigationBarColor(getColor(R.color.colorPrimary));
    getWindow().setStatusBarColor(getColor(R.color.statusBarColor));
    ScreenUtils.setPortrait((Activity)this);
    super.onCreate(paramBundle);
    setContentView(layoutId());
    Application application = getApplication();
    Intrinsics.checkNotNull(application, "null cannot be cast to non-null type com.ltwoo.estep.app.MyApplication");
    setMAppDatabase(((MyApplication)application).getAppDatabase());
    start();
    initData();
    initView();
    NetworkUtils.registerNetworkStatusChangedListener(this.networkListener);
    initListener();
  }
  
  protected void onDestroy() {
    super.onDestroy();
    this.cd.dispose();
    NetworkUtils.unregisterNetworkStatusChangedListener(this.networkListener);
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
  
  protected final void setMAppDatabase(AppDatabase paramAppDatabase) {
    Intrinsics.checkNotNullParameter(paramAppDatabase, "<set-?>");
    this.mAppDatabase = paramAppDatabase;
  }
  
  public abstract void start();
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\022\020\004\032\0020\0032\b\020\005\032\004\030\0010\006H\026¨\006\007"}, d2 = {"com/ltwoo/estep/base/BaseActivity$networkListener$1", "Lcom/blankj/utilcode/util/NetworkUtils$OnNetworkStatusChangedListener;", "onDisconnected", "", "onConnected", "networkType", "Lcom/blankj/utilcode/util/NetworkUtils$NetworkType;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class BaseActivity$networkListener$1 implements NetworkUtils.OnNetworkStatusChangedListener {
    final BaseActivity this$0;
    
    public void onConnected(NetworkUtils.NetworkType param1NetworkType) {
      BaseActivity baseActivity = BaseActivity.this;
      Context context = (Context)baseActivity;
      String str = baseActivity.getString(R.string.network_connect);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
    }
    
    public void onDisconnected() {
      BaseActivity baseActivity = BaseActivity.this;
      Context context = (Context)baseActivity;
      String str = baseActivity.getString(R.string.network_disconnect);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\base\BaseActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */