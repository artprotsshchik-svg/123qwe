-- [AtlasV2 Module] 02_engine/02_state_and_pruning.luau
-- Domain: engine | Orig Lines: 6898-15609 | State stores, GC pruning, lob/meteor physics predictor & FX trackers

				t28 = {
					Both = {
						["Extreme Memory Match"] = {
							["Blueberry Dispenser"] = 999,
							["Gingerbread House"] = 563,
							["Free Robo Pass Dispenser"] = 1183,
							["Mythic Meteor Shower"] = 763,
							["Sprout Summoner"] = 447,
							["Free Ant Pass Dispenser"] = 701,
							["Sticker Printer"] = 1075,
							Stockings = 927,
							["Onett's Lid Art"] = 1286,
							["Treat Dispenser"] = 942,
							["Snow Machine"] = 1205,
							["Honeyday Candles"] = 336,
							["Strawberry Dispenser"] = 383,
							["Free Royal Jelly Dispenser"] = 709,
							["Coconut Dispenser"] = 276,
							["Winter Memory Match"] = 972,
							["Wealth Clock"] = 893,
							Samovar = 1569,
							["Night Memory Match"] = 1693,
							["Beesmas Feast"] = 809,
							["Gummy Beacon"] = 680,
							Honeystorm = 919,
							["Memory Match"] = 1010,
							["Mega Memory Match"] = 812,
							["Honey Dispenser"] = 601
						},
						["Glue Dispenser"] = {},
						["Gingerbread House"] = {
							["Extreme Memory Match"] = 683,
							["Free Robo Pass Dispenser"] = 1158,
							["Mythic Meteor Shower"] = 748,
							["Sprout Summoner"] = 206,
							["Free Ant Pass Dispenser"] = 561,
							["Sticker Printer"] = 1050,
							Stockings = 903,
							["Onett's Lid Art"] = 1261,
							["Treat Dispenser"] = 915,
							["Snow Machine"] = 1178,
							["Honeyday Candles"] = 318,
							["Strawberry Dispenser"] = 337,
							["Memory Match"] = 983,
							["Free Royal Jelly Dispenser"] = 679,
							["Coconut Dispenser"] = 806,
							["Winter Memory Match"] = 955,
							["Wealth Clock"] = 864,
							Samovar = 1541,
							["Night Memory Match"] = 1668,
							["Blueberry Dispenser"] = 898,
							["Gummy Beacon"] = 650,
							Honeystorm = 895,
							["Beesmas Feast"] = 786,
							["Mega Memory Match"] = 499,
							["Honey Dispenser"] = 363
						},
						["Free Robo Pass Dispenser"] = {
							["Extreme Memory Match"] = 1393,
							["Gingerbread House"] = 743,
							["Treat Dispenser"] = 457,
							["Mythic Meteor Shower"] = 1458,
							["Sprout Summoner"] = 915,
							["Free Ant Pass Dispenser"] = 1169,
							["Sticker Printer"] = 365,
							Stockings = 1001,
							["Onett's Lid Art"] = 346,
							["Memory Match"] = 479,
							["Snow Machine"] = 714,
							["Honeyday Candles"] = 1028,
							["Strawberry Dispenser"] = 1046,
							["Free Royal Jelly Dispenser"] = 1389,
							["Coconut Dispenser"] = 1516,
							["Winter Memory Match"] = 1017,
							["Wealth Clock"] = 1094,
							Samovar = 1036,
							["Night Memory Match"] = 758,
							["Blueberry Dispenser"] = 792,
							["Gummy Beacon"] = 1360,
							Honeystorm = 982,
							["Beesmas Feast"] = 412,
							["Mega Memory Match"] = 912,
							["Honey Dispenser"] = 964
						},
						["Mythic Meteor Shower"] = {
							["Extreme Memory Match"] = 889,
							["Gingerbread House"] = 380,
							["Free Robo Pass Dispenser"] = 1378,
							["Snow Machine"] = 1404,
							["Sprout Summoner"] = 366,
							["Free Ant Pass Dispenser"] = 864,
							["Sticker Printer"] = 1270,
							Stockings = 877,
							["Onett's Lid Art"] = 1481,
							["Treat Dispenser"] = 1135,
							["Honeyday Candles"] = 459,
							["Beesmas Feast"] = 647,
							["Strawberry Dispenser"] = 478,
							["Free Royal Jelly Dispenser"] = 899,
							["Coconut Dispenser"] = 1012,
							["Winter Memory Match"] = 397,
							["Wealth Clock"] = 967,
							Samovar = 1761,
							["Night Memory Match"] = 1887,
							["Blueberry Dispenser"] = 1010,
							["Gummy Beacon"] = 870,
							Honeystorm = 869,
							["Memory Match"] = 1202,
							["Mega Memory Match"] = 281,
							["Honey Dispenser"] = 666
						},
						["Sprout Summoner"] = {
							["Extreme Memory Match"] = 552,
							["Gingerbread House"] = 202,
							["Free Robo Pass Dispenser"] = 1027,
							["Mythic Meteor Shower"] = 617,
							["Free Ant Pass Dispenser"] = 542,
							["Sticker Printer"] = 919,
							Stockings = 766,
							["Onett's Lid Art"] = 1130,
							["Treat Dispenser"] = 784,
							["Snow Machine"] = 1048,
							["Honeyday Candles"] = 207,
							["Beesmas Feast"] = 655,
							["Strawberry Dispenser"] = 225,
							["Free Royal Jelly Dispenser"] = 548,
							["Coconut Dispenser"] = 675,
							["Winter Memory Match"] = 824,
							["Wealth Clock"] = 733,
							Samovar = 1410,
							["Night Memory Match"] = 1537,
							["Blueberry Dispenser"] = 767,
							["Gummy Beacon"] = 519,
							Honeystorm = 759,
							["Memory Match"] = 852,
							["Mega Memory Match"] = 665,
							["Honey Dispenser"] = 618
						},
						["Free Ant Pass Dispenser"] = {
							["Extreme Memory Match"] = 882,
							["Gingerbread House"] = 563,
							["Free Robo Pass Dispenser"] = 1357,
							["Mythic Meteor Shower"] = 947,
							["Sprout Summoner"] = 576,
							["Sticker Printer"] = 1249,
							Stockings = 645,
							["Onett's Lid Art"] = 1460,
							["Treat Dispenser"] = 1114,
							["Snow Machine"] = 1050,
							["Beesmas Feast"] = 985,
							["Honeyday Candles"] = 726,
							["Strawberry Dispenser"] = 744,
							["Free Royal Jelly Dispenser"] = 878,
							["Coconut Dispenser"] = 1005,
							["Winter Memory Match"] = 1154,
							["Wealth Clock"] = 739,
							Samovar = 1740,
							["Night Memory Match"] = 1867,
							["Blueberry Dispenser"] = 763,
							["Gummy Beacon"] = 849,
							Honeystorm = 637,
							["Memory Match"] = 815,
							["Mega Memory Match"] = 995,
							["Honey Dispenser"] = 253
						},
						["Sticker Printer"] = {
							["Extreme Memory Match"] = 1414,
							["Gingerbread House"] = 697,
							["Free Robo Pass Dispenser"] = 377,
							["Mythic Meteor Shower"] = 1479,
							["Sprout Summoner"] = 1065,
							["Free Ant Pass Dispenser"] = 1207,
							Stockings = 788,
							["Onett's Lid Art"] = 480,
							["Treat Dispenser"] = 175,
							["Snow Machine"] = 403,
							["Beesmas Feast"] = 412,
							["Honeyday Candles"] = 1215,
							["Strawberry Dispenser"] = 1233,
							["Free Royal Jelly Dispenser"] = 1410,
							["Coconut Dispenser"] = 1538,
							["Winter Memory Match"] = 910,
							["Wealth Clock"] = 881,
							Samovar = 675,
							["Night Memory Match"] = 886,
							["Blueberry Dispenser"] = 484,
							["Gummy Beacon"] = 1381,
							Honeystorm = 769,
							["Memory Match"] = 197,
							["Mega Memory Match"] = 772,
							["Honey Dispenser"] = 1024
						},
						Stockings = {
							["Extreme Memory Match"] = 936,
							["Gingerbread House"] = 515,
							["Free Robo Pass Dispenser"] = 1411,
							["Mythic Meteor Shower"] = 1001,
							["Sprout Summoner"] = 587,
							["Free Ant Pass Dispenser"] = 604,
							["Sticker Printer"] = 1303,
							["Onett's Lid Art"] = 1514,
							["Treat Dispenser"] = 508,
							["Snow Machine"] = 635,
							["Beesmas Feast"] = 1039,
							["Honeyday Candles"] = 729,
							["Strawberry Dispenser"] = 748,
							["Free Royal Jelly Dispenser"] = 932,
							["Coconut Dispenser"] = 1059,
							["Winter Memory Match"] = 1208,
							["Wealth Clock"] = 150,
							Samovar = 1150,
							["Night Memory Match"] = 1921,
							["Blueberry Dispenser"] = 224,
							["Gummy Beacon"] = 903,
							Honeystorm = 75,
							["Memory Match"] = 524,
							["Mega Memory Match"] = 876,
							["Honey Dispenser"] = 398
						},
						["Onett's Lid Art"] = {
							["Extreme Memory Match"] = 1494,
							["Gingerbread House"] = 844,
							["Free Robo Pass Dispenser"] = 341,
							["Mythic Meteor Shower"] = 1559,
							["Sprout Summoner"] = 1016,
							["Free Ant Pass Dispenser"] = 1270,
							["Sticker Printer"] = 463,
							Stockings = 1102,
							["Treat Dispenser"] = 555,
							["Memory Match"] = 577,
							["Snow Machine"] = 812,
							["Honeyday Candles"] = 1129,
							["Strawberry Dispenser"] = 1147,
							["Free Royal Jelly Dispenser"] = 1490,
							["Coconut Dispenser"] = 1617,
							["Winter Memory Match"] = 1001,
							["Wealth Clock"] = 1195,
							Samovar = 1134,
							["Night Memory Match"] = 543,
							["Blueberry Dispenser"] = 890,
							["Gummy Beacon"] = 1461,
							Honeystorm = 1083,
							["Beesmas Feast"] = 513,
							["Mega Memory Match"] = 881,
							["Honey Dispenser"] = 1065
						},
						["Treat Dispenser"] = {
							["Extreme Memory Match"] = 1347,
							["Gingerbread House"] = 577,
							["Free Robo Pass Dispenser"] = 1822,
							["Mythic Meteor Shower"] = 1412,
							["Sprout Summoner"] = 998,
							["Free Ant Pass Dispenser"] = 1139,
							["Sticker Printer"] = 1447,
							Stockings = 640,
							["Onett's Lid Art"] = 1925,
							["Memory Match"] = 69,
							["Snow Machine"] = 266,
							["Honeyday Candles"] = 1147,
							["Strawberry Dispenser"] = 1166,
							["Free Royal Jelly Dispenser"] = 1343,
							["Coconut Dispenser"] = 1470,
							["Winter Memory Match"] = 1017,
							["Wealth Clock"] = 732,
							Samovar = 646,
							["Night Memory Match"] = 2331,
							["Blueberry Dispenser"] = 343,
							["Gummy Beacon"] = 1314,
							Honeystorm = 620,
							["Beesmas Feast"] = 1449,
							["Mega Memory Match"] = 851,
							["Honey Dispenser"] = 957
						},
						["Snow Machine"] = {
							["Extreme Memory Match"] = 1122,
							["Gingerbread House"] = 641,
							["Free Robo Pass Dispenser"] = 1597,
							["Mythic Meteor Shower"] = 1187,
							["Sprout Summoner"] = 734,
							["Free Ant Pass Dispenser"] = 811,
							["Sticker Printer"] = 1489,
							Stockings = 602,
							["Onett's Lid Art"] = 1700,
							["Treat Dispenser"] = 266,
							["Honeyday Candles"] = 871,
							["Beesmas Feast"] = 1144,
							["Strawberry Dispenser"] = 890,
							["Free Royal Jelly Dispenser"] = 1118,
							["Coconut Dispenser"] = 1245,
							["Winter Memory Match"] = 1081,
							["Wealth Clock"] = 694,
							Samovar = 819,
							["Night Memory Match"] = 2107,
							["Blueberry Dispenser"] = 239,
							["Gummy Beacon"] = 1089,
							Honeystorm = 582,
							["Memory Match"] = 300,
							["Mega Memory Match"] = 915,
							["Honey Dispenser"] = 606
						},
						["Honeyday Candles"] = {
							["Extreme Memory Match"] = 484,
							["Gingerbread House"] = 314,
							["Free Robo Pass Dispenser"] = 1078,
							["Mythic Meteor Shower"] = 656,
							["Sprout Summoner"] = 142,
							["Free Ant Pass Dispenser"] = 609,
							["Sticker Printer"] = 970,
							Stockings = 829,
							["Treat Dispenser"] = 839,
							["Memory Match"] = 906,
							["Snow Machine"] = 1102,
							["Free Royal Jelly Dispenser"] = 612,
							["Strawberry Dispenser"] = 78,
							["Onett's Lid Art"] = 1181,
							["Coconut Dispenser"] = 608,
							["Winter Memory Match"] = 864,
							["Wealth Clock"] = 795,
							Samovar = 1467,
							["Night Memory Match"] = 1588,
							["Blueberry Dispenser"] = 890,
							["Gummy Beacon"] = 583,
							Honeystorm = 821,
							["Beesmas Feast"] = 703,
							["Mega Memory Match"] = 705,
							["Honey Dispenser"] = 681
						},
						["Beesmas Feast"] = {
							["Extreme Memory Match"] = 1008,
							["Gingerbread House"] = 359,
							["Free Robo Pass Dispenser"] = 577,
							["Mythic Meteor Shower"] = 1073,
							["Sprout Summoner"] = 531,
							["Free Ant Pass Dispenser"] = 793,
							["Sticker Printer"] = 397,
							Stockings = 921,
							["Onett's Lid Art"] = 680,
							["Treat Dispenser"] = 455,
							["Snow Machine"] = 712,
							["Honeyday Candles"] = 643,
							["Strawberry Dispenser"] = 662,
							["Free Royal Jelly Dispenser"] = 1004,
							["Coconut Dispenser"] = 1132,
							["Winter Memory Match"] = 531,
							["Wealth Clock"] = 1011,
							Samovar = 1064,
							["Night Memory Match"] = 1087,
							["Blueberry Dispenser"] = 612,
							["Gummy Beacon"] = 975,
							Honeystorm = 913,
							["Memory Match"] = 477,
							["Mega Memory Match"] = 397,
							["Honey Dispenser"] = 588
						},
						["Strawberry Dispenser"] = {
							["Extreme Memory Match"] = 437,
							["Gingerbread House"] = 258,
							["Free Robo Pass Dispenser"] = 1013,
							["Mythic Meteor Shower"] = 591,
							["Sprout Summoner"] = 67,
							["Free Ant Pass Dispenser"] = 543,
							["Sticker Printer"] = 905,
							Stockings = 763,
							["Onett's Lid Art"] = 1116,
							["Treat Dispenser"] = 773,
							["Snow Machine"] = 1037,
							["Honeyday Candles"] = 81,
							["Memory Match"] = 841,
							["Free Royal Jelly Dispenser"] = 546,
							["Coconut Dispenser"] = 560,
							["Winter Memory Match"] = 799,
							["Wealth Clock"] = 729,
							Samovar = 1402,
							["Night Memory Match"] = 1522,
							["Blueberry Dispenser"] = 842,
							["Gummy Beacon"] = 517,
							Honeystorm = 756,
							["Beesmas Feast"] = 637,
							["Mega Memory Match"] = 639,
							["Honey Dispenser"] = 615
						},
						["Free Royal Jelly Dispenser"] = {
							["Extreme Memory Match"] = 861,
							["Gingerbread House"] = 493,
							["Free Robo Pass Dispenser"] = 1336,
							["Mythic Meteor Shower"] = 926,
							["Sprout Summoner"] = 528,
							["Free Ant Pass Dispenser"] = 360,
							["Sticker Printer"] = 1228,
							Stockings = 200,
							["Treat Dispenser"] = 543,
							["Memory Match"] = 559,
							["Snow Machine"] = 770,
							["Honeyday Candles"] = 677,
							["Strawberry Dispenser"] = 695,
							["Onett's Lid Art"] = 1439,
							["Coconut Dispenser"] = 984,
							["Winter Memory Match"] = 1133,
							["Wealth Clock"] = 323,
							Samovar = 1184,
							["Night Memory Match"] = 1845,
							["Blueberry Dispenser"] = 387,
							["Gummy Beacon"] = 94,
							Honeystorm = 238,
							["Beesmas Feast"] = 963,
							["Mega Memory Match"] = 974,
							["Honey Dispenser"] = 185
						},
						["Coconut Dispenser"] = {
							["Extreme Memory Match"] = 343,
							["Gingerbread House"] = 472,
							["Free Robo Pass Dispenser"] = 1112,
							["Mythic Meteor Shower"] = 702,
							["Sprout Summoner"] = 397,
							["Free Ant Pass Dispenser"] = 627,
							["Sticker Printer"] = 1004,
							Stockings = 851,
							["Onett's Lid Art"] = 1215,
							["Treat Dispenser"] = 869,
							["Snow Machine"] = 1133,
							["Honeyday Candles"] = 440,
							["Strawberry Dispenser"] = 488,
							["Free Royal Jelly Dispenser"] = 633,
							["Beesmas Feast"] = 740,
							["Winter Memory Match"] = 910,
							["Wealth Clock"] = 818,
							Samovar = 1496,
							["Night Memory Match"] = 1622,
							["Blueberry Dispenser"] = 941,
							["Gummy Beacon"] = 604,
							Honeystorm = 844,
							["Memory Match"] = 937,
							["Mega Memory Match"] = 750,
							["Honey Dispenser"] = 703
						},
						["Winter Memory Match"] = {
							["Extreme Memory Match"] = 1130,
							["Gingerbread House"] = 508,
							["Free Robo Pass Dispenser"] = 1057,
							["Mythic Meteor Shower"] = 1208,
							["Sprout Summoner"] = 606,
							["Free Ant Pass Dispenser"] = 1039,
							["Sticker Printer"] = 877,
							Stockings = 920,
							["Onett's Lid Art"] = 1160,
							["Treat Dispenser"] = 935,
							["Snow Machine"] = 1152,
							["Honeyday Candles"] = 700,
							["Strawberry Dispenser"] = 718,
							["Free Royal Jelly Dispenser"] = 1139,
							["Coconut Dispenser"] = 1253,
							["Beesmas Feast"] = 510,
							["Wealth Clock"] = 1010,
							Samovar = 1544,
							["Night Memory Match"] = 1567,
							["Blueberry Dispenser"] = 1054,
							["Gummy Beacon"] = 1110,
							Honeystorm = 912,
							["Memory Match"] = 956,
							["Mega Memory Match"] = 299,
							["Honey Dispenser"] = 841
						},
						["Wealth Clock"] = {
							["Extreme Memory Match"] = 1053,
							["Gingerbread House"] = 602,
							["Free Robo Pass Dispenser"] = 1527,
							["Mythic Meteor Shower"] = 1118,
							["Sprout Summoner"] = 682,
							["Free Ant Pass Dispenser"] = 720,
							["Sticker Printer"] = 1419,
							Stockings = 119,
							["Onett's Lid Art"] = 1630,
							["Treat Dispenser"] = 595,
							["Snow Machine"] = 664,
							["Honeyday Candles"] = 819,
							["Strawberry Dispenser"] = 838,
							["Free Royal Jelly Dispenser"] = 1048,
							["Coconut Dispenser"] = 1176,
							["Winter Memory Match"] = 1128,
							["Beesmas Feast"] = 1155,
							Samovar = 1236,
							["Night Memory Match"] = 2037,
							["Blueberry Dispenser"] = 247,
							["Gummy Beacon"] = 1020,
							Honeystorm = 114,
							["Memory Match"] = 611,
							["Mega Memory Match"] = 962,
							["Honey Dispenser"] = 515
						},
						Samovar = {
							["Extreme Memory Match"] = 1483,
							["Gingerbread House"] = 1126,
							["Free Robo Pass Dispenser"] = 1957,
							["Mythic Meteor Shower"] = 1548,
							["Sprout Summoner"] = 1134,
							["Free Ant Pass Dispenser"] = 1275,
							["Sticker Printer"] = 1798,
							Stockings = 976,
							["Onett's Lid Art"] = 2060,
							["Treat Dispenser"] = 362,
							["Snow Machine"] = 556,
							["Honeyday Candles"] = 1283,
							["Strawberry Dispenser"] = 1301,
							["Free Royal Jelly Dispenser"] = 1479,
							["Coconut Dispenser"] = 1606,
							["Winter Memory Match"] = 1369,
							["Wealth Clock"] = 1069,
							["Beesmas Feast"] = 1432,
							["Night Memory Match"] = 2467,
							["Blueberry Dispenser"] = 638,
							["Gummy Beacon"] = 1450,
							Honeystorm = 957,
							["Memory Match"] = 430,
							["Mega Memory Match"] = 1203,
							["Honey Dispenser"] = 1093
						},
						["Night Memory Match"] = {
							["Extreme Memory Match"] = 1495,
							["Gingerbread House"] = 845,
							["Free Robo Pass Dispenser"] = 344,
							["Mythic Meteor Shower"] = 1560,
							["Sprout Summoner"] = 1018,
							["Free Ant Pass Dispenser"] = 1269,
							["Sticker Printer"] = 462,
							Stockings = 1101,
							["Onett's Lid Art"] = 387,
							["Treat Dispenser"] = 554,
							["Snow Machine"] = 811,
							["Honeyday Candles"] = 1130,
							["Strawberry Dispenser"] = 1149,
							["Free Royal Jelly Dispenser"] = 1491,
							["Coconut Dispenser"] = 1618,
							["Winter Memory Match"] = 1119,
							["Wealth Clock"] = 1194,
							Samovar = 1134,
							["Beesmas Feast"] = 514,
							["Blueberry Dispenser"] = 889,
							["Gummy Beacon"] = 1462,
							Honeystorm = 1082,
							["Memory Match"] = 576,
							["Mega Memory Match"] = 1015,
							["Honey Dispenser"] = 1064
						},
						["Blueberry Dispenser"] = {
							["Extreme Memory Match"] = 1077,
							["Gingerbread House"] = 602,
							["Free Robo Pass Dispenser"] = 1552,
							["Mythic Meteor Shower"] = 1142,
							["Sprout Summoner"] = 689,
							["Free Ant Pass Dispenser"] = 766,
							["Sticker Printer"] = 1444,
							Stockings = 557,
							["Onett's Lid Art"] = 1655,
							["Treat Dispenser"] = 521,
							["Snow Machine"] = 585,
							["Honeyday Candles"] = 826,
							["Strawberry Dispenser"] = 845,
							["Free Royal Jelly Dispenser"] = 1073,
							["Coconut Dispenser"] = 1200,
							["Winter Memory Match"] = 1098,
							["Wealth Clock"] = 649,
							Samovar = 1088,
							["Night Memory Match"] = 2062,
							["Beesmas Feast"] = 1180,
							["Gummy Beacon"] = 1044,
							Honeystorm = 537,
							["Memory Match"] = 552,
							["Mega Memory Match"] = 932,
							["Honey Dispenser"] = 561
						},
						["Gummy Beacon"] = {
							["Extreme Memory Match"] = 786,
							["Gingerbread House"] = 410,
							["Free Robo Pass Dispenser"] = 1260,
							["Mythic Meteor Shower"] = 851,
							["Sprout Summoner"] = 440,
							["Free Ant Pass Dispenser"] = 330,
							["Sticker Printer"] = 1152,
							Stockings = 194,
							["Onett's Lid Art"] = 1363,
							["Treat Dispenser"] = 470,
							["Snow Machine"] = 721,
							["Honeyday Candles"] = 589,
							["Strawberry Dispenser"] = 608,
							["Free Royal Jelly Dispenser"] = 96,
							["Coconut Dispenser"] = 909,
							["Winter Memory Match"] = 1058,
							["Wealth Clock"] = 317,
							Samovar = 1112,
							["Night Memory Match"] = 1770,
							["Blueberry Dispenser"] = 354,
							["Beesmas Feast"] = 888,
							Honeystorm = 220,
							["Memory Match"] = 486,
							["Mega Memory Match"] = 899,
							["Honey Dispenser"] = 111
						},
						Honeystorm = {
							["Extreme Memory Match"] = 963,
							["Gingerbread House"] = 492,
							["Free Robo Pass Dispenser"] = 1437,
							["Mythic Meteor Shower"] = 1028,
							["Sprout Summoner"] = 574,
							["Free Ant Pass Dispenser"] = 630,
							["Sticker Printer"] = 1329,
							Stockings = 73,
							["Onett's Lid Art"] = 1540,
							["Treat Dispenser"] = 481,
							["Snow Machine"] = 564,
							["Beesmas Feast"] = 1065,
							["Strawberry Dispenser"] = 730,
							["Free Royal Jelly Dispenser"] = 959,
							["Coconut Dispenser"] = 1086,
							["Winter Memory Match"] = 1235,
							["Wealth Clock"] = 124,
							Samovar = 1122,
							["Night Memory Match"] = 1947,
							["Blueberry Dispenser"] = 154,
							["Gummy Beacon"] = 930,
							["Honeyday Candles"] = 712,
							["Memory Match"] = 497,
							["Mega Memory Match"] = 852,
							["Honey Dispenser"] = 425
						},
						["Memory Match"] = {
							["Extreme Memory Match"] = 1415,
							["Gingerbread House"] = 534,
							["Free Robo Pass Dispenser"] = 1889,
							["Mythic Meteor Shower"] = 1480,
							["Sprout Summoner"] = 642,
							["Free Ant Pass Dispenser"] = 789,
							["Sticker Printer"] = 1404,
							Stockings = 606,
							["Onett's Lid Art"] = 1992,
							["Treat Dispenser"] = 72,
							["Snow Machine"] = 301,
							["Honeyday Candles"] = 780,
							["Strawberry Dispenser"] = 798,
							["Free Royal Jelly Dispenser"] = 1410,
							["Coconut Dispenser"] = 1538,
							["Winter Memory Match"] = 974,
							["Wealth Clock"] = 698,
							Samovar = 713,
							["Night Memory Match"] = 2399,
							["Blueberry Dispenser"] = 354,
							["Gummy Beacon"] = 1382,
							Honeystorm = 586,
							["Beesmas Feast"] = 1037,
							["Mega Memory Match"] = 808,
							["Honey Dispenser"] = 584
						},
						["Mega Memory Match"] = {
							["Extreme Memory Match"] = 983,
							["Gingerbread House"] = 406,
							["Free Robo Pass Dispenser"] = 1091,
							["Mythic Meteor Shower"] = 1062,
							["Sprout Summoner"] = 460,
							["Free Ant Pass Dispenser"] = 1317,
							["Sticker Printer"] = 911,
							Stockings = 794,
							["Onett's Lid Art"] = 1194,
							["Snow Machine"] = 1322,
							["Honeyday Candles"] = 553,
							["Beesmas Feast"] = 544,
							["Strawberry Dispenser"] = 571,
							["Free Royal Jelly Dispenser"] = 993,
							["Coconut Dispenser"] = 1106,
							["Winter Memory Match"] = 317,
							["Wealth Clock"] = 884,
							Samovar = 1855,
							["Night Memory Match"] = 1601,
							["Blueberry Dispenser"] = 927,
							["Gummy Beacon"] = 964,
							Honeystorm = 786,
							["Memory Match"] = 1288,
							["Treat Dispenser"] = 1257,
							["Honey Dispenser"] = 1112
						},
						["Honey Dispenser"] = {
							["Extreme Memory Match"] = 703,
							["Gingerbread House"] = 358,
							["Free Robo Pass Dispenser"] = 1178,
							["Mythic Meteor Shower"] = 768,
							["Sprout Summoner"] = 387,
							["Free Ant Pass Dispenser"] = 246,
							["Sticker Printer"] = 1070,
							Stockings = 432,
							["Treat Dispenser"] = 587,
							["Snow Machine"] = 837,
							["Honeyday Candles"] = 536,
							["Beesmas Feast"] = 806,
							["Strawberry Dispenser"] = 555,
							["Free Royal Jelly Dispenser"] = 699,
							["Coconut Dispenser"] = 827,
							["Winter Memory Match"] = 976,
							["Wealth Clock"] = 526,
							Samovar = 1562,
							["Night Memory Match"] = 1688,
							["Blueberry Dispenser"] = 551,
							["Gummy Beacon"] = 670,
							Honeystorm = 424,
							["Memory Match"] = 602,
							["Mega Memory Match"] = 816,
							["Onett's Lid Art"] = 1281
						}
					},
					Cannon = {
						["Extreme Memory Match"] = {
							["Blueberry Dispenser"] = 999,
							["Gingerbread House"] = 563,
							["Free Robo Pass Dispenser"] = 1183,
							["Mythic Meteor Shower"] = 763,
							["Sprout Summoner"] = 447,
							["Free Ant Pass Dispenser"] = 701,
							["Sticker Printer"] = 1075,
							Stockings = 927,
							["Onett's Lid Art"] = 1286,
							["Treat Dispenser"] = 942,
							["Snow Machine"] = 1205,
							["Honeyday Candles"] = 336,
							["Strawberry Dispenser"] = 383,
							["Free Royal Jelly Dispenser"] = 709,
							["Coconut Dispenser"] = 276,
							["Winter Memory Match"] = 972,
							["Wealth Clock"] = 893,
							Samovar = 1569,
							["Night Memory Match"] = 1693,
							["Beesmas Feast"] = 809,
							["Gummy Beacon"] = 680,
							Honeystorm = 919,
							["Memory Match"] = 1010,
							["Mega Memory Match"] = 812,
							["Honey Dispenser"] = 601
						},
						["Glue Dispenser"] = {},
						["Gingerbread House"] = {
							["Extreme Memory Match"] = 683,
							["Free Robo Pass Dispenser"] = 1158,
							["Mythic Meteor Shower"] = 748,
							["Sprout Summoner"] = 660,
							["Free Ant Pass Dispenser"] = 673,
							["Sticker Printer"] = 1050,
							Stockings = 897,
							["Onett's Lid Art"] = 1261,
							["Treat Dispenser"] = 915,
							["Snow Machine"] = 1178,
							["Honeyday Candles"] = 754,
							["Strawberry Dispenser"] = 772,
							["Memory Match"] = 983,
							["Free Royal Jelly Dispenser"] = 679,
							["Coconut Dispenser"] = 806,
							["Winter Memory Match"] = 955,
							["Wealth Clock"] = 864,
							Samovar = 1541,
							["Night Memory Match"] = 1668,
							["Blueberry Dispenser"] = 898,
							["Gummy Beacon"] = 650,
							Honeystorm = 890,
							["Beesmas Feast"] = 786,
							["Mega Memory Match"] = 796,
							["Honey Dispenser"] = 363
						},
						["Free Robo Pass Dispenser"] = {
							["Extreme Memory Match"] = 1393,
							["Gingerbread House"] = 743,
							["Treat Dispenser"] = 457,
							["Mythic Meteor Shower"] = 1458,
							["Sprout Summoner"] = 1199,
							["Free Ant Pass Dispenser"] = 1194,
							["Sticker Printer"] = 365,
							Stockings = 1066,
							["Onett's Lid Art"] = 346,
							["Memory Match"] = 479,
							["Snow Machine"] = 714,
							["Honeyday Candles"] = 1292,
							["Strawberry Dispenser"] = 1311,
							["Free Royal Jelly Dispenser"] = 1389,
							["Coconut Dispenser"] = 1516,
							["Winter Memory Match"] = 1017,
							["Wealth Clock"] = 1156,
							Samovar = 1036,
							["Night Memory Match"] = 758,
							["Blueberry Dispenser"] = 792,
							["Gummy Beacon"] = 1360,
							Honeystorm = 1051,
							["Beesmas Feast"] = 412,
							["Mega Memory Match"] = 912,
							["Honey Dispenser"] = 964
						},
						["Mythic Meteor Shower"] = {
							["Extreme Memory Match"] = 889,
							["Gingerbread House"] = 380,
							["Free Robo Pass Dispenser"] = 1378,
							["Snow Machine"] = 1398,
							["Sprout Summoner"] = 366,
							["Free Ant Pass Dispenser"] = 892,
							["Sticker Printer"] = 1270,
							Stockings = 877,
							["Onett's Lid Art"] = 1481,
							["Treat Dispenser"] = 1135,
							["Honeyday Candles"] = 459,
							["Beesmas Feast"] = 647,
							["Strawberry Dispenser"] = 478,
							["Free Royal Jelly Dispenser"] = 899,
							["Coconut Dispenser"] = 1012,
							["Winter Memory Match"] = 397,
							["Wealth Clock"] = 967,
							Samovar = 1761,
							["Night Memory Match"] = 1887,
							["Blueberry Dispenser"] = 1010,
							["Gummy Beacon"] = 870,
							Honeystorm = 869,
							["Memory Match"] = 1202,
							["Mega Memory Match"] = 281,
							["Honey Dispenser"] = 666
						},
						["Sprout Summoner"] = {
							["Extreme Memory Match"] = 552,
							["Gingerbread House"] = 202,
							["Free Robo Pass Dispenser"] = 1027,
							["Mythic Meteor Shower"] = 617,
							["Free Ant Pass Dispenser"] = 542,
							["Sticker Printer"] = 919,
							Stockings = 766,
							["Onett's Lid Art"] = 1130,
							["Treat Dispenser"] = 784,
							["Snow Machine"] = 1048,
							["Honeyday Candles"] = 207,
							["Beesmas Feast"] = 655,
							["Strawberry Dispenser"] = 225,
							["Free Royal Jelly Dispenser"] = 548,
							["Coconut Dispenser"] = 675,
							["Winter Memory Match"] = 824,
							["Wealth Clock"] = 733,
							Samovar = 1410,
							["Night Memory Match"] = 1537,
							["Blueberry Dispenser"] = 767,
							["Gummy Beacon"] = 519,
							Honeystorm = 759,
							["Memory Match"] = 852,
							["Mega Memory Match"] = 665,
							["Honey Dispenser"] = 618
						},
						["Free Ant Pass Dispenser"] = {
							["Extreme Memory Match"] = 882,
							["Gingerbread House"] = 563,
							["Free Robo Pass Dispenser"] = 1357,
							["Mythic Meteor Shower"] = 947,
							["Sprout Summoner"] = 859,
							["Sticker Printer"] = 1249,
							Stockings = 665,
							["Onett's Lid Art"] = 1460,
							["Treat Dispenser"] = 1114,
							["Snow Machine"] = 1378,
							["Beesmas Feast"] = 985,
							["Honeyday Candles"] = 987,
							["Strawberry Dispenser"] = 971,
							["Free Royal Jelly Dispenser"] = 878,
							["Coconut Dispenser"] = 1005,
							["Winter Memory Match"] = 1154,
							["Wealth Clock"] = 755,
							Samovar = 1740,
							["Night Memory Match"] = 1867,
							["Blueberry Dispenser"] = 766,
							["Gummy Beacon"] = 849,
							Honeystorm = 649,
							["Memory Match"] = 848,
							["Mega Memory Match"] = 995,
							["Honey Dispenser"] = 253
						},
						["Sticker Printer"] = {
							["Extreme Memory Match"] = 1414,
							["Gingerbread House"] = 697,
							["Free Robo Pass Dispenser"] = 377,
							["Mythic Meteor Shower"] = 1479,
							["Sprout Summoner"] = 997,
							["Free Ant Pass Dispenser"] = 1232,
							Stockings = 853,
							["Onett's Lid Art"] = 480,
							["Treat Dispenser"] = 175,
							["Snow Machine"] = 403,
							["Beesmas Feast"] = 412,
							["Honeyday Candles"] = 1090,
							["Strawberry Dispenser"] = 1108,
							["Free Royal Jelly Dispenser"] = 1410,
							["Coconut Dispenser"] = 1538,
							["Winter Memory Match"] = 910,
							["Wealth Clock"] = 943,
							Samovar = 675,
							["Night Memory Match"] = 886,
							["Blueberry Dispenser"] = 484,
							["Gummy Beacon"] = 1381,
							Honeystorm = 838,
							["Memory Match"] = 197,
							["Mega Memory Match"] = 772,
							["Honey Dispenser"] = 1024
						},
						Stockings = {
							["Extreme Memory Match"] = 936,
							["Gingerbread House"] = 515,
							["Free Robo Pass Dispenser"] = 1411,
							["Mythic Meteor Shower"] = 1001,
							["Sprout Summoner"] = 913,
							["Free Ant Pass Dispenser"] = 629,
							["Sticker Printer"] = 1303,
							["Onett's Lid Art"] = 1514,
							["Treat Dispenser"] = 508,
							["Snow Machine"] = 759,
							["Beesmas Feast"] = 1039,
							["Honeyday Candles"] = 1041,
							["Strawberry Dispenser"] = 1088,
							["Free Royal Jelly Dispenser"] = 932,
							["Coconut Dispenser"] = 1059,
							["Winter Memory Match"] = 1208,
							["Wealth Clock"] = 150,
							Samovar = 1150,
							["Night Memory Match"] = 1921,
							["Blueberry Dispenser"] = 224,
							["Gummy Beacon"] = 903,
							Honeystorm = 75,
							["Memory Match"] = 524,
							["Mega Memory Match"] = 931,
							["Honey Dispenser"] = 398
						},
						["Onett's Lid Art"] = {
							["Extreme Memory Match"] = 1494,
							["Gingerbread House"] = 844,
							["Free Robo Pass Dispenser"] = 341,
							["Mythic Meteor Shower"] = 1559,
							["Sprout Summoner"] = 1132,
							["Free Ant Pass Dispenser"] = 1295,
							["Sticker Printer"] = 463,
							Stockings = 1167,
							["Treat Dispenser"] = 555,
							["Memory Match"] = 577,
							["Snow Machine"] = 812,
							["Honeyday Candles"] = 1225,
							["Strawberry Dispenser"] = 1244,
							["Free Royal Jelly Dispenser"] = 1490,
							["Coconut Dispenser"] = 1617,
							["Winter Memory Match"] = 1001,
							["Wealth Clock"] = 1257,
							Samovar = 1134,
							["Night Memory Match"] = 543,
							["Blueberry Dispenser"] = 890,
							["Gummy Beacon"] = 1461,
							Honeystorm = 1152,
							["Beesmas Feast"] = 513,
							["Mega Memory Match"] = 881,
							["Honey Dispenser"] = 1065
						},
						["Treat Dispenser"] = {
							["Extreme Memory Match"] = 1347,
							["Gingerbread House"] = 577,
							["Free Robo Pass Dispenser"] = 1822,
							["Mythic Meteor Shower"] = 1412,
							["Sprout Summoner"] = 1076,
							["Free Ant Pass Dispenser"] = 1165,
							["Sticker Printer"] = 1447,
							Stockings = 705,
							["Onett's Lid Art"] = 1925,
							["Memory Match"] = 69,
							["Snow Machine"] = 266,
							["Honeyday Candles"] = 1451,
							["Strawberry Dispenser"] = 1499,
							["Free Royal Jelly Dispenser"] = 1343,
							["Coconut Dispenser"] = 1470,
							["Winter Memory Match"] = 1017,
							["Wealth Clock"] = 795,
							Samovar = 646,
							["Night Memory Match"] = 2331,
							["Blueberry Dispenser"] = 343,
							["Gummy Beacon"] = 1314,
							Honeystorm = 689,
							["Beesmas Feast"] = 1449,
							["Mega Memory Match"] = 851,
							["Honey Dispenser"] = 957
						},
						["Snow Machine"] = {
							["Extreme Memory Match"] = 1122,
							["Gingerbread House"] = 641,
							["Free Robo Pass Dispenser"] = 1597,
							["Mythic Meteor Shower"] = 1187,
							["Sprout Summoner"] = 1140,
							["Free Ant Pass Dispenser"] = 837,
							["Sticker Printer"] = 1489,
							Stockings = 667,
							["Onett's Lid Art"] = 1700,
							["Treat Dispenser"] = 266,
							["Honeyday Candles"] = 1227,
							["Beesmas Feast"] = 1144,
							["Strawberry Dispenser"] = 1251,
							["Free Royal Jelly Dispenser"] = 1118,
							["Coconut Dispenser"] = 1245,
							["Winter Memory Match"] = 1081,
							["Wealth Clock"] = 757,
							Samovar = 819,
							["Night Memory Match"] = 2107,
							["Blueberry Dispenser"] = 239,
							["Gummy Beacon"] = 1089,
							Honeystorm = 652,
							["Memory Match"] = 300,
							["Mega Memory Match"] = 915,
							["Honey Dispenser"] = 606
						},
						["Honeyday Candles"] = {
							["Extreme Memory Match"] = 484,
							["Gingerbread House"] = 314,
							["Free Robo Pass Dispenser"] = 1078,
							["Mythic Meteor Shower"] = 656,
							["Sprout Summoner"] = 142,
							["Free Ant Pass Dispenser"] = 609,
							["Sticker Printer"] = 970,
							Stockings = 829,
							["Treat Dispenser"] = 839,
							["Memory Match"] = 906,
							["Snow Machine"] = 1102,
							["Free Royal Jelly Dispenser"] = 612,
							["Strawberry Dispenser"] = 78,
							["Onett's Lid Art"] = 1181,
							["Coconut Dispenser"] = 608,
							["Winter Memory Match"] = 864,
							["Wealth Clock"] = 795,
							Samovar = 1467,
							["Night Memory Match"] = 1588,
							["Blueberry Dispenser"] = 890,
							["Gummy Beacon"] = 583,
							Honeystorm = 821,
							["Beesmas Feast"] = 703,
							["Mega Memory Match"] = 705,
							["Honey Dispenser"] = 681
						},
						["Beesmas Feast"] = {
							["Extreme Memory Match"] = 1008,
							["Gingerbread House"] = 359,
							["Free Robo Pass Dispenser"] = 577,
							["Mythic Meteor Shower"] = 1073,
							["Sprout Summoner"] = 621,
							["Free Ant Pass Dispenser"] = 819,
							["Sticker Printer"] = 397,
							Stockings = 921,
							["Onett's Lid Art"] = 680,
							["Treat Dispenser"] = 455,
							["Snow Machine"] = 712,
							["Honeyday Candles"] = 715,
							["Strawberry Dispenser"] = 733,
							["Free Royal Jelly Dispenser"] = 1004,
							["Coconut Dispenser"] = 1132,
							["Winter Memory Match"] = 531,
							["Wealth Clock"] = 1011,
							Samovar = 1064,
							["Night Memory Match"] = 1087,
							["Blueberry Dispenser"] = 612,
							["Gummy Beacon"] = 975,
							Honeystorm = 913,
							["Memory Match"] = 477,
							["Mega Memory Match"] = 397,
							["Honey Dispenser"] = 588
						},
						["Strawberry Dispenser"] = {
							["Extreme Memory Match"] = 437,
							["Gingerbread House"] = 258,
							["Free Robo Pass Dispenser"] = 1013,
							["Mythic Meteor Shower"] = 591,
							["Sprout Summoner"] = 67,
							["Free Ant Pass Dispenser"] = 543,
							["Sticker Printer"] = 905,
							Stockings = 763,
							["Onett's Lid Art"] = 1116,
							["Treat Dispenser"] = 773,
							["Snow Machine"] = 1037,
							["Honeyday Candles"] = 81,
							["Memory Match"] = 841,
							["Free Royal Jelly Dispenser"] = 546,
							["Coconut Dispenser"] = 560,
							["Winter Memory Match"] = 799,
							["Wealth Clock"] = 729,
							Samovar = 1402,
							["Night Memory Match"] = 1522,
							["Blueberry Dispenser"] = 842,
							["Gummy Beacon"] = 517,
							Honeystorm = 756,
							["Beesmas Feast"] = 637,
							["Mega Memory Match"] = 639,
							["Honey Dispenser"] = 615
						},
						["Free Royal Jelly Dispenser"] = {
							["Extreme Memory Match"] = 861,
							["Gingerbread House"] = 493,
							["Free Robo Pass Dispenser"] = 1336,
							["Mythic Meteor Shower"] = 926,
							["Sprout Summoner"] = 838,
							["Free Ant Pass Dispenser"] = 402,
							["Sticker Printer"] = 1228,
							Stockings = 200,
							["Treat Dispenser"] = 543,
							["Memory Match"] = 559,
							["Snow Machine"] = 794,
							["Honeyday Candles"] = 931,
							["Strawberry Dispenser"] = 950,
							["Onett's Lid Art"] = 1439,
							["Coconut Dispenser"] = 984,
							["Winter Memory Match"] = 1133,
							["Wealth Clock"] = 323,
							Samovar = 1184,
							["Night Memory Match"] = 1845,
							["Blueberry Dispenser"] = 387,
							["Gummy Beacon"] = 94,
							Honeystorm = 238,
							["Beesmas Feast"] = 963,
							["Mega Memory Match"] = 974,
							["Honey Dispenser"] = 185
						},
						["Coconut Dispenser"] = {
							["Extreme Memory Match"] = 343,
							["Gingerbread House"] = 472,
							["Free Robo Pass Dispenser"] = 1112,
							["Mythic Meteor Shower"] = 702,
							["Sprout Summoner"] = 551,
							["Free Ant Pass Dispenser"] = 627,
							["Sticker Printer"] = 1004,
							Stockings = 851,
							["Onett's Lid Art"] = 1215,
							["Treat Dispenser"] = 869,
							["Snow Machine"] = 1133,
							["Honeyday Candles"] = 440,
							["Strawberry Dispenser"] = 488,
							["Free Royal Jelly Dispenser"] = 633,
							["Beesmas Feast"] = 740,
							["Winter Memory Match"] = 910,
							["Wealth Clock"] = 818,
							Samovar = 1496,
							["Night Memory Match"] = 1622,
							["Blueberry Dispenser"] = 941,
							["Gummy Beacon"] = 604,
							Honeystorm = 844,
							["Memory Match"] = 937,
							["Mega Memory Match"] = 750,
							["Honey Dispenser"] = 703
						},
						["Winter Memory Match"] = {
							["Extreme Memory Match"] = 1130,
							["Gingerbread House"] = 508,
							["Free Robo Pass Dispenser"] = 1057,
							["Mythic Meteor Shower"] = 1208,
							["Sprout Summoner"] = 606,
							["Free Ant Pass Dispenser"] = 1064,
							["Sticker Printer"] = 877,
							Stockings = 920,
							["Onett's Lid Art"] = 1160,
							["Treat Dispenser"] = 935,
							["Snow Machine"] = 1152,
							["Honeyday Candles"] = 700,
							["Strawberry Dispenser"] = 718,
							["Free Royal Jelly Dispenser"] = 1139,
							["Coconut Dispenser"] = 1253,
							["Beesmas Feast"] = 510,
							["Wealth Clock"] = 1010,
							Samovar = 1544,
							["Night Memory Match"] = 1567,
							["Blueberry Dispenser"] = 1054,
							["Gummy Beacon"] = 1110,
							Honeystorm = 912,
							["Memory Match"] = 956,
							["Mega Memory Match"] = 299,
							["Honey Dispenser"] = 841
						},
						["Wealth Clock"] = {
							["Extreme Memory Match"] = 1053,
							["Gingerbread House"] = 602,
							["Free Robo Pass Dispenser"] = 1527,
							["Mythic Meteor Shower"] = 1118,
							["Sprout Summoner"] = 1030,
							["Free Ant Pass Dispenser"] = 746,
							["Sticker Printer"] = 1419,
							Stockings = 119,
							["Onett's Lid Art"] = 1630,
							["Treat Dispenser"] = 595,
							["Snow Machine"] = 846,
							["Honeyday Candles"] = 1157,
							["Strawberry Dispenser"] = 1205,
							["Free Royal Jelly Dispenser"] = 1048,
							["Coconut Dispenser"] = 1176,
							["Winter Memory Match"] = 1325,
							["Beesmas Feast"] = 1155,
							Samovar = 1236,
							["Night Memory Match"] = 2037,
							["Blueberry Dispenser"] = 247,
							["Gummy Beacon"] = 1020,
							Honeystorm = 114,
							["Memory Match"] = 611,
							["Mega Memory Match"] = 1018,
							["Honey Dispenser"] = 515
						},
						Samovar = {
							["Extreme Memory Match"] = 1483,
							["Gingerbread House"] = 1126,
							["Free Robo Pass Dispenser"] = 1957,
							["Mythic Meteor Shower"] = 1548,
							["Sprout Summoner"] = 1427,
							["Free Ant Pass Dispenser"] = 1300,
							["Sticker Printer"] = 1798,
							Stockings = 1042,
							["Onett's Lid Art"] = 2060,
							["Treat Dispenser"] = 362,
							["Snow Machine"] = 556,
							["Honeyday Candles"] = 1587,
							["Strawberry Dispenser"] = 1635,
							["Free Royal Jelly Dispenser"] = 1479,
							["Coconut Dispenser"] = 1606,
							["Winter Memory Match"] = 1369,
							["Wealth Clock"] = 1132,
							["Beesmas Feast"] = 1432,
							["Night Memory Match"] = 2467,
							["Blueberry Dispenser"] = 638,
							["Gummy Beacon"] = 1450,
							Honeystorm = 1026,
							["Memory Match"] = 430,
							["Mega Memory Match"] = 1203,
							["Honey Dispenser"] = 1093
						},
						["Night Memory Match"] = {
							["Extreme Memory Match"] = 1495,
							["Gingerbread House"] = 845,
							["Free Robo Pass Dispenser"] = 344,
							["Mythic Meteor Shower"] = 1560,
							["Sprout Summoner"] = 1133,
							["Free Ant Pass Dispenser"] = 1294,
							["Sticker Printer"] = 462,
							Stockings = 1167,
							["Onett's Lid Art"] = 387,
							["Treat Dispenser"] = 554,
							["Snow Machine"] = 811,
							["Honeyday Candles"] = 1227,
							["Strawberry Dispenser"] = 1245,
							["Free Royal Jelly Dispenser"] = 1491,
							["Coconut Dispenser"] = 1618,
							["Winter Memory Match"] = 1119,
							["Wealth Clock"] = 1257,
							Samovar = 1134,
							["Beesmas Feast"] = 514,
							["Blueberry Dispenser"] = 889,
							["Gummy Beacon"] = 1462,
							Honeystorm = 1151,
							["Memory Match"] = 576,
							["Mega Memory Match"] = 1015,
							["Honey Dispenser"] = 1064
						},
						["Blueberry Dispenser"] = {
							["Extreme Memory Match"] = 1077,
							["Gingerbread House"] = 602,
							["Free Robo Pass Dispenser"] = 1552,
							["Mythic Meteor Shower"] = 1142,
							["Sprout Summoner"] = 1054,
							["Free Ant Pass Dispenser"] = 792,
							["Sticker Printer"] = 1444,
							Stockings = 622,
							["Onett's Lid Art"] = 1655,
							["Treat Dispenser"] = 790,
							["Snow Machine"] = 1027,
							["Honeyday Candles"] = 1182,
							["Strawberry Dispenser"] = 1229,
							["Free Royal Jelly Dispenser"] = 1073,
							["Coconut Dispenser"] = 1200,
							["Winter Memory Match"] = 1349,
							["Wealth Clock"] = 712,
							Samovar = 1431,
							["Night Memory Match"] = 2062,
							["Beesmas Feast"] = 1180,
							["Gummy Beacon"] = 1044,
							Honeystorm = 606,
							["Memory Match"] = 805,
							["Mega Memory Match"] = 1017,
							["Honey Dispenser"] = 561
						},
						["Gummy Beacon"] = {
							["Extreme Memory Match"] = 786,
							["Gingerbread House"] = 410,
							["Free Robo Pass Dispenser"] = 1260,
							["Mythic Meteor Shower"] = 851,
							["Sprout Summoner"] = 763,
							["Free Ant Pass Dispenser"] = 366,
							["Sticker Printer"] = 1152,
							Stockings = 194,
							["Onett's Lid Art"] = 1363,
							["Treat Dispenser"] = 470,
							["Snow Machine"] = 721,
							["Honeyday Candles"] = 856,
							["Strawberry Dispenser"] = 874,
							["Free Royal Jelly Dispenser"] = 96,
							["Coconut Dispenser"] = 909,
							["Winter Memory Match"] = 1058,
							["Wealth Clock"] = 317,
							Samovar = 1112,
							["Night Memory Match"] = 1770,
							["Blueberry Dispenser"] = 354,
							["Beesmas Feast"] = 888,
							Honeystorm = 220,
							["Memory Match"] = 486,
							["Mega Memory Match"] = 899,
							["Honey Dispenser"] = 111
						},
						Honeystorm = {
							["Extreme Memory Match"] = 963,
							["Gingerbread House"] = 492,
							["Free Robo Pass Dispenser"] = 1437,
							["Mythic Meteor Shower"] = 1028,
							["Sprout Summoner"] = 940,
							["Free Ant Pass Dispenser"] = 656,
							["Sticker Printer"] = 1329,
							Stockings = 73,
							["Onett's Lid Art"] = 1540,
							["Treat Dispenser"] = 481,
							["Snow Machine"] = 732,
							["Beesmas Feast"] = 1065,
							["Strawberry Dispenser"] = 1115,
							["Free Royal Jelly Dispenser"] = 959,
							["Coconut Dispenser"] = 1086,
							["Winter Memory Match"] = 1235,
							["Wealth Clock"] = 124,
							Samovar = 1122,
							["Night Memory Match"] = 1947,
							["Blueberry Dispenser"] = 154,
							["Gummy Beacon"] = 930,
							["Honeyday Candles"] = 1067,
							["Memory Match"] = 497,
							["Mega Memory Match"] = 908,
							["Honey Dispenser"] = 425
						},
						["Memory Match"] = {
							["Extreme Memory Match"] = 1415,
							["Gingerbread House"] = 534,
							["Free Robo Pass Dispenser"] = 1889,
							["Mythic Meteor Shower"] = 1480,
							["Sprout Summoner"] = 1033,
							["Free Ant Pass Dispenser"] = 814,
							["Sticker Printer"] = 1404,
							Stockings = 671,
							["Onett's Lid Art"] = 1992,
							["Treat Dispenser"] = 72,
							["Snow Machine"] = 301,
							["Honeyday Candles"] = 1126,
							["Strawberry Dispenser"] = 1145,
							["Free Royal Jelly Dispenser"] = 1410,
							["Coconut Dispenser"] = 1538,
							["Winter Memory Match"] = 974,
							["Wealth Clock"] = 761,
							Samovar = 713,
							["Night Memory Match"] = 2399,
							["Blueberry Dispenser"] = 354,
							["Gummy Beacon"] = 1382,
							Honeystorm = 656,
							["Beesmas Feast"] = 1037,
							["Mega Memory Match"] = 808,
							["Honey Dispenser"] = 584
						},
						["Mega Memory Match"] = {
							["Extreme Memory Match"] = 983,
							["Gingerbread House"] = 406,
							["Free Robo Pass Dispenser"] = 1091,
							["Mythic Meteor Shower"] = 1062,
							["Sprout Summoner"] = 460,
							["Free Ant Pass Dispenser"] = 1342,
							["Sticker Printer"] = 911,
							Stockings = 794,
							["Onett's Lid Art"] = 1194,
							["Snow Machine"] = 1053,
							["Honeyday Candles"] = 553,
							["Beesmas Feast"] = 544,
							["Strawberry Dispenser"] = 571,
							["Free Royal Jelly Dispenser"] = 993,
							["Coconut Dispenser"] = 1106,
							["Winter Memory Match"] = 317,
							["Wealth Clock"] = 884,
							Samovar = 1855,
							["Night Memory Match"] = 1601,
							["Blueberry Dispenser"] = 927,
							["Gummy Beacon"] = 964,
							Honeystorm = 786,
							["Memory Match"] = 1205,
							["Treat Dispenser"] = 1189,
							["Honey Dispenser"] = 1112
						},
						["Honey Dispenser"] = {
							["Extreme Memory Match"] = 703,
							["Gingerbread House"] = 358,
							["Free Robo Pass Dispenser"] = 1178,
							["Mythic Meteor Shower"] = 768,
							["Sprout Summoner"] = 680,
							["Free Ant Pass Dispenser"] = 279,
							["Sticker Printer"] = 1070,
							Stockings = 452,
							["Treat Dispenser"] = 620,
							["Snow Machine"] = 871,
							["Honeyday Candles"] = 774,
							["Beesmas Feast"] = 806,
							["Strawberry Dispenser"] = 792,
							["Free Royal Jelly Dispenser"] = 699,
							["Coconut Dispenser"] = 827,
							["Winter Memory Match"] = 976,
							["Wealth Clock"] = 884,
							Samovar = 1562,
							["Night Memory Match"] = 1688,
							["Blueberry Dispenser"] = 553,
							["Gummy Beacon"] = 670,
							Honeystorm = 437,
							["Memory Match"] = 636,
							["Mega Memory Match"] = 816,
							["Onett's Lid Art"] = 1281
						}
					},
					Default = {
						["Extreme Memory Match"] = {
							["Blueberry Dispenser"] = 967,
							["Gingerbread House"] = 563,
							["Honeyday Candles"] = 336,
							["Snow Machine"] = 1280,
							["Sprout Summoner"] = 447,
							["Free Ant Pass Dispenser"] = 798,
							["Sticker Printer"] = 1587,
							Stockings = 888,
							["Treat Dispenser"] = 1216,
							["Strawberry Dispenser"] = 383,
							["Onett's Lid Art"] = 1870,
							["Coconut Dispenser"] = 276,
							["Winter Memory Match"] = 1026,
							["Wealth Clock"] = 978,
							Samovar = 1783,
							["Night Memory Match"] = 2277,
							["Memory Match"] = 1247,
							["Beesmas Feast"] = 1220,
							Honeystorm = 872,
							["Free Robo Pass Dispenser"] = 1767,
							["Mega Memory Match"] = 856,
							["Honey Dispenser"] = 601
						},
						["Glue Dispenser"] = {},
						["Gingerbread House"] = {
							["Extreme Memory Match"] = 683,
							["Honeyday Candles"] = 788,
							["Snow Machine"] = 905,
							["Sprout Summoner"] = 899,
							["Free Ant Pass Dispenser"] = 583,
							["Sticker Printer"] = 1483,
							Stockings = 560,
							["Treat Dispenser"] = 841,
							["Beesmas Feast"] = 1120,
							["Memory Match"] = 872,
							["Onett's Lid Art"] = 1770,
							["Coconut Dispenser"] = 806,
							["Winter Memory Match"] = 1057,
							["Wealth Clock"] = 651,
							Samovar = 1408,
							["Night Memory Match"] = 2177,
							["Strawberry Dispenser"] = 835,
							["Blueberry Dispenser"] = 595,
							Honeystorm = 545,
							["Free Robo Pass Dispenser"] = 1667,
							["Mega Memory Match"] = 891,
							["Honey Dispenser"] = 360
						},
						["Free Robo Pass Dispenser"] = {
							["Extreme Memory Match"] = 1393,
							["Gingerbread House"] = 743,
							["Treat Dispenser"] = 457,
							["Snow Machine"] = 714,
							["Sprout Summoner"] = 1031,
							["Free Ant Pass Dispenser"] = 1194,
							["Sticker Printer"] = 365,
							Stockings = 1066,
							["Memory Match"] = 479,
							["Strawberry Dispenser"] = 1142,
							["Onett's Lid Art"] = 346,
							["Coconut Dispenser"] = 1516,
							["Winter Memory Match"] = 900,
							["Wealth Clock"] = 1156,
							Samovar = 1036,
							["Night Memory Match"] = 758,
							["Beesmas Feast"] = 412,
							["Blueberry Dispenser"] = 792,
							Honeystorm = 1051,
							["Honeyday Candles"] = 1124,
							["Mega Memory Match"] = 780,
							["Honey Dispenser"] = 964
						},
						["Mythic Meteor Shower"] = {
							["Extreme Memory Match"] = 890,
							["Gingerbread House"] = 380,
							["Free Robo Pass Dispenser"] = 1195,
							["Snow Machine"] = 1133,
							["Sprout Summoner"] = 367,
							["Free Ant Pass Dispenser"] = 891,
							["Sticker Printer"] = 1014,
							Stockings = 867,
							["Treat Dispenser"] = 1068,
							["Memory Match"] = 1094,
							["Strawberry Dispenser"] = 479,
							["Onett's Lid Art"] = 1297,
							["Coconut Dispenser"] = 1014,
							["Winter Memory Match"] = 397,
							["Wealth Clock"] = 957,
							Samovar = 1635,
							["Night Memory Match"] = 1704,
							["Beesmas Feast"] = 647,
							["Blueberry Dispenser"] = 901,
							Honeystorm = 852,
							["Honeyday Candles"] = 460,
							["Mega Memory Match"] = 281,
							["Honey Dispenser"] = 668
						},
						["Sprout Summoner"] = {
							["Extreme Memory Match"] = 552,
							["Gingerbread House"] = 202,
							["Honeyday Candles"] = 207,
							["Snow Machine"] = 988,
							["Free Ant Pass Dispenser"] = 562,
							["Sticker Printer"] = 1162,
							Stockings = 616,
							["Treat Dispenser"] = 924,
							["Memory Match"] = 955,
							["Strawberry Dispenser"] = 225,
							["Onett's Lid Art"] = 1445,
							["Coconut Dispenser"] = 675,
							["Winter Memory Match"] = 638,
							["Wealth Clock"] = 706,
							Samovar = 1491,
							["Night Memory Match"] = 1852,
							["Beesmas Feast"] = 795,
							["Blueberry Dispenser"] = 678,
							Honeystorm = 600,
							["Free Robo Pass Dispenser"] = 1342,
							["Mega Memory Match"] = 468,
							["Honey Dispenser"] = 354
						},
						["Free Ant Pass Dispenser"] = {
							["Extreme Memory Match"] = 882,
							["Gingerbread House"] = 563,
							["Free Robo Pass Dispenser"] = 1866,
							["Snow Machine"] = 1108,
							["Sprout Summoner"] = 1098,
							["Sticker Printer"] = 1686,
							Stockings = 665,
							["Treat Dispenser"] = 1043,
							["Memory Match"] = 1074,
							["Strawberry Dispenser"] = 1034,
							["Onett's Lid Art"] = 1969,
							["Coconut Dispenser"] = 1005,
							["Winter Memory Match"] = 1256,
							["Wealth Clock"] = 755,
							Samovar = 1610,
							["Night Memory Match"] = 2376,
							["Beesmas Feast"] = 1319,
							["Blueberry Dispenser"] = 766,
							Honeystorm = 649,
							["Honeyday Candles"] = 987,
							["Mega Memory Match"] = 1090,
							["Honey Dispenser"] = 253
						},
						["Sticker Printer"] = {
							["Extreme Memory Match"] = 1258,
							["Gingerbread House"] = 697,
							["Honeyday Candles"] = 1090,
							["Snow Machine"] = 403,
							["Sprout Summoner"] = 997,
							["Free Ant Pass Dispenser"] = 1001,
							Stockings = 853,
							["Treat Dispenser"] = 175,
							["Memory Match"] = 197,
							["Strawberry Dispenser"] = 1108,
							["Onett's Lid Art"] = 480,
							["Coconut Dispenser"] = 1381,
							["Winter Memory Match"] = 910,
							["Wealth Clock"] = 943,
							Samovar = 675,
							["Night Memory Match"] = 886,
							["Free Robo Pass Dispenser"] = 377,
							["Blueberry Dispenser"] = 484,
							Honeystorm = 838,
							["Beesmas Feast"] = 412,
							["Mega Memory Match"] = 772,
							["Honey Dispenser"] = 771
						},
						Stockings = {
							["Extreme Memory Match"] = 936,
							["Gingerbread House"] = 515,
							["Honeyday Candles"] = 1041,
							["Snow Machine"] = 945,
							["Sprout Summoner"] = 1152,
							["Free Ant Pass Dispenser"] = 629,
							["Sticker Printer"] = 1532,
							["Treat Dispenser"] = 881,
							["Memory Match"] = 912,
							["Strawberry Dispenser"] = 1088,
							["Onett's Lid Art"] = 1815,
							["Coconut Dispenser"] = 1059,
							["Winter Memory Match"] = 1102,
							["Wealth Clock"] = 151,
							Samovar = 1448,
							["Night Memory Match"] = 2222,
							["Free Robo Pass Dispenser"] = 1712,
							["Blueberry Dispenser"] = 224,
							Honeystorm = 75,
							["Beesmas Feast"] = 1165,
							["Mega Memory Match"] = 931,
							["Honey Dispenser"] = 398
						},
						["Onett's Lid Art"] = {
							["Extreme Memory Match"] = 1494,
							["Gingerbread House"] = 844,
							["Free Robo Pass Dispenser"] = 341,
							["Snow Machine"] = 812,
							["Sprout Summoner"] = 1132,
							["Free Ant Pass Dispenser"] = 1295,
							["Sticker Printer"] = 463,
							Stockings = 1167,
							["Treat Dispenser"] = 555,
							["Strawberry Dispenser"] = 1244,
							["Beesmas Feast"] = 513,
							["Coconut Dispenser"] = 1617,
							["Winter Memory Match"] = 1001,
							["Wealth Clock"] = 1257,
							Samovar = 1134,
							["Night Memory Match"] = 543,
							["Memory Match"] = 577,
							["Blueberry Dispenser"] = 890,
							Honeystorm = 1152,
							["Honeyday Candles"] = 1225,
							["Mega Memory Match"] = 881,
							["Honey Dispenser"] = 1065
						},
						["Treat Dispenser"] = {
							["Extreme Memory Match"] = 1114,
							["Gingerbread House"] = 577,
							["Free Robo Pass Dispenser"] = 1628,
							["Snow Machine"] = 266,
							["Sprout Summoner"] = 1076,
							["Free Ant Pass Dispenser"] = 857,
							["Sticker Printer"] = 1447,
							Stockings = 705,
							["Memory Match"] = 68,
							["Strawberry Dispenser"] = 1188,
							["Onett's Lid Art"] = 1731,
							["Coconut Dispenser"] = 1237,
							["Winter Memory Match"] = 1017,
							["Wealth Clock"] = 795,
							Samovar = 646,
							["Night Memory Match"] = 2137,
							["Beesmas Feast"] = 1080,
							["Blueberry Dispenser"] = 343,
							Honeystorm = 689,
							["Honeyday Candles"] = 1169,
							["Mega Memory Match"] = 851,
							["Honey Dispenser"] = 627
						},
						["Snow Machine"] = {
							["Extreme Memory Match"] = 1122,
							["Gingerbread House"] = 641,
							["Free Robo Pass Dispenser"] = 1691,
							["Sprout Summoner"] = 1140,
							["Free Ant Pass Dispenser"] = 837,
							["Sticker Printer"] = 1511,
							Stockings = 667,
							["Treat Dispenser"] = 266,
							["Memory Match"] = 300,
							["Strawberry Dispenser"] = 1251,
							["Onett's Lid Art"] = 1794,
							["Coconut Dispenser"] = 1245,
							["Winter Memory Match"] = 1081,
							["Wealth Clock"] = 757,
							Samovar = 819,
							["Night Memory Match"] = 2201,
							["Beesmas Feast"] = 1144,
							["Blueberry Dispenser"] = 239,
							Honeystorm = 652,
							["Honeyday Candles"] = 1227,
							["Mega Memory Match"] = 915,
							["Honey Dispenser"] = 606
						},
						["Honeyday Candles"] = {
							["Extreme Memory Match"] = 482,
							["Gingerbread House"] = 316,
							["Treat Dispenser"] = 1059,
							["Snow Machine"] = 1123,
							["Sprout Summoner"] = 142,
							["Free Ant Pass Dispenser"] = 698,
							["Sticker Printer"] = 1268,
							Stockings = 753,
							["Memory Match"] = 1089,
							["Strawberry Dispenser"] = 78,
							["Onett's Lid Art"] = 1552,
							["Coconut Dispenser"] = 606,
							["Winter Memory Match"] = 721,
							["Wealth Clock"] = 843,
							Samovar = 1625,
							["Night Memory Match"] = 1958,
							["Beesmas Feast"] = 901,
							["Blueberry Dispenser"] = 812,
							Honeystorm = 738,
							["Free Robo Pass Dispenser"] = 1449,
							["Mega Memory Match"] = 551,
							["Honey Dispenser"] = 490
						},
						["Beesmas Feast"] = {
							["Extreme Memory Match"] = 1008,
							["Gingerbread House"] = 359,
							["Free Robo Pass Dispenser"] = 577,
							["Snow Machine"] = 712,
							["Sprout Summoner"] = 621,
							["Free Ant Pass Dispenser"] = 819,
							["Sticker Printer"] = 397,
							Stockings = 712,
							["Treat Dispenser"] = 455,
							["Strawberry Dispenser"] = 733,
							["Onett's Lid Art"] = 680,
							["Coconut Dispenser"] = 1132,
							["Winter Memory Match"] = 531,
							["Wealth Clock"] = 802,
							Samovar = 1064,
							["Night Memory Match"] = 1087,
							["Memory Match"] = 477,
							["Blueberry Dispenser"] = 612,
							Honeystorm = 696,
							["Honeyday Candles"] = 715,
							["Mega Memory Match"] = 397,
							["Honey Dispenser"] = 588
						},
						["Strawberry Dispenser"] = {
							["Extreme Memory Match"] = 437,
							["Gingerbread House"] = 258,
							["Free Robo Pass Dispenser"] = 1397,
							["Snow Machine"] = 1048,
							["Sprout Summoner"] = 67,
							["Free Ant Pass Dispenser"] = 624,
							["Sticker Printer"] = 1217,
							Stockings = 678,
							["Treat Dispenser"] = 984,
							["Memory Match"] = 1015,
							["Onett's Lid Art"] = 1500,
							["Coconut Dispenser"] = 560,
							["Winter Memory Match"] = 679,
							["Wealth Clock"] = 768,
							Samovar = 1551,
							["Night Memory Match"] = 1907,
							["Beesmas Feast"] = 850,
							["Blueberry Dispenser"] = 738,
							Honeystorm = 663,
							["Honeyday Candles"] = 81,
							["Mega Memory Match"] = 509,
							["Honey Dispenser"] = 417
						},
						["Free Royal Jelly Dispenser"] = {
							["Extreme Memory Match"] = 861,
							["Gingerbread House"] = 493,
							["Free Robo Pass Dispenser"] = 1701,
							["Snow Machine"] = 934,
							["Sprout Summoner"] = 1076,
							["Free Ant Pass Dispenser"] = 402,
							["Sticker Printer"] = 1520,
							Stockings = 200,
							["Treat Dispenser"] = 869,
							["Memory Match"] = 900,
							["Beesmas Feast"] = 1153,
							["Strawberry Dispenser"] = 1013,
							["Onett's Lid Art"] = 1804,
							["Coconut Dispenser"] = 984,
							["Winter Memory Match"] = 1090,
							["Wealth Clock"] = 323,
							Samovar = 1436,
							["Night Memory Match"] = 2210,
							["Blueberry Dispenser"] = 387,
							["Gummy Beacon"] = 94,
							Honeystorm = 238,
							["Honeyday Candles"] = 965,
							["Mega Memory Match"] = 924,
							["Honey Dispenser"] = 185
						},
						["Coconut Dispenser"] = {
							["Extreme Memory Match"] = 343,
							["Gingerbread House"] = 472,
							["Free Robo Pass Dispenser"] = 1871,
							["Snow Machine"] = 1177,
							["Sprout Summoner"] = 551,
							["Free Ant Pass Dispenser"] = 695,
							["Sticker Printer"] = 1691,
							Stockings = 785,
							["Treat Dispenser"] = 1113,
							["Strawberry Dispenser"] = 488,
							["Onett's Lid Art"] = 1974,
							["Memory Match"] = 1144,
							["Winter Memory Match"] = 1130,
							["Wealth Clock"] = 875,
							Samovar = 1680,
							["Night Memory Match"] = 2381,
							["Beesmas Feast"] = 1324,
							["Blueberry Dispenser"] = 864,
							Honeystorm = 770,
							["Honeyday Candles"] = 440,
							["Mega Memory Match"] = 960,
							["Honey Dispenser"] = 498
						},
						["Winter Memory Match"] = {
							["Extreme Memory Match"] = 1130,
							["Gingerbread House"] = 508,
							["Free Robo Pass Dispenser"] = 1057,
							["Snow Machine"] = 1152,
							["Sprout Summoner"] = 606,
							["Free Ant Pass Dispenser"] = 1064,
							["Sticker Printer"] = 877,
							Stockings = 1006,
							["Treat Dispenser"] = 935,
							["Strawberry Dispenser"] = 718,
							["Onett's Lid Art"] = 1160,
							["Coconut Dispenser"] = 1253,
							["Memory Match"] = 956,
							["Wealth Clock"] = 1096,
							Samovar = 1544,
							["Night Memory Match"] = 1567,
							["Beesmas Feast"] = 510,
							["Blueberry Dispenser"] = 969,
							Honeystorm = 991,
							["Honeyday Candles"] = 700,
							["Mega Memory Match"] = 299,
							["Honey Dispenser"] = 841
						},
						["Wealth Clock"] = {
							["Extreme Memory Match"] = 1053,
							["Gingerbread House"] = 602,
							["Free Robo Pass Dispenser"] = 1794,
							["Snow Machine"] = 1027,
							["Sprout Summoner"] = 1242,
							["Free Ant Pass Dispenser"] = 746,
							["Sticker Printer"] = 1613,
							Stockings = 119,
							["Treat Dispenser"] = 963,
							["Strawberry Dispenser"] = 1205,
							["Onett's Lid Art"] = 1897,
							["Coconut Dispenser"] = 1176,
							["Winter Memory Match"] = 1184,
							["Memory Match"] = 993,
							Samovar = 1529,
							["Night Memory Match"] = 2304,
							["Honeyday Candles"] = 1157,
							["Blueberry Dispenser"] = 242,
							Honeystorm = 114,
							["Beesmas Feast"] = 1247,
							["Mega Memory Match"] = 1018,
							["Honey Dispenser"] = 515
						},
						Samovar = {
							["Extreme Memory Match"] = 1464,
							["Gingerbread House"] = 928,
							["Free Robo Pass Dispenser"] = 1979,
							["Snow Machine"] = 556,
							["Sprout Summoner"] = 1427,
							["Free Ant Pass Dispenser"] = 1208,
							["Sticker Printer"] = 1798,
							Stockings = 1042,
							["Treat Dispenser"] = 362,
							["Strawberry Dispenser"] = 1539,
							["Onett's Lid Art"] = 2082,
							["Coconut Dispenser"] = 1587,
							["Winter Memory Match"] = 1369,
							["Wealth Clock"] = 1132,
							["Memory Match"] = 430,
							["Night Memory Match"] = 2488,
							["Beesmas Feast"] = 1432,
							["Blueberry Dispenser"] = 638,
							Honeystorm = 1026,
							["Honeyday Candles"] = 1520,
							["Mega Memory Match"] = 1203,
							["Honey Dispenser"] = 977
						},
						["Night Memory Match"] = {
							["Extreme Memory Match"] = 1495,
							["Gingerbread House"] = 845,
							["Free Robo Pass Dispenser"] = 344,
							["Snow Machine"] = 811,
							["Sprout Summoner"] = 1133,
							["Free Ant Pass Dispenser"] = 1294,
							["Sticker Printer"] = 462,
							Stockings = 1167,
							["Treat Dispenser"] = 554,
							["Strawberry Dispenser"] = 1245,
							["Onett's Lid Art"] = 387,
							["Coconut Dispenser"] = 1618,
							["Winter Memory Match"] = 1002,
							["Wealth Clock"] = 1257,
							Samovar = 1134,
							["Memory Match"] = 576,
							["Beesmas Feast"] = 514,
							["Blueberry Dispenser"] = 889,
							Honeystorm = 1151,
							["Honeyday Candles"] = 1227,
							["Mega Memory Match"] = 883,
							["Honey Dispenser"] = 1064
						},
						["Blueberry Dispenser"] = {
							["Extreme Memory Match"] = 1077,
							["Gingerbread House"] = 602,
							["Free Robo Pass Dispenser"] = 1794,
							["Snow Machine"] = 1027,
							["Sprout Summoner"] = 1242,
							["Free Ant Pass Dispenser"] = 792,
							["Sticker Printer"] = 1613,
							Stockings = 622,
							["Treat Dispenser"] = 962,
							["Strawberry Dispenser"] = 1229,
							["Onett's Lid Art"] = 1897,
							["Coconut Dispenser"] = 1200,
							["Winter Memory Match"] = 1183,
							["Wealth Clock"] = 712,
							Samovar = 1529,
							["Night Memory Match"] = 2303,
							["Memory Match"] = 993,
							["Beesmas Feast"] = 1246,
							Honeystorm = 606,
							["Honeyday Candles"] = 1182,
							["Mega Memory Match"] = 1017,
							["Honey Dispenser"] = 561
						},
						["Gummy Beacon"] = {
							["Extreme Memory Match"] = 787,
							["Gingerbread House"] = 410,
							["Free Robo Pass Dispenser"] = 1619,
							["Snow Machine"] = 852,
							["Sprout Summoner"] = 1001,
							["Free Ant Pass Dispenser"] = 366,
							["Sticker Printer"] = 1439,
							Stockings = 194,
							["Onett's Lid Art"] = 1722,
							["Treat Dispenser"] = 788,
							["Honeyday Candles"] = 890,
							["Strawberry Dispenser"] = 938,
							["Free Royal Jelly Dispenser"] = 97,
							["Coconut Dispenser"] = 910,
							["Winter Memory Match"] = 1009,
							["Wealth Clock"] = 317,
							Samovar = 1355,
							["Night Memory Match"] = 2129,
							["Blueberry Dispenser"] = 352,
							["Beesmas Feast"] = 1072,
							Honeystorm = 220,
							["Memory Match"] = 819,
							["Mega Memory Match"] = 843,
							["Honey Dispenser"] = 111
						},
						Honeystorm = {
							["Extreme Memory Match"] = 965,
							["Gingerbread House"] = 492,
							["Free Robo Pass Dispenser"] = 1684,
							["Snow Machine"] = 917,
							["Sprout Summoner"] = 1132,
							["Free Ant Pass Dispenser"] = 658,
							["Sticker Printer"] = 1503,
							Stockings = 73,
							["Treat Dispenser"] = 853,
							["Strawberry Dispenser"] = 1115,
							["Onett's Lid Art"] = 1787,
							["Coconut Dispenser"] = 1088,
							["Winter Memory Match"] = 1074,
							["Wealth Clock"] = 124,
							Samovar = 1419,
							["Night Memory Match"] = 2193,
							["Memory Match"] = 883,
							["Blueberry Dispenser"] = 154,
							["Beesmas Feast"] = 1137,
							["Honeyday Candles"] = 1067,
							["Mega Memory Match"] = 908,
							["Honey Dispenser"] = 427
						},
						["Memory Match"] = {
							["Extreme Memory Match"] = 1071,
							["Gingerbread House"] = 534,
							["Free Robo Pass Dispenser"] = 1585,
							["Snow Machine"] = 297,
							["Sprout Summoner"] = 1033,
							["Free Ant Pass Dispenser"] = 814,
							["Sticker Printer"] = 1404,
							Stockings = 671,
							["Treat Dispenser"] = 73,
							["Strawberry Dispenser"] = 1145,
							["Onett's Lid Art"] = 1688,
							["Coconut Dispenser"] = 1194,
							["Winter Memory Match"] = 974,
							["Wealth Clock"] = 761,
							Samovar = 714,
							["Night Memory Match"] = 2094,
							["Beesmas Feast"] = 1037,
							["Blueberry Dispenser"] = 354,
							Honeystorm = 656,
							["Honeyday Candles"] = 1126,
							["Mega Memory Match"] = 808,
							["Honey Dispenser"] = 584
						},
						["Mega Memory Match"] = {
							["Extreme Memory Match"] = 983,
							["Gingerbread House"] = 406,
							["Free Robo Pass Dispenser"] = 1086,
							["Snow Machine"] = 1053,
							["Sprout Summoner"] = 460,
							["Free Ant Pass Dispenser"] = 962,
							["Sticker Printer"] = 911,
							Stockings = 906,
							["Treat Dispenser"] = 969,
							["Strawberry Dispenser"] = 571,
							["Onett's Lid Art"] = 1189,
							["Coconut Dispenser"] = 1106,
							["Winter Memory Match"] = 312,
							["Wealth Clock"] = 996,
							Samovar = 1555,
							["Night Memory Match"] = 1601,
							["Beesmas Feast"] = 544,
							["Blueberry Dispenser"] = 869,
							Honeystorm = 891,
							["Honeyday Candles"] = 553,
							["Memory Match"] = 990,
							["Honey Dispenser"] = 739
						},
						["Honey Dispenser"] = {
							["Extreme Memory Match"] = 703,
							["Gingerbread House"] = 362,
							["Free Robo Pass Dispenser"] = 1657,
							["Snow Machine"] = 899,
							["Sprout Summoner"] = 919,
							["Free Ant Pass Dispenser"] = 279,
							["Sticker Printer"] = 1477,
							Stockings = 452,
							["Memory Match"] = 866,
							["Strawberry Dispenser"] = 856,
							["Onett's Lid Art"] = 1760,
							["Coconut Dispenser"] = 827,
							["Winter Memory Match"] = 1047,
							["Wealth Clock"] = 542,
							Samovar = 1402,
							["Night Memory Match"] = 2167,
							["Beesmas Feast"] = 1110,
							["Blueberry Dispenser"] = 557,
							Honeystorm = 441,
							["Honeyday Candles"] = 808,
							["Mega Memory Match"] = 881,
							["Treat Dispenser"] = 835
						}
					},
					Jump = {
						["Extreme Memory Match"] = {
							["Blueberry Dispenser"] = 967,
							["Gingerbread House"] = 563,
							["Honeyday Candles"] = 336,
							["Snow Machine"] = 1277,
							["Sprout Summoner"] = 447,
							["Free Ant Pass Dispenser"] = 773,
							["Sticker Printer"] = 1560,
							Stockings = 868,
							["Treat Dispenser"] = 1212,
							["Strawberry Dispenser"] = 383,
							["Onett's Lid Art"] = 1843,
							["Coconut Dispenser"] = 276,
							["Winter Memory Match"] = 1026,
							["Wealth Clock"] = 962,
							Samovar = 1779,
							["Night Memory Match"] = 2250,
							["Memory Match"] = 1243,
							["Beesmas Feast"] = 1193,
							Honeystorm = 860,
							["Free Robo Pass Dispenser"] = 1740,
							["Mega Memory Match"] = 856,
							["Honey Dispenser"] = 601
						},
						["Glue Dispenser"] = {},
						["Gingerbread House"] = {
							["Extreme Memory Match"] = 683,
							["Honeyday Candles"] = 321,
							["Snow Machine"] = 859,
							["Sprout Summoner"] = 206,
							["Free Ant Pass Dispenser"] = 557,
							["Sticker Printer"] = 1186,
							Stockings = 518,
							["Treat Dispenser"] = 795,
							["Beesmas Feast"] = 819,
							["Memory Match"] = 826,
							["Onett's Lid Art"] = 1469,
							["Coconut Dispenser"] = 806,
							["Winter Memory Match"] = 672,
							["Wealth Clock"] = 611,
							Samovar = 1362,
							["Night Memory Match"] = 1876,
							["Strawberry Dispenser"] = 340,
							["Blueberry Dispenser"] = 595,
							Honeystorm = 499,
							["Free Robo Pass Dispenser"] = 1366,
							["Mega Memory Match"] = 502,
							["Honey Dispenser"] = 360
						},
						["Free Robo Pass Dispenser"] = {
							["Extreme Memory Match"] = 1393,
							["Gingerbread House"] = 743,
							["Treat Dispenser"] = 457,
							["Snow Machine"] = 714,
							["Sprout Summoner"] = 915,
							["Free Ant Pass Dispenser"] = 1169,
							["Sticker Printer"] = 365,
							Stockings = 1001,
							["Memory Match"] = 479,
							["Strawberry Dispenser"] = 1046,
							["Onett's Lid Art"] = 346,
							["Coconut Dispenser"] = 1516,
							["Winter Memory Match"] = 900,
							["Wealth Clock"] = 1094,
							Samovar = 1036,
							["Night Memory Match"] = 758,
							["Beesmas Feast"] = 412,
							["Blueberry Dispenser"] = 792,
							Honeystorm = 982,
							["Honeyday Candles"] = 1028,
							["Mega Memory Match"] = 780,
							["Honey Dispenser"] = 964
						},
						["Mythic Meteor Shower"] = {
							["Extreme Memory Match"] = 890,
							["Gingerbread House"] = 380,
							["Free Robo Pass Dispenser"] = 1195,
							["Snow Machine"] = 1133,
							["Sprout Summoner"] = 367,
							["Free Ant Pass Dispenser"] = 865,
							["Sticker Printer"] = 1014,
							Stockings = 825,
							["Treat Dispenser"] = 1068,
							["Memory Match"] = 1094,
							["Strawberry Dispenser"] = 479,
							["Onett's Lid Art"] = 1297,
							["Coconut Dispenser"] = 1014,
							["Winter Memory Match"] = 397,
							["Wealth Clock"] = 918,
							Samovar = 1635,
							["Night Memory Match"] = 1704,
							["Beesmas Feast"] = 647,
							["Blueberry Dispenser"] = 901,
							Honeystorm = 805,
							["Honeyday Candles"] = 460,
							["Mega Memory Match"] = 281,
							["Honey Dispenser"] = 668
						},
						["Sprout Summoner"] = {
							["Extreme Memory Match"] = 552,
							["Gingerbread House"] = 202,
							["Honeyday Candles"] = 207,
							["Snow Machine"] = 954,
							["Free Ant Pass Dispenser"] = 537,
							["Sticker Printer"] = 1162,
							Stockings = 590,
							["Treat Dispenser"] = 889,
							["Memory Match"] = 920,
							["Strawberry Dispenser"] = 225,
							["Onett's Lid Art"] = 1445,
							["Coconut Dispenser"] = 675,
							["Winter Memory Match"] = 638,
							["Wealth Clock"] = 683,
							Samovar = 1456,
							["Night Memory Match"] = 1852,
							["Beesmas Feast"] = 795,
							["Blueberry Dispenser"] = 678,
							Honeystorm = 571,
							["Free Robo Pass Dispenser"] = 1342,
							["Mega Memory Match"] = 468,
							["Honey Dispenser"] = 354
						},
						["Free Ant Pass Dispenser"] = {
							["Extreme Memory Match"] = 882,
							["Gingerbread House"] = 563,
							["Free Robo Pass Dispenser"] = 1768,
							["Snow Machine"] = 1075,
							["Sprout Summoner"] = 576,
							["Sticker Printer"] = 1588,
							Stockings = 645,
							["Treat Dispenser"] = 1011,
							["Memory Match"] = 1042,
							["Strawberry Dispenser"] = 744,
							["Onett's Lid Art"] = 1871,
							["Coconut Dispenser"] = 1005,
							["Winter Memory Match"] = 1133,
							["Wealth Clock"] = 739,
							Samovar = 1578,
							["Night Memory Match"] = 2278,
							["Beesmas Feast"] = 1221,
							["Blueberry Dispenser"] = 763,
							Honeystorm = 637,
							["Honeyday Candles"] = 726,
							["Mega Memory Match"] = 963,
							["Honey Dispenser"] = 253
						},
						["Sticker Printer"] = {
							["Extreme Memory Match"] = 1258,
							["Gingerbread House"] = 697,
							["Honeyday Candles"] = 967,
							["Snow Machine"] = 403,
							["Sprout Summoner"] = 829,
							["Free Ant Pass Dispenser"] = 976,
							Stockings = 788,
							["Treat Dispenser"] = 175,
							["Memory Match"] = 197,
							["Strawberry Dispenser"] = 985,
							["Onett's Lid Art"] = 480,
							["Coconut Dispenser"] = 1381,
							["Winter Memory Match"] = 910,
							["Wealth Clock"] = 881,
							Samovar = 675,
							["Night Memory Match"] = 886,
							["Free Robo Pass Dispenser"] = 377,
							["Blueberry Dispenser"] = 484,
							Honeystorm = 769,
							["Beesmas Feast"] = 412,
							["Mega Memory Match"] = 772,
							["Honey Dispenser"] = 771
						},
						Stockings = {
							["Extreme Memory Match"] = 936,
							["Gingerbread House"] = 515,
							["Honeyday Candles"] = 729,
							["Snow Machine"] = 635,
							["Sprout Summoner"] = 587,
							["Free Ant Pass Dispenser"] = 604,
							["Sticker Printer"] = 1476,
							["Treat Dispenser"] = 570,
							["Memory Match"] = 601,
							["Strawberry Dispenser"] = 748,
							["Onett's Lid Art"] = 1760,
							["Coconut Dispenser"] = 1059,
							["Winter Memory Match"] = 1047,
							["Wealth Clock"] = 151,
							Samovar = 1137,
							["Night Memory Match"] = 2166,
							["Free Robo Pass Dispenser"] = 1657,
							["Blueberry Dispenser"] = 224,
							Honeystorm = 75,
							["Beesmas Feast"] = 1110,
							["Mega Memory Match"] = 876,
							["Honey Dispenser"] = 398
						},
						["Onett's Lid Art"] = {
							["Extreme Memory Match"] = 1494,
							["Gingerbread House"] = 844,
							["Free Robo Pass Dispenser"] = 341,
							["Snow Machine"] = 812,
							["Sprout Summoner"] = 1016,
							["Free Ant Pass Dispenser"] = 1270,
							["Sticker Printer"] = 463,
							Stockings = 1102,
							["Treat Dispenser"] = 555,
							["Strawberry Dispenser"] = 1147,
							["Beesmas Feast"] = 513,
							["Coconut Dispenser"] = 1617,
							["Winter Memory Match"] = 1001,
							["Wealth Clock"] = 1195,
							Samovar = 1134,
							["Night Memory Match"] = 543,
							["Memory Match"] = 577,
							["Blueberry Dispenser"] = 890,
							Honeystorm = 1083,
							["Honeyday Candles"] = 1129,
							["Mega Memory Match"] = 881,
							["Honey Dispenser"] = 1065
						},
						["Treat Dispenser"] = {
							["Extreme Memory Match"] = 1114,
							["Gingerbread House"] = 577,
							["Free Robo Pass Dispenser"] = 1628,
							["Snow Machine"] = 266,
							["Sprout Summoner"] = 685,
							["Free Ant Pass Dispenser"] = 832,
							["Sticker Printer"] = 1447,
							Stockings = 640,
							["Memory Match"] = 68,
							["Strawberry Dispenser"] = 841,
							["Onett's Lid Art"] = 1731,
							["Coconut Dispenser"] = 1237,
							["Winter Memory Match"] = 1017,
							["Wealth Clock"] = 732,
							Samovar = 646,
							["Night Memory Match"] = 2137,
							["Beesmas Feast"] = 1080,
							["Blueberry Dispenser"] = 343,
							Honeystorm = 620,
							["Honeyday Candles"] = 823,
							["Mega Memory Match"] = 851,
							["Honey Dispenser"] = 627
						},
						["Snow Machine"] = {
							["Extreme Memory Match"] = 1122,
							["Gingerbread House"] = 641,
							["Free Robo Pass Dispenser"] = 1691,
							["Sprout Summoner"] = 734,
							["Free Ant Pass Dispenser"] = 811,
							["Sticker Printer"] = 1511,
							Stockings = 602,
							["Treat Dispenser"] = 266,
							["Memory Match"] = 300,
							["Strawberry Dispenser"] = 890,
							["Onett's Lid Art"] = 1794,
							["Coconut Dispenser"] = 1245,
							["Winter Memory Match"] = 1081,
							["Wealth Clock"] = 694,
							Samovar = 819,
							["Night Memory Match"] = 2201,
							["Beesmas Feast"] = 1144,
							["Blueberry Dispenser"] = 239,
							Honeystorm = 582,
							["Honeyday Candles"] = 871,
							["Mega Memory Match"] = 915,
							["Honey Dispenser"] = 606
						},
						["Honeyday Candles"] = {
							["Extreme Memory Match"] = 482,
							["Gingerbread House"] = 316,
							["Treat Dispenser"] = 1024,
							["Snow Machine"] = 1088,
							["Sprout Summoner"] = 142,
							["Free Ant Pass Dispenser"] = 672,
							["Sticker Printer"] = 1268,
							Stockings = 725,
							["Memory Match"] = 1055,
							["Strawberry Dispenser"] = 78,
							["Onett's Lid Art"] = 1552,
							["Coconut Dispenser"] = 606,
							["Winter Memory Match"] = 721,
							["Wealth Clock"] = 818,
							Samovar = 1591,
							["Night Memory Match"] = 1958,
							["Beesmas Feast"] = 901,
							["Blueberry Dispenser"] = 812,
							Honeystorm = 706,
							["Free Robo Pass Dispenser"] = 1449,
							["Mega Memory Match"] = 551,
							["Honey Dispenser"] = 490
						},
						["Beesmas Feast"] = {
							["Extreme Memory Match"] = 1008,
							["Gingerbread House"] = 359,
							["Free Robo Pass Dispenser"] = 577,
							["Snow Machine"] = 712,
							["Sprout Summoner"] = 531,
							["Free Ant Pass Dispenser"] = 793,
							["Sticker Printer"] = 397,
							Stockings = 647,
							["Treat Dispenser"] = 455,
							["Strawberry Dispenser"] = 662,
							["Onett's Lid Art"] = 680,
							["Coconut Dispenser"] = 1132,
							["Winter Memory Match"] = 531,
							["Wealth Clock"] = 739,
							Samovar = 1064,
							["Night Memory Match"] = 1087,
							["Memory Match"] = 477,
							["Blueberry Dispenser"] = 612,
							Honeystorm = 627,
							["Honeyday Candles"] = 643,
							["Mega Memory Match"] = 397,
							["Honey Dispenser"] = 588
						},
						["Strawberry Dispenser"] = {
							["Extreme Memory Match"] = 437,
							["Gingerbread House"] = 258,
							["Free Robo Pass Dispenser"] = 1397,
							["Snow Machine"] = 1014,
							["Sprout Summoner"] = 67,
							["Free Ant Pass Dispenser"] = 599,
							["Sticker Printer"] = 1217,
							Stockings = 650,
							["Treat Dispenser"] = 949,
							["Memory Match"] = 980,
							["Onett's Lid Art"] = 1500,
							["Coconut Dispenser"] = 560,
							["Winter Memory Match"] = 679,
							["Wealth Clock"] = 743,
							Samovar = 1516,
							["Night Memory Match"] = 1907,
							["Beesmas Feast"] = 850,
							["Blueberry Dispenser"] = 738,
							Honeystorm = 631,
							["Honeyday Candles"] = 81,
							["Mega Memory Match"] = 509,
							["Honey Dispenser"] = 417
						},
						["Free Royal Jelly Dispenser"] = {
							["Extreme Memory Match"] = 861,
							["Gingerbread House"] = 493,
							["Free Robo Pass Dispenser"] = 1630,
							["Snow Machine"] = 770,
							["Sprout Summoner"] = 528,
							["Free Ant Pass Dispenser"] = 360,
							["Sticker Printer"] = 1449,
							Stockings = 200,
							["Treat Dispenser"] = 706,
							["Memory Match"] = 737,
							["Beesmas Feast"] = 1083,
							["Strawberry Dispenser"] = 695,
							["Onett's Lid Art"] = 1733,
							["Coconut Dispenser"] = 984,
							["Winter Memory Match"] = 1020,
							["Wealth Clock"] = 323,
							Samovar = 1273,
							["Night Memory Match"] = 2139,
							["Blueberry Dispenser"] = 387,
							["Gummy Beacon"] = 94,
							Honeystorm = 238,
							["Honeyday Candles"] = 677,
							["Mega Memory Match"] = 854,
							["Honey Dispenser"] = 185
						},
						["Coconut Dispenser"] = {
							["Extreme Memory Match"] = 343,
							["Gingerbread House"] = 472,
							["Free Robo Pass Dispenser"] = 1667,
							["Snow Machine"] = 1174,
							["Sprout Summoner"] = 397,
							["Free Ant Pass Dispenser"] = 670,
							["Sticker Printer"] = 1486,
							Stockings = 765,
							["Treat Dispenser"] = 1110,
							["Strawberry Dispenser"] = 488,
							["Onett's Lid Art"] = 1769,
							["Memory Match"] = 1140,
							["Winter Memory Match"] = 957,
							["Wealth Clock"] = 859,
							Samovar = 1676,
							["Night Memory Match"] = 2176,
							["Beesmas Feast"] = 1119,
							["Blueberry Dispenser"] = 864,
							Honeystorm = 757,
							["Honeyday Candles"] = 440,
							["Mega Memory Match"] = 787,
							["Honey Dispenser"] = 498
						},
						["Winter Memory Match"] = {
							["Extreme Memory Match"] = 1130,
							["Gingerbread House"] = 508,
							["Free Robo Pass Dispenser"] = 1057,
							["Snow Machine"] = 1152,
							["Sprout Summoner"] = 606,
							["Free Ant Pass Dispenser"] = 1039,
							["Sticker Printer"] = 877,
							Stockings = 964,
							["Treat Dispenser"] = 935,
							["Strawberry Dispenser"] = 718,
							["Onett's Lid Art"] = 1160,
							["Coconut Dispenser"] = 1253,
							["Memory Match"] = 956,
							["Wealth Clock"] = 1057,
							Samovar = 1544,
							["Night Memory Match"] = 1567,
							["Beesmas Feast"] = 510,
							["Blueberry Dispenser"] = 969,
							Honeystorm = 944,
							["Honeyday Candles"] = 700,
							["Mega Memory Match"] = 299,
							["Honey Dispenser"] = 841
						},
						["Wealth Clock"] = {
							["Extreme Memory Match"] = 1053,
							["Gingerbread House"] = 602,
							["Free Robo Pass Dispenser"] = 1738,
							["Snow Machine"] = 659,
							["Sprout Summoner"] = 682,
							["Free Ant Pass Dispenser"] = 720,
							["Sticker Printer"] = 1558,
							Stockings = 119,
							["Treat Dispenser"] = 594,
							["Strawberry Dispenser"] = 838,
							["Onett's Lid Art"] = 1841,
							["Coconut Dispenser"] = 1176,
							["Winter Memory Match"] = 1128,
							["Memory Match"] = 625,
							Samovar = 1161,
							["Night Memory Match"] = 2248,
							["Honeyday Candles"] = 819,
							["Blueberry Dispenser"] = 242,
							Honeystorm = 114,
							["Beesmas Feast"] = 1191,
							["Mega Memory Match"] = 962,
							["Honey Dispenser"] = 515
						},
						Samovar = {
							["Extreme Memory Match"] = 1464,
							["Gingerbread House"] = 928,
							["Free Robo Pass Dispenser"] = 1979,
							["Snow Machine"] = 556,
							["Sprout Summoner"] = 1035,
							["Free Ant Pass Dispenser"] = 1182,
							["Sticker Printer"] = 1798,
							Stockings = 976,
							["Treat Dispenser"] = 362,
							["Strawberry Dispenser"] = 1191,
							["Onett's Lid Art"] = 2082,
							["Coconut Dispenser"] = 1587,
							["Winter Memory Match"] = 1369,
							["Wealth Clock"] = 1069,
							["Memory Match"] = 430,
							["Night Memory Match"] = 2488,
							["Beesmas Feast"] = 1432,
							["Blueberry Dispenser"] = 638,
							Honeystorm = 957,
							["Honeyday Candles"] = 1173,
							["Mega Memory Match"] = 1203,
							["Honey Dispenser"] = 977
						},
						["Night Memory Match"] = {
							["Extreme Memory Match"] = 1495,
							["Gingerbread House"] = 845,
							["Free Robo Pass Dispenser"] = 344,
							["Snow Machine"] = 811,
							["Sprout Summoner"] = 1018,
							["Free Ant Pass Dispenser"] = 1269,
							["Sticker Printer"] = 462,
							Stockings = 1101,
							["Treat Dispenser"] = 554,
							["Strawberry Dispenser"] = 1149,
							["Onett's Lid Art"] = 387,
							["Coconut Dispenser"] = 1618,
							["Winter Memory Match"] = 1002,
							["Wealth Clock"] = 1194,
							Samovar = 1134,
							["Memory Match"] = 576,
							["Beesmas Feast"] = 514,
							["Blueberry Dispenser"] = 889,
							Honeystorm = 1082,
							["Honeyday Candles"] = 1130,
							["Mega Memory Match"] = 883,
							["Honey Dispenser"] = 1064
						},
						["Blueberry Dispenser"] = {
							["Extreme Memory Match"] = 1077,
							["Gingerbread House"] = 602,
							["Free Robo Pass Dispenser"] = 1708,
							["Snow Machine"] = 585,
							["Sprout Summoner"] = 689,
							["Free Ant Pass Dispenser"] = 766,
							["Sticker Printer"] = 1528,
							Stockings = 557,
							["Treat Dispenser"] = 521,
							["Strawberry Dispenser"] = 845,
							["Onett's Lid Art"] = 1811,
							["Coconut Dispenser"] = 1200,
							["Winter Memory Match"] = 1098,
							["Wealth Clock"] = 649,
							Samovar = 1088,
							["Night Memory Match"] = 2218,
							["Memory Match"] = 552,
							["Beesmas Feast"] = 1161,
							Honeystorm = 537,
							["Honeyday Candles"] = 826,
							["Mega Memory Match"] = 932,
							["Honey Dispenser"] = 561
						},
						["Gummy Beacon"] = {
							["Extreme Memory Match"] = 787,
							["Gingerbread House"] = 410,
							["Free Robo Pass Dispenser"] = 1546,
							["Snow Machine"] = 736,
							["Sprout Summoner"] = 440,
							["Free Ant Pass Dispenser"] = 330,
							["Sticker Printer"] = 1366,
							Stockings = 194,
							["Onett's Lid Art"] = 1649,
							["Treat Dispenser"] = 672,
							["Honeyday Candles"] = 589,
							["Strawberry Dispenser"] = 608,
							["Free Royal Jelly Dispenser"] = 97,
							["Coconut Dispenser"] = 910,
							["Winter Memory Match"] = 936,
							["Wealth Clock"] = 317,
							Samovar = 1238,
							["Night Memory Match"] = 2056,
							["Blueberry Dispenser"] = 352,
							["Beesmas Feast"] = 999,
							Honeystorm = 220,
							["Memory Match"] = 702,
							["Mega Memory Match"] = 770,
							["Honey Dispenser"] = 111
						},
						Honeystorm = {
							["Extreme Memory Match"] = 965,
							["Gingerbread House"] = 492,
							["Free Robo Pass Dispenser"] = 1628,
							["Snow Machine"] = 564,
							["Sprout Summoner"] = 574,
							["Free Ant Pass Dispenser"] = 632,
							["Sticker Printer"] = 1448,
							Stockings = 73,
							["Treat Dispenser"] = 500,
							["Strawberry Dispenser"] = 730,
							["Onett's Lid Art"] = 1731,
							["Coconut Dispenser"] = 1088,
							["Winter Memory Match"] = 1018,
							["Wealth Clock"] = 124,
							Samovar = 1067,
							["Night Memory Match"] = 2138,
							["Memory Match"] = 531,
							["Blueberry Dispenser"] = 154,
							["Beesmas Feast"] = 1081,
							["Honeyday Candles"] = 712,
							["Mega Memory Match"] = 852,
							["Honey Dispenser"] = 427
						},
						["Memory Match"] = {
							["Extreme Memory Match"] = 1071,
							["Gingerbread House"] = 534,
							["Free Robo Pass Dispenser"] = 1585,
							["Snow Machine"] = 297,
							["Sprout Summoner"] = 642,
							["Free Ant Pass Dispenser"] = 789,
							["Sticker Printer"] = 1404,
							Stockings = 606,
							["Treat Dispenser"] = 73,
							["Strawberry Dispenser"] = 798,
							["Onett's Lid Art"] = 1688,
							["Coconut Dispenser"] = 1194,
							["Winter Memory Match"] = 974,
							["Wealth Clock"] = 698,
							Samovar = 714,
							["Night Memory Match"] = 2094,
							["Beesmas Feast"] = 1037,
							["Blueberry Dispenser"] = 354,
							Honeystorm = 586,
							["Honeyday Candles"] = 780,
							["Mega Memory Match"] = 808,
							["Honey Dispenser"] = 584
						},
						["Mega Memory Match"] = {
							["Extreme Memory Match"] = 983,
							["Gingerbread House"] = 406,
							["Free Robo Pass Dispenser"] = 1086,
							["Snow Machine"] = 1053,
							["Sprout Summoner"] = 460,
							["Free Ant Pass Dispenser"] = 937,
							["Sticker Printer"] = 911,
							Stockings = 864,
							["Treat Dispenser"] = 969,
							["Strawberry Dispenser"] = 571,
							["Onett's Lid Art"] = 1189,
							["Coconut Dispenser"] = 1106,
							["Winter Memory Match"] = 312,
							["Wealth Clock"] = 957,
							Samovar = 1555,
							["Night Memory Match"] = 1601,
							["Beesmas Feast"] = 544,
							["Blueberry Dispenser"] = 869,
							Honeystorm = 845,
							["Honeyday Candles"] = 553,
							["Memory Match"] = 990,
							["Honey Dispenser"] = 739
						},
						["Honey Dispenser"] = {
							["Extreme Memory Match"] = 703,
							["Gingerbread House"] = 362,
							["Free Robo Pass Dispenser"] = 1560,
							["Snow Machine"] = 867,
							["Sprout Summoner"] = 387,
							["Free Ant Pass Dispenser"] = 246,
							["Sticker Printer"] = 1379,
							Stockings = 432,
							["Memory Match"] = 833,
							["Strawberry Dispenser"] = 555,
							["Onett's Lid Art"] = 1663,
							["Coconut Dispenser"] = 827,
							["Winter Memory Match"] = 932,
							["Wealth Clock"] = 526,
							Samovar = 1369,
							["Night Memory Match"] = 2069,
							["Beesmas Feast"] = 1013,
							["Blueberry Dispenser"] = 555,
							Honeystorm = 428,
							["Honeyday Candles"] = 536,
							["Mega Memory Match"] = 762,
							["Treat Dispenser"] = 802
						}
					}
				}
				t29 = {
					Both = {
						["Pine Tree Forest"] = {
							["Bamboo Field"] = 581,
							["Spider Field"] = 406,
							["Cactus Field"] = 181,
							["Strawberry Field"] = 273,
							["Mushroom Field"] = 436,
							["Blue Flower Field"] = 874,
							["Pineapple Patch"] = 860,
							["Rose Field"] = 334,
							["Clover Field"] = 788
						},
						["Spider Field"] = {
							["Pine Tree Forest"] = 495,
							["Cactus Field"] = 392,
							["Strawberry Field"] = 145,
							["Mushroom Field"] = 153,
							["Pineapple Patch"] = 710,
							["Blue Flower Field"] = 261,
							["Rose Field"] = 419,
							["Bamboo Field"] = 182,
							["Clover Field"] = 359
						},
						["Cactus Field"] = {
							["Pine Tree Forest"] = 187,
							["Spider Field"] = 232,
							["Strawberry Field"] = 128,
							["Mushroom Field"] = 268,
							["Pineapple Patch"] = 844,
							["Blue Flower Field"] = 459,
							["Rose Field"] = 341,
							["Bamboo Field"] = 408,
							["Clover Field"] = 786
						},
						["Strawberry Field"] = {
							["Pine Tree Forest"] = 397,
							["Spider Field"] = 148,
							["Cactus Field"] = 294,
							["Mushroom Field"] = 165,
							["Pineapple Patch"] = 1166,
							["Blue Flower Field"] = 376,
							["Bamboo Field"] = 324,
							["Rose Field"] = 328,
							["Clover Field"] = 461
						},
						["Mushroom Field"] = {
							["Pine Tree Forest"] = 460,
							["Spider Field"] = 146,
							["Cactus Field"] = 358,
							["Strawberry Field"] = 162,
							["Rose Field"] = 289,
							["Blue Flower Field"] = 291,
							["Pineapple Patch"] = 653,
							["Bamboo Field"] = 287,
							["Clover Field"] = 302
						},
						["Pineapple Patch"] = {
							["Pine Tree Forest"] = 923,
							["Spider Field"] = 433,
							["Cactus Field"] = 821,
							["Strawberry Field"] = 574,
							["Mushroom Field"] = 539,
							["Blue Flower Field"] = 383,
							["Bamboo Field"] = 266,
							["Rose Field"] = 1044,
							["Clover Field"] = 661
						},
						["Blue Flower Field"] = {
							["Pine Tree Forest"] = 741,
							["Spider Field"] = 313,
							["Cactus Field"] = 638,
							["Strawberry Field"] = 441,
							["Mushroom Field"] = 292,
							["Clover Field"] = 287,
							["Pineapple Patch"] = 639,
							["Rose Field"] = 533,
							["Bamboo Field"] = 162
						},
						["Bamboo Field"] = {
							["Pine Tree Forest"] = 674,
							["Spider Field"] = 184,
							["Cactus Field"] = 572,
							["Strawberry Field"] = 325,
							["Mushroom Field"] = 289,
							["Blue Flower Field"] = 150,
							["Pineapple Patch"] = 438,
							["Rose Field"] = 573,
							["Clover Field"] = 430
						},
						["Rose Field"] = {
							["Pine Tree Forest"] = 336,
							["Spider Field"] = 403,
							["Cactus Field"] = 361,
							["Strawberry Field"] = 313,
							["Mushroom Field"] = 271,
							["Blue Flower Field"] = 750,
							["Pineapple Patch"] = 1050,
							["Bamboo Field"] = 834,
							["Clover Field"] = 835
						},
						["Clover Field"] = {
							["Pine Tree Forest"] = 748,
							["Spider Field"] = 370,
							["Cactus Field"] = 645,
							["Strawberry Field"] = 448,
							["Mushroom Field"] = 300,
							["Blue Flower Field"] = 127,
							["Pineapple Patch"] = 541,
							["Rose Field"] = 530,
							["Bamboo Field"] = 269
						}
					},
					Cannon = {
						["Pine Tree Forest"] = {
							["Bamboo Field"] = 581,
							["Spider Field"] = 406,
							["Cactus Field"] = 181,
							["Strawberry Field"] = 273,
							["Mushroom Field"] = 436,
							["Blue Flower Field"] = 874,
							["Pineapple Patch"] = 860,
							["Rose Field"] = 334,
							["Clover Field"] = 788
						},
						["Spider Field"] = {
							["Pine Tree Forest"] = 495,
							["Cactus Field"] = 392,
							["Strawberry Field"] = 145,
							["Mushroom Field"] = 153,
							["Pineapple Patch"] = 618,
							["Blue Flower Field"] = 261,
							["Rose Field"] = 604,
							["Bamboo Field"] = 182,
							["Clover Field"] = 424
						},
						["Cactus Field"] = {
							["Pine Tree Forest"] = 187,
							["Spider Field"] = 232,
							["Strawberry Field"] = 128,
							["Mushroom Field"] = 268,
							["Pineapple Patch"] = 844,
							["Blue Flower Field"] = 459,
							["Rose Field"] = 341,
							["Bamboo Field"] = 408,
							["Clover Field"] = 786
						},
						["Strawberry Field"] = {
							["Pine Tree Forest"] = 397,
							["Spider Field"] = 148,
							["Cactus Field"] = 294,
							["Mushroom Field"] = 165,
							["Pineapple Patch"] = 1166,
							["Blue Flower Field"] = 376,
							["Bamboo Field"] = 324,
							["Rose Field"] = 506,
							["Clover Field"] = 503
						},
						["Mushroom Field"] = {
							["Pine Tree Forest"] = 858,
							["Spider Field"] = 286,
							["Cactus Field"] = 616,
							["Strawberry Field"] = 402,
							["Rose Field"] = 555,
							["Blue Flower Field"] = 291,
							["Pineapple Patch"] = 1068,
							["Bamboo Field"] = 365,
							["Clover Field"] = 344
						},
						["Pineapple Patch"] = {
							["Pine Tree Forest"] = 923,
							["Spider Field"] = 433,
							["Cactus Field"] = 821,
							["Strawberry Field"] = 574,
							["Mushroom Field"] = 539,
							["Blue Flower Field"] = 383,
							["Bamboo Field"] = 266,
							["Rose Field"] = 1033,
							["Clover Field"] = 726
						},
						["Blue Flower Field"] = {
							["Pine Tree Forest"] = 796,
							["Spider Field"] = 362,
							["Cactus Field"] = 693,
							["Strawberry Field"] = 479,
							["Mushroom Field"] = 292,
							["Clover Field"] = 352,
							["Pineapple Patch"] = 729,
							["Rose Field"] = 735,
							["Bamboo Field"] = 433
						},
						["Bamboo Field"] = {
							["Pine Tree Forest"] = 674,
							["Spider Field"] = 184,
							["Cactus Field"] = 572,
							["Strawberry Field"] = 325,
							["Mushroom Field"] = 289,
							["Blue Flower Field"] = 150,
							["Pineapple Patch"] = 438,
							["Rose Field"] = 784,
							["Clover Field"] = 495
						},
						["Rose Field"] = {
							["Pine Tree Forest"] = 336,
							["Spider Field"] = 416,
							["Cactus Field"] = 361,
							["Strawberry Field"] = 313,
							["Mushroom Field"] = 271,
							["Blue Flower Field"] = 750,
							["Pineapple Patch"] = 1050,
							["Bamboo Field"] = 834,
							["Clover Field"] = 835
						},
						["Clover Field"] = {
							["Pine Tree Forest"] = 1012,
							["Spider Field"] = 370,
							["Cactus Field"] = 701,
							["Strawberry Field"] = 486,
							["Mushroom Field"] = 300,
							["Blue Flower Field"] = 127,
							["Pineapple Patch"] = 541,
							["Rose Field"] = 709,
							["Bamboo Field"] = 441
						}
					},
					Default = {
						["Pine Tree Forest"] = {
							["Bamboo Field"] = 581,
							["Spider Field"] = 407,
							["Cactus Field"] = 182,
							["Strawberry Field"] = 269,
							["Mushroom Field"] = 432,
							["Blue Flower Field"] = 634,
							["Pineapple Patch"] = 860,
							["Rose Field"] = 334,
							["Clover Field"] = 771
						},
						["Spider Field"] = {
							["Pine Tree Forest"] = 495,
							["Cactus Field"] = 392,
							["Strawberry Field"] = 145,
							["Mushroom Field"] = 153,
							["Pineapple Patch"] = 618,
							["Blue Flower Field"] = 261,
							["Rose Field"] = 604,
							["Bamboo Field"] = 182,
							["Clover Field"] = 424
						},
						["Cactus Field"] = {
							["Pine Tree Forest"] = 183,
							["Spider Field"] = 232,
							["Strawberry Field"] = 128,
							["Mushroom Field"] = 268,
							["Pineapple Patch"] = 844,
							["Blue Flower Field"] = 459,
							["Rose Field"] = 343,
							["Bamboo Field"] = 408,
							["Clover Field"] = 604
						},
						["Strawberry Field"] = {
							["Pine Tree Forest"] = 397,
							["Spider Field"] = 148,
							["Cactus Field"] = 294,
							["Mushroom Field"] = 164,
							["Pineapple Patch"] = 760,
							["Blue Flower Field"] = 376,
							["Bamboo Field"] = 324,
							["Rose Field"] = 506,
							["Clover Field"] = 502
						},
						["Mushroom Field"] = {
							["Pine Tree Forest"] = 719,
							["Spider Field"] = 286,
							["Cactus Field"] = 616,
							["Strawberry Field"] = 402,
							["Rose Field"] = 829,
							["Blue Flower Field"] = 291,
							["Pineapple Patch"] = 801,
							["Bamboo Field"] = 365,
							["Clover Field"] = 344
						},
						["Pineapple Patch"] = {
							["Pine Tree Forest"] = 919,
							["Spider Field"] = 428,
							["Cactus Field"] = 816,
							["Strawberry Field"] = 569,
							["Mushroom Field"] = 535,
							["Blue Flower Field"] = 383,
							["Bamboo Field"] = 261,
							["Rose Field"] = 1029,
							["Clover Field"] = 726
						},
						["Blue Flower Field"] = {
							["Pine Tree Forest"] = 796,
							["Spider Field"] = 362,
							["Cactus Field"] = 693,
							["Strawberry Field"] = 479,
							["Mushroom Field"] = 292,
							["Clover Field"] = 348,
							["Pineapple Patch"] = 870,
							["Rose Field"] = 906,
							["Bamboo Field"] = 433
						},
						["Bamboo Field"] = {
							["Pine Tree Forest"] = 674,
							["Spider Field"] = 184,
							["Cactus Field"] = 572,
							["Strawberry Field"] = 325,
							["Mushroom Field"] = 289,
							["Blue Flower Field"] = 150,
							["Pineapple Patch"] = 438,
							["Rose Field"] = 784,
							["Clover Field"] = 495
						},
						["Rose Field"] = {
							["Pine Tree Forest"] = 336,
							["Spider Field"] = 416,
							["Cactus Field"] = 361,
							["Strawberry Field"] = 313,
							["Mushroom Field"] = 271,
							["Blue Flower Field"] = 522,
							["Pineapple Patch"] = 1027,
							["Bamboo Field"] = 590,
							["Clover Field"] = 576
						},
						["Clover Field"] = {
							["Pine Tree Forest"] = 799,
							["Spider Field"] = 365,
							["Cactus Field"] = 696,
							["Strawberry Field"] = 482,
							["Mushroom Field"] = 300,
							["Blue Flower Field"] = 127,
							["Pineapple Patch"] = 872,
							["Rose Field"] = 913,
							["Bamboo Field"] = 436
						}
					},
					Jump = {
						["Pine Tree Forest"] = {
							["Bamboo Field"] = 581,
							["Spider Field"] = 407,
							["Cactus Field"] = 182,
							["Strawberry Field"] = 269,
							["Mushroom Field"] = 432,
							["Blue Flower Field"] = 634,
							["Pineapple Patch"] = 860,
							["Rose Field"] = 334,
							["Clover Field"] = 729
						},
						["Spider Field"] = {
							["Pine Tree Forest"] = 495,
							["Cactus Field"] = 392,
							["Strawberry Field"] = 145,
							["Mushroom Field"] = 153,
							["Pineapple Patch"] = 618,
							["Blue Flower Field"] = 261,
							["Rose Field"] = 419,
							["Bamboo Field"] = 182,
							["Clover Field"] = 359
						},
						["Cactus Field"] = {
							["Pine Tree Forest"] = 183,
							["Spider Field"] = 232,
							["Strawberry Field"] = 128,
							["Mushroom Field"] = 268,
							["Pineapple Patch"] = 844,
							["Blue Flower Field"] = 459,
							["Rose Field"] = 343,
							["Bamboo Field"] = 408,
							["Clover Field"] = 557
						},
						["Strawberry Field"] = {
							["Pine Tree Forest"] = 397,
							["Spider Field"] = 148,
							["Cactus Field"] = 294,
							["Mushroom Field"] = 164,
							["Pineapple Patch"] = 760,
							["Blue Flower Field"] = 376,
							["Bamboo Field"] = 324,
							["Rose Field"] = 328,
							["Clover Field"] = 460
						},
						["Mushroom Field"] = {
							["Pine Tree Forest"] = 461,
							["Spider Field"] = 146,
							["Cactus Field"] = 358,
							["Strawberry Field"] = 163,
							["Rose Field"] = 289,
							["Blue Flower Field"] = 291,
							["Pineapple Patch"] = 725,
							["Bamboo Field"] = 289,
							["Clover Field"] = 302
						},
						["Pineapple Patch"] = {
							["Pine Tree Forest"] = 919,
							["Spider Field"] = 428,
							["Cactus Field"] = 816,
							["Strawberry Field"] = 569,
							["Mushroom Field"] = 535,
							["Blue Flower Field"] = 383,
							["Bamboo Field"] = 261,
							["Rose Field"] = 819,
							["Clover Field"] = 661
						},
						["Blue Flower Field"] = {
							["Pine Tree Forest"] = 741,
							["Spider Field"] = 313,
							["Cactus Field"] = 638,
							["Strawberry Field"] = 441,
							["Mushroom Field"] = 292,
							["Clover Field"] = 283,
							["Pineapple Patch"] = 518,
							["Rose Field"] = 533,
							["Bamboo Field"] = 162
						},
						["Bamboo Field"] = {
							["Pine Tree Forest"] = 674,
							["Spider Field"] = 184,
							["Cactus Field"] = 572,
							["Strawberry Field"] = 325,
							["Mushroom Field"] = 289,
							["Blue Flower Field"] = 150,
							["Pineapple Patch"] = 438,
							["Rose Field"] = 573,
							["Clover Field"] = 430
						},
						["Rose Field"] = {
							["Pine Tree Forest"] = 336,
							["Spider Field"] = 403,
							["Cactus Field"] = 361,
							["Strawberry Field"] = 313,
							["Mushroom Field"] = 271,
							["Blue Flower Field"] = 522,
							["Pineapple Patch"] = 994,
							["Bamboo Field"] = 557,
							["Clover Field"] = 534
						},
						["Clover Field"] = {
							["Pine Tree Forest"] = 743,
							["Spider Field"] = 365,
							["Cactus Field"] = 641,
							["Strawberry Field"] = 444,
							["Mushroom Field"] = 300,
							["Blue Flower Field"] = 127,
							["Pineapple Patch"] = 625,
							["Rose Field"] = 530,
							["Bamboo Field"] = 269
						}
					}
				}
				t10:Add("antiafk", LocalPlayer.Idled:Connect(function()
					VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
					wait(1)
					VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
				end))
				if _G.disablehive then
					u108 = 35
					t2.gates = {}
				else
					local function v488(p132)
						local v489 = workspace.Honeycombs:FindFirstChild("Hive" .. p132)
						if v489 and not v489.Owner.Value then
							for i_ = 1, 4 do
								if Humanoid.Health == 0 then
									LocalPlayer.CharacterAdded:Wait()
									wait(1)
								end
								if v133(nil, v489.patharrow.Base.Position, "Hive" .. p132) then
									local v491, v492 = u60(t11.HivesText, LocalPlayer, v489.Platform.Value)
									if v491 ~= "Claim Hive" or v492 == "Red" then
										continue
									end
									u60(t11.Hives, LocalPlayer, v489.Platform.Value)
									local now2 = os.clock()
									while not LocalPlayer:FindFirstChild("Honeycomb") and os.clock()- now2 < 4 do
										RunService.Heartbeat:Wait()
									end
									if LocalPlayer:FindFirstChild("Honeycomb") then
										return true
									end
								end
							end
						end
					end
					while not LocalPlayer:FindFirstChild("Honeycomb") do
						if RunService.Heartbeat:Wait() and (not _G.hive or not v488(_G.hive)) then
							local n16 = 6
							local n17 = 1
							local n18 = - 1
							local v497
							if _G.hive then
								n16 = 1
								n17 = 6
								n18 = 1
							end
							for i_ = n16, n17, n18 do
								if LocalPlayer:FindFirstChild("Honeycomb") or v488(i_) then
									v497 = true
									break
								end
							end
							if not v497 then
								continue
							end
						end
						break
					end
					while LocalPlayer.SpawnPos.Value.Position.Y < 0 do
						RunService.Heartbeat:Wait()
					end
					local v499 = u60(ClientStatCache.Get)
					u108 = u60(t11.StatTools.CountBees, v499) or 0
					Value2 = LocalPlayer.Honeycomb.Value
					t2.gates = {}
					for _, v in ipairs({
							"Red HQ",
							"Blue HQ",
							"Dapper Shop",
							"Badge Guild",
							"Ace Room"
						}) do
						local HideRequirements = require(workspace.Toys[v].HideRequirements)
						if u60(t11.StatReqs, v499, HideRequirements) then
							t2.gates[string.gsub(v, " ", "")] = true
						end
					end
				end
				t16 = {
					Modifier = function(p133, p134)
						if string.find(p133, "+Passive:", 1, true) then
							return "+Passive:"
						end
						if string.find(p133, "-%d*%%") then
							return "-%"
						end
						if string.find(p133, "%%") then
							return "+%"
						end
						if p134 == "Add" or string.find(p133, "+", 1, true) then
							return "+"
						end
						return "x"
					end,
					ShouldReplace = function(p135, p136, p137)
						local v503
						for k, v in p135 do
							if k ~= "Type" then
								local v506, v507, v508 = pairs(v)
								local v509 = geniter(v506, v507, v508)
								while true do
									local v510 = table.pack(v509())
									if not v510[1] then
										break
									elseif v510[2] ~= "Amount" and (v510[3])[1] then
										v503 = true
										break
									end
								end
							end
						end
						if not v503 then
							t6.status(true)
							u43("Auto " .. p136, "No mods configured")
							return "disable"
						end
						local t47 = {}
						local v512 = t11.AmuletTypes[p136]
						if p137 then
							for _, mod in ipairs(p137[1].Mods) do
								local v515 = u60(t11.StatModifiers.Description, mod)
								table.insert(t47, v515)
							end
						else
							for match in string.gmatch(LocalPlayer.PlayerGui.ScreenGui.RewardsPopUp.AmuletFrame.InfoNew.Text, "[^\r\n]+") do
								table.insert(t47, match)
							end
						end
						for k, v in p135 do
							if k == "Type" then
								continue
							end
							local n19 = 0
							local n20 = 0
							local n21 = 0
							local n22 = 0
							local v523 = v512.Mods[tonumber(string.sub(k, 2))]
							local Select = v523 and v523.Select or 1
							if type_(Select) == "function" then
								Select = 2
							end
							local v525, v526, v527 = pairs(v)
							for k2, v2 in v525, v526, v527 do
								if k2 ~= "Amount" and v2[1] then
									n19 += 1
									if v2[2] then
										n21 += 1
									end
								end
							end
							if Select < n21 then
								u43("Auto " .. p136, "Required mods exceed pool amount")
								return "disable"
							end
							if not (n19 > 0) then
								continue
							end
							local v530 = n19
							if Select < v530 then
								v530 = Select
							end
							local v531, v532, v533 = pairs(v)
							for k2, v2 in v531, v532, v533 do
								if k2 == "Amount" or not v2[1] then
									continue
								end
								for _, v3 in ipairs(t47) do
									if string.match(v3, "%s(.+)") == string.match(k2, "%s(.+)") and t16.Modifier(v3) == t16.Modifier(k2) then
										local v538 = string.match(string.gsub(v3, ",", ""), "([x+%-]?%d+%.?%d*)(%%?) (.+)")
										if v538 then
											local v541 = tonumber(string.sub(v538, 2)) or tonumber(v538)
											if v2[2] then
												n22 += 1
											end
											if v2[3] <= v541 then
												n20 += 1
												break
											end
										elseif string.match(v3, "%+Passive: (.+)") then
											n20 += 1
											break
										end
									end
								end
								if n20 == v530 and n22 == n21 then
									break
								end
							end
							if n20 ~= v530 or n22 ~= n21 then
								return
							end
						end
						return true
					end
				}
				v73 = function(p138)
					t9:Cancel("discard")
					if not p138 or not t12.toys.stickers2 then
						return
					end
					local stickers = u60(ClientStatCache.Get, nil, "Stickers")
					t9:Add("discard", function()
						for _, v in ipairs({
								"Book",
								"Inbox"
							}) do
							for _, v2 in ipairs(stickers[v]) do
								if not t12 then
									return
								end
								local v547 = u60(v2.GetTypeName, v2)
								if v547 and not (string.find(v547, "Star Sign", 1, true) or string.find(v547, "Cub Skin", 1, true) or string.find(v547, "Hive Skin", 1, true) or not t12.toys.stickers2[v547]) then
									t6.log("Discarding", v547)
									Events.StickerDiscard:FireServer(v2)
									wait(0.25)
								end
							end
						end
					end)
				end
				v137 = function(p139)
					local v548 = u60(ClientMonsterTools.GetSpawnerCooldown, p139)
					if not v548 then
						return
					end
					local v549 = u60(ClientStatCache.Get, nil, {
						"MonsterTimes",
						p139
					})
					if v549 and not (v548 < os.time()- v549) then
						return
					end
					return true
				end
				t17 = {
					blacklist = {},
					map = {
						Basic = "Memory Match",
						BadgeGuild = "Mega Memory Match",
						Night = "Night Memory Match",
						["35Zone"] = "Extreme Memory Match",
						Winter = "Winter Memory Match"
					},
					Get = function(p140, p141, p142, p143, p144)
						local t48
						local t49
						local n23 = 0
						for i_, v in ipairs(p140) do
							if not p141[i_] then
								local ObjCard = v.StageGrow.StagePop.StageFlip.ObjCard.ObjContent.GuiTile.StageGrow.StagePop.StageFlip.ObjCard
								local TextCount = ObjCard.ObjContent.ObjImage:FindFirstChild("TextCount")
								if TextCount then
									local tonumber_ = tonumber
									local v558 = string.gsub(ObjCard.ObjContent.ObjImage.TextCount.Text, "x", "")
									TextCount = tonumber_(v558)
								end
								TextCount = TextCount or 1
								local v559 = string.match(ObjCard.ObjContent.ObjImage.Image, "%d+")
								if p142 ~= "3690982763" and p142 == v559 and p143 == TextCount and (not p144 or ObjCard.ObjBorder.Visible) then
									n23 += 1
									if t48 then
										t49 = {
											v,
											i_
										}
										break
									end
									t48 = {
										v,
										i_
									}
								end
							end
						end
						return n23, t48, t49
					end,
					Do = function(p145, p146, p147, p148, p149)
						local CountLabel = p147.ChancesFrame.CountLabel
						local n24 = 0
						local t50 = {}
						for _, v in ipairs(p148) do
							local ObjCard = v.StageGrow.StagePop.StageFlip.ObjCard.ObjContent.GuiTile.StageGrow.StagePop.StageFlip.ObjCard
							local TextCount = ObjCard.ObjContent.ObjImage:FindFirstChild("TextCount")
							if TextCount then
								local tonumber_ = tonumber
								local v568 = string.gsub(ObjCard.ObjContent.ObjImage.TextCount.Text, "x", "")
								TextCount = tonumber_(v568)
							end
							TextCount = TextCount or 1
							local v569 = string.match(ObjCard.ObjContent.ObjImage.Image, "%d+")
							if v569 ~= "3690982763" then
								local v570, v571, v572 = p145.Get(p148, t50, v569, TextCount, true)
								if v570 == 2 then
									t50[v571[2] ] = true
									t50[v572[2] ] = true
								end
							end
						end
						local now2 = os.clock()
						local v574 = debug.getupvalue(t11.MemoryMatchManager, 2)
						if not v574 then
							t6.error("Active memory match game is nil")
							return
						end
						while not (p146.cancelled or v574.Grid.InputActive or not (os.clock()- now2 < 4)) do
							RunService.Heartbeat:Wait()
						end
						if p146.cancelled then
							return true
						end
						while true do
							if p146.cancelled or not (n24 < 20) or not (CountLabel.Text ~= "0" and #p148 > 0) then
								return
							end
							n24 += 1
							local v575
							local v576
							local t51 = {}
							for i_, v in ipairs(p148) do
								if not t50[i_] then
									local ObjCard = v.StageGrow.StagePop.StageFlip.ObjCard.ObjContent.GuiTile.StageGrow.StagePop.StageFlip.ObjCard
									local TextCount = ObjCard.ObjContent.ObjImage:FindFirstChild("TextCount")
									if TextCount then
										local tonumber_ = tonumber
										local v583 = string.gsub(ObjCard.ObjContent.ObjImage.TextCount.Text, "x", "")
										TextCount = tonumber_(v583)
									end
									TextCount = TextCount or 1
									local v584 = string.match(ObjCard.ObjContent.ObjImage.Image, "%d+")
									if v584 ~= "3690982763" then
										local v585, v586, v587 = p145.Get(p148, t50, v584, TextCount, false)
										if CountLabel.Text ~= "1" and (v585 == 1 or p145.blacklist[v584]) then
											t51[v] = true
										elseif v585 == 2 then
											v575 = v586
											v576 = v587
										end
									end
								end
							end
							if v575 and v576 then
								local ObjCard = v575[1].StageGrow.StagePop.StageFlip.ObjCard.ObjContent.GuiTile.StageGrow.StagePop.StageFlip.ObjCard
								local ObjCard2 = v576[1].StageGrow.StagePop.StageFlip.ObjCard.ObjContent.GuiTile.StageGrow.StagePop.StageFlip.ObjCard
								local now3 = os.clock()
								if not ObjCard.ObjBorder.Visible then
									u60(t11.MemoryMatch, v574, u60(v574.Grid.GetTileAtIndex, v574.Grid, v575[2]))
									while not (p146.cancelled or v574.Grid.InputActive or v574.Finished or not (os.clock()- now3 < 2)) do
										RunService.Heartbeat:Wait()
									end
									if p146.cancelled then
										return true
									end
									wait(0.15)
								end
								if not ObjCard2.ObjBorder.Visible then
									u60(t11.MemoryMatch, v574, u60(v574.Grid.GetTileAtIndex, v574.Grid, v576[2]))
									while not (p146.cancelled or v574.Grid.InputActive or v574.Finished or not (os.clock()- now3 < 2)) do
										RunService.Heartbeat:Wait()
									end
									if p146.cancelled then
										return true
									end
									wait(0.15)
								end
								t50[v575[2] ] = true
								t50[v576[2] ] = true
								continue
							end
							local v591 = math.random(#p148)
							local v592 = p148[v591]
							local n25 = 0
							while t51[v592] or t50[v591] do
								if not p149 and n25 > 100 then
									return p145:Do(p146, p147, p148, true)
								end
								n25 += 1
								v591 = math.random(#p148)
								v592 = p148[v591]
							end
							local now3 = os.clock()
							u60(t11.MemoryMatch, v574, u60(v574.Grid.GetTileAtIndex, v574.Grid, v591))
							while not (p146.cancelled or v574.Grid.InputActive or v574.Finished or not (os.clock()- now3 < 2)) do
								RunService.Heartbeat:Wait()
							end
							if p146.cancelled then
								break
							end
							wait(0.15)
						end
						return true
					end
				}
				t18 = {
					treasureIds = {},
					treasureIcons = {},
					tokensmap = {},
					field = {},
					rare = {},
					precise = {},
					precisegroup = {},
					collected = {},
					mark = setmetatable({}, {__mode = "k"}),
					precisemark = setmetatable({}, {__mode = "k"}),
					balloon = setmetatable({}, {__mode = "k"}),
					bloom = setmetatable({}, {__mode = "k"}),
					bubble = {},
					cloud = setmetatable({}, {__mode = "k"}),
					shower = {},
					snowflake = {},
					snowflakeTrack = setmetatable({}, {__mode = "k"}),
					snowflakeBlacklist = setmetatable({}, {__mode = "k"}),
					snowflakePosBlacklist = {},
					snowflakeFirstSeen = setmetatable({}, {__mode = "k"}),
					sprout = setmetatable({}, {__mode = "k"}),
					flame = {},
					fuzzbomb = setmetatable({}, {__mode = "k"}),
					guiding = setmetatable({}, {__mode = "k"}),
					crabcoconut = {},
					combococonut = {},
					coconut = {},
					dupedtokens = setmetatable({}, {__mode = "k"}),
					dupedsmiley = setmetatable({}, {__mode = "k"}),
					dupedbear = setmetatable({}, {__mode = "k"}),
					puffshroom = setmetatable({}, {__mode = "k"}),
					puffshroomspore = {},
					leaves = setmetatable({}, {__mode = "k"}),
					antfire = setmetatable({}, {__mode = "k"}),
					snowballs = setmetatable({}, {__mode = "k"}),
					spikes = setmetatable({}, {__mode = "k"}),
					avoid = {},
					cogsaw = {},
					rbcmap = {},
					goldcog = {},
					cog = {},
					cogturret = {},
					mech = {},
					megamech = {},
					partycog = {},
					partycogturret = {},
					partymech = {},
					partymegamech = {},
					mob = setmetatable({}, {__mode = "k"}),
					killtimes = {},
					cococrab = setmetatable({}, {__mode = "k"}),
					kingbeetle = setmetatable({}, {__mode = "k"}),
					stumpsnail = setmetatable({}, {__mode = "k"}),
					tunnelbear = setmetatable({}, {__mode = "k"}),
					aphid = setmetatable({}, {__mode = "k"}),
					stickbug = setmetatable({}, {__mode = "k"}),
					snowbear = setmetatable({}, {__mode = "k"}),
					windymob = setmetatable({}, {__mode = "k"}),
					commando = setmetatable({}, {__mode = "k"}),
					vicious = setmetatable({}, {__mode = "k"}),
					viciousgifted = setmetatable({}, {__mode = "k"}),
					grenades = setmetatable({}, {__mode = "k"}),
					totems = setmetatable({}, {__mode = "k"}),
					stickbugtext = setmetatable({}, {__mode = "k"}),
					fireflies = {},
					meteors = setmetatable({}, {__mode = "k"}),
					meteorfx = {},
					meteorState = {
						lastImpactAt = nil,
						lastAnySeenAt = nil,
						cancel = nil,
						fieldLastImpact = {},
						fieldLastSeen = {}
					},
					toolWidths = {
						shurikenLast = nil,
						shurikenMin = nil,
						shurikenMax = nil,
						shurikenSamples = 0,
						waveLast = nil,
						waveMin = nil,
						waveMax = nil,
						waveSamples = 0,
						seenEvents = 0,
						lastFXName = nil,
						lastKeys = nil,
						fallbackWidth = 10,
						shurikenFallbackWidth = 4.5
					},
					triangulate = setmetatable({}, {__mode = "k"}),
					puppyball = setmetatable({}, {__mode = "k"}),
					spinner = setmetatable({}, {__mode = "k"}),
					tornado = setmetatable({}, {__mode = "k"}),
					crabcocodisk = setmetatable({}, {__mode = "k"}),
					traps = setmetatable({}, {__mode = "k"})
				}
				t19 = {
					rareMode = function(icon, rainbow)
						local settings = t12.detected
						if settings.tprare and (t19.rares[icon] or rainbow and t19.rares.Sticker) then
							return "tp"
						end
					end,
					autofarm = {
						["11804999942"] = true,
						["2319083910"] = true,
						["1674871631"] = true,
						["5877939956"] = true,
						["2000457501"] = true,
						["1104415222"] = true,
						["1472425802"] = true,
						["1472580249"] = true,
						["1472532912"] = true,
						["2032949183"] = true,
						["1472491940"] = true,
						["1489734171"] = true,
						["1837410537"] = true,
						["2652364563"] = true,
						["2652424740"] = true,
						["6077288982"] = true
					},
					duped = {
						["2000457501"] = true,
						["1104415222"] = true,
						["6077288982"] = true
					},
					sprout = {
						["1471848094"] = true,
						["1471849394"] = true,
						["1471850677"] = true,
						["4520739302"] = true,
						["1987253833"] = true,
						["1987257040"] = true,
						["1987255318"] = true,
						["6134473023"] = true,
						["8277780065"] = true,
						["8277781666"] = true,
						["8277783113"] = true,
						["8310376128"] = true,
						["2319943273"] = true,
						["2495935291"] = true,
						["2495936060"] = true,
						["4483267595"] = true,
						["4483236276"] = true,
						["3030569073"] = true,
						["2028603146"] = true,
						["2545746569"] = true,
						["2529092020"] = true,
						["2504978518"] = true,
						["2584584968"] = true,
						["2542899798"] = true,
						["8054996680"] = true,
						["3027672238"] = true,
						["6299503651"] = true,
						["2306224708"] = true,
						["1674871631"] = true
					},
					rares = {
						["8310376128"] = true
					},
					dupedmap = {
						["rbxassetid://1472425802"] = "dupedbear",
						["rbxassetid://1472580249"] = "dupedbear",
						["rbxassetid://1472532912"] = "dupedbear",
						["rbxassetid://2032949183"] = "dupedbear",
						["rbxassetid://1472491940"] = "dupedbear",
						["rbxassetid://1489734171"] = "dupedbear",
						["rbxassetid://1837410537"] = "dupedbear",
						["rbxassetid://5877939956"] = "dupedsmiley"
					},
					morphs = {
						"Brown Bear Morph",
						"Black Bear Morph",
						"Polar Bear Morph",
						"Panda Bear Morph",
						"Gummy Bear Morph",
						"Mother Bear Morph",
						"Science Bear Morph"
					}
				}
				t9:Add("items", function()
					while t18 do
						local now2 = os.clock()
						local v596
						for k, v in t18.flame do
							if type(v) ~= "table" or type(v.End) ~= "number" or v.End ~= v.End or v.End <= now2 then
								t18.flame[k] = nil
							elseif v.End - 1 <= now2 then
								v.Active = false
								local v599 = v.End - now2
								v596 = v596 and math.min(v596, v599) or v599
							else
								local v600 = v.End - now2 - 1
								v596 = v596 and math.min(v596, v600) or v600
							end
						end
						if t18.bubble then
							for k, v in t18.bubble do
								if type(v) ~= "table"
									or type(v.At) ~= "number"
									or v.At ~= v.At
									or (now2 - v.At) > 12
									or (type(v.ExpireAt) == "number" and v.ExpireAt <= now2) then
									t18.bubble[k] = nil
								end
							end
						end
						for k, v in t18.tokensmap do
							local v603 = type(v) == "table" and v[5] or nil
							if type(v603) ~= "number" or v603 ~= v603 or v603 <= now2 then
								local v604 = type(v) == "table" and v[2] or nil
								local v605 = type(v) == "table" and v[3] or nil
								local v606 = type(v) == "table" and v[4] or nil
								local v607 = (type(v) == "table" and v[1]) and t18.field[v[1]] or nil
								t18.tokensmap[k] = nil
								if v607 then
									if v604 and v607[v604] then
										v607[v604][k] = nil
									end
									if v605 and v607[v605] then
										v607[v605][k] = nil
									end
									if v607.questloot then
										v607.questloot[k] = nil
									end
								end
								if v606 and t18[v606] then
									t18[v606][k] = nil
								end
							else
								local v608 = v603 - now2
								v596 = v596 and math.min(v596, v608) or v608
							end
						end
						if not _G._AtlasPruneInvalidTokens then
							do
								local _pColF, _pPf, _pLastAt = nil, nil, 0
								local _pDupedNames = {"dupedtokens", "dupedsmiley", "dupedbear"}
								local _pListNames = {"tokens", "priotokens"}
								local _pCapNames = {"treasureIds", "treasureIcons", "treasureAmounts", "_collectedTreasureIds", "_claimedTreasureSet", "_collectedTreasurePos"}
								local _pFxTables = {"shower", "crabcoconut", "combococonut", "coconut", "flame", "puffshroomspore", "meteorfx"}
								local function _pValidVec(v)
									if typeof(v) ~= "Vector3" then return false end
									return v.X == v.X and v.Y == v.Y and v.Z == v.Z
								end
								local function _pIsDeadPart(p, colF)
									if typeof(p) ~= "Instance" then return false end
									if not p.Parent or (colF and p.Parent ~= colF) then return true end
									if _G._AtlasCollectedParts and _G._AtlasCollectedParts[p] then return true end
									if _G._AtlasIsTokenExpired and _G._AtlasIsTokenExpired(p) then return true end
									if p:IsA("BasePart") then
										if p.Transparency >= 0.48 or (p.LocalTransparencyModifier and p.LocalTransparencyModifier >= 0.48) then return true end
										if not _pValidVec(p.Position) then return true end
										if _G._AtlasIsTokenUnderMap and _G._AtlasIsTokenUnderMap(p.Position) then return true end
										local sz = p.Size
										if (sz.X * sz.X + sz.Y * sz.Y + sz.Z * sz.Z) < 0.0025 then return true end
									end
									return false
								end
								_G._AtlasPruneInvalidTokens = function(nowC, _force, skipEspPrune)
									if not t18 then return 0 end
									nowC = nowC or os.clock()
									if not _force and (nowC - _pLastAt) < 0.60 then
										return 0
									end
									_pLastAt = nowC
									local removed = 0
									-- Prune expired combat tokens
									if type(t18.combattokens) == "table" and next(t18.combattokens) ~= nil then
										for k, info in t18.combattokens do
											if not info or (info.exp and info.exp <= nowC) or (info.pos and not _pValidVec(info.pos)) then
												t18.combattokens[k] = nil
												removed += 1
											end
										end
									end
									-- Prune dead Instance keys & expired Vector3 entries from t18.avoid / _avoidAt
									if type(t18.avoid) == "table" and next(t18.avoid) ~= nil then
										local avAt = t18._avoidAt
										for ak in t18.avoid do
											if (typeof(ak) == "Instance" and not ak.Parent) or (avAt and avAt[ak] and avAt[ak] <= nowC) then
												t18.avoid[ak] = nil
												if avAt then avAt[ak] = nil end
												removed += 1
											end
										end
										if type(avAt) == "table" then
											for ak, expAt in avAt do
												if t18.avoid[ak] == nil or (type(expAt) == "number" and expAt <= nowC) then
													avAt[ak] = nil
												end
											end
										end
									elseif type(t18._avoidAt) == "table" and next(t18._avoidAt) ~= nil then
										table.clear(t18._avoidAt)
									end
									-- Prune expired Vector3/ID-keyed FX tables so missed remove events never leak
									for fi = 1, #_pFxTables do
										local ft = t18[_pFxTables[fi]]
										if type(ft) == "table" and next(ft) ~= nil then
											for fk, fv in ft do
												if type(fv) ~= "table" or (type(fv.End) == "number" and (fv.End + 2.0) <= nowC) or (fv.Part and typeof(fv.Part) == "Instance" and not fv.Part.Parent) then
													ft[fk] = nil
													removed += 1
												end
											end
										end
									end
									if type(t18.field) == "table" then
										for _, fTbl in t18.field do
											local pt = type(fTbl) == "table" and fTbl.petal
											if type(pt) == "table" and next(pt) ~= nil then
												for pk, expP in pt do
													if type(expP) ~= "number" or expP <= nowC then
														pt[pk] = nil
														removed += 1
													end
												end
											end
										end
									end
									if type(t18.snowflakeBlacklist) == "table" then
										for k, expAt in t18.snowflakeBlacklist do
											if (typeof(k) == "Instance" and not k.Parent) or (type(expAt) == "number" and expAt <= nowC) then
												t18.snowflakeBlacklist[k] = nil
											end
										end
									end
									if type(t18.snowflakePosBlacklist) == "table" then
										for k, expAt in t18.snowflakePosBlacklist do
											if type(expAt) ~= "number" or expAt <= nowC then
												t18.snowflakePosBlacklist[k] = nil
											end
										end
									end
									-- Bound session caches to prevent slow long-uptime memory growth
									if type(t18._tokServerLife) == "table" then
										local srvCnt = 0
										for k, v in t18._tokServerLife do
											if type(v) ~= "table" or not v.exp or v.exp ~= v.exp or (v.exp + 1.5) <= nowC then
												t18._tokServerLife[k] = nil
												removed += 1
											else
												if v.claimed and typeof(v.claimed) == "Instance" and not v.claimed.Parent then
													v.claimed = nil
												end
												srvCnt += 1
											end
										end
										if srvCnt > 512 then
											table.clear(t18._tokServerLife)
										end
									end
									if type(t18._avoidSeenClaws) == "table" then
										local cc = 0
										for _ in t18._avoidSeenClaws do cc += 1 if cc > 64 then break end end
										if cc > 64 then table.clear(t18._avoidSeenClaws) end
									end
									if type(t18._spawnedTreasureById) == "table" then
										local tc = 0
										for _ in t18._spawnedTreasureById do tc += 1 if tc > 512 then break end end
										if tc > 512 then table.clear(t18._spawnedTreasureById) end
									end
									if type(t18._collectedTreasureVecs) == "table" and #t18._collectedTreasureVecs > 512 then
										local vecs = t18._collectedTreasureVecs
										local drop = #vecs - 256
										if type(t18._collectedTreasurePos) == "table" then
											for di = 1, drop do
												local vec = vecs[di]
												if typeof(vec) == "Vector3" then
													local pk = string.format("%d,%d,%d", math.floor(vec.X / 2 + 0.5), math.floor(vec.Y / 2 + 0.5), math.floor(vec.Z / 2 + 0.5))
													t18._collectedTreasurePos[pk] = nil
												end
											end
										end
										local keepN = #vecs - drop
										table.move(vecs, drop + 1, #vecs, 1)
										for ci = keepN + 1, #vecs do vecs[ci] = nil end
									end
									-- Prune stale blooms, marks, precisemarks, bubbles, and orphaned collected precise IDs
									if type(t18.bloom) == "table" and next(t18.bloom) ~= nil then
										local bCnt = 0
										for bk, bv in t18.bloom do
											if type(bv) ~= "table" or (bv.At and (nowC - bv.At) > 45) or (bv.Position and not _pValidVec(bv.Position)) then
												t18.bloom[bk] = nil
												removed += 1
											else
												bCnt += 1
											end
										end
										if bCnt > 200 then table.clear(t18.bloom) end
									end
									if type(t18.mark) == "table" and next(t18.mark) ~= nil then
										local mCnt = 0
										for mk, mv in t18.mark do
											local deadModel = (type(mv) == "table" and mv.Model ~= nil and (typeof(mv.Model) ~= "Instance" or not mv.Model.Parent))
											if type(mv) ~= "table" or deadModel or (mv.At and (nowC - mv.At) > 45) then
												t18.mark[mk] = nil
												if type(t18.precisemark) == "table" then t18.precisemark[mk] = nil end
												removed += 1
											else
												mCnt += 1
											end
										end
										if mCnt > 128 then
											table.clear(t18.mark)
											if type(t18.precisemark) == "table" then table.clear(t18.precisemark) end
										end
									elseif type(t18.precisemark) == "table" and next(t18.precisemark) ~= nil then
										table.clear(t18.precisemark)
									end
									if type(t18.bubble) == "table" and next(t18.bubble) ~= nil then
										for bk, bv in t18.bubble do
											if type(bv) ~= "table" or (bv.At and (nowC - bv.At) > 12) then
												t18.bubble[bk] = nil
												removed += 1
											end
										end
									end
									if type(t18.collected) == "table" and next(t18.collected) ~= nil then
										local prec = t18.precise
										for ck in t18.collected do
											if not (type(prec) == "table" and prec[ck]) then
												t18.collected[ck] = nil
												removed += 1
											end
										end
									end
									for ci = 1, #_pCapNames do
										local capName = _pCapNames[ci]
										local ct = t18[capName]
										if type(ct) == "table" then
											local nCt = 0
											for _ in ct do nCt += 1 if nCt > 600 then break end end
											if nCt > 600 then
												table.clear(ct)
												if capName == "_collectedTreasurePos" and type(t18._collectedTreasureVecs) == "table" then
													table.clear(t18._collectedTreasureVecs)
												end
											end
										end
									end
									-- Prune stale/stuck duped tokens
									for i = 1, 3 do
										local tbl = t18[_pDupedNames[i]]
										if type(tbl) == "table" then
											local dCnt = 0
											for k, info in tbl do
												local bad = (type(info) ~= "table")
												if not bad then
													local p = info.Position or info.Pos
													if p and (not _pValidVec(p) or (_G._AtlasIsTokenUnderMap and _G._AtlasIsTokenUnderMap(p))) then bad = true end
													local born = info.SpawnedAt or info.Start or info.At
													if born then
														local maxAge = (type(info.Dur) == "number" and info.Dur > 0) and (info.Dur + 3) or 22
														if (nowC - born) >= maxAge then bad = true end
													else
														info.Start = nowC
													end
													if info.ChargeStart and (nowC - info.ChargeStart) >= 4.5 then bad = true end
													if info.Part and (not info.Part.Parent or (_G._AtlasCollectedParts and _G._AtlasCollectedParts[info.Part]) or (info.Part:IsA("BasePart") and (info.Part.Transparency >= 0.55 or (info.Part.LocalTransparencyModifier and info.Part.LocalTransparencyModifier >= 0.55)))) then bad = true end
												end
												if bad then
													tbl[k] = nil
													removed += 1
												else
													dCnt += 1
												end
											end
											if dCnt > 128 then table.clear(tbl) end
										end
									end
									-- Clear orphaned smartBoost target if missing or expired
									if t18.smartBoostId and type(t18.tokensmap) == "table" and not t18.tokensmap[t18.smartBoostId] then
										if not t18.smartBoostDupedKey then
											t18.smartBoostId = nil
											t18.smartBoostTarget = nil
										end
									end
									-- Prune stale rare entries missing from tokensmap (preserve live _AtlasScanRareLoot instances)
									if type(t18.rare) == "table" and type(t18.tokensmap) == "table" then
										local rCnt = 0
										for k, info in t18.rare do
											local dropBad = false
											if type(info) ~= "table" then
												dropBad = true
											elseif info.inst then
												if not info.inst.Parent or (_G._AtlasCollectedParts and _G._AtlasCollectedParts[info.inst]) or (_G._AtlasIsTokenExpired and _G._AtlasIsTokenExpired(info.inst)) or (info.inst:IsA("BasePart") and (info.inst.Transparency >= 0.50 or (info.inst.LocalTransparencyModifier and info.inst.LocalTransparencyModifier >= 0.50) or (_G._AtlasIsTokenUnderMap and _G._AtlasIsTokenUnderMap(info.inst.Position)))) then
													dropBad = true
												end
											elseif not t18.tokensmap[k] then
												local bornR = info.scannedAt or info.At
												if not bornR then
													info.At = nowC
												elseif (nowC - bornR) > 12 then
													dropBad = true
												end
											end
											if dropBad then
												t18.rare[k] = nil
												removed += 1
											else
												rCnt += 1
											end
										end
										if rCnt > 128 then table.clear(t18.rare) end
									end
									-- Prune expired predicted lobs (with hard cap to prevent flood leaks)
									if type(t18.predictedLobs) == "table" and next(t18.predictedLobs) ~= nil then
										local lCnt = 0
										for k, info in t18.predictedLobs do
											if type(info) ~= "table" or not info.LandPos or (info.ExpireAt and info.ExpireAt <= nowC) or (info.Part and not info.Part.Parent) or (info.LandPos and not _pValidVec(info.LandPos)) then
												t18.predictedLobs[k] = nil
												removed += 1
											else
												lCnt += 1
											end
										end
										if lCnt > 48 then
											for k, info in t18.predictedLobs do
												if not info.FromFX then
													t18.predictedLobs[k] = nil
													lCnt -= 1
													if lCnt <= 36 then break end
												end
											end
											if lCnt > 64 then table.clear(t18.predictedLobs) end
										end
									end
									-- Prune expired FX snowflakes & dead snowflake part tracks
									if type(t18.snowflake) == "table" then
										for k, sv in t18.snowflake do
											if type(sv) ~= "table" or (sv.End and sv.End <= nowC) or (sv.Pos and not _pValidVec(sv.Pos)) then
												t18.snowflake[k] = nil
												removed += 1
											end
										end
									end
									if type(t18.snowflakeTrack) == "table" then
										if not _pPf or not _pPf.Parent then
											_pPf = workspace:FindFirstChild("Particles")
										end
										local pf = _pPf
										for part in t18.snowflakeTrack do
											if typeof(part) ~= "Instance" or not part.Parent or (pf and part.Parent ~= pf) or (part:IsA("BasePart") and part.Transparency >= 0.95) then
												t18.snowflakeTrack[part] = nil
												removed += 1
											end
										end
									end
									-- Prune definitely non-existent BasePart tokens from tokensmap / tokens / priotokens
									local colF = _pColF
									if not colF or not colF.Parent then
										colF = workspace:FindFirstChild("Collectibles")
										_pColF = colF
									end
									if type(t18.tokensmap) == "table" and next(t18.tokensmap) ~= nil then
										for k, v in t18.tokensmap do
											local p = (typeof(k) == "Instance" and k) or (type(v) == "table" and (v.Part or v.part or v.Instance)) or nil
											if p and _pIsDeadPart(p, colF) then
												t18.tokensmap[k] = nil
												if type(v) == "table" then
													local fObj = v[1] and t18.field and t18.field[v[1]]
													if fObj then
														if v[2] and fObj[v[2]] then fObj[v[2]][k] = nil end
														if v[3] and fObj[v[3]] then fObj[v[3]][k] = nil end
														if fObj.questloot then fObj.questloot[k] = nil end
													end
													if v[4] and t18[v[4]] then t18[v[4]][k] = nil end
												end
												removed += 1
											end
										end
									end
									-- Periodic sweep: remove orphaned IDs from t18.field buckets & stale killtimes
									if (nowC - (t18._lastFieldSweepAt or 0)) >= 10.0 then
										t18._lastFieldSweepAt = nowC
										local tMap = t18.tokensmap
										if type(t18.field) == "table" and type(tMap) == "table" then
											local _bNames = {"token", "bufftoken", "priotoken", "priotokenloot", "questloot", "treattoken", "tokenlink"}
											for _, fObj in t18.field do
												if type(fObj) == "table" then
													for bi = 1, #_bNames do
														local bTbl = fObj[_bNames[bi]]
														if type(bTbl) == "table" and next(bTbl) ~= nil then
															for bk in bTbl do
																if tMap[bk] == nil then
																	bTbl[bk] = nil
																	removed += 1
																end
															end
														end
													end
												end
											end
										end
										if type(t18.killtimes) == "table" and next(t18.killtimes) ~= nil then
											local nowEp = os.time()
											for sk, kt in t18.killtimes do
												if (typeof(sk) == "Instance" and not sk.Parent) or type(kt) ~= "number" or (nowEp - kt) > 7200 then
													t18.killtimes[sk] = nil
													removed += 1
												end
											end
										end
										if type(t18._nectarBarCache) == "table" and next(t18._nectarBarCache) ~= nil then
											for nk, nv in t18._nectarBarCache do
												if type(nv) ~= "table" or not nv.bar or not nv.bar.Parent or (nv.bg and not nv.bg.Parent) then
													t18._nectarBarCache[nk] = nil
													removed += 1
												end
											end
										end
									end
									for i = 1, 2 do
										local arr = t18[_pListNames[i]]
										if type(arr) == "table" then
											for idx = #arr, 1, -1 do
												local v = arr[idx]
												local p = (typeof(v) == "Instance" and v) or (type(v) == "table" and (v.Part or v.part or v.Instance)) or nil
												if p and _pIsDeadPart(p, colF) then
													table.remove(arr, idx)
													removed += 1
												end
											end
										end
									end
									if not skipEspPrune and _G._AtlasTokenEspPrune then
										pcall(_G._AtlasTokenEspPrune, nowC)
									end
									return removed
								end
							end
						end
						pcall(_G._AtlasPruneInvalidTokens, now2, false)
						for k, v in t18.precise do
							if type(v) ~= "table" or type(v.End) ~= "number" or v.End ~= v.End or v.End <= now2 then
								t18.precise[k] = nil
								t18.precisegroup[k] = nil
								t18.collected[k] = nil
							else
								local v611 = v.End - now2
								v596 = v596 and math.min(v596, v611) or v611
							end
						end
						for k, v in t18.shower do
							if type(v) ~= "table" or type(v.End) ~= "number" or v.End ~= v.End or v.End <= now2 then
								t18.shower[k] = nil
							else
								local v614 = v.End - now2
								v596 = v596 and math.min(v596, v614) or v614
							end
						end
						if t18.meteorUtil and t18.meteorUtil.prune then
							local nextMeteorIn = t18.meteorUtil.prune(now2)
							if nextMeteorIn and nextMeteorIn > 0 then
								v596 = v596 and math.min(v596, nextMeteorIn) or nextMeteorIn
							end
						end
						if t18.snowflake then
							for k, v in t18.snowflake do
								if not v or (v.End and v.End <= now2) or (v.Part and not v.Part.Parent) then
									t18.snowflake[k] = nil
								end
							end
						end
						if t18.snowflakeTrack then
							for inst, tr in t18.snowflakeTrack do
								if not inst or not inst.Parent or (tr.lastTime and now2 - tr.lastTime > 6) then
									t18.snowflakeTrack[inst] = nil
								end
							end
						end
						if t18.snowflakeBlacklist then
							for inst, exp in t18.snowflakeBlacklist do
								if not inst or not inst.Parent or exp <= now2 then
									t18.snowflakeBlacklist[inst] = nil
								end
							end
						end
						if t18.snowflakePosBlacklist then
							for pk, exp in t18.snowflakePosBlacklist do
								if exp <= now2 then
									t18.snowflakePosBlacklist[pk] = nil
								end
							end
						end
						if t18.snowflakeFirstSeen then
							for inst, rec in t18.snowflakeFirstSeen do
								if not inst or not inst.Parent or (rec.seenAt and now2 - rec.seenAt > 180) then
									t18.snowflakeFirstSeen[inst] = nil
								end
							end
						end
						for k, v in t18.crabcoconut do
							if type(v) ~= "table" or type(v.End) ~= "number" or v.End ~= v.End or v.End <= now2 then
								t18.crabcoconut[k] = nil
							else
								local v617 = v.End - now2
								v596 = v596 and math.min(v596, v617) or v617
							end
						end
						for k, v in t18.combococonut do
							if type(v) ~= "table" or type(v.End) ~= "number" or v.End ~= v.End or v.End <= now2 then
								t18.combococonut[k] = nil
							else
								local v620 = v.End - now2
								v596 = v596 and math.min(v596, v620) or v620
							end
						end
						for k, v in t18.coconut do
							if type(v) ~= "table" or type(v.End) ~= "number" or v.End ~= v.End or v.End <= now2 then
								t18.coconut[k] = nil
							else
								local v623 = v.End - now2
								v596 = v596 and math.min(v596, v623) or v623
							end
						end
						for k in t18.cogsaw do
							if type(k) ~= "table" or type(k.End) ~= "number" or k.End ~= k.End or k.End <= now2 then
								t18.cogsaw[k] = nil
							else
								local v625 = k.End - now2
								v596 = v596 and math.min(v596, v625) or v625
							end
						end
						for k, v in t18.puffshroomspore do
							if type(v) ~= "table" or type(v.End) ~= "number" or v.End ~= v.End or v.End <= now2 then
								t18.puffshroomspore[k] = nil
							else
								local v628 = v.End - now2
								v596 = v596 and math.min(v596, v628) or v628
							end
						end
						for _, v in t18.field do
							for k, v2 in v.petal do
								if type(v2) ~= "number" or v2 ~= v2 or v2 <= now2 then
									v.petal[k] = nil
								else
									local v633 = v2 - now2
									v596 = v596 and math.min(v596, v633) or v633
								end
							end
						end
						-- Prune dead Instance keys & expired server-life entries so strong tables never grow over long sessions
						local _dt
						for _ti = 1, 19 do
							if _ti == 1 then _dt = t18.crabcocodisk
							elseif _ti == 2 then _dt = t18.traps
							elseif _ti == 3 then _dt = t18.grenades
							elseif _ti == 4 then _dt = t18.spinner
							elseif _ti == 5 then _dt = t18.tornado
							elseif _ti == 6 then _dt = t18.triangulate
							elseif _ti == 7 then _dt = t18.totems
							elseif _ti == 8 then _dt = t18.stickbugtext
							elseif _ti == 9 then _dt = t18.guiding
							elseif _ti == 10 then _dt = t18.fuzzbomb
							elseif _ti == 11 then _dt = t18.leaves
							elseif _ti == 12 then _dt = t18.antfire
							elseif _ti == 13 then _dt = t18.snowballs
							elseif _ti == 14 then _dt = t18.spikes
							elseif _ti == 15 then _dt = t18.balloon
							elseif _ti == 16 then _dt = t18.cloud
							elseif _ti == 17 then _dt = t18.mob
							elseif _ti == 18 then _dt = t18.meteorfx
							else _dt = t18.meteors end
							if type(_dt) == "table" and next(_dt) ~= nil then
								for _dk in _dt do
									if typeof(_dk) == "Instance" and not _dk.Parent then
										_dt[_dk] = nil
									end
								end
							end
						end
						if type(t18._tokServerLife) == "table" and (now2 - (t18._tokServerPruneAt or 0)) >= 2.0 then
							t18._tokServerPruneAt = now2
							for _sk, _sv in t18._tokServerLife do
								if type(_sv) ~= "table" or not _sv.exp or (_sv.exp + 1.5) <= now2 then
									t18._tokServerLife[_sk] = nil
								end
							end
						end
						if (now2 - (t18._extraCachePruneAt or 0)) >= 15.0 then
							t18._extraCachePruneAt = now2
							if type(t18._nectarBarCache) == "table" then
								for _nk, _nv in t18._nectarBarCache do
									if type(_nv) ~= "table" or not _nv.bar or not _nv.bar.Parent then
										t18._nectarBarCache[_nk] = nil
									end
								end
							end
							if type(t18.meteorState) == "table" then
								local _fli = t18.meteorState.fieldLastImpact
								if type(_fli) == "table" then
									for _fk, _ft in _fli do
										if type(_ft) ~= "number" or (now2 - _ft) > 300 then _fli[_fk] = nil end
									end
								end
								local _fls = t18.meteorState.fieldLastSeen
								if type(_fls) == "table" then
									for _fk, _ft in _fls do
										if type(_ft) ~= "number" or (now2 - _ft) > 300 then _fls[_fk] = nil end
									end
								end
							end
							local _et
							for _ei = 1, 6 do
								if _ei == 1 then _et = t18.dupedtokens
								elseif _ei == 2 then _et = t18.dupedbear
								elseif _ei == 3 then _et = t18.dupedsmiley
								elseif _ei == 4 then _et = t18.bloom
								elseif _ei == 5 then _et = t18.mark
								else _et = t18.precisemark end
								if type(_et) == "table" and next(_et) ~= nil then
									local _isDupedTbl = (_ei <= 3)
									for _ek, _ev in _et do
										local _drop = (typeof(_ek) == "Instance" and not _ek.Parent)
										if not _drop and type(_ev) == "table" then
											if type(_ev.End) == "number" and _ev.End <= now2 then
												_drop = true
											elseif _isDupedTbl then
												local born = tonumber(_ev.Start) or tonumber(_ev.SpawnedAt) or tonumber(_ev.At)
												local maxAge = (type(_ev.Dur) == "number" and _ev.Dur > 0) and (_ev.Dur + 4) or 30
												if (born and (now2 - born) > maxAge) or (type(_ev.ChargeStart) == "number" and (now2 - _ev.ChargeStart) > 5) then
													_drop = true
												end
											end
										end
										if _drop then
											_et[_ek] = nil
										end
									end
								end
							end
						end
						local xflame = t1.tasks.xflame
						if xflame then
							if xflame <= now2 then
								t1.tasks.xflame = nil
							else
								local v635 = xflame - now2
								v596 = v596 and math.min(v596, v635) or v635
							end
						end
						if v596 then
							wait(math.clamp(v596, 0.05, 1))
						else
							wait(1)
						end
					end
				end)
				u138 = function()
					local FlowerZones = workspace.FlowerZones
					local autoquest = t12.autoquest
					local rbc = t12.rbc
					local t52 = {}
					local t53 = {}
					local t54 = {}
					for _, v in ipairs({
							"Blue Flower Field",
							"Clover Field",
							"Dandelion Field",
							"Sunflower Field",
							"Mushroom Field"
						}) do
						t13[v] = true
						if v ~= "Clover Field" then
							local ColorGroup = FlowerZones[v]:FindFirstChild("ColorGroup")
							if ColorGroup and ColorGroup.Value == "Blue" then
								t52[v] = 0
							elseif ColorGroup and ColorGroup.Value == "Red" then
								t53[v] = 0
							else
								t54[v] = 0
							end
						end
					end
					if u108 >= 5 then
						for _, v in ipairs({
								"Bamboo Field",
								"Spider Field",
								"Strawberry Field"
							}) do
							t13[v] = true
							local ColorGroup = FlowerZones[v]:FindFirstChild("ColorGroup")
							if ColorGroup and ColorGroup.Value == "Blue" then
								t52[v] = 5
							elseif ColorGroup and ColorGroup.Value == "Red" then
								t53[v] = 5
							else
								t54[v] = 5
							end
						end
					end
					if u108 >= 10 then
						for _, v in ipairs({
								"Pineapple Patch",
								"Stump Field"
							}) do
							t13[v] = true
							local ColorGroup = FlowerZones[v]:FindFirstChild("ColorGroup")
							if ColorGroup and ColorGroup.Value == "Blue" then
								t52[v] = 10
							elseif ColorGroup and ColorGroup.Value == "Red" then
								t53[v] = 10
							else
								t54[v] = 10
							end
						end
					end
					if u108 >= 15 then
						for _, v in ipairs({
								"Pine Tree Forest",
								"Rose Field",
								"Cactus Field",
								"Pumpkin Patch"
							}) do
							t13[v] = true
							if v ~= "Cactus Field" then
								local ColorGroup = FlowerZones[v]:FindFirstChild("ColorGroup")
								if ColorGroup and ColorGroup.Value == "Blue" then
									t52[v] = 15
								elseif ColorGroup and ColorGroup.Value == "Red" then
									t53[v] = 15
								else
									t54[v] = 15
								end
							end
						end
					end
					if u108 >= 25 then
						for _, v in ipairs({"Mountain Top Field"}) do
							t13[v] = true
						end
					end
					if u108 >= 35 then
						for _, v in ipairs({
								"Coconut Field",
								"Pepper Patch"
							}) do
							t13[v] = true
							local ColorGroup = FlowerZones[v]:FindFirstChild("ColorGroup")
							if ColorGroup and ColorGroup.Value == "Blue" then
								t52[v] = 35
							elseif ColorGroup and ColorGroup.Value == "Red" then
								t53[v] = 35
							else
								t54[v] = 35
							end
						end
					end
					t26 = {}
					t18.field = {
						none = {
							token = {},
							bufftoken = {},
							priotoken = {},
							priotokenloot = {},
							questloot = {},
							treattoken = {},
							tokenlink = {},
							petal = {}
						}
					}
					for k in t13 do
						local v660 = FlowerZones[k]
						local Size = v660.Size
						local vector32 = Vector3.new(Size.X * 0.5 + 5, Size.Y * 0.5 + 100, Size.Z * 0.5 + 5)
						if k == "Clover Field" then
							vector32 -= Vector3.new(5, 0, 0)
						elseif k == "Blue Flower Field" then
							vector32 -= Vector3.new(0, 0, 5)
						elseif k == "Stump Field" then
							vector32 -= Vector3.new(10, 0, 10)
						elseif k == "Pepper Patch" then
							vector32 += Vector3.new(0, 0, 10)
						end
						table.insert(t26, {
							name = k,
							min = v660.Position - vector32,
							max = v660.Position + vector32
						})
						t18.field[k] = {
							token = {},
							bufftoken = {},
							priotoken = {},
							priotokenloot = {},
							questloot = {},
							treattoken = {},
							tokenlink = {},
							petal = {}
						}
					end
					for _, v in ipairs({
							"blue",
							"red",
							"white"
						}) do
						local v665 = v == "blue" and t52 or v == "red" and t53 or t54
						t18[v .. "fieldsmap"] = v665
						local t55 = {}
						for k, v2 in v665 do
							table.insert(t55, {
								name = k,
								bees = v2
							})
						end
						table.sort(t55, function(p150, p151)
							return p150.bees > p151.bees
						end)
						local t56 = {}
						for i_ = #t55, 1, - 1 do
							table.insert(t56, t55[i_].name)
						end
						t18[v .. "fields"] = t56
						if not autoquest["best" .. v .. "field"] or not t13[autoquest["best" .. v .. "field"] ] then
							autoquest["best" .. v .. "field"] = t55[1].name
						end
						if not rbc["best" .. v .. "field"] or not t13[rbc["best" .. v .. "field"] ] then
							rbc["best" .. v .. "field"] = t55[1].name
						end
					end
				end
				u138()
				local Function = _AtlasCore.SafeConnFn(Events.ReceiveAlert.OnClientEvent)
				if Function and not isfunctionhooked(Function) then
					local v672
					v672 = hookfunction(Function, newcclosure(function(p152, p153, p154, p155)
						if t12.misc.anonymous then
							p152 = string.gsub(string.gsub(string.gsub(string.gsub(p152, LocalPlayer.Name .. "'s", "Your"), LocalPlayer.DisplayName .. "'s", "Your"), LocalPlayer.Name, "You"), LocalPlayer.DisplayName, "You")
							for _, player in ipairs(Players:GetPlayers()) do
								if player ~= LocalPlayer then
									p152 = string.gsub(string.gsub(p152, player.Name, "Someone"), player.DisplayName, "Someone")
								end
							end
						end
						v672(p152, p153, p154, p155)
						if p152 == "The Gummy Bee wants Gumdrops" then
							t18.gummybee = os.clock()
						elseif type(p152) == "string" and string.find(string.lower(p152), "spawned something weird", 1, true) then
							t18.genStickerSpawnedAt = os.clock()
							t18.genStickerActiveUntil = os.clock() + 65
							t18.genStickerCollected = false
							t18.genStickerAttempts = 0
							t1.tasks.rare = true
							if t6 and t6.status then
								t6.status(nil, "Star Stickers:", "Generator spawned sticker! Collecting...")
							end
							if u43 then
								pcall(u43, "Star Stickers", "Generator spawned sticker token! Walking to collect...")
							end
							if _G._AtlasScanGenStickerToken then
								task.defer(pcall, _G._AtlasScanGenStickerToken)
							end
							if t1.task1 and t1.task1.name ~= "starsticker" and t1.task1.name ~= "rare" and t1.priority and t1.priority.rare and t1.priority.rare < t1.task1.priority then
								t1.context.cancelled = true
							end
						elseif type(p152) == "string" and string.find(p152, "+1", 1, true) and string.find(p152, "Sticker", 1, true) then
							if _G._AtlasRecordStickerReceived then pcall(_G._AtlasRecordStickerReceived, p152) end
							if string.find(p152, "Star Amulet Generator", 1, true) or (t18.genStickerActiveUntil and os.clock() <= t18.genStickerActiveUntil) then
								t18.genStickerCollected = true
								t18.genStickerActiveUntil = nil
								t18.genStickerTargetPos = nil
								t18.genStickerAttempts = 0
								if type(t18.rare) == "table" then
									for rk, rv in t18.rare do
										if type(rv) == "table" and rv.genSticker then
											t18.rare[rk] = nil
										end
									end
								end
							end
							if _G.AtlasStarStickerRoller and _G.AtlasStarStickerRoller.active and _G.AtlasStarStickerRoller.onAlert then
								pcall(_G.AtlasStarStickerRoller.onAlert, p152)
							end
							if not t2.disconnect and t12.webhook.enabled and t12.webhook.stickers and t12.webhook.url ~= "" then
								u35.Send("Collected Sticker", string.gsub(p152, "%(Sent To Sticker Inbox%)", "") .. "\nTimestamp: <t:" .. os.time() .. ":R>")
							end
							if t12.toys.discard and t12.toys.stickers2 then
								v73()
							end
						elseif t12.toys.printer and string.find(p152, "...and got a", 1, true) then
							local Menus = LocalPlayer.PlayerGui.ScreenGui.Menus
							local Content = Menus.Children.Eggs.Content
							wait(1)
							if Content:FindFirstChild("EggRows") then
								u60(firesignal, Menus.ChildTabs["Eggs Tab"].MouseButton1Click)
							end
						elseif t12.beesmas.gummybeacon and string.find(p152, "Sights set on", 1, true) then
							local v677 = string.gsub(string.sub(p152, 32), "!\"", "")
							if t13[v677] then
								t18.gummybeacon = v677
								t1:Cancel("gummybeacon", true, t1.task1, "cancelled", true)
								wait(62)
								if t18 and t18.gummybeacon == v677 then
									t18.gummybeacon = nil
									t1.tasks.gummybeacon = nil
								end
							end
						end
						if type(p152) == "string" and _G._AtlasOnRuneAlert then
							local _lowA = string.lower(p152)
							if string.find(_lowA, "rune", 1, true) or string.find(_lowA, "руна", 1, true) or string.find(_lowA, "рун", 1, true) or string.find(_lowA, "anomaly", 1, true) then
								task.spawn(pcall, _G._AtlasOnRuneAlert, p152, nil)
							end
						end
					end))
					t4[Function] = true
				end
				t10.alerts = function(p156)
					if p156 and not t10:Get("alert") then
						t10:Add("alert", LocalPlayer.PlayerGui.ScreenGui.Alerts.ChildAdded:Connect(function(child)
							RunService.Heartbeat:Wait()
							local Text = child.Text
							if type(Text) == "string" and string.find(Text, "Sticker", 1, true) and string.find(Text, "+%d+") then
								if _G._AtlasRecordStickerReceived then pcall(_G._AtlasRecordStickerReceived, Text) end
							end
							if type(Text) == "string" and string.find(string.lower(Text), "spawned something weird", 1, true) then
								t18.genStickerSpawnedAt = os.clock()
								t18.genStickerActiveUntil = os.clock() + 65
								t18.genStickerCollected = false
								t18.genStickerAttempts = 0
								t1.tasks.rare = true
								if _G._AtlasScanGenStickerToken then
									task.defer(pcall, _G._AtlasScanGenStickerToken)
								end
							end
							if string.find(Text, "Science Bear", 1, true) and (string.find(Text, "I've managed to corrupt", 1, true) or string.find(Text, "It seems I was able to corrupt", 1, true) or string.find(Text, "Ah ha! My device is glitching out", 1, true)) then
								local v679
								for k in t13 do
									if string.find(Text, k, 1, true) then
										v679 = k
										break
									end
								end
								if v679 then
									t18.corruptedfield = v679
									task.delay(240, function()
										if t18 and t18.corruptedfield == v679 then
											t18.corruptedfield = nil
										end
									end)
								end
							end
						end))
					elseif not p156 then
						t10:Cancel("alert")
					end
				end
				local Function2 = _AtlasCore.SafeConnFn(Events.ServerOfferReward.OnClientEvent)
				do
					local RewardsPopUp = LocalPlayer.PlayerGui.ScreenGui.RewardsPopUp
					local Function3 = _AtlasCore.SafeConnFn(RewardsPopUp.NoButton.MouseButton1Click)
					local Function4 = _AtlasCore.SafeConnFn(RewardsPopUp.YesButton.MouseButton1Click)
					local function v685(p157)
						local _stkOn = (_G.AtlasStarStickerRoller and _G.AtlasStarStickerRoller.active) == true
						if u27 and (t12.autofarm.enabled or _stkOn) then
							local Type2 = p157[1].Type
							if t1.task1 and t1.task1.name == "starsticker" and _stkOn and (Type2 == "Bronze Star Amulet" or Type2 == "Gold Star Amulet" or Type2 == "Diamond Star Amulet") then
								t18[Type2] = os.clock()
								return
							end
							if not t12.autofarm.enabled then return end
							if t1.task1 and t1.task1.name == "amulet" and (Type2 == "Moon Amulet" or string.find(Type2, "Star Amulet", 1, true)) then
								if (not _stkOn) and t12.amulet.starenabled == true and string.find(Type2, "Star Amulet", 1, true) and t12.amulet.smartPopup16 ~= false and _G.AtlasSSAUpgrade and _G.AtlasSSAUpgrade.onRoll then
									local okSsa, isBetter = pcall(_G.AtlasSSAUpgrade.onRoll, p157, Type2, Function4, Function3)
									if okSsa and isBetter ~= nil then
										if isBetter then
											t5.ToggleSwitch(t8.toys.staramulet, false)
										else
											t18[Type2] = os.clock()
										end
										return
									end
								end
								local v687 = u60(t16.ShouldReplace, Type2 == "Moon Amulet" and t12.amulet.moon or t12.amulet.star, Type2, p157)
								if v687 == "disable" then
									t5.ToggleSwitch(Type2 == "Moon Amulet" and t8.toys.moonamulet or t8.toys.staramulet, false)
								elseif not v687 then
									t18[Type2] = os.clock()
								end
							else
								for _, v in ipairs({
										{
											"ant",
											"Ant Amulet",
											t8.combat.antamulet
										},
										{
											"cog",
											"Cog Amulet",
											t8.rbc.amulet
										},
										{
											"kb",
											"King Beetle Amulet",
											t8.combat.kbamulet
										},
										{
											"snail",
											"Shell Amulet",
											t8.combat.snailamulet
										}
									}) do
									if string.find(Type2, v[2], 1, true) then
										local v690 = t12.amulet[v[1] .. "2"]
										if v690 and t12.amulet[v[1] ] then
											local function _clickRewardBtnLegit(btnName, fallbackFn)
												task.wait(0.04 + math.random() * 0.04)
												local clicked = false
												local btn = RewardsPopUp and RewardsPopUp:FindFirstChild(btnName)
												if btn and firesignal then
													clicked = pcall(firesignal, btn.MouseButton1Click)
													if not clicked then
														clicked = pcall(firesignal, btn.Activated)
													end
												end
												if not clicked and fallbackFn then
													u60(fallbackFn)
												end
											end
											if t12.amulet[v[1] .. "old"] then
												_clickRewardBtnLegit("NoButton", Function3)
											elseif v690.P1 and v690.Type then
												local v691 = u60(t16.ShouldReplace, v690, Type2, p157)
												if v691 == "disable" then
													t5.ToggleSwitch(v[3], false)
												else
													_clickRewardBtnLegit(v691 and "YesButton" or "NoButton", v691 and Function4 or Function3)
												end
												t5.ToggleSwitch(v[3], false)
											else
												t5.ToggleSwitch(v[3], false)
											end
										end
										return
									end
								end
							end
						end
					end
					if Function2 and not isfunctionhooked(Function2) then
						local v692
						v692 = hookfunction(Function2, newcclosure(function(c, l, N)
							v692(c, l, N)
							v685(c)
						end))
						t4[Function2] = true
					end
				end
				local function v693(c)
					if not (c and c.Parent) or not (_AtlasCore and _AtlasCore.Active) then return end
					local l = c:WaitForChild("PlayerName", 2)
					if not l or l.Value ~= LocalPlayer.Name or not c.Parent or not (_AtlasCore and _AtlasCore.Active) then
						return
					end
					local b = c:WaitForChild("BalloonBody", 2)
					if not b or not c.Parent or not b.Parent or not (_AtlasCore and _AtlasCore.Active) then
						return
					end
					if t18 and t18.balloon then
						t18.balloon[c] = {Body = b}
					end
				end
				do
					t10.balloons = function(p158)
						if p158 and not t10:Get("balloons") then
							local FieldBalloons = workspace.Balloons:FindFirstChild("FieldBalloons")
							if not FieldBalloons then
								return
							end
							t10:Add("balloons", FieldBalloons.ChildAdded:Connect(v693))
							t10:Add("balloons2", FieldBalloons.ChildRemoved:Connect(function(c)
								t18.balloon[c] = nil
							end))
							t9:Add("balloons", function()
								for c, c in ipairs(FieldBalloons:GetChildren()) do
									v693(c)
								end
							end)
						elseif not p158 then
							local _baSmart = t12.assist and t12.assist.enabled and t12.assist.smartToolAim
							local _smartTide = ((t12.face and t12.face.smartToolAim) or _baSmart) and (not t12.face or t12.face.smartTideAim ~= false)
							if not (t12.autofarm.balloons or t12.face.balloons or t12.face.gballoons or _smartTide or (t12.autoquest and t12.autoquest.enabled and t12.autoquest.beesmasobjs ~= false)) then
								t10:Cancel("balloons")
								t10:Cancel("balloons2")
								t18.balloon = setmetatable({}, {__mode = "k"})
							end
						end
					end
				end
				local t57 = {
					["Black Bear"] = true,
					["Mother Bear"] = true,
					["Panda Bear"] = true,
					["Science Bear"] = true,
					["Dapper Bear"] = true,
					["Spirit Bear"] = true
				}
				local function v700(p159, p160)
					wait(0.5)
					local stats = u35.stats
					stats["Quests Done"] += 1
					local v702 = p159 == "CompleteQuest" and t11.QuestTypes[p160]
					local DisplayName = p159 == "CompleteQuest" and v702 and v702.DisplayName or p160
					local NPC = p159 == "CompleteQuest" and v702 and v702.NPC or p160
					local v705 = p159 == "CompleteQuestFromPool" and u60(ClientStatCache.Get, nil, {
						"Totals",
						"QuestPoolCounts",
						NPC
					})
					if p159 == "CompleteQuestFromPool" then
						local v706 = t11.QuestTypes[u60(ClientStatCache.Get, nil, {
							"Quests",
							"PoolLastQuests",
							NPC
						})]
						DisplayName = v706.DisplayName or v706.Name
					elseif t57[NPC] then
						for i_, event in ipairs(t11.NPCTypes[NPC].Events) do
							if event.Quest == DisplayName then
								v705 = i_
								break
							end
						end
					end
					local v709
					if NPC == "Polar Bear" then
						local polarPower
						polarPower, v709 = u60(BuffTile.GetBuffInfo, "Polar Power")
					end
					local Send = u35.Send
					local v712 = p159 == "CompleteQuestFromPool" and DisplayName or NPC .. ": " .. DisplayName
					local v713 = NPC == "Polar Bear"
					if v713 then
						v713 = "Polar Power: " ..(v709 or 0) .. " <:PolarPower:1290695100439072798>\n"
					end
					Send(v712, (v713 or v705 and "Total " .. string.gsub(NPC, "Bear 2", "Bear") .. " Quests: " .. v705 .. "\n" or "") .. "Timestamp: <t:" .. os.time() .. ":R>")
				end
				local ClientCall = require(Events).ClientCall
				if not isfunctionhooked(ClientCall) then
					local v715
					v715 = hookfunction(ClientCall, newcclosure(function(...)
						local t58 = {...}
						local v717 = t58[1]
						local v718 = t58[2]
						if (v717 == "CompleteQuest" or v717 == "CompleteQuestFromPool") and t2 and not t2.disconnect and t12.webhook.enabled and t12.webhook.questdone and t12.webhook.url ~= "" then
							n1 += 1
							t9:Add(n1, function()
								v700(v717, v718)
							end)
						else
							if v717 == "ConstructHiveCellFromEgg" then
								local v719 = table.pack(v715(...))
								local v720 = v719[1]
								local v721 = v719[3]
								local v722 = v719[4]
								local v723 = v719[5]
								if v719[2] then
									local v724 = u108
									local v725 = u60(ClientStatCache.Get)
									v725.Eggs[t58[4] ] = v720
									v725.Honeycomb = v721
									v725.DiscoveredBees = v722
									v725.Totals.EggUses = v723
									u60(t11.GateManager)
									u108 = u60(t11.StatTools.CountBees, v725) or 0
									u138()
									t2.gates = {}
									t18.giftedbasicnextwake = nil
									t18.mutationsnextwake = nil
									t18.rjnextwake = nil
									for _, v in ipairs({
											"Red HQ",
											"Blue HQ",
											"Dapper Shop",
											"Badge Guild",
											"Ace Room"
										}) do
										local HideRequirements = require(workspace.Toys[v].HideRequirements)
										if u60(t11.StatReqs, v725, HideRequirements) then
											t2.gates[string.gsub(v, " ", "")] = true
										end
									end
									if u42 and u42[2] then
										u60(u42[2], u42[1], t12.hive, "bee", v721)
									end
									if u108 % 5 == 0 then
										for _, field in ipairs(t8.fields) do
											local v731 = field[1]
											local v732 = field[2]
											u60(t5.RemoveAllDropdownItems, v731)
											local t59 = {}
											for k in t13 do
												table.insert(t59, k)
											end
											table.sort(t59)
											for _, v in ipairs(t59) do
												u60(t5.AddDropdownItem, v731, v732, v)
											end
										end
									end
									if v724 < 15 and u108 >= 15 then
										for _, v in ipairs({
												"quests",
												"rbc"
											}) do
											local cfgKey = (v == "quests") and "autoquest" or "rbc"
											local cfgTbl = t12 and t12[cfgKey]
											if cfgTbl and (not cfgTbl.bestbluefield or cfgTbl.bestbluefield == "") then
												u60(t5.SetDropdown, t8[v].bestbluefield, "Pine Tree Forest")
											end
											if cfgTbl and (not cfgTbl.bestredfield or cfgTbl.bestredfield == "") then
												u60(t5.SetDropdown, t8[v].bestredfield, "Rose Field")
											end
										end
									elseif v724 < 5 and u108 >= 5 then
										for _, v in ipairs({
												"quests",
												"rbc"
											}) do
											local cfgKey = (v == "quests") and "autoquest" or "rbc"
											local cfgTbl = t12 and t12[cfgKey]
											if cfgTbl and (not cfgTbl.bestbluefield or cfgTbl.bestbluefield == "") then
												u60(t5.SetDropdown, t8[v].bestbluefield, "Bamboo Field")
											end
											if cfgTbl and (not cfgTbl.bestredfield or cfgTbl.bestredfield == "") then
												u60(t5.SetDropdown, t8[v].bestredfield, "Strawberry Field")
											end
											if cfgTbl and (not cfgTbl.bestwhitefield or cfgTbl.bestwhitefield == "") then
												u60(t5.SetDropdown, t8[v].bestwhitefield, "Spider Field")
											end
										end
									end
								end
								return unpack(v719)
							end
							if v717 == "PlanterModelCollect" then
								local stats = u35.stats
								stats["Total Planters"] += 1
							elseif (v717 == "RuneEvent" and v718 ~= "List") or (type(v717) == "string" and string.find(string.lower(v717), "rune", 1, true) and v718 ~= "List") then
								local _rRes = table.pack(v715(...))
								if _G._AtlasOnRuneEventCall then
									task.spawn(pcall, _G._AtlasOnRuneEventCall, t58, _rRes)
								end
								return unpack(_rRes, 1, _rRes.n)
							end
						end
						return v715(...)
					end))
					t4[ClientCall] = true
				end
			end
			local function v742(c)
				local N = c:WaitForChild("Plane", 2)
				if N and t18 then
					local Z = v67(N.Position)
					if Z then
						t1.tasks.clouds = true
						if t1.task2 and not t1.context.avoid and t1.priority and t1.priority.clouds and t1.task2.priority and t1.priority.clouds < t1.task2.priority then
							t1.context.cancelled2 = true
						end
						t18.cloud[c] = {Plane = N, Field = Z}
					end
				end
			end
			t10.clouds = function(p161)
				if not p161 or t10:Get("clouds") then
					if not p161 then
						t10:Cancel("clouds")
						t10:Cancel("clouds2")
						t18.cloud = setmetatable({}, {__mode = "k"})
					end
				else
					local Clouds = workspace:FindFirstChild("Clouds")
					if not Clouds then
						return
					end
					t10:Add("clouds", Clouds.ChildAdded:Connect(v742))
					t10:Add("clouds2", Clouds.ChildRemoved:Connect(function(c)
						t18.cloud[c] = nil
					end))
					t9:Add("clouds", function()
						for c, c in ipairs(Clouds:GetChildren()) do
							v742(c)
						end
					end)
				end
			end
			local clear_teleport_queue_ = clear_teleport_queue or clearteleportqueue or clearqueueonteleport
			local queue_on_teleport_ = queue_on_teleport or queueonteleport or queueteleport
			do
				t10:Add("disconnect", v13("GuiService").ErrorMessageChanged:Connect(function(p162)
					if p162 ~= "DisconnectClientRequest" and not t2.disconnect and (t12.webhook.enabled and t12.webhook.disconnect and t12.webhook.url ~= "" or t12.webhook.dashboard and t12.webhook.key ~= "" and t2.dashboard) then
						n1 += 1
						t9:Add(n1, function()
							if t12.webhook.enabled then
								if t12.webhook.disconnect and t12.webhook.url ~= "" then
									v49({
										Method = "POST",
										Url = t12.webhook.url,
										Headers = {
											["Content-Type"] = "application/json"
										},
										Body = HttpService:JSONEncode({
											username = "Atlas BSS",
											avatar_url = v151("icon.png"),
											content = t12.webhook.disconnectid and "<@" .. t12.webhook.disconnectid .. "> " .. p162 or p162
										})
									})
								end
							end
						end)
					end
					u27 = nil
					t2.disconnect = true
					t1.context.cancelled = true
					local stats = u35.stats
					stats.Disconnects += 1
					if _G.AtlasFlushPreset then
						pcall(_G.AtlasFlushPreset)
					end
					if t12.misc.autorejoin then
						TeleportService:TeleportCancel()
						if clear_teleport_queue_ then
							clear_teleport_queue_()
						end
						TeleportService:Teleport(game.PlaceId, LocalPlayer)
					end
				end))
				t10:Add("reconnect", TeleportService.TeleportInitFailed:Connect(function(player, result, _, placeId)
					if player == LocalPlayer and placeId == game.PlaceId and t18.manualRejoinFailed then
						t18.manualRejoinFailed(result.Name)
						return
					end
					wait(3)
					if _G.AtlasFlushPreset then
						pcall(_G.AtlasFlushPreset)
					end
					TeleportService:TeleportCancel()
					if clear_teleport_queue_ then
						clear_teleport_queue_()
					end
					TeleportService:Teleport(game.PlaceId, LocalPlayer)
				end))
				do
					local _whLast = {}
					local _whLastPruneAt = 0
					_G.AtlasNotifyWebhook = function(kind, title, msg)
						local wh = t12 and t12.webhook
						if not wh or not wh.enabled or not wh.url or wh.url == "" then
							return
						end
						if kind == "events" and not wh.events then return end
						if kind == "blenderdone" and not wh.blenderdone then return end
						if kind == "watchdog" and not wh.watchdog then return end
						if kind == "disconnect" and not wh.disconnect then return end
						local nowC = os.clock()
						if (nowC - _whLastPruneAt) > 60 then
							_whLastPruneAt = nowC
							for _wk, _wt in _whLast do
								if (nowC - _wt) > 60 then
									_whLast[_wk] = nil
								end
							end
						end
						local key = tostring(kind) .. ":" .. tostring(title)
						if _whLast[key] and nowC - _whLast[key] < 5 then
							return
						end
						_whLast[key] = nowC
						local text = string.format("[%s] %s", tostring(title), tostring(msg or ""))
						if kind == "disconnect" and wh.disconnectid then
							text = "<@" .. tostring(wh.disconnectid) .. "> " .. text
						end
						task.spawn(function()
							pcall(function()
								v49({
									Method = "POST",
									Url = wh.url,
									Headers = {
										["Content-Type"] = "application/json"
									},
									Body = HttpService:JSONEncode({
										username = "Atlas BSS",
										avatar_url = v151 and v151("icon.png") or nil,
										content = text
									})
								})
							end)
						end)
					end
					local _eventReturnStack = {}
					_G.AtlasRememberEventField = function(eventName)
						if not _eventReturnStack[eventName] and u65 and type(u65) == "string" and workspace.FlowerZones:FindFirstChild(u65) then
							_eventReturnStack[eventName] = u65
						end
					end
					_G.AtlasReturnEventField = function(eventName, notifyMsg)
						local prevField = _eventReturnStack[eventName]
						_eventReturnStack[eventName] = nil
						if prevField and prevField ~= u65 and workspace.FlowerZones:FindFirstChild(prevField) then
							pcall(v123, prevField)
						end
						if notifyMsg and _G.AtlasNotifyWebhook then
							_G.AtlasNotifyWebhook("events", eventName, notifyMsg)
						end
					end
					local _epRejoining = false
					local function _watchErrorPrompt(prompt)
						if not prompt or prompt.Name ~= "ErrorPrompt" or _epRejoining then
							return
						end
						_epRejoining = true
						local msgText = "Disconnected"
						pcall(function()
							local frame = prompt:FindFirstChild("MessageArea", true)
							local errLbl = frame and frame:FindFirstChild("ErrorMessage", true)
							if errLbl and errLbl.Text and errLbl.Text ~= "" then
								msgText = errLbl.Text
							end
						end)
						if _G.AtlasFlushPreset then
							pcall(_G.AtlasFlushPreset)
						end
						local _discStats = u35.stats
						if _discStats then _discStats.Disconnects = (_discStats.Disconnects or 0) + 1 end
						_G.AtlasNotifyWebhook("disconnect", "ErrorPrompt", msgText)
						if t12 and t12.misc and t12.misc.autorejoin then
							task.delay(2, function()
								pcall(function()
									TeleportService:TeleportCancel()
									if clear_teleport_queue_ then
										clear_teleport_queue_()
									end
									TeleportService:Teleport(game.PlaceId, LocalPlayer)
								end)
							end)
						else
							task.delay(8, function()
								_epRejoining = false
							end)
						end
					end
					task.spawn(function()
						local okG, cg = pcall(v13, "CoreGui")
						if not okG or not cg then return end
						local rpg = cg:FindFirstChild("RobloxPromptGui") or cg:WaitForChild("RobloxPromptGui", 6)
						local overlay = rpg and (rpg:FindFirstChild("promptOverlay") or rpg:WaitForChild("promptOverlay", 4))
						if not overlay then return end
						for _, ch in ipairs(overlay:GetChildren()) do
							if ch.Name == "ErrorPrompt" then
								_watchErrorPrompt(ch)
							end
						end
						t10:Add("errorprompt", overlay.ChildAdded:Connect(function(ch)
							if ch.Name == "ErrorPrompt" then
								task.wait(0.2)
								_watchErrorPrompt(ch)
							end
						end))
					end)
					if AtlasV2 and AtlasV2.TickBus then
						local _statsSvc = nil
						local _memOverHits = 0
						local _memLastTry = 0
						AtlasV2.TickBus.every(10.0, "memRejoinWatch", function()
							if not _AtlasCore.Active or _epRejoining then return end
							local m = t12 and t12.misc
							if not m or not m.memRejoin then
								_memOverHits = 0
								return
							end
							if not _statsSvc then
								local okS, s = pcall(v13, "Stats")
								if okS and s then _statsSvc = s else return end
							end
							local okM, mb = pcall(_statsSvc.GetTotalMemoryUsageMb, _statsSvc)
							if not okM or type(mb) ~= "number" then return end
							local limitMb = (tonumber(m.memRejoinGb) or 4) * 1024
							if mb >= limitMb then
								_memOverHits += 1
								local nowC = os.clock()
								if _memOverHits >= 2 and (nowC - _memLastTry) >= 30 then
									_memLastTry = nowC
									_epRejoining = true
									if _G.AtlasFlushPreset then pcall(_G.AtlasFlushPreset) end
									if t6 and t6.status then
										t6.status(true, string.format("Memory %.0f MB >= %.0f MB — rejoining...", mb, limitMb))
									end
									if _G.AtlasNotifyWebhook then
										_G.AtlasNotifyWebhook("disconnect", "Memory Rejoin", string.format("Total memory %.0f MB reached %.0f MB limit. Rejoining.", mb, limitMb))
									end
									pcall(function()
										TeleportService:TeleportCancel()
										if clear_teleport_queue_ then
											clear_teleport_queue_()
										end
										TeleportService:Teleport(game.PlaceId, LocalPlayer)
									end)
								end
							else
								_memOverHits = 0
							end
						end)
					end
					t10.watchdog = function(enabled)
						t9:Cancel("watchdog")
						if not enabled then return end
						t9:Add("watchdog", function()
							local lastPos, lastPollen = nil, nil
							local lastMoveT = os.clock()
							local stage = 0
							while task.wait(2) do
								local m = t12 and t12.misc
								local af = t12 and t12.autofarm
								if not m or not m.watchdog or not af or not af.enabled or not u27 then
									lastPos, lastPollen, stage = nil, nil, 0
									lastMoveT = os.clock()
									continue
								end
								if not Humanoid or not HumanoidRootPart or Humanoid.Health <= 0 then
									lastMoveT = os.clock()
									stage = 0
									continue
								end
								local curTask = t1 and t1.task1 and t1.task1.name or ""
								local curStatus = t1 and t1.status or ""
								local frozen = t11 and t11.CameraTools and t11.CameraTools.PlayerFrozen
								if frozen or curStatus == "convert" or curTask == "crab" or curTask == "tunnelbear" or curTask == "kingbeetle" or curTask == "snail" or curTask == "stumpsnail" or curTask == "menus" or curTask == "blender" or curTask == "starsticker" or curTask == "amulet" or curTask == "planters" or curTask == "toys" or curTask == "claimquests" or curTask == "dappershop" or curTask == "nectarcondenser" or curTask == "stacker" or curTask == "windshrine" or curTask == "stickbug" or curTask == "rbc" or curTask == "rbcstart" or curTask == "antchallenge" or curTask == "commando" or curTask == "snowbear" or curTask == "roboparty" or curTask == "vicious" or curTask == "mondo" or curTask == "follow" then
									lastPos = HumanoidRootPart.Position
									lastMoveT = os.clock()
									stage = 0
									continue
								end
								local pos = HumanoidRootPart.Position
								local pol = LocalPlayer and LocalPlayer:FindFirstChild("CoreStats") and LocalPlayer.CoreStats:FindFirstChild("Pollen") and LocalPlayer.CoreStats.Pollen.Value or 0
								if not lastPos or (pos - lastPos).Magnitude > 3.5 or math.abs(pol -(lastPollen or pol)) > 1 then
									lastPos = pos
									lastPollen = pol
									lastMoveT = os.clock()
									stage = 0
								else
									local limit = math.clamp(tonumber(m.watchdogsec) or 45, 20, 180)
									local stuckFor = os.clock()- lastMoveT
									if stage == 0 and stuckFor >= limit then
										stage = 1
										Humanoid.Jump = true
										if t1 and t1.context then
											t1.context.cancelled = true
											t1.context.cancelled2 = true
										end
										_G.AtlasNotifyWebhook("watchdog", "Watchdog", string.format("Stuck %.0fs on %s — jumping & resetting task", stuckFor, tostring(u65 or "?")))
									elseif stage == 1 and stuckFor >= limit + 25 then
										stage = 2
										lastMoveT = os.clock()
										Humanoid.Jump = true
										if t1 and t1.context then
											t1.context.cancelled = true
											t1.context.cancelled2 = true
										end
										_G.AtlasNotifyWebhook("watchdog", "Watchdog", string.format("Still stuck on %s — cancelling task (auto-kill disabled)", tostring(u65 or "?")))
									end
								end
							end
						end)
					end
					local _arBaseField = nil
					local _arActiveBoostField = nil
					t10.autorotatefield = function(enabled)
						t9:Cancel("autorotatefield")
						if not enabled then
							if _arBaseField and _arActiveBoostField and workspace.FlowerZones:FindFirstChild(_arBaseField) then
								pcall(v123, _arBaseField)
							end
							_arBaseField = nil
							_arActiveBoostField = nil
							return
						end
						t9:Add("autorotatefield", function()
							while task.wait(5) do
								local af = t12 and t12.autofarm
								if not af or not af.autorotatefield or not af.enabled or not u27 then
									continue
								end
								if af.field1 ~= _arBaseField then
									_arBaseField = af.field1
									_arActiveBoostField = nil
								end
								local bestField, bestScore = nil, 0
								if t18 and t18.guiding then
									for gInst in t18.guiding do
										if typeof(gInst) == "Instance" and gInst.Parent then
											local gPos = gInst:IsA("BasePart") and gInst.Position or (gInst:IsA("Model") and gInst:GetPivot().Position or nil)
											local gf = gPos and v67(gPos) or nil
											if gf and workspace.FlowerZones:FindFirstChild(gf) then
												if not (gf == "Stump Field" and v137 and v137("StumpSnail")) then
													bestField, bestScore = gf, 100
													break
												end
											end
										end
									end
								end
								if not bestField and BuffTile and workspace:FindFirstChild("FlowerZones") then
									for _, z in ipairs(workspace.FlowerZones:GetChildren()) do
										local fn = z.Name
										if not (fn == "Stump Field" and v137 and v137("StumpSnail")) and fn ~= "Ant Field" then
											local shortName = string.gsub(fn, " Field$", "")
											local score = 0
											local okB, tB, sB = pcall(u60, BuffTile.GetBuffInfo, shortName .. " Boost")
											local stacksB =(type(tB) == "table" and tB.Stacks) or (type(sB) == "number" and sB) or (type(tB) == "number" and tB > 0 and 1) or 0
											if okB and stacksB > 0 then
												score += stacksB * 10
											end
											local okW, tW, sW = pcall(u60, BuffTile.GetBuffInfo, shortName .. " Winds")
											local stacksW =(type(tW) == "table" and tW.Stacks) or (type(sW) == "number" and sW) or (type(tW) == "number" and tW > 0 and 1) or 0
											if okW and stacksW > 0 then
												score += stacksW * 4
											end
											if score > bestScore and score >= 20 then
												bestField, bestScore = fn, score
											end
										end
									end
								end
								local _arCur = t1 and t1.task1 and t1.task1.name
								local _arSafeToCancel = (not _arCur) or _arCur == "setfield" or _arCur == "movetofield" or _arCur == "boostedfield" or _arCur == "fieldwinds" or _arCur == "guiding" or _arCur == "badges"
								if _arSafeToCancel then
									if bestField and bestField ~= u65 then
										_arActiveBoostField = bestField
										pcall(v123, bestField)
										if t1 and t1.context then
											t1.context.cancelled = true
										end
									elseif not bestField and _arActiveBoostField and _arBaseField and workspace.FlowerZones:FindFirstChild(_arBaseField) then
										_arActiveBoostField = nil
										pcall(v123, _arBaseField)
										if t1 and t1.context then
											t1.context.cancelled = true
										end
									end
								end
							end
						end)
					end
				end
				local t60 = {
					["Coconut Crab (Lvl 12)"] = t18.cococrab,
					["King Beetle (Lvl 7)"] = t18.kingbeetle,
					["Stump Snail (Lvl 6)"] = t18.stumpsnail,
					["Tunnel Bear (Lvl 9)"] = t18.tunnelbear
				}
				local t61 = {
					Aphid = t18.aphid,
					Stick = t18.stickbug,
					Snowbear = t18.snowbear,
					["Windy Bee"] = t18.windymob,
					["Commando Chick"] = t18.commando,
					["Gifted Vicious"] = t18.viciousgifted,
					Vicious = t18.vicious
				}
				local t62 = {
					Ladybug = true,
					["Rhino Beetle"] = true,
					Spider = true,
					Mantis = true,
					Scorpion = true,
					Werewolf = true
				}
				do
					local t63 = {
						["Stump Snail"] = true,
						["Mondo Chick"] = true,
						["King Beetle"] = true,
						["Coconut Crab"] = true,
						["Commando Chick"] = true,
						Snowbear = true,
						["Tunnel Bear"] = true
					}
					local _spawnAlertSeen = setmetatable({}, {__mode = "k"})
					local _spawnAlertKeyTime = {}
					local _puffRarColors = {
						Common = Color3.fromRGB(205, 198, 188),
						Rare = Color3.fromRGB(118, 214, 255),
						Epic = Color3.fromRGB(224, 132, 255),
						Legendary = Color3.fromRGB(255, 208, 92),
						Mythic = Color3.fromRGB(255, 108, 132),
					}
					_G._AtlasSpawnAlert = function(kind, msg, inst, cfgKey)
						local m = t12 and t12.misc
						if m and m.spawnAlerts == false then return end
						if cfgKey and m and m[cfgKey] == false then return end
						local _puffRar = nil
						if kind == "Puffshroom" then
							local msgS = tostring(msg or "")
							_puffRar = string.match(msgS, "^(%a+)%s+Puffshroom") or "Common"
							local _puffTotal = 0
							local _hap = workspace:FindFirstChild("Happenings")
							local _pfFolder = _hap and _hap:FindFirstChild("Puffshrooms")
							if _pfFolder then
								_puffTotal = #_pfFolder:GetChildren()
							elseif t18 and t18.puffshroom then
								for _pk in t18.puffshroom do
									_puffTotal += 1
									if _puffTotal > 5 then break end
								end
							end
							-- If 5 or fewer puffshrooms exist, always show them; apply filters when > 5 exist
							if _puffTotal > 5 then
								local rf = m and m.alertPuffRarities
								if type(rf) == "table" and next(rf) ~= nil then
									if not rf[_puffRar] then
										return
									end
								end
								local minLvl = tonumber(m and m.alertPuffMinLvl) or 1
								if minLvl > 1 then
									local pLvl = tonumber(string.match(msgS, "Lvl%s+(%d+)")) or 1
									if pLvl < minLvl then
										return
									end
								end
							end
						end
						if typeof(inst) == "Instance" then
							if _spawnAlertSeen[inst] then return end
							_spawnAlertSeen[inst] = true
						end
						local nowTs = os.clock()
						local dedupKey = tostring(kind) .. "|" .. tostring(msg)
						if not (kind == "Puffshroom" and typeof(inst) == "Instance") then
							local lastTs = _spawnAlertKeyTime[dedupKey]
							if lastTs and (nowTs - lastTs) < 8 then return end
						end
						_spawnAlertKeyTime[dedupKey] = nowTs
						-- Keep dedup map bounded
						local cnt = 0
						for k, ts in pairs(_spawnAlertKeyTime) do
							if (nowTs - ts) > 60 then
								_spawnAlertKeyTime[k] = nil
							else
								cnt += 1
							end
						end
						if cnt > 40 then table.clear(_spawnAlertKeyTime) end
						if t6 and t6.log then
							t6.log("[Alert] " .. tostring(msg))
						end
						if _G._AtlasPushUnifiedAlert then
							local msgStr = tostring(msg)
							local subPart, fldPart = string.match(msgStr, "^(.-)%s+in%s+(.+)$")
							if not fldPart then
								subPart = tostring(kind)
								fldPart = msgStr
							end
							local accent = Color3.fromRGB(246, 206, 92)
							if kind == "Sprout" then
								accent = Color3.fromRGB(92, 224, 134)
							elseif kind == "Vicious Bee" then
								accent = Color3.fromRGB(246, 98, 98)
							elseif kind == "Windy Bee" then
								accent = Color3.fromRGB(118, 214, 255)
							elseif kind == "Puffshroom" then
								accent = (_puffRar and _puffRarColors[_puffRar]) or Color3.fromRGB(224, 132, 255)
							end
							local _hasInstArg = (typeof(inst) == "Instance")
							if _hasInstArg and not inst.Parent then
								return
							end
							local _ttlSec = _hasInstArg and 0 or 25
							pcall(_G._AtlasPushUnifiedAlert, tostring(kind), subPart, fldPart, accent, _ttlSec, _hasInstArg and inst or nil)
						elseif u43 then
							pcall(u43, tostring(kind), tostring(msg))
						end
					end
					local function v755(child)
						local Name = child.Name
						local v757 = t60[Name]
						if not v757 and string.find(Name, "Coconut Crab", 1, true) then
							v757 = t18.cococrab
						end
						if v757 then
							if Name == "Stump Snail (Lvl 6)" then
								t1.tasks.avoidsnail = true
							end
							v757[child] = true
						elseif Name == "Mondo Chick (Lvl 8)" then
							t18.mondo = child
							t1.tasks.avoidmondo = true
							if t1.task1 and t1.tasks.mondo and t1.priority and t1.priority.mondo and t1.priority.mondo < t1.task1.priority then
								t1.context.cancelled = true
							elseif t1.task2 and t1.tasks.avoidmondo then
								t1.context.cancelled2 = true
							end
						else
							for k, v in t61 do
								if string.find(Name, k, 1, true) then
									if k == "Vicious" or k == "Gifted Vicious" then
										local HumanoidRootPart2 = child:WaitForChild("HumanoidRootPart", 2)
										if not HumanoidRootPart2 then
											return
										end
										local v761 = v67(HumanoidRootPart2.Position)
										if not v761 then
											return
										end
										if t12.combat.vicious then
											t1.tasks.vicious = true
										end
										t1.tasks.avoidvicious = true
										t18.viciousold = nil
										local vLvl = tonumber(string.match(child.Name, "%d+"))
										v[child] = {
											gifted = k == "Gifted Vicious" or nil,
											lvl = vLvl,
											field = v761,
											root = HumanoidRootPart2
										}
										if _G._AtlasSpawnAlert then
											local lbl = (k == "Gifted Vicious") and "Gifted Vicious Bee" or "Vicious Bee"
											local lvlTxt = vLvl and (" (Lvl " .. tostring(vLvl) .. ")") or ""
											_G._AtlasSpawnAlert("Vicious Bee", lbl .. lvlTxt .. " in " .. tostring(v761), child, "alertVicious")
										end
									elseif k == "Windy Bee" then
										v[child] = true
										if _G._AtlasSpawnAlert then
											task.spawn(function()
												local hrpW = child:WaitForChild("HumanoidRootPart", 3)
												local fldW = (hrpW and v67(hrpW.Position)) or "Unknown Field"
												local wLvl = tonumber(string.match(child.Name, "%d+"))
												local lvlTxt = wLvl and (" (Lvl " .. tostring(wLvl) .. ")") or ""
												_G._AtlasSpawnAlert("Windy Bee", "Windy Bee" .. lvlTxt .. " in " .. tostring(fldW), child, "alertWindy")
											end)
										end
									elseif k == "Aphid" then
										if t12.combat.aphid then
											local HumanoidRootPart2 = child:WaitForChild("HumanoidRootPart", 2)
											if not HumanoidRootPart2 then
												return
											end
											local v763 = v67(HumanoidRootPart2.Position)
											if not v763 then
												return
											end
											t1.tasks.avoidaphid = true
											t18.aphidold = nil
											v[child] = {
												field = v763,
												root = HumanoidRootPart2
											}
										end
									else
										v[child] = true
									end
									return
								end
							end
							t18.mob[child] = true
							if t1.task1 and t1.task1.name == "antchallenge" and not (t18 and t18._inAntChallenge) and u65 ~= "Ant Field" then
								t1.context.cancelled = true
							end
							if t12.combat.avoidmobs and (string.find(Name, "Ladybug", 1, true) or string.find(Name, "Rhino", 1, true) or string.find(Name, "Spider", 1, true) or string.find(Name, "Mantis", 1, true) or string.find(Name, "Scorpion", 1, true) or string.find(Name, "Werewolf", 1, true) or string.find(Name, "Ant", 1, true)) then
								local now2 = os.clock()
								local Target = child:FindFirstChild("Target")
								while os.clock()- now2 < 1 and not Target do
									RunService.Heartbeat:Wait()
									Target = child:FindFirstChild("Target")
								end
								if Target and Target.Value and Target.Value.Name == LocalPlayer.Name then
									t1:Cancel("avoidmobs", true, t1.task2, "cancelled2", true)
								end
							end
						end
					end
					do
						t10:Add("monsters", workspace.Monsters.ChildAdded:Connect(v755))
						t10:Add("monsters2", workspace.Monsters.ChildRemoved:Connect(function(child)
							if _G._AtlasRemoveAlertByInst then
								pcall(_G._AtlasRemoveAlertByInst, child)
							end
							local Name = child.Name
							local v767 = t60[Name]
							if not v767 and string.find(Name, "Coconut Crab", 1, true) then
								v767 = t18.cococrab
							end
							if v767 then
								v767[child] = nil
							elseif Name == "Mondo Chick (Lvl 8)" then
								t18.mondo = nil
								t1.tasks.avoidmondo = nil
							else
								for k, v in t61 do
									if string.find(Name, k, 1, true) then
										if k == "Vicious" or k == "Gifted Vicious" then
											t1.tasks.avoidvicious = nil
										elseif k == "Aphid" then
											t1.tasks.avoidaphid = nil
										end
										v[child] = nil
										return
									end
								end
								t18.mob[child] = nil
							end
						end))
						t9:Add("monsters", function()
							for _, child in ipairs(workspace.Monsters:GetChildren()) do
								v755(child)
							end
						end)
					end
					local Function = _AtlasCore.SafeConnFn(Events.ServerMonsterEvent.OnClientEvent)
					if Function and not isfunctionhooked(Function) then
						local v773
						v773 = hookfunction(Function, newcclosure(function(p163)
							if p163.Action == "Kill" then
								if u35 then
									local MonsterType = p163.MonsterType
									if t62[MonsterType] then
										local stats = u35.stats
										stats["Total Bug Kills"] += p163.Amount or 1
									elseif t63[MonsterType] then
										local stats = u35.stats
										stats["Total Boss Kills"] += p163.Amount or 1
									elseif MonsterType == "Windy Bee" then
										local stats = u35.stats
										stats["Total Windy Kills"] += p163.Amount or 1
									elseif string.find(MonsterType, "Vicious Bee", 1, true) then
										local stats = u35.stats
										stats["Total Vicious Kills"] += p163.Amount or 1
									end
								end
								if t18 and p163.Spawner then
									t18.killtimes[p163.Spawner] = p163.KillTime
								end
							elseif p163.Action == "Damage" and t12.antilag.enabled then
								return
							end
							v773(p163)
						end))
						t4[Function] = true
					end
				end
				local DisablePlayerMovement = t11.CameraTools.DisablePlayerMovement
				do
					if not isfunctionhooked(DisablePlayerMovement) then
						local v780
						v780 = hookfunction(DisablePlayerMovement, newcclosure(function()
							t1.context.cancelled = true
							v780()
						end))
						t4[DisablePlayerMovement] = true
					end
				end
				local t64 = {
					AquaWave = true,
					BeamShot = true,
					BeesmasLightsFallingStar = true,
					Bubble = true,
					BubbleBloatCollect = true,
					CCRocket = true,
					CCRocketCrosshairs = true,
					CCRocketCrosshairsOld = true,
					DiamondDrain = true,
					EggShield = true,
					FallingCoal = true,
					FallingCoconut = true,
					FallingSnowflake = true,
					FallingStar = true,
					FieldRectPulses = true,
					GoldenRake = true,
					GummyStar = true,
					Gummyball = true,
					HoneyHammer = true,
					InspireStar = true,
					JellyBeanToss = true,
					KickableCoconut = true,
					KickedComboCoconut = true,
					LocalFlames = true,
					MechsquitoShot = true,
					MythicMeteor = true,
					OrbExplode = true,
					PartyPopper = true,
					PetalShuriken = true,
					PluckedPetal = true,
					PopStar = true,
					PorcelainDipperAbility = true,
					PuffshroomSporeThrow = true,
					RectPulse = true,
					RingPulse = true,
					ScorchingStar = true,
					SnowballThrow = true,
					SnowflakeBreeze = true,
					SpotlightBeam = true,
					StarSaw = true,
					StarShowerGuide = true,
					StickerTokenBeam = true,
					SweepArch = true,
					Triangulate = true,
					WaterRipple = true
				}
				local _fxHideCategory = {
					MythicMeteor = "hidemeteors",
					StarShowerGuide = "hidestarshower",
					FallingStar = "hidestarshower",
					BeesmasLightsFallingStar = "hidestarshower",
					FallingCoconut = "hidecoconuts",
					KickableCoconut = "hidecoconuts",
					KickedComboCoconut = "hidecoconuts",
				}
				local t65 = {
					Common = 1,
					Rare = 2,
					Epic = 3,
					Legendary = 4,
					Mythic = 5
				}
				do
					local function meteorIsFieldAllowed(fieldName)
						if type(fieldName) ~= "string" or not t13 or not t13[fieldName] then
							return false
						end
						if fieldName == "Stump Field" and v137("StumpSnail") then
							return false
						end
						if fieldName == "Coconut Field" and v137("CoconutCrab") then
							return false
						end
						if fieldName == "Mountain Top Field" and t18.mondo then
							return false
						end
						return true
					end
					local function meteorMarkImpact(fieldName, nowTs)
						local st = t18.meteorState
						if not st then return end
						st.lastImpactAt = nowTs
						if fieldName then
							st.fieldLastImpact[fieldName] = nowTs
						end
					end
					local function meteorFindDup(pos, nowTs, wantFXOnly, wantPartOnly)
						for _, entry in t18.meteorfx do
							if entry and entry.Pos then
								local okKind = true
								if wantFXOnly and not (entry.FromFX and not entry.Part) then
									okKind = false
								elseif wantPartOnly and not (entry.Part and not entry.FromFX) then
									okKind = false
								end
								if okKind and math.abs(nowTs -(entry.Start or nowTs)) <= 1.5 then
									local dx = entry.Pos.X - pos.X
									local dz = entry.Pos.Z - pos.Z
									if dx * dx + dz * dz <= 16 then
										return entry
									end
								end
							end
						end
						return nil
					end
					local function meteorIsValidDisk(child)
						if not child or not child.Parent or not child:IsA("BasePart") then return false end
						if child.Name ~= "WarningDisk" then return false end
						if not (child.BrickColor and child.BrickColor.Name == "Royal purple") then return false end
						if child:FindFirstChild("GuiAttach") then return false end
						local sx = math.max(child.Size.X, child.Size.Y, child.Size.Z)
						if sx < 14 or sx > 36 then return false end
						if (child.Transparency or 0) >= 0.99 then return false end
						return true
					end
					local function meteorIsRealShowerConfirmed(nowTs)
						local st = t18 and t18.meteorState
						if not st then return false end
						nowTs = nowTs or os.clock()
						if st.fxConfirmedAt and (nowTs - st.fxConfirmedAt) <= 90 then
							return true
						end
						if st.diskSeen then
							local cnt = 0
							for inst, ts in st.diskSeen do
								if not inst or not inst.Parent or (nowTs - ts) > 12 then
									st.diskSeen[inst] = nil
								else
									cnt += 1
								end
							end
							if cnt >= 1 then
								return true
							end
						end
						return false
					end
					local function meteorNotify(fieldName, fromFX)
						if not t12 or not t12.autofarm or not t12.autofarm.meteors then
							return
						end
						if not meteorIsFieldAllowed(fieldName) then
							return
						end
						local nowTs = os.clock()
						if not fromFX and not meteorIsRealShowerConfirmed(nowTs) then
							return
						end
						t1.tasks.meteors = true
						if t1.task1 and t1.priority.meteorshower and t1.priority.meteorshower < t1.task1.priority then
							t1.context.cancelled = true
						end
						if u65 == fieldName and t1.task2 and t1.priority.meteors and t1.priority.meteors < t1.task2.priority then
							t1.context.cancelled2 = true
						end
					end
					local function meteorPrune(nowTs)
						if not t18 then return nil end
						nowTs = nowTs or os.clock()
						local soonest
						for disk in t18.meteors do
							if not disk or not disk.Parent then
								t18.meteors[disk] = nil
							end
						end
						local stPr = t18.meteorState
						if stPr and stPr.diskSeen then
							for inst, ts in stPr.diskSeen do
								if not inst or not inst.Parent or (nowTs - ts) > 12 then
									stPr.diskSeen[inst] = nil
								end
							end
						end
						local _mfxN = 0
						for _ in t18.meteorfx do _mfxN += 1 if _mfxN > 64 then break end end
						if _mfxN > 64 then
							for key, entry in t18.meteorfx do
								if not entry or (nowTs > (entry.End or 0) + 1) or (entry.Part and not entry.Part.Parent) then
									t18.meteorfx[key] = nil
								end
							end
						end
						for key, entry in t18.meteorfx do
							if not entry then
								t18.meteorfx[key] = nil
							elseif entry.Part then
								if entry.Part.Parent then
									local pPos = entry.Part.Position
									entry.Pos = pPos
									local pField = v67(pPos)
									if pField then
										entry.Field = pField
									end
									if nowTs >(entry.Start or nowTs) + 12 then
										meteorMarkImpact(entry.Field, nowTs)
										t18.meteors[entry.Part] = nil
										t18.meteorfx[key] = nil
									else
										local rem =(entry.End or (nowTs + 1))- nowTs
										if rem > 0 then
											soonest = soonest and math.min(soonest, rem) or rem
										end
									end
								else
									meteorMarkImpact(entry.Field, nowTs)
									t18.meteors[entry.Part] = nil
									t18.meteorfx[key] = nil
								end
							else
								local rem =(entry.End or 0)- nowTs
								if rem <= 0 then
									meteorMarkImpact(entry.Field, nowTs)
									t18.meteorfx[key] = nil
								else
									soonest = soonest and math.min(soonest, rem) or rem
								end
							end
						end
						return soonest
					end
					local function meteorRegisterFX(payload)
						if not t18 or typeof(payload) ~= "table" then
							return
						end
						local pos = payload.Pos or payload.EndPos or payload.TargetPos
						if typeof(pos) ~= "Vector3" then
							return
						end
						local field = v67(pos)
						if not field and _G._AtlasFindSnowflakeFieldXZ then
							field = _G._AtlasFindSnowflakeFieldXZ(pos, 10)
						end
						if not field then
							return
						end
						local fallDur = tonumber(payload.FallDuration)
						if not fallDur or fallDur <= 0 or fallDur > 30 then
							fallDur = 4
						end
						local radius = tonumber(payload.Radius) or 0
						local nowTs = os.clock()
						local st = t18.meteorState
						if st then
							st.lastAnySeenAt = nowTs
							st.fxConfirmedAt = nowTs
							st.fieldLastSeen[field] = nowTs
						end
						local dup = meteorFindDup(pos, nowTs, false, true)
						if dup then
							dup.FromFX = true
							dup.Pos = pos
							dup.Field = field
							dup.Radius = radius
							dup.Start = nowTs
							dup.End = nowTs + fallDur
						else
							local entry = {
								Pos = pos,
								Radius = radius,
								Field = field,
								Start = nowTs,
								End = nowTs + fallDur,
								FromFX = true,
								Part = nil
							}
							t18.meteorfx[entry] = entry
						end
						meteorNotify(field, true)
					end
					local function meteorRegisterDisk(child)
						if not t18 or not meteorIsValidDisk(child) then
							return
						end
						local pos = child.Position
						local field = v67(pos)
						if not field then
							return
						end
						local nowTs = os.clock()
						local st = t18.meteorState
						if st then
							st.lastAnySeenAt = nowTs
							st.fieldLastSeen[field] = nowTs
							st.diskSeen = st.diskSeen or setmetatable({}, {__mode = "k"})
							st.diskSeen[child] = nowTs
						end
						t18.meteors[child] = true
						local existing = t18.meteorfx[child]
						if existing then
							existing.Pos = pos
							existing.Field = field
							meteorNotify(field, false)
							return
						end
						for _, entry in t18.meteorfx do
							if entry.Part == child then
								entry.Pos = pos
								entry.Field = field
								meteorNotify(field, false)
								return
							end
						end
						local dup = meteorFindDup(pos, nowTs, true, false)
						if dup then
							dup.Part = child
						else
							t18.meteorfx[child] = {
								Pos = pos,
								Radius = child.Size.X * 0.5,
								Field = field,
								Start = nowTs,
								End = nowTs + 8,
								FromFX = false,
								Part = child
							}
						end
						meteorNotify(field, false)
					end
					local function meteorRemoveDisk(child)
						if not t18 or not child then return end
						t18.meteors[child] = nil
						local nowTs = os.clock()
						for key, entry in t18.meteorfx do
							if key == child or entry.Part == child then
								meteorMarkImpact(entry.Field, nowTs)
								t18.meteorfx[key] = nil
							end
						end
					end
					local function meteorScanParticles()
						local particles = workspace:FindFirstChild("Particles")
						if not particles then return end
						for _, child in ipairs(particles:GetChildren()) do
							if meteorIsValidDisk(child) then
								if not (child.Size.X > 38 and (next(t18.cococrab) ~= nil or u65 == "Coconut Field")) then
									meteorRegisterDisk(child)
								end
							end
						end
					end
					local function meteorHasField(fieldName, nowTs)
						meteorPrune(nowTs)
						for _, entry in t18.meteorfx do
							if entry.Field == fieldName then
								return true
							end
						end
						return false
					end
					local function meteorPickBestInField(fieldName, nowTs, avoidMap)
						if not fieldName then return nil, nil end
						meteorPrune(nowTs)
						nowTs = nowTs or os.clock()
						local hrpPos = HumanoidRootPart.Position
						local ws =(Humanoid and Humanoid.WalkSpeed and Humanoid.WalkSpeed > 0) and Humanoid.WalkSpeed or 24
						local bestKey, bestEntry
						local bestReach, bestHasTiming, bestEnd, bestDist2, bestRadius
						for key, entry in t18.meteorfx do
							if entry.Field == fieldName and entry.Pos and (not avoidMap or not v122(entry.Pos, avoidMap)) then
								local hasTiming = entry.FromFX == true and entry.End ~= nil
								local endTs = entry.End or math.huge
								local dx = entry.Pos.X - hrpPos.X
								local dz = entry.Pos.Z - hrpPos.Z
								local d2 = dx * dx + dz * dz
								local dist = math.sqrt(d2)
								local canReach =(not hasTiming) or ((endTs - nowTs) >= (dist / ws) * 0.75)
								local rad = entry.Radius or math.huge
								local better = false
								if not bestEntry then
									better = true
								elseif canReach ~= bestReach then
									better = canReach
								elseif hasTiming and bestHasTiming and math.abs(endTs - bestEnd) > 0.35 then
									better = endTs < bestEnd
								elseif math.abs(rad - bestRadius) >= 2.5 then
									-- Small meteors land faster and are easier to clear
									better = rad < bestRadius
								elseif math.abs(d2 - bestDist2) > 9 then
									better = d2 < bestDist2
								elseif hasTiming ~= bestHasTiming then
									better = hasTiming
								else
									better = rad < bestRadius
								end
								if better then
									bestKey = key
									bestEntry = entry
									bestReach = canReach
									bestHasTiming = hasTiming
									bestEnd = endTs
									bestDist2 = d2
									bestRadius = rad
								end
							end
						end
						return bestKey, bestEntry
					end
					local function meteorPickNextField(nowTs, excludeField)
						meteorPrune(nowTs)
						nowTs = nowTs or os.clock()
						local hrpPos = HumanoidRootPart.Position
						local ws =(Humanoid and Humanoid.WalkSpeed and Humanoid.WalkSpeed > 0) and Humanoid.WalkSpeed or 24
						local perField = {}
						local confirmedShower = meteorIsRealShowerConfirmed(nowTs)
						for _, entry in t18.meteorfx do
							local f = entry.Field
							if f and f ~= excludeField and meteorIsFieldAllowed(f) and entry.Pos and (entry.FromFX or confirmedShower) then
								local agg = perField[f]
								local dx = entry.Pos.X - hrpPos.X
								local dz = entry.Pos.Z - hrpPos.Z
								local d2 = dx * dx + dz * dz
								local isIncoming =((entry.End or 0) > nowTs)
								local endTs = entry.End or (nowTs + 8)
								if not agg then
									perField[f] = {
										field = f,
										count = 1,
										hasIncoming = isIncoming,
										soonestEnd = endTs,
										latestEnd = endTs,
										minDist2 = d2,
										pos = entry.Pos
									}
								else
									agg.count += 1
									if isIncoming then agg.hasIncoming = true end
									if d2 < agg.minDist2 then
										agg.minDist2 = d2
										agg.pos = entry.Pos
									end
									if endTs < agg.soonestEnd then
										agg.soonestEnd = endTs
									end
									if endTs > agg.latestEnd then
										agg.latestEnd = endTs
									end
								end
							end
						end
						local best
						for _, agg in perField do
							local dist = math.sqrt(agg.minDist2)
							local estTravel = math.clamp(dist / math.max(ws, 18) + 1.2, 1.5, 45.0)
							local remTime = agg.latestEnd - nowTs
							local canReach = remTime >= estTravel * 0.85
							agg.dist = dist
							agg.estTravel = estTravel
							agg.canReach = canReach
							-- Skip far fields only when the meteor window is already essentially gone
							if (not canReach) and dist > 180 and remTime < 1.2 then
								continue
							end
							if remTime < 0.25 and dist > 90 then
								continue
							end
							local better = false
							if not best then
								better = true
							elseif agg.hasIncoming ~= best.hasIncoming then
								better = agg.hasIncoming
							elseif agg.canReach ~= best.canReach then
								better = agg.canReach
							elseif math.abs(agg.dist - best.dist) > 25 then
								better = agg.dist < best.dist
							elseif agg.count ~= best.count then
								better = agg.count > best.count
							else
								better = agg.soonestEnd < best.soonestEnd
							end
							if better then
								best = agg
							end
						end
						return best
					end
					local function meteorHasFieldLoot(fieldName)
						local f = t18.field and t18.field[fieldName]
						if not f then return false end
						return next(f.priotokenloot) ~= nil
						or next(f.treattoken) ~= nil
						or next(f.bufftoken) ~= nil
						or next(f.priotoken) ~= nil
						or next(f.tokenlink) ~= nil
						or next(f.token) ~= nil
					end
					local function meteorEstimateTravelTime(pos)
						if not pos then return 2.5 end
						local dx = pos.X - HumanoidRootPart.Position.X
						local dz = pos.Z - HumanoidRootPart.Position.Z
						local dist = math.sqrt(dx * dx + dz * dz)
						local ws =(Humanoid and Humanoid.WalkSpeed and Humanoid.WalkSpeed > 0) and Humanoid.WalkSpeed or 24
						return math.clamp(dist / ws + 1.0, 2.0, 6.0)
					end
					t18.meteorUtil = {
						isFieldAllowed = meteorIsFieldAllowed,
						prune = meteorPrune,
						registerFX = meteorRegisterFX,
						registerDisk = meteorRegisterDisk,
						removeDisk = meteorRemoveDisk,
						scanParticles = meteorScanParticles,
						hasField = meteorHasField,
						pickBestInField = meteorPickBestInField,
						pickNextField = meteorPickNextField,
						hasFieldLoot = meteorHasFieldLoot,
						estimateTravelTime = meteorEstimateTravelTime
					}
				end
				local function _recordToolWidth(kind, measured)
					if not t18 or not t18.toolWidths then return end
					if typeof(measured) ~= "number" or measured ~= measured or measured < 0.5 or measured > 80 then
						return
					end
					local tw = t18.toolWidths
					if kind == "shuriken" then
						tw.shurikenLast = measured
						tw.shurikenMin = tw.shurikenMin and math.min(tw.shurikenMin, measured) or measured
						tw.shurikenMax = tw.shurikenMax and math.max(tw.shurikenMax, measured) or measured
						tw.shurikenSamples =(tw.shurikenSamples or 0) + 1
					else
						tw.waveLast = measured
						tw.waveMin = tw.waveMin and math.min(tw.waveMin, measured) or measured
						tw.waveMax = tw.waveMax and math.max(tw.waveMax, measured) or measured
						tw.waveSamples =(tw.waveSamples or 0) + 1
					end
					if _G.AtlasUpdateToolWidthsUI then
						pcall(_G.AtlasUpdateToolWidthsUI)
					end
				end
				local function _measureInstanceWidth(inst)
					if typeof(inst) ~= "Instance" then return nil end
					if inst:IsA("BasePart") then
						return math.max(math.abs(inst.Size.X), math.abs(inst.Size.Z))
					elseif inst:IsA("Model") then
						local ok, _, sz = pcall(function()
							return inst:GetBoundingBox()
						end)
						if ok and sz then
							return math.max(math.abs(sz.X), math.abs(sz.Z))
						end
					end
					local best = nil
					for _, desc in ipairs(inst:GetDescendants()) do
						if desc:IsA("BasePart") then
							local w = math.max(math.abs(desc.Size.X), math.abs(desc.Size.Z))
							if not best or w > best then
								best = w
							end
						end
					end
					return best
				end
				_G._AtlasRecordToolWidth = _recordToolWidth
				_G._AtlasMeasureInstanceWidth = _measureInstanceWidth
				local function _extractFXWidth(val, mul)
					local vt = typeof(val)
					if vt == "number" then
						return val * mul
					elseif vt == "Vector3" then
						return math.max(math.abs(val.X), math.abs(val.Z), math.abs(val.Y)) * mul
					elseif vt == "Vector2" then
						return math.max(math.abs(val.X), math.abs(val.Y)) * mul
					elseif vt == "Instance" then
						local iw = _measureInstanceWidth(val)
						if iw then
							return iw * mul
						end
					end
					return nil
				end
				local function _isMyToolFX(data)
					if not LocalPlayer then return false end
					local myChar = LocalPlayer.Character
					local owner = data.Player or data.Target or data.Owner or data.Creator
					local hasOwner = owner ~= nil
					if hasOwner then
						if owner ~= LocalPlayer and owner ~= myChar and owner ~= LocalPlayer.Name and owner ~= LocalPlayer.UserId then
							return false
						end
					end
					local uid = data.PID or data.UserId or data.PlayerId
					if uid ~= nil and uid ~= LocalPlayer.UserId then
						hasOwner = true
						return false
					elseif uid ~= nil then
						hasOwner = true
					end
					if not hasOwner then
						local pos = data.Pos or data.Position or data.Origin or data.Start
						if typeof(pos) == "Vector3" and HumanoidRootPart then
							local dx = pos.X - HumanoidRootPart.Position.X
							local dz = pos.Z - HumanoidRootPart.Position.Z
							if dx * dx + dz * dz > 45 * 45 then
								return false
							end
						end
					end
					return true
				end
				local _cachedLobFXZones = {}
				local _cachedLobFXFZ = nil
				local function _isFiniteWorldVec(v)
					if typeof(v) ~= "Vector3" then return false end
					local x, y, z = v.X, v.Y, v.Z
					if x ~= x or y ~= y or z ~= z then return false end
					if math.abs(x) > 1500 or math.abs(z) > 1500 or y < -60 or y > 450 then return false end
					return true
				end
				local function _resolveLobFieldFX(pos)
					if not _isFiniteWorldVec(pos) then return nil end
					local fld = v67 and v67(pos) or nil
					if fld then return fld end
					local _aMinR, _aMaxR = t18 and t18._antMin, t18 and t18._antMax
					local curAnt = (t18 and t18._inAntChallenge == true) or (t1 and t1.task1 and t1.task1.name == "Ant Challenge") or (u65 == "Ant Field")
					if curAnt and _aMinR and _aMaxR then
						if pos.X >= _aMinR.X - 4 and pos.X <= _aMaxR.X + 4 and pos.Z >= _aMinR.Z - 4 and pos.Z <= _aMaxR.Z + 4 and pos.Y >= _aMinR.Y - 8 and pos.Y <= _aMaxR.Y + 24 then
							return "Ant Field"
						end
					end
					if u65 then
						if not _cachedLobFXFZ or not _cachedLobFXFZ.Parent then
							_cachedLobFXFZ = workspace:FindFirstChild("FlowerZones")
							table.clear(_cachedLobFXZones)
						end
						local zone = _cachedLobFXZones[u65]
						if not zone or not zone.Parent then
							zone = _cachedLobFXFZ and _cachedLobFXFZ:FindFirstChild(u65) or nil
							if zone then _cachedLobFXZones[u65] = zone end
						end
						if zone then
							local hx = zone.Size.X * 0.5 + 2.5
							local hz = zone.Size.Z * 0.5 + 2.5
							if math.abs(pos.X - zone.Position.X) <= hx and math.abs(pos.Z - zone.Position.Z) <= hz and math.abs(pos.Y - zone.Position.Y) <= 18 then
								return u65
							end
						end
					end
					return nil
				end
				local function _handleLobFX(evData)
					if type(evData) ~= "table" or not t18 then return end
					t18.predictedLobs = t18.predictedLobs or {}
					-- Instant removal when server signals a lob was caught (Atlas 1.3 pattern)
					if evData.Caught ~= nil and evData.Caught ~= false then
						local cid = evData.Caught
						t18.predictedLobs[cid] = nil
						for lk, lv in t18.predictedLobs do
							if lv and lv.LobID == cid then
								t18.predictedLobs[lk] = nil
							end
						end
						if next(t18.predictedLobs) == nil and t1 and t1.tasks then
							t1.tasks.lobs = nil
						end
						return
					end
					local afC = t12 and t12.autofarm
					local asC = t12 and t12.assist
					local cbC = t12 and t12.combat
					local inAntNow = (t18._inAntChallenge == true) or (t1 and t1.task1 and t1.task1.name == "Ant Challenge") or (u65 == "Ant Field")
					local antWantL = inAntNow and (not cbC or cbC.antFarmLobs ~= false or cbC.antLobESP ~= false)
					local _baWantL = asC and asC.enabled and asC.smartBoostExt and afC and afC.boostExtIncludeLobs and ((not afC.enabled) or (_G._AtlasStopped == true) or (not u27))
					local afWantL = _baWantL or (u27 and afC and afC.enabled and (
						afC.lobs or afC.collectAllLobs or afC.lobsAbsolute
						or afC.lobsMode == "absolute" or afC.lobsMode == "above_all"
						or afC.lobsMode == "above_normal" or afC.lobsMode == "normal"
						or (afC.smartBoostExt and afC.boostExtIncludeLobs)
					))
					if not (antWantL or afWantL) then return end
					local id = evData.ID
					local goal = evData.Goal
					if id == nil or not _isFiniteWorldVec(goal) then return end
					local nowL = os.clock()
					local srvNow = 0
					local okST, stVal = pcall(workspace.GetServerTimeNow, workspace)
					if okST and type(stVal) == "number" then
						srvNow = stVal
					else
						local stObj = workspace:FindFirstChild("ServerTime")
						srvNow = (stObj and tonumber(stObj.Value)) or nowL
					end
					local startTime = tonumber(evData.StartTime) or srvNow
					local flightTime = tonumber(evData.FlightTime) or 2.0
					local remFlight = math.clamp((startTime + flightTime) - srvNow, 0.04, 8.0)
					local landFld = _resolveLobFieldFX(goal) or (inAntNow and "Ant Field" or nil)
					if not landFld then return end
					local iconRaw = evData.Icon
					local iconId = iconRaw and tostring(iconRaw):match("%d+") or nil
					local existing = t18.predictedLobs[id]
					t18._lastLobFXAt = nowL
					if evData.Bounce then
						if existing then
							existing.LandPos = goal
							existing.NextPos = goal
							existing.FinalPos = goal
							existing.CurPos = evData.Start or existing.CurPos or goal
							existing.Field = landFld
							existing.Icon = iconRaw or existing.Icon
							existing.IconId = iconId or existing.IconId
							existing.Bounces = (existing.Bounces or 0) + 1
							existing.State = "bouncing"
							existing.LandAt = nowL + remFlight
							existing.FinalAt = nowL + remFlight
							existing.ExpireAt = nowL + remFlight + 2.4
							existing.UpdatedAt = nowL
							existing.LastProgressAt = nowL
							existing.FromFX = true
						elseif evData.Start and iconRaw then
							t18.predictedLobs[id] = {
								LobID = id,
								FromFX = true,
								LandPos = goal,
								NextPos = goal,
								FinalPos = goal,
								StartPos = evData.Start,
								CurPos = evData.Start,
								Field = landFld,
								Icon = iconRaw,
								IconId = iconId,
								Bounces = 1,
								ExtraBounces = 0,
								State = "bouncing",
								LandAt = nowL + remFlight,
								FinalAt = nowL + remFlight,
								ExpireAt = nowL + remFlight + 2.4,
								UpdatedAt = nowL,
								LastProgressAt = nowL,
							}
						else
							return
						end
					else
						if not (evData.Start and iconRaw) then return end
						-- Replace any nearby physics-guessed lob immediately with server-exact FX data
						for ek, ev in t18.predictedLobs do
							if ek ~= id and ev and not ev.FromFX and ev.LandPos and (ev.LandPos - goal).Magnitude <= 7.5 then
								t18.predictedLobs[ek] = nil
							end
						end
						t18.predictedLobs[id] = {
							LobID = id,
							FromFX = true,
							LandPos = goal,
							NextPos = goal,
							FinalPos = goal,
							StartPos = evData.Start,
							CurPos = evData.Start,
							Field = landFld,
							Icon = iconRaw,
							IconId = iconId,
							Bounces = 0,
							ExtraBounces = 0,
							State = "air",
							LandAt = nowL + remFlight,
							FinalAt = nowL + remFlight,
							ExpireAt = nowL + remFlight + 2.4,
							UpdatedAt = nowL,
							LastProgressAt = nowL,
						}
					end
					local entry = t18.predictedLobs[id]
					if not inAntNow and afWantL and u65 and landFld == u65 then
						if _G.AtlasApplyLobsPriority and _G._AtlasLobMatchesSelected and _G._AtlasLobMatchesSelected(entry) then
							local curMode = afC and afC.lobsMode
							if curMode ~= "absolute" and curMode ~= "above_all" then
								t1.priority.lobs = (t1.priority.avoidaphid or 5) + 0.05
							end
						end
						t1.tasks.lobs = true
						if t1.task2 and t1.task2.name ~= "lobs" and not t1.context.avoid and t1.priority.lobs and t1.priority.lobs < t1.task2.priority then
							t1.context.cancelled2 = true
						end
					end
				end
				_G._AtlasHandleLobFX = _handleLobFX
				local _lobFXHooked = false
				local Function = _AtlasCore.SafeConnFn(Events.LocalFX.OnClientEvent)
				local autoquest = t12.autoquest
				local autofarm = t12.autofarm
				if Function and not isfunctionhooked(Function) then
					_lobFXHooked = true
					local v786
					v786 = hookfunction(Function, newcclosure(function(p164, p165)
						if p164 == "LocalTargetPracticeBeam" and p165.Action == "Make" and p165.Player == LocalPlayer then
							if autofarm.precise or autofarm.precisemark or t12.convert.precisestand or _G._AtlasCrabPrepPrecisionActive then
								local Pos = p165.Pos
								local v788 = v67(Pos)
								if v788 then
									local t66 = {
										Field = v788,
										Position = Pos,
										End = os.clock() + 2.5,
										Mark = p165.Mark
									}
									local ID = p165.ID
									t18.precise[ID] = t66
									t18.precisegroup[ID] = p165.FEID
									t1.tasks.precise = true
									if t1.task2 and t1.priority and t1.priority.preciseavoid and t1.task2.priority and t1.priority.preciseavoid < t1.task2.priority then
										t1.context.cancelled2 = true
									end
								end
							end
							if not t12.antilag.precise then
								return v786(p164, p165)
							end
						elseif p164 == "LocalTargetPracticeBeam" and p165.Action == "Touch" then
							if autofarm.precise or autofarm.precisemark or t12.convert.precisestand or _G._AtlasCrabPrepPrecisionActive then
								local v791 = t18.precise[p165.ID]
								if v791 then
									v791.Touched = true
									if t1.task2 and t1.priority and t1.priority.precise and t1.task2.priority and t1.priority.precise < t1.task2.priority then
										t1.context.cancelled2 = true
									end
								end
							end
							if not t12.antilag.precise then
								return v786(p164, p165)
							end
						else
							if (p164 == "LocalTargetPracticeBeam" and p165.Action == "TurnPurple" or p164 == "PrecisionPopUp" and p165.Player == LocalPlayer) and not t12.antilag.precise then
								return v786(p164, p165)
							end
							if p164 == "CogSawProjectile" then
								local _csNowSrv
								local _csOkS, _csS = pcall(function() return workspace:GetServerTimeNow() end)
								if _csOkS and type(_csS) == "number" then
									_csNowSrv = _csS
								else
									local _stObj = workspace:FindFirstChild("ServerTime")
									_csNowSrv = (_stObj and tonumber(_stObj.Value)) or 0
								end
								local _csEndSrv = type(p165) == "table" and tonumber(p165.EndTime) or nil
								local _csDur = (_csEndSrv and _csNowSrv > 0) and math.clamp(_csEndSrv - _csNowSrv, 0.3, 15) or 3.0
								t18.cogsaw[{
									Start = p165.Pos1,
									EndPos = p165.Pos2,
									End = os.clock() + _csDur
								}] = true
								if t1.status == "farm" and t1.task1.name == "rbc" then
									t1.context.cancelled2 = true
								end
								return v786(p164, p165)
							end
							if p164 ~= "LocalTargetPracticeBeam" and p164 ~= "Precise Shot" and p164 ~= "PrecisionPopUp" then
								local scriptOn = autofarm.enabled and u27
								local _baShowers = (t12.assist and t12.assist.enabled and t12.assist.showers and ((not autofarm.enabled) or (_G._AtlasStopped == true) or (not u27))) == true
								local _wantShowers = (scriptOn and (autofarm.showers or (autoquest and autoquest.enabled and t30 and t30.tasks and t30.tasks.showers))) or _baShowers
								if (p164 == "FallingStar" or p164 == "BeesmasLightsFallingStar") and _wantShowers and type(p165) == "table" and p165.Target == LocalPlayer and typeof(p165.Pos) == "Vector3" then
									local sNow = os.clock()
									local rawDur = (type(p165.FallDuration) == "number" and p165.FallDuration > 0.35 and p165.FallDuration < 6) and p165.FallDuration
										or (type(p165.Duration) == "number" and p165.Duration > 0.35 and p165.Duration < 6) and p165.Duration
										or 2.0
									local sDur = rawDur
									local _sStart = tonumber(p165.StartTime)
									local _sEndArg = tonumber(p165.EndTime)
									local _serverEnd = nil
									local _maxSaneDur = math.max(rawDur + 1.0, 6.0)
									local _okSrv, _srvNow = pcall(function() return workspace:GetServerTimeNow() end)
									if _okSrv and type(_srvNow) == "number" then
										if _sEndArg and _sEndArg > 1e6 then
											local _cand = _sEndArg - _srvNow
											if _cand >= 0.25 and _cand <= _maxSaneDur then
												_serverEnd = _sEndArg
												sDur = _cand
											end
										elseif _sStart and _sStart > 1e6 then
											local _candEnd = _sStart + rawDur
											local _cand = _candEnd - _srvNow
											if _cand >= 0.25 and _cand <= _maxSaneDur then
												_serverEnd = _candEnd
												sDur = _cand
											end
										end
									end
									sDur = math.clamp(sDur, 0.15, 6.0)
									local _dupStar = false
									for _ek, _ev in t18.shower do
										if typeof(_ek) == "Vector3" and type(_ev) == "table" then
											local _dxS, _dzS = _ek.X - p165.Pos.X, _ek.Z - p165.Pos.Z
											if (_dxS * _dxS + _dzS * _dzS) < 2.25 and math.abs((_ev.End or 0) - (sNow + sDur)) < 0.25 then
												_dupStar = true
												break
											end
										end
									end
									if not _dupStar then
										local _rawSR = tonumber(p165.Radius or p165.StarRadius)
										local sRad = (_rawSR and _rawSR > 2 and _rawSR <= 20) and _rawSR or nil
										local sField = v67 and v67(p165.Pos) or nil
										t18.shower[p165.Pos] = {
											Start = sNow,
											End = sNow + sDur,
											ServerEnd = _serverEnd,
											Radius = sRad,
											Field = sField,
											Kind = (p164 == "BeesmasLightsFallingStar") and "beesmas" or "star"
										}
									end
									if scriptOn then
										t1.tasks.showers = true
										if t1.task2 and t1.priority and t1.priority.showers and t1.task2.priority and t1.priority.showers < t1.task2.priority then
											t1.context.cancelled2 = true
										end
									end
								elseif p164 == "Lob" then
									_handleLobFX(p165)
								elseif p164 == "PluckedPetal" and scriptOn and (autofarm.petals or autofarm.blooms or autoquest.petals) and t13[p165.ZoneName] then
									local _petDur = math.clamp(tonumber(p165.Duration) or 4.0, 0.5, 12.0)
									t18.field[p165.ZoneName].petal[p165.GoalPos] = os.clock() + _petDur
									t1.tasks.petals = true
									if t1.task2 and t1.priority and t1.priority.petals and t1.task2.priority and t1.priority.petals < t1.task2.priority then
										t1.context.cancelled2 = true
									end
								elseif p164 == "FallingSnowflake" and u27 and ((t12.snowflakes and t12.snowflakes.enabled) or (t18 and t18._snowMachineActive) or (t12.tokenesp and t12.tokenesp.enabled and t12.tokenesp.fallingSnowflakes ~= false)) and type(p165) == "table" then
									local sfNow = os.clock()
									local rawPos = p165.EndPos or p165.GoalPos or p165.TargetPos or p165.Pos or p165.Position
									if typeof(rawPos) == "Vector3" then
										local fld = p165.ZoneName or (v67 and v67(rawPos))
										if not fld and _G._AtlasFindSnowflakeFieldXZ then
											fld = _G._AtlasFindSnowflakeFieldXZ(rawPos, 18)
										end
										local groundY = rawPos.Y
										if fld then
											if not _cachedLobFXFZ or not _cachedLobFXFZ.Parent then
												_cachedLobFXFZ = workspace:FindFirstChild("FlowerZones")
												table.clear(_cachedLobFXZones)
											end
											local fzPart = _cachedLobFXZones[fld]
											if not fzPart or not fzPart.Parent then
												fzPart = _cachedLobFXFZ and _cachedLobFXFZ:FindFirstChild(fld) or nil
												if fzPart then _cachedLobFXZones[fld] = fzPart end
											end
											if fzPart then
												groundY = fzPart.Position.Y + 3
											end
										end
										local landPos = Vector3.new(rawPos.X, math.min(rawPos.Y, groundY + 1.5), rawPos.Z)
										if rawPos.Y > groundY + 3 then
											landPos = Vector3.new(rawPos.X, groundY, rawPos.Z)
										end
										local pk = math.floor(landPos.X / 4) .. ":" .. math.floor(landPos.Z / 4)
										local pb = t18.snowflakePosBlacklist and t18.snowflakePosBlacklist[pk]
										if not pb or pb <= sfNow then
											local dur = tonumber(p165.FallDuration or p165.Duration or p165.Dur)
											dur = (dur and dur > 0.3 and dur < 12) and dur or 3.5
											local _sfStart = tonumber(p165.StartTime)
											if _sfStart and _sfStart > 1e6 then
												local _okSrv, _srvNow = pcall(function() return workspace:GetServerTimeNow() end)
												if _okSrv and type(_srvNow) == "number" then
													local _el = _srvNow - _sfStart
													if _el > 0 and _el < dur - 0.1 then
														dur = math.clamp(dur - _el, 0.25, 12)
													end
												end
											end
											t18.snowflake = t18.snowflake or {}
											t18.snowflake[landPos] = {
												Pos = landPos,
												Field = fld,
												Start = sfNow,
												LandAt = sfNow + dur,
												End = sfNow + dur + 3.0,
												FromFX = true
											}
											if t12.snowflakes and t12.snowflakes.enabled then
												t1.tasks.snowflakes = true
												local _sfBlocked = _G._AtlasSfBlocked and _G._AtlasSfBlocked()
												local _curN = t1.task1 and t1.task1.name
												local _isBossCore = _curN == "crab" or _curN == "tunnelbear" or _curN == "kingbeetle" or _curN == "mondo" or _curN == "vicious" or _curN == "commando" or _curN == "rbc" or _curN == "hive" or _curN == "amulet" or _curN == "starsticker"
												if not _sfBlocked and not _isBossCore and t1.task1 and t1.priority.snowflakes and t1.priority.snowflakes < t1.task1.priority then
													t1.context.cancelled = true
												end
											end
										end
									end
								elseif p164 == "FallingCoconut" and type(p165) == "table" then
									local _fcRad = tonumber(p165.Radius)
									local _fcPos = p165.Pos
									local _fcNow = os.clock()
									local _fcDurRaw = tonumber(p165.FallDuration or p165.Duration or p165.Dur)
									if _fcRad == 20 and (p165.Target == LocalPlayer or p165.Combo) and typeof(_fcPos) == "Vector3" then
										local _fcDur = math.clamp(_fcDurRaw or 2.5, 0.4, 10)
										local _fcStart = tonumber(p165.StartTime)
										if _fcStart and _fcStart > 1e6 then
											local _okSrv, _srvNow = pcall(function() return workspace:GetServerTimeNow() end)
											if _okSrv and type(_srvNow) == "number" then
												local _el = _srvNow - _fcStart
												if _el > 0 and _el < _fcDur - 0.1 then
													_fcDur = math.clamp(_fcDur - _el, 0.25, 10)
												end
											end
										end
										local _dup = false
										for _ek, _ei in t18.crabcoconut do
											if typeof(_ek) == "Vector3" and (_ek - _fcPos).Magnitude < 1.5 and type(_ei) == "table" and math.abs((_ei.Start or 0) - _fcNow) < 0.25 then
												_dup = true
												break
											end
										end
										if not _dup then
											t18.crabcoconut[_fcPos] = {
												Start = _fcNow,
												End = _fcNow + _fcDur
											}
										end
										if t1 and t1.context and (t1.status == "farm" or (t1.task1 and t1.task1.name == "crab")) then
											t1.context.cancelled2 = true
										end
										return v786(p164, p165)
									elseif not (p165.Target == LocalPlayer or p165.Combo) then
										-- ignore other players' friendly coconuts
									elseif _fcRad == 13 and p165.Friendly and p165.Combo and ((scriptOn and autofarm.combococonuts) or (t12.assist and t12.assist.enabled and t12.assist.combococonuts and ((not autofarm.enabled) or (_G._AtlasStopped == true) or (not u27)))) then
										local _durC = math.clamp(_fcDurRaw or 3.0, 0.5, 12)
										if scriptOn and t12.detected.fastcombococonut and (tonumber(p165.Points) or 0) < 30 and _durC > 1.55 then
											task.delay(_durC - 1.5, function()
												if t1 and autofarm.combococonuts then
													t1.tasks.combococonut = true
													if t1.task2 and t1.priority and t1.priority.combococonut and t1.task2.priority and t1.priority.combococonut < t1.task2.priority then
														t1.context.cancelled2 = true
													end
												end
											end)
										end
										t18.combococonut[p165.Pos] = {
											End = _fcNow + _durC,
											Points = p165.Points
										}
										if scriptOn then
											if autofarm.combofield then
												t1.tasks.combococonut = true
												t1.tasks.combococonutfield = true
												if t1.task2 and t1.priority and t1.priority.combococonutfield and t1.task2.priority and t1.priority.combococonutfield < t1.task2.priority then
													t1.context.cancelled2 = true
												end
											else
												t1.tasks.combococonut = true
												if t1.task2 and t1.priority and t1.priority.combococonut and t1.task2.priority and t1.priority.combococonut < t1.task2.priority then
													t1.context.cancelled2 = true
												end
											end
										end
									elseif _fcRad == 13 and p165.Friendly and ((scriptOn and (autofarm.coconuts or (autoquest and autoquest.enabled and t30 and t30.tasks and t30.tasks.coconuts))) or (t12.assist and t12.assist.enabled and t12.assist.coconuts and ((not autofarm.enabled) or (_G._AtlasStopped == true) or (not u27)))) then
										local _durC = math.clamp(_fcDurRaw or 3.0, 0.5, 12)
										t18.coconut[p165.Pos] = {
											Start = _fcNow,
											End = _fcNow + _durC
										}
										if scriptOn then
											t1.tasks.coconuts = true
											if t1.task2 and t1.priority and t1.priority.coconuts and t1.task2.priority and t1.priority.coconuts < t1.task2.priority then
												t1.context.cancelled2 = true
											end
										end
									end
								elseif p164 == "Bubble" and p165.Action == "Spawn" and (scriptOn or (t12.assist and t12.assist.enabled and t12.assist.smartToolAim and ((not autofarm.enabled) or (_G._AtlasStopped == true) or (not u27)))) and (autofarm.bubbles or autofarm.pop or autofarm.bubblePatternOpt or t12.face.bubbles or t12.face.gbubbles or ((t12.face.smartToolAim or (t12.assist and t12.assist.enabled and t12.assist.smartToolAim)) and (t12.face.smartPetalAim ~= false or t12.face.smartTideAim ~= false)) or (autoquest and autoquest.enabled and t30 and t30.tasks and t30.tasks.bubbles)) then
									local _wantBubbleTask = scriptOn and (autofarm.bubbles or autofarm.pop or (autoquest and autoquest.enabled and t30 and t30.tasks and t30.tasks.bubbles)) and true or false
									local bPos = p165.Pos
									local bField = bPos and v67(bPos) or nil
									local inScope = false
									if u65 then
										inScope =(bField == u65)
									elseif bPos and HumanoidRootPart then
										local dxB = bPos.X - HumanoidRootPart.Position.X
										local dzB = bPos.Z - HumanoidRootPart.Position.Z
										inScope =(dxB * dxB + dzB * dzB) <= 60 * 60
									end
									if inScope then
										local nowB = os.clock()
										t18.bubble[p165.ID] = {
											Position = bPos,
											Gold = p165.Gold,
											Field = bField,
											At = nowB,
											ExpireAt = nowB + 14
										}
										if _wantBubbleTask then
											t1.tasks.bubbles = true
											if t1.task2 and not t1.context.avoid and t1.priority and t1.priority.bubbles and t1.task2.priority and t1.priority.bubbles < t1.task2.priority then
												if nowB -(t18._lastBubbleCancelAt or 0) >= 0.3 then
													t18._lastBubbleCancelAt = nowB
													t1.context.cancelled2 = true
												end
											end
										end
									end
								elseif p164 == "Bubble" and p165.Action == "Pop" then
									if t18.bubble[p165.ID] then
										t18.bubble[p165.ID] = nil
									end
								elseif p164 == "LocalFlames" and p165.A == "N" then
									local v792 = t25[p165.PID]
									if (v792 == true or v792 == false) and v67(p165.P) == v67(HumanoidRootPart.Position) then
										while true do
										end
									end
									local _baScytheTrack = (t12.assist and t12.assist.enabled and t12.assist.smartToolAim and ((not autofarm.enabled) or (_G._AtlasStopped == true) or (not u27)) and (not t12.face or t12.face.smartScytheAim ~= false)) == true
									local _smartScytheTrack = (t12.face and t12.face.smartToolAim and t12.face.smartScytheAim ~= false) or (autofarm and (autofarm.flameSmartRefresh or autofarm.flameESP)) or _baScytheTrack
									local _wantFlameTask = scriptOn and (autofarm.flames or autofarm.scorching or (autoquest and autoquest.enabled and t30 and t30.tasks and t30.tasks.flames)) and true or false
									if (scriptOn or _baScytheTrack) and p165.PID == LocalPlayer.UserId and (_wantFlameTask or t12.face.fires or _smartScytheTrack) then
										local P = p165.P
										local _fT = math.clamp(tonumber(p165.T) or 6, 0.5, 12)
										local v794 = t18.flame[P]
										if v794 then
											v794.Active = true
											v794.Dark = p165.D
											v794.End = os.clock() + _fT
										else
											t18.flame[P] = {
												Position = p165.P,
												End = os.clock() + _fT,
												Dark = p165.D,
												Active = true
											}
											if _wantFlameTask then
												t1.tasks.flames = true
												if t1.task2 and not t1.context.avoid and t1.priority and t1.priority.flames and t1.task2.priority and t1.priority.flames < t1.task2.priority then
													t1.context.cancelled2 = true
												end
											end
										end
									end
								elseif p164 == "PuffshroomSporeThrow" and scriptOn and t12.puffshrooms.enabled then
									for k, v in t18.puffshroom do
										if v.Position.X == p165.Start.X and v.Position.Z == p165.Start.Z then
											local n26 = 0
											local Text = v.timeleft.Text
											local _, v800 = string.gsub(Text, ":", "")
											if v800 > 0 or string.find(Text, "s", 1, true) then
												local v801
												local v802
												if v800 == 1 then
													v801, v802 = string.match(Text, "(%d+):(%d+)")
												else
													v802 = string.match(Text, "%d+")
												end
												local _v801n = v801 and tonumber(v801)
												if _v801n then
													n26 += _v801n * 60
												end
												local _v802n = v802 and tonumber(v802)
												if _v802n then
													n26 += _v802n
												end
											end
											if not (n26 < t12.puffshrooms.mintime) and not (t12.puffshrooms.max < v.level) and not (v.level < t12.puffshrooms.min) then
												local ok = v.Field
												if not ok then
													v.Field = v67(v.Position)
													ok = v.Field
												end
												if ok then
													if (not t12.puffshrooms.fieldsbl or not t12.puffshrooms.fieldsbl[v.Field]) and not (v.rarity < t65[t12.puffshrooms.rarity]) and not (v.Field == "Stump Field" and v137("StumpSnail") or v.Field == "Coconut Field" and v137("CoconutCrab") or v.Field == "Mountain Top Field" and t18.mondo) then
														local _skipSpore = false
														local _vr = tonumber(v.rarity) or 1
														if (_vr == 1 and t12.puffshrooms.ignoreCommonWhenMany == true) or (_vr == 2 and t12.puffshrooms.ignoreRareWhenMany == true) then
															local _minIgnCnt = math.clamp(tonumber(t12.puffshrooms.ignoreMinCount) or 2, 2, 8)
															local _eligCnt = 0
															for k2, v2 in t18.puffshroom do
																if v2 and v2.timeleft and v2.timeleft.Parent and v2.Position then
																	local _lvl2 = tonumber(v2.level) or 1
																	local _rar2 = tonumber(v2.rarity) or 1
																	local _fld2 = v2.Field or v67(v2.Position)
																	if _fld2 and _lvl2 >= t12.puffshrooms.min and _lvl2 <= t12.puffshrooms.max and (not t12.puffshrooms.fieldsbl or not t12.puffshrooms.fieldsbl[_fld2]) and _rar2 >= t65[t12.puffshrooms.rarity] and not (_fld2 == "Stump Field" and v137("StumpSnail") or _fld2 == "Coconut Field" and v137("CoconutCrab") or _fld2 == "Mountain Top Field" and t18.mondo) then
																		_eligCnt += 1
																		if _eligCnt >= _minIgnCnt then break end
																	end
																end
															end
															if _eligCnt >= _minIgnCnt then
																_skipSpore = true
															end
														end
														if not _skipSpore then
															local v804 = math.pow((p165.End - p165.Start).magnitude, 0.7) / 6 + 0.2
															t18.puffshroomspore[p165.End] = {
																End = os.clock() + v804
															}
															t1.tasks.puffshrooms = true
															if t1.task1 and t1.priority and t1.priority.puffshrooms and t1.task1.priority and t1.priority.puffshrooms < t1.task1.priority then
																t1.context.cancelled = true
															end
														end
													end
												else
													t18.puffshroom[k] = nil
												end
											end
											break
										end
									end
								elseif p164 == "MythicMeteor" and t18 and t18.meteorUtil then
									t18.meteorUtil.registerFX(p165)
								elseif typeof(p164) == "string" and t18 and t18.toolWidths and typeof(p165) == "table" then
									local lowerFX = string.lower(p164)
									local fxKind = nil
									if string.find(lowerFX, "petalshuriken", 1, true) or string.find(lowerFX, "shuriken", 1, true) then
										fxKind = "shuriken"
									elseif string.find(lowerFX, "aquawave", 1, true) or string.find(lowerFX, "waterripple", 1, true) then
										fxKind = "wave"
									end
									if fxKind and _isMyToolFX(p165) then
										local tw = t18.toolWidths
										tw.seenEvents =(tw.seenEvents or 0) + 1
										tw.lastFXName = p164
										local measured = _extractFXWidth(p165.WaveWidth, 1)
										or _extractFXWidth(p165.Width, 1)
										or _extractFXWidth(p165.ArcWidth, 1)
										or _extractFXWidth(p165.BeamWidth, 1)
										or _extractFXWidth(p165.Diameter, 1)
										or _extractFXWidth(p165.Spread, 1)
										or _extractFXWidth(p165.Span, 1)
										or _extractFXWidth(p165.Extent, 1)
										or _extractFXWidth(p165.Range, 1)
										or _extractFXWidth(p165.HalfWidth, 2)
										or _extractFXWidth(p165.Radius, 2)
										or _extractFXWidth(p165.Size, 1)
										or _extractFXWidth(p165.Scale, 1)
										or _extractFXWidth(p165.Part, 1)
										or _extractFXWidth(p165.Mesh, 1)
										or _extractFXWidth(p165.Model, 1)
										if not measured and typeof(p165.Left) == "Vector3" and typeof(p165.Right) == "Vector3" then
											measured =(p165.Left - p165.Right).Magnitude
										end
										if measured and measured == measured and measured >= 0.5 and measured <= 80 then
											_recordToolWidth(fxKind, measured)
										else
											local keys = {}
											for k in p165 do
												if#keys < 8 then
													table.insert(keys, tostring(k))
												end
											end
											table.sort(keys)
											tw.lastKeys = table.concat(keys, ",")
											if _G.AtlasUpdateToolWidthsUI then
												pcall(_G.AtlasUpdateToolWidthsUI)
											end
										end
									end
								end
								local _fxCat = _fxHideCategory[p164]
								local _hideFX = false
								if _fxCat then
									_hideFX = (t12.antilag[_fxCat] == true)
								elseif t12.antilag.particles and t64[p164] then
									_hideFX = true
								end
								if not _hideFX then
									return v786(p164, p165)
								end
							end
						end
					end))
					t4[Function] = true
				end
				t10:Add("crab_localfx", Events.LocalFX.OnClientEvent:Connect(function(evName, evData)
					if evName == "Lob" then
						if not _lobFXHooked then
							_handleLobFX(evData)
						end
						return
					end
					if evName ~= "FallingCoconut" or type(evData) ~= "table" then return end
					local _dfPos = evData.Pos
					if tonumber(evData.Radius) == 20 and (evData.Target == LocalPlayer or evData.Combo) and typeof(_dfPos) == "Vector3" then
						local _dfDur = tonumber(evData.FallDuration or evData.Duration or evData.Dur) or 2.5
						local _dfNow = os.clock()
						local _dup = false
						for _ek, _ei in t18.crabcoconut do
							if typeof(_ek) == "Vector3" and (_ek - _dfPos).Magnitude < 1.5 and type(_ei) == "table" and math.abs((_ei.Start or 0) - _dfNow) < 0.25 then
								_dup = true
								break
							end
						end
						if not _dup then
							t18.crabcoconut[_dfPos] = {
								Start = _dfNow,
								End = _dfNow + _dfDur
							}
						end
						if t1 and t1.context and (t1.status == "farm" or (t1.task1 and t1.task1.name == "crab")) then
							t1.context.cancelled2 = true
						end
					end
				end))
			end
			local u805 = os.clock()- 10
			do
				local _lobBadNames = {
					"bubble", "meteor", "fire", "ant", "spark", "petal", "leaf", "smoke", "dust",
					"flame", "snow", "warning", "grenade", "coconut", "thorn", "spike", "beam",
					"ring", "disk", "pollen", "confetti", "star", "tornado", "gust", "totem",
					"spinner", "ember", "glow", "aura", "puff", "splash", "wave", "trail",
					"shield", "zone", "billboard", "esp", "atlas", "anchor", "door", "wall",
					"mower", "lawn", "sprinkler", "soaker", "gusher", "drencher", "saturator",
					"shadow", "arrow", "mark", "cloud", "slash", "claw", "laser", "dmg", "damage",
					"text", "popup", "bloom", "bomb", "saw", "scorch", "precise", "target",
					"crosshair", "crit", "inferno", "honey", "nectar", "flower", "balloon"
				}
				local _lobReject = setmetatable({}, {__mode = "k"})
				_G._AtlasLobReject = _lobReject
				local _cachedLobFZ = nil
				local _cachedLobZones = {}
				local _lobRayParams = nil
				local _lobCollBound = false
				local function _getLobFZ()
					if _cachedLobFZ and _cachedLobFZ.Parent then return _cachedLobFZ end
					_cachedLobFZ = workspace:FindFirstChild("FlowerZones")
					table.clear(_cachedLobZones)
					return _cachedLobFZ
				end
				local function _getLobZone(name)
					if not name then return nil end
					local z = _cachedLobZones[name]
					if z and z.Parent then return z end
					local fz = _getLobFZ()
					z = fz and fz:FindFirstChild(name) or nil
					if z then _cachedLobZones[name] = z end
					return z
				end
				local function _getLobGroundY(pos, fldGuess)
					local z = _getLobZone(fldGuess)
					if z then
						return z.Position.Y + 2.5
					end
					local fz = _getLobFZ()
					if not _lobRayParams and fz then
						local okR, rp = pcall(function()
							local p = RaycastParams.new()
							p.FilterType = Enum.RaycastFilterType.Include
							p.FilterDescendantsInstances = {fz}
							return p
						end)
						if okR and rp then _lobRayParams = rp end
					end
					if _lobRayParams and fz then
						local okRay, rr = pcall(function()
							return workspace:Raycast(pos + Vector3.new(0, 6, 0), Vector3.new(0, -140, 0), _lobRayParams)
						end)
						if okRay and rr and rr.Position then
							return rr.Position.Y + 2.5
						end
					end
					local inAntY = (t1 and t1.task1 and t1.task1.name == "Ant Challenge") or (u65 == "Ant Field")
					if inAntY then
						local antZone = _getLobZone("Ant Field")
						if antZone then
							return antZone.Position.Y + 0.5
						end
						local _aMin = t18 and t18._antMin
						if _aMin then
							return _aMin.Y + 16.5
						end
					end
					return pos.Y
				end
				local function _resolveLobField(pos)
					local fld = v67 and v67(pos) or nil
					if fld then return fld end
					local curAnt = (t1 and t1.task1 and t1.task1.name == "Ant Challenge") or (u65 == "Ant Field")
					local _aMinR, _aMaxR = t18 and t18._antMin, t18 and t18._antMax
					if curAnt and _aMinR and _aMaxR then
						if pos.X >= _aMinR.X - 12 and pos.X <= _aMaxR.X + 12 and pos.Z >= _aMinR.Z - 12 and pos.Z <= _aMaxR.Z + 12 then
							return "Ant Field"
						end
					end
					if u65 then
						local zone = _getLobZone(u65)
						if zone then
							local hx = zone.Size.X * 0.5 + 10
							local hz = zone.Size.Z * 0.5 + 10
							if math.abs(pos.X - zone.Position.X) <= hx and math.abs(pos.Z - zone.Position.Z) <= hz then
								return u65
							end
						end
					end
					return nil
				end
				-- Reflect a horizontal displacement inside Ant Field walls (handles wall-bouncing lobs)
				local function _projectWithAntWalls(px, pz, vx, vz, dt)
					local _aMinP, _aMaxP = t18 and t18._antMin, t18 and t18._antMax
					if not (_aMinP and _aMaxP) then
						return px + math.clamp(vx * dt, -65, 65), pz + math.clamp(vz * dt, -65, 65), vx, vz
					end
					local minX, maxX = _aMinP.X + 2.5, _aMaxP.X - 2.5
					local minZ, maxZ = _aMinP.Z + 2.5, _aMaxP.Z - 2.5
					local nx = px + vx * dt
					local nz = pz + vz * dt
					local nvx, nvz = vx, vz
					for _ = 1, 2 do
						if nx < minX then
							nx = minX + (minX - nx) * 0.85
							nvx = math.abs(nvx) * 0.85
						elseif nx > maxX then
							nx = maxX - (nx - maxX) * 0.85
							nvx = -math.abs(nvx) * 0.85
						end
						if nz < minZ then
							nz = minZ + (minZ - nz) * 0.85
							nvz = math.abs(nvz) * 0.85
						elseif nz > maxZ then
							nz = maxZ - (nz - maxZ) * 0.85
							nvz = -math.abs(nvz) * 0.85
						end
					end
					return math.clamp(nx, minX, maxX), math.clamp(nz, minZ, maxZ), nvx, nvz
				end
				local function _solveFlightTime(hAbove, vy, g)
					if hAbove <= 0.6 and vy <= 0 then return 0.06 end
					local disc = vy * vy + 2 * g * math.max(0, hAbove)
					return math.clamp((vy + math.sqrt(math.max(0, disc))) / math.max(15, g), 0.06, 4.0)
				end
				local function _readPartVelFast(p)
					if p.Anchored then return nil end
					return p.AssemblyLinearVelocity
				end
				_G._AtlasTrackLobPart = function(inst, fromCollectibles)
					if not inst or not inst.Parent or not t18 then return end
					local nowCheck = os.clock()
					local rejUntil = _lobReject[inst]
					if rejUntil and nowCheck < rejUntil then return end
					local part = inst:IsA("BasePart") and inst or (inst:IsA("Model") and (inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart", true))) or nil
					if not part or not part.Parent then return end
					local rejP = _lobReject[part]
					if rejP and nowCheck < rejP then return end
					if (tonumber(part.Transparency) or 0) >= 0.85 or (part.LocalTransparencyModifier and part.LocalTransparencyModifier >= 0.85) then
						_lobReject[part] = nowCheck + 10.0
						if inst ~= part then _lobReject[inst] = nowCheck + 10.0 end
						return
					end
					if part.Size.Magnitude < 0.1 then
						_lobReject[part] = nowCheck + 10.0
						if inst ~= part then _lobReject[inst] = nowCheck + 10.0 end
						return
					end
					local lowerLob = string.lower(tostring(inst.Name or ""))
					local lowerPart = string.lower(tostring(part.Name or ""))
					local isNamedLob = (string.find(lowerLob, "lob", 1, true) ~= nil) or (string.find(lowerPart, "lob", 1, true) ~= nil)
					if not isNamedLob then
						for bi = 1, #_lobBadNames do
							local bad = _lobBadNames[bi]
							if string.find(lowerLob, bad, 1, true) or string.find(lowerPart, bad, 1, true) then
								_lobReject[part] = nowCheck + 15.0
								if inst ~= part then _lobReject[inst] = nowCheck + 15.0 end
								return
							end
						end
					end
					local isFromColl = (fromCollectibles == true)
					local hasDecal = (part:FindFirstChild("FrontDecal") or part:FindFirstChild("BackDecal") or part:FindFirstChildWhichIsA("Decal", true)) ~= nil
					if not isFromColl then
						local isBall = part:IsA("Part") and part.Shape == Enum.PartType.Ball and part.Size.Magnitude <= 12
						local isMeshLob = part:IsA("MeshPart") and part.Size.Magnitude <= 10
						if not (isNamedLob or ((not part.Anchored) and (isBall or isMeshLob or hasDecal))) then
							_lobReject[part] = nowCheck + 12.0
							if inst ~= part then _lobReject[inst] = nowCheck + 12.0 end
							return
						end
					end
					if not isNamedLob and t18._lastLobFXAt and (nowCheck - t18._lastLobFXAt) < 6.0 then
						return
					end
					t18._lobTracking = t18._lobTracking or setmetatable({}, {__mode = "k"})
					if t18._lobTracking[part] then return end
					local _lobCnt = t18._lobActiveCount or 0
					if _lobCnt >= 10 then return end
					t18._lobTracking[part] = true
					t18._lobActiveCount = _lobCnt + 1
					task.spawn(function()
						local function _endLobTrack()
							if t18 then
								t18._lobActiveCount = math.max(0, (t18._lobActiveCount or 1) - 1)
								if t18._lobTracking then t18._lobTracking[part] = nil end
							end
						end
						local startPos = part.Position
						local prevPos = startPos
						local lastProgPos = startPos
						local prevT = os.clock()
						local lastProgAt = prevT
						local prevVy = nil
						local prevRawVy = nil
						local prevHSpd = 0
						local vx, vy, vz = 0, 0, 0
						local hasVel = false
						local baseG = math.clamp(workspace.Gravity or 196.2, 60, 260)
						local effG = baseG
						local gSamples = 0
						local startT = prevT
						local committed = false
						local bounces = 0
						local lastBounceAt = 0
						local restitution = 0.62
						local hDamp = 0.86
						local settledFrames = 0
						local rejected = false
						local iconId = nil
						local function _grabIcon()
							if iconId then return iconId end
							local decL = part:FindFirstChild("FrontDecal") or part:FindFirstChild("BackDecal") or part:FindFirstChildWhichIsA("Decal", true)
							if decL and decL.Texture then
								iconId = string.match(tostring(decL.Texture), "%d+")
							end
							return iconId
						end
						for step = 1, 150 do
							if not RunService.Heartbeat:Wait() then break end
							if not part.Parent or not t18 then break end
							if (tonumber(part.Transparency) or 0) >= 0.85 or (part.LocalTransparencyModifier and part.LocalTransparencyModifier >= 0.85) then
								break
							end
							local nowT = os.clock()
							if (nowT - startT) > 4.5 then break end
							local curPos = part.Position
							local dt = nowT - prevT
							if dt < 0.015 then continue end
							local totalDx = curPos.X - startPos.X
							local totalDy = curPos.Y - startPos.Y
							local totalDz = curPos.Z - startPos.Z
							local totalDisp = math.sqrt(totalDx * totalDx + totalDy * totalDy + totalDz * totalDz)
							local progDx = curPos.X - lastProgPos.X
							local progDy = curPos.Y - lastProgPos.Y
							local progDz = curPos.Z - lastProgPos.Z
							if (progDx * progDx + progDy * progDy + progDz * progDz) >= 0.0625 then
								lastProgPos = curPos
								lastProgAt = nowT
							end
							local dpx, dpy, dpz = curPos.X - prevPos.X, curPos.Y - prevPos.Y, curPos.Z - prevPos.Z
							local useVx, useVy, useVz = dpx / dt, dpy / dt, dpz / dt
							if not part.Anchored then
								local av = part.AssemblyLinearVelocity
								if typeof(av) == "Vector3" and av.Magnitude >= 0.8 and av.Magnitude <= 260 then
									useVx, useVy, useVz = av.X, av.Y, av.Z
								end
							end
							local useMag = math.sqrt(useVx * useVx + useVy * useVy + useVz * useVz)
							local fldGuess = _resolveLobField(curPos) or u65
							local gY = _getLobGroundY(curPos, fldGuess)
							local heightAbove = curPos.Y - gY
							local isAntNow = (t18 and t18._inAntChallenge == true) or (t1 and t1.task1 and t1.task1.name == "Ant Challenge") or (u65 == "Ant Field") or (fldGuess == "Ant Field")
							-- Reject stationary anchored parts immediately
							if part.Anchored and totalDisp < 0.25 and (nowT - startT) >= 0.08 then
								rejected = true
								break
							end
							-- Detect real ground/combo bounce BEFORE smoothing velocity so impulse isn't smeared!
							local didBounce = false
							if prevVy ~= nil and prevVy < -3.0 and useVy > 2.2 and heightAbove <= 6.2 and (nowT - lastBounceAt) >= 0.10 then
								didBounce = true
								bounces = bounces + 1
								lastBounceAt = nowT
								settledFrames = 0
								local measRest = useVy / math.max(3.0, math.abs(prevVy))
								if measRest >= 0.25 and measRest <= 0.96 then
									restitution = (bounces == 1) and math.clamp(measRest, 0.35, 0.90) or (restitution * 0.4 + math.clamp(measRest, 0.35, 0.90) * 0.6)
								end
								local curRawH = math.sqrt(useVx * useVx + useVz * useVz)
								if prevHSpd > 2.5 and curRawH > 0.5 then
									local measHD = curRawH / prevHSpd
									if measHD >= 0.35 and measHD <= 1.05 then
										hDamp = math.clamp(measHD, 0.55, 0.96)
									end
								end
								vx, vy, vz = useVx, useVy, useVz
								hasVel = true
							elseif useMag <= 260 then
								local blend = hasVel and math.clamp(1 - math.exp(-dt * 26), 0.35, 0.92) or 1.0
								vx = vx * (1 - blend) + useVx * blend
								vy = vy * (1 - blend) + useVy * blend
								vz = vz * (1 - blend) + useVz * blend
								hasVel = true
							end
							if not didBounce and prevRawVy ~= nil and dt >= 0.02 and dt <= 0.18 then
								local measAy = (useVy - prevRawVy) / dt
								if measAy < -baseG * 0.45 and measAy > -baseG * 1.55 then
									local gMeas = math.clamp(-measAy, baseG * 0.55, baseG * 1.45)
									effG = (gSamples == 0) and (baseG * 0.45 + gMeas * 0.55) or (effG * 0.78 + gMeas * 0.22)
									gSamples = gSamples + 1
								end
							end
							local hSpd = math.sqrt(vx * vx + vz * vz)
							local speed = math.sqrt(hSpd * hSpd + vy * vy)
							local isAirborneByHeight = (heightAbove >= 3.0 and heightAbove <= 125.0)
							prevPos, prevT, prevVy, prevRawVy, prevHSpd = curPos, nowT, vy, useVy, hSpd
							local isSettled = (heightAbove <= 1.9 and math.abs(vy) < 2.2 and hSpd < 2.8)
							-- Strict anti-fake-lob gate: require real displacement + speed before committing!
							if not committed then
								local hasRealMotion = (totalDisp >= 1.5) and (speed >= 4.5) and (math.abs(vy) >= 3.0 or hSpd >= 4.5)
								if isNamedLob then
									if not hasRealMotion and (nowT - startT) < 0.35 then
										continue
									elseif not hasRealMotion then
										rejected = true
										break
									end
								else
									if not hasRealMotion then
										if (nowT - startT) >= 0.32 or step >= 8 then
											rejected = true
											break
										end
										continue
									end
									if not isAirborneByHeight and math.abs(vy) < 3.0 then
										if (nowT - startT) >= 0.25 or step >= 6 then
											rejected = true
											break
										end
										continue
									end
								end
							elseif (not isSettled) and (nowT - lastProgAt) >= 0.65 then
								-- Frozen / hovering mid-air object: purge immediately so logic never stalls
								rejected = true
								break
							end
							-- Project next impact point (with Ant Field wall reflection!)
							local tLand = _solveFlightTime(heightAbove, vy, effG)
							local predX, predZ, landVx, landVz
							if isAntNow then
								predX, predZ, landVx, landVz = _projectWithAntWalls(curPos.X, curPos.Z, vx, vz, tLand)
							else
								predX = curPos.X + math.clamp(vx * tLand, -65, 65)
								predZ = curPos.Z + math.clamp(vz * tLand, -65, 65)
								landVx, landVz = vx, vz
							end
							local predGuess = Vector3.new(predX, gY, predZ)
							local landFld = _resolveLobField(predGuess) or (isAntNow and "Ant Field" or nil)
							if landFld then
								local newGY = _getLobGroundY(predGuess, landFld)
								if math.abs(newGY - gY) > 0.35 then
									gY = newGY
									tLand = _solveFlightTime(curPos.Y - gY, vy, effG)
									if isAntNow then
										predX, predZ, landVx, landVz = _projectWithAntWalls(curPos.X, curPos.Z, vx, vz, tLand)
									else
										predX = curPos.X + math.clamp(vx * tLand, -65, 65)
										predZ = curPos.Z + math.clamp(vz * tLand, -65, 65)
										landVx, landVz = vx, vz
									end
								else
									gY = newGY
								end
							end
							local nextPos = Vector3.new(predX, gY, predZ)
							-- Simulate up to 2 extra bounces for multi-bounce combo lobs
							local finalX, finalZ = predX, predZ
							local totalT = tLand
							local simVy = math.abs(vy - effG * tLand)
							local simVx, simVz = landVx, landVz
							local estExtraBounces = 0
							local simMax = (bounces > 0) and math.max(0, 3 - bounces) or 0
							if simMax > 0 then
								for _ = 1, simMax do
									local hopVy = simVy * restitution
									if hopVy < 8.5 then break end
									estExtraBounces = estExtraBounces + 1
									local hopT = math.clamp((2 * hopVy) / math.max(15, effG), 0.12, 2.2)
									simVx, simVz = simVx * hDamp, simVz * hDamp
									if isAntNow then
										finalX, finalZ, simVx, simVz = _projectWithAntWalls(finalX, finalZ, simVx, simVz, hopT)
									else
										finalX = finalX + math.clamp(simVx * hopT, -45, 45)
										finalZ = finalZ + math.clamp(simVz * hopT, -45, 45)
									end
									totalT = totalT + hopT
									simVy = hopVy
								end
							end
							local finalPos = Vector3.new(finalX, gY, finalZ)
							if isSettled then
								settledFrames = settledFrames + 1
							else
								settledFrames = 0
							end
							local stateStr = (settledFrames >= 2) and "landed" or ((bounces > 0) and "bouncing" or "air")
							local isAntActive = (t18 and t18._inAntChallenge == true) or (t1 and t1.task1 and t1.task1.name == "Ant Challenge") or (u65 == "Ant Field")
							local fieldMatch = landFld and ((u65 and landFld == u65) or (isAntActive and landFld == "Ant Field"))
							if fieldMatch then
								local ic = _grabIcon()
								t18.predictedLobs = t18.predictedLobs or {}
								local merged = false
								for ek, ev in t18.predictedLobs do
									if ek ~= part and ev and ev.LandPos then
										local dMag = (ev.LandPos - nextPos).Magnitude
										if ev.FromFX and dMag <= 7.5 then
											if ic and not ev.IconId then ev.IconId = ic end
											merged = true
											break
										elseif dMag <= 4.5 then
											if fromCollectibles and not ev.FromCollectibles then
												t18.predictedLobs[ek] = nil
											elseif not fromCollectibles and ev.FromCollectibles then
												if ic and not ev.IconId then ev.IconId = ic end
												merged = true
												break
											end
										end
									end
								end
								if merged then
									_lobReject[part] = nowT + 4.0
									if inst ~= part then _lobReject[inst] = nowT + 4.0 end
									break
								end
								local entry = t18.predictedLobs[part] or {}
								entry.Part = part
								entry.LandPos = nextPos
								entry.NextPos = nextPos
								entry.FinalPos = finalPos
								entry.CurPos = curPos
								entry.HeightAbove = heightAbove
								entry.Field = landFld
								entry.IconId = ic or entry.IconId
								entry.FromCollectibles = fromCollectibles or entry.FromCollectibles
								entry.Bounces = bounces
								entry.ExtraBounces = estExtraBounces
								entry.State = stateStr
								entry.LandAt = nowT + tLand
								entry.FinalAt = nowT + totalT
								entry.ExpireAt = nowT + totalT + (isSettled and 1.2 or 2.0)
								entry.UpdatedAt = nowT
								entry.LastProgressAt = lastProgAt
								t18.predictedLobs[part] = entry
								committed = true
								if not isAntActive then
									local afC = t12 and t12.autofarm
									if afC and (afC.lobs or afC.collectAllLobs or afC.lobsAbsolute or afC.lobsMode == "absolute" or afC.lobsMode == "above_all" or afC.lobsMode == "above_normal" or afC.lobsMode == "normal" or (afC.smartBoostExt and afC.boostExtIncludeLobs)) then
										t1.tasks.lobs = true
										if t1.task2 and t1.task2.name ~= "lobs" and not t1.context.avoid and t1.priority.lobs and t1.priority.lobs < t1.task2.priority then
											t1.context.cancelled2 = true
										end
									end
								end
							end
							if committed and settledFrames >= 6 then
								break
							end
						end
						if rejected then
							_lobReject[part] = os.clock() + 12.0
						end
						if t18 and t18.predictedLobs and (rejected or not part.Parent or (tonumber(part.Transparency) or 0) >= 0.55 or (part.LocalTransparencyModifier and part.LocalTransparencyModifier >= 0.55)) then
							t18.predictedLobs[part] = nil
						end
						_endLobTrack()
					end)
				end
				_G._AtlasCollectedParts = _G._AtlasCollectedParts or setmetatable({}, {__mode = "k"})
				local _fastTokRemBound = false
				_G._AtlasEnsureLobTracker = function()
					local colF = workspace:FindFirstChild("Collectibles")
					if not _lobCollBound and colF then
						_lobCollBound = true
						t10:Add("lobCollectibles", colF.ChildAdded:Connect(function(tok)
							local afC = t12 and t12.autofarm
							local asC = t12 and t12.assist
							local cbC = t12 and t12.combat
							local inAntC = (t1 and t1.task1 and t1.task1.name == "Ant Challenge") or (u65 == "Ant Field")
							local antWantL = inAntC and (not cbC or cbC.antFarmLobs ~= false or cbC.antLobESP ~= false)
							local _baWantL = asC and asC.enabled and asC.smartBoostExt and afC and afC.boostExtIncludeLobs and ((not afC.enabled) or (_G._AtlasStopped == true) or (not u27))
							local want = antWantL or _baWantL or (afC and (afC.lobs or afC.collectAllLobs or (afC.smartBoostExt and afC.boostExtIncludeLobs)))
							if want and ((u27 and afC and afC.enabled) or antWantL or _baWantL) and _G._AtlasTrackLobPart then
								_G._AtlasTrackLobPart(tok, true)
							end
						end))
					end
					if not _fastTokRemBound and colF then
						_fastTokRemBound = true
						t10:Add("fastTokenRemoved", colF.ChildRemoved:Connect(function(tok)
							if _G._AtlasCollectedParts then _G._AtlasCollectedParts[tok] = true end
							if not t18 then return end
							if type(t18.predictedLobs) == "table" then t18.predictedLobs[tok] = nil end
							if type(t18.snowflakeTrack) == "table" then t18.snowflakeTrack[tok] = nil end
							if type(t18.rare) == "table" and next(t18.rare) ~= nil then
								for rk, rv in t18.rare do
									if rv == tok or (type(rv) == "table" and (rv.inst == tok or rv.Part == tok or rv.part == tok or rv.obj == tok)) then
										t18.rare[rk] = nil
									end
								end
							end
						end))
					end
				end
				_G._AtlasEnsureLobTracker()
			end
			local _avoidSpawnPos = setmetatable({}, {__mode = "k"})
			local _meteorWatchCount = 0
			local _crabWatchCount = 0
			t10:Add("particles", workspace.Particles.ChildAdded:Connect(function(child)
				local afNow = t12 and t12.autofarm
				local cbNow = t12 and t12.combat
				local afOn = afNow and afNow.enabled and u27
				local _baSmartFuzz = (t12 and t12.assist and t12.assist.enabled and t12.assist.smartToolAim and ((not (afNow and afNow.enabled)) or (_G._AtlasStopped == true) or (not u27))) == true
				local inAntFast = u27 and ((t1 and t1.task1 and t1.task1.name == "Ant Challenge") or (u65 == "Ant Field"))
				local inCrabGate = (t1 and t1.task1 and t1.task1.name == "crab") or (next(t18.cococrab) ~= nil) or (u65 == "Coconut Field")
				local dodgeOrEsp = cbNow and (cbNow.smartdodge or cbNow.safecbtokens)
				if not afOn and not _baSmartFuzz and not dodgeOrEsp and not inAntFast and not inCrabGate then
					return
				end
				local Name = child.Name
				local _isWarnCandidate = (Name == "WarningDisk")
				if not _isWarnCandidate and inCrabGate and child:IsA("BasePart") then
					local _nameLow = string.lower(Name)
					_isWarnCandidate = (string.find(_nameLow, "warning", 1, true) ~= nil or string.find(_nameLow, "coconut", 1, true) ~= nil)
				end
				if _isWarnCandidate then
					local function _isCrabCocoDisk(d)
						if not (d and d:IsA("BasePart")) then return false end
						if (d.Transparency or 0) >= 0.98 then return false end
						if d.BrickColor and d.BrickColor.Name == "Royal purple" and d.Size.X <= 36 then return false end
						local sz = d.Size
						local diam = math.max(sz.X, sz.Z)
						if d:IsA("Part") and d.Shape == Enum.PartType.Cylinder then
							diam = math.max(sz.X, sz.Y, sz.Z)
						end
						return diam > 28
					end
					local _inCrabCtx = (next(t18.cococrab) ~= nil) or (u65 == "Coconut Field") or (t1 and t1.task1 and t1.task1.name == "crab")
					if Name == "WarningDisk" and child.Size.X == 10 then
						local _spPos = child.Position
						_avoidSpawnPos[child] = _spPos
						t18.avoid[_spPos] = 8
						t18._avoidAt = t18._avoidAt or {}
						t18._avoidAt[_spPos] = os.clock() + 12
						if afOn and os.clock()- u805 > 1 and t1.status == "farm" then
							u805 = os.clock()
							t1.context.cancelled2 = true
						end
					elseif _inCrabCtx and _isCrabCocoDisk(child) then
						t18.crabcocodisk[child] = true
						if t18._crabDiag then t18._crabDiag.diskAdded += 1 end
						if t1 and t1.context and (t1.status == "farm" or t1.task2 ~= nil or (t1.task1 and t1.task1.name == "crab") or _inCrabCtx) then
							t1.context.cancelled2 = true
						end
					elseif child.Name == "WarningDisk" and child.BrickColor and child.BrickColor.Name == "Royal purple" and not child:FindFirstChild("GuiAttach") and math.max(child.Size.X, child.Size.Y, child.Size.Z) >= 14 and math.max(child.Size.X, child.Size.Y, child.Size.Z) <= 36 then
						if t18.meteorUtil then
							t18.meteorUtil.registerDisk(child)
						else
							t18.meteors[child] = true
						end
					else
						if _inCrabCtx and _crabWatchCount < 12 and child:IsA("BasePart") and child.Transparency < 0.98 and not child:FindFirstChild("GuiAttach") then
							_crabWatchCount += 1
							local szConn, ancConn, cDone
							local function _discCrabDiskConns()
								if cDone then return end
								cDone = true
								_crabWatchCount = math.max(0, _crabWatchCount - 1)
								if szConn then szConn:Disconnect(); szConn = nil end
								if ancConn then ancConn:Disconnect(); ancConn = nil end
							end
							local function _tryRegCrabDisk()
								if cDone or not child.Parent or not t18 then
									_discCrabDiskConns()
									return false
								end
								local inCrabNow = (next(t18.cococrab) ~= nil) or (u65 == "Coconut Field") or (t1 and t1.task1 and t1.task1.name == "crab")
								if inCrabNow and _isCrabCocoDisk(child) then
									t18.crabcocodisk[child] = true
									if t1 and t1.context and (t1.status == "farm" or t1.task2 ~= nil or (t1.task1 and t1.task1.name == "crab")) then
										t1.context.cancelled2 = true
									end
									_discCrabDiskConns()
									return true
								end
								return false
							end
							szConn = child:GetPropertyChangedSignal("Size"):Connect(_tryRegCrabDisk)
							ancConn = child.AncestryChanged:Connect(function(_, parent)
								if not parent then
									_discCrabDiskConns()
								end
							end)
							task.delay(0.6, _discCrabDiskConns)
						elseif _meteorWatchCount < 12 and child:IsA("BasePart") and child.Transparency < 0.98 and child.Size.X <= 36 and not child:FindFirstChild("GuiAttach") then
							_meteorWatchCount += 1
							local mSzConn, mAncConn, mDone
							local function _discMeteorConns()
								if mDone then return end
								mDone = true
								_meteorWatchCount = math.max(0, _meteorWatchCount - 1)
								if mSzConn then mSzConn:Disconnect(); mSzConn = nil end
								if mAncConn then mAncConn:Disconnect(); mAncConn = nil end
							end
							local function _tryRegMeteorDisk()
								if mDone or not child.Parent or not t18 then
									_discMeteorConns()
									return
								end
								if child.Size.X == 10 or child:FindFirstChild("GuiAttach") then
									_discMeteorConns()
									return
								end
								if child.Size.X >= 14 and child.Size.X <= 36 and child.BrickColor and child.BrickColor.Name == "Royal purple" then
									if t18.meteorUtil then
										t18.meteorUtil.registerDisk(child)
									else
										t18.meteors[child] = true
									end
									_discMeteorConns()
								end
							end
							mSzConn = child:GetPropertyChangedSignal("Size"):Connect(_tryRegMeteorDisk)
							mAncConn = child.AncestryChanged:Connect(function(_, parent)
								if not parent then
									_discMeteorConns()
								end
							end)
							task.delay(0.6, _discMeteorConns)
						end
					end
				elseif Name == "Grenade" then
					t18.grenades[child] = os.clock()
				elseif Name == "Triangle" and afOn and afNow.triangulate then
					t18.triangulate[child] = true
				elseif Name == "StickBugTotem" and afOn and t12.stickbug.enabled then
					t18.totems[child] = true
				elseif Name == "Spinner" then
					task.spawn(function()
						local function _regSpinParts(root)
							if not (t18 and root and root.Parent) then return 0 end
							local nAdded = 0
							if root:IsA("BasePart") then
								t18.spinner[root] = true
								nAdded += 1
							else
								for _, d in ipairs(root:GetDescendants()) do
									if d:IsA("BasePart") and math.max(d.Size.X, d.Size.Z) >= 4.0 then
										t18.spinner[d] = true
										nAdded += 1
									end
								end
								if nAdded == 0 then
									local fb = root:FindFirstChild("Part") or root:FindFirstChildWhichIsA("BasePart", true)
									if fb then
										t18.spinner[fb] = true
										nAdded += 1
									end
								end
							end
							return nAdded
						end
						if _regSpinParts(child) == 0 then
							local fb = child:WaitForChild("Part", 1)
							if fb and t18 then
								t18.spinner[fb] = true
							end
						else
							task.wait(0.18)
							_regSpinParts(child)
						end
					end)
				elseif Name == "Gust" or Name == "TornadoInstance" then
					t18.tornado[child] = true
				elseif Name == "PollenHealthBar" and afOn and t12.stickbug.enabled then
					t18.stickbugtext[child] = true
				elseif Name == "Guiding Star" and afOn then
					t18.guiding[child] = {}
					t1:Cancel("guiding", afNow.guiding, t1.task1, "cancelled", true)
				else
					local lowerName = string.lower(Name)
					if string.find(lowerName, "trap", 1, true) or string.find(lowerName, "splinter", 1, true) then
						t18.traps[child] = true
					elseif string.find(lowerName, "snowball", 1, true) and ((t18.snowbear and next(t18.snowbear) ~= nil) or (t1 and t1.task1 and t1.task1.name == "snowbear")) then
						if t18.snowballs then t18.snowballs[child] = os.clock() end
					elseif (Name == "Spike" or string.find(lowerName, "viciousspike", 1, true) or string.find(lowerName, "impale", 1, true) or (string.find(lowerName, "spike", 1, true) and ((t18.vicious and next(t18.vicious) ~= nil) or (t18.viciousgifted and next(t18.viciousgifted) ~= nil)))) then
						if t18.spikes then t18.spikes[child] = os.clock() end
					elseif afOn and afNow.bubblePatternOpt and t18 and t18.toolWidths then
						local tw = t18.toolWidths
						local nowM = os.clock()
						if (nowM -(t18._lastToolWidthMeasureAt or 0)) >= 0.8 then
							local fxKind = nil
							if (tw.shurikenSamples or 0) < 25 and (string.find(lowerName, "petalshuriken", 1, true) or string.find(lowerName, "shuriken", 1, true)) then
								fxKind = "shuriken"
							elseif (tw.waveSamples or 0) < 25 and (string.find(lowerName, "aquawave", 1, true) or string.find(lowerName, "waterripple", 1, true)) then
								fxKind = "wave"
							end
							if fxKind then
								local pos = nil
								if child:IsA("BasePart") then
									pos = child.Position
								elseif child:IsA("Model") then
									local ok, cf = pcall(function() return child:GetBoundingBox() end)
									if ok and cf then pos = cf.Position end
								end
								local nearMe = true
								if pos and HumanoidRootPart then
									local dx = pos.X - HumanoidRootPart.Position.X
									local dz = pos.Z - HumanoidRootPart.Position.Z
									if dx * dx + dz * dz > 22 * 22 then
										nearMe = false
									end
								end
								if nearMe then
									t18._lastToolWidthMeasureAt = nowM
									tw.seenEvents =(tw.seenEvents or 0) + 1
									tw.lastFXName = Name
									local initialW = _G._AtlasMeasureInstanceWidth and _G._AtlasMeasureInstanceWidth(child) or nil
									if initialW and initialW >= 0.5 and initialW <= 80 and _G._AtlasRecordToolWidth then
										_G._AtlasRecordToolWidth(fxKind, initialW)
									end
									task.spawn(function()
										RunService.Heartbeat:Wait()
										if not child.Parent or not t18 then return end
										local laterW = _G._AtlasMeasureInstanceWidth and _G._AtlasMeasureInstanceWidth(child) or nil
										if laterW and laterW >= 0.5 and laterW <= 80 and (not initialW or laterW > initialW + 0.05) and _G._AtlasRecordToolWidth then
											_G._AtlasRecordToolWidth(fxKind, laterW)
										end
									end)
								end
							end
						end
					end
				end
				local _inAntNow = (t1 and t1.task1 and t1.task1.name == "Ant Challenge") or (u65 == "Ant Field")
				local _antWantLob = _inAntNow and (not cbNow or cbNow.antFarmLobs ~= false or cbNow.antLobESP ~= false)
				local _asNow = t12 and t12.assist
				local _baWantLob = _asNow and _asNow.enabled and _asNow.smartBoostExt and afNow and afNow.boostExtIncludeLobs and ((not afNow.enabled) or (_G._AtlasStopped == true) or (not u27))
				local _lobWanted = _antWantLob or _baWantLob or (afNow and (afNow.lobs or afNow.collectAllLobs or (afNow.smartBoostExt and afNow.boostExtIncludeLobs)))
				local _trackLobs = (afOn or (_antWantLob and u27) or _baWantLob) and _lobWanted
				if _trackLobs then
					if (not t10:Get("lobCollectibles") or not t10:Get("fastTokenRemoved")) and _G._AtlasEnsureLobTracker then
						_G._AtlasEnsureLobTracker()
					end
					if _G._AtlasTrackLobPart and (child:IsA("BasePart") or child:IsA("Model")) then
						local fxRecent = t18 and t18._lastLobFXAt and (os.clock() - t18._lastLobFXAt) < 6.0
						if not fxRecent or string.find(Name, "Lob", 1, true) or string.find(Name, "lob", 1, true) then
							_G._AtlasTrackLobPart(child, false)
						end
					end
				end
				local _smartFuzzTrack = (afOn or _baSmartFuzz) and t12 and ((t12.face and t12.face.smartToolAim) or _baSmartFuzz) and (not t12.face or t12.face.smartPetalAim ~= false)
				if Name == "DustBunnyInstance" and ((afOn and afNow.fuzzbombs) or _smartFuzzTrack) then
					local Plane = child:WaitForChild("Plane", 2)
					if Plane and Plane.Parent and child.Parent and t18 then
						local v808 = v67(Plane.Position)
						if v808 then
							if afOn and afNow.fuzzbombs then
								t1.tasks.fuzzbombs = true
								if t1.task2 and not t1.context.avoid and t1.priority and t1.priority.fuzzbombs and t1.task2.priority and t1.priority.fuzzbombs < t1.task2.priority then
									t1.context.cancelled2 = true
								end
							end
							t18.fuzzbomb[child] = {
								Plane = Plane,
								Field = v808
							}
						end
					end
				end
			end))
			t10:Add("particles2", workspace.Particles.ChildRemoved:Connect(function(c)
				local l = c.Name
				if t18.crabcocodisk and t18.crabcocodisk[c] then
					t18.crabcocodisk[c] = nil
				end
				if l == "WarningDisk" then
					if t18.meteorUtil then
						t18.meteorUtil.removeDisk(c)
					else
						t18.meteors[c] = nil
					end
					t18.crabcocodisk[c] = nil
					if c.Size.X == 10 or _avoidSpawnPos[c] ~= nil then
						local _oldPos = _avoidSpawnPos[c]
						_avoidSpawnPos[c] = nil
						local okP, curP = pcall(function() return c.Position end)
						local _capCurPos = (okP and typeof(curP) == "Vector3") and curP or nil
						task.delay(2, function()
							if t18 then
								if _oldPos then
									t18.avoid[_oldPos] = nil
									if t18._avoidAt then t18._avoidAt[_oldPos] = nil end
								end
								if _capCurPos then
									t18.avoid[_capCurPos] = nil
									if t18._avoidAt then t18._avoidAt[_capCurPos] = nil end
								end
							end
						end)
					end
				elseif l == "Grenade" then
					t18.grenades[c] = nil
				elseif l == "Triangle" then
					t18.triangulate[c] = nil
				elseif l == "StickBugTotem" then
					t18.totems[c] = nil
				elseif l == "Spinner" then
					local spinnerPart = c:IsA("BasePart") and c or c:FindFirstChild("Part") or c:FindFirstChildWhichIsA("BasePart", true)
					if spinnerPart then
						t18.spinner[spinnerPart] = nil
						t18.avoid[spinnerPart] = nil
					end
				elseif l == "Gust" or l == "TornadoInstance" then
					t18.tornado[c] = nil
				elseif l == "PollenHealthBar" then
					t18.stickbugtext[c] = nil
				elseif l == "Guiding Star" then
					t18.guiding[c] = nil
				elseif l == "DustBunnyInstance" then
					t18.fuzzbomb[c] = nil
				end
				if t18.traps[c] then
					t18.traps[c] = nil
				end
				if t18.snowballs and t18.snowballs[c] then
					t18.snowballs[c] = nil
				end
				if t18.spikes and t18.spikes[c] then
					t18.spikes[c] = nil
				end
			end))
			do
				(function()
					local _abFolder = _G.AtlasAttackBoxFolder
					if _abFolder and _abFolder.Parent then
						pcall(function() _abFolder:Destroy() end)
					end
					_G.AtlasAttackBoxFolder = nil
					local _abPool = {}
					local _abUsed = 0
					local _abRingPool = {}
					local _abRingUsed = 0
					local _abWirePool = {}
					local _abWireUsed = 0
					local _abLabelPool = {}
					local _abLabelUsed = 0
					local _abLastTick = 0
					local _abPrevPos = setmetatable({}, {__mode = "k"})
					local _abCrabClaws = setmetatable({}, {__mode = "k"})
					local _abFixedBox = setmetatable({}, {__mode = "k"})
					local _abGrenadeTime = setmetatable({}, {__mode = "k"})
					local _abHazards = {}
					local _abHazardCount = 0
					local _abHazardTick = 0
					local _abPredMobs = {}
					local _abPredMobCount = 0
					local _abActiveSpinners = {}
					local _abActiveSpinnerCount = 0
					local _abCombatCol = Color3.fromRGB(55, 240, 155)
					local _abWasCollecting = false
					local _abSafeTokenTarget = nil
					local _abCombatIcons = {
						["1629649299"] = {"Focus", 9},
						["1442700745"] = {"Rage", 10},
						["253828517"] = {"Melody", 10},
						["1629547638"] = {"Token Link", 9},
						["1472256444"] = {"Baby Love", 7},
						["65867881"] = {"Haste", 7},
						["8173559749"] = {"Precision", 9},
						["8172818074"] = {"Precision", 9},
						["4519549299"] = {"Inferno", 8},
						["4528208186"] = {"Flame Fuel", 6},
						["4519523935"] = {"Triangulate", 8},
						["1472425802"] = {"Bear Morph", 7},
						["3582519526"] = {"Tornado", 7},
						["4528414666"] = {"Summon Frog", 5}
					}
					pcall(function()
						local buffs = ReplicatedStorage:FindFirstChild("Buffs")
						local rageObj = buffs and buffs:FindFirstChild("Rage Icon", true)
						if rageObj and (rageObj:IsA("Decal") or rageObj:IsA("ImageLabel")) then
							local img = rageObj:IsA("Decal") and rageObj.Texture or rageObj.Image
							local id = string.match(tostring(img), "%d+")
							if id then
								_abCombatIcons[id] = {"Rage", 9}
							end
						end
					end)
					t18.combattokens = t18.combattokens or {}
					_G.AtlasCombatTokenIcons = _abCombatIcons
					local _abWasDodging = false
					local _abLastDodgeDir = nil
					local _abLastDodgeAt = 0
					local _abLastDodgeJump = false
					local _abLastUseSmartDodge = false
					local _abLastJumpAt = 0
					local _abEscapeDir = nil
					local _abEscapeAt = 0
					local _abRegularJumpMobs = {
						["Ladybug"] = true,
						["Rhino Beetle"] = true,
						["Spider"] = true,
						["Mantis"] = true,
						["Scorpion"] = true,
						["Werewolf"] = true,
						["Ant"] = true,
						["Giant Ant"] = true,
						["Army Ant"] = true,
						["Fire Ant"] = true,
						["Stick Nymph"] = true
					}
					local function _abIsRegularJumpMob(mob)
						if typeof(mob) ~= "Instance" or not mob.Parent then
							return false
						end
						local mt = mob:FindFirstChild("MonsterType")
						if mt and mt.Value and _abRegularJumpMobs[mt.Value] then
							return true
						end
						local nm = mob.Name
						return string.find(nm, "Ladybug", 1, true) ~= nil
						or string.find(nm, "Rhino", 1, true) ~= nil
						or string.find(nm, "Spider", 1, true) ~= nil
						or string.find(nm, "Mantis", 1, true) ~= nil
						or string.find(nm, "Scorpion", 1, true) ~= nil
						or string.find(nm, "Werewolf", 1, true) ~= nil
						or string.find(nm, "Ant", 1, true) ~= nil
						or string.find(nm, "Nymph", 1, true) ~= nil
					end
					local _abDodgePoints = {}
					local _abDodgePointCount = 0
					local _abHotkeySnap = nil
					local _abColor = Color3.fromRGB(255, 65, 65)
					local _abPredictColor = Color3.fromRGB(255, 200, 35)
					local _abTrapColor = Color3.fromRGB(220, 90, 255)
					local _abTypes = {
						"Mobs",
						"Stick Bug Spinners",
						"Windy Tornado",
						"Crab Claws",
						"Crab Coconuts",
						"Warning Disks"
					}
					local _abHotkeyList = {
						"None",
						"H",
						"J",
						"K",
						"L",
						"V",
						"X",
						"Z",
						"F6",
						"F7",
						"F8"
					}
					local _abKeyCodes = {
						H = Enum.KeyCode.H,
						J = Enum.KeyCode.J,
						K = Enum.KeyCode.K,
						L = Enum.KeyCode.L,
						V = Enum.KeyCode.V,
						X = Enum.KeyCode.X,
						Z = Enum.KeyCode.Z,
						F6 = Enum.KeyCode.F6,
						F7 = Enum.KeyCode.F7,
						F8 = Enum.KeyCode.F8
					}
					local function _abResolveColor(raw, fallback)
						if type(raw) == "table" and raw[1] and raw[2] and raw[3] then
							return Color3.fromHSV(raw[1], raw[2], raw[3])
						elseif typeof(raw) == "Color3" then
							return raw
						end
						return fallback
					end
					local _abLastColKey = nil
					local function _abUpdateColor()
						local cb = t12 and t12.combat
						if cb then
							local k = tostring(cb.attackboxcolor) .. "|" .. tostring(cb.predictcolor) .. "|" .. tostring(cb.trapcolor)
							if k == _abLastColKey then return end
							_abLastColKey = k
							_abColor = _abResolveColor(cb.attackboxcolor, Color3.fromRGB(255, 65, 65))
							_abPredictColor = _abResolveColor(cb.predictcolor, Color3.fromRGB(255, 200, 35))
							_abTrapColor = _abResolveColor(cb.trapcolor, Color3.fromRGB(220, 90, 255))
						end
					end
					local function _abAnyEnabled()
						local cb = t12 and t12.combat
						return cb and (cb.smartdodge or cb.safecbtokens) or false
					end
					local function _abAllowed(cat)
						local f = t12.combat.attackboxtypes
						if not f or type(f) ~= "table" then
							return true
						end
						if next(f) == nil then
							return true
						end
						return f[cat] == true
					end
					local _abPrevUsed, _abPrevRingUsed, _abPrevWireUsed, _abPrevLabelUsed = 0, 0, 0, 0
					local _abIdleTrimAt = 0
					local function _abTrimPools(keepParts, keepRings, keepWires, keepLabels)
						keepParts = keepParts or 0
						keepRings = keepRings or keepParts
						keepWires = keepWires or keepParts
						keepLabels = keepLabels or keepParts
						for i = #_abPool, keepParts + 1, -1 do
							local p = _abPool[i]
							_abPool[i] = nil
							if p then pcall(p.Destroy, p) end
						end
						for i = #_abRingPool, keepRings + 1, -1 do
							local e = _abRingPool[i]
							_abRingPool[i] = nil
							if e and e.part then pcall(e.part.Destroy, e.part) end
						end
						for i = #_abWirePool, keepWires + 1, -1 do
							local e = _abWirePool[i]
							_abWirePool[i] = nil
							if e and e.part then pcall(e.part.Destroy, e.part) end
						end
						for i = #_abLabelPool, keepLabels + 1, -1 do
							local e = _abLabelPool[i]
							_abLabelPool[i] = nil
							if e and e.anchor then pcall(e.anchor.Destroy, e.anchor) end
						end
						if keepParts == 0 and keepRings == 0 and keepWires == 0 and keepLabels == 0 then
							_abPrevUsed, _abPrevRingUsed, _abPrevWireUsed, _abPrevLabelUsed = 0, 0, 0, 0
							if _abFolder then
								pcall(_abFolder.Destroy, _abFolder)
								_abFolder = nil
								_G.AtlasAttackBoxFolder = nil
							end
						end
					end
					pcall(function()
						local oldAb = workspace:FindFirstChild("AtlasAttackHitboxes")
						if oldAb then oldAb:Destroy() end
					end)
					if _AtlasCore and _AtlasCore.RegisterCleanup then
						_AtlasCore.RegisterCleanup(function()
							_abTrimPools(0, 0, 0, 0)
						end)
					end
					local function _abGetFolder()
						if _abFolder and _abFolder.Parent then
							return _abFolder
						end
						_abFolder = Instance.new("Folder")
						_abFolder.Name = "AtlasAttackHitboxes"
						_abFolder.Parent = workspace
						_G.AtlasAttackBoxFolder = _abFolder
						return _abFolder
					end
					local function _abAcquire(shape, col)
						_abUsed += 1
						local p = _abPool[_abUsed]
						if not p or not p.Parent then
							p = Instance.new("Part")
							p.Anchored = true
							p.CanCollide = false
							p.CanQuery = false
							p.CanTouch = false
							p.CastShadow = false
							p.Material = Enum.Material.Neon
							p.TopSurface = Enum.SurfaceType.Smooth
							p.BottomSurface = Enum.SurfaceType.Smooth
							p.Parent = _abGetFolder()
							_abPool[_abUsed] = p
						end
						if p.Shape ~= shape then
							p.Shape = shape
						end
						p.Color = col or _abColor
						return p
					end
					local function _abDrawRing(worldPos, radius, edgeAlpha, fillAlpha, col, strokePx)
						local d = math.max(1.2, radius * 2)
						_abRingUsed += 1
						local entry = _abRingPool[_abRingUsed]
						if not entry or not entry.part or not entry.part.Parent then
							local part = Instance.new("Part")
							part.Anchored = true
							part.CanCollide = false
							part.CanQuery = false
							part.CanTouch = false
							part.CastShadow = false
							part.Transparency = 1
							part.Size = Vector3.new(d, 0.05, d)
							part.Parent = _abGetFolder()
							local sg = Instance.new("SurfaceGui")
							sg.Face = Enum.NormalId.Top
							sg.AlwaysOnTop = false
							sg.LightInfluence = 0
							sg.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
							sg.CanvasSize = Vector2.new(256, 256)
							sg.Adornee = part
							sg.Parent = part
							local frame = Instance.new("Frame")
							frame.AnchorPoint = Vector2.new(0.5, 0.5)
							frame.Position = UDim2.fromScale(0.5, 0.5)
							frame.Size = UDim2.fromScale(0.95, 0.95)
							frame.BorderSizePixel = 0
							frame.Parent = sg
							local corner = Instance.new("UICorner")
							corner.CornerRadius = UDim.new(1, 0)
							corner.Parent = frame
							local stroke = Instance.new("UIStroke")
							stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
							stroke.Thickness = 8
							stroke.Parent = frame
							entry = {part = part, sg = sg, frame = frame, stroke = stroke}
							_abRingPool[_abRingUsed] = entry
						end
						local c = col or _abColor
						entry.part.Size = Vector3.new(d, 0.05, d)
						entry.part.CFrame = CFrame.new(worldPos.X, worldPos.Y, worldPos.Z)
						entry.frame.BackgroundColor3 = c
						entry.frame.BackgroundTransparency = math.clamp(fillAlpha, 0.85, 0.98)
						entry.stroke.Color = c
						entry.stroke.Transparency = math.clamp(edgeAlpha, 0.05, 0.75)
						entry.stroke.Thickness = strokePx and math.max(2, math.round(strokePx * 0.5)) or math.clamp(math.round(90 / math.max(8, d)), 2, 7)
						entry.sg.Enabled = true
					end
					local function _abDrawCylinderZone(cx, floorY, height, radius, edgeAlpha, fillAlpha, col, strokePx)
						_abDrawRing(Vector3.new(cx.X, floorY + 0.14, cx.Z), radius, edgeAlpha, math.max(fillAlpha, 0.92), col, strokePx)
						if height and height > 0.7 then
							local topEdge = math.clamp(edgeAlpha + 0.22, 0.15, 0.80)
							local topStroke = math.max(3, (strokePx or math.clamp(math.round(160 / math.max(8, radius * 2)), 4, 10))- 2)
							_abDrawRing(Vector3.new(cx.X, floorY + height, cx.Z), radius, topEdge, 0.98, col, topStroke)
						end
					end
					local function _abDrawWireBox(cf, size, edgeAlpha, fillAlpha, col, lineThick)
						local sx = math.max(0.4, size.X)
						local sy = math.max(0.4, size.Y)
						local sz = math.max(0.4, size.Z)
						_abWireUsed += 1
						local entry = _abWirePool[_abWireUsed]
						if not entry or not entry.part or not entry.part.Parent then
							local part = Instance.new("Part")
							part.Anchored = true
							part.CanCollide = false
							part.CanQuery = false
							part.CanTouch = false
							part.CastShadow = false
							part.Transparency = 1
							part.Parent = _abGetFolder()
							local sb = Instance.new("SelectionBox")
							sb.Adornee = part
							sb.Parent = part
							entry = {part = part, sb = sb}
							_abWirePool[_abWireUsed] = entry
						end
						local c = col or _abColor
						entry.part.Size = Vector3.new(sx, sy, sz)
						entry.part.CFrame = cf
						entry.sb.Color3 = c
						entry.sb.SurfaceColor3 = c
						entry.sb.LineThickness = lineThick or 0.06
						entry.sb.Transparency = math.clamp(edgeAlpha, 0.05, 0.75)
						entry.sb.SurfaceTransparency = math.clamp(fillAlpha, 0.80, 0.98)
						entry.sb.Visible = true
					end
					local function _abDrawLabel(worldPos, text, col)
						_abLabelUsed += 1
						local entry = _abLabelPool[_abLabelUsed]
						if not entry or not entry.anchor or not entry.anchor.Parent then
							local anchor = Instance.new("Part")
							anchor.Anchored = true
							anchor.CanCollide = false
							anchor.CanQuery = false
							anchor.CanTouch = false
							anchor.CastShadow = false
							anchor.Transparency = 1
							anchor.Size = Vector3.new(0.2, 0.2, 0.2)
							anchor.Parent = _abGetFolder()
							local bb = Instance.new("BillboardGui")
							bb.AlwaysOnTop = true
							bb.Size = UDim2.fromOffset(80, 18)
							bb.StudsOffset = Vector3.new(0, 1.4, 0)
							bb.MaxDistance = 180
							bb.Adornee = anchor
							bb.Parent = anchor
							local lbl = Instance.new("TextLabel")
							lbl.BackgroundTransparency = 1
							lbl.Size = UDim2.fromScale(1, 1)
							lbl.Font = Enum.Font.GothamBold
							lbl.TextSize = 12
							lbl.TextStrokeTransparency = 0.2
							lbl.TextStrokeColor3 = Color3.new(0, 0, 0)
							lbl.Parent = bb
							entry = {anchor = anchor, bb = bb, lbl = lbl}
							_abLabelPool[_abLabelUsed] = entry
						end
						entry.anchor.Position = worldPos
						entry.lbl.Text = text
						entry.lbl.TextColor3 = col or _abColor
						entry.bb.Enabled = true
					end
					local function _abDrawLine(p1, p2, width, alpha, col)
						local delta = p2 - p1
						local len = delta.Magnitude
						if len < 0.6 then
							return
						end
						local p = _abAcquire(Enum.PartType.Block, col)
						p.Size = Vector3.new(width, 0.14, len)
						p.CFrame = CFrame.lookAt((p1 + p2) * 0.5, p2)
						p.Transparency = math.clamp(alpha, 0.15, 0.85)
					end
					local function _abGetBounds(obj)
						if typeof(obj) ~= "Instance" or not obj.Parent then
							return nil, nil, nil
						end
						if obj:IsA("BasePart") then
							local sz = obj.Size
							local rad = math.max(0.8, math.max(sz.X, sz.Z) * 0.5)
							return obj.CFrame, sz, rad
						elseif obj:IsA("Model") then
							local ok, cf, sz = pcall(function() return obj:GetBoundingBox() end)
							if ok and cf and sz and sz.Magnitude > 0.1 then
								local rad = math.max(1.0, math.max(sz.X, sz.Z) * 0.5)
								return cf, sz, rad
							end
							local pp = obj.PrimaryPart or obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Body") or obj:FindFirstChild("Part")
							if pp and pp:IsA("BasePart") then
								local s = pp.Size
								return pp.CFrame, s, math.max(0.8, math.max(s.X, s.Z) * 0.5)
							end
						end
						return nil, nil, nil
					end
					local _abLimbPattern = {"arm", "leg", "hand", "foot", "wing", "claw", "pincer", "antenna", "feeler", "tail", "joint", "limb", "ear", "eye", "pupil", "brow", "nose", "mouth", "spark", "glow", "effect", "particles", "shadow", "healthbar"}
					local _abHitboxPattern = {"hitbox", "hurtbox", "damagebox", "attackbox", "touchbox", "dmgbox", "damagezone", "dmgzone", "hitpart", "attackpart", "hurtpart", "touchpart", "killbrick", "collisionbox", "hitvolume", "damage"}
					local _abDecorPattern = {"healthbar", "spark", "glow", "effect", "particle", "shadow", "gui", "bbg", "decal", "sound", "light", "attachment", "camera"}
					local function _abMatchAny(n, pat)
						local ln = string.lower(n)
						for i = 1, #pat do
							if string.find(ln, pat[i], 1, true) then
								return true
							end
						end
						return false
					end
					local function _abIsLimbName(n)
						return _abMatchAny(n, _abLimbPattern)
					end
					local function _abIsHitboxName(n)
						return _abMatchAny(n, _abHitboxPattern) and not _abMatchAny(n, _abDecorPattern)
					end
					local function _abIsDecorName(n)
						return _abMatchAny(n, _abDecorPattern)
					end
					local function _abMakeYawCF(pos, lookVec)
						local lx = lookVec and lookVec.X or 0
						local lz = lookVec and lookVec.Z or - 1
						local mag = math.sqrt(lx * lx + lz * lz)
						if mag < 0.01 then
							return CFrame.new(pos)
						end
						return CFrame.lookAt(pos, Vector3.new(pos.X + lx / mag, pos.Y, pos.Z + lz / mag))
					end
					local function _abFindCoreRoot(obj)
						local r = obj:FindFirstChild("HumanoidRootPart")
						or obj:FindFirstChild("Torso")
						or obj:FindFirstChild("UpperTorso")
						or obj:FindFirstChild("LowerTorso")
						or obj:FindFirstChild("Body")
						or obj:FindFirstChild("Shell")
						or obj:FindFirstChild("RootPart")
						or obj.PrimaryPart
						if r and r:IsA("BasePart") then
							return r
						end
						local bestDmg, bestDmgVol = nil, 0
						local best, bestVol = nil, 0
						for _, d in ipairs(obj:GetDescendants()) do
							if d:IsA("BasePart") then
								local s = d.Size
								local v = s.X * s.Y * s.Z
								local dn = d.Name
								if (d:FindFirstChildOfClass("TouchTransmitter") ~= nil or _abIsHitboxName(dn) or (d.CanTouch == true and d.Transparency >= 0.95 and not _abIsDecorName(dn))) and s.Magnitude >= 0.8 then
									if v > bestDmgVol then
										bestDmgVol = v
										bestDmg = d
									end
								elseif d.Transparency < 0.95 and not _abIsLimbName(dn) then
									if v > bestVol then
										bestVol = v
										best = d
									end
								end
							end
						end
						return bestDmg or best
					end
					local function _abAddPartCornersToAABB(part, yawCF, bounds)
						local pcf = part.CFrame
						local hx, hy, hz = part.Size.X * 0.5, part.Size.Y * 0.5, part.Size.Z * 0.5
						local rel = yawCF:ToObjectSpace(pcf)
						local rx, ry, rz = rel.X, rel.Y, rel.Z
						local _, _, _, r00, r01, r02, r10, r11, r12, r20, r21, r22 = rel:GetComponents()
						local ex = math.abs(r00) * hx + math.abs(r01) * hy + math.abs(r02) * hz
						local ey = math.abs(r10) * hx + math.abs(r11) * hy + math.abs(r12) * hz
						local ez = math.abs(r20) * hx + math.abs(r21) * hy + math.abs(r22) * hz
						if rx - ex < bounds.minX then bounds.minX = rx - ex end
						if ry - ey < bounds.minY then bounds.minY = ry - ey end
						if rz - ez < bounds.minZ then bounds.minZ = rz - ez end
						if rx + ex > bounds.maxX then bounds.maxX = rx + ex end
						if ry + ey > bounds.maxY then bounds.maxY = ry + ey end
						if rz + ez > bounds.maxZ then bounds.maxZ = rz + ez end
						bounds.count += 1
					end
					local function _abGetMobBox(obj)
						if typeof(obj) ~= "Instance" or not obj.Parent then
							return nil, nil, nil, nil, nil, nil
						end
						local now = os.clock()
						local cached = _abFixedBox[obj]
						if cached then
							local ttl = cached.provisional and 0.35 or 2.0
							local partsValid = true
							if cached.hitParts then
								for hi = 1, #cached.hitParts do
									local hp = cached.hitParts[hi]
									if not hp or not hp.Parent then
										partsValid = false
										break
									end
								end
							end
							if partsValid and (now - cached.t) < ttl then
								local root = cached.root
								local pos, look
								if root and root.Parent then
									local rcf = root.CFrame
									pos = rcf.Position
									look = rcf.LookVector
								elseif obj:IsA("BasePart") then
									local ocf = obj.CFrame
									pos = ocf.Position
									look = ocf.LookVector
								elseif obj:IsA("Model") then
									local nr = _abFindCoreRoot(obj)
									if nr then
										cached.root = nr
										root = nr
										local ncf = nr.CFrame
										pos = ncf.Position
										look = ncf.LookVector
									else
										local ok, piv = pcall(function() return obj:GetPivot() end)
										if ok and piv then
											pos = piv.Position
											look = piv.LookVector
										end
									end
								end
								if pos then
									local yawCF = _abMakeYawCF(pos, look)
									return yawCF * CFrame.new(cached.localOffset), cached.size, cached.rad, root, cached.source, cached.hitParts
								end
								return nil, nil, nil, nil, nil, nil
							end
						end
						if obj:IsA("BasePart") then
							local sz = obj.Size
							local rad = math.max(0.8, math.max(sz.X, sz.Z) * 0.5)
							local src = (obj:FindFirstChildOfClass("TouchTransmitter") ~= nil and "touch") or (_abIsHitboxName(obj.Name) and "explicit") or ((obj.CanTouch == true and obj.Transparency >= 0.95) and "cantouch") or "part"
							local hps = (src ~= "part") and {obj} or nil
							_abFixedBox[obj] = {root = obj, size = sz, localOffset = Vector3.zero, rad = rad, source = src, hitParts = hps, provisional = false, t = now}
							local ocf = obj.CFrame
							return _abMakeYawCF(ocf.Position, ocf.LookVector), sz, rad, obj, src, hps
						end
						if not obj:IsA("Model") then
							return nil, nil, nil, nil, nil, nil
						end
						local root = _abFindCoreRoot(obj)
						local rootPos, rootLook
						if root and root:IsA("BasePart") then
							local rcf = root.CFrame
							rootPos = rcf.Position
							rootLook = rcf.LookVector
						else
							local ok, piv = pcall(function() return obj:GetPivot() end)
							if not ok or not piv then
								return nil, nil, nil, nil, nil, nil
							end
							rootPos = piv.Position
							rootLook = piv.LookVector
						end
						local yawCF = _abMakeYawCF(rootPos, rootLook)
						local chosenSize, localOffset, provisional = nil, Vector3.zero, false
						local source, hitParts = "body", nil
						local explicitBounds = {minX = math.huge, minY = math.huge, minZ = math.huge, maxX = - math.huge, maxY = - math.huge, maxZ = - math.huge, count = 0}
						local touchBounds = {minX = math.huge, minY = math.huge, minZ = math.huge, maxX = - math.huge, maxY = - math.huge, maxZ = - math.huge, count = 0}
						local invisBounds = {minX = math.huge, minY = math.huge, minZ = math.huge, maxX = - math.huge, maxY = - math.huge, maxZ = - math.huge, count = 0}
						local coreBounds = {minX = math.huge, minY = math.huge, minZ = math.huge, maxX = - math.huge, maxY = - math.huge, maxZ = - math.huge, count = 0}
						local explicitParts, touchParts, invisParts = {}, {}, {}
						local _descs = obj:GetDescendants()
						for _di = 1, #_descs do
							local d = _descs[_di]
							if d:IsA("BasePart") then
								local dn = d.Name
								local ds = d.Size
								local dMag = ds.Magnitude
								local par = d.Parent
								local inAcc = par and par:IsA("Accessory")
								if not inAcc and dMag > 0.3 then
									if _abIsHitboxName(dn) and math.max(ds.X, ds.Z) <= 45 then
										_abAddPartCornersToAABB(d, yawCF, explicitBounds)
										if #explicitParts < 16 then
											explicitParts[#explicitParts + 1] = d
										end
									end
									-- Never skip limb-named parts when they carry a real TouchTransmitter
									if d:FindFirstChildOfClass("TouchTransmitter") ~= nil then
										_abAddPartCornersToAABB(d, yawCF, touchBounds)
										if #touchParts < 16 then
											touchParts[#touchParts + 1] = d
										end
									elseif dn ~= "HumanoidRootPart" and d.CanTouch == true and d.Transparency >= 0.95 and not _abIsDecorName(dn) and dMag >= 1.0 and math.max(ds.X, ds.Z) <= 45 then
										_abAddPartCornersToAABB(d, yawCF, invisBounds)
										if #invisParts < 16 then
											invisParts[#invisParts + 1] = d
										end
									end
									if dn ~= "HumanoidRootPart" and d.Transparency < 0.95 and not _abIsLimbName(dn) then
										_abAddPartCornersToAABB(d, yawCF, coreBounds)
									end
								end
							end
						end
						local pickedBounds = nil
						if explicitBounds.count > 0 then
							pickedBounds = explicitBounds
							source = "explicit"
							hitParts = explicitParts
						elseif touchBounds.count > 0 then
							pickedBounds = touchBounds
							source = "touch"
							hitParts = touchParts
						elseif invisBounds.count > 0 then
							pickedBounds = invisBounds
							source = "cantouch"
							hitParts = invisParts
						elseif coreBounds.count > 0 then
							pickedBounds = coreBounds
							source = "body"
						end
						if pickedBounds then
							local sx = math.clamp(pickedBounds.maxX - pickedBounds.minX, 1.0, 45)
							local sy = math.clamp(pickedBounds.maxY - pickedBounds.minY, 1.0, 45)
							local sz = math.clamp(pickedBounds.maxZ - pickedBounds.minZ, 1.0, 45)
							chosenSize = Vector3.new(sx, sy, sz)
							localOffset = Vector3.new((pickedBounds.minX + pickedBounds.maxX) * 0.5, (pickedBounds.minY + pickedBounds.maxY) * 0.5, (pickedBounds.minZ + pickedBounds.maxZ) * 0.5)
						else
							provisional = true
							source = "bounds"
							local ok, cf, sz = pcall(function() return obj:GetBoundingBox() end)
							if ok and cf and sz and sz.Magnitude > 0.1 then
								chosenSize = sz
								localOffset = yawCF:PointToObjectSpace(cf.Position)
							elseif root and root:IsA("BasePart") then
								chosenSize = root.Size
							end
						end
						if not chosenSize then
							return nil, nil, nil, nil, nil, nil
						end
						local mn = obj.Name
						if source ~= "explicit" and source ~= "touch" then
							if string.find(mn, "Stick Bug", 1, true) then
								chosenSize = Vector3.new(math.min(chosenSize.X, 3.0), math.clamp(chosenSize.Y, 4.0, 7.0), math.min(chosenSize.Z, 3.0))
								localOffset = Vector3.new(0, localOffset.Y, 0)
							elseif string.find(mn, "Stick Nymph", 1, true) then
								chosenSize = Vector3.new(math.min(chosenSize.X, 2.6), math.clamp(chosenSize.Y, 2.4, 4.8), math.min(chosenSize.Z, 2.6))
								localOffset = Vector3.new(0, localOffset.Y, 0)
							end
						end
						local rad = math.max(0.8, math.max(chosenSize.X, chosenSize.Z) * 0.5)
						_abFixedBox[obj] = {
							root =(root and root:IsA("BasePart")) and root or nil,
							size = chosenSize,
							localOffset = localOffset,
							rad = rad,
							source = source,
							hitParts = hitParts,
							provisional = provisional,
							t = now,
							dmgR = nil,
							floorY = cached and cached.floorY or nil,
							floorT = cached and cached.floorT or 0
						}
						return yawCF * CFrame.new(localOffset), chosenSize, rad, (root and root:IsA("BasePart")) and root or nil, source, hitParts
					end
					local _abMobDmgRadii = {
						{"Tunnel Bear", 18.5},
						{"Stump Snail", 18.5},
						{"Coconut Crab", 26.0},
						{"Mondo Chick", 17.5},
						{"King Beetle", 13.5},
						{"Snowbear", 12.5},
						{"Werewolf", 10.5},
						{"Commando Chick", 9.5},
						{"Stick Bug", 8.5},
						{"Vicious", 9.5},
						{"Windy Bee", 9.5},
						{"Spider", 8.5},
						{"Giant Ant", 8.5},
						{"Fire Ant", 6.5},
						{"Army Ant", 6.0},
						{"Mantis", 8.0},
						{"Scorpion", 7.5},
						{"Ladybug", 6.0},
						{"Rhino Beetle", 6.0},
						{"Stick Nymph", 6.2},
						{"Aphid", 6.0},
						{"Ant", 6.0}
					}
					local _abRayParams = RaycastParams.new()
					_abRayParams.FilterType = Enum.RaycastFilterType.Exclude
					local _abFloorRayVec = Vector3.new(0, -45, 0)
					local _abFloorExclNames = {"Monsters", "Collectibles", "Particles", "FlowerZones", "Balloons"}
					local _abFloorExclRefs = {}
					local _abFloorFilter = {}
					local _abFloorLastChar, _abFloorLastFld = nil, nil
					if _AtlasCore and _AtlasCore.RegisterCleanup then
						_AtlasCore.RegisterCleanup(function()
							table.clear(_abFloorExclRefs)
							table.clear(_abFloorFilter)
							_abFloorLastChar, _abFloorLastFld = nil, nil
						end)
					end
					local function _abGetFloorY(obj, cf, sz, nowClock)
						local cached = _abFixedBox[obj]
						if cached and cached.floorY and (nowClock -(cached.floorT or 0)) < 0.25 then
							return cached.floorY
						end
						local dirty = (_abFloorLastChar ~= Character) or (_abFloorLastFld ~= _abFolder)
						for i = 1, 5 do
							local ref = _abFloorExclRefs[i]
							if not ref or not ref.Parent then
								ref = workspace:FindFirstChild(_abFloorExclNames[i])
								if ref ~= _abFloorExclRefs[i] then
									_abFloorExclRefs[i] = ref
									dirty = true
								end
							end
						end
						if dirty then
							_abFloorLastChar = Character
							_abFloorLastFld = _abFolder
							table.clear(_abFloorFilter)
							for i = 1, 5 do
								local ref = _abFloorExclRefs[i]
								if ref then _abFloorFilter[#_abFloorFilter + 1] = ref end
							end
							if Character then _abFloorFilter[#_abFloorFilter + 1] = Character end
							if _abFolder then _abFloorFilter[#_abFloorFilter + 1] = _abFolder end
							_abRayParams.FilterDescendantsInstances = _abFloorFilter
						end
						local origin = Vector3.new(cf.Position.X, cf.Position.Y + sz.Y * 0.25, cf.Position.Z)
						local ok, res = pcall(workspace.Raycast, workspace, origin, _abFloorRayVec, _abRayParams)
						local fy
						if ok and res and res.Position then
							fy = res.Position.Y
						else
							fy = cf.Position.Y - sz.Y * 0.5
						end
						if cached then
							cached.floorY = fy
							cached.floorT = nowClock
						end
						return fy
					end
					local _abBossSafeFloor = {
						"Tunnel Bear", "Stump Snail", "Coconut Crab", "Mondo Chick",
						"King Beetle", "Snowbear", "Commando Chick", "Stick Bug",
						"Vicious", "Windy Bee"
					}
					local function _abGetRealAttackRadius(obj, torsoRad)
						local fallback = math.clamp(torsoRad + 1.5, 4.0, 18.0)
						if typeof(obj) ~= "Instance" then
							return fallback
						end
						local mn = obj.Name
						local cached = _abFixedBox[obj]
						if cached and cached.dmgR then
							return cached.dmgR
						end
						local hasRealBox = cached and (cached.source == "explicit" or cached.source == "touch" or cached.source == "cantouch")
						local isBoss = false
						for i = 1, #_abBossSafeFloor do
							if string.find(mn, _abBossSafeFloor[i], 1, true) then
								isBoss = true
								break
							end
						end
						local r = nil
						if not hasRealBox or isBoss then
							local baseName =(mn:gsub("%s*%(Lvl%s*%d+%)", ""))
							local mt = t11 and t11.MonsterTypes
							if mt and mt[baseName] then
								local info = mt[baseName]
								local st = info.Stats
								local cand =(st and (st.AttackRange or st.DamageRadius or st.HitRadius or st.TouchRange or st.Range)) or info.AttackRange or info.DamageRadius
								if type(cand) == "number" and cand >= 2 and cand <= 35 then
									r = cand
								end
							end
							if not r then
								for i = 1, #_abMobDmgRadii do
									local row = _abMobDmgRadii[i]
									if string.find(mn, row[1], 1, true) then
										r = row[2]
										break
									end
								end
							end
						end
						if hasRealBox and not isBoss then
							r = math.max(torsoRad + 0.5, 1.5)
						else
							r = math.max(r or fallback, torsoRad)
						end
						if cached then
							cached.dmgR = r
						end
						return r
					end
					local function _abExtendBoxToFloor(cf, sz, floorY)
						local topY = cf.Position.Y + sz.Y * 0.5
						local botY = math.min(cf.Position.Y - sz.Y * 0.5, floorY)
						if topY - botY < 1.2 then
							topY = botY + 1.2
						end
						local newH = topY - botY
						local newCenter = Vector3.new(cf.Position.X, (topY + botY) * 0.5, cf.Position.Z)
						local rot = cf - cf.Position
						return CFrame.new(newCenter) * rot, Vector3.new(sz.X, newH, sz.Z)
					end
					local function _abGetCrabClaws(crab, nowClock)
						local cached = _abCrabClaws[crab]
						if cached and nowClock - cached.t < 3.0 then
							local valid = true
							for i = 1, #cached.parts do
								if not cached.parts[i].Parent then
									valid = false
									break
								end
							end
							if valid then
								return cached.parts
							end
						end
						local parts = {}
						local crabRoot = crab:FindFirstChild("HumanoidRootPart") or crab.PrimaryPart
						local crabRootPos = (crabRoot and crabRoot:IsA("BasePart")) and crabRoot.Position or nil
						local function _isClawName(s)
							return string.find(s, "claw", 1, true)
								or string.find(s, "pincer", 1, true)
								or string.find(s, "lclaw", 1, true)
								or string.find(s, "rclaw", 1, true)
								or string.find(s, "arm", 1, true)
								or string.find(s, "hand", 1, true)
								or string.find(s, "pinch", 1, true)
								or string.find(s, "swipe", 1, true)
								or string.find(s, "slam", 1, true)
								or string.find(s, "hitbox", 1, true)
								or string.find(s, "attack", 1, true)
								or string.find(s, "left", 1, true)
								or string.find(s, "right", 1, true)
						end
						local function _isIgnoredCrabPart(s)
							return s == "humanoidrootpart"
								or s == "torso"
								or s == "body"
								or s == "shell"
								or s == "head"
								or string.find(s, "eye", 1, true)
								or string.find(s, "pupil", 1, true)
								or string.find(s, "brow", 1, true)
								or string.find(s, "mouth", 1, true)
								or string.find(s, "leg", 1, true)
								or string.find(s, "foot", 1, true)
								or string.find(s, "shadow", 1, true)
								or string.find(s, "healthbar", 1, true)
								or string.find(s, "effect", 1, true)
								or string.find(s, "spark", 1, true)
								or string.find(s, "glow", 1, true)
								or string.find(s, "particle", 1, true)
						end
						for _, d in ipairs(crab:GetDescendants()) do
							if d:IsA("BasePart") and d ~= crabRoot then
								local dn = string.lower(d.Name)
								local hasTouch = d:FindFirstChildOfClass("TouchTransmitter") ~= nil
								local matched = hasTouch or (not _isIgnoredCrabPart(dn) and _isClawName(dn))
								if not matched and not _isIgnoredCrabPart(dn) then
									local anc = d.Parent
									while anc and anc ~= crab do
										if _isClawName(string.lower(anc.Name)) then
											matched = true
											break
										end
										anc = anc.Parent
									end
								end
								if not matched and crabRootPos and not _isIgnoredCrabPart(dn) and d.Size.Magnitude >= 4.0 and d.Transparency < 0.95 then
									local dx, dz = d.Position.X - crabRootPos.X, d.Position.Z - crabRootPos.Z
									if (dx * dx + dz * dz) >= 100 then
										matched = true
									end
								end
								if matched and (hasTouch or d.Size.Magnitude >= 1.5) then
									parts[#parts + 1] = d
								end
							end
						end
						_abCrabClaws[crab] = {parts = parts, t = nowClock}
						return parts
					end
					local _abFZCache, _abZoneCache = nil, {}
					local _abPingCache, _abPingAt = 0.04, 0
					local function _abGetHalfRtt(nowClock)
						if (nowClock - _abPingAt) >= 0.5 then
							_abPingAt = nowClock
							local ps = (_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06
							_abPingCache = math.clamp((tonumber(ps) or 0.06) * 0.5, 0.015, 0.22)
						end
						return _abPingCache
					end
					local function _abPredict(key, pos, radius, nowClock, predSec, fillAlpha, edgeAlpha, velPart, nextPos, doDraw, maxSpeed, maxStepCap)
						local rShow = math.clamp(radius, 1.0, 18)
						local drawY = pos.Y + 0.25
						local trackPos =(velPart and typeof(velPart) == "Instance" and velPart:IsA("BasePart") and velPart.Parent) and velPart.Position or pos
						if nextPos and typeof(nextPos) == "Vector3" then
							if doDraw then
								local p1 = Vector3.new(trackPos.X, drawY, trackPos.Z)
								local p2 = Vector3.new(nextPos.X, drawY, nextPos.Z)
								if (p2 - p1).Magnitude <=(maxStepCap or 18) then
									_abDrawLine(p1, p2, 0.22, edgeAlpha + 0.1, _abPredictColor)
									_abDrawRing(p2, rShow, edgeAlpha, fillAlpha, _abPredictColor, 6)
								end
							end
							return nextPos
						end
						local spdCap = maxSpeed or 42
						local stepCap = maxStepCap or 12
						local prev = _abPrevPos[key]
						if not prev or not prev.t or nowClock <= prev.t or (nowClock - prev.t) > 0.35 then
							_abPrevPos[key] = {pos = trackPos, t = nowClock, vx = 0, vz = 0, samples = 0}
							return nil
						end
						local dt = nowClock - prev.t
						local vx, vz = prev.vx, prev.vz
						local omega = prev.omega or 0
						local avgSpd = prev.avgSpd or 0
						local samples = prev.samples or 0
						if dt >= 0.05 then
							local dx = trackPos.X - prev.pos.X
							local dz = trackPos.Z - prev.pos.Z
							local moveDist = math.sqrt(dx * dx + dz * dz)
							local rawSpd = moveDist / dt
							if rawSpd > spdCap or moveDist > math.max(8, spdCap * dt) then
								_abPrevPos[key] = {pos = trackPos, t = nowClock, vx = 0, vz = 0, samples = 0}
								return nil
							end
							if moveDist < 0.22 then
								vx = vx * 0.3
								vz = vz * 0.3
								samples = math.max(0, samples - 1)
							else
								local rx = dx / dt
								local rz = dz / dt
								if samples == 0 then
									vx = rx
									vz = rz
								else
									local dot = vx * rx + vz * rz
									if dot < 0 then
										vx = rx * 0.7
										vz = rz * 0.7
										samples = 1
									else
										vx = vx * 0.55 + rx * 0.45
										vz = vz * 0.55 + rz * 0.45
									end
								end
								samples = math.min(samples + 1, 6)
							end
							local prevAng = prev.ang
							local curAng =(math.abs(vx) + math.abs(vz) > 0.5) and math.atan2(vz, vx) or prevAng
							if prevAng and curAng and dt >= 0.05 then
								local dAng = curAng - prevAng
								while dAng > math.pi do dAng -= math.pi * 2 end
								while dAng < - math.pi do dAng += math.pi * 2 end
								local rawOmega = math.clamp(dAng / dt, - 6, 6)
								omega = omega * 0.6 + rawOmega * 0.4
							else
								omega = omega * 0.5
							end
							local curSpd = math.sqrt(vx * vx + vz * vz)
							avgSpd = prev.avgSpd and (prev.avgSpd * 0.72 + curSpd * 0.28) or curSpd
							_abPrevPos[key] = {pos = trackPos, t = nowClock, vx = vx, vz = vz, samples = samples, ang = curAng, omega = omega, avgSpd = avgSpd}
						end
						if samples < 3 then
							return nil
						end
						local speed = math.sqrt(vx * vx + vz * vz)
						if speed < 2.2 or speed > spdCap then
							return nil
						end
						local effSec = predSec + _abGetHalfRtt(nowClock)
						local effSpd = math.min(spdCap, avgSpd > 0.5 and (speed * 0.72 + avgSpd * 0.28) or speed)
						local step = math.min(effSpd * effSec, stepCap)
						local dirX, dirZ = vx / speed, vz / speed
						local px, pz
						if math.abs(omega) > 0.35 then
							local turnAng = math.clamp(omega * effSec * 0.5, -0.9, 0.9)
							local cs, sn = math.cos(turnAng), math.sin(turnAng)
							local cdx = dirX * cs - dirZ * sn
							local cdz = dirX * sn + dirZ * cs
							px = trackPos.X + cdx * step
							pz = trackPos.Z + cdz * step
						else
							px = trackPos.X + dirX * step
							pz = trackPos.Z + dirZ * step
						end
						if u65 then
							if not _abFZCache or not _abFZCache.Parent then
								_abFZCache = workspace:FindFirstChild("FlowerZones")
								table.clear(_abZoneCache)
							end
							local fzPartP = _abZoneCache[u65]
							if not fzPartP or not fzPartP.Parent then
								fzPartP = _abFZCache and _abFZCache:FindFirstChild(u65) or nil
								if fzPartP then _abZoneCache[u65] = fzPartP end
							end
							if fzPartP and fzPartP:IsA("BasePart") then
								local fp = fzPartP.Position
								local fs = fzPartP.Size
								local hx = fs.X * 0.5 - 1.5
								local hz = fs.Z * 0.5 - 1.5
								if math.abs(trackPos.X - fp.X) <= hx + 2 and math.abs(trackPos.Z - fp.Z) <= hz + 2 then
									px = math.clamp(px, fp.X - hx, fp.X + hx)
									pz = math.clamp(pz, fp.Z - hz, fp.Z + hz)
								end
							end
						end
						local dpx, dpz = px - trackPos.X, pz - trackPos.Z
						if dpx * dpx + dpz * dpz < 1.0 then
							return nil
						end
						local predPos = Vector3.new(px, drawY, pz)
						if doDraw then
							local origin = Vector3.new(trackPos.X, drawY, trackPos.Z)
							_abDrawLine(origin, predPos, 0.22, edgeAlpha + 0.1, _abPredictColor)
							_abDrawRing(predPos, rShow, edgeAlpha, fillAlpha, _abPredictColor, 6)
						end
						return predPos
					end
					local function _abGetPos(obj)
						if typeof(obj) == "Vector3" then
							return obj
						elseif typeof(obj) == "Instance" then
							if not obj.Parent then
								return nil
							end
							if obj:IsA("BasePart") then
								return obj.Position
							elseif obj:IsA("Model") then
								local pp = obj.PrimaryPart or obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Plane") or obj:FindFirstChild("Part") or obj:FindFirstChild("Body")
								if pp and pp:IsA("BasePart") then
									return pp.Position
								end
								local ok, piv = pcall(function() return obj:GetPivot() end)
								if ok and piv then
									return piv.Position
								end
							end
						elseif type(obj) == "table" then
							if obj.Alive == false then
								return nil
							end
							if obj.Part and typeof(obj.Part) == "Instance" and obj.Part.Parent and obj.Part:IsA("BasePart") then
								return obj.Part.Position
							end
							return obj.Pos
						end
					end
					local _abBossGroups = {
						"tunnelbear",
						"kingbeetle",
						"stumpsnail",
						"aphid",
						"snowbear",
						"commando",
						"stickbug",
						"windymob",
						"vicious",
						"viciousgifted"
					}
					local _abFlyingGroups = {
						"cog",
						"goldcog",
						"cogturret",
						"mech",
						"megamech",
						"partycog",
						"partycogturret",
						"partymech",
						"partymegamech"
					}
					t10.attackboxesColor = _abUpdateColor
					t10.attackboxesTypes = _abTypes
					t10.attackboxesHotkeys = _abHotkeyList
					t10.attackboxesAny = _abAnyEnabled
					t10.attackboxesRefs = t10.attackboxesRefs or {}
					t10.isPosHazardous = function(pos, extraMargin)
						local cb = t12 and t12.combat
						if not cb or not cb.smartdodge or _abHazardCount == 0 then
							return false
						end
						if os.clock()- _abHazardTick > 0.6 then
							return false
						end
						if typeof(pos) ~= "Vector3" then
							return false
						end
						local margin = extraMargin or math.clamp(tonumber(cb.smartdodgemargin) or 4, 2, 12)
						local px, py, pz = pos.X, pos.Y, pos.Z
						for i = 1, _abHazardCount do
							local h = _abHazards[i]
							if h and math.abs(py - h.y) <= 28 then
								local dx = px - h.x
								local dz = pz - h.z
								local safeR = h.r + margin
								if dx * dx + dz * dz < safeR * safeR then
									return true
								end
							end
						end
						return false
					end
					local function _abPredictMobXZ(m, t, targetX, targetZ)
						if m.pattern == "IDLE" or m.spd < 1.8 then
							return m.x, m.z, m.r
						end
						local mx, mz, vx, vz = m.x, m.z, m.vx, m.vz
						local extraR = 0
						local effSpd = (m.avgSpd and m.avgSpd > 1.0) and (m.spd * 0.72 + m.avgSpd * 0.28) or m.spd
						if m.pattern == "ORBIT" and math.abs(m.omega) > 0.35 then
							local ang = math.clamp(m.omega * t, - 1.6, 1.6)
							local cs, sn = math.cos(ang), math.sin(ang)
							local rvx = vx * cs - vz * sn
							local rvz = vx * sn + vz * cs
							mx = mx +((vx + rvx) * 0.5) * t
							mz = mz +((vz + rvz) * 0.5) * t
						elseif m.pattern == "CHASE" or m.pattern == "LUNGE" then
							local tx, tz = targetX - mx, targetZ - mz
							local td = math.sqrt(tx * tx + tz * tz)
							if td > 0.5 then
								local dirX, dirZ =(vx / m.spd) * 0.65 +(tx / td) * 0.35, (vz / m.spd) * 0.65 +(tz / td) * 0.35
								local dn = math.sqrt(dirX * dirX + dirZ * dirZ)
								if dn > 0.01 then
									local step = math.min(effSpd * t, m.isLunge and 16 or 12)
									mx = mx +(dirX / dn) * step
									mz = mz +(dirZ / dn) * step
								end
							end
							extraR = m.isLunge and 2.5 or 1.2
						elseif math.abs(m.omega or 0) > 0.6 then
							local ang = math.clamp(m.omega * t * 0.5, -0.9, 0.9)
							local cs, sn = math.cos(ang), math.sin(ang)
							local step = math.min(effSpd * t, 12)
							local dx0, dz0 = vx / m.spd, vz / m.spd
							mx = mx +(dx0 * cs - dz0 * sn) * step
							mz = mz +(dx0 * sn + dz0 * cs) * step
						else
							local step = math.min(effSpd * t, 12)
							mx = mx +(vx / m.spd) * step
							mz = mz +(vz / m.spd) * step
						end
						return mx, mz, m.r + extraR
					end
					local _abSafetySamples = {0.25, 0.5, 0.75, 1.0, 1.18}
					local function _abEvalTokenSafety(tokenPos, myPos, walkSpd, margin)
						local dx = tokenPos.X - myPos.X
						local dz = tokenPos.Z - myPos.Z
						local distSq = dx * dx + dz * dz
						if distSq < 1.44 or distSq > 3844 then
							return false, - math.huge
						end
						local dist = math.sqrt(distSq)
						local pingS = (_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06
						local eta = dist / math.max(16, walkSpd) + (0.06 + pingS * 0.9)
						local minClear = math.huge
						local playerHalf = 1.5
						local samples = _abSafetySamples
						for si = 1, 5 do
							local f = samples[si]
							local pf = f > 1 and 1 or f
							local px = myPos.X + dx * pf
							local py = myPos.Y +(tokenPos.Y - myPos.Y) * pf
							local pz = myPos.Z + dz * pf
							local t = eta * f
							for mi = 1, _abPredMobCount do
								local m = _abPredMobs[mi]
								if m and math.abs(py - m.y) <= 22 then
									local mx, mz, mr = _abPredictMobXZ(m, t, px, pz)
									local dmx, dmz = px - mx, pz - mz
									local need = mr + playerHalf + margin
									local dSq = dmx * dmx + dmz * dmz
									if dSq < need * need then
										return false, math.sqrt(dSq) - need
									end
									local clr = math.sqrt(dSq) - need
									if clr < minClear then
										minClear = clr
									end
								end
							end
							for hi = 1, _abHazardCount do
								local h = _abHazards[hi]
								if h and math.abs(py - h.y) <= 24 then
									local dhx, dhz = px - h.x, pz - h.z
									local need = h.r + playerHalf + margin * 0.75
									local dSq = dhx * dhx + dhz * dhz
									if dSq < need * need then
										return false, math.sqrt(dSq) - need
									end
									local clr = math.sqrt(dSq) - need
									if clr < minClear then
										minClear = clr
									end
								end
							end
							for bi = 1, _abActiveSpinnerCount do
								local sp = _abActiveSpinners[bi]
								if sp and sp.Parent then
									local rel = sp.CFrame:PointToObjectSpace(Vector3.new(px, py, pz))
									local hx, hz = sp.Size.X * 0.5 + margin * 0.75, sp.Size.Z * 0.5 + margin * 0.75
									local ox = math.max(0, math.abs(rel.X)- hx)
									local oz = math.max(0, math.abs(rel.Z)- hz)
									if math.abs(rel.Y) <= 10 and (ox * ox + oz * oz) <= 4.0 then
										return false, - 1
									end
								end
							end
						end
						if minClear == math.huge then
							minClear = margin
						end
						return true, minClear
					end
					local _abCombatBuffDurs = {
						Focus = 20.0,
						Rage = 45.0,
						Melody = 10.0,
						["Baby Love"] = 30.0,
						Haste = 20.0,
						Precision = 60.0,
					}
					local _abBuffCache = {}
					local _abBuffBarCache = setmetatable({}, {__mode = "v"})
					local _abBuffCacheAt = 0
					local _abCandBuf = {}
					local function _abReadCombatBuff(name, dur)
						if not BuffTile or not BuffTile.GetBuffInfo then return 0, 0 end
						local tStart, stacks = u60(BuffTile.GetBuffInfo, name)
						if not tStart or type(stacks) ~= "number" or stacks <= 0 then
							return 0, 0
						end
						local effDur = (_G._AtlasGetBuffDur and _G._AtlasGetBuffDur(name, dur)) or dur
						local left = math.max(0, effDur -(os.time()- tStart))
						local bar = _abBuffBarCache[name]
						if not bar or (bar ~= false and not bar.Parent) then
							if BuffTile.GetBuffTile then
								local okT, tile = pcall(u60, BuffTile.GetBuffTile, name)
								if okT and tile and tile.Obj then
									local bg = tile.Obj:FindFirstChild("BG")
									bar = bg and bg:FindFirstChild("Bar") or nil
									_abBuffBarCache[name] = bar or false
								end
							end
						end
						if bar and bar ~= false and bar.Parent and bar.Size and bar.Size.Y then
							local frac = math.clamp(bar.Size.Y.Scale, 0, 1)
							if _G._AtlasObserveBuffDuration then
								effDur = _G._AtlasObserveBuffDuration(name, dur, tStart, frac)
							end
							left = frac * effDur
						end
						return math.floor(stacks), left
					end
					local function _abFindSafeCombatToken(originPos, maxRange, extraMargin)
						local tokens = t18 and t18.combattokens
						if not tokens or not originPos or next(tokens) == nil then
							return nil, nil, nil, nil
						end
						local cb = t12 and t12.combat
						local margin = extraMargin or math.clamp(tonumber(cb and cb.safecbmargin) or 6, 3, 16)
						local useExtend =(not cb) or (cb.safecbextend ~= false)
						local warnSec = math.clamp(tonumber(cb and cb.safecbwarnsec) or 4.0, 0.5, 12.0)
						local maxR = maxRange or 58
						local maxRSq = maxR * maxR
						local walkSpd = math.max(16, (Humanoid and Humanoid.WalkSpeed) or 28)
						local now = os.clock()
						local blockedCount = 0
						local bestPos, bestName, bestScore, bestReason = nil, nil, - math.huge, nil
						local buffStates = _abBuffCache
						if useExtend and (now - _abBuffCacheAt) >= 0.12 then
							_abBuffCacheAt = now
							for bName, bDur in _abCombatBuffDurs do
								local st, lf = _abReadCombatBuff(bName, bDur)
								local slot = buffStates[bName]
								if slot then
									slot.stacks, slot.left = st, lf
								else
									buffStates[bName] = {stacks = st, left = lf}
								end
							end
						end
						local candCount = 0
						local cands = _abCandBuf
						local pingS = (_G._AtlasGetPingSec and _G._AtlasGetPingSec()) or 0.06
						local urgentWin = math.clamp(0.55 + pingS * 1.2, 0.55, 1.15)
						local _tlBlockedByInspire =(t18 and t18.inspireBlockTokenLink) == true
						for id, info in tokens do
							if not info or not info.pos or (info.exp and now > info.exp) then
								tokens[id] = nil
							else
								local tp = info.pos
								if math.abs(tp.Y - originPos.Y) <= 14 then
									local dx, dy, dz = tp.X - originPos.X, tp.Y - originPos.Y, tp.Z - originPos.Z
									local dSq = dx * dx + dy * dy + dz * dz
									if dSq >= 4.0 and dSq <= maxRSq then
										local d = math.sqrt(dSq)
										local tokLeft = info.exp and (info.exp - now) or 4.0
										local eta = d / walkSpd + (0.06 + pingS * 0.9)
										if tokLeft >= eta + pingS * 0.25 then
											local ok, clr = _abEvalTokenSafety(tp, originPos, walkSpd, margin)
											if ok then
												candCount += 1
												local slot = cands[candCount]
												if slot then
													slot.pos = tp
													slot.name = info.name or "Token"
													slot.prio = info.prio or 5
													slot.dist = d
													slot.clr = clr
													slot.eta = eta
													slot.tokLeft = tokLeft
												else
													cands[candCount] = {
														pos = tp,
														name = info.name or "Token",
														prio = info.prio or 5,
														dist = d,
														clr = clr,
														eta = eta,
														tokLeft = tokLeft,
													}
												end
											else
												blockedCount += 1
											end
										end
									end
								end
							end
						end
						for i = 1, candCount do
							local c = cands[i]
							local prio = c.prio
							local reason = "SAFE"
							if c.name == "Token Link" and _tlBlockedByInspire then
								continue
							end
							if c.name == "Token Link" and blockedCount > 0 then
								prio += math.min(blockedCount * 4, 14)
								reason = "LINK"
							elseif useExtend and buffStates[c.name] then
								local bs = buffStates[c.name]
								local tokSlack = c.tokLeft - c.eta
								if bs.stacks <= 0 then
									prio += 12
									reason = "NEED"
								else
									local bufSlack = bs.left - c.eta
									if bufSlack <= warnSec then
										prio += 14 + math.clamp(warnSec - bufSlack, 0, warnSec) * 1.5
										reason = "EXT"
									elseif tokSlack <= urgentWin then
										prio += 8
										reason = "EXP"
									else
										prio -= 4
									end
								end
							elseif useExtend and (c.tokLeft - c.eta) <= urgentWin then
								prio += 5
								reason = "EXP"
							end
							local clearBonus = math.min(c.clr, 12) * 0.45
							local score =(prio * 3.0 + clearBonus) /(c.dist * 0.12 + 1.0)
							if score > bestScore then
								bestScore = score
								bestPos = c.pos
								bestName = c.name
								bestReason = reason
							end
						end
						return bestPos, bestName, bestScore, bestReason
					end
					t10.getSafeCombatToken = _abFindSafeCombatToken
					t10.bindHitboxHotkey = function()
						t10:Cancel("hitboxhotkey")
						local cb = t12 and t12.combat
						local keyName = cb and cb.hitboxhotkey
						local kc = keyName and _abKeyCodes[keyName]
						if not kc then
							return
						end
						t10:Add("hitboxhotkey", UserInputService.InputBegan:Connect(function(input, gameProcessed)
							if gameProcessed or input.KeyCode ~= kc then
								return
							end
							local c = t12 and t12.combat
							if not c then
								return
							end
							local anyVis = c.showattackboxes or c.showmobpredict or c.showtraps
							if anyVis then
								_abHotkeySnap = {
									showattackboxes = c.showattackboxes == true,
									showmobpredict = c.showmobpredict == true,
									showtraps = c.showtraps == true
								}
								c.showattackboxes = false
								c.showmobpredict = false
								c.showtraps = false
							else
								local snap = _abHotkeySnap
								if snap and (snap.showattackboxes or snap.showmobpredict or snap.showtraps) then
									c.showattackboxes = snap.showattackboxes
									c.showmobpredict = snap.showmobpredict
									c.showtraps = snap.showtraps
								else
									c.showattackboxes = true
									c.showmobpredict = true
									c.showtraps = true
								end
							end
							local refs = t10.attackboxesRefs
							if refs and t5 and t5.ToggleSwitch then
								if refs.showattackboxes then t5.ToggleSwitch(refs.showattackboxes, c.showattackboxes) end
								if refs.showmobpredict then t5.ToggleSwitch(refs.showmobpredict, c.showmobpredict) end
								if refs.showtraps then t5.ToggleSwitch(refs.showtraps, c.showtraps) end
							end
							t10.attackboxes(_abAnyEnabled())
						end))
					end
					t10.attackboxes = function(enabled)
						t10:Cancel("attackboxes")
						t10:Cancel("attackboxes_dodge")
						if not enabled then
							for i = 1, #_abPool do
								if _abPool[i] and _abPool[i].Parent then _abPool[i]:Destroy() end
							end
							table.clear(_abPool)
							for i = 1, #_abRingPool do
								local e = _abRingPool[i]
								if e and e.part and e.part.Parent then e.part:Destroy() end
							end
							table.clear(_abRingPool)
							for i = 1, #_abWirePool do
								local e = _abWirePool[i]
								if e and e.part and e.part.Parent then e.part:Destroy() end
							end
							table.clear(_abWirePool)
							for i = 1, #_abLabelPool do
								local e = _abLabelPool[i]
								if e and e.anchor and e.anchor.Parent then e.anchor:Destroy() end
							end
							table.clear(_abLabelPool)
							table.clear(_abPrevPos)
							table.clear(_abCrabClaws)
							table.clear(_abFixedBox)
							_abUsed = 0
							_abRingUsed = 0
							_abWireUsed = 0
							_abLabelUsed = 0
							_abHazardCount = 0
							_abPredMobCount = 0
							_abActiveSpinnerCount = 0
							_abSafeTokenTarget = nil
							_abWasDodging = false
							_abLastDodgeDir = nil
							_abLastDodgeAt = 0
							_abLastDodgeJump = false
							_abLastUseSmartDodge = false
							_abWasCollecting = false
							_G.AtlasSmartDodgeActive = false
							_G.AtlasSmartDodgeDir = nil
							_G.AtlasSmartDodgeAt = 0
							_G.AtlasSafeTokenActive = false
							_G.AtlasSafeTokenDir = nil
							_G.AtlasSafeTokenAt = 0
							if _abFolder and _abFolder.Parent then
								_abFolder:Destroy()
							end
							_abFolder = nil
							_G.AtlasAttackBoxFolder = nil
							return
						end
						_abUpdateColor()
						_abLastTick = 0
