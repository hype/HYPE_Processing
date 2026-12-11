import hype.*;
import hype.extended.behavior.HSwarm;
import hype.extended.behavior.HTimer;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h, swarmStart, swarmEnd;
color clrBg  = #242424;

// **************************************************

int         numAssets = 40;
int         numActive = 0;
HRect[]     d = new HRect[numAssets];
HSwarm      swarm = new HSwarm().speed(5.6).turnEase(0.025).twitch(0);
HTimer      timer = new HTimer().interval(250);
HColorPool  colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);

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

	swarmStart = h-(h/2);
	swarmEnd   = h+(h/2);

	swarm.addGoal(w, swarmEnd );

	for (int i = 0; i < numAssets; ++i) {
		float r = random(TWO_PI);

		d[i] = new HRect();
		d[i].rounding(6).size(25, 8).noStroke().fill( colors.getColor() ).loc(w, swarmStart).rotationRad(r).move(cos(r)*14, sin(r)*14).anchorAt(H.CENTER);
	}
}

void draw() {
	background(clrBg);

	timer.run();

	if (timer.fired() && numActive < numAssets) {
		swarm.addTarget( d[numActive] );
		++numActive;
	}

	swarm.run();

	for (int i = 0; i < numActive; ++i) {
		d[i].draw(this.g);
	}

	// draw an ellipse to show swarm point
	noFill(); strokeWeight(2); stroke(#0095A8);
	ellipse(w, swarmEnd, 6, 6);

	// draw an ellipse to show creation point
	noFill(); strokeWeight(2); stroke(#FF3300);
	ellipse(w, swarmStart, 6, 6);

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
