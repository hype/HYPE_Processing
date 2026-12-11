import hype.*;
import hype.extended.behavior.HRandomTrigger;
import hype.extended.behavior.HVelocity;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #111111;

// **************************************************

// ROCKETS / each one is thrown up to a random spot, and bursts when it gets there

int            numRockets = 6;
HEllipse[]     dRocket = new HEllipse[numRockets];
HVelocity[]    vRocket = new HVelocity[numRockets];
int[]          rocketFrames = new int[numRockets];  // how many frames each rocket still has to fly / 0 = free to be used
color[]        rocketColor = new color[numRockets];
int            flightFrames = 55;
HRandomTrigger trigger = new HRandomTrigger(1f/30); // about one new rocket every half second

// **************************************************

// SPARKS / every rocket has its own set

int            sparksEach = 60;
int            numAssets = numRockets * sparksEach;
HEllipse[]     d = new HEllipse[numAssets];
HVelocity[]    velocity = new HVelocity[numAssets];
float[]        dLife = new float[numAssets];        // how many frames each spark has left / 0 = out
float[]        dLifeStart = new float[numAssets];

// **************************************************

float          gravity = 0.08;
HColorPool     colors = new HColorPool(#FFFFFF, #ECECEC, #0095A8, #00616F, #FF3300, #FF6600, #FFCC00);
HCanvas        canvas;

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

	// everything is drawn on a canvas that fades, so rockets and sparks leave short trails

	canvas = new HCanvas(P3D).autoClear(false).fade(12).background(clrBg, 0);

	for (int i = 0; i < numRockets; ++i) {
		dRocket[i] = new HEllipse(3);
		dRocket[i].noStroke().fill(#ECECEC).anchorAt(H.CENTER).visibility(false);
		canvas.add(dRocket[i]);

		vRocket[i] = new HVelocity();
	}

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HEllipse(3);
		d[i].noStroke().anchorAt(H.CENTER).visibility(false);
		canvas.add(d[i]);

		velocity[i] = new HVelocity();
	}
}

void draw() {
	background(clrBg);

	trigger.run();
	if (trigger.fired()) launch();

	// the rockets

	for (int i = 0; i < numRockets; ++i) {
		if (rocketFrames[i] == 0) continue;

		vRocket[i].run();
		dRocket[i].loc( vRocket[i].x(), vRocket[i].y() );

		--rocketFrames[i];

		if (rocketFrames[i] == 0) burst(i);         // it has arrived
	}

	// the sparks

	for (int i = 0; i < numAssets; ++i) {
		if (dLife[i] <= 0) continue;

		velocity[i].run();
		--dLife[i];

		// a spark dims as its life runs out

		d[i].loc( velocity[i].x(), velocity[i].y() ).alpha( (int)(255 * dLife[i] / dLifeStart[i]) );

		if (dLife[i] <= 0) d[i].visibility(false);
	}

	canvas.draw(this.g);

	visualizeHelper();
}

// **************************************************

void launch() {
	// find a rocket that is free, and throw it from the foot of the stage to a random spot in the top half

	for (int i = 0; i < numRockets; ++i) {
		if (rocketFrames[i] == 0) {
			rocketColor[i] = colors.getColor();

			vRocket[i].loc( random(200, stageW-200), stageH );
			vRocket[i].accel(gravity, 90);
			vRocket[i].launchTo( random(150, stageW-150), random(120, 400), flightFrames );

			dRocket[i].loc( vRocket[i].x(), vRocket[i].y() ).visibility(true);
			rocketFrames[i] = flightFrames;
			return;
		}
	}
}

void burst(int rocket) {
	// hide the rocket, and send its sparks out from where it is, in every direction

	dRocket[rocket].visibility(false);

	for (int s = 0; s < sparksEach; ++s) {
		int i = (rocket * sparksEach) + s;

		velocity[i].loc( vRocket[rocket].x(), vRocket[rocket].y() );
		velocity[i].velocity( random(0.5, 5), random(360) ).accel(gravity, 90);

		dLifeStart[i] = random(40, 90);
		dLife[i] = dLifeStart[i];

		d[i].fill( rocketColor[rocket] ).loc( velocity[i].x(), velocity[i].y() ).alpha(255).visibility(true);
	}
}

// **************************************************

void visualizeHelper() {

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
