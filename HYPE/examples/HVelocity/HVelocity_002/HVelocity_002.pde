import hype.*;
import hype.extended.behavior.HVelocity;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int         numAssets = 72;
HEllipse[]  d = new HEllipse[numAssets];
HVelocity[] velocity = new HVelocity[numAssets];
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

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HEllipse(7);
		d[i].noStroke().fill( colors.getColor() ).anchorAt(H.CENTER);

		// every object leaves the center in its own direction / 360 shared out evenly makes a ring
		// 4 different speeds, so the ring breaks up into 4 rings that leave one after the other

		float speed = 1.5 + ((i % 4) * 0.75);
		float direction = i * (360.0/numAssets);

		velocity[i] = new HVelocity().loc(w, h).velocity(speed, direction);
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		velocity[i].run();

		// off the stage ? back to the center / loc() moves the point, the speed and direction stay as they are

		if (velocity[i].x() < 0 || velocity[i].x() > stageW || velocity[i].y() < 0 || velocity[i].y() > stageH) velocity[i].loc(w, h);

		d[i].loc( velocity[i].x(), velocity[i].y() ).draw(this.g);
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
