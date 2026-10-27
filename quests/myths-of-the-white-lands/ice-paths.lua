local Coords = require("src/coords")
local wp = Coords.worldPoint

local paths = {}

paths.outsideSteps = {
  start = wp(2069, 5803, 0),
  { click = wp(2069, 5802, 0), land = wp(2069, 5783, 0) },
  { click = wp(2070, 5784, 0), land = wp(2081, 5795, 0) },
  { click = wp(2082, 5795, 0), land = wp(2083, 5795, 0) },
  { click = wp(2084, 5795, 0), land = wp(2082, 5795, 0) },
}
paths.firstCavernSteps = {
  start = wp(1985, 5702, 0),
  { click = wp(1986, 5703, 0), land = wp(1988, 5705, 0) },
  { click = wp(1989, 5705, 0), land = wp(1992, 5705, 0) },
  { click = wp(1992, 5706, 0), land = wp(1992, 5709, 0) },
  { click = wp(1993, 5708, 0), land = wp(2001, 5702, 0) },
}
paths.secondCavernSteps = {
  start = wp(2001, 5702, 0),
  { click = wp(2002, 5702, 0), land = wp(2010, 5702, 0) },
  { click = wp(2009, 5701, 0), land = wp(2009, 5701, 0) },
  { click = wp(2010, 5701, 0), land = wp(2012, 5701, 0) },
  { click = wp(2012, 5702, 0), land = wp(2012, 5702, 0) },
  { click = wp(2013, 5702, 0), land = wp(2017, 5702, 0) },
}
paths.thirdCavernSteps = {
  start = wp(2017, 5702, 0),
  { click = wp(2017, 5703, 0), land = wp(2017, 5710, 0) },
  { click = wp(2018, 5709, 0), land = wp(2021, 5706, 0) },
  { click = wp(2021, 5707, 0), land = wp(2021, 5707, 0) },
  { click = wp(2022, 5707, 0), land = wp(2025, 5707, 0) },
  { click = wp(2025, 5706, 0), land = wp(2025, 5702, 0) },
  { click = wp(2026, 5702, 0), land = wp(2033, 5702, 0) },
}
paths.fourthCavernSteps = {
  start = wp(2033, 5702, 0),
  { click = wp(2034, 5703, 0), land = wp(2035, 5704, 0) },
  { click = wp(2035, 5705, 0), land = wp(2035, 5706, 0) },
  { click = wp(2036, 5706, 0), land = wp(2040, 5706, 0) },
  { click = wp(2040, 5707, 0), land = wp(2040, 5710, 0) },
  { click = wp(2041, 5709, 0), land = wp(2046, 5704, 0) },
  { click = wp(2045, 5703, 0), land = wp(2044, 5702, 0) },
  { click = wp(2045, 5702, 0), land = wp(1985, 5718, 0) },
}
paths.fifthCavernSteps = {
  start = wp(1985, 5718, 0),
  { click = wp(1986, 5718, 0), land = wp(1988, 5718, 0) },
  { click = wp(1987, 5719, 0), land = wp(1986, 5720, 0) },
  { click = wp(1987, 5720, 0), land = wp(1997, 5720, 0) },
  { click = wp(1996, 5719, 0), land = wp(1996, 5719, 0) },
  { click = wp(1997, 5719, 0), land = wp(2001, 5719, 0) },
}
paths.sixthCavernSteps = {
  { click = wp(2002, 5719, 0), land = wp(2004, 5721, 0) },
}
paths.firstIceBlockSteps = {
  start = wp(2001, 5719, 0),
  { click = wp(2002, 5718, 0), land = wp(2002, 5718, 0) },
  { click = wp(2003, 5718, 0), land = wp(2006, 5718, 0) },
  { click = wp(2006, 5717, 0), land = wp(2006, 5717, 0) },
  { pushFrom = wp(2005, 5717, 0), pushTo = wp(2003, 5717, 0) },
  { click = wp(2006, 5716, 0), land = wp(2006, 5713, 0) },
  { click = wp(2005, 5714, 0), land = wp(2003, 5716, 0) },
  { pushFrom = wp(2003, 5717, 0), pushTo = wp(2003, 5722, 0) },
  { click = wp(2003, 5717, 0), land = wp(2003, 5721, 0) },
  { click = wp(2002, 5721, 0), land = wp(2001, 5721, 0) },
  { click = wp(2002, 5722, 0), land = wp(2002, 5722, 0) },
  { pushFrom = wp(2003, 5722, 0), pushTo = wp(2008, 5722, 0) },
  { click = wp(2003, 5722, 0), land = wp(2007, 5722, 0) },
  { click = wp(2007, 5721, 0), land = wp(2007, 5721, 0) },
  { click = wp(2008, 5721, 0), land = wp(2008, 5721, 0) },
  { pushFrom = wp(2008, 5722, 0), pushTo = wp(2008, 5726, 0) },
}
paths.secondIceBlockSteps = {
  start = wp(2008, 5721, 0),
  { click = wp(2007, 5721, 0), land = wp(2001, 5721, 0) },
  { click = wp(2001, 5720, 0), land = wp(2001, 5719, 0) },
  { click = wp(2001, 5718, 0), land = wp(2001, 5713, 0) },
  { click = wp(2002, 5713, 0), land = wp(2007, 5713, 0) },
  { click = wp(2007, 5714, 0), land = wp(2007, 5714, 0) },
  { pushFrom = wp(2008, 5714, 0), pushTo = wp(2013, 5714, 0) },
  { click = wp(2008, 5714, 0), land = wp(2012, 5714, 0) },
  { click = wp(2012, 5713, 0), land = wp(2012, 5713, 0) },
  { click = wp(2013, 5713, 0), land = wp(2013, 5713, 0) },
  { pushFrom = wp(2013, 5714, 0), pushTo = wp(2013, 5717, 0) },
  { click = wp(2013, 5714, 0), land = wp(2013, 5716, 0) },
  { click = wp(2014, 5716, 0), land = wp(2014, 5716, 0) },
  { click = wp(2014, 5717, 0), land = wp(2014, 5717, 0) },
  { pushFrom = wp(2013, 5717, 0), pushTo = wp(2011, 5717, 0) },
  { click = wp(2014, 5716, 0), land = wp(2014, 5716, 0) },
  { click = wp(2013, 5716, 0), land = wp(2011, 5716, 0) },
  { pushFrom = wp(2011, 5717, 0), pushTo = wp(2011, 5725, 0) },
  { click = wp(2012, 5717, 0), land = wp(2012, 5717, 0) },
  { click = wp(2012, 5718, 0), land = wp(2012, 5725, 0) },
  { pushFrom = wp(2011, 5725, 0), pushTo = wp(2005, 5725, 0) },
  { click = wp(2011, 5724, 0), land = wp(2010, 5723, 0) },
  { click = wp(2009, 5723, 0), land = wp(2004, 5723, 0) },
  { click = wp(2005, 5724, 0), land = wp(2005, 5724, 0) },
  { pushFrom = wp(2005, 5725, 0), pushTo = wp(2005, 5726, 0) },
}
paths.backToFifthSteps = {
  start = wp(2005, 5724, 0),
  { click = wp(2004, 5724, 0), land = wp(2001, 5724, 0) },
  { click = wp(2001, 5723, 0), land = wp(2001, 5719, 0) },
}

paths.upTheLedgeSteps = {
  start = wp(1996, 5719, 0),
  { click = wp(1997, 5720, 0), land = wp(1997, 5720, 0) },
  { click = wp(1996, 5721, 0), land = wp(1991, 5726, 0) },
  { click = wp(1992, 5726, 0), land = wp(1998, 5726, 0) },
}

paths.pickUpStones = {
  start = wp(1998, 5726, 0),
  { click = wp(1997, 5726, 0), land = wp(1990, 5726, 0) },
  { click = wp(1991, 5725, 0), land = wp(1997, 5719, 0) },
  { click = wp(1998, 5719, 0), land = wp(2001, 5719, 0) },
  { click = wp(2002, 5719, 0), land = wp(2026, 5719, 0) },
}

paths.finalPath = {
  { click = wp(2028, 5719, 0), land = wp(2028, 5719, 0) },
  { click = wp(2025, 5719, 0), land = wp(2001, 5719, 0) },
}

paths.backToSixthWithStones = {
  start = wp(1996, 5719, 0),
  { click = wp(1997, 5719, 0), land = wp(2001, 5719, 0) },
}

return paths
