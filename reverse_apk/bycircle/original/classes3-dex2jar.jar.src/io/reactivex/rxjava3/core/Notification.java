package io.reactivex.rxjava3.core;

import io.reactivex.rxjava3.internal.util.NotificationLite;
import java.util.Objects;

public final class Notification<T> {
  static final Notification<Object> COMPLETE = new Notification(null);
  
  final Object value;
  
  private Notification(Object paramObject) {
    this.value = paramObject;
  }
  
  public static <T> Notification<T> createOnComplete() {
    return (Notification)COMPLETE;
  }
  
  public static <T> Notification<T> createOnError(Throwable paramThrowable) {
    Objects.requireNonNull(paramThrowable, "error is null");
    return new Notification<>(NotificationLite.error(paramThrowable));
  }
  
  public static <T> Notification<T> createOnNext(T paramT) {
    Objects.requireNonNull(paramT, "value is null");
    return new Notification<>(paramT);
  }
  
  public boolean equals(Object paramObject) {
    if (paramObject instanceof Notification) {
      paramObject = paramObject;
      return Objects.equals(this.value, ((Notification)paramObject).value);
    } 
    return false;
  }
  
  public Throwable getError() {
    Object object = this.value;
    return NotificationLite.isError(object) ? NotificationLite.getError(object) : null;
  }
  
  public T getValue() {
    Object object = this.value;
    return (T)((object != null && !NotificationLite.isError(object)) ? this.value : null);
  }
  
  public int hashCode() {
    boolean bool;
    Object object = this.value;
    if (object != null) {
      bool = object.hashCode();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isOnComplete() {
    boolean bool;
    if (this.value == null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isOnError() {
    return NotificationLite.isError(this.value);
  }
  
  public boolean isOnNext() {
    boolean bool;
    Object object = this.value;
    if (object != null && !NotificationLite.isError(object)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public String toString() {
    Object object = this.value;
    return (object == null) ? "OnCompleteNotification" : (NotificationLite.isError(object) ? ("OnErrorNotification[" + NotificationLite.getError(object) + "]") : ("OnNextNotification[" + this.value + "]"));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\Notification.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */