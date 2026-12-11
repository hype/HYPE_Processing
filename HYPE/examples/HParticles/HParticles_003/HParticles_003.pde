import hype.*;
import hype.extended.behavior.HParticles;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int        numAssets = 400;
HSprite[]  d = new HSprite[numAssets];
HParticles particles = new HParticles().minimumLife(10).maximumLife(100).speed(4.2).decay(1.0).fade(true);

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

	particles.location(w, h);

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HSprite();
		d[i].noStroke().fill(255).size(7).anchorAt(H.CENTER).rotation(45);

		particles.addParticle(d[i]);
	}
}

void draw() {
	background(clrBg);

	particles.run();

	for (int i = 0; i < numAssets; ++i) {
		d[i].draw(this.g);
	}

	particles.location(mouseX, mouseY);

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
