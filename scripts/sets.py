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
