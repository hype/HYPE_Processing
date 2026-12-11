import hype.*;
import hype.extended.behavior.HColorLightness;
import hype.extended.behavior.HSwarm;
import hype.extended.colorist.HPixelColorist;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int             numAssets = 42;
HRect[]         d = new HRect[numAssets];
HSwarm          swarm = new HSwarm().speed(7).turnEase(0.2).twitch(50);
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

	hint(DISABLE_OPTIMIZED_STROKE);

	// img = loadImage(pathToData + "gradient_ball.png");
	// img = loadImage(pathToData + "orange_ball.png");
	img = loadImage(pathToData + "skull.png");
	// img = loadImage(pathToData + "testplate.png");
	img.resize(stageW, stageH);

	colors = new HPixelColorist(img).fillOnly();

	lightness = new HColorLightness(img).useBrightness().range(0.5, 1.5);

	swarm.addGoal( H.mouse() );

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HRect();
		d[i].rounding(14).stroke(0, 127).size(42, 14).loc(w, h).anchorAt(H.CENTER);

		swarm.addTarget(d[i]);
	}
}

void draw() {
	swarm.run();

	for (int i = 0; i < numAssets; ++i) {
		colors.applyColor(d[i]);

		lightness.run( d[i].x(), d[i].y() );
		d[i].size(42, 14).scale( lightness.cur() ).anchorAt(H.CENTER).draw(this.g);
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
