import hype.*;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HPath    d1;         // the shape every child is a copy of
HEllipse d2, d3;
HGroup   grp;
HText    d4, d5, d6; // the labels

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);
	background(clrBg);

	w = stageW/2;
	h = stageH/2;

	// a bow tie / four corners given as a share of the size (0 to 1)

	d1 = new HPath();
	d1.vertexUV(0, 0).vertexUV(0, 1).vertexUV(1, 0).vertexUV(1, 1).size(70);

	// three parents, each with four copies of the bow tie on its corners

	d2 = new HEllipse(35);
	d2.anchorAt(H.CENTER).loc(w-270, h);
	d2.add( d1.createCopy() ).anchorAt(H.BOTTOM_RIGHT).locAt(H.TOP_LEFT);
	d2.add( d1.createCopy() ).anchorAt(H.BOTTOM_LEFT).locAt(H.TOP_RIGHT);
	d2.add( d1.createCopy() ).anchorAt(H.TOP_LEFT).locAt(H.BOTTOM_RIGHT);
	d2.add( d1.createCopy() ).anchorAt(H.TOP_RIGHT).locAt(H.BOTTOM_LEFT);

	d3 = new HEllipse(35);
	d3.anchorAt(H.CENTER).loc(w, h);
	d3.add( d1.createCopy() ).anchorAt(H.BOTTOM_RIGHT).locAt(H.TOP_LEFT);
	d3.add( d1.createCopy() ).anchorAt(H.BOTTOM_LEFT).locAt(H.TOP_RIGHT);
	d3.add( d1.createCopy() ).anchorAt(H.TOP_LEFT).locAt(H.BOTTOM_RIGHT);
	d3.add( d1.createCopy() ).anchorAt(H.TOP_RIGHT).locAt(H.BOTTOM_LEFT);

	grp = new HGroup();
	grp.size(70).anchorAt(H.CENTER).loc(w+270, h);
	grp.add( d1.createCopy() ).anchorAt(H.BOTTOM_RIGHT).locAt(H.TOP_LEFT);
	grp.add( d1.createCopy() ).anchorAt(H.BOTTOM_LEFT).locAt(H.TOP_RIGHT);
	grp.add( d1.createCopy() ).anchorAt(H.TOP_LEFT).locAt(H.BOTTOM_RIGHT);
	grp.add( d1.createCopy() ).anchorAt(H.TOP_RIGHT).locAt(H.BOTTOM_LEFT);

	// stylesChildren(true) passes a parent's style on to its children
	// it covers: fill color / stroke color / stroke weight / stroke join / stroke cap
	// set it before the style calls / only the calls that come after it reach the children

	d2.stylesChildren(true);

	// d2 passes its styling on to its children

	d2.strokeWeight(4).strokeJoin(BEVEL).strokeCap(ROUND).stroke(#FF3300).fill(#333333);

	// d3 was left alone, so it only styles itself

	d3.strokeWeight(4).strokeJoin(BEVEL).strokeCap(ROUND).stroke(#FF3300).fill(#333333);

	// an HGroup styles its children by default / turn that off with stylesChildren(false)

	grp.strokeWeight(4).strokeJoin(BEVEL).strokeCap(ROUND).stroke(#FF3300).fill(#333333);

	d4 = new HText("stylesChildren(true)", 18);
	d4.fill(#999999).anchorAt(H.CENTER_TOP).loc(w-270, stageH*3/4);

	d5 = new HText("stylesChildren(false)", 18);
	d5.fill(#999999).anchorAt(H.CENTER_TOP).loc(w, stageH*3/4);

	d6 = new HText("HGroup default", 18);
	d6.fill(#999999).anchorAt(H.CENTER_TOP).loc(w+270, stageH*3/4);

	// nothing moves, so draw() only has to run once
	noLoop();
}

void draw() {
	background(clrBg);

	// drawing a parent also draws its children

	d2.draw(this.g);
	d3.draw(this.g);
	grp.draw(this.g);

	d4.draw(this.g);
	d5.draw(this.g);
	d6.draw(this.g);

	visualizeHelper();
}

// **************************************************

void visualizeHelper() {

	// visualize the center of the stage

	strokeWeight(1);
	stroke(#666666);
	noFill();
	line(0, h, stageW, h);
	line(w, 0, w, stageH);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
