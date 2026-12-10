package com.reandroid.dex.program;

import com.reandroid.dex.program.InstructionOpcode;
import java.util.Iterator;

/* loaded from: classes3.dex */
public interface Opcodes<T extends InstructionOpcode> extends Iterable<T>, ProgramTypeDescriptor {
    int count();

    T get(int i);

    T get(String str);

    @Override // java.lang.Iterable
    Iterator<T> iterator();
}
