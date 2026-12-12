package com.davemorrissey.labs.subscaleview.decoder;

import java.lang.reflect.InvocationTargetException;

public interface DecoderFactory<T> {
  T make() throws IllegalAccessException, InstantiationException, NoSuchMethodException, InvocationTargetException;
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\davemorrissey\labs\subscaleview\decoder\DecoderFactory.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */