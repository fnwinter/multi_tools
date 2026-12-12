package com.bumptech.glide.request;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.util.Log;
import com.bumptech.glide.GlideBuilder;
import com.bumptech.glide.GlideContext;
import com.bumptech.glide.Priority;
import com.bumptech.glide.load.DataSource;
import com.bumptech.glide.load.Key;
import com.bumptech.glide.load.Options;
import com.bumptech.glide.load.Transformation;
import com.bumptech.glide.load.engine.DiskCacheStrategy;
import com.bumptech.glide.load.engine.Engine;
import com.bumptech.glide.load.engine.GlideException;
import com.bumptech.glide.load.engine.Resource;
import com.bumptech.glide.load.resource.drawable.DrawableDecoderCompat;
import com.bumptech.glide.request.target.SizeReadyCallback;
import com.bumptech.glide.request.target.Target;
import com.bumptech.glide.request.transition.Transition;
import com.bumptech.glide.request.transition.TransitionFactory;
import com.bumptech.glide.util.LogTime;
import com.bumptech.glide.util.Util;
import com.bumptech.glide.util.pool.StateVerifier;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Executor;

public final class SingleRequest<R> implements Request, SizeReadyCallback, ResourceCallback {
  private static final String GLIDE_TAG = "Glide";
  
  private static final boolean IS_VERBOSE_LOGGABLE = Log.isLoggable("Request", 2);
  
  private static final String TAG = "Request";
  
  private final TransitionFactory<? super R> animationFactory;
  
  private final Executor callbackExecutor;
  
  private final Context context;
  
  private volatile Engine engine;
  
  private Drawable errorDrawable;
  
  private Drawable fallbackDrawable;
  
  private final GlideContext glideContext;
  
  private int height;
  
  private boolean isCallingCallbacks;
  
  private Engine.LoadStatus loadStatus;
  
  private final Object model;
  
  private final int overrideHeight;
  
  private final int overrideWidth;
  
  private Drawable placeholderDrawable;
  
  private final Priority priority;
  
  private final RequestCoordinator requestCoordinator;
  
  private final List<RequestListener<R>> requestListeners;
  
  private final Object requestLock;
  
  private final BaseRequestOptions<?> requestOptions;
  
  private RuntimeException requestOrigin;
  
  private Resource<R> resource;
  
  private long startTime;
  
  private final StateVerifier stateVerifier;
  
  private Status status;
  
  private final String tag;
  
  private final Target<R> target;
  
  private final RequestListener<R> targetListener;
  
  private final Class<R> transcodeClass;
  
  private int width;
  
  private SingleRequest(Context paramContext, GlideContext paramGlideContext, Object paramObject1, Object paramObject2, Class<R> paramClass, BaseRequestOptions<?> paramBaseRequestOptions, int paramInt1, int paramInt2, Priority paramPriority, Target<R> paramTarget, RequestListener<R> paramRequestListener, List<RequestListener<R>> paramList, RequestCoordinator paramRequestCoordinator, Engine paramEngine, TransitionFactory<? super R> paramTransitionFactory, Executor paramExecutor) {
    String str;
    if (IS_VERBOSE_LOGGABLE) {
      str = String.valueOf(hashCode());
    } else {
      str = null;
    } 
    this.tag = str;
    this.stateVerifier = StateVerifier.newInstance();
    this.requestLock = paramObject1;
    this.context = paramContext;
    this.glideContext = paramGlideContext;
    this.model = paramObject2;
    this.transcodeClass = paramClass;
    this.requestOptions = paramBaseRequestOptions;
    this.overrideWidth = paramInt1;
    this.overrideHeight = paramInt2;
    this.priority = paramPriority;
    this.target = paramTarget;
    this.targetListener = paramRequestListener;
    this.requestListeners = paramList;
    this.requestCoordinator = paramRequestCoordinator;
    this.engine = paramEngine;
    this.animationFactory = paramTransitionFactory;
    this.callbackExecutor = paramExecutor;
    this.status = Status.PENDING;
    if (this.requestOrigin == null && paramGlideContext.getExperiments().isEnabled(GlideBuilder.LogRequestOrigins.class))
      this.requestOrigin = new RuntimeException("Glide request origin trace"); 
  }
  
  private void assertNotCallingCallbacks() {
    if (!this.isCallingCallbacks)
      return; 
    throw new IllegalStateException("You can't start or clear loads in RequestListener or Target callbacks. If you're trying to start a fallback request when a load fails, use RequestBuilder#error(RequestBuilder). Otherwise consider posting your into() or clear() calls to the main thread using a Handler instead.");
  }
  
  private boolean canNotifyCleared() {
    RequestCoordinator requestCoordinator = this.requestCoordinator;
    return (requestCoordinator == null || requestCoordinator.canNotifyCleared(this));
  }
  
  private boolean canNotifyStatusChanged() {
    RequestCoordinator requestCoordinator = this.requestCoordinator;
    return (requestCoordinator == null || requestCoordinator.canNotifyStatusChanged(this));
  }
  
  private boolean canSetResource() {
    RequestCoordinator requestCoordinator = this.requestCoordinator;
    return (requestCoordinator == null || requestCoordinator.canSetImage(this));
  }
  
  private void cancel() {
    assertNotCallingCallbacks();
    this.stateVerifier.throwIfRecycled();
    this.target.removeCallback(this);
    Engine.LoadStatus loadStatus = this.loadStatus;
    if (loadStatus != null) {
      loadStatus.cancel();
      this.loadStatus = null;
    } 
  }
  
  private Drawable getErrorDrawable() {
    if (this.errorDrawable == null) {
      Drawable drawable = this.requestOptions.getErrorPlaceholder();
      this.errorDrawable = drawable;
      if (drawable == null && this.requestOptions.getErrorId() > 0)
        this.errorDrawable = loadDrawable(this.requestOptions.getErrorId()); 
    } 
    return this.errorDrawable;
  }
  
  private Drawable getFallbackDrawable() {
    if (this.fallbackDrawable == null) {
      Drawable drawable = this.requestOptions.getFallbackDrawable();
      this.fallbackDrawable = drawable;
      if (drawable == null && this.requestOptions.getFallbackId() > 0)
        this.fallbackDrawable = loadDrawable(this.requestOptions.getFallbackId()); 
    } 
    return this.fallbackDrawable;
  }
  
  private Drawable getPlaceholderDrawable() {
    if (this.placeholderDrawable == null) {
      Drawable drawable = this.requestOptions.getPlaceholderDrawable();
      this.placeholderDrawable = drawable;
      if (drawable == null && this.requestOptions.getPlaceholderId() > 0)
        this.placeholderDrawable = loadDrawable(this.requestOptions.getPlaceholderId()); 
    } 
    return this.placeholderDrawable;
  }
  
  private boolean isFirstReadyResource() {
    RequestCoordinator requestCoordinator = this.requestCoordinator;
    return (requestCoordinator == null || !requestCoordinator.getRoot().isAnyResourceSet());
  }
  
  private Drawable loadDrawable(int paramInt) {
    Resources.Theme theme;
    if (this.requestOptions.getTheme() != null) {
      theme = this.requestOptions.getTheme();
    } else {
      theme = this.context.getTheme();
    } 
    return DrawableDecoderCompat.getDrawable((Context)this.glideContext, paramInt, theme);
  }
  
  private void logV(String paramString) {
    Log.v("Request", paramString + " this: " + this.tag);
  }
  
  private static int maybeApplySizeMultiplier(int paramInt, float paramFloat) {
    if (paramInt != Integer.MIN_VALUE)
      paramInt = Math.round(paramFloat * paramInt); 
    return paramInt;
  }
  
  private void notifyLoadFailed() {
    RequestCoordinator requestCoordinator = this.requestCoordinator;
    if (requestCoordinator != null)
      requestCoordinator.onRequestFailed(this); 
  }
  
  private void notifyLoadSuccess() {
    RequestCoordinator requestCoordinator = this.requestCoordinator;
    if (requestCoordinator != null)
      requestCoordinator.onRequestSuccess(this); 
  }
  
  public static <R> SingleRequest<R> obtain(Context paramContext, GlideContext paramGlideContext, Object paramObject1, Object paramObject2, Class<R> paramClass, BaseRequestOptions<?> paramBaseRequestOptions, int paramInt1, int paramInt2, Priority paramPriority, Target<R> paramTarget, RequestListener<R> paramRequestListener, List<RequestListener<R>> paramList, RequestCoordinator paramRequestCoordinator, Engine paramEngine, TransitionFactory<? super R> paramTransitionFactory, Executor paramExecutor) {
    return new SingleRequest<>(paramContext, paramGlideContext, paramObject1, paramObject2, paramClass, paramBaseRequestOptions, paramInt1, paramInt2, paramPriority, paramTarget, paramRequestListener, paramList, paramRequestCoordinator, paramEngine, paramTransitionFactory, paramExecutor);
  }
  
  private void onLoadFailed(GlideException paramGlideException, int paramInt) {
    this.stateVerifier.throwIfRecycled();
    synchronized (this.requestLock) {
      paramGlideException.setOrigin(this.requestOrigin);
      int i = this.glideContext.getLogLevel();
      if (i <= paramInt) {
        StringBuilder stringBuilder = new StringBuilder();
        this("Load failed for ");
        Log.w("Glide", stringBuilder.append(this.model).append(" with size [").append(this.width).append("x").append(this.height).append("]").toString(), (Throwable)paramGlideException);
        if (i <= 4)
          paramGlideException.logRootCauses("Glide"); 
      } 
      this.loadStatus = null;
      this.status = Status.FAILED;
      boolean bool = true;
      this.isCallingCallbacks = true;
      try {
        List<RequestListener<R>> list = this.requestListeners;
        if (list != null) {
          Iterator<RequestListener<R>> iterator = list.iterator();
          paramInt = 0;
          while (true) {
            i = paramInt;
            if (iterator.hasNext()) {
              boolean bool1 = paramInt | ((RequestListener<R>)iterator.next()).onLoadFailed(paramGlideException, this.model, this.target, isFirstReadyResource());
              continue;
            } 
            break;
          } 
        } else {
          i = 0;
        } 
        RequestListener<R> requestListener = this.targetListener;
        if (requestListener != null && requestListener.onLoadFailed(paramGlideException, this.model, this.target, isFirstReadyResource())) {
          paramInt = bool;
        } else {
          paramInt = 0;
        } 
        if ((i | paramInt) == 0)
          setErrorPlaceholder(); 
        this.isCallingCallbacks = false;
        return;
      } finally {
        this.isCallingCallbacks = false;
      } 
    } 
  }
  
  private void onResourceReady(Resource<R> paramResource, R paramR, DataSource paramDataSource, boolean paramBoolean) {
    paramBoolean = isFirstReadyResource();
    this.status = Status.COMPLETE;
    this.resource = paramResource;
    if (this.glideContext.getLogLevel() <= 3)
      Log.d("Glide", "Finished loading " + paramR.getClass().getSimpleName() + " from " + paramDataSource + " for " + this.model + " with size [" + this.width + "x" + this.height + "] in " + LogTime.getElapsedMillis(this.startTime) + " ms"); 
    boolean bool = true;
    this.isCallingCallbacks = true;
    try {
      boolean bool1;
      boolean bool2;
      List<RequestListener<R>> list = this.requestListeners;
      if (list != null) {
        Iterator<RequestListener<R>> iterator = list.iterator();
        bool1 = false;
        while (true) {
          bool2 = bool1;
          if (iterator.hasNext()) {
            bool1 |= ((RequestListener<R>)iterator.next()).onResourceReady(paramR, this.model, this.target, paramDataSource, paramBoolean);
            continue;
          } 
          break;
        } 
      } else {
        bool2 = false;
      } 
      RequestListener<R> requestListener = this.targetListener;
      if (requestListener != null && requestListener.onResourceReady(paramR, this.model, this.target, paramDataSource, paramBoolean)) {
        bool1 = bool;
      } else {
        bool1 = false;
      } 
      if ((bool1 | bool2) == 0) {
        Transition transition = this.animationFactory.build(paramDataSource, paramBoolean);
        this.target.onResourceReady(paramR, transition);
      } 
      this.isCallingCallbacks = false;
      return;
    } finally {
      this.isCallingCallbacks = false;
    } 
  }
  
  private void setErrorPlaceholder() {
    if (!canNotifyStatusChanged())
      return; 
    if (this.model == null) {
      drawable2 = getFallbackDrawable();
    } else {
      drawable2 = null;
    } 
    Drawable drawable1 = drawable2;
    if (drawable2 == null)
      drawable1 = getErrorDrawable(); 
    Drawable drawable2 = drawable1;
    if (drawable1 == null)
      drawable2 = getPlaceholderDrawable(); 
    this.target.onLoadFailed(drawable2);
  }
  
