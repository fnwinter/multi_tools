package com.liulishuo.okdownload.core.breakpoint;

class RemitSyncToDBHelper {
  long delayMillis;
  
  private final RemitSyncExecutor executor;
  
  RemitSyncToDBHelper(RemitSyncExecutor.RemitAgent paramRemitAgent) {
    this(new RemitSyncExecutor(paramRemitAgent));
  }
  
  RemitSyncToDBHelper(RemitSyncExecutor paramRemitSyncExecutor) {
    this.executor = paramRemitSyncExecutor;
    this.delayMillis = 1500L;
  }
  
  void discard(int paramInt) {
    this.executor.removePostWithId(paramInt);
    this.executor.postRemoveInfo(paramInt);
  }
  
  void endAndEnsureToDB(int paramInt) {
    this.executor.removePostWithId(paramInt);
    try {
      boolean bool = this.executor.isFreeToDatabase(paramInt);
      if (bool)
        return; 
      this.executor.postSync(paramInt);
      return;
    } finally {
      this.executor.postRemoveFreeId(paramInt);
    } 
  }
  
  boolean isNotFreeToDatabase(int paramInt) {
    return this.executor.isFreeToDatabase(paramInt) ^ true;
  }
  
  void onTaskStart(int paramInt) {
    this.executor.removePostWithId(paramInt);
    this.executor.postSyncInfoDelay(paramInt, this.delayMillis);
  }
  
  void shutdown() {
    this.executor.shutdown();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\breakpoint\RemitSyncToDBHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */