package com.liulishuo.okdownload.core.file;

import com.liulishuo.okdownload.core.Util;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.locks.LockSupport;

public class FileLock {
  private static final String TAG = "FileLock";
  
  private static final long WAIT_RELEASE_LOCK_NANO = TimeUnit.MILLISECONDS.toNanos(100L);
  
  private final Map<String, AtomicInteger> fileLockCountMap;
  
  private final Map<String, Thread> waitThreadForFileLockMap;
  
  FileLock() {
    this(new HashMap<>(), new HashMap<>());
  }
  
  FileLock(Map<String, AtomicInteger> paramMap, Map<String, Thread> paramMap1) {
    this.fileLockCountMap = paramMap;
    this.waitThreadForFileLockMap = paramMap1;
  }
  
  public void decreaseLock(String paramString) {
    synchronized (this.fileLockCountMap) {
      AtomicInteger atomicInteger = this.fileLockCountMap.get(paramString);
      if (atomicInteger != null && atomicInteger.decrementAndGet() == 0) {
        Util.d("FileLock", "decreaseLock decrease lock-count to 0 " + paramString);
        synchronized (this.waitThreadForFileLockMap) {
          Thread thread = this.waitThreadForFileLockMap.get(paramString);
          if (thread != null)
            this.waitThreadForFileLockMap.remove(paramString); 
          if (thread != null) {
            Util.d("FileLock", "decreaseLock " + paramString + " unpark locked thread " + atomicInteger);
            unpark(thread);
          } 
          synchronized (this.fileLockCountMap) {
            this.fileLockCountMap.remove(paramString);
          } 
        } 
      } 
      return;
    } 
  }
  
  public void increaseLock(String paramString) {
    Map<String, AtomicInteger> map;
    AtomicInteger atomicInteger;
    synchronized (this.fileLockCountMap) {
      AtomicInteger atomicInteger1 = this.fileLockCountMap.get(paramString);
      atomicInteger = atomicInteger1;
      if (atomicInteger1 == null) {
        atomicInteger = new AtomicInteger(0);
        synchronized (this.fileLockCountMap) {
          this.fileLockCountMap.put(paramString, atomicInteger);
        } 
      } 
      Util.d("FileLock", "increaseLock increase lock-count to " + atomicInteger.incrementAndGet() + paramString);
      return;
    } 
  }
  
  boolean isNotLocked(AtomicInteger paramAtomicInteger) {
    boolean bool;
    if (paramAtomicInteger.get() <= 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  void park() {
    LockSupport.park(Long.valueOf(WAIT_RELEASE_LOCK_NANO));
  }
  
  void unpark(Thread paramThread) {
    LockSupport.unpark(paramThread);
  }
  
  public void waitForRelease(String paramString) {
    synchronized (this.fileLockCountMap) {
      AtomicInteger atomicInteger = this.fileLockCountMap.get(paramString);
      if (atomicInteger == null || atomicInteger.get() <= 0)
        return; 
      synchronized (this.waitThreadForFileLockMap) {
        this.waitThreadForFileLockMap.put(paramString, Thread.currentThread());
        Util.d("FileLock", "waitForRelease start " + paramString);
        while (true) {
          if (isNotLocked(atomicInteger)) {
            Util.d("FileLock", "waitForRelease finish " + paramString);
            return;
          } 
          park();
        } 
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\file\FileLock.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */