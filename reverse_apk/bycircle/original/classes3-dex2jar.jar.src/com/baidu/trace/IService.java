package com.baidu.trace;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import com.baidu.trace.model.TraceLocation;

public interface IService extends IInterface {
  int getTraceStatus() throws RemoteException;
  
  void handleExtendedOperate(int paramInt) throws RemoteException;
  
  boolean handleLocalFence(int paramInt, long paramLong, String paramString) throws RemoteException;
  
  boolean queryRealTimeLoc(TraceLocation paramTraceLocation) throws RemoteException;
  
  void registerListener(IListener paramIListener) throws RemoteException;
  
  boolean setCacheSize(int paramInt) throws RemoteException;
  
  boolean setInterval(int paramInt1, int paramInt2) throws RemoteException;
  
  boolean setLocTimeOffset(int paramInt) throws RemoteException;
  
  boolean setLocationMode(int paramInt) throws RemoteException;
  
  boolean setProtocolType(int paramInt) throws RemoteException;
  
  int startGather() throws RemoteException;
  
  int stopGather() throws RemoteException;
  
  void stopTrace(long paramLong, String paramString) throws RemoteException;
  
  void unregisterListener() throws RemoteException;
  
  public static class Default implements IService {
    public IBinder asBinder() {
      return null;
    }
    
    public int getTraceStatus() throws RemoteException {
      return 0;
    }
    
    public void handleExtendedOperate(int param1Int) throws RemoteException {}
    
    public boolean handleLocalFence(int param1Int, long param1Long, String param1String) throws RemoteException {
      return false;
    }
    
    public boolean queryRealTimeLoc(TraceLocation param1TraceLocation) throws RemoteException {
      return false;
    }
    
    public void registerListener(IListener param1IListener) throws RemoteException {}
    
    public boolean setCacheSize(int param1Int) throws RemoteException {
      return false;
    }
    
    public boolean setInterval(int param1Int1, int param1Int2) throws RemoteException {
      return false;
    }
    
    public boolean setLocTimeOffset(int param1Int) throws RemoteException {
      return false;
    }
    
    public boolean setLocationMode(int param1Int) throws RemoteException {
      return false;
    }
    
    public boolean setProtocolType(int param1Int) throws RemoteException {
      return false;
    }
    
    public int startGather() throws RemoteException {
      return 0;
    }
    
    public int stopGather() throws RemoteException {
      return 0;
    }
    
    public void stopTrace(long param1Long, String param1String) throws RemoteException {}
    
    public void unregisterListener() throws RemoteException {}
  }
  
  public static abstract class Stub extends Binder implements IService {
    private static final String DESCRIPTOR = "com.baidu.trace.IService";
    
    static final int TRANSACTION_getTraceStatus = 1;
    
    static final int TRANSACTION_handleExtendedOperate = 12;
    
    static final int TRANSACTION_handleLocalFence = 11;
    
    static final int TRANSACTION_queryRealTimeLoc = 7;
    
    static final int TRANSACTION_registerListener = 13;
    
    static final int TRANSACTION_setCacheSize = 5;
    
    static final int TRANSACTION_setInterval = 4;
    
    static final int TRANSACTION_setLocTimeOffset = 6;
    
    static final int TRANSACTION_setLocationMode = 3;
    
    static final int TRANSACTION_setProtocolType = 2;
    
    static final int TRANSACTION_startGather = 9;
    
    static final int TRANSACTION_stopGather = 10;
    
    static final int TRANSACTION_stopTrace = 8;
    
    static final int TRANSACTION_unregisterListener = 14;
    
    public Stub() {
      attachInterface(this, "com.baidu.trace.IService");
    }
    
    public static IService asInterface(IBinder param1IBinder) {
      if (param1IBinder == null)
        return null; 
      IInterface iInterface = param1IBinder.queryLocalInterface("com.baidu.trace.IService");
      return (iInterface != null && iInterface instanceof IService) ? (IService)iInterface : new Proxy(param1IBinder);
    }
    
    public static IService getDefaultImpl() {
      return Proxy.sDefaultImpl;
    }
    
    public static boolean setDefaultImpl(IService param1IService) {
      if (Proxy.sDefaultImpl == null) {
        if (param1IService != null) {
          Proxy.sDefaultImpl = param1IService;
          return true;
        } 
        return false;
      } 
      throw new IllegalStateException("setDefaultImpl() called twice");
    }
    
