import hype.*;
import hype.extended.behavior.HRotate;

int     stageW = 900;
int     stageH = 900;
int     w, h, m;
color   clrBg  = #242424;

// **************************************************

HRect   d1, d2, d3, d4;
HGroup  grp;
HRotate r1;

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
	m = 100;

	r1 = new HRotate().speedX(0.4).speedY(0.6).speedZ(0.8);

	d1 = new HRect(100);
	d1.rounding(20).noStroke().fill(#FF3300).anchorAt(H.CENTER).loc(-m,-m);

	d2 = d1.createCopy().fill(#FF6600).loc(m,-m);
	d3 = d1.createCopy().fill(#FF9900).loc(-m,m);
	d4 = d1.createCopy().fill(#FFCC00).loc(m,m);

	grp = new HGroup();
	grp.add(d1);
	grp.add(d2);
	grp.add(d3);
	grp.add(d4);
	grp.loc(w, h);
}

void draw() {
	background(clrBg);

	// turn the group, not the rects / the four rects turn with it, around the group's location

	r1.run();
	grp.rotationX( r1.curX() ).rotationY( r1.curY() ).rotationZ( r1.curZ() ).draw(this.g);

	visualizeHelper();
}

// **************************************************

void visualizeHelper() {

	// visualize the x,y anchor point of the object

	strokeWeight(2);
	stroke(#0095a8);
	fill(#333333);

	ellipse(grp.x(), grp.y(), 6, 6);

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
