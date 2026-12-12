package com.liulishuo.okdownload.core;

public abstract class NamedRunnable implements Runnable {
  protected final String name;
  
  public NamedRunnable(String paramString) {
    this.name = paramString;
  }
  
  protected abstract void execute() throws InterruptedException;
  
  protected abstract void finished();
  
  protected abstract void interrupted(InterruptedException paramInterruptedException);
  
  public final void run() {
    String str = Thread.currentThread().getName();
    Thread.currentThread().setName(this.name);
    try {
      execute();
      Thread.currentThread().setName(str);
      finished();
    } catch (InterruptedException interruptedException) {
      Thread.currentThread().interrupt();
      interrupted(interruptedException);
      Thread.currentThread().setName(str);
      finished();
    } finally {
      Exception exception;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\NamedRunnable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */