package com.luck.picture.lib.thread;

import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Timer;
import java.util.TimerTask;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.Executor;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;

public final class PictureThreadUtils {
  private static final int CPU_COUNT;
  
  private static final Handler HANDLER = new Handler(Looper.getMainLooper());
  
  private static final Map<Task, ExecutorService> TASK_POOL_MAP;
  
  private static final Timer TIMER;
  
  private static final byte TYPE_CACHED = -2;
  
  private static final byte TYPE_CPU = -8;
  
  private static final byte TYPE_IO = -4;
  
  private static final Map<Integer, Map<Integer, ExecutorService>> TYPE_PRIORITY_POOLS = new HashMap<>();
  
  private static final byte TYPE_SINGLE = -1;
  
  private static Executor sDeliver;
  
  static {
    TASK_POOL_MAP = new ConcurrentHashMap<>();
    CPU_COUNT = Runtime.getRuntime().availableProcessors();
    TIMER = new Timer();
  }
  
  public static void cancel(Task paramTask) {
    if (paramTask == null)
      return; 
    paramTask.cancel();
  }
  
  public static void cancel(List<Task> paramList) {
    if (paramList != null && paramList.size() != 0)
      for (Task task : paramList) {
        if (task == null)
          continue; 
        task.cancel();
      }  
  }
  
  public static void cancel(ExecutorService paramExecutorService) {
    if (paramExecutorService instanceof ThreadPoolExecutor4Util) {
      for (Map.Entry<Task, ExecutorService> entry : TASK_POOL_MAP.entrySet()) {
        if (entry.getValue() == paramExecutorService)
          cancel((Task)entry.getKey()); 
      } 
    } else {
      Log.e("ThreadUtils", "The executorService is not ThreadUtils's pool.");
    } 
  }
  
  public static void cancel(Task... paramVarArgs) {
    if (paramVarArgs != null && paramVarArgs.length != 0) {
      int i = paramVarArgs.length;
      for (byte b = 0; b < i; b++) {
        Task task = paramVarArgs[b];
        if (task != null)
          task.cancel(); 
      } 
    } 
  }
  
  private static <T> void execute(ExecutorService paramExecutorService, Task<T> paramTask) {
    execute(paramExecutorService, paramTask, 0L, 0L, null);
  }
  
  private static <T> void execute(final ExecutorService pool, final Task<T> task, long paramLong1, long paramLong2, TimeUnit paramTimeUnit) {
    synchronized (TASK_POOL_MAP) {
      final TimerTask pool;
      if (null.get(task) != null) {
        Log.e("ThreadUtils", "Task can only be executed once.");
        return;
      } 
      null.put(task, pool);
      if (paramLong2 == 0L) {
        if (paramLong1 == 0L) {
          pool.execute(task);
        } else {
          timerTask = new TimerTask() {
              final ExecutorService val$pool;
              
              final PictureThreadUtils.Task val$task;
              
              public void run() {
                pool.execute(task);
              }
            };
          TIMER.schedule(timerTask, paramTimeUnit.toMillis(paramLong1));
        } 
      } else {
        task.setSchedule(true);
        timerTask = new TimerTask() {
            final ExecutorService val$pool;
            
            final PictureThreadUtils.Task val$task;
            
            public void run() {
              pool.execute(task);
            }
          };
        TIMER.scheduleAtFixedRate(timerTask, paramTimeUnit.toMillis(paramLong1), paramTimeUnit.toMillis(paramLong2));
      } 
      return;
    } 
  }
  
  private static <T> void executeAtFixedRate(ExecutorService paramExecutorService, Task<T> paramTask, long paramLong1, long paramLong2, TimeUnit paramTimeUnit) {
    execute(paramExecutorService, paramTask, paramLong1, paramLong2, paramTimeUnit);
  }
  
  public static <T> void executeByCached(Task<T> paramTask) {
    execute(getPoolByTypeAndPriority(-2), paramTask);
  }
  
  public static <T> void executeByCached(Task<T> paramTask, int paramInt) {
    execute(getPoolByTypeAndPriority(-2, paramInt), paramTask);
  }
  
  public static <T> void executeByCachedAtFixRate(Task<T> paramTask, long paramLong1, long paramLong2, TimeUnit paramTimeUnit) {
    executeAtFixedRate(getPoolByTypeAndPriority(-2), paramTask, paramLong1, paramLong2, paramTimeUnit);
  }
  
  public static <T> void executeByCachedAtFixRate(Task<T> paramTask, long paramLong1, long paramLong2, TimeUnit paramTimeUnit, int paramInt) {
    executeAtFixedRate(getPoolByTypeAndPriority(-2, paramInt), paramTask, paramLong1, paramLong2, paramTimeUnit);
  }
  
  public static <T> void executeByCachedAtFixRate(Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit) {
    executeAtFixedRate(getPoolByTypeAndPriority(-2), paramTask, 0L, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeByCachedAtFixRate(Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit, int paramInt) {
    executeAtFixedRate(getPoolByTypeAndPriority(-2, paramInt), paramTask, 0L, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeByCachedWithDelay(Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit) {
    executeWithDelay(getPoolByTypeAndPriority(-2), paramTask, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeByCachedWithDelay(Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit, int paramInt) {
    executeWithDelay(getPoolByTypeAndPriority(-2, paramInt), paramTask, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeByCpu(Task<T> paramTask) {
    execute(getPoolByTypeAndPriority(-8), paramTask);
  }
  
  public static <T> void executeByCpu(Task<T> paramTask, int paramInt) {
    execute(getPoolByTypeAndPriority(-8, paramInt), paramTask);
  }
  
  public static <T> void executeByCpuAtFixRate(Task<T> paramTask, long paramLong1, long paramLong2, TimeUnit paramTimeUnit) {
    executeAtFixedRate(getPoolByTypeAndPriority(-8), paramTask, paramLong1, paramLong2, paramTimeUnit);
  }
  
  public static <T> void executeByCpuAtFixRate(Task<T> paramTask, long paramLong1, long paramLong2, TimeUnit paramTimeUnit, int paramInt) {
    executeAtFixedRate(getPoolByTypeAndPriority(-8, paramInt), paramTask, paramLong1, paramLong2, paramTimeUnit);
  }
  
  public static <T> void executeByCpuAtFixRate(Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit) {
    executeAtFixedRate(getPoolByTypeAndPriority(-8), paramTask, 0L, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeByCpuAtFixRate(Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit, int paramInt) {
    executeAtFixedRate(getPoolByTypeAndPriority(-8, paramInt), paramTask, 0L, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeByCpuWithDelay(Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit) {
    executeWithDelay(getPoolByTypeAndPriority(-8), paramTask, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeByCpuWithDelay(Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit, int paramInt) {
    executeWithDelay(getPoolByTypeAndPriority(-8, paramInt), paramTask, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeByCustom(ExecutorService paramExecutorService, Task<T> paramTask) {
    execute(paramExecutorService, paramTask);
  }
  
  public static <T> void executeByCustomAtFixRate(ExecutorService paramExecutorService, Task<T> paramTask, long paramLong1, long paramLong2, TimeUnit paramTimeUnit) {
    executeAtFixedRate(paramExecutorService, paramTask, paramLong1, paramLong2, paramTimeUnit);
  }
  
  public static <T> void executeByCustomAtFixRate(ExecutorService paramExecutorService, Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit) {
    executeAtFixedRate(paramExecutorService, paramTask, 0L, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeByCustomWithDelay(ExecutorService paramExecutorService, Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit) {
    executeWithDelay(paramExecutorService, paramTask, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeByFixed(int paramInt, Task<T> paramTask) {
    execute(getPoolByTypeAndPriority(paramInt), paramTask);
  }
  
  public static <T> void executeByFixed(int paramInt1, Task<T> paramTask, int paramInt2) {
    execute(getPoolByTypeAndPriority(paramInt1, paramInt2), paramTask);
  }
  
  public static <T> void executeByFixedAtFixRate(int paramInt, Task<T> paramTask, long paramLong1, long paramLong2, TimeUnit paramTimeUnit) {
    executeAtFixedRate(getPoolByTypeAndPriority(paramInt), paramTask, paramLong1, paramLong2, paramTimeUnit);
  }
  
  public static <T> void executeByFixedAtFixRate(int paramInt1, Task<T> paramTask, long paramLong1, long paramLong2, TimeUnit paramTimeUnit, int paramInt2) {
    executeAtFixedRate(getPoolByTypeAndPriority(paramInt1, paramInt2), paramTask, paramLong1, paramLong2, paramTimeUnit);
  }
  
  public static <T> void executeByFixedAtFixRate(int paramInt, Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit) {
    executeAtFixedRate(getPoolByTypeAndPriority(paramInt), paramTask, 0L, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeByFixedAtFixRate(int paramInt1, Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit, int paramInt2) {
    executeAtFixedRate(getPoolByTypeAndPriority(paramInt1, paramInt2), paramTask, 0L, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeByFixedWithDelay(int paramInt, Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit) {
    executeWithDelay(getPoolByTypeAndPriority(paramInt), paramTask, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeByFixedWithDelay(int paramInt1, Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit, int paramInt2) {
    executeWithDelay(getPoolByTypeAndPriority(paramInt1, paramInt2), paramTask, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeByIo(Task<T> paramTask) {
    execute(getPoolByTypeAndPriority(-4), paramTask);
  }
  
  public static <T> void executeByIo(Task<T> paramTask, int paramInt) {
    execute(getPoolByTypeAndPriority(-4, paramInt), paramTask);
  }
  
  public static <T> void executeByIoAtFixRate(Task<T> paramTask, long paramLong1, long paramLong2, TimeUnit paramTimeUnit) {
    executeAtFixedRate(getPoolByTypeAndPriority(-4), paramTask, paramLong1, paramLong2, paramTimeUnit);
  }
  
  public static <T> void executeByIoAtFixRate(Task<T> paramTask, long paramLong1, long paramLong2, TimeUnit paramTimeUnit, int paramInt) {
    executeAtFixedRate(getPoolByTypeAndPriority(-4, paramInt), paramTask, paramLong1, paramLong2, paramTimeUnit);
  }
  
  public static <T> void executeByIoAtFixRate(Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit) {
    executeAtFixedRate(getPoolByTypeAndPriority(-4), paramTask, 0L, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeByIoAtFixRate(Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit, int paramInt) {
    executeAtFixedRate(getPoolByTypeAndPriority(-4, paramInt), paramTask, 0L, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeByIoWithDelay(Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit) {
    executeWithDelay(getPoolByTypeAndPriority(-4), paramTask, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeByIoWithDelay(Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit, int paramInt) {
    executeWithDelay(getPoolByTypeAndPriority(-4, paramInt), paramTask, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeBySingle(Task<T> paramTask) {
    execute(getPoolByTypeAndPriority(-1), paramTask);
  }
  
  public static <T> void executeBySingle(Task<T> paramTask, int paramInt) {
    execute(getPoolByTypeAndPriority(-1, paramInt), paramTask);
  }
  
  public static <T> void executeBySingleAtFixRate(Task<T> paramTask, long paramLong1, long paramLong2, TimeUnit paramTimeUnit) {
    executeAtFixedRate(getPoolByTypeAndPriority(-1), paramTask, paramLong1, paramLong2, paramTimeUnit);
  }
  
  public static <T> void executeBySingleAtFixRate(Task<T> paramTask, long paramLong1, long paramLong2, TimeUnit paramTimeUnit, int paramInt) {
    executeAtFixedRate(getPoolByTypeAndPriority(-1, paramInt), paramTask, paramLong1, paramLong2, paramTimeUnit);
  }
  
  public static <T> void executeBySingleAtFixRate(Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit) {
    executeAtFixedRate(getPoolByTypeAndPriority(-1), paramTask, 0L, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeBySingleAtFixRate(Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit, int paramInt) {
    executeAtFixedRate(getPoolByTypeAndPriority(-1, paramInt), paramTask, 0L, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeBySingleWithDelay(Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit) {
    executeWithDelay(getPoolByTypeAndPriority(-1), paramTask, paramLong, paramTimeUnit);
  }
  
  public static <T> void executeBySingleWithDelay(Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit, int paramInt) {
    executeWithDelay(getPoolByTypeAndPriority(-1, paramInt), paramTask, paramLong, paramTimeUnit);
  }
  
  private static <T> void executeWithDelay(ExecutorService paramExecutorService, Task<T> paramTask, long paramLong, TimeUnit paramTimeUnit) {
    execute(paramExecutorService, paramTask, paramLong, 0L, paramTimeUnit);
  }
  
  public static ExecutorService getCachedPool() {
    return getPoolByTypeAndPriority(-2);
  }
  
  public static ExecutorService getCachedPool(int paramInt) {
    return getPoolByTypeAndPriority(-2, paramInt);
  }
  
  public static ExecutorService getCpuPool() {
    return getPoolByTypeAndPriority(-8);
  }
  
  public static ExecutorService getCpuPool(int paramInt) {
    return getPoolByTypeAndPriority(-8, paramInt);
  }
  
  public static ExecutorService getFixedPool(int paramInt) {
    return getPoolByTypeAndPriority(paramInt);
  }
  
  public static ExecutorService getFixedPool(int paramInt1, int paramInt2) {
    return getPoolByTypeAndPriority(paramInt1, paramInt2);
  }
  
  private static Executor getGlobalDeliver() {
    if (sDeliver == null)
      sDeliver = new Executor() {
          public void execute(Runnable param1Runnable) {
            PictureThreadUtils.runOnUiThread(param1Runnable);
          }
        }; 
    return sDeliver;
  }
  
  public static ExecutorService getIoPool() {
    return getPoolByTypeAndPriority(-4);
  }
  
  public static ExecutorService getIoPool(int paramInt) {
    return getPoolByTypeAndPriority(-4, paramInt);
  }
  
  public static Handler getMainHandler() {
    return HANDLER;
  }
  
  private static ExecutorService getPoolByTypeAndPriority(int paramInt) {
    return getPoolByTypeAndPriority(paramInt, 5);
  }
  
  private static ExecutorService getPoolByTypeAndPriority(int paramInt1, int paramInt2) {
    synchronized (TYPE_PRIORITY_POOLS) {
      ExecutorService executorService;
      Map<Integer, ExecutorService> map = null.get(Integer.valueOf(paramInt1));
      if (map == null) {
        ConcurrentHashMap<Object, Object> concurrentHashMap = new ConcurrentHashMap<>();
        this();
        executorService = ThreadPoolExecutor4Util.createPool(paramInt1, paramInt2);
        concurrentHashMap.put(Integer.valueOf(paramInt2), executorService);
        null.put(Integer.valueOf(paramInt1), concurrentHashMap);
      } else {
        ExecutorService executorService1 = (ExecutorService)map.get(Integer.valueOf(paramInt2));
        executorService = executorService1;
        if (executorService1 == null) {
          executorService = ThreadPoolExecutor4Util.createPool(paramInt1, paramInt2);
          map.put(Integer.valueOf(paramInt2), executorService);
        } 
      } 
      return executorService;
    } 
  }
  
  public static ExecutorService getSinglePool() {
    return getPoolByTypeAndPriority(-1);
  }
  
  public static ExecutorService getSinglePool(int paramInt) {
    return getPoolByTypeAndPriority(-1, paramInt);
  }
  
  public static boolean isInUiThread() {
    boolean bool;
    if (Looper.myLooper() == Looper.getMainLooper()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static void runOnUiThread(Runnable paramRunnable) {
    if (Looper.myLooper() == Looper.getMainLooper()) {
      paramRunnable.run();
    } else {
      HANDLER.post(paramRunnable);
    } 
  }
  
  public static void runOnUiThreadDelayed(Runnable paramRunnable, long paramLong) {
    HANDLER.postDelayed(paramRunnable, paramLong);
  }
  
  public static void setDeliver(Executor paramExecutor) {
    sDeliver = paramExecutor;
  }
  
  private static final class LinkedBlockingQueue4Util extends LinkedBlockingQueue<Runnable> {
    private int mCapacity = Integer.MAX_VALUE;
    
    private volatile PictureThreadUtils.ThreadPoolExecutor4Util mPool;
    
    LinkedBlockingQueue4Util() {}
    
    LinkedBlockingQueue4Util(int param1Int) {}
    
    LinkedBlockingQueue4Util(boolean param1Boolean) {
      if (param1Boolean)
        this.mCapacity = 0; 
    }
    
    public boolean offer(Runnable param1Runnable) {
      return (this.mCapacity <= size() && this.mPool != null && this.mPool.getPoolSize() < this.mPool.getMaximumPoolSize()) ? false : super.offer(param1Runnable);
    }
  }
  
  public static abstract class SimpleTask<T> extends Task<T> {
    public void onCancel() {
      Log.e("ThreadUtils", "onCancel: " + Thread.currentThread());
    }
    
    public void onFail(Throwable param1Throwable) {
      Log.e("ThreadUtils", "onFail: ", param1Throwable);
    }
  }
  
  public static class SyncValue<T> {
    private AtomicBoolean mFlag = new AtomicBoolean();
    
    private CountDownLatch mLatch = new CountDownLatch(1);
    
    private T mValue;
    
    public T getValue() {
      if (!this.mFlag.get())
        try {
          this.mLatch.await();
        } catch (InterruptedException interruptedException) {
          interruptedException.printStackTrace();
        }  
      return this.mValue;
    }
    
    public T getValue(long param1Long, TimeUnit param1TimeUnit, T param1T) {
      if (!this.mFlag.get())
        try {
          this.mLatch.await(param1Long, param1TimeUnit);
        } catch (InterruptedException interruptedException) {
          interruptedException.printStackTrace();
          return param1T;
        }  
      return this.mValue;
    }
    
    public void setValue(T param1T) {
      if (this.mFlag.compareAndSet(false, true)) {
        this.mValue = param1T;
        this.mLatch.countDown();
      } 
    }
  }
  
  public static abstract class Task<T> implements Runnable {
    private static final int CANCELLED = 4;
    
    private static final int COMPLETING = 3;
    
    private static final int EXCEPTIONAL = 2;
    
    private static final int INTERRUPTED = 5;
    
    private static final int NEW = 0;
    
    private static final int RUNNING = 1;
    
    private static final int TIMEOUT = 6;
    
    private Executor deliver;
    
    private volatile boolean isSchedule;
    
    private OnTimeoutListener mTimeoutListener;
    
    private long mTimeoutMillis;
    
    private Timer mTimer;
    
    private volatile Thread runner;
    
    private final AtomicInteger state = new AtomicInteger(0);
    
    private Executor getDeliver() {
      Executor executor2 = this.deliver;
      Executor executor1 = executor2;
      if (executor2 == null)
        executor1 = PictureThreadUtils.getGlobalDeliver(); 
      return executor1;
    }
    
    private void setSchedule(boolean param1Boolean) {
      this.isSchedule = param1Boolean;
    }
    
    private void timeout() {
      synchronized (this.state) {
        if (this.state.get() > 1)
          return; 
        this.state.set(6);
        if (this.runner != null)
          this.runner.interrupt(); 
        return;
      } 
    }
    
    public void cancel() {
      cancel(true);
    }
    
    public void cancel(boolean param1Boolean) {
      synchronized (this.state) {
        if (this.state.get() > 1)
          return; 
        this.state.set(4);
        if (param1Boolean && this.runner != null)
          this.runner.interrupt(); 
        getDeliver().execute(new Runnable() {
              final PictureThreadUtils.Task this$0;
              
              public void run() {
                PictureThreadUtils.Task.this.onCancel();
                PictureThreadUtils.Task.this.onDone();
              }
            });
        return;
      } 
    }
    
    public abstract T doInBackground() throws Throwable;
    
    public boolean isCanceled() {
      boolean bool;
      if (this.state.get() >= 4) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public boolean isDone() {
      int i = this.state.get();
      boolean bool = true;
      if (i <= 1)
        bool = false; 
      return bool;
    }
    
    public abstract void onCancel();
    
    protected void onDone() {
      PictureThreadUtils.TASK_POOL_MAP.remove(this);
      Timer timer = this.mTimer;
      if (timer != null) {
        timer.cancel();
        this.mTimer = null;
        this.mTimeoutListener = null;
      } 
    }
    
    public abstract void onFail(Throwable param1Throwable);
    
    public abstract void onSuccess(T param1T);
    
    public void run() {
      if (this.isSchedule) {
        if (this.runner == null) {
          if (!this.state.compareAndSet(0, 1))
            return; 
          this.runner = Thread.currentThread();
          if (this.mTimeoutListener != null)
            Log.w("ThreadUtils", "Scheduled task doesn't support timeout."); 
        } else if (this.state.get() != 1) {
          return;
        } 
      } else {
        if (!this.state.compareAndSet(0, 1))
          return; 
        this.runner = Thread.currentThread();
        if (this.mTimeoutListener != null) {
          Timer timer = new Timer();
          this.mTimer = timer;
          timer.schedule(new TimerTask() {
                final PictureThreadUtils.Task this$0;
                
                public void run() {
                  if (!PictureThreadUtils.Task.this.isDone() && PictureThreadUtils.Task.this.mTimeoutListener != null) {
                    PictureThreadUtils.Task.this.timeout();
                    PictureThreadUtils.Task.this.mTimeoutListener.onTimeout();
                    PictureThreadUtils.Task.this.onDone();
                  } 
                }
              },  this.mTimeoutMillis);
        } 
      } 
      try {
      
      } catch (InterruptedException interruptedException) {
      
      } finally {
        Exception exception = null;
        if (!this.state.compareAndSet(1, 2))
          return; 
      } 
    }
    
    public Task<T> setDeliver(Executor param1Executor) {
      this.deliver = param1Executor;
      return this;
    }
    
    public Task<T> setTimeout(long param1Long, OnTimeoutListener param1OnTimeoutListener) {
      this.mTimeoutMillis = param1Long;
      this.mTimeoutListener = param1OnTimeoutListener;
      return this;
    }
    
    public static interface OnTimeoutListener {
      void onTimeout();
    }
  }
  
  class null extends TimerTask {
    final PictureThreadUtils.Task this$0;
    
    public void run() {
      if (!this.this$0.isDone() && this.this$0.mTimeoutListener != null) {
        this.this$0.timeout();
        this.this$0.mTimeoutListener.onTimeout();
        this.this$0.onDone();
      } 
    }
  }
  
  class null implements Runnable {
    final PictureThreadUtils.Task this$0;
    
    final Object val$result;
    
    public void run() {
      this.this$0.onSuccess(result);
    }
  }
  
  class null implements Runnable {
    final PictureThreadUtils.Task this$0;
    
    final Object val$result;
    
    public void run() {
      this.this$0.onSuccess(result);
      this.this$0.onDone();
    }
  }
  
  class null implements Runnable {
    final PictureThreadUtils.Task this$0;
    
    final Throwable val$throwable;
    
    public void run() {
      this.this$0.onFail(throwable);
      this.this$0.onDone();
    }
  }
  
  class null implements Runnable {
    final PictureThreadUtils.Task this$0;
    
    public void run() {
      this.this$0.onCancel();
      this.this$0.onDone();
    }
  }
  
  public static interface OnTimeoutListener {
    void onTimeout();
  }
  
  static final class ThreadPoolExecutor4Util extends ThreadPoolExecutor {
    private final AtomicInteger mSubmittedCount = new AtomicInteger();
    
    private PictureThreadUtils.LinkedBlockingQueue4Util mWorkQueue;
    
    ThreadPoolExecutor4Util(int param1Int1, int param1Int2, long param1Long, TimeUnit param1TimeUnit, PictureThreadUtils.LinkedBlockingQueue4Util param1LinkedBlockingQueue4Util, ThreadFactory param1ThreadFactory) {
      super(param1Int1, param1Int2, param1Long, param1TimeUnit, param1LinkedBlockingQueue4Util, param1ThreadFactory);
      PictureThreadUtils.LinkedBlockingQueue4Util.access$302(param1LinkedBlockingQueue4Util, this);
      this.mWorkQueue = param1LinkedBlockingQueue4Util;
    }
    
    private static ExecutorService createPool(int param1Int1, int param1Int2) {
      return (param1Int1 != -8) ? ((param1Int1 != -4) ? ((param1Int1 != -2) ? ((param1Int1 != -1) ? new ThreadPoolExecutor4Util(param1Int1, param1Int1, 0L, TimeUnit.MILLISECONDS, new PictureThreadUtils.LinkedBlockingQueue4Util(), new PictureThreadUtils.UtilsThreadFactory("fixed(" + param1Int1 + ")", param1Int2)) : new ThreadPoolExecutor4Util(1, 1, 0L, TimeUnit.MILLISECONDS, new PictureThreadUtils.LinkedBlockingQueue4Util(), new PictureThreadUtils.UtilsThreadFactory("single", param1Int2))) : new ThreadPoolExecutor4Util(0, 128, 60L, TimeUnit.SECONDS, new PictureThreadUtils.LinkedBlockingQueue4Util(true), new PictureThreadUtils.UtilsThreadFactory("cached", param1Int2))) : new ThreadPoolExecutor4Util(PictureThreadUtils.CPU_COUNT * 2 + 1, PictureThreadUtils.CPU_COUNT * 2 + 1, 30L, TimeUnit.SECONDS, new PictureThreadUtils.LinkedBlockingQueue4Util(), new PictureThreadUtils.UtilsThreadFactory("io", param1Int2))) : new ThreadPoolExecutor4Util(PictureThreadUtils.CPU_COUNT + 1, PictureThreadUtils.CPU_COUNT * 2 + 1, 30L, TimeUnit.SECONDS, new PictureThreadUtils.LinkedBlockingQueue4Util(true), new PictureThreadUtils.UtilsThreadFactory("cpu", param1Int2));
    }
    
    private int getSubmittedCount() {
      return this.mSubmittedCount.get();
    }
    
    protected void afterExecute(Runnable param1Runnable, Throwable param1Throwable) {
      this.mSubmittedCount.decrementAndGet();
      super.afterExecute(param1Runnable, param1Throwable);
    }
    
    public void execute(Runnable param1Runnable) {
      if (isShutdown())
        return; 
      this.mSubmittedCount.incrementAndGet();
      try {
        super.execute(param1Runnable);
      } catch (RejectedExecutionException rejectedExecutionException) {
        Log.e("ThreadUtils", "This will not happen!");
      } finally {
        param1Runnable = null;
      } 
    }
  }
  
  static final class UtilsThreadFactory extends AtomicLong implements ThreadFactory {
    private static final AtomicInteger POOL_NUMBER = new AtomicInteger(1);
    
    private static final long serialVersionUID = -9209200509960368598L;
    
    private final boolean isDaemon;
    
    private final String namePrefix;
    
    private final int priority;
    
    UtilsThreadFactory(String param1String, int param1Int) {
      this(param1String, param1Int, false);
    }
    
    UtilsThreadFactory(String param1String, int param1Int, boolean param1Boolean) {
      this.namePrefix = param1String + "-pool-" + POOL_NUMBER.getAndIncrement() + "-thread-";
      this.priority = param1Int;
      this.isDaemon = param1Boolean;
    }
    
    public Thread newThread(Runnable param1Runnable) {
      param1Runnable = new Thread(param1Runnable, this.namePrefix + getAndIncrement()) {
          final PictureThreadUtils.UtilsThreadFactory this$0;
          
          public void run() {
            try {
              super.run();
            } finally {
              Exception exception = null;
            } 
          }
        };
      param1Runnable.setDaemon(this.isDaemon);
      param1Runnable.setUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
            final PictureThreadUtils.UtilsThreadFactory this$0;
            
            public void uncaughtException(Thread param2Thread, Throwable param2Throwable) {
              System.out.println(param2Throwable);
            }
          });
      param1Runnable.setPriority(this.priority);
      return (Thread)param1Runnable;
    }
  }
  
  class null extends Thread {
    final PictureThreadUtils.UtilsThreadFactory this$0;
    
    null(Runnable param1Runnable, String param1String) {
      super(param1Runnable, param1String);
    }
    
    public void run() {
      try {
        super.run();
      } finally {
        Exception exception = null;
      } 
    }
  }
  
  class null implements Thread.UncaughtExceptionHandler {
    final PictureThreadUtils.UtilsThreadFactory this$0;
    
    public void uncaughtException(Thread param1Thread, Throwable param1Throwable) {
      System.out.println(param1Throwable);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\thread\PictureThreadUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */