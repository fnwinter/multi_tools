package com.baidu.trace;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import java.util.Map;

public interface IListener extends IInterface {
  void extendedOperationCallback(int paramInt, String paramString) throws RemoteException;
  
  Map gatherAttribute(long paramLong) throws RemoteException;
  
  void pushCallback(byte paramByte, String paramString) throws RemoteException;
  
  void startGatherCallback(int paramInt) throws RemoteException;
  
  void startTraceCallback(int paramInt) throws RemoteException;
  
  void stopGatherCallback(int paramInt) throws RemoteException;
  
  void stopTraceCallback(int paramInt) throws RemoteException;
  
  void uploadCallback(int paramInt1, int paramInt2, int paramInt3) throws RemoteException;
  
  public static class Default implements IListener {
    public IBinder asBinder() {
      return null;
    }
    
    public void extendedOperationCallback(int param1Int, String param1String) throws RemoteException {}
    
    public Map gatherAttribute(long param1Long) throws RemoteException {
      return null;
    }
    
    public void pushCallback(byte param1Byte, String param1String) throws RemoteException {}
    
    public void startGatherCallback(int param1Int) throws RemoteException {}
    
    public void startTraceCallback(int param1Int) throws RemoteException {}
    
    public void stopGatherCallback(int param1Int) throws RemoteException {}
    
    public void stopTraceCallback(int param1Int) throws RemoteException {}
    
    public void uploadCallback(int param1Int1, int param1Int2, int param1Int3) throws RemoteException {}
  }
  
  public static abstract class Stub extends Binder implements IListener {
    private static final String DESCRIPTOR = "com.baidu.trace.IListener";
    
    static final int TRANSACTION_extendedOperationCallback = 7;
    
    static final int TRANSACTION_gatherAttribute = 5;
    
    static final int TRANSACTION_pushCallback = 6;
    
    static final int TRANSACTION_startGatherCallback = 3;
    
    static final int TRANSACTION_startTraceCallback = 1;
    
    static final int TRANSACTION_stopGatherCallback = 4;
    
    static final int TRANSACTION_stopTraceCallback = 2;
    
    static final int TRANSACTION_uploadCallback = 8;
    
    public Stub() {
      attachInterface(this, "com.baidu.trace.IListener");
    }
    
    public static IListener asInterface(IBinder param1IBinder) {
      if (param1IBinder == null)
        return null; 
      IInterface iInterface = param1IBinder.queryLocalInterface("com.baidu.trace.IListener");
      return (iInterface != null && iInterface instanceof IListener) ? (IListener)iInterface : new Proxy(param1IBinder);
    }
    
    public static IListener getDefaultImpl() {
      return Proxy.sDefaultImpl;
    }
    
    public static boolean setDefaultImpl(IListener param1IListener) {
      if (Proxy.sDefaultImpl == null && param1IListener != null) {
        Proxy.sDefaultImpl = param1IListener;
        return true;
      } 
      return false;
    }
    
    public IBinder asBinder() {
      return (IBinder)this;
    }
    
    public boolean onTransact(int param1Int1, Parcel param1Parcel1, Parcel param1Parcel2, int param1Int2) throws RemoteException {
      if (param1Int1 != 1598968902) {
        Map map;
        switch (param1Int1) {
          default:
            return super.onTransact(param1Int1, param1Parcel1, param1Parcel2, param1Int2);
          case 8:
            param1Parcel1.enforceInterface("com.baidu.trace.IListener");
            uploadCallback(param1Parcel1.readInt(), param1Parcel1.readInt(), param1Parcel1.readInt());
            param1Parcel2.writeNoException();
            return true;
          case 7:
            param1Parcel1.enforceInterface("com.baidu.trace.IListener");
            extendedOperationCallback(param1Parcel1.readInt(), param1Parcel1.readString());
            param1Parcel2.writeNoException();
            return true;
          case 6:
            param1Parcel1.enforceInterface("com.baidu.trace.IListener");
            pushCallback(param1Parcel1.readByte(), param1Parcel1.readString());
            param1Parcel2.writeNoException();
            return true;
          case 5:
            param1Parcel1.enforceInterface("com.baidu.trace.IListener");
            map = gatherAttribute(param1Parcel1.readLong());
            param1Parcel2.writeNoException();
            param1Parcel2.writeMap(map);
            return true;
          case 4:
            map.enforceInterface("com.baidu.trace.IListener");
            stopGatherCallback(map.readInt());
            param1Parcel2.writeNoException();
            return true;
          case 3:
            map.enforceInterface("com.baidu.trace.IListener");
            startGatherCallback(map.readInt());
            param1Parcel2.writeNoException();
            return true;
          case 2:
            map.enforceInterface("com.baidu.trace.IListener");
            stopTraceCallback(map.readInt());
            param1Parcel2.writeNoException();
            return true;
          case 1:
            break;
        } 
        map.enforceInterface("com.baidu.trace.IListener");
        startTraceCallback(map.readInt());
        param1Parcel2.writeNoException();
        return true;
      } 
      param1Parcel2.writeString("com.baidu.trace.IListener");
      return true;
    }
    
    private static class Proxy implements IListener {
      public static IListener sDefaultImpl;
      
      private IBinder mRemote;
      
      Proxy(IBinder param2IBinder) {
        this.mRemote = param2IBinder;
      }
      
      public IBinder asBinder() {
        return this.mRemote;
      }
      
      public void extendedOperationCallback(int param2Int, String param2String) throws RemoteException {
        Parcel parcel2 = Parcel.obtain();
        Parcel parcel1 = Parcel.obtain();
        try {
          parcel2.writeInterfaceToken("com.baidu.trace.IListener");
          parcel2.writeInt(param2Int);
          parcel2.writeString(param2String);
          if (!this.mRemote.transact(7, parcel2, parcel1, 0) && IListener.Stub.getDefaultImpl() != null) {
            IListener.Stub.getDefaultImpl().extendedOperationCallback(param2Int, param2String);
          } else {
            parcel1.readException();
          } 
          return;
        } finally {
          parcel1.recycle();
          parcel2.recycle();
        } 
      }
      
      public Map gatherAttribute(long param2Long) throws RemoteException {
        Parcel parcel1 = Parcel.obtain();
        Parcel parcel2 = Parcel.obtain();
        try {
          parcel1.writeInterfaceToken("com.baidu.trace.IListener");
          parcel1.writeLong(param2Long);
          if (!this.mRemote.transact(5, parcel1, parcel2, 0) && IListener.Stub.getDefaultImpl() != null)
            return IListener.Stub.getDefaultImpl().gatherAttribute(param2Long); 
          parcel2.readException();
          return parcel2.readHashMap(getClass().getClassLoader());
        } finally {
          parcel2.recycle();
          parcel1.recycle();
        } 
      }
      
      public String getInterfaceDescriptor() {
        return "com.baidu.trace.IListener";
      }
      
      public void pushCallback(byte param2Byte, String param2String) throws RemoteException {
        Parcel parcel2 = Parcel.obtain();
        Parcel parcel1 = Parcel.obtain();
        try {
          parcel2.writeInterfaceToken("com.baidu.trace.IListener");
          parcel2.writeByte(param2Byte);
          parcel2.writeString(param2String);
          if (!this.mRemote.transact(6, parcel2, parcel1, 0) && IListener.Stub.getDefaultImpl() != null) {
            IListener.Stub.getDefaultImpl().pushCallback(param2Byte, param2String);
          } else {
            parcel1.readException();
          } 
          return;
        } finally {
          parcel1.recycle();
          parcel2.recycle();
        } 
      }
      
      public void startGatherCallback(int param2Int) throws RemoteException {
        Parcel parcel1 = Parcel.obtain();
        Parcel parcel2 = Parcel.obtain();
        try {
          parcel1.writeInterfaceToken("com.baidu.trace.IListener");
          parcel1.writeInt(param2Int);
          if (!this.mRemote.transact(3, parcel1, parcel2, 0) && IListener.Stub.getDefaultImpl() != null) {
            IListener.Stub.getDefaultImpl().startGatherCallback(param2Int);
          } else {
            parcel2.readException();
          } 
          return;
        } finally {
          parcel2.recycle();
          parcel1.recycle();
        } 
      }
      
      public void startTraceCallback(int param2Int) throws RemoteException {
        Parcel parcel2 = Parcel.obtain();
        Parcel parcel1 = Parcel.obtain();
        try {
          parcel2.writeInterfaceToken("com.baidu.trace.IListener");
          parcel2.writeInt(param2Int);
          if (!this.mRemote.transact(1, parcel2, parcel1, 0) && IListener.Stub.getDefaultImpl() != null) {
            IListener.Stub.getDefaultImpl().startTraceCallback(param2Int);
          } else {
            parcel1.readException();
          } 
          return;
        } finally {
          parcel1.recycle();
          parcel2.recycle();
        } 
      }
      
      public void stopGatherCallback(int param2Int) throws RemoteException {
        Parcel parcel2 = Parcel.obtain();
        Parcel parcel1 = Parcel.obtain();
        try {
          parcel2.writeInterfaceToken("com.baidu.trace.IListener");
          parcel2.writeInt(param2Int);
          if (!this.mRemote.transact(4, parcel2, parcel1, 0) && IListener.Stub.getDefaultImpl() != null) {
            IListener.Stub.getDefaultImpl().stopGatherCallback(param2Int);
          } else {
            parcel1.readException();
          } 
          return;
        } finally {
          parcel1.recycle();
          parcel2.recycle();
        } 
      }
      
      public void stopTraceCallback(int param2Int) throws RemoteException {
        Parcel parcel2 = Parcel.obtain();
        Parcel parcel1 = Parcel.obtain();
        try {
          parcel2.writeInterfaceToken("com.baidu.trace.IListener");
          parcel2.writeInt(param2Int);
          if (!this.mRemote.transact(2, parcel2, parcel1, 0) && IListener.Stub.getDefaultImpl() != null) {
            IListener.Stub.getDefaultImpl().stopTraceCallback(param2Int);
          } else {
            parcel1.readException();
          } 
          return;
        } finally {
          parcel1.recycle();
          parcel2.recycle();
        } 
      }
      
      public void uploadCallback(int param2Int1, int param2Int2, int param2Int3) throws RemoteException {
        Parcel parcel2 = Parcel.obtain();
        Parcel parcel1 = Parcel.obtain();
        try {
          parcel2.writeInterfaceToken("com.baidu.trace.IListener");
          parcel2.writeInt(param2Int1);
          parcel2.writeInt(param2Int2);
          parcel2.writeInt(param2Int3);
          if (!this.mRemote.transact(8, parcel2, parcel1, 0) && IListener.Stub.getDefaultImpl() != null) {
            IListener.Stub.getDefaultImpl().uploadCallback(param2Int1, param2Int2, param2Int3);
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
  
  private static class Proxy implements IListener {
    public static IListener sDefaultImpl;
    
    private IBinder mRemote;
    
    Proxy(IBinder param1IBinder) {
      this.mRemote = param1IBinder;
    }
    
    public IBinder asBinder() {
      return this.mRemote;
    }
    
    public void extendedOperationCallback(int param1Int, String param1String) throws RemoteException {
      Parcel parcel2 = Parcel.obtain();
      Parcel parcel1 = Parcel.obtain();
      try {
        parcel2.writeInterfaceToken("com.baidu.trace.IListener");
        parcel2.writeInt(param1Int);
        parcel2.writeString(param1String);
        if (!this.mRemote.transact(7, parcel2, parcel1, 0) && IListener.Stub.getDefaultImpl() != null) {
          IListener.Stub.getDefaultImpl().extendedOperationCallback(param1Int, param1String);
        } else {
          parcel1.readException();
        } 
        return;
      } finally {
        parcel1.recycle();
        parcel2.recycle();
      } 
    }
    
    public Map gatherAttribute(long param1Long) throws RemoteException {
      Parcel parcel1 = Parcel.obtain();
      Parcel parcel2 = Parcel.obtain();
      try {
        parcel1.writeInterfaceToken("com.baidu.trace.IListener");
        parcel1.writeLong(param1Long);
        if (!this.mRemote.transact(5, parcel1, parcel2, 0) && IListener.Stub.getDefaultImpl() != null)
          return IListener.Stub.getDefaultImpl().gatherAttribute(param1Long); 
        parcel2.readException();
        return parcel2.readHashMap(getClass().getClassLoader());
      } finally {
        parcel2.recycle();
        parcel1.recycle();
      } 
    }
    
    public String getInterfaceDescriptor() {
      return "com.baidu.trace.IListener";
    }
    
    public void pushCallback(byte param1Byte, String param1String) throws RemoteException {
      Parcel parcel2 = Parcel.obtain();
      Parcel parcel1 = Parcel.obtain();
      try {
        parcel2.writeInterfaceToken("com.baidu.trace.IListener");
        parcel2.writeByte(param1Byte);
        parcel2.writeString(param1String);
        if (!this.mRemote.transact(6, parcel2, parcel1, 0) && IListener.Stub.getDefaultImpl() != null) {
          IListener.Stub.getDefaultImpl().pushCallback(param1Byte, param1String);
        } else {
          parcel1.readException();
        } 
        return;
      } finally {
        parcel1.recycle();
        parcel2.recycle();
      } 
    }
    
    public void startGatherCallback(int param1Int) throws RemoteException {
      Parcel parcel1 = Parcel.obtain();
      Parcel parcel2 = Parcel.obtain();
      try {
        parcel1.writeInterfaceToken("com.baidu.trace.IListener");
        parcel1.writeInt(param1Int);
        if (!this.mRemote.transact(3, parcel1, parcel2, 0) && IListener.Stub.getDefaultImpl() != null) {
          IListener.Stub.getDefaultImpl().startGatherCallback(param1Int);
        } else {
          parcel2.readException();
        } 
        return;
      } finally {
        parcel2.recycle();
        parcel1.recycle();
      } 
    }
    
    public void startTraceCallback(int param1Int) throws RemoteException {
      Parcel parcel2 = Parcel.obtain();
      Parcel parcel1 = Parcel.obtain();
      try {
        parcel2.writeInterfaceToken("com.baidu.trace.IListener");
        parcel2.writeInt(param1Int);
        if (!this.mRemote.transact(1, parcel2, parcel1, 0) && IListener.Stub.getDefaultImpl() != null) {
          IListener.Stub.getDefaultImpl().startTraceCallback(param1Int);
        } else {
          parcel1.readException();
        } 
        return;
      } finally {
        parcel1.recycle();
        parcel2.recycle();
      } 
    }
    
    public void stopGatherCallback(int param1Int) throws RemoteException {
      Parcel parcel2 = Parcel.obtain();
      Parcel parcel1 = Parcel.obtain();
      try {
        parcel2.writeInterfaceToken("com.baidu.trace.IListener");
        parcel2.writeInt(param1Int);
        if (!this.mRemote.transact(4, parcel2, parcel1, 0) && IListener.Stub.getDefaultImpl() != null) {
          IListener.Stub.getDefaultImpl().stopGatherCallback(param1Int);
        } else {
          parcel1.readException();
        } 
        return;
      } finally {
        parcel1.recycle();
        parcel2.recycle();
      } 
    }
    
    public void stopTraceCallback(int param1Int) throws RemoteException {
      Parcel parcel2 = Parcel.obtain();
      Parcel parcel1 = Parcel.obtain();
      try {
        parcel2.writeInterfaceToken("com.baidu.trace.IListener");
        parcel2.writeInt(param1Int);
        if (!this.mRemote.transact(2, parcel2, parcel1, 0) && IListener.Stub.getDefaultImpl() != null) {
          IListener.Stub.getDefaultImpl().stopTraceCallback(param1Int);
        } else {
          parcel1.readException();
        } 
        return;
      } finally {
        parcel1.recycle();
        parcel2.recycle();
      } 
    }
    
    public void uploadCallback(int param1Int1, int param1Int2, int param1Int3) throws RemoteException {
      Parcel parcel2 = Parcel.obtain();
      Parcel parcel1 = Parcel.obtain();
      try {
        parcel2.writeInterfaceToken("com.baidu.trace.IListener");
        parcel2.writeInt(param1Int1);
        parcel2.writeInt(param1Int2);
        parcel2.writeInt(param1Int3);
        if (!this.mRemote.transact(8, parcel2, parcel1, 0) && IListener.Stub.getDefaultImpl() != null) {
          IListener.Stub.getDefaultImpl().uploadCallback(param1Int1, param1Int2, param1Int3);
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


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\IListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */