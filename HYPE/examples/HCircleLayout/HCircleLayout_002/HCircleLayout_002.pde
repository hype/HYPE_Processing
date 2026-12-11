import hype.*;
import hype.extended.layout.HCircleLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 100;
HRect[]       d = new HRect[numAssets];
HCircleLayout layout = new HCircleLayout().radius(300).startX(stageW/2).startY(stageH/2).startZ(-250).angleStep(360.0/numAssets);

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
		PVector pt = layout.getNextPoint();

		d[i] = new HRect(10);
		d[i].noStroke().fill(#ECECEC).anchorAt(H.CENTER).loc(pt.x, pt.y, pt.z); // startZ(-250) pushes the whole circle back on the z axis
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		d[i].draw(this.g);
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
