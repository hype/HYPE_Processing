import hype.*;
import hype.extended.behavior.HSwarm;
import hype.extended.behavior.HTimer;
import hype.extended.colorist.HColorField;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int         numAssets = 40;
int         numActive = 0;
HRect[]     d = new HRect[numAssets];
HSwarm      swarm = new HSwarm().speed(7).turnEase(0.05).twitch(20);
HTimer      timer = new HTimer().interval(250);
HColorField colors = new HColorField(stageW, stageH).addPoint(0, stageH/2, #FF0066, 0.5).addPoint(stageW, stageH/2, #3300FF, 0.5).fillOnly();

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

	swarm.addGoal( H.mouse() );

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HRect();
		d[i].rounding(6).strokeWeight(2).stroke(#000000, 100).fill(#000000).size( (int)random(14, 28), (int)random(3, 8) ).loc(w, h).anchorAt(H.CENTER);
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
		colors.applyColor( d[i].fill(#000000) );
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
