package io.reactivex.rxjava3.exceptions;

public final class UndeliverableException extends IllegalStateException {
  private static final long serialVersionUID = 1644750035281290266L;
  
  public UndeliverableException(Throwable paramThrowable) {
    super("The exception could not be delivered to the consumer because it has already canceled/disposed the flow or the exception has nowhere to go to begin with. Further reading: https://github.com/ReactiveX/RxJava/wiki/What's-different-in-2.0#error-handling | " + paramThrowable, paramThrowable);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\exceptions\UndeliverableException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */