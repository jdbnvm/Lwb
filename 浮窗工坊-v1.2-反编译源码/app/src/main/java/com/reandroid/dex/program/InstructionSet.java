package com.reandroid.dex.program;

import com.reandroid.dex.program.Instruction;
import java.util.Iterator;

/* loaded from: classes2.dex */
public interface InstructionSet<T extends Instruction> extends ProgramTypeDescriptor {
    T get(int i);

    T getAtAddress(int i);

    Iterator<? extends T> iterator();

    int size();
}
