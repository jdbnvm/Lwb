package com.p007bo.injector.core;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import org.p017jf.dexlib2.DexFileFactory;
import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.Opcodes;
import org.p017jf.dexlib2.builder.instruction.BuilderInstruction35c;
import org.p017jf.dexlib2.dexbacked.DexBackedClassDef;
import org.p017jf.dexlib2.dexbacked.DexBackedDexFile;
import org.p017jf.dexlib2.iface.Method;
import org.p017jf.dexlib2.iface.MethodImplementation;
import org.p017jf.dexlib2.iface.instruction.Instruction;
import org.p017jf.dexlib2.immutable.ImmutableClassDef;
import org.p017jf.dexlib2.immutable.ImmutableDexFile;
import org.p017jf.dexlib2.immutable.ImmutableMethod;
import org.p017jf.dexlib2.immutable.ImmutableMethodImplementation;
import org.p017jf.dexlib2.immutable.ImmutableTryBlock;
import org.p017jf.dexlib2.immutable.debug.ImmutableDebugItem;
import org.p017jf.dexlib2.immutable.instruction.ImmutableInstruction;
import org.p017jf.dexlib2.immutable.reference.ImmutableMethodReference;

/* loaded from: classes3.dex */
public final class DexHook {
    private static final String HOOK_CLASS = "Lcom/inject/NetHook;";
    private static final String HOOK_METHOD = "install";
    private static final String TARGET_CLASS = "Lokhttp3/OkHttpClient$Builder;";
    private static final String TARGET_METHOD = "build";
    private static final String TARGET_RETURN = "Lokhttp3/OkHttpClient;";
    public static String debugInfo;

    private DexHook() {
    }

    public static byte[] patch(byte[] bArr, File file) {
        File file2;
        File file3;
        Method tryPatch;
        try {
            file3 = File.createTempFile("bo_in", ".dex", file);
            try {
                file2 = File.createTempFile("bo_out", ".dex", file);
                try {
                    writeFile(file3, bArr);
                    DexBackedDexFile loadDexFile = DexFileFactory.loadDexFile(file3, Opcodes.getDefault());
                    ArrayList arrayList = new ArrayList();
                    boolean z = false;
                    for (DexBackedClassDef dexBackedClassDef : loadDexFile.getClasses()) {
                        if (TARGET_CLASS.equals(dexBackedClassDef.getType())) {
                            ArrayList arrayList2 = new ArrayList();
                            boolean z2 = false;
                            for (Method method : dexBackedClassDef.getMethods()) {
                                if (!isTarget(method) || method.getImplementation() == null || (tryPatch = tryPatch(method)) == null) {
                                    arrayList2.add(method);
                                } else {
                                    arrayList2.add(tryPatch);
                                    z2 = true;
                                }
                            }
                            if (z2) {
                                arrayList.add(new ImmutableClassDef(dexBackedClassDef.getType(), dexBackedClassDef.getAccessFlags(), dexBackedClassDef.getSuperclass(), dexBackedClassDef.getInterfaces(), dexBackedClassDef.getSourceFile(), dexBackedClassDef.getAnnotations(), dexBackedClassDef.getFields(), arrayList2));
                                z = true;
                            } else {
                                arrayList.add(dexBackedClassDef);
                            }
                        } else {
                            arrayList.add(dexBackedClassDef);
                        }
                    }
                    if (!z) {
                        return null;
                    }
                    DexFileFactory.writeDexFile(file2.getPath(), new ImmutableDexFile(loadDexFile.getOpcodes(), arrayList));
                    byte[] readFile = readFile(file2);
                    debugInfo = "patched dex: " + readFile.length + " bytes";
                    if (file3 != null) {
                        file3.delete();
                    }
                    if (file2 != null) {
                        file2.delete();
                    }
                    return readFile;
                } catch (Throwable th) {
                    th = th;
                    try {
                        debugInfo = "dex patch failed: " + th;
                        if (file3 != null) {
                            file3.delete();
                        }
                        if (file2 != null) {
                            file2.delete();
                        }
                        return null;
                    } finally {
                        if (file3 != null) {
                            file3.delete();
                        }
                        if (file2 != null) {
                            file2.delete();
                        }
                    }
                }
            } catch (Throwable th2) {
                th = th2;
                file2 = null;
            }
        } catch (Throwable th3) {
            th = th3;
            file2 = null;
            file3 = null;
        }
    }

    private static boolean isTarget(Method method) {
        if (TARGET_METHOD.equals(method.getName()) && TARGET_RETURN.equals(method.getReturnType())) {
            return method.getParameterTypes().isEmpty();
        }
        return false;
    }

    private static Method tryPatch(Method method) {
        int registerCount;
        try {
            MethodImplementation implementation = method.getImplementation();
            if (implementation == null || !implementation.getTryBlocks().isEmpty() || (registerCount = implementation.getRegisterCount()) <= 0) {
                return null;
            }
            ImmutableMethodReference immutableMethodReference = new ImmutableMethodReference(HOOK_CLASS, HOOK_METHOD, (List<String>) Collections.singletonList("Ljava/lang/Object;"), "V");
            ArrayList arrayList = new ArrayList();
            arrayList.add(ImmutableInstruction.m288of(new BuilderInstruction35c(Opcode.INVOKE_STATIC, 1, registerCount - 1, 0, 0, 0, 0, immutableMethodReference)));
            Iterator<? extends Instruction> it = implementation.getInstructions().iterator();
            while (it.hasNext()) {
                arrayList.add(ImmutableInstruction.m288of(it.next()));
            }
            return new ImmutableMethod(method.getDefiningClass(), method.getName(), method.getParameters(), method.getReturnType(), method.getAccessFlags(), method.getAnnotations(), method.getHiddenApiRestrictions(), new ImmutableMethodImplementation(registerCount, (List<? extends ImmutableInstruction>) arrayList, (List<? extends ImmutableTryBlock>) Collections.emptyList(), (List<? extends ImmutableDebugItem>) Collections.emptyList()));
        } catch (Throwable th) {
            debugInfo = "patch method failed: " + th;
            return null;
        }
    }

    private static void writeFile(File file, byte[] bArr) throws IOException {
        FileOutputStream fileOutputStream = new FileOutputStream(file);
        try {
            fileOutputStream.write(bArr);
        } finally {
            fileOutputStream.close();
        }
    }

    private static byte[] readFile(File file) throws IOException {
        int length = (int) file.length();
        byte[] bArr = new byte[length];
        FileInputStream fileInputStream = new FileInputStream(file);
        int i = 0;
        while (i < length) {
            try {
                int read = fileInputStream.read(bArr, i, length - i);
                if (read <= 0) {
                    break;
                }
                i += read;
            } finally {
                fileInputStream.close();
            }
        }
        return bArr;
    }
}
