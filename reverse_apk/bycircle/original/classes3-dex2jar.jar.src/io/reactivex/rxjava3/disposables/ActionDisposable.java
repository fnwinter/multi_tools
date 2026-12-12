package io.reactivex.rxjava3.disposables;

import io.reactivex.rxjava3.functions.Action;

final class ActionDisposable extends ReferenceDisposable<Action> {
  private static final long serialVersionUID = -8219729196779211169L;
  
  ActionDisposable(Action paramAction) {
    super(paramAction);
  }
  
  protected void onDisposed(Action paramAction) {
    try {
      return;
    } finally {
      paramAction = null;
    } 
  }
  
  public String toString() {
    return "ActionDisposable(disposed=" + isDisposed() + ", " + get() + ")";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\disposables\ActionDisposable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */