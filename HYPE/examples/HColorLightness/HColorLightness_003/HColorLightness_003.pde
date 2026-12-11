import hype.*;
import hype.extended.behavior.HColorLightness;
import hype.extended.colorist.HPixelColorist;
import hype.extended.layout.HGridLayout;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int             numAssets = 1024;
HRect[]         d = new HRect[numAssets];
HGridLayout     layout = new HGridLayout().startLoc(16, 16).spacing(28, 28).cols(32);
HColorLightness lightness;
HPixelColorist  colors;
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

	// img = loadImage(pathToData + "gradient_ball.png");
	// img = loadImage(pathToData + "orange_ball.png");
	// img = loadImage(pathToData + "skull.png");
	img = loadImage(pathToData + "testplate.png");
	img.resize(stageW, stageH);

	// Demo using pixelColorist to color the shapes, and Color Lightness behavior to control the rotation of them

	colors = new HPixelColorist(img).fillOnly();

	lightness = new HColorLightness(img).range(0, 90);
	//lightness.useBrightness();

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		lightness.run(pt.x, pt.y);

		d[i] = new HRect(28, 7);
		d[i].rounding(3).noStroke().anchorAt(H.CENTER).loc(pt.x, pt.y).rotation( lightness.cur() );

		colors.applyColor(d[i]);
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
