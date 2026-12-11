import hype.*;
import hype.extended.behavior.HVelocity;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int         numAssets = 14;
HEllipse[]  d = new HEllipse[numAssets];
float[]     dRadius = new float[numAssets];
HVelocity[] velocity = new HVelocity[numAssets];
HColorPool  colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);

float       gravity = 0.4;                 // how much faster everything falls, each frame
float       bounce = 0.85;                 // how much of its speed an object keeps when it hits the floor / 1 = all of it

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
		dRadius[i] = 14 + ((int)random(4) * 10);

		d[i] = new HEllipse( dRadius[i] );
		d[i].noStroke().fill( colors.getColor() ).anchorAt(H.CENTER);

		velocity[i] = new HVelocity().accel(gravity, 90);
	}

	throwAll();
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		velocity[i].run();

		float floor = stageH - dRadius[i]; // the lowest the middle of this object can go
		float wallL = dRadius[i];
		float wallR = stageW - dRadius[i];

		// velocityX() and velocityY() = how fast the point is moving across, and down
		// to bounce, turn the speed round : what was going down now goes up

		if (velocity[i].y() > floor) {
			velocity[i].loc( velocity[i].x(), floor );
			velocity[i].velocityY( -velocity[i].velocityY() * bounce );
		}

		if (velocity[i].x() < wallL) {
			velocity[i].loc( wallL, velocity[i].y() );
			velocity[i].velocityX( -velocity[i].velocityX() );
		}

		if (velocity[i].x() > wallR) {
			velocity[i].loc( wallR, velocity[i].y() );
			velocity[i].velocityX( -velocity[i].velocityX() );
		}

		d[i].loc( velocity[i].x(), velocity[i].y() ).draw(this.g);
	}

	visualizeHelper();
}

// **************************************************

void throwAll() {
	// start every object somewhere in the top half, moving left or right

	for (int i = 0; i < numAssets; ++i) {
		velocity[i].loc( random(100, stageW-100), random(100, stageH/2) );
		velocity[i].velocityX( random(-6, 6) ).velocityY(0);
	}
}

void mousePressed() {
	// click = throw them all again

	throwAll();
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
