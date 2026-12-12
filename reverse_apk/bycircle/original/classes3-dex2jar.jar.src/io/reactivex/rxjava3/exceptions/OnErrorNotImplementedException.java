package io.reactivex.rxjava3.exceptions;

public final class OnErrorNotImplementedException extends RuntimeException {
  private static final long serialVersionUID = -6298857009889503852L;
  
  public OnErrorNotImplementedException(String paramString, Throwable paramThrowable) {
    super(paramString, paramThrowable);
  }
  
  public OnErrorNotImplementedException(Throwable paramThrowable) {
    this("The exception was not handled due to missing onError handler in the subscribe() method call. Further reading: https://github.com/ReactiveX/RxJava/wiki/Error-Handling | " + paramThrowable, paramThrowable);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\exceptions\OnErrorNotImplementedException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */