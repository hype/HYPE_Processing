import hype.*;
import hype.extended.behavior.HRotate;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int         numAssets = 100;
HBox[]      d = new HBox[numAssets];
HRotate[]   r = new HRotate[numAssets];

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

		// one of five sizes / 35, 70, 105, 140 or 175
		int _size = 35 + ( (int)random(5)*35 );

		// every box gets its own speed and direction
		r[i] = new HRotate().speedZ( random(-4, 4) );

		// a random z puts every box at its own depth
		d[i] = new HBox();
		d[i].noStroke().size(_size).loc( pt.x, pt.y, (int)random(-600, 0) );
	}
}

void draw() {
	background(clrBg);

	pointLight(255,  51,   0,      0, h, -300); // orange
	pointLight(0,   149, 168, stageW, h, -300); // teal
	pointLight(255, 204,   0,      w, h, -400); // yellow

	for (int i = 0; i < numAssets; ++i) {
		r[i].run();
		d[i].rotationZ( r[i].curZ() ).draw(this.g);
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
