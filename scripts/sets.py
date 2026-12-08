CW,CP,N9,N12='W Court St','W Central Pkwy','W 9th St','W 12th St'
SETS={
53:[((298,293),('Elm St',CW)),((712,293),('Race St',CW)),((298,598),('Elm St',N9)),((712,598),('Race St',N9))],
51:[((310,537),('Central Ave',CW)),((708,537),('Plum St',CW)),((306,843),('Central Ave',N9)),((704,843),('Plum St',N9))],
52:[((293,535),('Plum St',CW)),((708,535),('Elm St',CW)),((290,842),('Plum St',N9)),((706,842),('Elm St',N9)),((297,247),('Plum St',CP)),((713,247),('Elm St',CP))],
54:[((292,298),('Race St',CW)),((716,298),('Vine St',CW)),((288,598),('Race St',N9)),((712,598),('Vine St',N9))],
55:[((298,918),('Elm St',CW)),((712,918),('Race St',CW)),((293,630),('Elm St',CP)),((710,630),('Race St',CP)),((293,247),('Elm St',N12)),((712,247),('Race St',N12))],
56:[((298,922),('Race St',CW)),((708,922),('Vine St',CW)),((297,632),('Race St',CP)),((708,632),('Vine St',CP)),((297,247),('Race St',N12)),((705,247),('Vine St',N12))],
65:[((912,858),('Elm St',N12)),((905,1076),('Elm St','Charles St')),((102,858),('Central Ave',N12)),((102,1076),('Central Ave','Charles St'))],
66:[((95,855),('Elm St',N12)),((495,855),('Race St',N12)),((912,855),('Vine St',N12))],
}
SIZE={51:(1000,1165),52:(1000,1165),54:(1000,1165),55:(1000,1165),56:(1000,1165),65:(1000,1163),66:(1000,1162)}

# clip boundaries: (kind, street, c1, c2) line through X(street,c1),X(street,c2); keep side containing sheet centre
CH='Charles St'
CLIP={
51:[('Central Ave',CW,N9),('Plum St',CW,N9),(CH,'Central Ave','Elm St')],
52:[('Plum St',CW,N9),('Elm St',CW,N9),(CH,'Central Ave','Elm St')],
53:[('Elm St',CW,N9),('Race St',CW,N9),(CW,'Elm St','Race St')],
54:[('Race St',CW,N9),('Vine St',CW,N9),(CW,'Race St','Vine St')],
55:[('Elm St',CW,CP),('Race St',CW,CP),(N12,'Elm St','Race St'),(CW,'Elm St','Race St')],
56:[('Race St',CW,CP),('Vine St',CW,CP),(N12,'Race St','Vine St'),(CW,'Race St','Vine St')],
65:[('Central Ave',N12,CH),('Elm St',N12,CH),(CH,'Central Ave','Elm St')],
66:[('Elm St',N12,CH),('Vine St',N12,'W 13th St'),(N12,'Elm St','Vine St')],
}

N14,N15='W 14th St','W 15th St'
SETS.update({
79:[((322,1013),('Central Ave',N14)),((735,1013),('Central Pkwy',N14)),((322,617),('Central Ave',N15)),((735,617),('Central Pkwy',N15))],
80:[((268,1000),('Central Pkwy',N14)),((705,1000),('Elm St',N14)),((268,600),('Central Pkwy',N15)),((705,600),('Elm St',N15))],
81:[((295,1085),('Elm St',N14)),((708,1085),('Race St',N14)),((295,680),('Elm St',N15)),((710,680),('Race St',N15))],
82:[((295,1085),('Race St',N14)),((700,1085),('Vine St',N14)),((295,680),('Race St',N15)),((700,680),('Vine St',N15))],
})
CLIP.update({
79:[('Central Ave',N14,N15),('Central Pkwy',N14,N15),(N14,'Central Ave','Central Pkwy')],
80:[('Central Pkwy',N14,N15),('Elm St',N14,N15),(N14,'Central Pkwy','Elm St')],
81:[('Elm St',N14,N15),('Race St',N14,N15),(N14,'Elm St','Race St')],
82:[('Race St',N14,N15),('Vine St',N14,N15),(N14,'Race St','Vine St')],
})

SETS[83]=[((108,758),('Central Ave','Wade St')),((505,758),('Central Pkwy','Wade St')),((925,758),('Elm St','Wade St')),((505,497),('Central Pkwy','W Liberty St')),((925,592),('Elm St','W Liberty St'))]
CLIP[83]=[('Central Ave','Wade St','W Liberty St'),('Elm St','Wade St','W Liberty St'),('Wade St','Central Ave','Elm St',('Central Pkwy','W Liberty St')),('W Liberty St','Central Pkwy','Elm St',('Central Pkwy','Wade St'))]
