package com.bumptech.glide.load.engine;

import androidx.core.util.Pools;
import com.bumptech.glide.load.DataSource;
import com.bumptech.glide.load.Key;
import com.bumptech.glide.load.engine.executor.GlideExecutor;
import com.bumptech.glide.request.ResourceCallback;
import com.bumptech.glide.util.Executors;
import com.bumptech.glide.util.pool.FactoryPools;
import com.bumptech.glide.util.pool.StateVerifier;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Executor;
import java.util.concurrent.atomic.AtomicInteger;

class EngineJob<R> implements DecodeJob.Callback<R>, FactoryPools.Poolable {
  private static final EngineResourceFactory DEFAULT_FACTORY = new EngineResourceFactory();
  
  private final GlideExecutor animationExecutor;
  
  final ResourceCallbacksAndExecutors cbs = new ResourceCallbacksAndExecutors();
  
  DataSource dataSource;
  
  private DecodeJob<R> decodeJob;
  
  private final GlideExecutor diskCacheExecutor;
  
  private final EngineJobListener engineJobListener;
  
  EngineResource<?> engineResource;
  
  private final EngineResourceFactory engineResourceFactory;
  
  GlideException exception;
  
  private boolean hasLoadFailed;
  
  private boolean hasResource;
  
  private boolean isCacheable;
  
  private volatile boolean isCancelled;
  
  private boolean isLoadedFromAlternateCacheKey;
  
  private Key key;
  
  private boolean onlyRetrieveFromCache;
  
  private final AtomicInteger pendingCallbacks = new AtomicInteger();
  
  private final Pools.Pool<EngineJob<?>> pool;
  
  private Resource<?> resource;
  
  private final EngineResource.ResourceListener resourceListener;
  
  private final GlideExecutor sourceExecutor;
  
  private final GlideExecutor sourceUnlimitedExecutor;
  
  private final StateVerifier stateVerifier = StateVerifier.newInstance();
  
  private boolean useAnimationPool;
  
  private boolean useUnlimitedSourceGeneratorPool;
  
  EngineJob(GlideExecutor paramGlideExecutor1, GlideExecutor paramGlideExecutor2, GlideExecutor paramGlideExecutor3, GlideExecutor paramGlideExecutor4, EngineJobListener paramEngineJobListener, EngineResource.ResourceListener paramResourceListener, Pools.Pool<EngineJob<?>> paramPool) {
    this(paramGlideExecutor1, paramGlideExecutor2, paramGlideExecutor3, paramGlideExecutor4, paramEngineJobListener, paramResourceListener, paramPool, DEFAULT_FACTORY);
  }
  
  EngineJob(GlideExecutor paramGlideExecutor1, GlideExecutor paramGlideExecutor2, GlideExecutor paramGlideExecutor3, GlideExecutor paramGlideExecutor4, EngineJobListener paramEngineJobListener, EngineResource.ResourceListener paramResourceListener, Pools.Pool<EngineJob<?>> paramPool, EngineResourceFactory paramEngineResourceFactory) {
    this.diskCacheExecutor = paramGlideExecutor1;
    this.sourceExecutor = paramGlideExecutor2;
    this.sourceUnlimitedExecutor = paramGlideExecutor3;
    this.animationExecutor = paramGlideExecutor4;
    this.engineJobListener = paramEngineJobListener;
    this.resourceListener = paramResourceListener;
    this.pool = paramPool;
    this.engineResourceFactory = paramEngineResourceFactory;
  }
  
  private GlideExecutor getActiveSourceExecutor() {
    GlideExecutor glideExecutor;
    if (this.useUnlimitedSourceGeneratorPool) {
      glideExecutor = this.sourceUnlimitedExecutor;
    } else if (this.useAnimationPool) {
      glideExecutor = this.animationExecutor;
    } else {
      glideExecutor = this.sourceExecutor;
    } 
    return glideExecutor;
  }
  
  private boolean isDone() {
    return (this.hasLoadFailed || this.hasResource || this.isCancelled);
  }
  
