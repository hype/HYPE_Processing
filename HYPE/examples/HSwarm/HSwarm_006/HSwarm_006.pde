import hype.*;
import hype.extended.behavior.HSwarm;
import hype.extended.behavior.HTimer;
import hype.extended.colorist.HPixelColorist;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int            numAssets = 40;
int            numActive = 0;
HRect[]        d = new HRect[numAssets];
HSwarm         swarm = new HSwarm().speed(7).turnEase(0.05).twitch(20);
HTimer         timer = new HTimer().interval(250);
HPixelColorist colors;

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

	hint(DISABLE_DEPTH_TEST);

	colors = new HPixelColorist(pathToData + "sintra.jpg").size(stageW, stageH).fillOnly();

	swarm.addGoal( H.mouse() );

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HRect();
		d[i].rounding(6).noStroke().fill(#000000).size( (int)random(14, 28), (int)random(3, 8) ).loc(w, h).anchorAt(H.CENTER);
	}
}

void draw() {
	timer.run();

	if (timer.fired() && numActive < numAssets) {
		swarm.addTarget( d[numActive] );
		++numActive;
	}

	swarm.run();

	for (int i = 0; i < numActive; ++i) {
		colors.applyColor( d[i].alpha(100) );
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
