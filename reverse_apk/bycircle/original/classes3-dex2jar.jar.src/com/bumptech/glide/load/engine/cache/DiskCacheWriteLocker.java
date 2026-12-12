package com.bumptech.glide.load.engine.cache;

import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.Map;
import java.util.Queue;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;

final class DiskCacheWriteLocker {
  private final Map<String, WriteLock> locks = new HashMap<>();
  
  private final WriteLockPool writeLockPool = new WriteLockPool();
  
  void acquire(String paramString) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield locks : Ljava/util/Map;
    //   6: aload_1
    //   7: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   12: checkcast com/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLock
    //   15: astore_3
    //   16: aload_3
    //   17: astore_2
    //   18: aload_3
    //   19: ifnonnull -> 42
    //   22: aload_0
    //   23: getfield writeLockPool : Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLockPool;
    //   26: invokevirtual obtain : ()Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLock;
    //   29: astore_2
    //   30: aload_0
    //   31: getfield locks : Ljava/util/Map;
    //   34: aload_1
    //   35: aload_2
    //   36: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   41: pop
    //   42: aload_2
    //   43: aload_2
    //   44: getfield interestedThreads : I
    //   47: iconst_1
    //   48: iadd
    //   49: putfield interestedThreads : I
    //   52: aload_0
    //   53: monitorexit
    //   54: aload_2
    //   55: getfield lock : Ljava/util/concurrent/locks/Lock;
    //   58: invokeinterface lock : ()V
    //   63: return
    //   64: astore_1
    //   65: aload_0
    //   66: monitorexit
    //   67: aload_1
    //   68: athrow
    // Exception table:
    //   from	to	target	type
    //   2	16	64	finally
    //   22	42	64	finally
    //   42	54	64	finally
    //   65	67	64	finally
  }
  
  void release(String paramString) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield locks : Ljava/util/Map;
    //   6: aload_1
    //   7: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   12: invokestatic checkNotNull : (Ljava/lang/Object;)Ljava/lang/Object;
    //   15: checkcast com/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLock
    //   18: astore_2
    //   19: aload_2
    //   20: getfield interestedThreads : I
    //   23: iconst_1
    //   24: if_icmplt -> 142
    //   27: aload_2
    //   28: aload_2
    //   29: getfield interestedThreads : I
    //   32: iconst_1
    //   33: isub
    //   34: putfield interestedThreads : I
    //   37: aload_2
    //   38: getfield interestedThreads : I
    //   41: ifne -> 130
    //   44: aload_0
    //   45: getfield locks : Ljava/util/Map;
    //   48: aload_1
    //   49: invokeinterface remove : (Ljava/lang/Object;)Ljava/lang/Object;
    //   54: checkcast com/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLock
    //   57: astore #4
    //   59: aload #4
    //   61: aload_2
    //   62: invokevirtual equals : (Ljava/lang/Object;)Z
    //   65: ifeq -> 80
    //   68: aload_0
    //   69: getfield writeLockPool : Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLockPool;
    //   72: aload #4
    //   74: invokevirtual offer : (Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLock;)V
    //   77: goto -> 130
    //   80: new java/lang/IllegalStateException
    //   83: astore #5
    //   85: new java/lang/StringBuilder
    //   88: astore_3
    //   89: aload_3
    //   90: ldc 'Removed the wrong lock, expected to remove: '
    //   92: invokespecial <init> : (Ljava/lang/String;)V
    //   95: aload #5
    //   97: aload_3
    //   98: aload_2
    //   99: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   102: ldc ', but actually removed: '
    //   104: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   107: aload #4
    //   109: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   112: ldc ', safeKey: '
    //   114: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   117: aload_1
    //   118: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   121: invokevirtual toString : ()Ljava/lang/String;
    //   124: invokespecial <init> : (Ljava/lang/String;)V
    //   127: aload #5
    //   129: athrow
    //   130: aload_0
    //   131: monitorexit
    //   132: aload_2
    //   133: getfield lock : Ljava/util/concurrent/locks/Lock;
    //   136: invokeinterface unlock : ()V
    //   141: return
    //   142: new java/lang/IllegalStateException
    //   145: astore_3
    //   146: new java/lang/StringBuilder
    //   149: astore #4
    //   151: aload #4
    //   153: ldc 'Cannot release a lock that is not held, safeKey: '
    //   155: invokespecial <init> : (Ljava/lang/String;)V
    //   158: aload_3
    //   159: aload #4
    //   161: aload_1
    //   162: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   165: ldc ', interestedThreads: '
    //   167: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   170: aload_2
    //   171: getfield interestedThreads : I
    //   174: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   177: invokevirtual toString : ()Ljava/lang/String;
    //   180: invokespecial <init> : (Ljava/lang/String;)V
    //   183: aload_3
    //   184: athrow
    //   185: astore_1
    //   186: aload_0
    //   187: monitorexit
    //   188: aload_1
    //   189: athrow
    // Exception table:
    //   from	to	target	type
    //   2	77	185	finally
    //   80	130	185	finally
    //   130	132	185	finally
    //   142	185	185	finally
    //   186	188	185	finally
  }
  
  private static class WriteLock {
    int interestedThreads;
    
    final Lock lock = new ReentrantLock();
  }
  
  private static class WriteLockPool {
    private static final int MAX_POOL_SIZE = 10;
    
    private final Queue<DiskCacheWriteLocker.WriteLock> pool = new ArrayDeque<>();
    
    DiskCacheWriteLocker.WriteLock obtain() {
      Queue<DiskCacheWriteLocker.WriteLock> queue;
      DiskCacheWriteLocker.WriteLock writeLock;
      synchronized (this.pool) {
        DiskCacheWriteLocker.WriteLock writeLock1 = this.pool.poll();
        writeLock = writeLock1;
        if (writeLock1 == null)
          writeLock = new DiskCacheWriteLocker.WriteLock(); 
        return writeLock;
      } 
    }
    
    void offer(DiskCacheWriteLocker.WriteLock param1WriteLock) {
      synchronized (this.pool) {
        if (this.pool.size() < 10)
          this.pool.offer(param1WriteLock); 
        return;
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\load\engine\cache\DiskCacheWriteLocker.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */