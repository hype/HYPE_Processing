import hype.*;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

// this sketch shows what happens to the children of an object when the object is resized

HRect  d1, d2;
HGroup grp;
HText  d3, d4, d5; // the labels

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

	// by default, most drawables do not transform their children

	d1 = new HRect();
	d1.rounding(5).noStroke().fill(#FF3300);

	// turn it on with transformsChildren(true) / off with transformsChildren(false)

	d2 = new HRect();
	d2.rounding(5).noStroke().fill(#FF6600).x(stageW/3);
	d2.transformsChildren(true);

	// the exception is HGroup, which transforms its children by default

	grp = new HGroup();
	grp.x(stageW*2/3);
	// grp.transformsChildren(false);

	// five children each / add(child) hands back the child, so the chain styles and places the child
	// locAt() places a child on a corner or the center of its parent

	d1.add( new HEllipse(5) ).noStroke().fill(#0095A8);
	d1.add( new HEllipse(5) ).noStroke().fill(#0095A8).anchorAt(H.TOP_RIGHT).locAt(H.TOP_RIGHT);
	d1.add( new HEllipse(5) ).noStroke().fill(#0095A8).anchorAt(H.CENTER).locAt(H.CENTER);
	d1.add( new HEllipse(5) ).noStroke().fill(#0095A8).anchorAt(H.BOTTOM_RIGHT).locAt(H.BOTTOM_RIGHT);
	d1.add( new HEllipse(5) ).noStroke().fill(#0095A8).anchorAt(H.BOTTOM_LEFT).locAt(H.BOTTOM_LEFT);

	d2.add( new HEllipse(5) ).noStroke().fill(#0095A8);
	d2.add( new HEllipse(5) ).noStroke().fill(#0095A8).anchorAt(H.TOP_RIGHT).locAt(H.TOP_RIGHT);
	d2.add( new HEllipse(5) ).noStroke().fill(#0095A8).anchorAt(H.CENTER).locAt(H.CENTER);
	d2.add( new HEllipse(5) ).noStroke().fill(#0095A8).anchorAt(H.BOTTOM_RIGHT).locAt(H.BOTTOM_RIGHT);
	d2.add( new HEllipse(5) ).noStroke().fill(#0095A8).anchorAt(H.BOTTOM_LEFT).locAt(H.BOTTOM_LEFT);

	grp.add( new HEllipse(5) ).noStroke().fill(#0095A8);
	grp.add( new HEllipse(5) ).noStroke().fill(#0095A8).anchorAt(H.TOP_RIGHT).locAt(H.TOP_RIGHT);
	grp.add( new HEllipse(5) ).noStroke().fill(#0095A8).anchorAt(H.CENTER).locAt(H.CENTER);
	grp.add( new HEllipse(5) ).noStroke().fill(#0095A8).anchorAt(H.BOTTOM_RIGHT).locAt(H.BOTTOM_RIGHT);
	grp.add( new HEllipse(5) ).noStroke().fill(#0095A8).anchorAt(H.BOTTOM_LEFT).locAt(H.BOTTOM_LEFT);

	d3 = new HText("transformsChildren(false)", 18);
	d3.fill(#CCCCCC).anchorAt(H.CENTER).loc(stageW/6, stageH-56);

	d4 = new HText("transformsChildren(true)", 18);
	d4.fill(#CCCCCC).anchorAt(H.CENTER).loc(w, stageH-56);

	d5 = new HText("HGroup default", 18);
	d5.fill(#CCCCCC).anchorAt(H.CENTER).loc(stageW*5/6, stageH-56);
}

void draw() {
	background(clrBg);

	// drawing a parent also draws its children

	d1.draw(this.g);
	d2.draw(this.g);
	grp.draw(this.g);

	d3.draw(this.g);
	d4.draw(this.g);
	d5.draw(this.g);

	visualizeHelper();
}

// **************************************************

void mouseMoved() {

	// move the mouse to resize all three parents / watch what their children do

	float _w = max(10, mouseX/3);
	float _h = max(10, mouseY);

	d1.size(_w, _h);
	d2.size(_w, _h);
	grp.size(_w, _h);
}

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