    public IBinder asBinder() {
      return (IBinder)this;
    }
    
    public boolean onTransact(int param1Int1, Parcel param1Parcel1, Parcel param1Parcel2, int param1Int2) throws RemoteException {
      if (param1Int1 != 1598968902) {
        boolean bool2;
        int j;
        boolean bool1;
        TraceLocation traceLocation;
        switch (param1Int1) {
          default:
            return super.onTransact(param1Int1, param1Parcel1, param1Parcel2, param1Int2);
          case 14:
            param1Parcel1.enforceInterface("com.baidu.trace.IService");
            unregisterListener();
            param1Parcel2.writeNoException();
            return true;
          case 13:
            param1Parcel1.enforceInterface("com.baidu.trace.IService");
            registerListener(IListener.Stub.asInterface(param1Parcel1.readStrongBinder()));
            param1Parcel2.writeNoException();
            return true;
          case 12:
            param1Parcel1.enforceInterface("com.baidu.trace.IService");
            handleExtendedOperate(param1Parcel1.readInt());
            param1Parcel2.writeNoException();
            return true;
          case 11:
            param1Parcel1.enforceInterface("com.baidu.trace.IService");
            bool2 = handleLocalFence(param1Parcel1.readInt(), param1Parcel1.readLong(), param1Parcel1.readString());
            param1Parcel2.writeNoException();
            param1Parcel2.writeInt(bool2);
            return true;
          case 10:
            param1Parcel1.enforceInterface("com.baidu.trace.IService");
            j = stopGather();
            param1Parcel2.writeNoException();
            param1Parcel2.writeInt(j);
            return true;
          case 9:
            param1Parcel1.enforceInterface("com.baidu.trace.IService");
            j = startGather();
            param1Parcel2.writeNoException();
            param1Parcel2.writeInt(j);
            return true;
          case 8:
            param1Parcel1.enforceInterface("com.baidu.trace.IService");
            stopTrace(param1Parcel1.readLong(), param1Parcel1.readString());
            param1Parcel2.writeNoException();
            return true;
          case 7:
            param1Parcel1.enforceInterface("com.baidu.trace.IService");
            traceLocation = new TraceLocation();
            bool1 = queryRealTimeLoc(traceLocation);
            param1Parcel2.writeNoException();
            param1Parcel2.writeInt(bool1);
            param1Parcel2.writeInt(1);
            traceLocation.writeToParcel(param1Parcel2, 1);
            return true;
          case 6:
            traceLocation.enforceInterface("com.baidu.trace.IService");
            bool1 = setLocTimeOffset(traceLocation.readInt());
            param1Parcel2.writeNoException();
            param1Parcel2.writeInt(bool1);
            return true;
          case 5:
            traceLocation.enforceInterface("com.baidu.trace.IService");
            bool1 = setCacheSize(traceLocation.readInt());
            param1Parcel2.writeNoException();
            param1Parcel2.writeInt(bool1);
            return true;
          case 4:
            traceLocation.enforceInterface("com.baidu.trace.IService");
            bool1 = setInterval(traceLocation.readInt(), traceLocation.readInt());
            param1Parcel2.writeNoException();
            param1Parcel2.writeInt(bool1);
            return true;
          case 3:
            traceLocation.enforceInterface("com.baidu.trace.IService");
            bool1 = setLocationMode(traceLocation.readInt());
            param1Parcel2.writeNoException();
            param1Parcel2.writeInt(bool1);
            return true;
          case 2:
            traceLocation.enforceInterface("com.baidu.trace.IService");
            bool1 = setProtocolType(traceLocation.readInt());
            param1Parcel2.writeNoException();
            param1Parcel2.writeInt(bool1);
            return true;
          case 1:
            break;
        } 
        traceLocation.enforceInterface("com.baidu.trace.IService");
        int i = getTraceStatus();
        param1Parcel2.writeNoException();
        param1Parcel2.writeInt(i);
        return true;
      } 
      param1Parcel2.writeString("com.baidu.trace.IService");
      return true;
    }
    
    private static class Proxy implements IService {
      public static IService sDefaultImpl;
      
      private IBinder mRemote;
      
      Proxy(IBinder param2IBinder) {
        this.mRemote = param2IBinder;
      }
      
      public IBinder asBinder() {
        return this.mRemote;
      }
      
