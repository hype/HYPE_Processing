import hype.*;
import hype.extended.behavior.HRotate;

int   stageW = 900;
int   stageH = 900;
int   w, h, m;
color clrBg  = #242424;

// **************************************************

HBox    d1, d2, d3;
HRotate r1;
int     dSize = 150; // the size of each box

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
	m = 250;

	r1 = new HRotate().speedX(1.0); // turn 1 degree on the x axis every frame

	// a box is built around its center / so on the z axis 0 is the middle of the box
	// set a pixel anchor after the size / it is stored as a share of the depth

	d1 = new HBox();
	d1.stroke(#000000).fill(#FF3300).size(dSize).loc(w-m, h);
	d1.anchorZ(-dSize/2); // anchor on the z axis in pixels / the back face of the box

	d2 = new HBox();
	d2.stroke(#000000).fill(#FFFFFF).size(dSize).loc(w, h);
	d2.anchorZ(0); // the center of the box / this is the default

	d3 = new HBox();
	d3.stroke(#000000).fill(#0095A8).size(dSize).loc(w+m, h);
	d3.anchor(0, 0, dSize/2); // anchor (x,y,z) in one call / the front face of the box
}

void draw() {
	background(clrBg);

	lights();

	r1.run(); // step the rotation once / every box reads the same value

	d1.rotationX( r1.curX() ).draw(this.g); // each box turns around its own anchor
	d2.rotationX( r1.curX() ).draw(this.g);
	d3.rotationX( r1.curX() ).draw(this.g);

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
