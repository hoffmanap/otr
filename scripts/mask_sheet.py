"""usage: mask_sheet.py IN.jpg OUT.png  -- make the blank paper margin and dark scan border (the parts of a Sanborn
page that are NOT map) transparent, so neighbouring sheets that overlap on the map don't hide each other's content.
Margin = paper/dark pixels connected to the page edge; small islands inside it (compass, labels, scale) go too."""
import cv2,numpy as np,sys
src,dst=sys.argv[1],sys.argv[2]
im=cv2.imread(src); h,w=im.shape[:2]
g=cv2.cvtColor(im,cv2.COLOR_BGR2GRAY); hsv=cv2.cvtColor(im,cv2.COLOR_BGR2HSV)
ink=((g<165)&(g>=75))|(hsv[...,1]>60)
ink=ink.astype('uint8')*255
dark=(g<75)
blank=(cv2.dilate(ink,cv2.getStructuringElement(cv2.MORPH_ELLIPSE,(17,17)))==0)
cand=((blank|dark)).astype('uint8')
n,lab,stats,_=cv2.connectedComponentsWithStats(cand,connectivity=4)
margin=np.zeros((h,w),'uint8')
for i in range(1,n):
    x,y,ww,hh,a=stats[i]
    if ((x==0 or y==0 or x+ww>=w or y+hh>=h) and a>2000) or a>120000: margin[lab==i]=255
# small islands (compass, sheet numbers, scale bar) enclosed by margin are margin too
inv=(margin==0).astype('uint8')
n2,lab2,st2,_=cv2.connectedComponentsWithStats(inv,connectivity=8)
for i in range(1,n2):
    if st2[i,cv2.CC_STAT_AREA]<60000: margin[lab2==i]=255
# keep a thin rim of paper around the map content
margin=cv2.erode(margin,cv2.getStructuringElement(cv2.MORPH_ELLIPSE,(9,9)))
alpha=255-cv2.GaussianBlur(margin,(0,0),3)
out=cv2.cvtColor(im,cv2.COLOR_BGR2BGRA); out[...,3]=alpha
cv2.imwrite(dst,out)
print(dst,'opaque %.0f%%'%(100*(alpha>127).mean()))
