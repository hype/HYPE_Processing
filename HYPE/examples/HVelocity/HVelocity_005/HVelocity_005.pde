import hype.*;
import hype.extended.behavior.HVelocity;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int         numAssets = 60;
int         next = 0;                     // which object the next click sends off
HEllipse[]  d = new HEllipse[numAssets];
HVelocity[] velocity = new HVelocity[numAssets];
int[]       dFrames = new int[numAssets]; // how many frames each object still has to fly / 0 = it has landed
boolean[]   dUsed = new boolean[numAssets];
HColorPool  colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);

float       gravity = 0.3;
int         flightFrames = 60;            // every flight takes this many frames, however near or far the click is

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
		d[i] = new HEllipse(7);
		d[i].noStroke().fill( colors.getColor() ).anchorAt(H.CENTER);

		velocity[i] = new HVelocity();
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		if (!dUsed[i]) continue;

		if (dFrames[i] > 0) {
			velocity[i].run();
			--dFrames[i];

			// landed ? stop it dead, so it stays where it came down

			if (dFrames[i] == 0) velocity[i].velocity(0, 0).accel(0, 0);
		}

		d[i].loc( velocity[i].x(), velocity[i].y() ).draw(this.g);
	}

	// the instruction, centered along the bottom of the stage

	fill(#FFFFFF);
	textAlign(CENTER);
	textSize(24);
	text("Click anywhere to throw a dot to that spot", w, stageH - 20);

	visualizeHelper();
}

// **************************************************

void mousePressed() {
	// click = throw the next object from the foot of the stage, so that it lands exactly on the click

	velocity[next].loc(w, stageH - 60);
	velocity[next].accel(gravity, 90);

	// launchTo(x, y, frames) works out the speed and direction needed to arrive at x, y after that many frames
	// it allows for the acceleration, so set accel() before it

	velocity[next].launchTo(mouseX, mouseY, flightFrames);

	dFrames[next] = flightFrames;
	dUsed[next] = true;

	next = (next + 1) % numAssets;
}

// **************************************************

void visualizeHelper() {

	// visualize the center of the stage

	strokeWeight(1);
	stroke(#666666);
	noFill();
	line(0, h, stageW, h);
	line(w, 0, w, stageH);

	// visualize where the objects are thrown from

	strokeWeight(2);
	stroke(#0095A8);
	fill(#333333);
	ellipse(w, stageH - 60, 6, 6);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
