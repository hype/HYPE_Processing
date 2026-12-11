import hype.*;
import hype.extended.behavior.HTimer;
import hype.extended.behavior.HVelocity;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int         numAssets = 150;
int         numActive = 0;
HEllipse[]  d = new HEllipse[numAssets];
HVelocity[] velocity = new HVelocity[numAssets];
HColorPool  colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);
HTimer      timer = new HTimer().interval(30).numCycles(numAssets); // lets one more object go every 30 milliseconds

float       gravity = 0.25;                                         // how much faster everything falls, each frame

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
		d[i] = new HEllipse(6);
		d[i].noStroke().fill( colors.getColor() ).anchorAt(H.CENTER);

		// accel(amount, direction) = change the speed every frame / 90 = down, so this is gravity

		velocity[i] = new HVelocity().accel(gravity, 90);

		launch(i);
	}
}

void draw() {
	background(clrBg);

	timer.run();
	if (timer.fired()) ++numActive;

	for (int i = 0; i < numActive; ++i) {
		velocity[i].run();

		if (velocity[i].y() > stageH + 20) launch(i);               // fallen off the bottom ? shoot it up again

		d[i].loc( velocity[i].x(), velocity[i].y() ).draw(this.g);
	}

	visualizeHelper();
}

// **************************************************

void launch(int i) {
	// put the object back at the foot of the stage and shoot it upwards
	// -90 = straight up / a little either side of that, and a speed of its own, so no two take the same path

	velocity[i].loc(w, stageH - 60).velocity( random(11, 16), random(-102, -78) );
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
