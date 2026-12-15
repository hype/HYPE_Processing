package hype.extended.utility;

import processing.core.PVector;

/**
 * A volume of vectors on a unit grid. Integer coordinates are sample
 * locations. Sample between them with trilinear interpolation.
 */
public class HFlowField3D {
	private final int nx, ny, nz, plane;
	private final float[] data;

	public HFlowField3D(int columns, int rows, int layers) {
		if(columns < 1 || rows < 1 || layers < 1)
			throw new IllegalArgumentException("Each dimension must be positive");
		nx = columns;
		ny = rows;
		nz = layers;
		plane = Math.multiplyExact(nx, ny);
		data = new float[Math.multiplyExact(Math.multiplyExact(plane, nz), 3)];
	}

	public HFlowField3D set(int x, int y, int z, float vx, float vy, float vz) {
		if(x < 0 || x >= nx || y < 0 || y >= ny || z < 0 || z >= nz)
			throw new IndexOutOfBoundsException();
		int i = 3 * (x + nx*y + plane*z);
		data[i] = vx;
		data[i+1] = vy;
		data[i+2] = vz;
		return this;
	}

	/** Fill the supplied vector. Coordinates outside the grid clamp to its edges. */
	public PVector getVector(float x, float y, float z, PVector target) {
		x = Math.max(0, Math.min(nx-1, x));
		y = Math.max(0, Math.min(ny-1, y));
		z = Math.max(0, Math.min(nz-1, z));
		int ix = (int)x, iy = (int)y, iz = (int)z;
		int i = 3 * (ix + nx*iy + plane*iz);
		int dx = ix+1 < nx ? 3 : 0;
		int dy = iy+1 < ny ? 3*nx : 0;
		int dz = iz+1 < nz ? 3*plane : 0;
		float u = x-ix, v = y-iy, w = z-iz;
		return target.set(channel(i,dx,dy,dz,u,v,w),
			channel(i+1,dx,dy,dz,u,v,w), channel(i+2,dx,dy,dz,u,v,w));
	}

	private float channel(int i, int dx, int dy, int dz, float u, float v, float w) {
		float a = mix(data[i], data[i+dx], u);
		float b = mix(data[i+dy], data[i+dy+dx], u);
		i += dz;
		float c = mix(data[i], data[i+dx], u);
		float d = mix(data[i+dy], data[i+dy+dx], u);
		return mix(mix(a,b,v), mix(c,d,v), w);
	}

	private static float mix(float a, float b, float t) {
		return a + (b-a)*t;
	}
}