      public String getInterfaceDescriptor() {
        return "com.baidu.trace.IService";
      }
      
      public int getTraceStatus() throws RemoteException {
        Parcel parcel1 = Parcel.obtain();
        Parcel parcel2 = Parcel.obtain();
        try {
          parcel1.writeInterfaceToken("com.baidu.trace.IService");
          if (!this.mRemote.transact(1, parcel1, parcel2, 0) && IService.Stub.getDefaultImpl() != null)
            return IService.Stub.getDefaultImpl().getTraceStatus(); 
          parcel2.readException();
          return parcel2.readInt();
        } finally {
          parcel2.recycle();
          parcel1.recycle();
        } 
      }
      
      public void handleExtendedOperate(int param2Int) throws RemoteException {
        Parcel parcel2 = Parcel.obtain();
        Parcel parcel1 = Parcel.obtain();
        try {
          parcel2.writeInterfaceToken("com.baidu.trace.IService");
          parcel2.writeInt(param2Int);
          if (!this.mRemote.transact(12, parcel2, parcel1, 0) && IService.Stub.getDefaultImpl() != null) {
            IService.Stub.getDefaultImpl().handleExtendedOperate(param2Int);
          } else {
            parcel1.readException();
          } 
          return;
        } finally {
          parcel1.recycle();
          parcel2.recycle();
        } 
      }
      
      public boolean handleLocalFence(int param2Int, long param2Long, String param2String) throws RemoteException {
        Parcel parcel2 = Parcel.obtain();
        Parcel parcel1 = Parcel.obtain();
        try {
          parcel2.writeInterfaceToken("com.baidu.trace.IService");
          parcel2.writeInt(param2Int);
          parcel2.writeLong(param2Long);
          parcel2.writeString(param2String);
          IBinder iBinder = this.mRemote;
          boolean bool = false;
          if (!iBinder.transact(11, parcel2, parcel1, 0) && IService.Stub.getDefaultImpl() != null) {
            bool = IService.Stub.getDefaultImpl().handleLocalFence(param2Int, param2Long, param2String);
            return bool;
          } 
          parcel1.readException();
          param2Int = parcel1.readInt();
          if (param2Int != 0)
            bool = true; 
          return bool;
        } finally {
          parcel1.recycle();
          parcel2.recycle();
        } 
      }
      
      public boolean queryRealTimeLoc(TraceLocation param2TraceLocation) throws RemoteException {
        Parcel parcel1 = Parcel.obtain();
        Parcel parcel2 = Parcel.obtain();
        try {
          parcel1.writeInterfaceToken("com.baidu.trace.IService");
          IBinder iBinder = this.mRemote;
          boolean bool = false;
          if (!iBinder.transact(7, parcel1, parcel2, 0) && IService.Stub.getDefaultImpl() != null) {
            bool = IService.Stub.getDefaultImpl().queryRealTimeLoc(param2TraceLocation);
            return bool;
          } 
          parcel2.readException();
          if (parcel2.readInt() != 0)
            bool = true; 
          if (parcel2.readInt() != 0)
            param2TraceLocation.readFromParcel(parcel2); 
          return bool;
        } finally {
          parcel2.recycle();
          parcel1.recycle();
        } 
      }
      
      public void registerListener(IListener param2IListener) throws RemoteException {
        Parcel parcel2 = Parcel.obtain();
        Parcel parcel1 = Parcel.obtain();
        try {
          IBinder iBinder;
          parcel2.writeInterfaceToken("com.baidu.trace.IService");
          if (param2IListener != null) {
            iBinder = param2IListener.asBinder();
          } else {
            iBinder = null;
          } 
          parcel2.writeStrongBinder(iBinder);
          if (!this.mRemote.transact(13, parcel2, parcel1, 0) && IService.Stub.getDefaultImpl() != null) {
            IService.Stub.getDefaultImpl().registerListener(param2IListener);
          } else {
            parcel1.readException();
          } 
          return;
        } finally {
          parcel1.recycle();
          parcel2.recycle();
        } 
      }
      
      public boolean setCacheSize(int param2Int) throws RemoteException {
        Parcel parcel1 = Parcel.obtain();
        Parcel parcel2 = Parcel.obtain();
        try {
          parcel1.writeInterfaceToken("com.baidu.trace.IService");
          parcel1.writeInt(param2Int);
          IBinder iBinder = this.mRemote;
          boolean bool = false;
          if (!iBinder.transact(5, parcel1, parcel2, 0) && IService.Stub.getDefaultImpl() != null) {
            bool = IService.Stub.getDefaultImpl().setCacheSize(param2Int);
            return bool;
          } 
          parcel2.readException();
          param2Int = parcel2.readInt();
          if (param2Int != 0)
            bool = true; 
          return bool;
        } finally {
          parcel2.recycle();
          parcel1.recycle();
        } 
      }
      
      public boolean setInterval(int param2Int1, int param2Int2) throws RemoteException {
        Parcel parcel1 = Parcel.obtain();
        Parcel parcel2 = Parcel.obtain();
        try {
          parcel1.writeInterfaceToken("com.baidu.trace.IService");
          parcel1.writeInt(param2Int1);
          parcel1.writeInt(param2Int2);
          IBinder iBinder = this.mRemote;
          boolean bool = false;
          if (!iBinder.transact(4, parcel1, parcel2, 0) && IService.Stub.getDefaultImpl() != null) {
            bool = IService.Stub.getDefaultImpl().setInterval(param2Int1, param2Int2);
            return bool;
          } 
          parcel2.readException();
          param2Int1 = parcel2.readInt();
          if (param2Int1 != 0)
            bool = true; 
          return bool;
        } finally {
          parcel2.recycle();
          parcel1.recycle();
        } 
      }
      
      public boolean setLocTimeOffset(int param2Int) throws RemoteException {
        Parcel parcel1 = Parcel.obtain();
        Parcel parcel2 = Parcel.obtain();
        try {
          parcel1.writeInterfaceToken("com.baidu.trace.IService");
          parcel1.writeInt(param2Int);
          IBinder iBinder = this.mRemote;
          boolean bool = false;
          if (!iBinder.transact(6, parcel1, parcel2, 0) && IService.Stub.getDefaultImpl() != null) {
            bool = IService.Stub.getDefaultImpl().setLocTimeOffset(param2Int);
            return bool;
          } 
          parcel2.readException();
          param2Int = parcel2.readInt();
          if (param2Int != 0)
            bool = true; 
          return bool;
        } finally {
          parcel2.recycle();
          parcel1.recycle();
        } 
      }
      
      public boolean setLocationMode(int param2Int) throws RemoteException {
        Parcel parcel2 = Parcel.obtain();
        Parcel parcel1 = Parcel.obtain();
        try {
          parcel2.writeInterfaceToken("com.baidu.trace.IService");
          parcel2.writeInt(param2Int);
          IBinder iBinder = this.mRemote;
          boolean bool = false;
          if (!iBinder.transact(3, parcel2, parcel1, 0) && IService.Stub.getDefaultImpl() != null) {
            bool = IService.Stub.getDefaultImpl().setLocationMode(param2Int);
            return bool;
          } 
          parcel1.readException();
          param2Int = parcel1.readInt();
          if (param2Int != 0)
            bool = true; 
          return bool;
        } finally {
          parcel1.recycle();
          parcel2.recycle();
        } 
      }
      
      public boolean setProtocolType(int param2Int) throws RemoteException {
        Parcel parcel1 = Parcel.obtain();
        Parcel parcel2 = Parcel.obtain();
        try {
          parcel1.writeInterfaceToken("com.baidu.trace.IService");
          parcel1.writeInt(param2Int);
          IBinder iBinder = this.mRemote;
          boolean bool = false;
          if (!iBinder.transact(2, parcel1, parcel2, 0) && IService.Stub.getDefaultImpl() != null) {
            bool = IService.Stub.getDefaultImpl().setProtocolType(param2Int);
            return bool;
          } 
          parcel2.readException();
          param2Int = parcel2.readInt();
          if (param2Int != 0)
            bool = true; 
          return bool;
        } finally {
          parcel2.recycle();
          parcel1.recycle();
        } 
      }
      
      public int startGather() throws RemoteException {
        Parcel parcel1 = Parcel.obtain();
        Parcel parcel2 = Parcel.obtain();
        try {
          parcel1.writeInterfaceToken("com.baidu.trace.IService");
          if (!this.mRemote.transact(9, parcel1, parcel2, 0) && IService.Stub.getDefaultImpl() != null)
            return IService.Stub.getDefaultImpl().startGather(); 
          parcel2.readException();
          return parcel2.readInt();
        } finally {
          parcel2.recycle();
          parcel1.recycle();
        } 
      }
      
