package com.ltwoo.estep.app;

import android.app.Application;
import android.content.Context;
import android.util.Log;
import androidx.lifecycle.DefaultLifecycleObserver;
import androidx.lifecycle.LifecycleObserver;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.ProcessLifecycleOwner;
import androidx.room.Room;
import com.blankj.utilcode.util.NetworkUtils;
import com.clj.fastble.BleManager;
import com.hjq.language.MultiLanguages;
import com.kongzue.dialogx.DialogX;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.db.AppDatabase;
import com.ltwoo.estep.module.main.SysTimeBean;
import com.ltwoo.estep.utils.DisplayManager;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.utils.PreviewImageLoader;
import com.previewlibrary.ZoomMediaLoader;
import com.previewlibrary.loader.IZoomMediaLoader;
import com.socks.library.KLog;
import com.tencent.mmkv.MMKV;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.functions.Consumer;
import io.reactivex.rxjava3.plugins.RxJavaPlugins;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.HashMap;
import java.util.Timer;
import java.util.TimerTask;
import kotlin.Metadata;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.MutablePropertyReference1;
import kotlin.jvm.internal.MutablePropertyReference1Impl;
import kotlin.jvm.internal.Reflection;
import kotlin.properties.Delegates;
import kotlin.properties.ReadWriteProperty;
import kotlin.reflect.KProperty;

@Metadata(d1 = {"\0000\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\013\n\002\b\006\n\002\020\002\n\002\b\006\n\002\030\002\n\002\b\002\b\026\030\000 \0302\0020\001:\001\030B\007¢\006\004\b\002\020\003J\006\020\016\032\0020\005J\b\020\017\032\0020\020H\026J\006\020\021\032\0020\020J\006\020\022\032\0020\020J\006\020\023\032\0020\020J\006\020\024\032\0020\020J\022\020\025\032\0020\0202\b\020\026\032\004\030\0010\027H\024R\016\020\004\032\0020\005X.¢\006\002\n\000R\020\020\006\032\004\030\0010\007X\016¢\006\002\n\000R\032\020\b\032\0020\tX\016¢\006\016\n\000\032\004\b\n\020\013\"\004\b\f\020\r¨\006\031"}, d2 = {"Lcom/ltwoo/estep/app/MyApplication;", "Landroid/app/Application;", "<init>", "()V", "mAppDatabase", "Lcom/ltwoo/estep/db/AppDatabase;", "timer", "Ljava/util/Timer;", "isdfuing", "", "getIsdfuing", "()Z", "setIsdfuing", "(Z)V", "getAppDatabase", "onCreate", "", "countTime", "cancelCountTime", "getSysTime", "initialize", "attachBaseContext", "base", "Landroid/content/Context;", "Companion", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public class MyApplication extends Application {
  public static final Companion Companion = new Companion(null);
  
  private static final String TAG = "MyApplication";
  
  private static final ReadWriteProperty<Object, Context> context$delegate = Delegates.INSTANCE.notNull();
  
  private static boolean isInited;
  
  private static MyApplication sDefault;
  
  private boolean isdfuing;
  
  private AppDatabase mAppDatabase;
  
  private Timer timer;
  
  @JvmStatic
  public static final MyApplication getDefault() {
    return Companion.getDefault();
  }
  
  public static final boolean isInited() {
    return Companion.isInited();
  }
  
  protected void attachBaseContext(Context paramContext) {
    super.attachBaseContext(MultiLanguages.attach(paramContext));
  }
  
  public final void cancelCountTime() {
    Timer timer = this.timer;
    if (timer != null) {
      if (timer != null)
        timer.cancel(); 
      this.timer = null;
    } 
  }
  
  public final void countTime() {
    cancelCountTime();
    Timer timer = new Timer();
    this.timer = timer;
    Intrinsics.checkNotNull(timer);
    timer.schedule(new MyApplication$countTime$$inlined$timerTask$1(), 0L, 1000L);
  }
  
  public final AppDatabase getAppDatabase() {
    AppDatabase appDatabase2 = this.mAppDatabase;
    AppDatabase appDatabase1 = appDatabase2;
    if (appDatabase2 == null) {
      Intrinsics.throwUninitializedPropertyAccessException("mAppDatabase");
      appDatabase1 = null;
    } 
    return appDatabase1;
  }
  
  public final boolean getIsdfuing() {
    return this.isdfuing;
  }
  
  public final void getSysTime() {
    RetrofitManager.INSTANCE.getService().getSysTime(new HashMap<>()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new MyApplication$getSysTime$1());
  }
  
  public final void initialize() {
    if (isInited)
      return; 
    isInited = true;
  }
  
  public void onCreate() {
    super.onCreate();
    MyApplication myApplication = this;
    MultiLanguages.init(myApplication);
    Context context = (Context)this;
    DialogX.init(context);
    KLog.init(false, "ltwoo");
    Companion companion = Companion;
    sDefault = this;
    companion.setContext(getApplicationContext());
    DisplayManager.INSTANCE.init(context);
    ZoomMediaLoader.getInstance().init((IZoomMediaLoader)new PreviewImageLoader());
    MMKV.initialize(context);
    BleManager.getInstance().init(myApplication);
    BleManager.getInstance().enableLog(false).setReConnectCount(1, 2500L).setConnectOverTime(20000L).setOperateTimeout(5000);
    this.mAppDatabase = (AppDatabase)Room.databaseBuilder(getApplicationContext(), AppDatabase.class, "ltwoo_room_gear.db").allowMainThreadQueries().fallbackToDestructiveMigration().build();
    ProcessLifecycleOwner.Companion.get().getLifecycle().addObserver((LifecycleObserver)new MyApplication$onCreate$1());
    RxJavaPlugins.setErrorHandler(MyApplication$onCreate$2.INSTANCE);
  }
  
  public final void setIsdfuing(boolean paramBoolean) {
    this.isdfuing = paramBoolean;
  }
  
  @Metadata(d1 = {"\000*\n\002\030\002\n\002\020\000\n\002\b\003\n\002\020\016\n\000\n\002\030\002\n\002\b\b\n\002\020\013\n\002\b\004\n\002\030\002\n\002\b\002\b\003\030\0002\0020\001B\t\b\002¢\006\004\b\002\020\003J\b\020\026\032\0020\025H\007R\016\020\004\032\0020\005XD¢\006\002\n\000R+\020\b\032\0020\0072\006\020\006\032\0020\0078F@BX\002¢\006\022\n\004\b\r\020\016\032\004\b\t\020\n\"\004\b\013\020\fR&\020\021\032\0020\0202\006\020\017\032\0020\0208\006@BX\016¢\006\016\n\000\022\004\b\022\020\003\032\004\b\021\020\023R\016\020\024\032\0020\025X.¢\006\002\n\000¨\006\027"}, d2 = {"Lcom/ltwoo/estep/app/MyApplication$Companion;", "", "<init>", "()V", "TAG", "", "<set-?>", "Landroid/content/Context;", "context", "getContext", "()Landroid/content/Context;", "setContext", "(Landroid/content/Context;)V", "context$delegate", "Lkotlin/properties/ReadWriteProperty;", "value", "", "isInited", "isInited$annotations", "()Z", "sDefault", "Lcom/ltwoo/estep/app/MyApplication;", "getDefault", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Companion {
    static final KProperty<Object>[] $$delegatedProperties = new KProperty[] { (KProperty)Reflection.mutableProperty1((MutablePropertyReference1)new MutablePropertyReference1Impl(Companion.class, "context", "getContext()Landroid/content/Context;", 0)) };
    
    private Companion() {}
    
    private final void setContext(Context param1Context) {
      MyApplication.context$delegate.setValue(this, $$delegatedProperties[0], param1Context);
    }
    
    public final Context getContext() {
      return (Context)MyApplication.context$delegate.getValue(this, $$delegatedProperties[0]);
    }
    
    @JvmStatic
    public final MyApplication getDefault() {
      MyApplication myApplication2 = MyApplication.sDefault;
      MyApplication myApplication1 = myApplication2;
      if (myApplication2 == null) {
        Intrinsics.throwUninitializedPropertyAccessException("sDefault");
        myApplication1 = null;
      } 
      return myApplication1;
    }
    
    public final boolean isInited() {
      return MyApplication.isInited;
    }
  }
  
  @Metadata(d1 = {"\000\021\n\000\n\002\030\002\n\000\n\002\020\002\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026¨\006\004¸\006\000"}, d2 = {"kotlin/concurrent/TimersKt$timerTask$1", "Ljava/util/TimerTask;", "run", "", "kotlin-stdlib"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MyApplication$countTime$$inlined$timerTask$1 extends TimerTask {
    public void run() {
      MyApplication$countTime$$inlined$timerTask$1 myApplication$countTime$$inlined$timerTask$1 = this;
      AppConfig.INSTANCE.setSysTime(AppConfig.INSTANCE.getSysTime() + 1000L);
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/app/MyApplication$getSysTime$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/main/SysTimeBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MyApplication$getSysTime$1 extends RxSubscriber<SysTimeBean> {
    final MyApplication this$0;
    
    MyApplication$getSysTime$1() {
      super((Context)param1MyApplication, false);
    }
    
    protected void _onError(String param1String) {
      if (!NetworkUtils.isConnected()) {
        MyApplication myApplication = MyApplication.this;
        Context context = (Context)myApplication;
        String str = myApplication.getString(R.string.net_error_text1);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(context, str);
      } 
    }
    
    protected void _onNext(SysTimeBean param1SysTimeBean) {
      if (param1SysTimeBean != null) {
        MyApplication myApplication = MyApplication.this;
        if (param1SysTimeBean.code == 200) {
          AppConfig.INSTANCE.setSysTime(param1SysTimeBean.data * 1000L);
          String str = MyApplication.TAG;
          long l = AppConfig.INSTANCE.getSysTime();
          Log.e(str, "Time: " + l);
          myApplication.countTime();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\020\020\006\032\0020\0032\006\020\004\032\0020\005H\026¨\006\007"}, d2 = {"com/ltwoo/estep/app/MyApplication$onCreate$1", "Landroidx/lifecycle/DefaultLifecycleObserver;", "onStart", "", "owner", "Landroidx/lifecycle/LifecycleOwner;", "onStop", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MyApplication$onCreate$1 implements DefaultLifecycleObserver {
    final MyApplication this$0;
    
    public void onStart(LifecycleOwner param1LifecycleOwner) {
      Intrinsics.checkNotNullParameter(param1LifecycleOwner, "owner");
      super.onStart(param1LifecycleOwner);
      Log.e(MyApplication.TAG, "Entered foreground");
      if (NetworkUtils.isConnected())
        MyApplication.this.getSysTime(); 
    }
    
    public void onStop(LifecycleOwner param1LifecycleOwner) {
      Intrinsics.checkNotNullParameter(param1LifecycleOwner, "owner");
      super.onStop(param1LifecycleOwner);
      MyApplication.this.cancelCountTime();
      Log.e(MyApplication.TAG, "Entered background");
    }
  }
  
  @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
  static final class MyApplication$onCreate$2<T> implements Consumer {
    public static final MyApplication$onCreate$2<T> INSTANCE = new MyApplication$onCreate$2();
    
    public final void accept(Throwable param1Throwable) {
      Intrinsics.checkNotNullParameter(param1Throwable, "t");
      param1Throwable.printStackTrace();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\app\MyApplication.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */