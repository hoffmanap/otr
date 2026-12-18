"""usage: clip_sheet.py IN.jpg OUT.png x1,y1 x2,y2 ...  -- keep only the polygon (full-image pixel coords); the rest is
made transparent so overlapping neighbours aren't hidden by this sheet's blank margin / scan border."""
import cv2,numpy as np,sys
im=cv2.imread(sys.argv[1]); h,w=im.shape[:2]
pts=np.array([[float(v) for v in p.split(',')] for p in sys.argv[3:]],np.int32)
m=np.zeros((h,w),'uint8'); cv2.fillPoly(m,[pts],255); m=cv2.GaussianBlur(m,(0,0),3)
out=cv2.cvtColor(im,cv2.COLOR_BGR2BGRA); out[...,3]=m; cv2.imwrite(sys.argv[2],out); print(sys.argv[2],'opaque %.0f%%'%(100*(m>127).mean()))