  public void begin() {
    synchronized (this.requestLock) {
      assertNotCallingCallbacks();
      this.stateVerifier.throwIfRecycled();
      this.startTime = LogTime.getLogTime();
      if (this.model == null) {
        byte b;
        if (Util.isValidDimensions(this.overrideWidth, this.overrideHeight)) {
          this.width = this.overrideWidth;
          this.height = this.overrideHeight;
        } 
        if (getFallbackDrawable() == null) {
          b = 5;
        } else {
          b = 3;
        } 
        GlideException glideException = new GlideException();
        this("Received null model");
        onLoadFailed(glideException, b);
        return;
      } 
      if (this.status != Status.RUNNING) {
        if (this.status == Status.COMPLETE) {
          onResourceReady(this.resource, DataSource.MEMORY_CACHE, false);
          return;
        } 
        this.status = Status.WAITING_FOR_SIZE;
        if (Util.isValidDimensions(this.overrideWidth, this.overrideHeight)) {
          onSizeReady(this.overrideWidth, this.overrideHeight);
        } else {
          this.target.getSize(this);
        } 
        if ((this.status == Status.RUNNING || this.status == Status.WAITING_FOR_SIZE) && canNotifyStatusChanged())
          this.target.onLoadStarted(getPlaceholderDrawable()); 
        if (IS_VERBOSE_LOGGABLE) {
          StringBuilder stringBuilder = new StringBuilder();
          this("finished run method in ");
          logV(stringBuilder.append(LogTime.getElapsedMillis(this.startTime)).toString());
        } 
        return;
      } 
      IllegalArgumentException illegalArgumentException = new IllegalArgumentException();
      this("Cannot restart a running request");
      throw illegalArgumentException;
    } 
  }
  
  public void clear() {
    synchronized (this.requestLock) {
      assertNotCallingCallbacks();
      this.stateVerifier.throwIfRecycled();
      if (this.status == Status.CLEARED)
        return; 
      cancel();
      Resource<R> resource = this.resource;
      if (resource != null) {
        this.resource = null;
      } else {
        resource = null;
      } 
      if (canNotifyCleared())
        this.target.onLoadCleared(getPlaceholderDrawable()); 
      this.status = Status.CLEARED;
      if (resource != null)
        this.engine.release(resource); 
      return;
    } 
  }
  
  public Object getLock() {
    this.stateVerifier.throwIfRecycled();
    return this.requestLock;
  }
  
  public boolean isAnyResourceSet() {
    synchronized (this.requestLock) {
      boolean bool;
      if (this.status == Status.COMPLETE) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    } 
  }
  
  public boolean isCleared() {
    synchronized (this.requestLock) {
      boolean bool;
      if (this.status == Status.CLEARED) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    } 
  }
  
  public boolean isComplete() {
    synchronized (this.requestLock) {
      boolean bool;
      if (this.status == Status.COMPLETE) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    } 
  }
  
  public boolean isEquivalentTo(Request paramRequest) {
    if (!(paramRequest instanceof SingleRequest))
      return false; 
    synchronized (this.requestLock) {
      boolean bool;
      int i = this.overrideWidth;
      int j = this.overrideHeight;
      Object object = this.model;
      Class<R> clazz = this.transcodeClass;
      null = this.requestOptions;
      Priority priority = this.priority;
      List<RequestListener<R>> list = this.requestListeners;
      if (list != null) {
        bool = list.size();
      } else {
        bool = false;
      } 
      SingleRequest singleRequest = (SingleRequest)paramRequest;
      synchronized (singleRequest.requestLock) {
        boolean bool1;
        boolean bool2;
        int k = singleRequest.overrideWidth;
        int m = singleRequest.overrideHeight;
        Object object1 = singleRequest.model;
        Class<R> clazz1 = singleRequest.transcodeClass;
        BaseRequestOptions<?> baseRequestOptions = singleRequest.requestOptions;
        null = singleRequest.priority;
        List<RequestListener<R>> list1 = singleRequest.requestListeners;
        if (list1 != null) {
          bool1 = list1.size();
        } else {
          bool1 = false;
        } 
        if (i == k && j == m && Util.bothModelsNullEquivalentOrEquals(object, object1) && clazz.equals(clazz1) && null.equals(baseRequestOptions) && priority == null && bool == bool1) {
          bool2 = true;
        } else {
          bool2 = false;
        } 
        return bool2;
      } 
    } 
  }
  
