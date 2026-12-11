import hype.*;
import hype.extended.behavior.HRotate;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect   d1;       // the small rect every child is a copy of
HRect   d2, d3;
HGroup  grp1, grp2;
HRotate r1 = new HRotate().speedZ(1.0);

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

	d1 = new HRect(28);
	d1.rounding(3).noStroke().anchorAt(H.CENTER);

	// four parents in a row, each with a child on its top left and its bottom right corner

	d2 = new HRect(70);
	d2.rounding(6).noStroke().fill(#00616F).anchorAt(H.CENTER).loc(stageW/5, h);
	d2.add( d1.createCopy() ).fill(#FF3300).locAt(H.TOP_LEFT);
	d2.add( d1.createCopy() ).fill(#FF3300).locAt(H.BOTTOM_RIGHT);

	d3 = new HRect(70);
	d3.rounding(6).noStroke().fill(#0095A8).anchorAt(H.CENTER).loc(stageW*2/5, h);
	d3.add( d1.createCopy() ).fill(#FF6600).locAt(H.TOP_LEFT);
	d3.add( d1.createCopy() ).fill(#FF6600).locAt(H.BOTTOM_RIGHT);

	grp1 = new HGroup();
	grp1.size(70).anchorAt(H.CENTER).loc(stageW*3/5, h);
	grp1.add( d1.createCopy() ).fill(#FF9900).locAt(H.TOP_LEFT);
	grp1.add( d1.createCopy() ).fill(#FF9900).locAt(H.BOTTOM_RIGHT);

	grp2 = new HGroup();
	grp2.size(70).anchorAt(H.CENTER).loc(stageW*4/5, h);
	grp2.add( d1.createCopy() ).fill(#FFCC00).locAt(H.TOP_LEFT);
	grp2.add( d1.createCopy() ).fill(#FFCC00).locAt(H.BOTTOM_RIGHT);

	// rotatesChildren(true) = a rotation given to the parent turns each child on its own spot / the parent itself stays still
	// unlike stylesChildren() and transformsChildren(), an HGroup does not have this on by default

	d3.rotatesChildren(true);
	grp2.rotatesChildren(true);
}

void draw() {
	background(clrBg);

	// one rotation, handed to all four parents / the second and the fourth pass it on to their children

	r1.run();

	d2.rotation( r1.cur() ).draw(this.g);
	d3.rotation( r1.cur() ).draw(this.g);
	grp1.rotation( r1.cur() ).draw(this.g);
	grp2.rotation( r1.cur() ).draw(this.g);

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
