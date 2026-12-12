package com.google.android.material.motion;

import android.os.Build;
import android.view.View;
import android.window.BackEvent;
import android.window.OnBackAnimationCallback;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;
import androidx.activity.BackEventCompat;
import java.util.Objects;

public final class MaterialBackOrchestrator {
  private final BackCallbackDelegate backCallbackDelegate = createBackCallbackDelegate();
  
  private final MaterialBackHandler backHandler;
  
  private final View view;
  
  public <T extends View & MaterialBackHandler> MaterialBackOrchestrator(T paramT) {
    this((MaterialBackHandler)paramT, (View)paramT);
  }
  
  public MaterialBackOrchestrator(MaterialBackHandler paramMaterialBackHandler, View paramView) {
    this.backHandler = paramMaterialBackHandler;
    this.view = paramView;
  }
  
  private static BackCallbackDelegate createBackCallbackDelegate() {
    return (Build.VERSION.SDK_INT >= 34) ? new Api34BackCallbackDelegate() : ((Build.VERSION.SDK_INT >= 33) ? new Api33BackCallbackDelegate() : null);
  }
  
  private void startListeningForBackCallbacks(boolean paramBoolean) {
    BackCallbackDelegate backCallbackDelegate = this.backCallbackDelegate;
    if (backCallbackDelegate != null)
      backCallbackDelegate.startListeningForBackCallbacks(this.backHandler, this.view, paramBoolean); 
  }
  
  public boolean shouldListenForBackCallbacks() {
    boolean bool;
    if (this.backCallbackDelegate != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void startListeningForBackCallbacks() {
    startListeningForBackCallbacks(false);
  }
  
  public void startListeningForBackCallbacksWithPriorityOverlay() {
    startListeningForBackCallbacks(true);
  }
  
  public void stopListeningForBackCallbacks() {
    BackCallbackDelegate backCallbackDelegate = this.backCallbackDelegate;
    if (backCallbackDelegate != null)
      backCallbackDelegate.stopListeningForBackCallbacks(this.view); 
  }
  
  private static class Api33BackCallbackDelegate implements BackCallbackDelegate {
    private OnBackInvokedCallback onBackInvokedCallback;
    
    private Api33BackCallbackDelegate() {}
    
    OnBackInvokedCallback createOnBackInvokedCallback(MaterialBackHandler param1MaterialBackHandler) {
      Objects.requireNonNull(param1MaterialBackHandler);
      return new MaterialBackOrchestrator$Api33BackCallbackDelegate$$ExternalSyntheticLambda0(param1MaterialBackHandler);
    }
    
    boolean isListeningForBackCallbacks() {
      boolean bool;
      if (this.onBackInvokedCallback != null) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public void startListeningForBackCallbacks(MaterialBackHandler param1MaterialBackHandler, View param1View, boolean param1Boolean) {
      boolean bool;
      if (this.onBackInvokedCallback != null)
        return; 
      OnBackInvokedDispatcher onBackInvokedDispatcher = param1View.findOnBackInvokedDispatcher();
      if (onBackInvokedDispatcher == null)
        return; 
      OnBackInvokedCallback onBackInvokedCallback = createOnBackInvokedCallback(param1MaterialBackHandler);
      this.onBackInvokedCallback = onBackInvokedCallback;
      if (param1Boolean) {
        bool = true;
      } else {
        bool = false;
      } 
      onBackInvokedDispatcher.registerOnBackInvokedCallback(bool, onBackInvokedCallback);
    }
    
    public void stopListeningForBackCallbacks(View param1View) {
      if (this.onBackInvokedCallback == null)
        return; 
      OnBackInvokedDispatcher onBackInvokedDispatcher = param1View.findOnBackInvokedDispatcher();
      if (onBackInvokedDispatcher == null)
        return; 
      onBackInvokedDispatcher.unregisterOnBackInvokedCallback(this.onBackInvokedCallback);
      this.onBackInvokedCallback = null;
    }
  }
  
  private static class Api34BackCallbackDelegate extends Api33BackCallbackDelegate {
    private Api34BackCallbackDelegate() {}
    
    OnBackInvokedCallback createOnBackInvokedCallback(final MaterialBackHandler backHandler) {
      return (OnBackInvokedCallback)new OnBackAnimationCallback() {
          final MaterialBackOrchestrator.Api34BackCallbackDelegate this$0;
          
          final MaterialBackHandler val$backHandler;
          
          public void onBackCancelled() {
            if (!MaterialBackOrchestrator.Api34BackCallbackDelegate.this.isListeningForBackCallbacks())
              return; 
            backHandler.cancelBackProgress();
          }
          
          public void onBackInvoked() {
            backHandler.handleBackInvoked();
          }
          
          public void onBackProgressed(BackEvent param2BackEvent) {
            if (!MaterialBackOrchestrator.Api34BackCallbackDelegate.this.isListeningForBackCallbacks())
              return; 
            backHandler.updateBackProgress(new BackEventCompat(param2BackEvent));
          }
          
          public void onBackStarted(BackEvent param2BackEvent) {
            if (!MaterialBackOrchestrator.Api34BackCallbackDelegate.this.isListeningForBackCallbacks())
              return; 
            backHandler.startBackProgress(new BackEventCompat(param2BackEvent));
          }
        };
    }
  }
  
  class null implements OnBackAnimationCallback {
    final MaterialBackOrchestrator.Api34BackCallbackDelegate this$0;
    
    final MaterialBackHandler val$backHandler;
    
    public void onBackCancelled() {
      if (!this.this$0.isListeningForBackCallbacks())
        return; 
      backHandler.cancelBackProgress();
    }
    
    public void onBackInvoked() {
      backHandler.handleBackInvoked();
    }
    
    public void onBackProgressed(BackEvent param1BackEvent) {
      if (!this.this$0.isListeningForBackCallbacks())
        return; 
      backHandler.updateBackProgress(new BackEventCompat(param1BackEvent));
    }
    
    public void onBackStarted(BackEvent param1BackEvent) {
      if (!this.this$0.isListeningForBackCallbacks())
        return; 
      backHandler.startBackProgress(new BackEventCompat(param1BackEvent));
    }
  }
  
  private static interface BackCallbackDelegate {
    void startListeningForBackCallbacks(MaterialBackHandler param1MaterialBackHandler, View param1View, boolean param1Boolean);
    
    void stopListeningForBackCallbacks(View param1View);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\motion\MaterialBackOrchestrator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */