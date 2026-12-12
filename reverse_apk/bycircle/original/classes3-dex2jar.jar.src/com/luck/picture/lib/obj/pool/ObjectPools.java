package com.luck.picture.lib.obj.pool;

import java.util.LinkedList;

public final class ObjectPools {
  public static interface Pool<T> {
    T acquire();
    
    void destroy();
    
    boolean release(T param1T);
  }
  
  public static class SimpleObjectPool<T> implements Pool<T> {
    private final LinkedList<T> mPool = new LinkedList<>();
    
    private boolean isInPool(T param1T) {
      return this.mPool.contains(param1T);
    }
    
    public T acquire() {
      return this.mPool.poll();
    }
    
    public void destroy() {
      this.mPool.clear();
    }
    
    public boolean release(T param1T) {
      return isInPool(param1T) ? false : this.mPool.add(param1T);
    }
  }
  
  public static class SynchronizedPool<T> extends SimpleObjectPool<T> {
    private final Object mLock = new Object();
    
    public T acquire() {
      synchronized (this.mLock) {
        return super.acquire();
      } 
    }
    
    public void destroy() {
      synchronized (this.mLock) {
        super.destroy();
        return;
      } 
    }
    
    public boolean release(T param1T) {
      synchronized (this.mLock) {
        return super.release(param1T);
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\obj\pool\ObjectPools.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */