package com.kongzue.dialogx.interfaces;

import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleRegistry;

public abstract class DialogLifecycleCallback<T extends BaseDialog> implements LifecycleOwner {
  private final LifecycleRegistry registry = new LifecycleRegistry(this);
  
  public Lifecycle getLifecycle() {
    return (Lifecycle)this.registry;
  }
  
  public void onDismiss(T paramT) {
    try {
      if (this.registry.getCurrentState() != Lifecycle.State.DESTROYED)
        this.registry.setCurrentState(Lifecycle.State.DESTROYED); 
    } catch (Exception exception) {}
  }
  
  public void onShow(T paramT) {
    try {
      if (this.registry.getCurrentState() != Lifecycle.State.CREATED)
        this.registry.setCurrentState(Lifecycle.State.CREATED); 
    } catch (Exception exception) {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\interfaces\DialogLifecycleCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */