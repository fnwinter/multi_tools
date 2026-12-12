package com.bumptech.glide.request;

public class ThumbnailRequestCoordinator implements RequestCoordinator, Request {
  private volatile Request full;
  
  private RequestCoordinator.RequestState fullState = RequestCoordinator.RequestState.CLEARED;
  
  private boolean isRunningDuringBegin;
  
  private final RequestCoordinator parent;
  
  private final Object requestLock;
  
  private volatile Request thumb;
  
  private RequestCoordinator.RequestState thumbState = RequestCoordinator.RequestState.CLEARED;
  
  public ThumbnailRequestCoordinator(Object paramObject, RequestCoordinator paramRequestCoordinator) {
    this.requestLock = paramObject;
    this.parent = paramRequestCoordinator;
  }
  
  private boolean parentCanNotifyCleared() {
    RequestCoordinator requestCoordinator = this.parent;
    return (requestCoordinator == null || requestCoordinator.canNotifyCleared(this));
  }
  
  private boolean parentCanNotifyStatusChanged() {
    RequestCoordinator requestCoordinator = this.parent;
    return (requestCoordinator == null || requestCoordinator.canNotifyStatusChanged(this));
  }
  
  private boolean parentCanSetImage() {
    RequestCoordinator requestCoordinator = this.parent;
    return (requestCoordinator == null || requestCoordinator.canSetImage(this));
  }
  
  public void begin() {
    synchronized (this.requestLock) {
      this.isRunningDuringBegin = true;
      try {
        if (this.fullState != RequestCoordinator.RequestState.SUCCESS && this.thumbState != RequestCoordinator.RequestState.RUNNING) {
          this.thumbState = RequestCoordinator.RequestState.RUNNING;
          this.thumb.begin();
        } 
        if (this.isRunningDuringBegin && this.fullState != RequestCoordinator.RequestState.RUNNING) {
          this.fullState = RequestCoordinator.RequestState.RUNNING;
          this.full.begin();
        } 
        return;
      } finally {
        this.isRunningDuringBegin = false;
      } 
    } 
  }
  
  public boolean canNotifyCleared(Request paramRequest) {
    synchronized (this.requestLock) {
      boolean bool;
      if (parentCanNotifyCleared() && paramRequest.equals(this.full) && this.fullState != RequestCoordinator.RequestState.PAUSED) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    } 
  }
  
  public boolean canNotifyStatusChanged(Request paramRequest) {
    synchronized (this.requestLock) {
      boolean bool;
      if (parentCanNotifyStatusChanged() && paramRequest.equals(this.full) && !isAnyResourceSet()) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    } 
  }
  
  public boolean canSetImage(Request paramRequest) {
    synchronized (this.requestLock) {
      boolean bool;
      if (parentCanSetImage() && (paramRequest.equals(this.full) || this.fullState != RequestCoordinator.RequestState.SUCCESS)) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    } 
  }
  
  public void clear() {
    synchronized (this.requestLock) {
      this.isRunningDuringBegin = false;
      this.fullState = RequestCoordinator.RequestState.CLEARED;
      this.thumbState = RequestCoordinator.RequestState.CLEARED;
      this.thumb.clear();
      this.full.clear();
      return;
    } 
  }
  
  public RequestCoordinator getRoot() {
    synchronized (this.requestLock) {
      RequestCoordinator requestCoordinator = this.parent;
      if (requestCoordinator != null) {
        requestCoordinator = requestCoordinator.getRoot();
      } else {
        requestCoordinator = this;
      } 
      return requestCoordinator;
    } 
  }
  
  public boolean isAnyResourceSet() {
    synchronized (this.requestLock) {
      if (this.thumb.isAnyResourceSet() || this.full.isAnyResourceSet())
        return true; 
      return false;
    } 
  }
  
  public boolean isCleared() {
    synchronized (this.requestLock) {
      boolean bool;
      if (this.fullState == RequestCoordinator.RequestState.CLEARED) {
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
      if (this.fullState == RequestCoordinator.RequestState.SUCCESS) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    } 
  }
  
  public boolean isEquivalentTo(Request paramRequest) {
    // Byte code:
    //   0: aload_1
    //   1: instanceof com/bumptech/glide/request/ThumbnailRequestCoordinator
    //   4: istore #4
    //   6: iconst_0
    //   7: istore_3
    //   8: iload_3
    //   9: istore_2
    //   10: iload #4
    //   12: ifeq -> 96
    //   15: aload_1
    //   16: checkcast com/bumptech/glide/request/ThumbnailRequestCoordinator
    //   19: astore_1
    //   20: aload_0
    //   21: getfield full : Lcom/bumptech/glide/request/Request;
    //   24: ifnonnull -> 39
    //   27: iload_3
    //   28: istore_2
    //   29: aload_1
    //   30: getfield full : Lcom/bumptech/glide/request/Request;
    //   33: ifnonnull -> 96
    //   36: goto -> 57
    //   39: iload_3
    //   40: istore_2
    //   41: aload_0
    //   42: getfield full : Lcom/bumptech/glide/request/Request;
    //   45: aload_1
    //   46: getfield full : Lcom/bumptech/glide/request/Request;
    //   49: invokeinterface isEquivalentTo : (Lcom/bumptech/glide/request/Request;)Z
    //   54: ifeq -> 96
    //   57: aload_0
    //   58: getfield thumb : Lcom/bumptech/glide/request/Request;
    //   61: ifnonnull -> 76
    //   64: iload_3
    //   65: istore_2
    //   66: aload_1
    //   67: getfield thumb : Lcom/bumptech/glide/request/Request;
    //   70: ifnonnull -> 96
    //   73: goto -> 94
    //   76: iload_3
    //   77: istore_2
    //   78: aload_0
    //   79: getfield thumb : Lcom/bumptech/glide/request/Request;
    //   82: aload_1
    //   83: getfield thumb : Lcom/bumptech/glide/request/Request;
    //   86: invokeinterface isEquivalentTo : (Lcom/bumptech/glide/request/Request;)Z
    //   91: ifeq -> 96
    //   94: iconst_1
    //   95: istore_2
    //   96: iload_2
    //   97: ireturn
  }
  
  public boolean isRunning() {
    synchronized (this.requestLock) {
      boolean bool;
      if (this.fullState == RequestCoordinator.RequestState.RUNNING) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    } 
  }
  
  public void onRequestFailed(Request paramRequest) {
    synchronized (this.requestLock) {
      if (!paramRequest.equals(this.full)) {
        this.thumbState = RequestCoordinator.RequestState.FAILED;
        return;
      } 
      this.fullState = RequestCoordinator.RequestState.FAILED;
      RequestCoordinator requestCoordinator = this.parent;
      if (requestCoordinator != null)
        requestCoordinator.onRequestFailed(this); 
      return;
    } 
  }
  
  public void onRequestSuccess(Request paramRequest) {
    synchronized (this.requestLock) {
      if (paramRequest.equals(this.thumb)) {
        this.thumbState = RequestCoordinator.RequestState.SUCCESS;
        return;
      } 
      this.fullState = RequestCoordinator.RequestState.SUCCESS;
      RequestCoordinator requestCoordinator = this.parent;
      if (requestCoordinator != null)
        requestCoordinator.onRequestSuccess(this); 
      if (!this.thumbState.isComplete())
        this.thumb.clear(); 
      return;
    } 
  }
  
  public void pause() {
    synchronized (this.requestLock) {
      if (!this.thumbState.isComplete()) {
        this.thumbState = RequestCoordinator.RequestState.PAUSED;
        this.thumb.pause();
      } 
      if (!this.fullState.isComplete()) {
        this.fullState = RequestCoordinator.RequestState.PAUSED;
        this.full.pause();
      } 
      return;
    } 
  }
  
  public void setRequests(Request paramRequest1, Request paramRequest2) {
    this.full = paramRequest1;
    this.thumb = paramRequest2;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\request\ThumbnailRequestCoordinator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */