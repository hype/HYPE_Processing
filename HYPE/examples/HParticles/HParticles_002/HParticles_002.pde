import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.behavior.HParticles;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int         numAssets = 400;
HBox[]      d = new HBox[numAssets];
HParticles  particles = new HParticles().minimumLife(10).maximumLife(150).speed(4.2).decay(1.0).fade(false);
HColorPool  colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);
HOscillator oscRX = new HOscillator().range(-180, 180).speed(0.6).freq(1);
HOscillator oscRY = new HOscillator().range(-180, 180).speed(0.4).freq(1);
HOscillator oscRZ = new HOscillator().range(-180, 180).speed(0.2).freq(1);
HOscillator oscZ = new HOscillator().range(-504, 504).speed(0.5).freq(3);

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

	particles.location(0, 0);

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HBox();
		d[i].noStroke().fill( colors.getColor() ).size(7).rotation(45);

		particles.addParticle(d[i]);
	}
}

void draw() {
	background(clrBg);

	oscRX.run();
	oscRY.run();
	oscRZ.run();
	oscZ.run();

	particles.run();

	lights();

	push();
		translate(w, h, oscZ.cur());
		rotateX( radians(oscRX.cur()) );
		rotateY( radians(oscRY.cur()) );
		rotateZ( radians(oscRZ.cur()) );

		for (int i = 0; i < numAssets; ++i) {
			d[i].draw(this.g);
		}
	pop();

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
