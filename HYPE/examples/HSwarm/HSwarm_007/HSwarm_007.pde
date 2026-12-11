import hype.*;
import hype.extended.behavior.HSwarm;
import hype.extended.behavior.HTimer;
import hype.extended.behavior.HTween;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int        numAssets = 100;
int        numActive = 0;
HRect[]    d = new HRect[numAssets];
HSwarm     swarm = new HSwarm().speed(5.6).turnEase(0.1).twitch(15);
HColorPool colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);
HCanvas    canvas;

int        numLeaders = 10;
HRect[]    dLeader = new HRect[numLeaders];
HTween[]   t = new HTween[numLeaders];
HTimer     timer = new HTimer().interval(2000);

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

	canvas = new HCanvas(P3D).autoClear(false).fade(40).background(clrBg, 0);

	swarm.idleGoal(w, h);

	for (int i = 0; i < numLeaders; ++i) {
		dLeader[i] = new HRect(14);
		dLeader[i].rounding(7).strokeWeight(2).stroke(#ECECEC).fill(#111111).loc( (int)random(140, 756), (int)random(140, 756) ).anchorAt(H.CENTER).rotation(45);

		t[i] = new HTween().start( dLeader[i].x(), dLeader[i].y() ).end( (int)random(stageW), (int)random(stageH) ).ease(0.01).spring(0.9);

		swarm.addGoal( dLeader[i] );
	}

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HRect(11, 3);
		d[i].rounding(6).anchorAt(H.CENTER).noStroke().fill( colors.getColor() );
	}
}

void draw() {
	background(clrBg);

	timer.run();

	for (int i = 0; i < numLeaders; ++i) {
		if (timer.fired()) t[i].start( dLeader[i].x(), dLeader[i].y() ).end( (int)random(140, 756), (int)random(140, 756) ).reset();

		if (!t[i].isDone()) t[i].run();
		dLeader[i].loc( t[i].cur1(), t[i].cur2() );
	}

	if (numActive < numAssets) {
		canvas.add( d[numActive] );
		swarm.addTarget( d[numActive] );
		++numActive;
	}

	swarm.run();

	canvas.draw(this.g);

	for (int i = 0; i < numLeaders; ++i) {
		dLeader[i].draw(this.g);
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
