package org.p017jf.dexlib2.dexbacked.raw;

import com.beust.jcommander.Parameters;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import org.p017jf.dexlib2.Format;
import org.p017jf.dexlib2.VerificationError;
import org.p017jf.dexlib2.dexbacked.CDexBackedDexFile;
import org.p017jf.dexlib2.dexbacked.DexBuffer;
import org.p017jf.dexlib2.dexbacked.DexReader;
import org.p017jf.dexlib2.dexbacked.instruction.DexBackedInstruction;
import org.p017jf.dexlib2.dexbacked.raw.util.DexAnnotator;
import org.p017jf.dexlib2.formatter.DexFormatter;
import org.p017jf.dexlib2.iface.instruction.FieldOffsetInstruction;
import org.p017jf.dexlib2.iface.instruction.InlineIndexInstruction;
import org.p017jf.dexlib2.iface.instruction.Instruction;
import org.p017jf.dexlib2.iface.instruction.NarrowLiteralInstruction;
import org.p017jf.dexlib2.iface.instruction.OffsetInstruction;
import org.p017jf.dexlib2.iface.instruction.OneRegisterInstruction;
import org.p017jf.dexlib2.iface.instruction.ReferenceInstruction;
import org.p017jf.dexlib2.iface.instruction.SwitchElement;
import org.p017jf.dexlib2.iface.instruction.ThreeRegisterInstruction;
import org.p017jf.dexlib2.iface.instruction.TwoRegisterInstruction;
import org.p017jf.dexlib2.iface.instruction.VerificationErrorInstruction;
import org.p017jf.dexlib2.iface.instruction.VtableIndexInstruction;
import org.p017jf.dexlib2.iface.instruction.WideLiteralInstruction;
import org.p017jf.dexlib2.iface.instruction.formats.ArrayPayload;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction35c;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction3rc;
import org.p017jf.dexlib2.iface.instruction.formats.PackedSwitchPayload;
import org.p017jf.dexlib2.iface.instruction.formats.SparseSwitchPayload;
import org.p017jf.dexlib2.iface.reference.Reference;
import org.p017jf.dexlib2.iface.reference.StringReference;
import org.p017jf.dexlib2.util.AnnotatedBytes;
import org.p017jf.util.ExceptionWithContext;
import org.p017jf.util.NumberUtils;
import org.p017jf.util.StringUtils;

/* loaded from: classes3.dex */
public class CodeItem {
    public static int CDEX_INSTRUCTIONS_SIZE_AND_PREHEADER_FLAGS_OFFSET = 2;
    public static int CDEX_INSTRUCTIONS_SIZE_SHIFT = 5;
    public static int CDEX_INS_COUNT_SHIFT = 8;
    public static int CDEX_OUTS_COUNT_SHIFT = 4;
    public static int CDEX_PREHEADER_FLAGS_MASK = 31;
    public static int CDEX_PREHEADER_FLAG_INSTRUCTIONS_SIZE = 16;
    public static int CDEX_PREHEADER_FLAG_INS_COUNT = 2;
    public static int CDEX_PREHEADER_FLAG_OUTS_COUNT = 4;
    public static int CDEX_PREHEADER_FLAG_REGISTER_COUNT = 1;
    public static int CDEX_PREHEADER_FLAG_TRIES_COUNT = 8;
    public static int CDEX_REGISTER_COUNT_SHIFT = 12;
    public static int CDEX_TRIES_SIZE_SHIFT = 0;
    public static final int DEBUG_INFO_OFFSET = 8;
    public static final int INSTRUCTION_COUNT_OFFSET = 12;
    public static final int INSTRUCTION_START_OFFSET = 16;
    public static final int INS_OFFSET = 2;
    public static final int OUTS_OFFSET = 4;
    public static final int REGISTERS_OFFSET = 0;
    public static final int TRIES_SIZE_OFFSET = 6;

    public static class TryItem {
        public static final int CODE_UNIT_COUNT_OFFSET = 4;
        public static final int HANDLER_OFFSET = 6;
        public static final int ITEM_SIZE = 8;
        public static final int START_ADDRESS_OFFSET = 0;
    }

    public static SectionAnnotator makeAnnotator(DexAnnotator dexAnnotator, MapItem mapItem) {
        if (dexAnnotator.dexFile instanceof CDexBackedDexFile) {
            return makeAnnotatorForCDex(dexAnnotator, mapItem);
        }
        return makeAnnotatorForDex(dexAnnotator, mapItem);
    }

    private static SectionAnnotator makeAnnotatorForDex(DexAnnotator dexAnnotator, MapItem mapItem) {
        return new CodeItemAnnotator(dexAnnotator, mapItem);
    }

    /* renamed from: org.jf.dexlib2.dexbacked.raw.CodeItem$1 */
    class C13801 extends CodeItemAnnotator {
        private List<Integer> sortedItems;

        C13801(DexAnnotator dexAnnotator, MapItem mapItem) {
            super(dexAnnotator, mapItem);
        }

        @Override // org.p017jf.dexlib2.dexbacked.raw.SectionAnnotator
        public void annotateSection(AnnotatedBytes annotatedBytes) {
            ArrayList arrayList = new ArrayList(this.itemIdentities.keySet());
            this.sortedItems = arrayList;
            arrayList.sort(new Comparator() { // from class: org.jf.dexlib2.dexbacked.raw.CodeItem$1$$ExternalSyntheticLambda0
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    int compareTo;
                    compareTo = ((Integer) obj).compareTo((Integer) obj2);
                    return compareTo;
                }
            });
            annotatedBytes.moveTo(this.sectionOffset);
            annotateSectionInner(annotatedBytes, this.itemIdentities.size());
        }

        @Override // org.p017jf.dexlib2.dexbacked.raw.SectionAnnotator
        protected int getItemOffset(int i, int i2) {
            return this.sortedItems.get(i).intValue();
        }

        @Override // org.jf.dexlib2.dexbacked.raw.CodeItem.CodeItemAnnotator
        protected CodeItemAnnotator.PreInstructionInfo annotatePreInstructionFields(AnnotatedBytes annotatedBytes, DexReader dexReader, String str) {
            int readUshort = dexReader.readUshort();
            int i = (readUshort >> CodeItem.CDEX_TRIES_SIZE_SHIFT) & 15;
            int i2 = (readUshort >> CodeItem.CDEX_OUTS_COUNT_SHIFT) & 15;
            int i3 = (readUshort >> CodeItem.CDEX_INS_COUNT_SHIFT) & 15;
            int i4 = (readUshort >> CodeItem.CDEX_REGISTER_COUNT_SHIFT) & 15;
            int cursor = annotatedBytes.getCursor();
            annotatedBytes.annotate(2, "tries_size = %d", Integer.valueOf(i));
            annotatedBytes.annotate(0, "outs_size = %d", Integer.valueOf(i2));
            annotatedBytes.annotate(0, "ins_size = %d", Integer.valueOf(i3));
            annotatedBytes.annotate(0, "registers_size = %d", Integer.valueOf(i4));
            int readUshort2 = dexReader.readUshort();
            int i5 = readUshort2 >> CodeItem.CDEX_INSTRUCTIONS_SIZE_SHIFT;
            annotatedBytes.annotate(2, "insns_size = %d", Integer.valueOf(i5));
            int cursor2 = annotatedBytes.getCursor();
            if ((CodeItem.CDEX_PREHEADER_FLAGS_MASK & readUshort2) != 0) {
                int bitCount = Integer.bitCount(CodeItem.CDEX_PREHEADER_FLAGS_MASK & readUshort2);
                if ((CodeItem.CDEX_PREHEADER_FLAG_INSTRUCTIONS_SIZE & readUshort2) != 0) {
                    bitCount++;
                }
                annotatedBytes.moveTo(cursor - (bitCount << 1));
                annotatedBytes.deindent();
                annotatedBytes.annotate(0, "[preheader for next code_item]", new Object[0]);
                annotatedBytes.indent();
                annotatedBytes.moveTo(cursor2);
            }
            if ((CodeItem.CDEX_PREHEADER_FLAG_INSTRUCTIONS_SIZE & readUshort2) != 0) {
                annotatedBytes.annotate(0, "insns_size_preheader_flag=1", new Object[0]);
                dexReader.setOffset(cursor - 2);
                int readUshort3 = dexReader.readUshort();
                cursor -= 4;
                dexReader.setOffset(cursor);
                int readUshort4 = readUshort3 + dexReader.readUshort();
                annotatedBytes.moveTo(cursor);
                int i6 = i5 + readUshort4;
                annotatedBytes.annotate(2, "insns_size = %d + %d = %d", Integer.valueOf(i5), Integer.valueOf(readUshort4), Integer.valueOf(i6));
                annotatedBytes.moveTo(cursor2);
                i5 = i6;
            }
            if ((CodeItem.CDEX_PREHEADER_FLAG_REGISTER_COUNT & readUshort2) != 0) {
                annotatedBytes.annotate(0, "registers_size_preheader_flag=1", new Object[0]);
                cursor -= 2;
                annotatedBytes.moveTo(cursor);
                dexReader.setOffset(cursor);
                int readUshort5 = dexReader.readUshort();
                annotatedBytes.annotate(2, "registers_size = %d + %d = %d", Integer.valueOf(i4), Integer.valueOf(readUshort5), Integer.valueOf(i4 + readUshort5));
                annotatedBytes.moveTo(cursor2);
            }
            if ((CodeItem.CDEX_PREHEADER_FLAG_INS_COUNT & readUshort2) != 0) {
                annotatedBytes.annotate(0, "ins_size_preheader_flag=1", new Object[0]);
                cursor -= 2;
                annotatedBytes.moveTo(cursor);
                dexReader.setOffset(cursor);
                int readUshort6 = dexReader.readUshort();
                annotatedBytes.annotate(2, "ins_size = %d + %d = %d", Integer.valueOf(i3), Integer.valueOf(readUshort6), Integer.valueOf(i3 + readUshort6));
                annotatedBytes.moveTo(cursor2);
            }
            if ((CodeItem.CDEX_PREHEADER_FLAG_OUTS_COUNT & readUshort2) != 0) {
                annotatedBytes.annotate(0, "outs_size_preheader_flag=1", new Object[0]);
                cursor -= 2;
                annotatedBytes.moveTo(cursor);
                dexReader.setOffset(cursor);
                int readUshort7 = dexReader.readUshort();
                annotatedBytes.annotate(2, "outs_size = %d + %d = %d", Integer.valueOf(i2), Integer.valueOf(readUshort7), Integer.valueOf(i2 + readUshort7));
                annotatedBytes.moveTo(cursor2);
            }
            if ((readUshort2 & CodeItem.CDEX_PREHEADER_FLAG_TRIES_COUNT) != 0) {
                annotatedBytes.annotate(0, "tries_size_preheader_flag=1", new Object[0]);
                int i7 = cursor - 2;
                annotatedBytes.moveTo(i7);
                dexReader.setOffset(i7);
                int readUshort8 = dexReader.readUshort();
                int i8 = i + readUshort8;
                annotatedBytes.annotate(2, "tries_size = %d + %d = %d", Integer.valueOf(i), Integer.valueOf(readUshort8), Integer.valueOf(i8));
                annotatedBytes.moveTo(cursor2);
                i = i8;
            }
            dexReader.setOffset(cursor2);
            return new CodeItemAnnotator.PreInstructionInfo(i, i5);
        }
    }

    private static SectionAnnotator makeAnnotatorForCDex(DexAnnotator dexAnnotator, MapItem mapItem) {
        return new C13801(dexAnnotator, mapItem);
    }

    private static class CodeItemAnnotator extends SectionAnnotator {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        private SectionAnnotator debugInfoAnnotator;

        @Override // org.p017jf.dexlib2.dexbacked.raw.SectionAnnotator
        public int getItemAlignment() {
            return 4;
        }

        public CodeItemAnnotator(DexAnnotator dexAnnotator, MapItem mapItem) {
            super(dexAnnotator, mapItem);
        }

        @Override // org.p017jf.dexlib2.dexbacked.raw.SectionAnnotator
        public String getItemName() {
            return "code_item";
        }

        protected class PreInstructionInfo {
            public int instructionSize;
            public int triesCount;

            public PreInstructionInfo(int i, int i2) {
                this.triesCount = i;
                this.instructionSize = i2;
            }
        }

        protected PreInstructionInfo annotatePreInstructionFields(AnnotatedBytes annotatedBytes, DexReader dexReader, String str) {
            annotatedBytes.annotate(2, "registers_size = %d", Integer.valueOf(dexReader.readUshort()));
            annotatedBytes.annotate(2, "ins_size = %d", Integer.valueOf(dexReader.readUshort()));
            annotatedBytes.annotate(2, "outs_size = %d", Integer.valueOf(dexReader.readUshort()));
            int readUshort = dexReader.readUshort();
            annotatedBytes.annotate(2, "tries_size = %d", Integer.valueOf(readUshort));
            int readInt = dexReader.readInt();
            annotatedBytes.annotate(4, "debug_info_off = 0x%x", Integer.valueOf(readInt));
            if (readInt > 0) {
                addDebugInfoIdentity(readInt, str);
            }
            int readSmallUint = dexReader.readSmallUint();
            annotatedBytes.annotate(4, "insns_size = 0x%x", Integer.valueOf(readSmallUint));
            return new PreInstructionInfo(readUshort, readSmallUint);
        }

        protected void annotateInstructions(AnnotatedBytes annotatedBytes, DexReader dexReader, int i) {
            annotatedBytes.annotate(0, "instructions:", new Object[0]);
            annotatedBytes.indent();
            int i2 = i << 1;
            annotatedBytes.setLimit(annotatedBytes.getCursor(), annotatedBytes.getCursor() + i2);
            int offset = dexReader.getOffset() + i2;
            while (dexReader.getOffset() < offset) {
                try {
                    try {
                        Instruction readFrom = DexBackedInstruction.readFrom(this.dexFile, dexReader);
                        if (dexReader.getOffset() > offset) {
                            annotatedBytes.annotateTo(offset, "truncated instruction", new Object[0]);
                            dexReader.setOffset(offset);
                        } else {
                            switch (C13812.$SwitchMap$org$jf$dexlib2$Format[readFrom.getOpcode().format.ordinal()]) {
                                case 1:
                                    annotateInstruction10x(annotatedBytes, readFrom);
                                    break;
                                case 2:
                                    annotateInstruction35c(annotatedBytes, (Instruction35c) readFrom);
                                    break;
                                case 3:
                                    annotateInstruction3rc(annotatedBytes, (Instruction3rc) readFrom);
                                    break;
                                case 4:
                                    annotateArrayPayload(annotatedBytes, (ArrayPayload) readFrom);
                                    break;
                                case 5:
                                    annotatePackedSwitchPayload(annotatedBytes, (PackedSwitchPayload) readFrom);
                                    break;
                                case 6:
                                    annotateSparseSwitchPayload(annotatedBytes, (SparseSwitchPayload) readFrom);
                                    break;
                                default:
                                    annotateDefaultInstruction(annotatedBytes, readFrom);
                                    break;
                            }
                        }
                    } catch (ExceptionWithContext e) {
                        e.printStackTrace(System.err);
                        annotatedBytes.annotate(0, "annotation error: %s", e.getMessage());
                        annotatedBytes.moveTo(offset);
                        dexReader.setOffset(offset);
                    }
                } finally {
                    annotatedBytes.clearLimit();
                    annotatedBytes.deindent();
                }
            }
        }

        protected void annotatePostInstructionFields(AnnotatedBytes annotatedBytes, DexReader dexReader, int i) {
            if (i > 0) {
                if (dexReader.getOffset() % 4 != 0) {
                    dexReader.readUshort();
                    annotatedBytes.annotate(2, "padding", new Object[0]);
                }
                annotatedBytes.annotate(0, "try_items:", new Object[0]);
                annotatedBytes.indent();
                for (int i2 = 0; i2 < i; i2++) {
                    try {
                        annotatedBytes.annotate(0, "try_item[%d]:", Integer.valueOf(i2));
                        annotatedBytes.indent();
                        annotatedBytes.annotate(4, "start_addr = 0x%x", Integer.valueOf(dexReader.readSmallUint()));
                        annotatedBytes.annotate(2, "insn_count = 0x%x", Integer.valueOf(dexReader.readUshort()));
                        annotatedBytes.annotate(2, "handler_off = 0x%x", Integer.valueOf(dexReader.readUshort()));
                        annotatedBytes.deindent();
                    } catch (Throwable th) {
                        throw th;
                    } finally {
                    }
                }
                annotatedBytes.deindent();
                int readSmallUleb128 = dexReader.readSmallUleb128();
                annotatedBytes.annotate(0, "encoded_catch_handler_list:", new Object[0]);
                annotatedBytes.annotateTo(dexReader.getOffset(), "size = %d", Integer.valueOf(readSmallUleb128));
                annotatedBytes.indent();
                for (int i3 = 0; i3 < readSmallUleb128; i3++) {
                    try {
                        annotatedBytes.annotate(0, "encoded_catch_handler[%d]", Integer.valueOf(i3));
                        annotatedBytes.indent();
                        int readSleb128 = dexReader.readSleb128();
                        annotatedBytes.annotateTo(dexReader.getOffset(), "size = %d", Integer.valueOf(readSleb128));
                        boolean z = readSleb128 <= 0;
                        int abs = Math.abs(readSleb128);
                        if (abs != 0) {
                            annotatedBytes.annotate(0, "handlers:", new Object[0]);
                            annotatedBytes.indent();
                            for (int i4 = 0; i4 < abs; i4++) {
                                try {
                                    annotatedBytes.annotate(0, "encoded_type_addr_pair[%d]", Integer.valueOf(i3));
                                    annotatedBytes.indent();
                                    try {
                                        annotatedBytes.annotateTo(dexReader.getOffset(), TypeIdItem.getReferenceAnnotation(this.dexFile, dexReader.readSmallUleb128()), new Object[0]);
                                        annotatedBytes.annotateTo(dexReader.getOffset(), "addr = 0x%x", Integer.valueOf(dexReader.readSmallUleb128()));
                                        annotatedBytes.deindent();
                                    } catch (Throwable th2) {
                                        throw th2;
                                    }
                                } catch (Throwable th3) {
                                    annotatedBytes.deindent();
                                    throw th3;
                                }
                            }
                            annotatedBytes.deindent();
                        }
                        if (z) {
                            annotatedBytes.annotateTo(dexReader.getOffset(), "catch_all_addr = 0x%x", Integer.valueOf(dexReader.readSmallUleb128()));
                        }
                        annotatedBytes.deindent();
                    } catch (Throwable th4) {
                        throw th4;
                    } finally {
                    }
                }
            }
        }

        @Override // org.p017jf.dexlib2.dexbacked.raw.SectionAnnotator
        public void annotateItem(AnnotatedBytes annotatedBytes, int i, String str) {
            try {
                DexReader<? extends DexBuffer> readerAt = this.dexFile.getBuffer().readerAt(annotatedBytes.getCursor());
                PreInstructionInfo annotatePreInstructionFields = annotatePreInstructionFields(annotatedBytes, readerAt, str);
                annotateInstructions(annotatedBytes, readerAt, annotatePreInstructionFields.instructionSize);
                annotatePostInstructionFields(annotatedBytes, readerAt, annotatePreInstructionFields.triesCount);
            } catch (ExceptionWithContext e) {
                annotatedBytes.annotate(0, "annotation error: %s", e.getMessage());
            }
        }

        private String formatRegister(int i) {
            return String.format("v%d", Integer.valueOf(i));
        }

        private void annotateInstruction10x(AnnotatedBytes annotatedBytes, Instruction instruction) {
            annotatedBytes.annotate(2, instruction.getOpcode().name, new Object[0]);
        }

        private void annotateInstruction35c(AnnotatedBytes annotatedBytes, Instruction35c instruction35c) {
            ArrayList arrayList = new ArrayList();
            int registerCount = instruction35c.getRegisterCount();
            if (registerCount == 1) {
                arrayList.add(formatRegister(instruction35c.getRegisterC()));
            } else if (registerCount == 2) {
                arrayList.add(formatRegister(instruction35c.getRegisterC()));
                arrayList.add(formatRegister(instruction35c.getRegisterD()));
            } else if (registerCount == 3) {
                arrayList.add(formatRegister(instruction35c.getRegisterC()));
                arrayList.add(formatRegister(instruction35c.getRegisterD()));
                arrayList.add(formatRegister(instruction35c.getRegisterE()));
            } else if (registerCount == 4) {
                arrayList.add(formatRegister(instruction35c.getRegisterC()));
                arrayList.add(formatRegister(instruction35c.getRegisterD()));
                arrayList.add(formatRegister(instruction35c.getRegisterE()));
                arrayList.add(formatRegister(instruction35c.getRegisterF()));
            } else if (registerCount == 5) {
                arrayList.add(formatRegister(instruction35c.getRegisterC()));
                arrayList.add(formatRegister(instruction35c.getRegisterD()));
                arrayList.add(formatRegister(instruction35c.getRegisterE()));
                arrayList.add(formatRegister(instruction35c.getRegisterF()));
                arrayList.add(formatRegister(instruction35c.getRegisterG()));
            }
            annotatedBytes.annotate(6, String.format("%s {%s}, %s", instruction35c.getOpcode().name, StringUtils.join(", ", arrayList), instruction35c.getReference()), new Object[0]);
        }

        private void annotateInstruction3rc(AnnotatedBytes annotatedBytes, Instruction3rc instruction3rc) {
            annotatedBytes.annotate(6, String.format("%s {%s .. %s}, %s", instruction3rc.getOpcode().name, formatRegister(instruction3rc.getStartRegister()), formatRegister((instruction3rc.getRegisterCount() + r0) - 1), instruction3rc.getReference()), new Object[0]);
        }

        private void annotateDefaultInstruction(AnnotatedBytes annotatedBytes, Instruction instruction) {
            String obj;
            ArrayList arrayList = new ArrayList();
            if (instruction instanceof OneRegisterInstruction) {
                arrayList.add(formatRegister(((OneRegisterInstruction) instruction).getRegisterA()));
                if (instruction instanceof TwoRegisterInstruction) {
                    arrayList.add(formatRegister(((TwoRegisterInstruction) instruction).getRegisterB()));
                    if (instruction instanceof ThreeRegisterInstruction) {
                        arrayList.add(formatRegister(((ThreeRegisterInstruction) instruction).getRegisterC()));
                    }
                }
            } else if (instruction instanceof VerificationErrorInstruction) {
                String verificationErrorName = VerificationError.getVerificationErrorName(((VerificationErrorInstruction) instruction).getVerificationError());
                if (verificationErrorName != null) {
                    arrayList.add(verificationErrorName);
                } else {
                    arrayList.add("invalid verification error type");
                }
            }
            if (instruction instanceof ReferenceInstruction) {
                ReferenceInstruction referenceInstruction = (ReferenceInstruction) instruction;
                Reference reference = referenceInstruction.getReference();
                if (referenceInstruction.getReferenceType() == 0) {
                    obj = DexFormatter.INSTANCE.getQuotedString((StringReference) reference);
                } else {
                    obj = referenceInstruction.getReference().toString();
                }
                arrayList.add(obj);
            } else if (instruction instanceof OffsetInstruction) {
                int codeOffset = ((OffsetInstruction) instruction).getCodeOffset();
                arrayList.add(String.format("%s0x%x", codeOffset >= 0 ? "+" : Parameters.DEFAULT_OPTION_PREFIXES, Integer.valueOf(Math.abs(codeOffset))));
            } else if (instruction instanceof NarrowLiteralInstruction) {
                int narrowLiteral = ((NarrowLiteralInstruction) instruction).getNarrowLiteral();
                if (NumberUtils.isLikelyFloat(narrowLiteral)) {
                    arrayList.add(String.format("%d # %f", Integer.valueOf(narrowLiteral), Float.valueOf(Float.intBitsToFloat(narrowLiteral))));
                } else {
                    arrayList.add(String.format("%d", Integer.valueOf(narrowLiteral)));
                }
            } else if (instruction instanceof WideLiteralInstruction) {
                long wideLiteral = ((WideLiteralInstruction) instruction).getWideLiteral();
                if (NumberUtils.isLikelyDouble(wideLiteral)) {
                    arrayList.add(String.format("%d # %f", Long.valueOf(wideLiteral), Double.valueOf(Double.longBitsToDouble(wideLiteral))));
                } else {
                    arrayList.add(String.format("%d", Long.valueOf(wideLiteral)));
                }
            } else if (instruction instanceof FieldOffsetInstruction) {
                arrayList.add(String.format("field@0x%x", Integer.valueOf(((FieldOffsetInstruction) instruction).getFieldOffset())));
            } else if (instruction instanceof VtableIndexInstruction) {
                arrayList.add(String.format("vtable@%d", Integer.valueOf(((VtableIndexInstruction) instruction).getVtableIndex())));
            } else if (instruction instanceof InlineIndexInstruction) {
                arrayList.add(String.format("inline@%d", Integer.valueOf(((InlineIndexInstruction) instruction).getInlineIndex())));
            }
            annotatedBytes.annotate(instruction.getCodeUnits() << 1, "%s %s", instruction.getOpcode().name, StringUtils.join(", ", arrayList));
        }

        private void annotateArrayPayload(AnnotatedBytes annotatedBytes, ArrayPayload arrayPayload) {
            List<Number> arrayElements = arrayPayload.getArrayElements();
            int elementWidth = arrayPayload.getElementWidth();
            annotatedBytes.annotate(2, arrayPayload.getOpcode().name, new Object[0]);
            annotatedBytes.indent();
            annotatedBytes.annotate(2, "element_width = %d", Integer.valueOf(elementWidth));
            annotatedBytes.annotate(4, "size = %d", Integer.valueOf(arrayElements.size()));
            if (arrayElements.size() > 0) {
                annotatedBytes.annotate(0, "elements:", new Object[0]);
            }
            annotatedBytes.indent();
            if (arrayElements.size() > 0) {
                for (int i = 0; i < arrayElements.size(); i++) {
                    if (elementWidth == 8) {
                        long longValue = arrayElements.get(i).longValue();
                        if (NumberUtils.isLikelyDouble(longValue)) {
                            annotatedBytes.annotate(elementWidth, "element[%d] = %d # %f", Integer.valueOf(i), Long.valueOf(longValue), Double.valueOf(Double.longBitsToDouble(longValue)));
                        } else {
                            annotatedBytes.annotate(elementWidth, "element[%d] = %d", Integer.valueOf(i), Long.valueOf(longValue));
                        }
                    } else {
                        int intValue = arrayElements.get(i).intValue();
                        if (NumberUtils.isLikelyFloat(intValue)) {
                            annotatedBytes.annotate(elementWidth, "element[%d] = %d # %f", Integer.valueOf(i), Integer.valueOf(intValue), Float.valueOf(Float.intBitsToFloat(intValue)));
                        } else {
                            annotatedBytes.annotate(elementWidth, "element[%d] = %d", Integer.valueOf(i), Integer.valueOf(intValue));
                        }
                    }
                }
            }
            if (annotatedBytes.getCursor() % 2 != 0) {
                annotatedBytes.annotate(1, "padding", new Object[0]);
            }
            annotatedBytes.deindent();
            annotatedBytes.deindent();
        }

        private void annotatePackedSwitchPayload(AnnotatedBytes annotatedBytes, PackedSwitchPayload packedSwitchPayload) {
            List<? extends SwitchElement> switchElements = packedSwitchPayload.getSwitchElements();
            annotatedBytes.annotate(2, packedSwitchPayload.getOpcode().name, new Object[0]);
            annotatedBytes.indent();
            annotatedBytes.annotate(2, "size = %d", Integer.valueOf(switchElements.size()));
            if (switchElements.size() == 0) {
                annotatedBytes.annotate(4, "first_key", new Object[0]);
            } else {
                annotatedBytes.annotate(4, "first_key = %d", Integer.valueOf(switchElements.get(0).getKey()));
                annotatedBytes.annotate(0, "targets:", new Object[0]);
                annotatedBytes.indent();
                for (int i = 0; i < switchElements.size(); i++) {
                    annotatedBytes.annotate(4, "target[%d] = %d", Integer.valueOf(i), Integer.valueOf(switchElements.get(i).getOffset()));
                }
                annotatedBytes.deindent();
            }
            annotatedBytes.deindent();
        }

        private void annotateSparseSwitchPayload(AnnotatedBytes annotatedBytes, SparseSwitchPayload sparseSwitchPayload) {
            List<? extends SwitchElement> switchElements = sparseSwitchPayload.getSwitchElements();
            annotatedBytes.annotate(2, sparseSwitchPayload.getOpcode().name, new Object[0]);
            annotatedBytes.indent();
            annotatedBytes.annotate(2, "size = %d", Integer.valueOf(switchElements.size()));
            if (switchElements.size() > 0) {
                annotatedBytes.annotate(0, "keys:", new Object[0]);
                annotatedBytes.indent();
                for (int i = 0; i < switchElements.size(); i++) {
                    annotatedBytes.annotate(4, "key[%d] = %d", Integer.valueOf(i), Integer.valueOf(switchElements.get(i).getKey()));
                }
                annotatedBytes.deindent();
                annotatedBytes.annotate(0, "targets:", new Object[0]);
                annotatedBytes.indent();
                for (int i2 = 0; i2 < switchElements.size(); i2++) {
                    annotatedBytes.annotate(4, "target[%d] = %d", Integer.valueOf(i2), Integer.valueOf(switchElements.get(i2).getOffset()));
                }
                annotatedBytes.deindent();
            }
            annotatedBytes.deindent();
        }

        private void addDebugInfoIdentity(int i, String str) {
            SectionAnnotator sectionAnnotator = this.debugInfoAnnotator;
            if (sectionAnnotator != null) {
                sectionAnnotator.setItemIdentity(i, str);
            }
        }
    }

    /* renamed from: org.jf.dexlib2.dexbacked.raw.CodeItem$2 */
    static /* synthetic */ class C13812 {
        static final /* synthetic */ int[] $SwitchMap$org$jf$dexlib2$Format;

        static {
            int[] iArr = new int[Format.values().length];
            $SwitchMap$org$jf$dexlib2$Format = iArr;
            try {
                iArr[Format.Format10x.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Format[Format.Format35c.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Format[Format.Format3rc.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Format[Format.ArrayPayload.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Format[Format.PackedSwitchPayload.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Format[Format.SparseSwitchPayload.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
        }
    }
}
