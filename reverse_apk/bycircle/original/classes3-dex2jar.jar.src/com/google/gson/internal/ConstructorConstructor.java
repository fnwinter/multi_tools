package com.google.gson.internal;

import com.google.gson.InstanceCreator;
import com.google.gson.JsonIOException;
import com.google.gson.ReflectionAccessFilter;
import com.google.gson.internal.reflect.ReflectionHelper;
import com.google.gson.reflect.TypeToken;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Modifier;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collection;
import java.util.EnumMap;
import java.util.EnumSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Queue;
import java.util.Set;
import java.util.SortedMap;
import java.util.SortedSet;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;
import java.util.concurrent.ConcurrentNavigableMap;
import java.util.concurrent.ConcurrentSkipListMap;

public final class ConstructorConstructor {
  private final Map<Type, InstanceCreator<?>> instanceCreators;
  
  private final List<ReflectionAccessFilter> reflectionFilters;
  
  private final boolean useJdkUnsafe;
  
  public ConstructorConstructor(Map<Type, InstanceCreator<?>> paramMap, boolean paramBoolean, List<ReflectionAccessFilter> paramList) {
    this.instanceCreators = paramMap;
    this.useJdkUnsafe = paramBoolean;
    this.reflectionFilters = paramList;
  }
  
  static String checkInstantiable(Class<?> paramClass) {
    int i = paramClass.getModifiers();
    return Modifier.isInterface(i) ? ("Interfaces can't be instantiated! Register an InstanceCreator or a TypeAdapter for this type. Interface name: " + paramClass.getName()) : (Modifier.isAbstract(i) ? ("Abstract classes can't be instantiated! Adjust the R8 configuration or register an InstanceCreator or a TypeAdapter for this type. Class name: " + paramClass.getName() + "\nSee " + TroubleshootingGuide.createUrl("r8-abstract-class")) : null);
  }
  
  private static <T> ObjectConstructor<T> newDefaultConstructor(Class<? super T> paramClass, ReflectionAccessFilter.FilterResult paramFilterResult) {
    if (Modifier.isAbstract(paramClass.getModifiers()))
      return null; 
    try {
      final String exceptionMessage;
      final Constructor<? super T> constructor = paramClass.getDeclaredConstructor(new Class[0]);
      if (paramFilterResult == ReflectionAccessFilter.FilterResult.ALLOW || (ReflectionAccessFilterHelper.canAccess(constructor, null) && (paramFilterResult != ReflectionAccessFilter.FilterResult.BLOCK_ALL || Modifier.isPublic(constructor.getModifiers())))) {
        if (paramFilterResult == ReflectionAccessFilter.FilterResult.ALLOW) {
          str = ReflectionHelper.tryMakeAccessible(constructor);
          if (str != null)
            return new ObjectConstructor<T>() {
                final String val$exceptionMessage;
                
                public T construct() {
                  throw new JsonIOException(exceptionMessage);
                }
              }; 
        } 
        return new ObjectConstructor<T>() {
            final Constructor val$constructor;
            
            public T construct() {
              try {
                return (T)constructor.newInstance(new Object[0]);
              } catch (InstantiationException instantiationException) {
                throw new RuntimeException("Failed to invoke constructor '" + ReflectionHelper.constructorToString(constructor) + "' with no args", instantiationException);
              } catch (InvocationTargetException invocationTargetException) {
                throw new RuntimeException("Failed to invoke constructor '" + ReflectionHelper.constructorToString(constructor) + "' with no args", invocationTargetException.getCause());
              } catch (IllegalAccessException illegalAccessException) {
                throw ReflectionHelper.createExceptionForUnexpectedIllegalAccess(illegalAccessException);
              } 
            }
          };
      } 
      return new ObjectConstructor<T>("Unable to invoke no-args constructor of " + str + "; constructor is not accessible and ReflectionAccessFilter does not permit making it accessible. Register an InstanceCreator or a TypeAdapter for this type, change the visibility of the constructor or adjust the access filter.") {
          final String val$message;
          
          public T construct() {
            throw new JsonIOException(message);
          }
        };
    } catch (NoSuchMethodException noSuchMethodException) {
      return null;
    } 
  }
  
  private static <T> ObjectConstructor<T> newDefaultImplementationConstructor(Type paramType, Class<? super T> paramClass) {
    return Collection.class.isAssignableFrom(paramClass) ? (SortedSet.class.isAssignableFrom(paramClass) ? new ObjectConstructor<T>() {
        public T construct() {
          return (T)new TreeSet();
        }
      } : (Set.class.isAssignableFrom(paramClass) ? new ObjectConstructor<T>() {
        public T construct() {
          return (T)new LinkedHashSet();
        }
      } : (Queue.class.isAssignableFrom(paramClass) ? new ObjectConstructor<T>() {
        public T construct() {
          return (T)new ArrayDeque();
        }
      } : new ObjectConstructor<T>() {
        public T construct() {
          return (T)new ArrayList();
        }
      }))) : (Map.class.isAssignableFrom(paramClass) ? (ConcurrentNavigableMap.class.isAssignableFrom(paramClass) ? new ObjectConstructor<T>() {
        public T construct() {
          return (T)new ConcurrentSkipListMap<>();
        }
      } : (ConcurrentMap.class.isAssignableFrom(paramClass) ? new ObjectConstructor<T>() {
        public T construct() {
          return (T)new ConcurrentHashMap<>();
        }
      } : (SortedMap.class.isAssignableFrom(paramClass) ? new ObjectConstructor<T>() {
        public T construct() {
          return (T)new TreeMap<>();
        }
      } : ((paramType instanceof ParameterizedType && !String.class.isAssignableFrom(TypeToken.get(((ParameterizedType)paramType).getActualTypeArguments()[0]).getRawType())) ? new ObjectConstructor<T>() {
        public T construct() {
          return (T)new LinkedHashMap<>();
        }
      } : new ObjectConstructor<T>() {
        public T construct() {
          return (T)new LinkedTreeMap<>();
        }
      })))) : null);
  }
  
