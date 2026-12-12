package com.google.errorprone.annotations;

import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
import javax.lang.model.element.Modifier;

@Documented
@Retention(RetentionPolicy.CLASS)
@Target({ElementType.ANNOTATION_TYPE})
public @interface IncompatibleModifiers {
  Modifier[] modifier() default {};
  
  @Deprecated
  Modifier[] value() default {};
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\errorprone\annotations\IncompatibleModifiers.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */