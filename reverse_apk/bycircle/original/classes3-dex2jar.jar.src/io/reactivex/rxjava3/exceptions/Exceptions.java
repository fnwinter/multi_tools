package io.reactivex.rxjava3.exceptions;

import io.reactivex.rxjava3.internal.util.ExceptionHelper;

public final class Exceptions {
  private Exceptions() {
    throw new IllegalStateException("No instances!");
  }
  
  public static RuntimeException propagate(Throwable paramThrowable) {
    throw ExceptionHelper.wrapOrThrow(paramThrowable);
  }
  
  public static void throwIfFatal(Throwable paramThrowable) {
    if (!(paramThrowable instanceof VirtualMachineError)) {
      if (!(paramThrowable instanceof ThreadDeath)) {
        if (!(paramThrowable instanceof LinkageError))
          return; 
        throw (LinkageError)paramThrowable;
      } 
      throw (ThreadDeath)paramThrowable;
    } 
    throw (VirtualMachineError)paramThrowable;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\exceptions\Exceptions.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */