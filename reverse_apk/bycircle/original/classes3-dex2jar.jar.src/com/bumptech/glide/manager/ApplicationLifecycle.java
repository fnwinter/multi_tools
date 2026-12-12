package com.bumptech.glide.manager;

class ApplicationLifecycle implements Lifecycle {
  public void addListener(LifecycleListener paramLifecycleListener) {
    paramLifecycleListener.onStart();
  }
  
  public void removeListener(LifecycleListener paramLifecycleListener) {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\manager\ApplicationLifecycle.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */