package com.reandroid.jcommand.utils;

import com.reandroid.jcommand.utils.SpreadSheet;

/* loaded from: classes2.dex */
public class TwoColumnTable {
    private boolean drawBorder;
    private final SpreadSheet mSpreadSheet = new SpreadSheet();
    private String tab2 = "  ";
    private String mColumnSeparator = "   ";
    private int maxWidth = 80;

    public void setMaxWidth(int i) {
        this.maxWidth = i;
    }

    public void setTab2(String str) {
        this.tab2 = str;
    }

    public void setColumnSeparator(String str) {
        this.mColumnSeparator = str;
    }

    public void setDrawBorder(boolean z) {
        this.drawBorder = z;
    }

    public SpreadSheet getSpreadSheet() {
        return this.mSpreadSheet;
    }

    public void clear() {
        getSpreadSheet().clear();
    }

    public String build() {
        return buildTable().toString();
    }

    public SpreadSheet buildTable() {
        SpreadSheet spreadSheet = getSpreadSheet();
        spreadSheet.fixColumnCount();
        spreadSheet.fitColumnWidth(0);
        int columnPrintWidth = spreadSheet.getColumnPrintWidth(0);
        int i = this.maxWidth - columnPrintWidth;
        if (i <= 0) {
            i = 1;
        }
        int mergedCellsWidth = spreadSheet.getMergedCellsWidth() - columnPrintWidth;
        int fitColumnWidth = spreadSheet.fitColumnWidth(1);
        int columnPrintWidth2 = i - (spreadSheet.getColumnPrintWidth(1) - fitColumnWidth);
        if (mergedCellsWidth <= fitColumnWidth) {
            mergedCellsWidth = fitColumnWidth;
        }
        if (mergedCellsWidth <= columnPrintWidth2) {
            columnPrintWidth2 = mergedCellsWidth;
        }
        spreadSheet.setColumnWidth(1, columnPrintWidth2);
        return spreadSheet.format();
    }

    public SpreadSheet.Row addRow(Object obj, Object obj2) {
        SpreadSheet.Row row = new SpreadSheet.Row();
        SpreadSheet.Cell cell = new SpreadSheet.Cell(obj);
        SpreadSheet.Cell cell2 = new SpreadSheet.Cell(obj2);
        row.add(cell);
        row.add(cell2);
        String str = this.tab2;
        if (this.drawBorder) {
            str = "|" + str;
        }
        cell.setBorderLeft(str);
        cell.setBorderRight("");
        cell2.setBorderLeft(this.mColumnSeparator);
        if (this.drawBorder) {
            cell2.setBorderRight(" |");
        } else {
            cell2.setBorderRight("");
        }
        this.mSpreadSheet.add(row);
        return row;
    }

    public boolean hasSeparatorRow() {
        SpreadSheet.Row row = this.mSpreadSheet.get(r1.size() - 1);
        if (row != null) {
            return row.get(0) instanceof SpreadSheet.SeparatorCells;
        }
        return false;
    }

    public SpreadSheet.MergedCells addMergedRow(Object obj) {
        SpreadSheet.MergedCells merge = addRow(obj, "").merge(0, 2);
        merge.setHorizontalIndent(0);
        merge.setVerticalIndent(0);
        if (this.drawBorder) {
            merge.setBorderLeft("|");
            merge.setBorderRight(" |");
            merge.setHorizontalIndent(1);
        }
        return merge;
    }

    public SpreadSheet.MergedCells addMergedRowTabbed(Object obj) {
        SpreadSheet.MergedCells addMergedRow = addMergedRow(obj);
        String str = this.tab2;
        if (this.drawBorder) {
            str = "|" + str;
        }
        addMergedRow.setHorizontalIndent(0);
        addMergedRow.setBorderLeft(str);
        return addMergedRow;
    }

    public void addSeparator() {
        if (!this.drawBorder || hasSeparatorRow()) {
            return;
        }
        boolean z = this.mSpreadSheet.size() == 0;
        SpreadSheet.SeparatorCells asSeparator = addRow("", "").asSeparator();
        String str = " ";
        asSeparator.setBorderLeft(z ? " " : "|");
        if (!z) {
            str = "_|";
        }
        asSeparator.setBorderRight(str);
        asSeparator.setHorizontalIndent(0);
        asSeparator.setVerticalIndent(0);
    }

    public void addLine() {
        if (hasSeparatorRow()) {
            return;
        }
        boolean z = this.drawBorder && this.mSpreadSheet.size() != 0;
        SpreadSheet.SeparatorCells asSeparator = addRow("", "").asSeparator();
        String str = " ";
        asSeparator.setBorderLeft(z ? "|" : " ");
        if (z) {
            str = "_|";
        }
        asSeparator.setBorderRight(str);
        asSeparator.setHorizontalIndent(0);
        asSeparator.setVerticalIndent(0);
    }
}
