import hype.*;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int         numAssets = 100;
int         dSize     = 90;
HBox[]      d = new HBox[numAssets];

// 10 x 10 grid / wider than the stage because the boxes are pushed back on z
HGridLayout layout = new HGridLayout().startX(-180).startY(-180).spacing(140, 140).cols(10);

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

		d[i] = new HBox();
		d[i].noStroke().size(dSize).rotationZ(33).loc(pt.x, pt.y, -500);
	}
}

void draw() {
	background(clrBg);

	// three colored point lights sit between the camera and the boxes

	pointLight(255,  51,   0,      0, h, -300); // orange
	pointLight(0,   149, 168, stageW, h, -300); // teal
	pointLight(255, 204,   0,      w, h, -400); // yellow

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