  private static <T> ObjectConstructor<T> newSpecialCollectionConstructor(final Type type, Class<? super T> paramClass) {
    return EnumSet.class.isAssignableFrom(paramClass) ? new ObjectConstructor<T>() {
        final Type val$type;
        
        public T construct() {
          Type type = type;
          if (type instanceof ParameterizedType) {
            type = ((ParameterizedType)type).getActualTypeArguments()[0];
            if (type instanceof Class)
              return (T)EnumSet.noneOf((Class<Enum>)type); 
            throw new JsonIOException("Invalid EnumSet type: " + type.toString());
          } 
          throw new JsonIOException("Invalid EnumSet type: " + type.toString());
        }
      } : ((paramClass == EnumMap.class) ? new ObjectConstructor<T>() {
        final Type val$type;
        
        public T construct() {
          Type type = type;
          if (type instanceof ParameterizedType) {
            type = ((ParameterizedType)type).getActualTypeArguments()[0];
            if (type instanceof Class)
              return (T)new EnumMap<>((Class<Enum>)type); 
            throw new JsonIOException("Invalid EnumMap type: " + type.toString());
          } 
          throw new JsonIOException("Invalid EnumMap type: " + type.toString());
        }
      } : null);
  }
  
  private <T> ObjectConstructor<T> newUnsafeAllocator(final Class<? super T> rawType) {
    if (this.useJdkUnsafe)
      return new ObjectConstructor<T>() {
          final ConstructorConstructor this$0;
          
          final Class val$rawType;
          
          public T construct() {
            try {
              return (T)UnsafeAllocator.INSTANCE.newInstance(rawType);
            } catch (Exception exception) {
              throw new RuntimeException("Unable to create instance of " + rawType + ". Registering an InstanceCreator or a TypeAdapter for this type, or adding a no-args constructor may fix this problem.", exception);
            } 
          }
        }; 
    String str2 = "Unable to create instance of " + rawType + "; usage of JDK Unsafe is disabled. Registering an InstanceCreator or a TypeAdapter for this type, adding a no-args constructor, or enabling usage of JDK Unsafe may fix this problem.";
    final String exceptionMessageF = str2;
    if ((rawType.getDeclaredConstructors()).length == 0)
      str1 = str2 + " Or adjust your R8 configuration to keep the no-args constructor of the class."; 
    return new ObjectConstructor<T>() {
        final ConstructorConstructor this$0;
        
        final String val$exceptionMessageF;
        
        public T construct() {
          throw new JsonIOException(exceptionMessageF);
        }
      };
  }
  
  public <T> ObjectConstructor<T> get(TypeToken<T> paramTypeToken) {
    final Type type = paramTypeToken.getType();
    Class<?> clazz = paramTypeToken.getRawType();
    final InstanceCreator rawTypeCreator = this.instanceCreators.get(type);
    if (instanceCreator != null)
      return new ObjectConstructor<T>() {
          final ConstructorConstructor this$0;
          
          final Type val$type;
          
          final InstanceCreator val$typeCreator;
          
          public T construct() {
            return (T)typeCreator.createInstance(type);
          }
        }; 
    instanceCreator = this.instanceCreators.get(clazz);
    if (instanceCreator != null)
      return new ObjectConstructor<T>() {
          final ConstructorConstructor this$0;
          
          final InstanceCreator val$rawTypeCreator;
          
          final Type val$type;
          
          public T construct() {
            return (T)rawTypeCreator.createInstance(type);
          }
        }; 
    ObjectConstructor<?> objectConstructor2 = newSpecialCollectionConstructor(type, clazz);
    if (objectConstructor2 != null)
      return (ObjectConstructor)objectConstructor2; 
    ReflectionAccessFilter.FilterResult filterResult = ReflectionAccessFilterHelper.getFilterResult(this.reflectionFilters, clazz);
    ObjectConstructor<?> objectConstructor3 = newDefaultConstructor(clazz, filterResult);
    if (objectConstructor3 != null)
      return (ObjectConstructor)objectConstructor3; 
    ObjectConstructor<?> objectConstructor1 = newDefaultImplementationConstructor(type, clazz);
    if (objectConstructor1 != null)
      return (ObjectConstructor)objectConstructor1; 
    final String exceptionMessage = checkInstantiable(clazz);
    return (str != null) ? new ObjectConstructor<T>() {
        final ConstructorConstructor this$0;
        
        final String val$exceptionMessage;
        
        public T construct() {
          throw new JsonIOException(exceptionMessage);
        }
      } : ((filterResult == ReflectionAccessFilter.FilterResult.ALLOW) ? newUnsafeAllocator((Class)clazz) : new ObjectConstructor<T>() {
        final ConstructorConstructor this$0;
        
        final String val$message;
        
        public T construct() {
          throw new JsonIOException(message);
        }
      });
  }
  
  public String toString() {
    return this.instanceCreators.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\internal\ConstructorConstructor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */