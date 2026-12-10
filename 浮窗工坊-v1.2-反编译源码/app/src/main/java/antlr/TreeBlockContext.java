package antlr;

/* loaded from: classes2.dex */
class TreeBlockContext extends BlockContext {
    protected boolean nextElementIsRoot = true;

    TreeBlockContext() {
    }

    @Override // antlr.BlockContext
    public void addAlternativeElement(AlternativeElement alternativeElement) {
        TreeElement treeElement = (TreeElement) this.block;
        if (this.nextElementIsRoot) {
            treeElement.root = (GrammarAtom) alternativeElement;
            this.nextElementIsRoot = false;
        } else {
            super.addAlternativeElement(alternativeElement);
        }
    }
}
