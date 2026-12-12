package io.reactivex.rxjava3.annotations;

import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

@Documented
@Retention(RetentionPolicy.RUNTIME)
@Target({ElementType.CONSTRUCTOR, ElementType.METHOD, ElementType.TYPE})
public @interface SchedulerSupport {
  public static final String COMPUTATION = "io.reactivex:computation";
  
  public static final String CUSTOM = "custom";
  
  public static final String IO = "io.reactivex:io";
  
  public static final String NEW_THREAD = "io.reactivex:new-thread";
  
  public static final String NONE = "none";
  
  public static final String SINGLE = "io.reactivex:single";
  
  public static final String TRAMPOLINE = "io.reactivex:trampoline";
  
  String value();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\annotations\SchedulerSupport.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */