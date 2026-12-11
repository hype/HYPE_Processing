import hype.*;
import hype.extended.behavior.HOscillator;

int         stageW = 900;
int         stageH = 900;
int         w, h, m;
color       clrBg  = #242424;

// **************************************************

HEllipse    d1, d2, d3;
HOscillator oscR1, oscR2, oscR3;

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
	m = stageW/4;

	oscR1 = new HOscillator().range(0,180).speed(1);
	d1 = new HEllipse(60);
	d1.noStroke().fill(#FF3300).anchorAt(H.CENTER).loc(w-m, h);

	oscR2 = new HOscillator().range(1,360).speed(1);
	d2 = new HEllipse(60);
	d2.noStroke().fill(#FF6600).anchorAt(H.CENTER).loc(w, h);

	oscR3 = new HOscillator().range(0,0, 45,-45).speed(1).freq(5); // range = minA minB maxA maxB / cur1(minA,maxA) / cur2(minB,maxB)
	d3 = new HEllipse(60);
	d3.noStroke().fill(#FF9900).anchorAt(H.CENTER).loc(w+m, h);
}

void draw() {
	background(clrBg);
	oscR1.run();
	d1.start( oscR1.cur() ).draw(this.g);

	oscR2.run();
	d2.end( oscR2.cur() ).draw(this.g);

	oscR3.run();
	d3.start( oscR3.cur1() ).end( oscR3.cur2() ).draw(this.g);

	visualizeHelper();
}

// **************************************************

void visualizeHelper() {

	// visualize the x,y anchor point of the object

	strokeWeight(2);
	stroke(#0095a8);
	fill(#333333);

	ellipse(d1.x(), d1.y(), 6, 6);
	ellipse(d2.x(), d2.y(), 6, 6);
	ellipse(d3.x(), d3.y(), 6, 6);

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
