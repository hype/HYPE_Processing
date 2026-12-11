import hype.*;
import hype.extended.behavior.HColorLightness;
import hype.extended.layout.HGridLayout;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int             numBright = 528;
int             numLight = 528;
int             numAssets = numBright + numLight;
HEllipse[]      d = new HEllipse[numAssets];
HGridLayout     layoutBright = new HGridLayout().startLoc(884, 884).spacing(-28, -28).cols(32);
HGridLayout     layoutLight = new HGridLayout().startLoc(16, 16).spacing(28, 28).cols(32);
HColorLightness brightness, lightness;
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

	// Demonstrates the difference between lightness and brightness. The Pokeball is unintentional.

	img = loadImage(pathToData + "orange_ball.png");
	img.resize(stageW, stageH);

	brightness = new HColorLightness(img).useBrightness().range(0, 1);
	lightness = new HColorLightness(img).useLightness().range(0, 1); // lightness is the default

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HEllipse(14);
		d[i].noStroke().anchorAt(H.CENTER);

		if (i < numBright) {
			PVector pt = layoutBright.getNextPoint();

			brightness.run(pt.x, pt.y);
			d[i].fill(#FF3300).loc(pt.x, pt.y).scale( brightness.cur() );
		} else {
			PVector pt = layoutLight.getNextPoint();

			lightness.run(pt.x, pt.y);
			d[i].fill(#FFFFFF).loc(pt.x, pt.y).scale( lightness.cur() );
		}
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
