import hype.*;
import hype.extended.behavior.HRotate;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HBox    d1, d2, d3;
HRotate r1, r2, r3;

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

	// rotate on the x axis

	d1 = new HBox();
	d1.size(105).noStroke().fill(#FF3300).loc(w - 245, h);
	r1 = new HRotate().speedX(1).speedY(0).speedZ(0);

	// rotate on the y axis

	d2 = new HBox();
	d2.size(105).noStroke().fill(#FF3300).loc(w, h);
	r2 = new HRotate().speedX(0).speedY(1).speedZ(0);

	// rotate on the z axis

	d3 = new HBox();
	d3.size(105).noStroke().fill(#FF3300).loc(w + 245, h);
	r3 = new HRotate().speedX(0).speedY(0).speedZ(1);
}

void draw() {
	background(clrBg);

	lights();

	r1.run();
	d1.rotationX( r1.curX() ).draw(this.g);

	r2.run();
	d2.rotationY( r2.curY() ).draw(this.g);

	r3.run();
	d3.rotationZ( r3.curZ() ).draw(this.g);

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

	// visualize axis rotation rods

	strokeWeight(2);
	stroke(#00CC00);

	// x axis
	line(w - (245+105), h, 0, w - (245-105), h, 0);

	// y axis
	line(w, h - 105, 0, w, h + 105, 0);

	// z axis
	line(w + 245, h, -140, w + 245, h, 140);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