      public int stopGather() throws RemoteException {
        Parcel parcel1 = Parcel.obtain();
        Parcel parcel2 = Parcel.obtain();
        try {
          parcel1.writeInterfaceToken("com.baidu.trace.IService");
          if (!this.mRemote.transact(10, parcel1, parcel2, 0) && IService.Stub.getDefaultImpl() != null)
            return IService.Stub.getDefaultImpl().stopGather(); 
          parcel2.readException();
          return parcel2.readInt();
        } finally {
          parcel2.recycle();
          parcel1.recycle();
        } 
      }
      
      public void stopTrace(long param2Long, String param2String) throws RemoteException {
        Parcel parcel2 = Parcel.obtain();
        Parcel parcel1 = Parcel.obtain();
        try {
          parcel2.writeInterfaceToken("com.baidu.trace.IService");
          parcel2.writeLong(param2Long);
          parcel2.writeString(param2String);
          if (!this.mRemote.transact(8, parcel2, parcel1, 0) && IService.Stub.getDefaultImpl() != null) {
            IService.Stub.getDefaultImpl().stopTrace(param2Long, param2String);
          } else {
            parcel1.readException();
          } 
          return;
        } finally {
          parcel1.recycle();
          parcel2.recycle();
        } 
      }
      
      public void unregisterListener() throws RemoteException {
        Parcel parcel2 = Parcel.obtain();
        Parcel parcel1 = Parcel.obtain();
        try {
          parcel2.writeInterfaceToken("com.baidu.trace.IService");
          if (!this.mRemote.transact(14, parcel2, parcel1, 0) && IService.Stub.getDefaultImpl() != null) {
            IService.Stub.getDefaultImpl().unregisterListener();
          } else {
            parcel1.readException();
          } 
          return;
        } finally {
          parcel1.recycle();
          parcel2.recycle();
        } 
      }
    }
  }
  
  private static class Proxy implements IService {
    public static IService sDefaultImpl;
    
    private IBinder mRemote;
    
    Proxy(IBinder param1IBinder) {
      this.mRemote = param1IBinder;
    }
    
    public IBinder asBinder() {
      return this.mRemote;
    }
    
    public String getInterfaceDescriptor() {
      return "com.baidu.trace.IService";
    }
    
    public int getTraceStatus() throws RemoteException {
      Parcel parcel1 = Parcel.obtain();
      Parcel parcel2 = Parcel.obtain();
      try {
        parcel1.writeInterfaceToken("com.baidu.trace.IService");
        if (!this.mRemote.transact(1, parcel1, parcel2, 0) && IService.Stub.getDefaultImpl() != null)
          return IService.Stub.getDefaultImpl().getTraceStatus(); 
        parcel2.readException();
        return parcel2.readInt();
      } finally {
        parcel2.recycle();
        parcel1.recycle();
      } 
    }
    
    public void handleExtendedOperate(int param1Int) throws RemoteException {
      Parcel parcel2 = Parcel.obtain();
      Parcel parcel1 = Parcel.obtain();
      try {
        parcel2.writeInterfaceToken("com.baidu.trace.IService");
        parcel2.writeInt(param1Int);
        if (!this.mRemote.transact(12, parcel2, parcel1, 0) && IService.Stub.getDefaultImpl() != null) {
          IService.Stub.getDefaultImpl().handleExtendedOperate(param1Int);
        } else {
          parcel1.readException();
        } 
        return;
      } finally {
        parcel1.recycle();
        parcel2.recycle();
      } 
    }
    
    public boolean handleLocalFence(int param1Int, long param1Long, String param1String) throws RemoteException {
      Parcel parcel2 = Parcel.obtain();
      Parcel parcel1 = Parcel.obtain();
      try {
        parcel2.writeInterfaceToken("com.baidu.trace.IService");
        parcel2.writeInt(param1Int);
        parcel2.writeLong(param1Long);
        parcel2.writeString(param1String);
        IBinder iBinder = this.mRemote;
        boolean bool = false;
        if (!iBinder.transact(11, parcel2, parcel1, 0) && IService.Stub.getDefaultImpl() != null) {
          bool = IService.Stub.getDefaultImpl().handleLocalFence(param1Int, param1Long, param1String);
          return bool;
        } 
        parcel1.readException();
        param1Int = parcel1.readInt();
        if (param1Int != 0)
          bool = true; 
        return bool;
      } finally {
        parcel1.recycle();
        parcel2.recycle();
      } 
    }
    
    public boolean queryRealTimeLoc(TraceLocation param1TraceLocation) throws RemoteException {
      Parcel parcel1 = Parcel.obtain();
      Parcel parcel2 = Parcel.obtain();
      try {
        parcel1.writeInterfaceToken("com.baidu.trace.IService");
        IBinder iBinder = this.mRemote;
        boolean bool = false;
        if (!iBinder.transact(7, parcel1, parcel2, 0) && IService.Stub.getDefaultImpl() != null) {
          bool = IService.Stub.getDefaultImpl().queryRealTimeLoc(param1TraceLocation);
          return bool;
        } 
        parcel2.readException();
        if (parcel2.readInt() != 0)
          bool = true; 
        if (parcel2.readInt() != 0)
          param1TraceLocation.readFromParcel(parcel2); 
        return bool;
      } finally {
        parcel2.recycle();
        parcel1.recycle();
      } 
    }
    
    public void registerListener(IListener param1IListener) throws RemoteException {
      Parcel parcel2 = Parcel.obtain();
      Parcel parcel1 = Parcel.obtain();
      try {
        IBinder iBinder;
        parcel2.writeInterfaceToken("com.baidu.trace.IService");
        if (param1IListener != null) {
          iBinder = param1IListener.asBinder();
        } else {
          iBinder = null;
        } 
        parcel2.writeStrongBinder(iBinder);
        if (!this.mRemote.transact(13, parcel2, parcel1, 0) && IService.Stub.getDefaultImpl() != null) {
          IService.Stub.getDefaultImpl().registerListener(param1IListener);
        } else {
          parcel1.readException();
        } 
        return;
      } finally {
        parcel1.recycle();
        parcel2.recycle();
      } 
    }
    
    public boolean setCacheSize(int param1Int) throws RemoteException {
      Parcel parcel1 = Parcel.obtain();
      Parcel parcel2 = Parcel.obtain();
      try {
        parcel1.writeInterfaceToken("com.baidu.trace.IService");
        parcel1.writeInt(param1Int);
        IBinder iBinder = this.mRemote;
        boolean bool = false;
        if (!iBinder.transact(5, parcel1, parcel2, 0) && IService.Stub.getDefaultImpl() != null) {
          bool = IService.Stub.getDefaultImpl().setCacheSize(param1Int);
          return bool;
        } 
        parcel2.readException();
        param1Int = parcel2.readInt();
        if (param1Int != 0)
          bool = true; 
        return bool;
      } finally {
        parcel2.recycle();
        parcel1.recycle();
      } 
    }
    
    public boolean setInterval(int param1Int1, int param1Int2) throws RemoteException {
      Parcel parcel1 = Parcel.obtain();
      Parcel parcel2 = Parcel.obtain();
      try {
        parcel1.writeInterfaceToken("com.baidu.trace.IService");
        parcel1.writeInt(param1Int1);
        parcel1.writeInt(param1Int2);
        IBinder iBinder = this.mRemote;
        boolean bool = false;
        if (!iBinder.transact(4, parcel1, parcel2, 0) && IService.Stub.getDefaultImpl() != null) {
          bool = IService.Stub.getDefaultImpl().setInterval(param1Int1, param1Int2);
          return bool;
        } 
        parcel2.readException();
        param1Int1 = parcel2.readInt();
        if (param1Int1 != 0)
          bool = true; 
        return bool;
      } finally {
        parcel2.recycle();
        parcel1.recycle();
      } 
    }
    
    public boolean setLocTimeOffset(int param1Int) throws RemoteException {
      Parcel parcel1 = Parcel.obtain();
      Parcel parcel2 = Parcel.obtain();
      try {
        parcel1.writeInterfaceToken("com.baidu.trace.IService");
        parcel1.writeInt(param1Int);
        IBinder iBinder = this.mRemote;
        boolean bool = false;
        if (!iBinder.transact(6, parcel1, parcel2, 0) && IService.Stub.getDefaultImpl() != null) {
          bool = IService.Stub.getDefaultImpl().setLocTimeOffset(param1Int);
          return bool;
        } 
        parcel2.readException();
        param1Int = parcel2.readInt();
        if (param1Int != 0)
          bool = true; 
        return bool;
      } finally {
        parcel2.recycle();
        parcel1.recycle();
      } 
    }
    
    public boolean setLocationMode(int param1Int) throws RemoteException {
      Parcel parcel2 = Parcel.obtain();
      Parcel parcel1 = Parcel.obtain();
      try {
        parcel2.writeInterfaceToken("com.baidu.trace.IService");
        parcel2.writeInt(param1Int);
        IBinder iBinder = this.mRemote;
        boolean bool = false;
        if (!iBinder.transact(3, parcel2, parcel1, 0) && IService.Stub.getDefaultImpl() != null) {
          bool = IService.Stub.getDefaultImpl().setLocationMode(param1Int);
          return bool;
        } 
        parcel1.readException();
        param1Int = parcel1.readInt();
        if (param1Int != 0)
          bool = true; 
        return bool;
      } finally {
        parcel1.recycle();
        parcel2.recycle();
      } 
    }
    
    public boolean setProtocolType(int param1Int) throws RemoteException {
      Parcel parcel1 = Parcel.obtain();
      Parcel parcel2 = Parcel.obtain();
      try {
        parcel1.writeInterfaceToken("com.baidu.trace.IService");
        parcel1.writeInt(param1Int);
        IBinder iBinder = this.mRemote;
        boolean bool = false;
        if (!iBinder.transact(2, parcel1, parcel2, 0) && IService.Stub.getDefaultImpl() != null) {
          bool = IService.Stub.getDefaultImpl().setProtocolType(param1Int);
          return bool;
        } 
        parcel2.readException();
        param1Int = parcel2.readInt();
        if (param1Int != 0)
          bool = true; 
        return bool;
      } finally {
        parcel2.recycle();
        parcel1.recycle();
      } 
    }
    
    public int startGather() throws RemoteException {
      Parcel parcel1 = Parcel.obtain();
      Parcel parcel2 = Parcel.obtain();
      try {
        parcel1.writeInterfaceToken("com.baidu.trace.IService");
        if (!this.mRemote.transact(9, parcel1, parcel2, 0) && IService.Stub.getDefaultImpl() != null)
          return IService.Stub.getDefaultImpl().startGather(); 
        parcel2.readException();
        return parcel2.readInt();
      } finally {
        parcel2.recycle();
        parcel1.recycle();
      } 
    }
    
    public int stopGather() throws RemoteException {
      Parcel parcel1 = Parcel.obtain();
      Parcel parcel2 = Parcel.obtain();
      try {
        parcel1.writeInterfaceToken("com.baidu.trace.IService");
        if (!this.mRemote.transact(10, parcel1, parcel2, 0) && IService.Stub.getDefaultImpl() != null)
          return IService.Stub.getDefaultImpl().stopGather(); 
        parcel2.readException();
        return parcel2.readInt();
      } finally {
        parcel2.recycle();
        parcel1.recycle();
      } 
    }
    
    public void stopTrace(long param1Long, String param1String) throws RemoteException {
      Parcel parcel2 = Parcel.obtain();
      Parcel parcel1 = Parcel.obtain();
      try {
        parcel2.writeInterfaceToken("com.baidu.trace.IService");
        parcel2.writeLong(param1Long);
        parcel2.writeString(param1String);
        if (!this.mRemote.transact(8, parcel2, parcel1, 0) && IService.Stub.getDefaultImpl() != null) {
          IService.Stub.getDefaultImpl().stopTrace(param1Long, param1String);
        } else {
          parcel1.readException();
        } 
        return;
      } finally {
        parcel1.recycle();
        parcel2.recycle();
      } 
    }
    
    public void unregisterListener() throws RemoteException {
      Parcel parcel2 = Parcel.obtain();
      Parcel parcel1 = Parcel.obtain();
      try {
        parcel2.writeInterfaceToken("com.baidu.trace.IService");
        if (!this.mRemote.transact(14, parcel2, parcel1, 0) && IService.Stub.getDefaultImpl() != null) {
          IService.Stub.getDefaultImpl().unregisterListener();
        } else {
          parcel1.readException();
        } 
        return;
      } finally {
        parcel1.recycle();
        parcel2.recycle();
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\IService.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */