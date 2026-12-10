package org.p017jf.dexlib2.dexbacked.util;

import java.util.Arrays;
import java.util.Iterator;
import org.p017jf.dexlib2.AccessFlags;
import org.p017jf.dexlib2.dexbacked.DexBackedDexFile;
import org.p017jf.dexlib2.dexbacked.DexBackedMethod;
import org.p017jf.dexlib2.dexbacked.DexBackedMethodImplementation;
import org.p017jf.dexlib2.dexbacked.DexBuffer;
import org.p017jf.dexlib2.dexbacked.DexReader;
import org.p017jf.dexlib2.iface.debug.DebugItem;
import org.p017jf.dexlib2.iface.debug.EndLocal;
import org.p017jf.dexlib2.iface.debug.LocalInfo;
import org.p017jf.dexlib2.immutable.debug.ImmutableEndLocal;
import org.p017jf.dexlib2.immutable.debug.ImmutableEpilogueBegin;
import org.p017jf.dexlib2.immutable.debug.ImmutableLineNumber;
import org.p017jf.dexlib2.immutable.debug.ImmutablePrologueEnd;
import org.p017jf.dexlib2.immutable.debug.ImmutableRestartLocal;
import org.p017jf.dexlib2.immutable.debug.ImmutableSetSourceFile;
import org.p017jf.dexlib2.immutable.debug.ImmutableStartLocal;
import org.p017jf.util.collection.EmptySet;

/* loaded from: classes3.dex */
public abstract class DebugInfo implements Iterable<DebugItem> {
    public abstract Iterator<String> getParameterNames(DexReader<?> dexReader);

    public abstract int getSize();

    public static DebugInfo newOrEmpty(DexBackedDexFile dexBackedDexFile, int i, DexBackedMethodImplementation dexBackedMethodImplementation) {
        if (i == 0) {
            return EmptyDebugInfo.INSTANCE;
        }
        return new DebugInfoImpl(dexBackedDexFile, i, dexBackedMethodImplementation);
    }

    private static class EmptyDebugInfo extends DebugInfo {
        public static final EmptyDebugInfo INSTANCE = new EmptyDebugInfo();

        @Override // org.p017jf.dexlib2.dexbacked.util.DebugInfo
        public int getSize() {
            return 0;
        }

        private EmptyDebugInfo() {
        }

        @Override // java.lang.Iterable
        public Iterator<DebugItem> iterator() {
            return EmptySet.m368of().iterator();
        }

        @Override // org.p017jf.dexlib2.dexbacked.util.DebugInfo
        public Iterator<String> getParameterNames(DexReader<?> dexReader) {
            return EmptySet.m368of().iterator();
        }
    }

    private static class DebugInfoImpl extends DebugInfo {
        private static final LocalInfo EMPTY_LOCAL_INFO = new LocalInfo() { // from class: org.jf.dexlib2.dexbacked.util.DebugInfo.DebugInfoImpl.1
            @Override // org.p017jf.dexlib2.iface.debug.LocalInfo
            public String getName() {
                return null;
            }

            @Override // org.p017jf.dexlib2.iface.debug.LocalInfo
            public String getSignature() {
                return null;
            }

            @Override // org.p017jf.dexlib2.iface.debug.LocalInfo
            public String getType() {
                return null;
            }
        };
        private final int debugInfoOffset;
        public final DexBackedDexFile dexFile;
        private final DexBackedMethodImplementation methodImpl;

        @Override // org.p017jf.dexlib2.dexbacked.util.DebugInfo
        public /* bridge */ /* synthetic */ Iterator getParameterNames(DexReader dexReader) {
            return getParameterNames((DexReader<?>) dexReader);
        }

        public DebugInfoImpl(DexBackedDexFile dexBackedDexFile, int i, DexBackedMethodImplementation dexBackedMethodImplementation) {
            this.dexFile = dexBackedDexFile;
            this.debugInfoOffset = i;
            this.methodImpl = dexBackedMethodImplementation;
        }

        @Override // java.lang.Iterable
        public Iterator<DebugItem> iterator() {
            LocalInfo localInfo;
            String type;
            DexReader<? extends DexBuffer> readerAt = this.dexFile.getDataBuffer().readerAt(this.debugInfoOffset);
            int readBigUleb128 = readerAt.readBigUleb128();
            int registerCount = this.methodImpl.getRegisterCount();
            LocalInfo[] localInfoArr = new LocalInfo[registerCount];
            Arrays.fill(localInfoArr, EMPTY_LOCAL_INFO);
            DexBackedMethod dexBackedMethod = this.methodImpl.method;
            ParameterIterator parameterIterator = new ParameterIterator(dexBackedMethod.getParameterTypes(), dexBackedMethod.getParameterAnnotations(), getParameterNames((DexReader<?>) readerAt));
            int i = 0;
            if (!AccessFlags.STATIC.isSet(this.methodImpl.method.getAccessFlags())) {
                localInfoArr[0] = new LocalInfo() { // from class: org.jf.dexlib2.dexbacked.util.DebugInfo.DebugInfoImpl.2
                    @Override // org.p017jf.dexlib2.iface.debug.LocalInfo
                    public String getSignature() {
                        return null;
                    }

                    @Override // org.p017jf.dexlib2.iface.debug.LocalInfo
                    public String getName() {
                        return "this";
                    }

                    @Override // org.p017jf.dexlib2.iface.debug.LocalInfo
                    public String getType() {
                        return DebugInfoImpl.this.methodImpl.method.getDefiningClass();
                    }
                };
                i = 1;
            }
            while (parameterIterator.hasNext()) {
                localInfoArr[i] = parameterIterator.next();
                i++;
            }
            if (i < registerCount) {
                int i2 = registerCount - 1;
                while (true) {
                    i--;
                    if (i <= -1 || ((type = (localInfo = localInfoArr[i]).getType()) != null && ((type.equals("J") || type.equals("D")) && i2 - 1 == i))) {
                        break;
                    }
                    localInfoArr[i2] = localInfo;
                    localInfoArr[i] = EMPTY_LOCAL_INFO;
                    i2--;
                }
            }
            return new VariableSizeLookaheadIterator<DebugItem>(this.dexFile.getDataBuffer(), readerAt.getOffset(), readBigUleb128, localInfoArr) { // from class: org.jf.dexlib2.dexbacked.util.DebugInfo.DebugInfoImpl.3
                private int codeAddress = 0;
                private int lineNumber;
                final /* synthetic */ int val$lineNumberStart;
                final /* synthetic */ LocalInfo[] val$locals;

                {
                    this.val$lineNumberStart = readBigUleb128;
                    this.val$locals = localInfoArr;
                    this.lineNumber = readBigUleb128;
                }

                @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeLookaheadIterator
                protected /* bridge */ /* synthetic */ DebugItem readNextItem(DexReader dexReader) {
                    return readNextItem2((DexReader<?>) dexReader);
                }

                /* JADX WARN: Removed duplicated region for block: B:24:0x0076  */
                /* JADX WARN: Removed duplicated region for block: B:37:0x0096  */
                /* JADX WARN: Removed duplicated region for block: B:40:0x00b1  */
                /* JADX WARN: Removed duplicated region for block: B:42:0x009b  */
                @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeLookaheadIterator
                /* renamed from: readNextItem, reason: avoid collision after fix types in other method */
                /*
                    Code decompiled incorrectly, please refer to instructions dump.
                */
                protected DebugItem readNextItem2(DexReader<?> dexReader) {
                    LocalInfo localInfo2;
                    LocalInfo localInfo3;
                    while (true) {
                        int readUbyte = dexReader.readUbyte();
                        boolean z = true;
                        switch (readUbyte) {
                            case 0:
                                return endOfData();
                            case 1:
                                this.codeAddress += dexReader.readSmallUleb128();
                                break;
                            case 2:
                                this.lineNumber += dexReader.readSleb128();
                                break;
                            case 3:
                                int readSmallUleb128 = dexReader.readSmallUleb128();
                                ImmutableStartLocal immutableStartLocal = new ImmutableStartLocal(this.codeAddress, readSmallUleb128, DebugInfoImpl.this.dexFile.getStringSection().get(dexReader.readSmallUleb128() - 1), DebugInfoImpl.this.dexFile.getTypeSection().get(dexReader.readSmallUleb128() - 1), null);
                                if (readSmallUleb128 >= 0) {
                                    LocalInfo[] localInfoArr2 = this.val$locals;
                                    if (readSmallUleb128 < localInfoArr2.length) {
                                        localInfoArr2[readSmallUleb128] = immutableStartLocal;
                                    }
                                }
                                return immutableStartLocal;
                            case 4:
                                int readSmallUleb1282 = dexReader.readSmallUleb128();
                                ImmutableStartLocal immutableStartLocal2 = new ImmutableStartLocal(this.codeAddress, readSmallUleb1282, DebugInfoImpl.this.dexFile.getStringSection().get(dexReader.readSmallUleb128() - 1), DebugInfoImpl.this.dexFile.getTypeSection().get(dexReader.readSmallUleb128() - 1), DebugInfoImpl.this.dexFile.getStringSection().get(dexReader.readSmallUleb128() - 1));
                                if (readSmallUleb1282 >= 0) {
                                    LocalInfo[] localInfoArr3 = this.val$locals;
                                    if (readSmallUleb1282 < localInfoArr3.length) {
                                        localInfoArr3[readSmallUleb1282] = immutableStartLocal2;
                                    }
                                }
                                return immutableStartLocal2;
                            case 5:
                                int readSmallUleb1283 = dexReader.readSmallUleb128();
                                boolean z2 = false;
                                if (readSmallUleb1283 >= 0) {
                                    LocalInfo[] localInfoArr4 = this.val$locals;
                                    if (readSmallUleb1283 < localInfoArr4.length) {
                                        localInfo2 = localInfoArr4[readSmallUleb1283];
                                        if (localInfo2 instanceof EndLocal) {
                                            z2 = z;
                                        } else {
                                            localInfo2 = DebugInfoImpl.EMPTY_LOCAL_INFO;
                                        }
                                        ImmutableEndLocal immutableEndLocal = new ImmutableEndLocal(this.codeAddress, readSmallUleb1283, localInfo2.getName(), localInfo2.getType(), localInfo2.getSignature());
                                        if (z2) {
                                            this.val$locals[readSmallUleb1283] = immutableEndLocal;
                                        }
                                        return immutableEndLocal;
                                    }
                                }
                                localInfo2 = DebugInfoImpl.EMPTY_LOCAL_INFO;
                                z = false;
                                if (localInfo2 instanceof EndLocal) {
                                }
                                ImmutableEndLocal immutableEndLocal2 = new ImmutableEndLocal(this.codeAddress, readSmallUleb1283, localInfo2.getName(), localInfo2.getType(), localInfo2.getSignature());
                                if (z2) {
                                }
                                return immutableEndLocal2;
                            case 6:
                                int readSmallUleb1284 = dexReader.readSmallUleb128();
                                if (readSmallUleb1284 >= 0) {
                                    LocalInfo[] localInfoArr5 = this.val$locals;
                                    if (readSmallUleb1284 < localInfoArr5.length) {
                                        localInfo3 = localInfoArr5[readSmallUleb1284];
                                        ImmutableRestartLocal immutableRestartLocal = new ImmutableRestartLocal(this.codeAddress, readSmallUleb1284, localInfo3.getName(), localInfo3.getType(), localInfo3.getSignature());
                                        if (readSmallUleb1284 >= 0) {
                                            LocalInfo[] localInfoArr6 = this.val$locals;
                                            if (readSmallUleb1284 < localInfoArr6.length) {
                                                localInfoArr6[readSmallUleb1284] = immutableRestartLocal;
                                            }
                                        }
                                        return immutableRestartLocal;
                                    }
                                }
                                localInfo3 = DebugInfoImpl.EMPTY_LOCAL_INFO;
                                ImmutableRestartLocal immutableRestartLocal2 = new ImmutableRestartLocal(this.codeAddress, readSmallUleb1284, localInfo3.getName(), localInfo3.getType(), localInfo3.getSignature());
                                if (readSmallUleb1284 >= 0) {
                                }
                                return immutableRestartLocal2;
                            case 7:
                                return new ImmutablePrologueEnd(this.codeAddress);
                            case 8:
                                return new ImmutableEpilogueBegin(this.codeAddress);
                            case 9:
                                return new ImmutableSetSourceFile(this.codeAddress, DebugInfoImpl.this.dexFile.getStringSection().get(dexReader.readSmallUleb128() - 1));
                            default:
                                this.codeAddress += (readUbyte - 10) / 15;
                                this.lineNumber += (r0 % 15) - 4;
                                return new ImmutableLineNumber(this.codeAddress, this.lineNumber);
                        }
                    }
                }
            };
        }

        @Override // org.p017jf.dexlib2.dexbacked.util.DebugInfo
        public VariableSizeIterator<String> getParameterNames(DexReader<?> dexReader) {
            if (dexReader == null) {
                dexReader = this.dexFile.getDataBuffer().readerAt(this.debugInfoOffset);
                dexReader.skipUleb128();
            }
            return new VariableSizeIterator<String>(dexReader, dexReader.readSmallUleb128()) { // from class: org.jf.dexlib2.dexbacked.util.DebugInfo.DebugInfoImpl.4
                @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeIterator
                protected /* bridge */ /* synthetic */ String readNextItem(DexReader dexReader2, int i) {
                    return readNextItem2((DexReader<?>) dexReader2, i);
                }

                @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeIterator
                /* renamed from: readNextItem, reason: avoid collision after fix types in other method */
                protected String readNextItem2(DexReader<?> dexReader2, int i) {
                    return DebugInfoImpl.this.dexFile.getStringSection().get(dexReader2.readSmallUleb128() - 1);
                }
            };
        }

        @Override // org.p017jf.dexlib2.dexbacked.util.DebugInfo
        public int getSize() {
            Iterator<DebugItem> it = iterator();
            while (it.hasNext()) {
                it.next();
            }
            return ((VariableSizeLookaheadIterator) it).getReaderOffset() - this.debugInfoOffset;
        }
    }
}