  public boolean isRunning() {
    synchronized (this.requestLock) {
      if (this.status == Status.RUNNING || this.status == Status.WAITING_FOR_SIZE)
        return true; 
      return false;
    } 
  }
  
  public void onLoadFailed(GlideException paramGlideException) {
    onLoadFailed(paramGlideException, 5);
  }
  
  public void onResourceReady(Resource<?> paramResource, DataSource paramDataSource, boolean paramBoolean) {
    // Byte code:
    //   0: aload_0
    //   1: getfield stateVerifier : Lcom/bumptech/glide/util/pool/StateVerifier;
    //   4: invokevirtual throwIfRecycled : ()V
    //   7: aconst_null
    //   8: astore #7
    //   10: aconst_null
    //   11: astore #6
    //   13: aload #7
    //   15: astore #5
    //   17: aload_0
    //   18: getfield requestLock : Ljava/lang/Object;
    //   21: astore #8
    //   23: aload #7
    //   25: astore #5
    //   27: aload #8
    //   29: monitorenter
    //   30: aload #6
    //   32: astore #5
    //   34: aload_0
    //   35: aconst_null
    //   36: putfield loadStatus : Lcom/bumptech/glide/load/engine/Engine$LoadStatus;
    //   39: aload_1
    //   40: ifnonnull -> 112
    //   43: aload #6
    //   45: astore #5
    //   47: new com/bumptech/glide/load/engine/GlideException
    //   50: astore_2
    //   51: aload #6
    //   53: astore #5
    //   55: new java/lang/StringBuilder
    //   58: astore_1
    //   59: aload #6
    //   61: astore #5
    //   63: aload_1
    //   64: ldc_w 'Expected to receive a Resource<R> with an object of '
    //   67: invokespecial <init> : (Ljava/lang/String;)V
    //   70: aload #6
    //   72: astore #5
    //   74: aload_2
    //   75: aload_1
    //   76: aload_0
    //   77: getfield transcodeClass : Ljava/lang/Class;
    //   80: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   83: ldc_w ' inside, but instead got null.'
    //   86: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   89: invokevirtual toString : ()Ljava/lang/String;
    //   92: invokespecial <init> : (Ljava/lang/String;)V
    //   95: aload #6
    //   97: astore #5
    //   99: aload_0
    //   100: aload_2
    //   101: invokevirtual onLoadFailed : (Lcom/bumptech/glide/load/engine/GlideException;)V
    //   104: aload #6
    //   106: astore #5
    //   108: aload #8
    //   110: monitorexit
    //   111: return
    //   112: aload #6
    //   114: astore #5
    //   116: aload_1
    //   117: invokeinterface get : ()Ljava/lang/Object;
    //   122: astore #7
    //   124: aload #7
    //   126: ifnull -> 215
    //   129: aload #6
    //   131: astore #5
    //   133: aload_0
    //   134: getfield transcodeClass : Ljava/lang/Class;
    //   137: aload #7
    //   139: invokevirtual getClass : ()Ljava/lang/Class;
    //   142: invokevirtual isAssignableFrom : (Ljava/lang/Class;)Z
    //   145: ifne -> 151
    //   148: goto -> 215
    //   151: aload #6
    //   153: astore #5
    //   155: aload_0
    //   156: invokespecial canSetResource : ()Z
    //   159: istore #4
    //   161: iload #4
    //   163: ifne -> 194
    //   166: aload_0
    //   167: aconst_null
    //   168: putfield resource : Lcom/bumptech/glide/load/engine/Resource;
    //   171: aload_0
    //   172: getstatic com/bumptech/glide/request/SingleRequest$Status.COMPLETE : Lcom/bumptech/glide/request/SingleRequest$Status;
    //   175: putfield status : Lcom/bumptech/glide/request/SingleRequest$Status;
    //   178: aload #8
    //   180: monitorexit
    //   181: aload_1
    //   182: ifnull -> 193
    //   185: aload_0
    //   186: getfield engine : Lcom/bumptech/glide/load/engine/Engine;
    //   189: aload_1
    //   190: invokevirtual release : (Lcom/bumptech/glide/load/engine/Resource;)V
    //   193: return
    //   194: aload #6
    //   196: astore #5
    //   198: aload_0
    //   199: aload_1
    //   200: aload #7
    //   202: aload_2
    //   203: iload_3
    //   204: invokespecial onResourceReady : (Lcom/bumptech/glide/load/engine/Resource;Ljava/lang/Object;Lcom/bumptech/glide/load/DataSource;Z)V
    //   207: aload #6
    //   209: astore #5
    //   211: aload #8
    //   213: monitorexit
    //   214: return
    //   215: aload_0
    //   216: aconst_null
    //   217: putfield resource : Lcom/bumptech/glide/load/engine/Resource;
    //   220: new com/bumptech/glide/load/engine/GlideException
    //   223: astore #5
    //   225: new java/lang/StringBuilder
    //   228: astore_2
    //   229: aload_2
    //   230: ldc_w 'Expected to receive an object of '
    //   233: invokespecial <init> : (Ljava/lang/String;)V
    //   236: aload_2
    //   237: aload_0
    //   238: getfield transcodeClass : Ljava/lang/Class;
    //   241: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   244: ldc_w ' but instead got '
    //   247: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   250: astore #6
    //   252: aload #7
    //   254: ifnull -> 266
    //   257: aload #7
    //   259: invokevirtual getClass : ()Ljava/lang/Class;
    //   262: astore_2
    //   263: goto -> 270
    //   266: ldc_w ''
    //   269: astore_2
    //   270: aload #6
    //   272: aload_2
    //   273: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   276: ldc_w '{'
    //   279: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   282: aload #7
    //   284: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   287: ldc_w '} inside Resource{'
    //   290: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   293: aload_1
    //   294: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   297: ldc_w '}.'
    //   300: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   303: astore #6
    //   305: aload #7
    //   307: ifnull -> 317
    //   310: ldc_w ''
    //   313: astore_2
    //   314: goto -> 321
    //   317: ldc_w ' To indicate failure return a null Resource object, rather than a Resource object containing null data.'
    //   320: astore_2
    //   321: aload #5
    //   323: aload #6
    //   325: aload_2
    //   326: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   329: invokevirtual toString : ()Ljava/lang/String;
    //   332: invokespecial <init> : (Ljava/lang/String;)V
    //   335: aload_0
    //   336: aload #5
    //   338: invokevirtual onLoadFailed : (Lcom/bumptech/glide/load/engine/GlideException;)V
    //   341: aload #8
    //   343: monitorexit
    //   344: aload_1
    //   345: ifnull -> 356
    //   348: aload_0
    //   349: getfield engine : Lcom/bumptech/glide/load/engine/Engine;
    //   352: aload_1
    //   353: invokevirtual release : (Lcom/bumptech/glide/load/engine/Resource;)V
    //   356: return
    //   357: astore_2
    //   358: goto -> 365
    //   361: astore_2
    //   362: aload #5
    //   364: astore_1
    //   365: aload_1
    //   366: astore #5
    //   368: aload #8
    //   370: monitorexit
    //   371: aload_1
    //   372: astore #5
    //   374: aload_2
    //   375: athrow
    //   376: astore_1
    //   377: aload #5
    //   379: ifnull -> 391
    //   382: aload_0
    //   383: getfield engine : Lcom/bumptech/glide/load/engine/Engine;
    //   386: aload #5
    //   388: invokevirtual release : (Lcom/bumptech/glide/load/engine/Resource;)V
    //   391: aload_1
    //   392: athrow
    // Exception table:
    //   from	to	target	type
    //   17	23	376	finally
    //   27	30	376	finally
    //   34	39	361	finally
    //   47	51	361	finally
    //   55	59	361	finally
    //   63	70	361	finally
    //   74	95	361	finally
    //   99	104	361	finally
    //   108	111	361	finally
    //   116	124	361	finally
    //   133	148	361	finally
    //   155	161	361	finally
    //   166	181	357	finally
    //   198	207	361	finally
    //   211	214	361	finally
    //   215	252	357	finally
    //   257	263	357	finally
    //   270	305	357	finally
    //   321	344	357	finally
    //   368	371	361	finally
    //   374	376	376	finally
  }
  
  public void onSizeReady(int paramInt1, int paramInt2) {
    Exception exception;
    this.stateVerifier.throwIfRecycled();
    Object object1 = this.requestLock;
    /* monitor enter ClassFileLocalVariableReferenceExpression{type=ObjectType{java/lang/Object}, name=null} */
    try {
      boolean bool7 = IS_VERBOSE_LOGGABLE;
      if (bool7) {
        StringBuilder stringBuilder = new StringBuilder();
        this("Got onSizeReady in ");
        logV(stringBuilder.append(LogTime.getElapsedMillis(this.startTime)).toString());
      } 
      if (this.status != Status.WAITING_FOR_SIZE) {
        /* monitor exit ClassFileLocalVariableReferenceExpression{type=ObjectType{java/lang/Object}, name=null} */
        return;
      } 
      this.status = Status.RUNNING;
      float f = this.requestOptions.getSizeMultiplier();
      this.width = maybeApplySizeMultiplier(paramInt1, f);
      this.height = maybeApplySizeMultiplier(paramInt2, f);
      if (bool7) {
        StringBuilder stringBuilder = new StringBuilder();
        this("finished setup for calling load in ");
        logV(stringBuilder.append(LogTime.getElapsedMillis(this.startTime)).toString());
      } 
      Engine engine = this.engine;
      GlideContext glideContext = this.glideContext;
      Object object = this.model;
      Key key = this.requestOptions.getSignature();
      paramInt2 = this.width;
      paramInt1 = this.height;
      Class<?> clazz = this.requestOptions.getResourceClass();
      Class<R> clazz1 = this.transcodeClass;
      Priority priority = this.priority;
      DiskCacheStrategy diskCacheStrategy = this.requestOptions.getDiskCacheStrategy();
      Map<Class<?>, Transformation<?>> map = this.requestOptions.getTransformations();
      boolean bool4 = this.requestOptions.isTransformationRequired();
      boolean bool1 = this.requestOptions.isScaleOnlyOrNoTransform();
      Options options = this.requestOptions.getOptions();
      boolean bool6 = this.requestOptions.isMemoryCacheable();
      boolean bool2 = this.requestOptions.getUseUnlimitedSourceGeneratorsPool();
      boolean bool5 = this.requestOptions.getUseAnimationPool();
      boolean bool3 = this.requestOptions.getOnlyRetrieveFromCache();
      Executor executor = this.callbackExecutor;
      try {
        Engine.LoadStatus loadStatus = engine.load(glideContext, object, key, paramInt2, paramInt1, clazz, clazz1, priority, diskCacheStrategy, map, bool4, bool1, options, bool6, bool2, bool5, bool3, this, executor);
        Object object3 = object1;
        try {
          this.loadStatus = loadStatus;
          object3 = object1;
          if (this.status != Status.RUNNING) {
            object3 = object1;
            this.loadStatus = null;
          } 
          if (bool7) {
            object3 = object1;
            StringBuilder stringBuilder = new StringBuilder();
            object3 = object1;
            this("finished onSizeReady in ");
            object3 = object1;
            logV(stringBuilder.append(LogTime.getElapsedMillis(this.startTime)).toString());
          } 
          object3 = object1;
          return;
        } finally {
          loadStatus = null;
        } 
      } finally {}
    } finally {}
    Object object2 = object1;
    /* monitor exit ClassFileLocalVariableReferenceExpression{type=ObjectType{java/lang/Object}, name=null} */
    throw exception;
  }
  
  public void pause() {
    synchronized (this.requestLock) {
      if (isRunning())
        clear(); 
      return;
    } 
  }
  
  private enum Status {
    CLEARED, COMPLETE, FAILED, PENDING, RUNNING, WAITING_FOR_SIZE;
    
    private static final Status[] $VALUES;
    
    static {
      Status status6 = new Status("PENDING", 0);
      PENDING = status6;
      Status status2 = new Status("RUNNING", 1);
      RUNNING = status2;
      Status status1 = new Status("WAITING_FOR_SIZE", 2);
      WAITING_FOR_SIZE = status1;
      Status status3 = new Status("COMPLETE", 3);
      COMPLETE = status3;
      Status status4 = new Status("FAILED", 4);
      FAILED = status4;
      Status status5 = new Status("CLEARED", 5);
      CLEARED = status5;
      $VALUES = new Status[] { status6, status2, status1, status3, status4, status5 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\request\SingleRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */