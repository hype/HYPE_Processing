import hype.*;
import hype.extended.behavior.HColorLightness;
import hype.extended.layout.HGridLayout;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int             numAssets = 1024;
HEllipse[]      d = new HEllipse[numAssets];
HGridLayout     layout = new HGridLayout().startLoc(16, 16).spacing(28, 28).cols(32);
HColorLightness lightness;
PImage          img;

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

	//The image we are going to reference for lightness values

	// img = loadImage(pathToData + "gradient_ball.png");
	// img = loadImage(pathToData + "orange_ball.png");
	// img = loadImage(pathToData + "skull.png");
	img = loadImage(pathToData + "testplate.png");
	img.resize(stageW, stageH);

	lightness = new HColorLightness(img).range(0.1, 2.0);

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		lightness.run(pt.x, pt.y);

		d[i] = new HEllipse(7);
		d[i].noStroke().fill(255).anchorAt(H.CENTER).loc(pt.x, pt.y).scale( lightness.cur() );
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
