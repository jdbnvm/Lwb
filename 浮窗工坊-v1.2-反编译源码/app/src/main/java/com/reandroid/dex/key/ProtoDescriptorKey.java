package com.reandroid.dex.key;

/* loaded from: classes2.dex */
public interface ProtoDescriptorKey extends TypeDescriptorKey {
    KeyList<? extends TypeDescriptorKey> getParameters();

    TypeDescriptorKey getReturnType();

    default int getParametersCount() {
        return getParameters().size();
    }

    default TypeDescriptorKey getParameter(int i) {
        return getParameters().get(i);
    }
}
