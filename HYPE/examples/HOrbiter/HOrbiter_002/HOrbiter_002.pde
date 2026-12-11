import hype.*;
import hype.extended.behavior.HOrbiter;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int        numOuter = 24; // how many objects on the outer ring
int        numInner = 12; // how many objects on the inner ring
int        numAssets = numOuter + numInner;
HEllipse[] d = new HEllipse[numAssets];
HOrbiter[] orb = new HOrbiter[numAssets];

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

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HEllipse(14);
		d[i].noStroke().anchorAt(H.CENTER);

		if (i < numOuter) {
			// startAngle = where on the circle this one starts / 360 shared out evenly makes a ring
			// a positive speed travels clockwise

			d[i].fill(#FF3300);
			orb[i] = new HOrbiter(w, h).radius(320).speed(0.5).startAngle( i * (360.0/numOuter) );
		} else {
			// a smaller radius, and a negative speed travels the other way round

			d[i].fill(#0095A8);
			orb[i] = new HOrbiter(w, h).radius(160).speed(-1).startAngle( i * (360.0/numInner) );
		}
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		orb[i].run();
		d[i].loc( orb[i].x(), orb[i].y() ).draw(this.g);
	}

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
