package com.reandroid.dex.program;

import java.util.Comparator;
import java.util.Iterator;

/* loaded from: classes2.dex */
public interface ReferenceLabelSet {
    void addReferenceLabel(InstructionLabel instructionLabel);

    void clearReferenceLabels();

    Iterator<? extends InstructionLabel> getReferenceLabels();

    boolean hasReferenceLabels();

    void removeReferenceLabel(InstructionLabel instructionLabel);

    static String toStringLabels(ReferenceLabelSet referenceLabelSet) {
        return toStringLabels(referenceLabelSet, "    ");
    }

    static String toStringLabels(ReferenceLabelSet referenceLabelSet, String str) {
        if (referenceLabelSet.hasReferenceLabels()) {
            StringBuilder sb = new StringBuilder();
            append(referenceLabelSet, str, sb);
            return sb.toString();
        }
        return "";
    }

    static void append(ReferenceLabelSet referenceLabelSet, StringBuilder sb) {
        append(referenceLabelSet, "    ", sb);
    }

    static void append(ReferenceLabelSet referenceLabelSet, String str, StringBuilder sb) {
        if (referenceLabelSet.hasReferenceLabels()) {
            Iterator<? extends InstructionLabel> referenceLabels = referenceLabelSet.getReferenceLabels();
            Comparator<InstructionLabel> comparator = InstructionLabel.LABEL_COMPARATOR;
            InstructionLabel instructionLabel = null;
            while (referenceLabels.hasNext()) {
                InstructionLabel next = referenceLabels.next();
                if (instructionLabel == null || comparator.compare(instructionLabel, next) != 0) {
                    sb.append(str);
                    sb.append(next.getLabelName());
                    sb.append('\n');
                    instructionLabel = next;
                }
            }
            if (instructionLabel == null || !instructionLabel.getLabelType().isHandler()) {
                return;
            }
            sb.append('\n');
        }
    }
}