  private void release() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield key : Lcom/bumptech/glide/load/Key;
    //   6: ifnull -> 88
    //   9: aload_0
    //   10: getfield cbs : Lcom/bumptech/glide/load/engine/EngineJob$ResourceCallbacksAndExecutors;
    //   13: invokevirtual clear : ()V
    //   16: aload_0
    //   17: aconst_null
    //   18: putfield key : Lcom/bumptech/glide/load/Key;
    //   21: aload_0
    //   22: aconst_null
    //   23: putfield engineResource : Lcom/bumptech/glide/load/engine/EngineResource;
    //   26: aload_0
    //   27: aconst_null
    //   28: putfield resource : Lcom/bumptech/glide/load/engine/Resource;
    //   31: aload_0
    //   32: iconst_0
    //   33: putfield hasLoadFailed : Z
    //   36: aload_0
    //   37: iconst_0
    //   38: putfield isCancelled : Z
    //   41: aload_0
    //   42: iconst_0
    //   43: putfield hasResource : Z
    //   46: aload_0
    //   47: iconst_0
    //   48: putfield isLoadedFromAlternateCacheKey : Z
    //   51: aload_0
    //   52: getfield decodeJob : Lcom/bumptech/glide/load/engine/DecodeJob;
    //   55: iconst_0
    //   56: invokevirtual release : (Z)V
    //   59: aload_0
    //   60: aconst_null
    //   61: putfield decodeJob : Lcom/bumptech/glide/load/engine/DecodeJob;
    //   64: aload_0
    //   65: aconst_null
    //   66: putfield exception : Lcom/bumptech/glide/load/engine/GlideException;
    //   69: aload_0
    //   70: aconst_null
    //   71: putfield dataSource : Lcom/bumptech/glide/load/DataSource;
    //   74: aload_0
    //   75: getfield pool : Landroidx/core/util/Pools$Pool;
    //   78: aload_0
    //   79: invokeinterface release : (Ljava/lang/Object;)Z
    //   84: pop
    //   85: aload_0
    //   86: monitorexit
    //   87: return
    //   88: new java/lang/IllegalArgumentException
    //   91: astore_1
    //   92: aload_1
    //   93: invokespecial <init> : ()V
    //   96: aload_1
    //   97: athrow
    //   98: astore_1
    //   99: aload_0
    //   100: monitorexit
    //   101: aload_1
    //   102: athrow
    // Exception table:
    //   from	to	target	type
    //   2	85	98	finally
    //   88	98	98	finally
    //   99	101	98	finally
  }
  
  void addCallback(ResourceCallback paramResourceCallback, Executor paramExecutor) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield stateVerifier : Lcom/bumptech/glide/util/pool/StateVerifier;
    //   6: invokevirtual throwIfRecycled : ()V
    //   9: aload_0
    //   10: getfield cbs : Lcom/bumptech/glide/load/engine/EngineJob$ResourceCallbacksAndExecutors;
    //   13: aload_1
    //   14: aload_2
    //   15: invokevirtual add : (Lcom/bumptech/glide/request/ResourceCallback;Ljava/util/concurrent/Executor;)V
    //   18: aload_0
    //   19: getfield hasResource : Z
    //   22: ifeq -> 50
    //   25: aload_0
    //   26: iconst_1
    //   27: invokevirtual incrementPendingCallbacks : (I)V
    //   30: new com/bumptech/glide/load/engine/EngineJob$CallResourceReady
    //   33: astore_3
    //   34: aload_3
    //   35: aload_0
    //   36: aload_1
    //   37: invokespecial <init> : (Lcom/bumptech/glide/load/engine/EngineJob;Lcom/bumptech/glide/request/ResourceCallback;)V
    //   40: aload_2
    //   41: aload_3
    //   42: invokeinterface execute : (Ljava/lang/Runnable;)V
    //   47: goto -> 93
    //   50: aload_0
    //   51: getfield hasLoadFailed : Z
    //   54: ifeq -> 82
    //   57: aload_0
    //   58: iconst_1
    //   59: invokevirtual incrementPendingCallbacks : (I)V
    //   62: new com/bumptech/glide/load/engine/EngineJob$CallLoadFailed
    //   65: astore_3
    //   66: aload_3
    //   67: aload_0
    //   68: aload_1
    //   69: invokespecial <init> : (Lcom/bumptech/glide/load/engine/EngineJob;Lcom/bumptech/glide/request/ResourceCallback;)V
    //   72: aload_2
    //   73: aload_3
    //   74: invokeinterface execute : (Ljava/lang/Runnable;)V
    //   79: goto -> 93
    //   82: aload_0
    //   83: getfield isCancelled : Z
    //   86: iconst_1
    //   87: ixor
    //   88: ldc 'Cannot add callbacks to a cancelled EngineJob'
    //   90: invokestatic checkArgument : (ZLjava/lang/String;)V
    //   93: aload_0
    //   94: monitorexit
    //   95: return
    //   96: astore_1
    //   97: aload_0
    //   98: monitorexit
    //   99: aload_1
    //   100: athrow
    // Exception table:
    //   from	to	target	type
    //   2	47	96	finally
    //   50	79	96	finally
    //   82	93	96	finally
    //   97	99	96	finally
  }
  
  void callCallbackOnLoadFailed(ResourceCallback paramResourceCallback) {
    try {
      return;
    } finally {
      paramResourceCallback = null;
    } 
  }
  
  void callCallbackOnResourceReady(ResourceCallback paramResourceCallback) {
    try {
      return;
    } finally {
      paramResourceCallback = null;
    } 
  }
  
  void cancel() {
    if (isDone())
      return; 
    this.isCancelled = true;
    this.decodeJob.cancel();
    this.engineJobListener.onEngineJobCancelled(this, this.key);
  }
  
  void decrementPendingCallbacks() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield stateVerifier : Lcom/bumptech/glide/util/pool/StateVerifier;
    //   6: invokevirtual throwIfRecycled : ()V
    //   9: aload_0
    //   10: invokespecial isDone : ()Z
    //   13: ldc 'Not yet complete!'
    //   15: invokestatic checkArgument : (ZLjava/lang/String;)V
    //   18: aload_0
    //   19: getfield pendingCallbacks : Ljava/util/concurrent/atomic/AtomicInteger;
    //   22: invokevirtual decrementAndGet : ()I
    //   25: istore_1
    //   26: iload_1
    //   27: iflt -> 35
    //   30: iconst_1
    //   31: istore_2
    //   32: goto -> 37
    //   35: iconst_0
    //   36: istore_2
    //   37: iload_2
    //   38: ldc 'Can't decrement below 0'
    //   40: invokestatic checkArgument : (ZLjava/lang/String;)V
    //   43: iload_1
    //   44: ifne -> 59
    //   47: aload_0
    //   48: getfield engineResource : Lcom/bumptech/glide/load/engine/EngineResource;
    //   51: astore_3
    //   52: aload_0
    //   53: invokespecial release : ()V
    //   56: goto -> 61
    //   59: aconst_null
    //   60: astore_3
    //   61: aload_0
    //   62: monitorexit
    //   63: aload_3
    //   64: ifnull -> 71
    //   67: aload_3
    //   68: invokevirtual release : ()V
    //   71: return
    //   72: astore_3
    //   73: aload_0
    //   74: monitorexit
    //   75: aload_3
    //   76: athrow
    // Exception table:
    //   from	to	target	type
    //   2	26	72	finally
    //   37	43	72	finally
    //   47	56	72	finally
    //   61	63	72	finally
    //   73	75	72	finally
  }
  
  public StateVerifier getVerifier() {
    return this.stateVerifier;
  }
  
  void incrementPendingCallbacks(int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: invokespecial isDone : ()Z
    //   6: ldc 'Not yet complete!'
    //   8: invokestatic checkArgument : (ZLjava/lang/String;)V
    //   11: aload_0
    //   12: getfield pendingCallbacks : Ljava/util/concurrent/atomic/AtomicInteger;
    //   15: iload_1
    //   16: invokevirtual getAndAdd : (I)I
    //   19: ifne -> 35
    //   22: aload_0
    //   23: getfield engineResource : Lcom/bumptech/glide/load/engine/EngineResource;
    //   26: astore_2
    //   27: aload_2
    //   28: ifnull -> 35
    //   31: aload_2
    //   32: invokevirtual acquire : ()V
    //   35: aload_0
    //   36: monitorexit
    //   37: return
    //   38: astore_2
    //   39: aload_0
    //   40: monitorexit
    //   41: aload_2
    //   42: athrow
    // Exception table:
    //   from	to	target	type
    //   2	27	38	finally
    //   31	35	38	finally
    //   39	41	38	finally
  }
  
  EngineJob<R> init(Key paramKey, boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3, boolean paramBoolean4) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_1
    //   4: putfield key : Lcom/bumptech/glide/load/Key;
    //   7: aload_0
    //   8: iload_2
    //   9: putfield isCacheable : Z
    //   12: aload_0
    //   13: iload_3
    //   14: putfield useUnlimitedSourceGeneratorPool : Z
    //   17: aload_0
    //   18: iload #4
    //   20: putfield useAnimationPool : Z
    //   23: aload_0
    //   24: iload #5
    //   26: putfield onlyRetrieveFromCache : Z
    //   29: aload_0
    //   30: monitorexit
    //   31: aload_0
    //   32: areturn
    //   33: astore_1
    //   34: aload_0
    //   35: monitorexit
    //   36: aload_1
    //   37: athrow
    // Exception table:
    //   from	to	target	type
    //   2	29	33	finally
    //   34	36	33	finally
  }
  
  boolean isCancelled() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield isCancelled : Z
    //   6: istore_1
    //   7: aload_0
    //   8: monitorexit
    //   9: iload_1
    //   10: ireturn
    //   11: astore_2
    //   12: aload_0
    //   13: monitorexit
    //   14: aload_2
    //   15: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	11	finally
    //   12	14	11	finally
  }
  
  void notifyCallbacksOfException() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield stateVerifier : Lcom/bumptech/glide/util/pool/StateVerifier;
    //   6: invokevirtual throwIfRecycled : ()V
    //   9: aload_0
    //   10: getfield isCancelled : Z
    //   13: ifeq -> 23
    //   16: aload_0
    //   17: invokespecial release : ()V
    //   20: aload_0
    //   21: monitorexit
    //   22: return
    //   23: aload_0
    //   24: getfield cbs : Lcom/bumptech/glide/load/engine/EngineJob$ResourceCallbacksAndExecutors;
    //   27: invokevirtual isEmpty : ()Z
    //   30: ifne -> 148
    //   33: aload_0
    //   34: getfield hasLoadFailed : Z
    //   37: ifne -> 135
    //   40: aload_0
    //   41: iconst_1
    //   42: putfield hasLoadFailed : Z
    //   45: aload_0
    //   46: getfield key : Lcom/bumptech/glide/load/Key;
    //   49: astore_2
    //   50: aload_0
    //   51: getfield cbs : Lcom/bumptech/glide/load/engine/EngineJob$ResourceCallbacksAndExecutors;
    //   54: invokevirtual copy : ()Lcom/bumptech/glide/load/engine/EngineJob$ResourceCallbacksAndExecutors;
    //   57: astore_1
    //   58: aload_0
    //   59: aload_1
    //   60: invokevirtual size : ()I
    //   63: iconst_1
    //   64: iadd
    //   65: invokevirtual incrementPendingCallbacks : (I)V
    //   68: aload_0
    //   69: monitorexit
    //   70: aload_0
    //   71: getfield engineJobListener : Lcom/bumptech/glide/load/engine/EngineJobListener;
    //   74: aload_0
    //   75: aload_2
    //   76: aconst_null
    //   77: invokeinterface onEngineJobComplete : (Lcom/bumptech/glide/load/engine/EngineJob;Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineResource;)V
    //   82: aload_1
    //   83: invokevirtual iterator : ()Ljava/util/Iterator;
    //   86: astore_1
    //   87: aload_1
    //   88: invokeinterface hasNext : ()Z
    //   93: ifeq -> 130
    //   96: aload_1
    //   97: invokeinterface next : ()Ljava/lang/Object;
    //   102: checkcast com/bumptech/glide/load/engine/EngineJob$ResourceCallbackAndExecutor
    //   105: astore_2
    //   106: aload_2
    //   107: getfield executor : Ljava/util/concurrent/Executor;
    //   110: new com/bumptech/glide/load/engine/EngineJob$CallLoadFailed
    //   113: dup
    //   114: aload_0
    //   115: aload_2
    //   116: getfield cb : Lcom/bumptech/glide/request/ResourceCallback;
    //   119: invokespecial <init> : (Lcom/bumptech/glide/load/engine/EngineJob;Lcom/bumptech/glide/request/ResourceCallback;)V
    //   122: invokeinterface execute : (Ljava/lang/Runnable;)V
    //   127: goto -> 87
    //   130: aload_0
    //   131: invokevirtual decrementPendingCallbacks : ()V
    //   134: return
    //   135: new java/lang/IllegalStateException
    //   138: astore_1
    //   139: aload_1
    //   140: ldc_w 'Already failed once'
    //   143: invokespecial <init> : (Ljava/lang/String;)V
    //   146: aload_1
    //   147: athrow
    //   148: new java/lang/IllegalStateException
    //   151: astore_1
    //   152: aload_1
    //   153: ldc_w 'Received an exception without any callbacks to notify'
    //   156: invokespecial <init> : (Ljava/lang/String;)V
    //   159: aload_1
    //   160: athrow
    //   161: astore_1
    //   162: aload_0
    //   163: monitorexit
    //   164: aload_1
    //   165: athrow
    // Exception table:
    //   from	to	target	type
    //   2	22	161	finally
    //   23	70	161	finally
    //   135	148	161	finally
    //   148	161	161	finally
    //   162	164	161	finally
  }
  
  void notifyCallbacksOfResult() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield stateVerifier : Lcom/bumptech/glide/util/pool/StateVerifier;
    //   6: invokevirtual throwIfRecycled : ()V
    //   9: aload_0
    //   10: getfield isCancelled : Z
    //   13: ifeq -> 32
    //   16: aload_0
    //   17: getfield resource : Lcom/bumptech/glide/load/engine/Resource;
    //   20: invokeinterface recycle : ()V
    //   25: aload_0
    //   26: invokespecial release : ()V
    //   29: aload_0
    //   30: monitorexit
    //   31: return
    //   32: aload_0
    //   33: getfield cbs : Lcom/bumptech/glide/load/engine/EngineJob$ResourceCallbacksAndExecutors;
    //   36: invokevirtual isEmpty : ()Z
    //   39: ifne -> 189
    //   42: aload_0
    //   43: getfield hasResource : Z
    //   46: ifne -> 176
    //   49: aload_0
    //   50: aload_0
    //   51: getfield engineResourceFactory : Lcom/bumptech/glide/load/engine/EngineJob$EngineResourceFactory;
    //   54: aload_0
    //   55: getfield resource : Lcom/bumptech/glide/load/engine/Resource;
    //   58: aload_0
    //   59: getfield isCacheable : Z
    //   62: aload_0
    //   63: getfield key : Lcom/bumptech/glide/load/Key;
    //   66: aload_0
    //   67: getfield resourceListener : Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;
    //   70: invokevirtual build : (Lcom/bumptech/glide/load/engine/Resource;ZLcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;)Lcom/bumptech/glide/load/engine/EngineResource;
    //   73: putfield engineResource : Lcom/bumptech/glide/load/engine/EngineResource;
    //   76: aload_0
    //   77: iconst_1
    //   78: putfield hasResource : Z
    //   81: aload_0
    //   82: getfield cbs : Lcom/bumptech/glide/load/engine/EngineJob$ResourceCallbacksAndExecutors;
    //   85: invokevirtual copy : ()Lcom/bumptech/glide/load/engine/EngineJob$ResourceCallbacksAndExecutors;
    //   88: astore_3
    //   89: aload_0
    //   90: aload_3
    //   91: invokevirtual size : ()I
    //   94: iconst_1
    //   95: iadd
    //   96: invokevirtual incrementPendingCallbacks : (I)V
    //   99: aload_0
    //   100: getfield key : Lcom/bumptech/glide/load/Key;
    //   103: astore_1
    //   104: aload_0
    //   105: getfield engineResource : Lcom/bumptech/glide/load/engine/EngineResource;
    //   108: astore_2
    //   109: aload_0
    //   110: monitorexit
    //   111: aload_0
    //   112: getfield engineJobListener : Lcom/bumptech/glide/load/engine/EngineJobListener;
    //   115: aload_0
    //   116: aload_1
    //   117: aload_2
    //   118: invokeinterface onEngineJobComplete : (Lcom/bumptech/glide/load/engine/EngineJob;Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineResource;)V
    //   123: aload_3
    //   124: invokevirtual iterator : ()Ljava/util/Iterator;
    //   127: astore_1
    //   128: aload_1
    //   129: invokeinterface hasNext : ()Z
    //   134: ifeq -> 171
    //   137: aload_1
    //   138: invokeinterface next : ()Ljava/lang/Object;
    //   143: checkcast com/bumptech/glide/load/engine/EngineJob$ResourceCallbackAndExecutor
    //   146: astore_2
    //   147: aload_2
    //   148: getfield executor : Ljava/util/concurrent/Executor;
    //   151: new com/bumptech/glide/load/engine/EngineJob$CallResourceReady
    //   154: dup
    //   155: aload_0
    //   156: aload_2
    //   157: getfield cb : Lcom/bumptech/glide/request/ResourceCallback;
    //   160: invokespecial <init> : (Lcom/bumptech/glide/load/engine/EngineJob;Lcom/bumptech/glide/request/ResourceCallback;)V
    //   163: invokeinterface execute : (Ljava/lang/Runnable;)V
    //   168: goto -> 128
    //   171: aload_0
    //   172: invokevirtual decrementPendingCallbacks : ()V
    //   175: return
    //   176: new java/lang/IllegalStateException
    //   179: astore_1
    //   180: aload_1
    //   181: ldc_w 'Already have resource'
    //   184: invokespecial <init> : (Ljava/lang/String;)V
    //   187: aload_1
    //   188: athrow
    //   189: new java/lang/IllegalStateException
    //   192: astore_1
    //   193: aload_1
    //   194: ldc_w 'Received a resource without any callbacks to notify'
    //   197: invokespecial <init> : (Ljava/lang/String;)V
    //   200: aload_1
    //   201: athrow
    //   202: astore_1
    //   203: aload_0
    //   204: monitorexit
    //   205: aload_1
    //   206: athrow
    // Exception table:
    //   from	to	target	type
    //   2	31	202	finally
    //   32	111	202	finally
    //   176	189	202	finally
    //   189	202	202	finally
    //   203	205	202	finally
  }
  
  public void onLoadFailed(GlideException paramGlideException) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_1
    //   4: putfield exception : Lcom/bumptech/glide/load/engine/GlideException;
    //   7: aload_0
    //   8: monitorexit
    //   9: aload_0
    //   10: invokevirtual notifyCallbacksOfException : ()V
    //   13: return
    //   14: astore_1
    //   15: aload_0
    //   16: monitorexit
    //   17: aload_1
    //   18: athrow
    // Exception table:
    //   from	to	target	type
    //   2	9	14	finally
    //   15	17	14	finally
  }
  
  public void onResourceReady(Resource<R> paramResource, DataSource paramDataSource, boolean paramBoolean) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_1
    //   4: putfield resource : Lcom/bumptech/glide/load/engine/Resource;
    //   7: aload_0
    //   8: aload_2
    //   9: putfield dataSource : Lcom/bumptech/glide/load/DataSource;
    //   12: aload_0
    //   13: iload_3
    //   14: putfield isLoadedFromAlternateCacheKey : Z
    //   17: aload_0
    //   18: monitorexit
    //   19: aload_0
    //   20: invokevirtual notifyCallbacksOfResult : ()V
    //   23: return
    //   24: astore_1
    //   25: aload_0
    //   26: monitorexit
    //   27: aload_1
    //   28: athrow
    // Exception table:
    //   from	to	target	type
    //   2	19	24	finally
    //   25	27	24	finally
  }
  
  boolean onlyRetrieveFromCache() {
    return this.onlyRetrieveFromCache;
  }
  
  void removeCallback(ResourceCallback paramResourceCallback) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield stateVerifier : Lcom/bumptech/glide/util/pool/StateVerifier;
    //   6: invokevirtual throwIfRecycled : ()V
    //   9: aload_0
    //   10: getfield cbs : Lcom/bumptech/glide/load/engine/EngineJob$ResourceCallbacksAndExecutors;
    //   13: aload_1
    //   14: invokevirtual remove : (Lcom/bumptech/glide/request/ResourceCallback;)V
    //   17: aload_0
    //   18: getfield cbs : Lcom/bumptech/glide/load/engine/EngineJob$ResourceCallbacksAndExecutors;
    //   21: invokevirtual isEmpty : ()Z
    //   24: ifeq -> 59
    //   27: aload_0
    //   28: invokevirtual cancel : ()V
    //   31: aload_0
    //   32: getfield hasResource : Z
    //   35: ifne -> 45
    //   38: aload_0
    //   39: getfield hasLoadFailed : Z
    //   42: ifeq -> 59
    //   45: aload_0
    //   46: getfield pendingCallbacks : Ljava/util/concurrent/atomic/AtomicInteger;
    //   49: invokevirtual get : ()I
    //   52: ifne -> 59
    //   55: aload_0
    //   56: invokespecial release : ()V
    //   59: aload_0
    //   60: monitorexit
    //   61: return
    //   62: astore_1
    //   63: aload_0
    //   64: monitorexit
    //   65: aload_1
    //   66: athrow
    // Exception table:
    //   from	to	target	type
    //   2	45	62	finally
    //   45	59	62	finally
    //   63	65	62	finally
  }
  
  public void reschedule(DecodeJob<?> paramDecodeJob) {
    getActiveSourceExecutor().execute(paramDecodeJob);
  }
  
  public void start(DecodeJob<R> paramDecodeJob) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_1
    //   4: putfield decodeJob : Lcom/bumptech/glide/load/engine/DecodeJob;
    //   7: aload_1
    //   8: invokevirtual willDecodeFromCache : ()Z
    //   11: ifeq -> 22
    //   14: aload_0
    //   15: getfield diskCacheExecutor : Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
    //   18: astore_2
    //   19: goto -> 27
    //   22: aload_0
    //   23: invokespecial getActiveSourceExecutor : ()Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
    //   26: astore_2
    //   27: aload_2
    //   28: aload_1
    //   29: invokevirtual execute : (Ljava/lang/Runnable;)V
    //   32: aload_0
    //   33: monitorexit
    //   34: return
    //   35: astore_1
    //   36: aload_0
    //   37: monitorexit
    //   38: aload_1
    //   39: athrow
    // Exception table:
    //   from	to	target	type
    //   2	19	35	finally
    //   22	27	35	finally
    //   27	32	35	finally
    //   36	38	35	finally
  }
  
  private class CallLoadFailed implements Runnable {
    private final ResourceCallback cb;
    
    final EngineJob this$0;
    
    CallLoadFailed(ResourceCallback param1ResourceCallback) {
      this.cb = param1ResourceCallback;
    }
    
    public void run() {
      synchronized (this.cb.getLock()) {
        synchronized (EngineJob.this) {
          if (EngineJob.this.cbs.contains(this.cb))
            EngineJob.this.callCallbackOnLoadFailed(this.cb); 
          EngineJob.this.decrementPendingCallbacks();
          return;
        } 
      } 
    }
  }
  
  private class CallResourceReady implements Runnable {
    private final ResourceCallback cb;
    
    final EngineJob this$0;
    
    CallResourceReady(ResourceCallback param1ResourceCallback) {
      this.cb = param1ResourceCallback;
    }
    
    public void run() {
      synchronized (this.cb.getLock()) {
        synchronized (EngineJob.this) {
          if (EngineJob.this.cbs.contains(this.cb)) {
            EngineJob.this.engineResource.acquire();
            EngineJob.this.callCallbackOnResourceReady(this.cb);
            EngineJob.this.removeCallback(this.cb);
          } 
          EngineJob.this.decrementPendingCallbacks();
          return;
        } 
      } 
    }
  }
  
  static class EngineResourceFactory {
    public <R> EngineResource<R> build(Resource<R> param1Resource, boolean param1Boolean, Key param1Key, EngineResource.ResourceListener param1ResourceListener) {
      return new EngineResource<>(param1Resource, param1Boolean, true, param1Key, param1ResourceListener);
    }
  }
  
  static final class ResourceCallbackAndExecutor {
    final ResourceCallback cb;
    
    final Executor executor;
    
    ResourceCallbackAndExecutor(ResourceCallback param1ResourceCallback, Executor param1Executor) {
      this.cb = param1ResourceCallback;
      this.executor = param1Executor;
    }
    
    public boolean equals(Object param1Object) {
      if (param1Object instanceof ResourceCallbackAndExecutor) {
        param1Object = param1Object;
        return this.cb.equals(((ResourceCallbackAndExecutor)param1Object).cb);
      } 
      return false;
    }
    
    public int hashCode() {
      return this.cb.hashCode();
    }
  }
  
  static final class ResourceCallbacksAndExecutors implements Iterable<ResourceCallbackAndExecutor> {
    private final List<EngineJob.ResourceCallbackAndExecutor> callbacksAndExecutors;
    
    ResourceCallbacksAndExecutors() {
      this(new ArrayList<>(2));
    }
    
    ResourceCallbacksAndExecutors(List<EngineJob.ResourceCallbackAndExecutor> param1List) {
      this.callbacksAndExecutors = param1List;
    }
    
    private static EngineJob.ResourceCallbackAndExecutor defaultCallbackAndExecutor(ResourceCallback param1ResourceCallback) {
      return new EngineJob.ResourceCallbackAndExecutor(param1ResourceCallback, Executors.directExecutor());
    }
    
    void add(ResourceCallback param1ResourceCallback, Executor param1Executor) {
      this.callbacksAndExecutors.add(new EngineJob.ResourceCallbackAndExecutor(param1ResourceCallback, param1Executor));
    }
    
    void clear() {
      this.callbacksAndExecutors.clear();
    }
    
    boolean contains(ResourceCallback param1ResourceCallback) {
      return this.callbacksAndExecutors.contains(defaultCallbackAndExecutor(param1ResourceCallback));
    }
    
    ResourceCallbacksAndExecutors copy() {
      return new ResourceCallbacksAndExecutors(new ArrayList<>(this.callbacksAndExecutors));
    }
    
    boolean isEmpty() {
      return this.callbacksAndExecutors.isEmpty();
    }
    
    public Iterator<EngineJob.ResourceCallbackAndExecutor> iterator() {
      return this.callbacksAndExecutors.iterator();
    }
    
    void remove(ResourceCallback param1ResourceCallback) {
      this.callbacksAndExecutors.remove(defaultCallbackAndExecutor(param1ResourceCallback));
    }
    
    int size() {
      return this.callbacksAndExecutors.size();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\load\engine\EngineJob.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */