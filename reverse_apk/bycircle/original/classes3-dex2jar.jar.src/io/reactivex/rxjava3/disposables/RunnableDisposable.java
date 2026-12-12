package io.reactivex.rxjava3.disposables;

final class RunnableDisposable extends ReferenceDisposable<Runnable> {
  private static final long serialVersionUID = -8219729196779211169L;
  
  RunnableDisposable(Runnable paramRunnable) {
    super(paramRunnable);
  }
  
  protected void onDisposed(Runnable paramRunnable) {
    paramRunnable.run();
  }
  
  public String toString() {
    return "RunnableDisposable(disposed=" + isDisposed() + ", " + get() + ")";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\disposables\RunnableDisposable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */