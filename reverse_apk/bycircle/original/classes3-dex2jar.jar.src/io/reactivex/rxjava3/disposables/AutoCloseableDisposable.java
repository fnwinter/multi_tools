package io.reactivex.rxjava3.disposables;

final class AutoCloseableDisposable extends ReferenceDisposable<AutoCloseable> {
  private static final long serialVersionUID = -6646144244598696847L;
  
  AutoCloseableDisposable(AutoCloseable paramAutoCloseable) {
    super(paramAutoCloseable);
  }
  
  protected void onDisposed(AutoCloseable paramAutoCloseable) {
    try {
      return;
    } finally {
      paramAutoCloseable = null;
    } 
  }
  
  public String toString() {
    return "AutoCloseableDisposable(disposed=" + isDisposed() + ", " + get() + ")";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\disposables\AutoCloseableDisposable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */