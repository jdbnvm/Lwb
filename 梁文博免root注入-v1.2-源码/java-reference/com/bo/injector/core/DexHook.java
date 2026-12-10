package com.bo.injector.core;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import org.jf.dexlib2.DexFileFactory;
import org.jf.dexlib2.Opcode;
import org.jf.dexlib2.Opcodes;
import org.jf.dexlib2.builder.instruction.BuilderInstruction35c;
import org.jf.dexlib2.dexbacked.DexBackedClassDef;
import org.jf.dexlib2.dexbacked.DexBackedDexFile;
import org.jf.dexlib2.iface.Method;
import org.jf.dexlib2.iface.MethodImplementation;
import org.jf.dexlib2.iface.instruction.Instruction;
import org.jf.dexlib2.immutable.ImmutableClassDef;
import org.jf.dexlib2.immutable.ImmutableDexFile;
import org.jf.dexlib2.immutable.ImmutableMethod;
import org.jf.dexlib2.immutable.ImmutableMethodImplementation;
import org.jf.dexlib2.immutable.ImmutableTryBlock;
import org.jf.dexlib2.immutable.debug.ImmutableDebugItem;
import org.jf.dexlib2.immutable.instruction.ImmutableInstruction;
import org.jf.dexlib2.immutable.reference.ImmutableMethodReference;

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
        File fileCreateTempFile;
        File fileCreateTempFile2;
        Method methodTryPatch;
        try {
            fileCreateTempFile2 = File.createTempFile("bo_in", ".dex", file);
            try {
                fileCreateTempFile = File.createTempFile("bo_out", ".dex", file);
                try {
                    writeFile(fileCreateTempFile2, bArr);
                    DexBackedDexFile dexBackedDexFileLoadDexFile = DexFileFactory.loadDexFile(fileCreateTempFile2, Opcodes.getDefault());
                    ArrayList arrayList = new ArrayList();
                    boolean z = false;
                    for (DexBackedClassDef dexBackedClassDef : dexBackedDexFileLoadDexFile.getClasses()) {
                        if (TARGET_CLASS.equals(dexBackedClassDef.getType())) {
                            ArrayList arrayList2 = new ArrayList();
                            boolean z2 = false;
                            for (Method method : dexBackedClassDef.getMethods()) {
                                if (!isTarget(method) || method.getImplementation() == null || (methodTryPatch = tryPatch(method)) == null) {
                                    arrayList2.add(method);
                                } else {
                                    arrayList2.add(methodTryPatch);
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
                    DexFileFactory.writeDexFile(fileCreateTempFile.getPath(), new ImmutableDexFile(dexBackedDexFileLoadDexFile.getOpcodes(), arrayList));
                    byte[] file2 = readFile(fileCreateTempFile);
                    debugInfo = "patched dex: " + file2.length + " bytes";
                    if (fileCreateTempFile2 != null) {
                        fileCreateTempFile2.delete();
                    }
                    if (fileCreateTempFile != null) {
                        fileCreateTempFile.delete();
                    }
                    return file2;
                } catch (Throwable th) {
                    th = th;
                    try {
                        debugInfo = "dex patch failed: " + th;
                        if (fileCreateTempFile2 != null) {
                            fileCreateTempFile2.delete();
                        }
                        if (fileCreateTempFile != null) {
                            fileCreateTempFile.delete();
                        }
                        return null;
                    } finally {
                        if (fileCreateTempFile2 != null) {
                            fileCreateTempFile2.delete();
                        }
                        if (fileCreateTempFile != null) {
                            fileCreateTempFile.delete();
                        }
                    }
                }
            } catch (Throwable th2) {
                th = th2;
                fileCreateTempFile = null;
            }
        } catch (Throwable th3) {
            th = th3;
            fileCreateTempFile = null;
            fileCreateTempFile2 = null;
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
            arrayList.add(ImmutableInstruction.of(new BuilderInstruction35c(Opcode.INVOKE_STATIC, 1, registerCount - 1, 0, 0, 0, 0, immutableMethodReference)));
            Iterator<? extends Instruction> it = implementation.getInstructions().iterator();
            while (it.hasNext()) {
                arrayList.add(ImmutableInstruction.of(it.next()));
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
                int i2 = fileInputStream.read(bArr, i, length - i);
                if (i2 <= 0) {
                    break;
                }
                i += i2;
            } finally {
                fileInputStream.close();
            }
        }
        return bArr;
    }
}
