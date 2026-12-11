import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.behavior.HProximity;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect       d1, d2;
HCanvas     canvas;
HProximity  proximity = new HProximity().spring(0.99).ease(0.7).min(14).max(280).radius(350);
HOscillator oscX1 = new HOscillator().range(0, 900).speed(4).freq(0.7).currentStep(180);
HOscillator oscX2 = new HOscillator().range(56, 840).speed(5).freq(0.5).currentStep(-180);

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

	canvas = new HCanvas(P3D).autoClear(false).fade(5).background(clrBg, 0);

	d1 = new HRect(7);
	d1.noStroke().fill(#00FF00).loc(w, h).rotate(45).anchorAt(H.CENTER);
	canvas.add(d1);

	d2 = new HRect(7, 14);
	d2.rounding(6).noStroke().fill(#FF3300).x(56).y(h).anchorAt(H.CENTER);
	canvas.add(d2);
}

void draw() {
	background(clrBg);

	oscX1.run();
	d1.x( oscX1.cur() );

	oscX2.run();
	d2.x( oscX2.cur() );

	proximity.run( d2.x(), d2.y(), d1.x(), d1.y() );
	d2.height( proximity.cur() );

	canvas.draw(this.g);

	//outline to show area of proximity

	ellipseMode(CENTER);
	strokeWeight(1);
	stroke(#4D4D4D);
	noFill();
	ellipse(w, h, 700, 700);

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
