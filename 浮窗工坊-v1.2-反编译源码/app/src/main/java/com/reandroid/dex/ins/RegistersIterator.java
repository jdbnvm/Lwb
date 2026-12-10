package com.reandroid.dex.ins;

import com.reandroid.dex.common.RegistersTable;
import com.reandroid.dex.smali.SmaliFormat;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.collection.IndexIterator;
import com.reandroid.utils.collection.SizedSupplier;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class RegistersIterator implements SizedSupplier<RegisterReference>, Iterable<RegisterReference>, SmaliFormat {
    private final RegistersSet registersSet;
    private final RegistersTable registersTable;

    public RegistersIterator(RegistersTable registersTable, RegistersSet registersSet) {
        this.registersTable = registersTable;
        this.registersSet = registersSet;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.utils.collection.SizedSupplier
    /* renamed from: get */
    public RegisterReference mo7821get(int i) {
        return new RegisterReference(getRegistersTable(), getRegistersSet(), i);
    }

    @Override // com.reandroid.utils.collection.SizedItem
    public int size() {
        return getRegistersSet().getRegistersCount();
    }

    public void setSize(int i) {
        getRegistersSet().setRegistersCount(i);
    }

    public boolean isRange() {
        return getRegistersSet().getRegisterFormat().isRange();
    }

    @Override // java.lang.Iterable
    public Iterator<RegisterReference> iterator() {
        return new IndexIterator(this);
    }

    public RegistersSet getRegistersSet() {
        return this.registersSet;
    }

    public RegistersTable getRegistersTable() {
        return this.registersTable;
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        int size = size();
        if (size != 0) {
            if (isRange()) {
                mo7821get(0).append(smaliWriter);
                smaliWriter.append(" .. ");
                mo7821get(size - 1).append(smaliWriter);
            } else {
                for (int i = 0; i < size; i++) {
                    if (i != 0) {
                        smaliWriter.append(", ");
                    }
                    mo7821get(i).append(smaliWriter);
                }
            }
        }
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof RegistersIterator)) {
            return false;
        }
        RegistersIterator registersIterator = (RegistersIterator) obj;
        int size = size();
        if (size != registersIterator.size()) {
            return false;
        }
        for (int i = 0; i < size; i++) {
            if (!mo7821get(i).equals(registersIterator.mo7821get(i))) {
                return false;
            }
        }
        return true;
    }

    public int hashCode() {
        int size = size();
        int i = 1;
        for (int i2 = 0; i2 < size; i2++) {
            i = (i * 31) + mo7821get(i2).hashCode();
        }
        return i;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        int size = size();
        for (int i = 0; i < size; i++) {
            if (i != 0) {
                sb.append(", ");
            }
            sb.append(mo7821get(i));
        }
        return sb.toString();
    }
}
