* NOTE: You need to set the Stata working directory to the path
* where the data file is located.

set more off

clear
quietly infix                   ///
  int     year         1-4      ///
  long    sample       5-10     ///
  double  serial       11-18    ///
  double  cbserial     19-31    ///
  double  hhwt         32-41    ///
  double  cluster      42-54    ///
  byte    statefip     55-56    ///
  int     city         57-60    ///
  double  strata       61-72    ///
  byte    gq           73-73    ///
  byte    gqtype       74-74    ///
  int     gqtyped      75-77    ///
  byte    ownershp     78-78    ///
  byte    ownershpd    79-80    ///
  int     rent         81-84    ///
  long    valueh       85-91    ///
  byte    vacancy      92-92    ///
  int     pernum       93-96    ///
  double  perwt        97-106   ///
  byte    relate       107-108  ///
  int     related      109-112  ///
  byte    race         113-113  ///
  int     raced        114-116  ///
  int     bpl          117-119  ///
  long    bpld         120-124  ///
  int     mbpl         125-127  ///
  long    mbpld        128-132  ///
  int     fbpl         133-135  ///
  long    fbpld        136-140  ///
  int     occ          141-144  ///
  int     ind          145-148  ///
  long    ftotinc      149-155  ///
  long    incwage      156-161  ///
  byte    versionhist  162-163  ///
  str     histid       164-199  ///
  str     relstr       200-249  ///
  using `"usa_00009.dat"'

replace hhwt        = hhwt        / 100
replace perwt       = perwt       / 100

format serial      %8.0f
format cbserial    %13.0f
format hhwt        %10.2f
format cluster     %13.0f
format strata      %12.0f
format perwt       %10.2f

label var year        `"Census year"'
label var sample      `"IPUMS sample identifier"'
label var serial      `"Household serial number"'
label var cbserial    `"Original Census Bureau household serial number"'
label var hhwt        `"Household weight"'
label var cluster     `"Household cluster for variance estimation"'
label var statefip    `"State (FIPS code)"'
label var city        `"City (identifiable cities only)"'
label var strata      `"Household strata for variance estimation"'
label var gq          `"Group quarters status"'
label var gqtype      `"Group quarters type [general version]"'
label var gqtyped     `"Group quarters type [detailed version]"'
label var ownershp    `"Ownership of dwelling (tenure) [general version]"'
label var ownershpd   `"Ownership of dwelling (tenure) [detailed version]"'
label var rent        `"Monthly contract rent"'
label var valueh      `"House value"'
label var vacancy     `"Vacancy status"'
label var pernum      `"Person number in sample unit"'
label var perwt       `"Person weight"'
label var relate      `"Relationship to household head [general version]"'
label var related     `"Relationship to household head [detailed version]"'
label var race        `"Race [general version]"'
label var raced       `"Race [detailed version]"'
label var bpl         `"Birthplace [general version]"'
label var bpld        `"Birthplace [detailed version]"'
label var mbpl        `"Mother's birthplace [general version]"'
label var mbpld       `"Mother's birthplace [detailed version]"'
label var fbpl        `"Father's birthplace [general version]"'
label var fbpld       `"Father's birthplace [detailed version]"'
label var occ         `"Occupation"'
label var ind         `"Industry"'
label var ftotinc     `"Total family income"'
label var incwage     `"Wage and salary income"'
label var versionhist `"Release version for historical full counts"'
label var histid      `"Consistent historical data person identifier"'
label var relstr      `"Relationship to household head, alphabetic string"'

label define year_lbl 1850 `"1850"'
label define year_lbl 1860 `"1860"', add
label define year_lbl 1870 `"1870"', add
label define year_lbl 1880 `"1880"', add
label define year_lbl 1900 `"1900"', add
label define year_lbl 1910 `"1910"', add
label define year_lbl 1920 `"1920"', add
label define year_lbl 1930 `"1930"', add
label define year_lbl 1940 `"1940"', add
label define year_lbl 1950 `"1950"', add
label define year_lbl 1960 `"1960"', add
label define year_lbl 1970 `"1970"', add
label define year_lbl 1980 `"1980"', add
label define year_lbl 1990 `"1990"', add
label define year_lbl 2000 `"2000"', add
label define year_lbl 2001 `"2001"', add
label define year_lbl 2002 `"2002"', add
label define year_lbl 2003 `"2003"', add
label define year_lbl 2004 `"2004"', add
label define year_lbl 2005 `"2005"', add
label define year_lbl 2006 `"2006"', add
label define year_lbl 2007 `"2007"', add
label define year_lbl 2008 `"2008"', add
label define year_lbl 2009 `"2009"', add
label define year_lbl 2010 `"2010"', add
label define year_lbl 2011 `"2011"', add
label define year_lbl 2012 `"2012"', add
label define year_lbl 2013 `"2013"', add
label define year_lbl 2014 `"2014"', add
label define year_lbl 2015 `"2015"', add
label define year_lbl 2016 `"2016"', add
label define year_lbl 2017 `"2017"', add
label define year_lbl 2018 `"2018"', add
label define year_lbl 2019 `"2019"', add
label define year_lbl 2020 `"2020"', add
label define year_lbl 2021 `"2021"', add
label define year_lbl 2022 `"2022"', add
label define year_lbl 2023 `"2023"', add
label define year_lbl 2024 `"2024"', add
label values year year_lbl

label define sample_lbl 202404 `"2020-2024, PRCS 5-year"'
label define sample_lbl 202403 `"2020-2024, ACS 5-year"', add
label define sample_lbl 202402 `"2024 PRCS"', add
label define sample_lbl 202401 `"2024 ACS"', add
label define sample_lbl 202304 `"2019-2023, PRCS 5-year"', add
label define sample_lbl 202303 `"2019-2023, ACS 5-year"', add
label define sample_lbl 202302 `"2023 PRCS"', add
label define sample_lbl 202301 `"2023 ACS"', add
label define sample_lbl 202204 `"2018-2022, PRCS 5-year"', add
label define sample_lbl 202203 `"2018-2022, ACS 5-year"', add
label define sample_lbl 202202 `"2022 PRCS"', add
label define sample_lbl 202201 `"2022 ACS"', add
label define sample_lbl 202104 `"2017-2021, PRCS 5-year"', add
label define sample_lbl 202103 `"2017-2021, ACS 5-year"', add
label define sample_lbl 202102 `"2021 PRCS"', add
label define sample_lbl 202101 `"2021 ACS"', add
label define sample_lbl 202004 `"2016-2020, PRCS 5-year"', add
label define sample_lbl 202003 `"2016-2020, ACS 5-year"', add
label define sample_lbl 202001 `"2020 ACS"', add
label define sample_lbl 201904 `"2015-2019, PRCS 5-year"', add
label define sample_lbl 201903 `"2015-2019, ACS 5-year"', add
label define sample_lbl 201902 `"2019 PRCS"', add
label define sample_lbl 201901 `"2019 ACS"', add
label define sample_lbl 201804 `"2014-2018, PRCS 5-year"', add
label define sample_lbl 201803 `"2014-2018, ACS 5-year"', add
label define sample_lbl 201802 `"2018 PRCS"', add
label define sample_lbl 201801 `"2018 ACS"', add
label define sample_lbl 201704 `"2013-2017, PRCS 5-year"', add
label define sample_lbl 201703 `"2013-2017, ACS 5-year"', add
label define sample_lbl 201702 `"2017 PRCS"', add
label define sample_lbl 201701 `"2017 ACS"', add
label define sample_lbl 201604 `"2012-2016, PRCS 5-year"', add
label define sample_lbl 201603 `"2012-2016, ACS 5-year"', add
label define sample_lbl 201602 `"2016 PRCS"', add
label define sample_lbl 201601 `"2016 ACS"', add
label define sample_lbl 201504 `"2011-2015, PRCS 5-year"', add
label define sample_lbl 201503 `"2011-2015, ACS 5-year"', add
label define sample_lbl 201502 `"2015 PRCS"', add
label define sample_lbl 201501 `"2015 ACS"', add
label define sample_lbl 201404 `"2010-2014, PRCS 5-year"', add
label define sample_lbl 201403 `"2010-2014, ACS 5-year"', add
label define sample_lbl 201402 `"2014 PRCS"', add
label define sample_lbl 201401 `"2014 ACS"', add
label define sample_lbl 201306 `"2009-2013, PRCS 5-year"', add
label define sample_lbl 201305 `"2009-2013, ACS 5-year"', add
label define sample_lbl 201304 `"2011-2013, PRCS 3-year"', add
label define sample_lbl 201303 `"2011-2013, ACS 3-year"', add
label define sample_lbl 201302 `"2013 PRCS"', add
label define sample_lbl 201301 `"2013 ACS"', add
label define sample_lbl 201206 `"2008-2012, PRCS 5-year"', add
label define sample_lbl 201205 `"2008-2012, ACS 5-year"', add
label define sample_lbl 201204 `"2010-2012, PRCS 3-year"', add
label define sample_lbl 201203 `"2010-2012, ACS 3-year"', add
label define sample_lbl 201202 `"2012 PRCS"', add
label define sample_lbl 201201 `"2012 ACS"', add
label define sample_lbl 201106 `"2007-2011, PRCS 5-year"', add
label define sample_lbl 201105 `"2007-2011, ACS 5-year"', add
label define sample_lbl 201104 `"2009-2011, PRCS 3-year"', add
label define sample_lbl 201103 `"2009-2011, ACS 3-year"', add
label define sample_lbl 201102 `"2011 PRCS"', add
label define sample_lbl 201101 `"2011 ACS"', add
label define sample_lbl 201008 `"2010 Puerto Rico 10%"', add
label define sample_lbl 201007 `"2010 10%"', add
label define sample_lbl 201006 `"2006-2010, PRCS 5-year"', add
label define sample_lbl 201005 `"2006-2010, ACS 5-year"', add
label define sample_lbl 201004 `"2008-2010, PRCS 3-year"', add
label define sample_lbl 201003 `"2008-2010, ACS 3-year"', add
label define sample_lbl 201002 `"2010 PRCS"', add
label define sample_lbl 201001 `"2010 ACS"', add
label define sample_lbl 200906 `"2005-2009, PRCS 5-year"', add
label define sample_lbl 200905 `"2005-2009, ACS 5-year"', add
label define sample_lbl 200904 `"2007-2009, PRCS 3-year"', add
label define sample_lbl 200903 `"2007-2009, ACS 3-year"', add
label define sample_lbl 200902 `"2009 PRCS"', add
label define sample_lbl 200901 `"2009 ACS"', add
label define sample_lbl 200804 `"2006-2008, PRCS 3-year"', add
label define sample_lbl 200803 `"2006-2008, ACS 3-year"', add
label define sample_lbl 200802 `"2008 PRCS"', add
label define sample_lbl 200801 `"2008 ACS"', add
label define sample_lbl 200704 `"2005-2007, PRCS 3-year"', add
label define sample_lbl 200703 `"2005-2007, ACS 3-year"', add
label define sample_lbl 200702 `"2007 PRCS"', add
label define sample_lbl 200701 `"2007 ACS"', add
label define sample_lbl 200602 `"2006 PRCS"', add
label define sample_lbl 200601 `"2006 ACS"', add
label define sample_lbl 200502 `"2005 PRCS"', add
label define sample_lbl 200501 `"2005 ACS"', add
label define sample_lbl 200401 `"2004 ACS"', add
label define sample_lbl 200301 `"2003 ACS"', add
label define sample_lbl 200201 `"2002 ACS"', add
label define sample_lbl 200101 `"2001 ACS"', add
label define sample_lbl 200008 `"2000 Puerto Rico 1%"', add
label define sample_lbl 200007 `"2000 1%"', add
label define sample_lbl 200006 `"2000 Puerto Rico 1% sample (old version)"', add
label define sample_lbl 200005 `"2000 Puerto Rico 5%"', add
label define sample_lbl 200004 `"2000 ACS"', add
label define sample_lbl 200003 `"2000 Unweighted 1%"', add
label define sample_lbl 200002 `"2000 1% sample (old version)"', add
label define sample_lbl 200001 `"2000 5%"', add
label define sample_lbl 199007 `"1990 Puerto Rico 1%"', add
label define sample_lbl 199006 `"1990 Puerto Rico 5%"', add
label define sample_lbl 199005 `"1990 Labor Market Area"', add
label define sample_lbl 199004 `"1990 Elderly"', add
label define sample_lbl 199003 `"1990 Unweighted 1%"', add
label define sample_lbl 199002 `"1990 1%"', add
label define sample_lbl 199001 `"1990 5%"', add
label define sample_lbl 198007 `"1980 Puerto Rico 1%"', add
label define sample_lbl 198006 `"1980 Puerto Rico 5%"', add
label define sample_lbl 198005 `"1980 Detailed metro/non-metro"', add
label define sample_lbl 198004 `"1980 Labor Market Area"', add
label define sample_lbl 198003 `"1980 Urban/Rural"', add
label define sample_lbl 198002 `"1980 1%"', add
label define sample_lbl 198001 `"1980 5%"', add
label define sample_lbl 197009 `"1970 Puerto Rico Neighborhood"', add
label define sample_lbl 197008 `"1970 Puerto Rico Municipio"', add
label define sample_lbl 197007 `"1970 Puerto Rico State"', add
label define sample_lbl 197006 `"1970 Form 2 Neighborhood"', add
label define sample_lbl 197005 `"1970 Form 1 Neighborhood"', add
label define sample_lbl 197004 `"1970 Form 2 Metro"', add
label define sample_lbl 197003 `"1970 Form 1 Metro"', add
label define sample_lbl 197002 `"1970 Form 2 State"', add
label define sample_lbl 197001 `"1970 Form 1 State"', add
label define sample_lbl 196002 `"1960 5%"', add
label define sample_lbl 196001 `"1960 1%"', add
label define sample_lbl 195002 `"1950 100% database"', add
label define sample_lbl 195001 `"1950 1%"', add
label define sample_lbl 194002 `"1940 100% database"', add
label define sample_lbl 194001 `"1940 1%"', add
label define sample_lbl 193004 `"1930 100% database"', add
label define sample_lbl 193003 `"1930 Puerto Rico"', add
label define sample_lbl 193002 `"1930 5%"', add
label define sample_lbl 193001 `"1930 1%"', add
label define sample_lbl 192003 `"1920 100% database"', add
label define sample_lbl 192002 `"1920 Puerto Rico sample"', add
label define sample_lbl 192001 `"1920 1%"', add
label define sample_lbl 191004 `"1910 100% database"', add
label define sample_lbl 191003 `"1910 1.4% sample with oversamples"', add
label define sample_lbl 191002 `"1910 1%"', add
label define sample_lbl 191001 `"1910 Puerto Rico"', add
label define sample_lbl 190004 `"1900 100% database"', add
label define sample_lbl 190003 `"1900 1% sample with oversamples"', add
label define sample_lbl 190002 `"1900 1%"', add
label define sample_lbl 190001 `"1900 5%"', add
label define sample_lbl 188003 `"1880 100% database"', add
label define sample_lbl 188002 `"1880 10%"', add
label define sample_lbl 188001 `"1880 1%"', add
label define sample_lbl 187003 `"1870 100% database"', add
label define sample_lbl 187002 `"1870 1% sample with black oversample"', add
label define sample_lbl 187001 `"1870 1%"', add
label define sample_lbl 186003 `"1860 100% database"', add
label define sample_lbl 186002 `"1860 1% sample with black oversample"', add
label define sample_lbl 186001 `"1860 1%"', add
label define sample_lbl 185002 `"1850 100% database"', add
label define sample_lbl 185001 `"1850 1%"', add
label values sample sample_lbl

label define statefip_lbl 01 `"Alabama"'
label define statefip_lbl 02 `"Alaska"', add
label define statefip_lbl 04 `"Arizona"', add
label define statefip_lbl 05 `"Arkansas"', add
label define statefip_lbl 06 `"California"', add
label define statefip_lbl 08 `"Colorado"', add
label define statefip_lbl 09 `"Connecticut"', add
label define statefip_lbl 10 `"Delaware"', add
label define statefip_lbl 11 `"District of Columbia"', add
label define statefip_lbl 12 `"Florida"', add
label define statefip_lbl 13 `"Georgia"', add
label define statefip_lbl 15 `"Hawaii"', add
label define statefip_lbl 16 `"Idaho"', add
label define statefip_lbl 17 `"Illinois"', add
label define statefip_lbl 18 `"Indiana"', add
label define statefip_lbl 19 `"Iowa"', add
label define statefip_lbl 20 `"Kansas"', add
label define statefip_lbl 21 `"Kentucky"', add
label define statefip_lbl 22 `"Louisiana"', add
label define statefip_lbl 23 `"Maine"', add
label define statefip_lbl 24 `"Maryland"', add
label define statefip_lbl 25 `"Massachusetts"', add
label define statefip_lbl 26 `"Michigan"', add
label define statefip_lbl 27 `"Minnesota"', add
label define statefip_lbl 28 `"Mississippi"', add
label define statefip_lbl 29 `"Missouri"', add
label define statefip_lbl 30 `"Montana"', add
label define statefip_lbl 31 `"Nebraska"', add
label define statefip_lbl 32 `"Nevada"', add
label define statefip_lbl 33 `"New Hampshire"', add
label define statefip_lbl 34 `"New Jersey"', add
label define statefip_lbl 35 `"New Mexico"', add
label define statefip_lbl 36 `"New York"', add
label define statefip_lbl 37 `"North Carolina"', add
label define statefip_lbl 38 `"North Dakota"', add
label define statefip_lbl 39 `"Ohio"', add
label define statefip_lbl 40 `"Oklahoma"', add
label define statefip_lbl 41 `"Oregon"', add
label define statefip_lbl 42 `"Pennsylvania"', add
label define statefip_lbl 44 `"Rhode Island"', add
label define statefip_lbl 45 `"South Carolina"', add
label define statefip_lbl 46 `"South Dakota"', add
label define statefip_lbl 47 `"Tennessee"', add
label define statefip_lbl 48 `"Texas"', add
label define statefip_lbl 49 `"Utah"', add
label define statefip_lbl 50 `"Vermont"', add
label define statefip_lbl 51 `"Virginia"', add
label define statefip_lbl 53 `"Washington"', add
label define statefip_lbl 54 `"West Virginia"', add
label define statefip_lbl 55 `"Wisconsin"', add
label define statefip_lbl 56 `"Wyoming"', add
label define statefip_lbl 61 `"Maine-New Hampshire-Vermont"', add
label define statefip_lbl 62 `"Massachusetts-Rhode Island"', add
label define statefip_lbl 63 `"Minnesota-Iowa-Missouri-Kansas-Nebraska-S.Dakota-N.Dakota"', add
label define statefip_lbl 64 `"Maryland-Delaware"', add
label define statefip_lbl 65 `"Montana-Idaho-Wyoming"', add
label define statefip_lbl 66 `"Utah-Nevada"', add
label define statefip_lbl 67 `"Arizona-New Mexico"', add
label define statefip_lbl 68 `"Alaska-Hawaii"', add
label define statefip_lbl 72 `"Puerto Rico"', add
label define statefip_lbl 97 `"Military/Mil. Reservation"', add
label define statefip_lbl 99 `"State not identified"', add
label values statefip statefip_lbl

label define city_lbl 0000 `"Not in identifiable city (or size group)"'
label define city_lbl 0001 `"Aberdeen, SD"', add
label define city_lbl 0002 `"Aberdeen, WA"', add
label define city_lbl 0003 `"Abilene, TX"', add
label define city_lbl 0004 `"Ada, OK"', add
label define city_lbl 0005 `"Adams, MA"', add
label define city_lbl 0006 `"Adrian, MI"', add
label define city_lbl 0007 `"Abington, PA"', add
label define city_lbl 0010 `"Akron, OH"', add
label define city_lbl 0030 `"Alameda, CA"', add
label define city_lbl 0050 `"Albany, NY"', add
label define city_lbl 0051 `"Albany, GA"', add
label define city_lbl 0052 `"Albert Lea, MN"', add
label define city_lbl 0070 `"Albuquerque, NM"', add
label define city_lbl 0090 `"Alexandria, VA"', add
label define city_lbl 0091 `"Alexandria, LA"', add
label define city_lbl 0100 `"Alhambra, CA"', add
label define city_lbl 0110 `"Allegheny, PA"', add
label define city_lbl 0120 `"Aliquippa, PA"', add
label define city_lbl 0130 `"Allentown, PA"', add
label define city_lbl 0131 `"Alliance, OH"', add
label define city_lbl 0132 `"Alpena, MI"', add
label define city_lbl 0140 `"Alton, IL"', add
label define city_lbl 0150 `"Altoona, PA"', add
label define city_lbl 0160 `"Amarillo, TX"', add
label define city_lbl 0161 `"Ambridge, PA"', add
label define city_lbl 0162 `"Ames, IA"', add
label define city_lbl 0163 `"Amesbury, MA"', add
label define city_lbl 0170 `"Amsterdam, NY"', add
label define city_lbl 0171 `"Anaconda, MT"', add
label define city_lbl 0190 `"Anaheim, CA"', add
label define city_lbl 0210 `"Anchorage, AK"', add
label define city_lbl 0230 `"Anderson, IN"', add
label define city_lbl 0231 `"Anderson, SC"', add
label define city_lbl 0250 `"Andover, MA"', add
label define city_lbl 0270 `"Ann Arbor, MI"', add
label define city_lbl 0271 `"Annapolis, MD"', add
label define city_lbl 0272 `"Anniston, AL"', add
label define city_lbl 0273 `"Ansonia, CT"', add
label define city_lbl 0275 `"Antioch, CA"', add
label define city_lbl 0280 `"Appleton, WI"', add
label define city_lbl 0281 `"Ardmore, OK"', add
label define city_lbl 0282 `"Argenta, AR"', add
label define city_lbl 0283 `"Arkansas, KS"', add
label define city_lbl 0284 `"Arden-Arcade, CA"', add
label define city_lbl 0290 `"Arlington, TX"', add
label define city_lbl 0310 `"Arlington, VA"', add
label define city_lbl 0311 `"Arlington, MA"', add
label define city_lbl 0312 `"Arnold, PA"', add
label define city_lbl 0313 `"Asbury Park, NJ"', add
label define city_lbl 0330 `"Asheville, NC"', add
label define city_lbl 0331 `"Ashland, OH"', add
label define city_lbl 0340 `"Ashland, KY"', add
label define city_lbl 0341 `"Ashland, WI"', add
label define city_lbl 0342 `"Ashtabula, OH"', add
label define city_lbl 0343 `"Astoria, OR"', add
label define city_lbl 0344 `"Atchison, KS"', add
label define city_lbl 0345 `"Athens, GA"', add
label define city_lbl 0346 `"Athol, MA"', add
label define city_lbl 0347 `"Athens-Clarke County, GA"', add
label define city_lbl 0350 `"Atlanta, GA"', add
label define city_lbl 0370 `"Atlantic City, NJ"', add
label define city_lbl 0371 `"Attleboro, MA"', add
label define city_lbl 0390 `"Auburn, NY"', add
label define city_lbl 0391 `"Auburn, ME"', add
label define city_lbl 0410 `"Augusta, GA"', add
label define city_lbl 0411 `"Augusta-Richmond County, GA"', add
label define city_lbl 0430 `"Augusta, ME"', add
label define city_lbl 0450 `"Aurora, CO"', add
label define city_lbl 0470 `"Aurora, IL"', add
label define city_lbl 0490 `"Austin, TX"', add
label define city_lbl 0491 `"Austin, MN"', add
label define city_lbl 0510 `"Bakersfield, CA"', add
label define city_lbl 0530 `"Baltimore, MD"', add
label define city_lbl 0550 `"Bangor, ME"', add
label define city_lbl 0551 `"Barberton, OH"', add
label define city_lbl 0552 `"Barre, VT"', add
label define city_lbl 0553 `"Bartlesville, OK"', add
label define city_lbl 0554 `"Batavia, NY"', add
label define city_lbl 0570 `"Bath, ME"', add
label define city_lbl 0590 `"Baton Rouge, LA"', add
label define city_lbl 0610 `"Battle Creek, MI"', add
label define city_lbl 0630 `"Bay City, MI"', add
label define city_lbl 0640 `"Bayamon, PR"', add
label define city_lbl 0650 `"Bayonne, NJ"', add
label define city_lbl 0651 `"Beacon, NY"', add
label define city_lbl 0652 `"Beatrice, NE"', add
label define city_lbl 0660 `"Belleville, IL"', add
label define city_lbl 0670 `"Beaumont, TX"', add
label define city_lbl 0671 `"Beaver Falls, PA"', add
label define city_lbl 0672 `"Bedford, IN"', add
label define city_lbl 0673 `"Bellaire, OH"', add
label define city_lbl 0680 `"Bellevue, WA"', add
label define city_lbl 0690 `"Bellingham, WA"', add
label define city_lbl 0695 `"Belvedere, CA"', add
label define city_lbl 0700 `"Belleville, NJ"', add
label define city_lbl 0701 `"Bellevue, PA"', add
label define city_lbl 0702 `"Belmont, OH"', add
label define city_lbl 0703 `"Belmont, MA"', add
label define city_lbl 0704 `"Beloit, WI"', add
label define city_lbl 0705 `"Bennington, VT"', add
label define city_lbl 0706 `"Benton Harbor, MI"', add
label define city_lbl 0710 `"Berkeley, CA"', add
label define city_lbl 0711 `"Berlin, NH"', add
label define city_lbl 0712 `"Berwick, PA"', add
label define city_lbl 0720 `"Berwyn, IL"', add
label define city_lbl 0721 `"Bessemer, AL"', add
label define city_lbl 0730 `"Bethlehem, PA"', add
label define city_lbl 0740 `"Biddeford, ME"', add
label define city_lbl 0741 `"Big Spring, TX"', add
label define city_lbl 0742 `"Billings, MT"', add
label define city_lbl 0743 `"Biloxi, MS"', add
label define city_lbl 0750 `"Binghamton, NY"', add
label define city_lbl 0760 `"Beverly, MA"', add
label define city_lbl 0761 `"Beverly Hills, CA"', add
label define city_lbl 0770 `"Birmingham, AL"', add
label define city_lbl 0771 `"Birmingham, CT"', add
label define city_lbl 0772 `"Bismarck, ND"', add
label define city_lbl 0780 `"Bloomfield, NJ"', add
label define city_lbl 0790 `"Bloomington, IL"', add
label define city_lbl 0791 `"Bloomington, IN"', add
label define city_lbl 0792 `"Blue Island, IL"', add
label define city_lbl 0793 `"Bluefield, WV"', add
label define city_lbl 0794 `"Blytheville, AR"', add
label define city_lbl 0795 `"Bogalusa, LA"', add
label define city_lbl 0800 `"Boise, ID"', add
label define city_lbl 0801 `"Boone, IA"', add
label define city_lbl 0810 `"Boston, MA"', add
label define city_lbl 0811 `"Boulder, CO"', add
label define city_lbl 0812 `"Bowling Green, KY"', add
label define city_lbl 0813 `"Braddock, PA"', add
label define city_lbl 0814 `"Braden, WA"', add
label define city_lbl 0815 `"Bradford, PA"', add
label define city_lbl 0816 `"Brainerd, MN"', add
label define city_lbl 0817 `"Braintree, MA"', add
label define city_lbl 0818 `"Brawley, CA"', add
label define city_lbl 0819 `"Bremerton, WA"', add
label define city_lbl 0830 `"Bridgeport, CT"', add
label define city_lbl 0831 `"Bridgeton, NJ"', add
label define city_lbl 0832 `"Bristol, CT"', add
label define city_lbl 0833 `"Bristol, PA"', add
label define city_lbl 0834 `"Bristol, VA"', add
label define city_lbl 0835 `"Bristol, TN"', add
label define city_lbl 0837 `"Bristol, RI"', add
label define city_lbl 0850 `"Brockton, MA"', add
label define city_lbl 0851 `"Brookfield, IL"', add
label define city_lbl 0870 `"Brookline, MA"', add
label define city_lbl 0880 `"Brownsville, TX"', add
label define city_lbl 0881 `"Brownwood, TX"', add
label define city_lbl 0882 `"Brunswick, GA"', add
label define city_lbl 0883 `"Bucyrus, OH"', add
label define city_lbl 0890 `"Buffalo, NY"', add
label define city_lbl 0900 `"Burlington, IA"', add
label define city_lbl 0905 `"Burlington, VT"', add
label define city_lbl 0906 `"Burlington, NJ"', add
label define city_lbl 0907 `"Bushkill, PA"', add
label define city_lbl 0910 `"Butte, MT"', add
label define city_lbl 0911 `"Butler, PA"', add
label define city_lbl 0920 `"Burbank, CA"', add
label define city_lbl 0921 `"Burlingame, CA"', add
label define city_lbl 0926 `"Cairo, IL"', add
label define city_lbl 0927 `"Calumet City, IL"', add
label define city_lbl 0930 `"Cambridge, MA"', add
label define city_lbl 0931 `"Cambridge, OH"', add
label define city_lbl 0950 `"Camden, NJ"', add
label define city_lbl 0951 `"Campbell, OH"', add
label define city_lbl 0952 `"Canonsburg, PA"', add
label define city_lbl 0970 `"Camden, NY"', add
label define city_lbl 0990 `"Canton, OH"', add
label define city_lbl 0991 `"Canton, IL"', add
label define city_lbl 0992 `"Cape Girardeau, MO"', add
label define city_lbl 0993 `"Carbondale, PA"', add
label define city_lbl 0994 `"Carlisle, PA"', add
label define city_lbl 0995 `"Carnegie, PA"', add
label define city_lbl 0996 `"Carrick, PA"', add
label define city_lbl 0997 `"Carteret, NJ"', add
label define city_lbl 0998 `"Carthage, MO"', add
label define city_lbl 0999 `"Casper, WY"', add
label define city_lbl 1000 `"Cape Coral, FL"', add
label define city_lbl 1010 `"Cedar Rapids, IA"', add
label define city_lbl 1020 `"Central Falls, RI"', add
label define city_lbl 1021 `"Centralia, IL"', add
label define city_lbl 1023 `"Chambersburg, PA"', add
label define city_lbl 1024 `"Champaign, IL"', add
label define city_lbl 1025 `"Chanute, KS"', add
label define city_lbl 1026 `"Charleroi, PA"', add
label define city_lbl 1027 `"Chandler, AZ"', add
label define city_lbl 1030 `"Charlestown, MA"', add
label define city_lbl 1050 `"Charleston, SC"', add
label define city_lbl 1060 `"Carolina, PR"', add
label define city_lbl 1070 `"Charleston, WV"', add
label define city_lbl 1090 `"Charlotte, NC"', add
label define city_lbl 1091 `"Charlottesville, VA"', add
label define city_lbl 1110 `"Chattanooga, TN"', add
label define city_lbl 1130 `"Chelsea, MA"', add
label define city_lbl 1140 `"Cheltenham, PA"', add
label define city_lbl 1150 `"Chesapeake, VA"', add
label define city_lbl 1170 `"Chester, PA"', add
label define city_lbl 1171 `"Cheyenne, WY"', add
label define city_lbl 1190 `"Chicago, IL"', add
label define city_lbl 1191 `"Chicago Heights, IL"', add
label define city_lbl 1192 `"Chickasha, OK"', add
label define city_lbl 1210 `"Chicopee, MA"', add
label define city_lbl 1230 `"Chillicothe, OH"', add
label define city_lbl 1250 `"Chula Vista, CA"', add
label define city_lbl 1270 `"Cicero, IL"', add
label define city_lbl 1290 `"Cincinnati, OH"', add
label define city_lbl 1291 `"Clairton, PA"', add
label define city_lbl 1292 `"Claremont, NH"', add
label define city_lbl 1310 `"Clarksburg, WV"', add
label define city_lbl 1311 `"Clarksdale, MS"', add
label define city_lbl 1312 `"Cleburne, TX"', add
label define city_lbl 1330 `"Cleveland, OH"', add
label define city_lbl 1340 `"Cleveland Heights, OH"', add
label define city_lbl 1341 `"Cliffside Park, NJ"', add
label define city_lbl 1350 `"Clifton, NJ"', add
label define city_lbl 1351 `"Clinton, IN"', add
label define city_lbl 1370 `"Clinton, IA"', add
label define city_lbl 1371 `"Clinton, MA"', add
label define city_lbl 1372 `"Coatesville, PA"', add
label define city_lbl 1373 `"Coffeyville, KS"', add
label define city_lbl 1374 `"Cohoes, NY"', add
label define city_lbl 1375 `"Collingswood, NJ"', add
label define city_lbl 1390 `"Colorado Springs, CO"', add
label define city_lbl 1410 `"Columbia, SC"', add
label define city_lbl 1411 `"Columbia, PA"', add
label define city_lbl 1412 `"Columbia, MO"', add
label define city_lbl 1414 `"Columbia CDP, MD"', add
label define city_lbl 1420 `"Columbia City, IN"', add
label define city_lbl 1430 `"Columbus, GA"', add
label define city_lbl 1450 `"Columbus, OH"', add
label define city_lbl 1451 `"Columbus, MS"', add
label define city_lbl 1452 `"Compton, CA"', add
label define city_lbl 1470 `"Concord, CA"', add
label define city_lbl 1490 `"Concord, NH"', add
label define city_lbl 1491 `"Concord, NC"', add
label define city_lbl 1492 `"Connellsville, PA"', add
label define city_lbl 1493 `"Connersville, IN"', add
label define city_lbl 1494 `"Conshohocken, PA"', add
label define city_lbl 1495 `"Coraopolis, PA"', add
label define city_lbl 1496 `"Corning, NY"', add
label define city_lbl 1500 `"Corona, CA"', add
label define city_lbl 1510 `"Council Bluffs, IA"', add
label define city_lbl 1520 `"Corpus Christi, TX"', add
label define city_lbl 1521 `"Corsicana, TX"', add
label define city_lbl 1522 `"Cortland, NY"', add
label define city_lbl 1523 `"Coshocton, OH"', add
label define city_lbl 1530 `"Covington, KY"', add
label define city_lbl 1540 `"Costa Mesa, CA"', add
label define city_lbl 1545 `"Cranford, NJ"', add
label define city_lbl 1550 `"Cranston, RI"', add
label define city_lbl 1551 `"Crawfordsville, IN"', add
label define city_lbl 1552 `"Cripple Creek, CO"', add
label define city_lbl 1553 `"Cudahy, WI"', add
label define city_lbl 1570 `"Cumberland, MD"', add
label define city_lbl 1571 `"Cumberland, RI"', add
label define city_lbl 1572 `"Cuyahoga Falls, OH"', add
label define city_lbl 1590 `"Dallas, TX"', add
label define city_lbl 1591 `"Danbury, CT"', add
label define city_lbl 1592 `"Daly City, CA"', add
label define city_lbl 1610 `"Danvers, MA"', add
label define city_lbl 1630 `"Danville, IL"', add
label define city_lbl 1631 `"Danville, VA"', add
label define city_lbl 1650 `"Davenport, IA"', add
label define city_lbl 1670 `"Dayton, OH"', add
label define city_lbl 1671 `"Daytona Beach, FL"', add
label define city_lbl 1680 `"Dearborn, MI"', add
label define city_lbl 1690 `"Decatur, IL"', add
label define city_lbl 1691 `"Decatur, AL"', add
label define city_lbl 1692 `"Decatur, GA"', add
label define city_lbl 1693 `"Dedham, MA"', add
label define city_lbl 1694 `"Del Rio, TX"', add
label define city_lbl 1695 `"Denison, TX"', add
label define city_lbl 1710 `"Denver, CO"', add
label define city_lbl 1711 `"Derby, CT"', add
label define city_lbl 1713 `"Derry, PA"', add
label define city_lbl 1730 `"Des Moines, IA"', add
label define city_lbl 1750 `"Detroit, MI"', add
label define city_lbl 1751 `"Dickson City, PA"', add
label define city_lbl 1752 `"Dodge, KS"', add
label define city_lbl 1753 `"Donora, PA"', add
label define city_lbl 1754 `"Dormont, PA"', add
label define city_lbl 1755 `"Dothan, AL"', add
label define city_lbl 1770 `"Dorchester, MA"', add
label define city_lbl 1790 `"Dover, NH"', add
label define city_lbl 1791 `"Dover, NJ"', add
label define city_lbl 1792 `"Du Bois, PA"', add
label define city_lbl 1800 `"Downey, CA"', add
label define city_lbl 1810 `"Dubuque, IA"', add
label define city_lbl 1830 `"Duluth, MN"', add
label define city_lbl 1831 `"Dunkirk, NY"', add
label define city_lbl 1832 `"Dunmore, PA"', add
label define city_lbl 1833 `"Duquesne, PA"', add
label define city_lbl 1834 `"Dundalk, MD"', add
label define city_lbl 1850 `"Durham, NC"', add
label define city_lbl 1860 `"1860"', add
label define city_lbl 1870 `"East Chicago, IN"', add
label define city_lbl 1890 `"East Cleveland, OH"', add
label define city_lbl 1891 `"East Hartford, CT"', add
label define city_lbl 1892 `"East Liverpool, OH"', add
label define city_lbl 1893 `"East Moline, IL"', add
label define city_lbl 1910 `"East Los Angeles, CA"', add
label define city_lbl 1930 `"East Orange, NJ"', add
label define city_lbl 1931 `"East Providence, RI"', add
label define city_lbl 1940 `"East Saginaw, MI"', add
label define city_lbl 1950 `"East St. Louis, IL"', add
label define city_lbl 1951 `"East Youngstown, OH"', add
label define city_lbl 1952 `"Easthampton, MA"', add
label define city_lbl 1970 `"Easton, PA"', add
label define city_lbl 1971 `"Eau Claire, WI"', add
label define city_lbl 1972 `"Ecorse, MI"', add
label define city_lbl 1973 `"El Dorado, KS"', add
label define city_lbl 1974 `"El Dorado, AR"', add
label define city_lbl 1990 `"El Monte, CA"', add
label define city_lbl 2010 `"El Paso, TX"', add
label define city_lbl 2030 `"Elgin, IL"', add
label define city_lbl 2040 `"Elyria, OH"', add
label define city_lbl 2050 `"Elizabeth, NJ"', add
label define city_lbl 2051 `"Elizabeth City, NC"', add
label define city_lbl 2055 `"Elk Grove, CA"', add
label define city_lbl 2060 `"Elkhart, IN"', add
label define city_lbl 2061 `"Ellwood City, PA"', add
label define city_lbl 2062 `"Elmhurst, IL"', add
label define city_lbl 2070 `"Elmira, NY"', add
label define city_lbl 2071 `"Elmwood Park, IL"', add
label define city_lbl 2072 `"Elwood, IN"', add
label define city_lbl 2073 `"Emporia, KS"', add
label define city_lbl 2074 `"Endicott, NY"', add
label define city_lbl 2075 `"Enfield, CT"', add
label define city_lbl 2076 `"Englewood, NJ"', add
label define city_lbl 2080 `"Enid, OK"', add
label define city_lbl 2090 `"Erie, PA"', add
label define city_lbl 2091 `"Escanaba, MI"', add
label define city_lbl 2092 `"Euclid, OH"', add
label define city_lbl 2110 `"Escondido, CA"', add
label define city_lbl 2130 `"Eugene, OR"', add
label define city_lbl 2131 `"Eureka, CA"', add
label define city_lbl 2150 `"Evanston, IL"', add
label define city_lbl 2170 `"Evansville, IN"', add
label define city_lbl 2190 `"Everett, MA"', add
label define city_lbl 2210 `"Everett, WA"', add
label define city_lbl 2211 `"Fairfield, AL"', add
label define city_lbl 2212 `"Fairfield, CT"', add
label define city_lbl 2213 `"Fairhaven, MA"', add
label define city_lbl 2214 `"Fairmont, WV"', add
label define city_lbl 2220 `"Fargo, ND"', add
label define city_lbl 2221 `"Faribault, MN"', add
label define city_lbl 2222 `"Farrell, PA"', add
label define city_lbl 2230 `"Fall River, MA"', add
label define city_lbl 2240 `"Fayetteville, NC"', add
label define city_lbl 2241 `"Ferndale, MI"', add
label define city_lbl 2242 `"Findlay, OH"', add
label define city_lbl 2250 `"Fitchburg, MA"', add
label define city_lbl 2260 `"Fontana, CA"', add
label define city_lbl 2270 `"Flint, MI"', add
label define city_lbl 2271 `"Floral Park, NY"', add
label define city_lbl 2273 `"Florence, AL"', add
label define city_lbl 2274 `"Florence, SC"', add
label define city_lbl 2275 `"Flushing, NY"', add
label define city_lbl 2280 `"Fond du Lac, WI"', add
label define city_lbl 2281 `"Forest Park, IL"', add
label define city_lbl 2290 `"Fort Lauderdale, FL"', add
label define city_lbl 2300 `"Fort Collins, CO"', add
label define city_lbl 2301 `"Fort Dodge, IA"', add
label define city_lbl 2302 `"Fort Madison, IA"', add
label define city_lbl 2303 `"Fort Scott, KS"', add
label define city_lbl 2310 `"Fort Smith, AR"', add
label define city_lbl 2311 `"Fort Thomas, KY"', add
label define city_lbl 2330 `"Fort Wayne, IN"', add
label define city_lbl 2350 `"Fort Worth, TX"', add
label define city_lbl 2351 `"Fostoria, OH"', add
label define city_lbl 2352 `"Framingham, MA"', add
label define city_lbl 2353 `"Frankfort, IN"', add
label define city_lbl 2354 `"Frankfort, KY"', add
label define city_lbl 2355 `"Franklin, PA"', add
label define city_lbl 2356 `"Frederick, MD"', add
label define city_lbl 2357 `"Freeport, NY"', add
label define city_lbl 2358 `"Freeport, IL"', add
label define city_lbl 2359 `"Fremont, OH"', add
label define city_lbl 2360 `"Fremont, NE"', add
label define city_lbl 2370 `"Fresno, CA"', add
label define city_lbl 2390 `"Fullerton, CA"', add
label define city_lbl 2391 `"Fulton, NY"', add
label define city_lbl 2392 `"Gadsden, AL"', add
label define city_lbl 2393 `"Galena, KS"', add
label define city_lbl 2394 `"Gainesville, FL"', add
label define city_lbl 2400 `"Galesburg, IL"', add
label define city_lbl 2410 `"Galveston, TX"', add
label define city_lbl 2411 `"Gardner, MA"', add
label define city_lbl 2430 `"Garden Grove, CA"', add
label define city_lbl 2435 `"Gardena, CA"', add
label define city_lbl 2440 `"Garfield, NJ"', add
label define city_lbl 2441 `"Garfield Heights, OH"', add
label define city_lbl 2450 `"Garland, TX"', add
label define city_lbl 2470 `"Gary, IN"', add
label define city_lbl 2471 `"Gastonia, NC"', add
label define city_lbl 2472 `"Geneva, NY"', add
label define city_lbl 2473 `"Glen Cove, NY"', add
label define city_lbl 2489 `"Glendale, AZ"', add
label define city_lbl 2490 `"Glendale, CA"', add
label define city_lbl 2491 `"Glens Falls, NY"', add
label define city_lbl 2510 `"Gloucester, MA"', add
label define city_lbl 2511 `"Gloucester, NJ"', add
label define city_lbl 2512 `"Gloversville, NY"', add
label define city_lbl 2513 `"Goldsboro, NC"', add
label define city_lbl 2514 `"Goshen, IN"', add
label define city_lbl 2515 `"Grand Forks, ND"', add
label define city_lbl 2516 `"Grand Island, NE"', add
label define city_lbl 2517 `"Grand Junction, CO"', add
label define city_lbl 2520 `"Granite City, IL"', add
label define city_lbl 2530 `"Grand Rapids, MI"', add
label define city_lbl 2531 `"Grandville, MI"', add
label define city_lbl 2540 `"Great Falls, MT"', add
label define city_lbl 2541 `"Greeley, CO"', add
label define city_lbl 2550 `"Green Bay, WI"', add
label define city_lbl 2551 `"Greenfield, MA"', add
label define city_lbl 2570 `"Greensboro, NC"', add
label define city_lbl 2571 `"Greensburg, PA"', add
label define city_lbl 2572 `"Greenville, MS"', add
label define city_lbl 2573 `"Greenville, SC"', add
label define city_lbl 2574 `"Greenville, TX"', add
label define city_lbl 2575 `"Greenwich, CT"', add
label define city_lbl 2576 `"Greenwood, MS"', add
label define city_lbl 2577 `"Greenwood, SC"', add
label define city_lbl 2578 `"Griffin, GA"', add
label define city_lbl 2579 `"Grosse Pointe Park, MI"', add
label define city_lbl 2580 `"Guynabo, PR"', add
label define city_lbl 2581 `"Groton, CT"', add
label define city_lbl 2582 `"Gulfport, MS"', add
label define city_lbl 2583 `"Guthrie, OK"', add
label define city_lbl 2584 `"Hackensack, NJ"', add
label define city_lbl 2590 `"Hagerstown, MD"', add
label define city_lbl 2591 `"Hamden, CT"', add
label define city_lbl 2610 `"Hamilton, OH"', add
label define city_lbl 2630 `"Hammond, IN"', add
label define city_lbl 2650 `"Hampton, VA"', add
label define city_lbl 2670 `"Hamtramck Village, MI"', add
label define city_lbl 2680 `"Hannibal, MO"', add
label define city_lbl 2681 `"Hanover, PA"', add
label define city_lbl 2682 `"Harlingen, TX"', add
label define city_lbl 2683 `"Hanover township, Luzerne county, PA"', add
label define city_lbl 2690 `"Harrisburg, PA"', add
label define city_lbl 2691 `"Harrisburg, IL"', add
label define city_lbl 2692 `"Harrison, NJ"', add
label define city_lbl 2693 `"Harrison, PA"', add
label define city_lbl 2710 `"Hartford, CT"', add
label define city_lbl 2711 `"Harvey, IL"', add
label define city_lbl 2712 `"Hastings, NE"', add
label define city_lbl 2713 `"Hattiesburg, MS"', add
label define city_lbl 2725 `"Haverford, PA"', add
label define city_lbl 2730 `"Haverhill, MA"', add
label define city_lbl 2731 `"Hawthorne, NJ"', add
label define city_lbl 2740 `"Hayward, CA"', add
label define city_lbl 2750 `"Hazleton, PA"', add
label define city_lbl 2751 `"Helena, MT"', add
label define city_lbl 2752 `"Hempstead, NY"', add
label define city_lbl 2753 `"Henderson, KY"', add
label define city_lbl 2754 `"Herkimer, NY"', add
label define city_lbl 2755 `"Herrin, IL"', add
label define city_lbl 2756 `"Hibbing, MN"', add
label define city_lbl 2757 `"Henderson, NV"', add
label define city_lbl 2770 `"Hialeah, FL"', add
label define city_lbl 2780 `"High Point, NC"', add
label define city_lbl 2781 `"Highland Park, IL"', add
label define city_lbl 2790 `"Highland Park, MI"', add
label define city_lbl 2791 `"Hilo, HI"', add
label define city_lbl 2792 `"Hillside, NJ"', add
label define city_lbl 2810 `"Hoboken, NJ"', add
label define city_lbl 2811 `"Holland, MI"', add
label define city_lbl 2830 `"Hollywood, FL"', add
label define city_lbl 2850 `"Holyoke, MA"', add
label define city_lbl 2851 `"Homestead, PA"', add
label define city_lbl 2870 `"Honolulu, HI"', add
label define city_lbl 2871 `"Hopewell, VA"', add
label define city_lbl 2872 `"Hopkinsville, KY"', add
label define city_lbl 2873 `"Hoquiam, WA"', add
label define city_lbl 2874 `"Hornell, NY"', add
label define city_lbl 2875 `"Hot Springs, AR"', add
label define city_lbl 2890 `"Houston, TX"', add
label define city_lbl 2891 `"Hudson, NY"', add
label define city_lbl 2892 `"Huntington, IN"', add
label define city_lbl 2910 `"Huntington, WV"', add
label define city_lbl 2930 `"Huntington Beach, CA"', add
label define city_lbl 2950 `"Huntsville, AL"', add
label define city_lbl 2951 `"Huron, SD"', add
label define city_lbl 2960 `"Hutchinson, KS"', add
label define city_lbl 2961 `"Hyde Park, MA"', add
label define city_lbl 2962 `"Ilion, NY"', add
label define city_lbl 2963 `"Independence, KS"', add
label define city_lbl 2970 `"Independence, MO"', add
label define city_lbl 2990 `"Indianapolis, IN"', add
label define city_lbl 3010 `"Inglewood, CA"', add
label define city_lbl 3011 `"Iowa City, IA"', add
label define city_lbl 3012 `"Iron Mountain, MI"', add
label define city_lbl 3013 `"Ironton, OH"', add
label define city_lbl 3014 `"Ironwood, MI"', add
label define city_lbl 3015 `"Irondequoit, NY"', add
label define city_lbl 3020 `"Irvine, CA"', add
label define city_lbl 3030 `"Irving, TX"', add
label define city_lbl 3050 `"Irvington, NJ"', add
label define city_lbl 3051 `"Ishpeming, MI"', add
label define city_lbl 3052 `"Ithaca, NY"', add
label define city_lbl 3070 `"Jackson, MI"', add
label define city_lbl 3071 `"Jackson, MN"', add
label define city_lbl 3090 `"Jackson, MS"', add
label define city_lbl 3091 `"Jackson, TN"', add
label define city_lbl 3110 `"Jacksonville, FL"', add
label define city_lbl 3111 `"Jacksonville, IL"', add
label define city_lbl 3130 `"Jamestown, NY"', add
label define city_lbl 3131 `"Janesville, WI"', add
label define city_lbl 3132 `"Jeannette, PA"', add
label define city_lbl 3133 `"Jefferson City, MO"', add
label define city_lbl 3134 `"Jeffersonville, IN"', add
label define city_lbl 3150 `"Jersey City, NJ"', add
label define city_lbl 3151 `"Johnson City, NY"', add
label define city_lbl 3160 `"Johnson City, TN"', add
label define city_lbl 3161 `"Johnstown, NY"', add
label define city_lbl 3170 `"Johnstown, PA"', add
label define city_lbl 3190 `"Joliet, IL"', add
label define city_lbl 3191 `"Jonesboro, AR"', add
label define city_lbl 3210 `"Joplin, MO"', add
label define city_lbl 3230 `"Kalamazoo, MI"', add
label define city_lbl 3231 `"Kankakee, IL"', add
label define city_lbl 3250 `"Kansas City, KS"', add
label define city_lbl 3260 `"Kansas City, MO"', add
label define city_lbl 3270 `"Kearny, NJ"', add
label define city_lbl 3271 `"Keene, NH"', add
label define city_lbl 3272 `"Kenmore, NY"', add
label define city_lbl 3273 `"Kenmore, OH"', add
label define city_lbl 3290 `"Kenosha, WI"', add
label define city_lbl 3291 `"Keokuk, IA"', add
label define city_lbl 3292 `"Kewanee, IL"', add
label define city_lbl 3293 `"Key West, FL"', add
label define city_lbl 3294 `"Kingsport, TN"', add
label define city_lbl 3300 `"Kent, WA"', add
label define city_lbl 3310 `"Kingston, NY"', add
label define city_lbl 3311 `"Kingston, PA"', add
label define city_lbl 3312 `"Kinston, NC"', add
label define city_lbl 3313 `"Klamath Falls, OR"', add
label define city_lbl 3330 `"Knoxville, TN"', add
label define city_lbl 3350 `"Kokomo, IN"', add
label define city_lbl 3370 `"La Crosse, WI"', add
label define city_lbl 3380 `"Lafayette, IN"', add
label define city_lbl 3390 `"Lafayette, LA"', add
label define city_lbl 3391 `"La Grange, IL"', add
label define city_lbl 3392 `"La Grange, GA"', add
label define city_lbl 3393 `"La Porte, IN"', add
label define city_lbl 3394 `"La Salle, IL"', add
label define city_lbl 3395 `"Lackawanna, NY"', add
label define city_lbl 3396 `"Laconia, NH"', add
label define city_lbl 3397 `"Historical Lafayette, LA"', add
label define city_lbl 3400 `"Lake Charles, LA"', add
label define city_lbl 3405 `"Lakeland, FL"', add
label define city_lbl 3410 `"Lakewood, CO"', add
label define city_lbl 3430 `"Lakewood, OH"', add
label define city_lbl 3440 `"Lancaster, CA"', add
label define city_lbl 3450 `"Lancaster, PA"', add
label define city_lbl 3451 `"Lancaster, OH"', add
label define city_lbl 3470 `"Lansing, MI"', add
label define city_lbl 3471 `"Lansingburgh, NY"', add
label define city_lbl 3480 `"Laredo, TX"', add
label define city_lbl 3481 `"Latrobe, PA"', add
label define city_lbl 3482 `"Laurel, MS"', add
label define city_lbl 3490 `"Las Vegas, NV"', add
label define city_lbl 3510 `"Lawrence, MA"', add
label define city_lbl 3511 `"Lawrence, KS"', add
label define city_lbl 3512 `"Lawton, OK"', add
label define city_lbl 3513 `"Leadville, CO"', add
label define city_lbl 3520 `"Leavenworth, KS"', add
label define city_lbl 3521 `"Lebanon, PA"', add
label define city_lbl 3522 `"Leominster, MA"', add
label define city_lbl 3530 `"Lehigh, PA"', add
label define city_lbl 3550 `"Lewiston, ME"', add
label define city_lbl 3551 `"Lewistown, PA"', add
label define city_lbl 3560 `"Lewisville, TX"', add
label define city_lbl 3570 `"Lexington, KY"', add
label define city_lbl 3590 `"Lexington-Fayette, KY"', add
label define city_lbl 3610 `"Lima, OH"', add
label define city_lbl 3630 `"Lincoln, NE"', add
label define city_lbl 3631 `"Lincoln, IL"', add
label define city_lbl 3632 `"Lincoln Park, MI"', add
label define city_lbl 3633 `"Lincoln, RI"', add
label define city_lbl 3634 `"Linden, NJ"', add
label define city_lbl 3635 `"Little Falls, NY"', add
label define city_lbl 3638 `"Lodi, NJ"', add
label define city_lbl 3639 `"Logansport, IN"', add
label define city_lbl 3650 `"Little Rock, AR"', add
label define city_lbl 3670 `"Livonia, MI"', add
label define city_lbl 3680 `"Lockport, NY"', add
label define city_lbl 3690 `"Long Beach, CA"', add
label define city_lbl 3691 `"Long Branch, NJ"', add
label define city_lbl 3692 `"Long Island City, NY"', add
label define city_lbl 3693 `"Longview, WA"', add
label define city_lbl 3710 `"Lorain, OH"', add
label define city_lbl 3730 `"Los Angeles, CA"', add
label define city_lbl 3750 `"Louisville, KY"', add
label define city_lbl 3765 `"Lower Merion, PA"', add
label define city_lbl 3770 `"Lowell, MA"', add
label define city_lbl 3771 `"Lubbock, TX"', add
label define city_lbl 3772 `"Lynbrook, NY"', add
label define city_lbl 3790 `"Lynchburg, VA"', add
label define city_lbl 3800 `"Lyndhurst, NJ"', add
label define city_lbl 3810 `"Lynn, MA"', add
label define city_lbl 3830 `"Macon, GA"', add
label define city_lbl 3850 `"Madison, IN"', add
label define city_lbl 3870 `"Madison, WI"', add
label define city_lbl 3871 `"Mahanoy City, PA"', add
label define city_lbl 3890 `"Malden, MA"', add
label define city_lbl 3891 `"Mamaroneck, NY"', add
label define city_lbl 3910 `"Manchester, NH"', add
label define city_lbl 3911 `"Manchester, CT"', add
label define city_lbl 3912 `"Manhattan, KS"', add
label define city_lbl 3913 `"Manistee, MI"', add
label define city_lbl 3914 `"Manitowoc, WI"', add
label define city_lbl 3915 `"Mankato, MN"', add
label define city_lbl 3929 `"Maplewood, NJ"', add
label define city_lbl 3930 `"Mansfield, OH"', add
label define city_lbl 3931 `"Maplewood, MO"', add
label define city_lbl 3932 `"Marietta, OH"', add
label define city_lbl 3933 `"Marinette, WI"', add
label define city_lbl 3934 `"Marion, IN"', add
label define city_lbl 3940 `"Maywood, IL"', add
label define city_lbl 3950 `"Marion, OH"', add
label define city_lbl 3951 `"Marlborough, MA"', add
label define city_lbl 3952 `"Marquette, MI"', add
label define city_lbl 3953 `"Marshall, TX"', add
label define city_lbl 3954 `"Marshalltown, IA"', add
label define city_lbl 3955 `"Martins Ferry, OH"', add
label define city_lbl 3956 `"Martinsburg, WV"', add
label define city_lbl 3957 `"Mason City, IA"', add
label define city_lbl 3958 `"Massena, NY"', add
label define city_lbl 3959 `"Massillon, OH"', add
label define city_lbl 3960 `"McAllen, TX"', add
label define city_lbl 3961 `"Mattoon, IL"', add
label define city_lbl 3962 `"Mcalester, OK"', add
label define city_lbl 3963 `"Mccomb, MS"', add
label define city_lbl 3964 `"Mckees Rocks, PA"', add
label define city_lbl 3970 `"McKeesport, PA"', add
label define city_lbl 3971 `"Meadville, PA"', add
label define city_lbl 3990 `"Medford, MA"', add
label define city_lbl 3991 `"Medford, OR"', add
label define city_lbl 3992 `"Melrose, MA"', add
label define city_lbl 3993 `"Melrose Park, IL"', add
label define city_lbl 4010 `"Memphis, TN"', add
label define city_lbl 4011 `"Menominee, MI"', add
label define city_lbl 4030 `"Meriden, CT"', add
label define city_lbl 4040 `"Meridian, MS"', add
label define city_lbl 4041 `"Methuen, MA"', add
label define city_lbl 4050 `"Mesa, AZ"', add
label define city_lbl 4070 `"Mesquite, TX"', add
label define city_lbl 4090 `"Metairie, LA"', add
label define city_lbl 4110 `"Miami, FL"', add
label define city_lbl 4120 `"Michigan City, IN"', add
label define city_lbl 4121 `"Middlesboro, KY"', add
label define city_lbl 4122 `"Middletown, CT"', add
label define city_lbl 4123 `"Middletown, NY"', add
label define city_lbl 4124 `"Middletown, OH"', add
label define city_lbl 4125 `"Milford, CT"', add
label define city_lbl 4126 `"Milford, MA"', add
label define city_lbl 4127 `"Millville, NJ"', add
label define city_lbl 4128 `"Milton, MA"', add
label define city_lbl 4130 `"Milwaukee, WI"', add
label define city_lbl 4150 `"Minneapolis, MN"', add
label define city_lbl 4151 `"Minot, ND"', add
label define city_lbl 4160 `"Mishawaka, IN"', add
label define city_lbl 4161 `"Missoula, MT"', add
label define city_lbl 4162 `"Mitchell, SD"', add
label define city_lbl 4163 `"Moberly, MO"', add
label define city_lbl 4170 `"Mobile, AL"', add
label define city_lbl 4190 `"Modesto, CA"', add
label define city_lbl 4210 `"Moline, IL"', add
label define city_lbl 4211 `"Monessen, PA"', add
label define city_lbl 4212 `"Monroe, MI"', add
label define city_lbl 4213 `"Monroe, LA"', add
label define city_lbl 4214 `"Monrovia, CA"', add
label define city_lbl 4230 `"Montclair, NJ"', add
label define city_lbl 4250 `"Montgomery, AL"', add
label define city_lbl 4251 `"Morgantown, WV"', add
label define city_lbl 4252 `"Morristown, NJ"', add
label define city_lbl 4253 `"Moundsville, WV"', add
label define city_lbl 4254 `"Mount Arlington, NJ"', add
label define city_lbl 4255 `"Mount Carmel, PA"', add
label define city_lbl 4256 `"Mount Clemens, MI"', add
label define city_lbl 4260 `"Mount Lebanon, PA"', add
label define city_lbl 4270 `"Moreno Valley, CA"', add
label define city_lbl 4290 `"Mount Vernon, NY"', add
label define city_lbl 4291 `"Mount Vernon, IL"', add
label define city_lbl 4310 `"Muncie, IN"', add
label define city_lbl 4311 `"Munhall, PA"', add
label define city_lbl 4312 `"Murphysboro, IL"', add
label define city_lbl 4313 `"Muscatine, IA"', add
label define city_lbl 4330 `"Muskegon, MI"', add
label define city_lbl 4331 `"Muskegon Heights, MI"', add
label define city_lbl 4350 `"Muskogee, OK"', add
label define city_lbl 4351 `"Nanticoke, PA"', add
label define city_lbl 4370 `"Nantucket, MA"', add
label define city_lbl 4390 `"Nashua, NH"', add
label define city_lbl 4410 `"Nashville-Davidson, TN"', add
label define city_lbl 4411 `"Nashville, TN"', add
label define city_lbl 4413 `"Natchez, MS"', add
label define city_lbl 4414 `"Natick, MA"', add
label define city_lbl 4415 `"Naugatuck, CT"', add
label define city_lbl 4416 `"Needham, MA"', add
label define city_lbl 4420 `"Neptune, NJ"', add
label define city_lbl 4430 `"New Albany, IN"', add
label define city_lbl 4450 `"New Bedford, MA"', add
label define city_lbl 4451 `"New Bern, NC"', add
label define city_lbl 4452 `"New Brighton, NY"', add
label define city_lbl 4470 `"New Britain, CT"', add
label define city_lbl 4490 `"New Brunswick, NJ"', add
label define city_lbl 4510 `"New Castle, PA"', add
label define city_lbl 4511 `"New Castle, IN"', add
label define city_lbl 4530 `"New Haven, CT"', add
label define city_lbl 4550 `"New London, CT"', add
label define city_lbl 4570 `"New Orleans, LA"', add
label define city_lbl 4571 `"New Philadelphia, OH"', add
label define city_lbl 4590 `"New Rochelle, NY"', add
label define city_lbl 4610 `"New York, NY"', add
label define city_lbl 4611 `"Brooklyn (only in census years before 1900)"', add
label define city_lbl 4612 `"Williamsburgh, NY"', add
label define city_lbl 4630 `"Newark, NJ"', add
label define city_lbl 4650 `"Newark, OH"', add
label define city_lbl 4670 `"Newburgh, NY"', add
label define city_lbl 4690 `"Newburyport, MA"', add
label define city_lbl 4710 `"Newport, KY"', add
label define city_lbl 4730 `"Newport, RI"', add
label define city_lbl 4750 `"Newport News, VA"', add
label define city_lbl 4770 `"Newton, MA"', add
label define city_lbl 4771 `"Newton, IA"', add
label define city_lbl 4772 `"Newton, KS"', add
label define city_lbl 4790 `"Niagara Falls, NY"', add
label define city_lbl 4791 `"Niles, MI"', add
label define city_lbl 4792 `"Niles, OH"', add
label define city_lbl 4810 `"Norfolk, VA"', add
label define city_lbl 4811 `"Norfolk, NE"', add
label define city_lbl 4820 `"North Las Vegas, NV"', add
label define city_lbl 4830 `"Norristown Borough, PA"', add
label define city_lbl 4831 `"North Adams, MA"', add
label define city_lbl 4832 `"North Attleborough, MA"', add
label define city_lbl 4833 `"North Bennington, VT"', add
label define city_lbl 4834 `"North Braddock, PA"', add
label define city_lbl 4835 `"North Branford, CT"', add
label define city_lbl 4836 `"North Haven, CT"', add
label define city_lbl 4837 `"North Little Rock, AR"', add
label define city_lbl 4838 `"North Platte, NE"', add
label define city_lbl 4839 `"North Providence, RI"', add
label define city_lbl 4840 `"Northampton, MA"', add
label define city_lbl 4841 `"North Tonawanda, NY"', add
label define city_lbl 4842 `"North Yakima, WA"', add
label define city_lbl 4843 `"Northbridge, MA"', add
label define city_lbl 4845 `"North Bergen, NJ"', add
label define city_lbl 4860 `"Norwalk, CA"', add
label define city_lbl 4870 `"Norwalk, CT"', add
label define city_lbl 4890 `"Norwich, CT"', add
label define city_lbl 4900 `"Norwood, OH"', add
label define city_lbl 4901 `"Norwood, MA"', add
label define city_lbl 4902 `"Nutley, NJ"', add
label define city_lbl 4905 `"Oak Park, IL"', add
label define city_lbl 4910 `"Oak Park Village, IL"', add
label define city_lbl 4930 `"Oakland, CA"', add
label define city_lbl 4950 `"Oceanside, CA"', add
label define city_lbl 4970 `"Ogden, UT"', add
label define city_lbl 4971 `"Ogdensburg, NY"', add
label define city_lbl 4972 `"Oil City, PA"', add
label define city_lbl 4990 `"Oklahoma City, OK"', add
label define city_lbl 4991 `"Okmulgee, OK"', add
label define city_lbl 4992 `"Old Bennington, VT"', add
label define city_lbl 4993 `"Old Forge, PA"', add
label define city_lbl 4994 `"Olean, NY"', add
label define city_lbl 4995 `"Olympia, WA"', add
label define city_lbl 4996 `"Olyphant, PA"', add
label define city_lbl 5010 `"Omaha, NE"', add
label define city_lbl 5011 `"Oneida, NY"', add
label define city_lbl 5012 `"Oneonta, NY"', add
label define city_lbl 5030 `"Ontario, CA"', add
label define city_lbl 5040 `"Orange, CA"', add
label define city_lbl 5050 `"Orange, NJ"', add
label define city_lbl 5051 `"Orange, CT"', add
label define city_lbl 5070 `"Orlando, FL"', add
label define city_lbl 5090 `"Oshkosh, WI"', add
label define city_lbl 5091 `"Oskaloosa, IA"', add
label define city_lbl 5092 `"Ossining, NY"', add
label define city_lbl 5110 `"Oswego, NY"', add
label define city_lbl 5111 `"Ottawa, IL"', add
label define city_lbl 5112 `"Ottumwa, IA"', add
label define city_lbl 5113 `"Owensboro, KY"', add
label define city_lbl 5114 `"Owosso, MI"', add
label define city_lbl 5116 `"Painesville, OH"', add
label define city_lbl 5117 `"Palestine, TX"', add
label define city_lbl 5118 `"Palo Alto, CA"', add
label define city_lbl 5119 `"Pampa, TX"', add
label define city_lbl 5121 `"Paris, TX"', add
label define city_lbl 5122 `"Park Ridge, IL"', add
label define city_lbl 5123 `"Parkersburg, WV"', add
label define city_lbl 5124 `"Parma, OH"', add
label define city_lbl 5125 `"Parsons, KS"', add
label define city_lbl 5130 `"Oxnard, CA"', add
label define city_lbl 5140 `"Palmdale, CA"', add
label define city_lbl 5150 `"Pasadena, CA"', add
label define city_lbl 5170 `"Pasadena, TX"', add
label define city_lbl 5180 `"Paducah, KY"', add
label define city_lbl 5190 `"Passaic, NJ"', add
label define city_lbl 5210 `"Paterson, NJ"', add
label define city_lbl 5230 `"Pawtucket, RI"', add
label define city_lbl 5231 `"Peabody, MA"', add
label define city_lbl 5232 `"Peekskill, NY"', add
label define city_lbl 5233 `"Pekin, IL"', add
label define city_lbl 5240 `"Pembroke Pines, FL"', add
label define city_lbl 5250 `"Pensacola, FL"', add
label define city_lbl 5255 `"Pensauken, NJ"', add
label define city_lbl 5269 `"Peoria, AZ"', add
label define city_lbl 5270 `"Peoria, IL"', add
label define city_lbl 5271 `"Peoria Heights, IL"', add
label define city_lbl 5290 `"Perth Amboy, NJ"', add
label define city_lbl 5291 `"Peru, IN"', add
label define city_lbl 5310 `"Petersburg, VA"', add
label define city_lbl 5311 `"Phenix City, AL"', add
label define city_lbl 5330 `"Philadelphia, PA"', add
label define city_lbl 5331 `"Kensington"', add
label define city_lbl 5332 `"Moyamensing"', add
label define city_lbl 5333 `"Northern Liberties"', add
label define city_lbl 5334 `"Southwark"', add
label define city_lbl 5335 `"Spring Garden"', add
label define city_lbl 5341 `"Phillipsburg, NJ"', add
label define city_lbl 5350 `"Phoenix, AZ"', add
label define city_lbl 5351 `"Phoenixville, PA"', add
label define city_lbl 5352 `"Pine Bluff, AR"', add
label define city_lbl 5353 `"Piqua, OH"', add
label define city_lbl 5354 `"Pittsburg, KS"', add
label define city_lbl 5370 `"Pittsburgh, PA"', add
label define city_lbl 5390 `"Pittsfield, MA"', add
label define city_lbl 5391 `"Pittston, PA"', add
label define city_lbl 5409 `"Plains, PA"', add
label define city_lbl 5410 `"Plainfield, NJ"', add
label define city_lbl 5411 `"Plattsburg, NY"', add
label define city_lbl 5412 `"Pleasantville, NJ"', add
label define city_lbl 5413 `"Plymouth, PA"', add
label define city_lbl 5414 `"Plymouth, MA"', add
label define city_lbl 5415 `"Pocatello, ID"', add
label define city_lbl 5430 `"Plano, TX"', add
label define city_lbl 5450 `"Pomona, CA"', add
label define city_lbl 5451 `"Ponca City, OK"', add
label define city_lbl 5460 `"Ponce, PR"', add
label define city_lbl 5470 `"Pontiac, MI"', add
label define city_lbl 5471 `"Port Angeles, WA"', add
label define city_lbl 5480 `"Port Arthur, TX"', add
label define city_lbl 5481 `"Port Chester, NY"', add
label define city_lbl 5490 `"Port Huron, MI"', add
label define city_lbl 5491 `"Port Jervis, NY"', add
label define city_lbl 5500 `"Port St. Lucie, FL"', add
label define city_lbl 5510 `"Portland, ME"', add
label define city_lbl 5511 `"Portland, IL"', add
label define city_lbl 5530 `"Portland, OR"', add
label define city_lbl 5550 `"Portsmouth, NH"', add
label define city_lbl 5570 `"Portsmouth, OH"', add
label define city_lbl 5590 `"Portsmouth, VA"', add
label define city_lbl 5591 `"Pottstown, PA"', add
label define city_lbl 5610 `"Pottsville, PA"', add
label define city_lbl 5630 `"Poughkeepsie, NY"', add
label define city_lbl 5650 `"Providence, RI"', add
label define city_lbl 5660 `"Provo, UT"', add
label define city_lbl 5670 `"Pueblo, CO"', add
label define city_lbl 5671 `"Punxsutawney, PA"', add
label define city_lbl 5690 `"Quincy, IL"', add
label define city_lbl 5710 `"Quincy, MA"', add
label define city_lbl 5730 `"Racine, WI"', add
label define city_lbl 5731 `"Rahway, NJ"', add
label define city_lbl 5750 `"Raleigh, NC"', add
label define city_lbl 5751 `"Ranger, TX"', add
label define city_lbl 5752 `"Rapid City, SD"', add
label define city_lbl 5770 `"Rancho Cucamonga, CA"', add
label define city_lbl 5790 `"Reading, PA"', add
label define city_lbl 5791 `"Red Bank, NJ"', add
label define city_lbl 5792 `"Redlands, CA"', add
label define city_lbl 5810 `"Reno, NV"', add
label define city_lbl 5811 `"Rensselaer, NY"', add
label define city_lbl 5830 `"Revere, MA"', add
label define city_lbl 5850 `"Richmond, IN"', add
label define city_lbl 5870 `"Richmond, VA"', add
label define city_lbl 5871 `"Richmond, CA"', add
label define city_lbl 5872 `"Ridgefield Park, NJ"', add
label define city_lbl 5873 `"Ridgewood, NJ"', add
label define city_lbl 5874 `"River Rouge, MI"', add
label define city_lbl 5890 `"Riverside, CA"', add
label define city_lbl 5910 `"Roanoke, VA"', add
label define city_lbl 5930 `"Rochester, NY"', add
label define city_lbl 5931 `"Rochester, NH"', add
label define city_lbl 5932 `"Rochester, MN"', add
label define city_lbl 5933 `"Rock Hill, SC"', add
label define city_lbl 5950 `"Rock Island, IL"', add
label define city_lbl 5970 `"Rockford, IL"', add
label define city_lbl 5971 `"Rockland, ME"', add
label define city_lbl 5972 `"Rockton, IL"', add
label define city_lbl 5973 `"Rockville Centre, NY"', add
label define city_lbl 5974 `"Rocky Mount, NC"', add
label define city_lbl 5990 `"Rome, NY"', add
label define city_lbl 5991 `"Rome, GA"', add
label define city_lbl 5992 `"Roosevelt, NJ"', add
label define city_lbl 5993 `"Roselle, NJ"', add
label define city_lbl 5994 `"Roswell, NM"', add
label define city_lbl 5995 `"Roseville, CA"', add
label define city_lbl 5996 `"Rondout, NY"', add
label define city_lbl 6010 `"Roxbury, MA"', add
label define city_lbl 6011 `"Royal Oak, MI"', add
label define city_lbl 6012 `"Rumford Falls, ME"', add
label define city_lbl 6013 `"Rutherford, NJ"', add
label define city_lbl 6014 `"Rutland, VT"', add
label define city_lbl 6030 `"Sacramento, CA"', add
label define city_lbl 6050 `"Saginaw, MI"', add
label define city_lbl 6070 `"Saint Joseph, MO"', add
label define city_lbl 6090 `"Saint Louis, MO"', add
label define city_lbl 6110 `"Saint Paul, MN"', add
label define city_lbl 6130 `"Saint Petersburg, FL"', add
label define city_lbl 6150 `"Salem, MA"', add
label define city_lbl 6170 `"Salem, OR"', add
label define city_lbl 6171 `"Salem, OH"', add
label define city_lbl 6172 `"Salina, KS"', add
label define city_lbl 6190 `"Salinas, CA"', add
label define city_lbl 6191 `"Salisbury, NC"', add
label define city_lbl 6192 `"Salisbury, MD"', add
label define city_lbl 6210 `"Salt Lake City, UT"', add
label define city_lbl 6211 `"San Angelo, TX"', add
label define city_lbl 6230 `"San Antonio, TX"', add
label define city_lbl 6231 `"San Benito, TX"', add
label define city_lbl 6250 `"San Bernardino, CA"', add
label define city_lbl 6260 `"San Buenaventura (Ventura), CA"', add
label define city_lbl 6270 `"San Diego, CA"', add
label define city_lbl 6280 `"Sandusky, OH"', add
label define city_lbl 6281 `"Sanford, FL"', add
label define city_lbl 6282 `"Sanford, ME"', add
label define city_lbl 6290 `"San Francisco, CA"', add
label define city_lbl 6300 `"San Juan, PR"', add
label define city_lbl 6310 `"San Jose, CA"', add
label define city_lbl 6311 `"San Leandro, CA"', add
label define city_lbl 6312 `"San Mateo, CA"', add
label define city_lbl 6320 `"Santa Barbara, CA"', add
label define city_lbl 6321 `"Santa Cruz, CA"', add
label define city_lbl 6322 `"Santa Fe, NM"', add
label define city_lbl 6326 `"Sandy Springs, GA"', add
label define city_lbl 6330 `"Santa Ana, CA"', add
label define city_lbl 6335 `"Santa Clara, CA"', add
label define city_lbl 6340 `"Santa Clarita, CA"', add
label define city_lbl 6350 `"Santa Rosa, CA"', add
label define city_lbl 6351 `"Sapulpa, OK"', add
label define city_lbl 6352 `"Saratoga Springs, NY"', add
label define city_lbl 6353 `"Saugus, MA"', add
label define city_lbl 6354 `"Sault Ste. Marie, MI"', add
label define city_lbl 6360 `"Santa Monica, CA"', add
label define city_lbl 6370 `"Savannah, GA"', add
label define city_lbl 6390 `"Schenectedy, NY"', add
label define city_lbl 6410 `"Scranton, PA"', add
label define city_lbl 6430 `"Seattle, WA"', add
label define city_lbl 6431 `"Sedalia, MO"', add
label define city_lbl 6432 `"Selma, AL"', add
label define city_lbl 6433 `"Seminole, OK"', add
label define city_lbl 6434 `"Shaker Heights, OH"', add
label define city_lbl 6435 `"Shamokin, PA"', add
label define city_lbl 6437 `"Sharpsville, PA"', add
label define city_lbl 6438 `"Shawnee, OK"', add
label define city_lbl 6440 `"Sharon, PA"', add
label define city_lbl 6450 `"Sheboygan, WI"', add
label define city_lbl 6451 `"Shelby, NC"', add
label define city_lbl 6452 `"Shelbyville, IN"', add
label define city_lbl 6453 `"Shelton, CT"', add
label define city_lbl 6470 `"Shenandoah Borough, PA"', add
label define city_lbl 6471 `"Sherman, TX"', add
label define city_lbl 6472 `"Shorewood, WI"', add
label define city_lbl 6490 `"Shreveport, LA"', add
label define city_lbl 6500 `"Simi Valley, CA"', add
label define city_lbl 6510 `"Sioux City, IA"', add
label define city_lbl 6530 `"Sioux Falls, SD"', add
label define city_lbl 6550 `"Smithfield, RI (1850)"', add
label define city_lbl 6570 `"Somerville, MA"', add
label define city_lbl 6590 `"South Bend, IN"', add
label define city_lbl 6591 `"South Bethlehem, PA"', add
label define city_lbl 6592 `"South Boise, ID"', add
label define city_lbl 6593 `"South Gate, CA"', add
label define city_lbl 6594 `"South Milwaukee, WI"', add
label define city_lbl 6595 `"South Norwalk, CT"', add
label define city_lbl 6610 `"South Omaha, NE"', add
label define city_lbl 6611 `"South Orange, NJ"', add
label define city_lbl 6612 `"South Pasadena, CA"', add
label define city_lbl 6613 `"South Pittsburgh, PA"', add
label define city_lbl 6614 `"South Portland, ME"', add
label define city_lbl 6615 `"South River, NJ"', add
label define city_lbl 6616 `"South St. Paul, MN"', add
label define city_lbl 6617 `"Southbridge, MA"', add
label define city_lbl 6620 `"Spartanburg, SC"', add
label define city_lbl 6630 `"Spokane, WA"', add
label define city_lbl 6640 `"Spring Valley, NV"', add
label define city_lbl 6650 `"Springfield, IL"', add
label define city_lbl 6670 `"Springfield, MA"', add
label define city_lbl 6690 `"Springfield, MO"', add
label define city_lbl 6691 `"St. Augustine, FL"', add
label define city_lbl 6692 `"St. Charles, MO"', add
label define city_lbl 6693 `"St. Cloud, MN"', add
label define city_lbl 6710 `"Springfield, OH"', add
label define city_lbl 6730 `"Stamford, CT"', add
label define city_lbl 6731 `"Statesville, NC"', add
label define city_lbl 6732 `"Staunton, VA"', add
label define city_lbl 6733 `"Steelton, PA"', add
label define city_lbl 6734 `"Sterling, IL"', add
label define city_lbl 6750 `"Sterling Heights, MI"', add
label define city_lbl 6770 `"Steubenville, OH"', add
label define city_lbl 6771 `"Stevens Point, WI"', add
label define city_lbl 6772 `"Stillwater, MN"', add
label define city_lbl 6789 `"Stowe, PA"', add
label define city_lbl 6790 `"Stockton, CA"', add
label define city_lbl 6791 `"Stoneham, MA"', add
label define city_lbl 6792 `"Stonington, CT"', add
label define city_lbl 6793 `"Stratford, CT"', add
label define city_lbl 6794 `"Streator, IL"', add
label define city_lbl 6795 `"Struthers, OH"', add
label define city_lbl 6796 `"Suffolk, VA"', add
label define city_lbl 6797 `"Summit, NJ"', add
label define city_lbl 6798 `"Sumter, SC"', add
label define city_lbl 6799 `"Sunbury, PA"', add
label define city_lbl 6810 `"Sunnyvale, CA"', add
label define city_lbl 6830 `"Superior, WI"', add
label define city_lbl 6831 `"Swampscott, MA"', add
label define city_lbl 6832 `"Sweetwater, TX"', add
label define city_lbl 6833 `"Swissvale, PA"', add
label define city_lbl 6850 `"Syracuse, NY"', add
label define city_lbl 6870 `"Tacoma, WA"', add
label define city_lbl 6871 `"Tallahassee, FL"', add
label define city_lbl 6872 `"Tamaqua, PA"', add
label define city_lbl 6890 `"Tampa, FL"', add
label define city_lbl 6910 `"Taunton, MA"', add
label define city_lbl 6911 `"Taylor, PA"', add
label define city_lbl 6912 `"Temple, TX"', add
label define city_lbl 6913 `"Teaneck, NJ"', add
label define city_lbl 6930 `"Tempe, AZ"', add
label define city_lbl 6950 `"Terre Haute, IN"', add
label define city_lbl 6951 `"Texarkana, TX/AR"', add
label define city_lbl 6952 `"Thomasville, GA"', add
label define city_lbl 6953 `"Thomasville, NC"', add
label define city_lbl 6954 `"Tiffin, OH"', add
label define city_lbl 6960 `"Thousand Oaks, CA"', add
label define city_lbl 6970 `"Toledo, OH"', add
label define city_lbl 6971 `"Tonawanda, NY"', add
label define city_lbl 6990 `"Topeka, KS"', add
label define city_lbl 6991 `"Torrington, CT"', add
label define city_lbl 6992 `"Traverse City, MI"', add
label define city_lbl 7000 `"Torrance, CA"', add
label define city_lbl 7010 `"Trenton, NJ"', add
label define city_lbl 7011 `"Trinidad, CO"', add
label define city_lbl 7030 `"Troy, NY"', add
label define city_lbl 7050 `"Tucson, AZ"', add
label define city_lbl 7070 `"Tulsa, OK"', add
label define city_lbl 7071 `"Turtle Creek, PA"', add
label define city_lbl 7072 `"Tuscaloosa, AL"', add
label define city_lbl 7073 `"Two Rivers, WI"', add
label define city_lbl 7074 `"Tyler, TX"', add
label define city_lbl 7079 `"Union, NJ"', add
label define city_lbl 7080 `"Union City, NJ"', add
label define city_lbl 7081 `"Uniontown, PA"', add
label define city_lbl 7082 `"University City, MO"', add
label define city_lbl 7083 `"Urbana, IL"', add
label define city_lbl 7084 `"Upper Darby, PA"', add
label define city_lbl 7090 `"Utica, NY"', add
label define city_lbl 7091 `"Valdosta, GA"', add
label define city_lbl 7093 `"Valley Stream, NY"', add
label define city_lbl 7100 `"Vancouver, WA"', add
label define city_lbl 7110 `"Vallejo, CA"', add
label define city_lbl 7111 `"Vandergrift, PA"', add
label define city_lbl 7112 `"Venice, CA"', add
label define city_lbl 7120 `"Vicksburg, MS"', add
label define city_lbl 7121 `"Vincennes, IN"', add
label define city_lbl 7122 `"Virginia, MN"', add
label define city_lbl 7123 `"Virginia City, NV"', add
label define city_lbl 7130 `"Virginia Beach, VA"', add
label define city_lbl 7140 `"Visalia, CA"', add
label define city_lbl 7150 `"Waco, TX"', add
label define city_lbl 7151 `"Wakefield, MA"', add
label define city_lbl 7152 `"Walla Walla, WA"', add
label define city_lbl 7153 `"Wallingford, CT"', add
label define city_lbl 7170 `"Waltham, MA"', add
label define city_lbl 7180 `"Warren, MI"', add
label define city_lbl 7190 `"Warren, OH"', add
label define city_lbl 7191 `"Warren, PA"', add
label define city_lbl 7210 `"Warwick Town, RI"', add
label define city_lbl 7230 `"Washington, DC"', add
label define city_lbl 7231 `"Georgetown, DC"', add
label define city_lbl 7241 `"Washington, PA"', add
label define city_lbl 7242 `"Washington, VA"', add
label define city_lbl 7250 `"Waterbury, CT"', add
label define city_lbl 7270 `"Waterloo, IA"', add
label define city_lbl 7290 `"Waterloo, NY"', add
label define city_lbl 7310 `"Watertown, NY"', add
label define city_lbl 7311 `"Watertown, WI"', add
label define city_lbl 7312 `"Watertown, SD"', add
label define city_lbl 7313 `"Watertown, MA"', add
label define city_lbl 7314 `"Waterville, ME"', add
label define city_lbl 7315 `"Watervliet, NY"', add
label define city_lbl 7316 `"Waukegan, IL"', add
label define city_lbl 7317 `"Waukesha, WI"', add
label define city_lbl 7318 `"Wausau, WI"', add
label define city_lbl 7319 `"Wauwatosa, WI"', add
label define city_lbl 7320 `"West Covina, CA"', add
label define city_lbl 7321 `"Waycross, GA"', add
label define city_lbl 7322 `"Waynesboro, PA"', add
label define city_lbl 7323 `"Webb City, MO"', add
label define city_lbl 7324 `"Webster Groves, MO"', add
label define city_lbl 7325 `"Webster, MA"', add
label define city_lbl 7326 `"Wellesley, MA"', add
label define city_lbl 7327 `"Wenatchee, WA"', add
label define city_lbl 7328 `"Weehawken, NJ"', add
label define city_lbl 7329 `"West Bay City, MI"', add
label define city_lbl 7330 `"West Hoboken, NJ"', add
label define city_lbl 7331 `"West Bethlehem, PA"', add
label define city_lbl 7332 `"West Chester, PA"', add
label define city_lbl 7333 `"West Frankfort, IL"', add
label define city_lbl 7334 `"West Hartford, CT"', add
label define city_lbl 7335 `"West Haven, CT"', add
label define city_lbl 7340 `"West Allis, WI"', add
label define city_lbl 7350 `"West New York, NJ"', add
label define city_lbl 7351 `"West Orange, NJ"', add
label define city_lbl 7352 `"West Palm Beach, FL"', add
label define city_lbl 7353 `"West Springfield, MA"', add
label define city_lbl 7360 `"West Valley City, UT"', add
label define city_lbl 7370 `"West Troy, NY"', add
label define city_lbl 7371 `"West Warwick, RI"', add
label define city_lbl 7372 `"Westbrook, ME"', add
label define city_lbl 7373 `"Westerly, RI"', add
label define city_lbl 7374 `"Westfield, MA"', add
label define city_lbl 7375 `"Westfield, NJ"', add
label define city_lbl 7376 `"Wewoka, OK"', add
label define city_lbl 7377 `"Weymouth, MA"', add
label define city_lbl 7390 `"Wheeling, WV"', add
label define city_lbl 7400 `"White Plains, NY"', add
label define city_lbl 7401 `"Whiting, IN"', add
label define city_lbl 7402 `"Whittier, CA"', add
label define city_lbl 7410 `"Wichita, KS"', add
label define city_lbl 7430 `"Wichita Falls, TX"', add
label define city_lbl 7450 `"Wilkes-Barre, PA"', add
label define city_lbl 7460 `"Wilkinsburg, PA"', add
label define city_lbl 7470 `"Williamsport, PA"', add
label define city_lbl 7471 `"Willimantic, CT"', add
label define city_lbl 7472 `"Wilmette, IL"', add
label define city_lbl 7490 `"Wilmington, DE"', add
label define city_lbl 7510 `"Wilmington, NC"', add
label define city_lbl 7511 `"Wilson, NC"', add
label define city_lbl 7512 `"Winchester, VA"', add
label define city_lbl 7513 `"Winchester, MA"', add
label define city_lbl 7514 `"Windham, CT"', add
label define city_lbl 7515 `"Winnetka, IL"', add
label define city_lbl 7516 `"Winona, MN"', add
label define city_lbl 7530 `"Winston-Salem, NC"', add
label define city_lbl 7531 `"Winthrop, MA"', add
label define city_lbl 7532 `"Woburn, MA"', add
label define city_lbl 7533 `"Woodlawn, PA"', add
label define city_lbl 7534 `"Woodmont, CT"', add
label define city_lbl 7535 `"Woodbridge, NJ"', add
label define city_lbl 7550 `"Woonsocket, RI"', add
label define city_lbl 7551 `"Wooster, OH"', add
label define city_lbl 7570 `"Worcester, MA"', add
label define city_lbl 7571 `"Wyandotte, MI"', add
label define city_lbl 7572 `"Xenia, OH"', add
label define city_lbl 7573 `"Yakima, WA"', add
label define city_lbl 7590 `"Yonkers, NY"', add
label define city_lbl 7610 `"York, PA"', add
label define city_lbl 7630 `"Youngstown, OH"', add
label define city_lbl 7631 `"Ypsilanti, MI"', add
label define city_lbl 7650 `"Zanesville, OH"', add
label values city city_lbl

label define gq_lbl 0 `"Vacant unit"'
label define gq_lbl 1 `"Households under 1970 definition"', add
label define gq_lbl 2 `"Additional households under 1990 definition"', add
label define gq_lbl 3 `"Group quarters--Institutions"', add
label define gq_lbl 4 `"Other group quarters"', add
label define gq_lbl 5 `"Additional households under 2000 definition"', add
label define gq_lbl 6 `"Fragment"', add
label values gq gq_lbl

label define gqtype_lbl 0 `"NA (non-group quarters households)"'
label define gqtype_lbl 1 `"Institution (1990, 2000, ACS/PRCS)"', add
label define gqtype_lbl 2 `"Correctional institutions"', add
label define gqtype_lbl 3 `"Mental institutions"', add
label define gqtype_lbl 4 `"Institutions for the elderly, handicapped, and poor"', add
label define gqtype_lbl 5 `"Non-institutional GQ"', add
label define gqtype_lbl 6 `"Military"', add
label define gqtype_lbl 7 `"College dormitory"', add
label define gqtype_lbl 8 `"Rooming house"', add
label define gqtype_lbl 9 `"Other non-institutional GQ and unknown"', add
label values gqtype gqtype_lbl

label define gqtyped_lbl 000 `"NA (non-group quarters households)"'
label define gqtyped_lbl 010 `"Family group, someone related to head"', add
label define gqtyped_lbl 020 `"Unrelated individuals, no one related to head"', add
label define gqtyped_lbl 100 `"Institution (1990, 2000, ACS/PRCS)"', add
label define gqtyped_lbl 200 `"Correctional institution"', add
label define gqtyped_lbl 210 `"Federal/state correctional"', add
label define gqtyped_lbl 211 `"Prison"', add
label define gqtyped_lbl 212 `"Penitentiary"', add
label define gqtyped_lbl 213 `"Military prison"', add
label define gqtyped_lbl 220 `"Local correctional"', add
label define gqtyped_lbl 221 `"Jail"', add
label define gqtyped_lbl 230 `"School juvenile delinquents"', add
label define gqtyped_lbl 240 `"Reformatory"', add
label define gqtyped_lbl 250 `"Camp or chain gang"', add
label define gqtyped_lbl 260 `"House of correction"', add
label define gqtyped_lbl 300 `"Mental institutions"', add
label define gqtyped_lbl 400 `"Institutions for the elderly, handicapped, and poor"', add
label define gqtyped_lbl 410 `"Homes for elderly"', add
label define gqtyped_lbl 411 `"Aged, dependent home"', add
label define gqtyped_lbl 412 `"Nursing/convalescent home"', add
label define gqtyped_lbl 413 `"Old soldiers' home"', add
label define gqtyped_lbl 420 `"Other Instits (Not Aged)"', add
label define gqtyped_lbl 421 `"Other Institution nec"', add
label define gqtyped_lbl 430 `"Homes neglected/depend children"', add
label define gqtyped_lbl 431 `"Orphan school"', add
label define gqtyped_lbl 432 `"Orphans' home, asylum"', add
label define gqtyped_lbl 440 `"Other instits for children"', add
label define gqtyped_lbl 441 `"Children's home, asylum"', add
label define gqtyped_lbl 450 `"Homes physically handicapped"', add
label define gqtyped_lbl 451 `"Deaf, blind school"', add
label define gqtyped_lbl 452 `"Deaf, blind, epilepsy"', add
label define gqtyped_lbl 460 `"Mentally handicapped home"', add
label define gqtyped_lbl 461 `"School for feeblemind"', add
label define gqtyped_lbl 470 `"TB and chronic disease hospital"', add
label define gqtyped_lbl 471 `"Chronic hospitals"', add
label define gqtyped_lbl 472 `"Sanatoria"', add
label define gqtyped_lbl 480 `"Poor houses and farms"', add
label define gqtyped_lbl 481 `"Poor house, almshouse"', add
label define gqtyped_lbl 482 `"Poor farm, workhouse"', add
label define gqtyped_lbl 491 `"Maternity homes for unmarried mothers"', add
label define gqtyped_lbl 492 `"Homes for widows, single, fallen women"', add
label define gqtyped_lbl 493 `"Detention homes"', add
label define gqtyped_lbl 494 `"Misc asylums"', add
label define gqtyped_lbl 495 `"Home, other dependent"', add
label define gqtyped_lbl 496 `"Institution combination or unknown"', add
label define gqtyped_lbl 500 `"Non-institutional group quarters"', add
label define gqtyped_lbl 501 `"Family formerly in institutional group quarters"', add
label define gqtyped_lbl 502 `"Unrelated individual residing with family formerly in institutional group quarters"', add
label define gqtyped_lbl 600 `"Military"', add
label define gqtyped_lbl 601 `"U.S. army installation"', add
label define gqtyped_lbl 602 `"Navy, marine installation"', add
label define gqtyped_lbl 603 `"Navy ships"', add
label define gqtyped_lbl 604 `"Air service"', add
label define gqtyped_lbl 700 `"College dormitory"', add
label define gqtyped_lbl 701 `"Military service academies"', add
label define gqtyped_lbl 800 `"Rooming house"', add
label define gqtyped_lbl 801 `"Hotel"', add
label define gqtyped_lbl 802 `"House, lodging apartments"', add
label define gqtyped_lbl 803 `"YMCA, YWCA"', add
label define gqtyped_lbl 804 `"Club"', add
label define gqtyped_lbl 900 `"Other Non-Instit GQ"', add
label define gqtyped_lbl 901 `"Other Non-Instit GQ"', add
label define gqtyped_lbl 910 `"Schools"', add
label define gqtyped_lbl 911 `"Boarding schools"', add
label define gqtyped_lbl 912 `"Academy, institute"', add
label define gqtyped_lbl 913 `"Industrial training"', add
label define gqtyped_lbl 914 `"Indian school"', add
label define gqtyped_lbl 920 `"Hospitals"', add
label define gqtyped_lbl 921 `"Hospital, charity"', add
label define gqtyped_lbl 922 `"Infirmary"', add
label define gqtyped_lbl 923 `"Maternity hospital"', add
label define gqtyped_lbl 924 `"Children's hospital"', add
label define gqtyped_lbl 931 `"Church, Abbey"', add
label define gqtyped_lbl 932 `"Convent"', add
label define gqtyped_lbl 933 `"Monastery"', add
label define gqtyped_lbl 934 `"Mission"', add
label define gqtyped_lbl 935 `"Seminary"', add
label define gqtyped_lbl 936 `"Religious commune"', add
label define gqtyped_lbl 937 `"Other religious"', add
label define gqtyped_lbl 940 `"Work sites"', add
label define gqtyped_lbl 941 `"Construction, except rr"', add
label define gqtyped_lbl 942 `"Lumber"', add
label define gqtyped_lbl 943 `"Mining"', add
label define gqtyped_lbl 944 `"Railroad"', add
label define gqtyped_lbl 945 `"Farms, ranches"', add
label define gqtyped_lbl 946 `"Ships, boats"', add
label define gqtyped_lbl 947 `"Other industrial"', add
label define gqtyped_lbl 948 `"Other worksites"', add
label define gqtyped_lbl 950 `"Nurses home, dorm"', add
label define gqtyped_lbl 955 `"Passenger ships"', add
label define gqtyped_lbl 960 `"Other group quarters"', add
label define gqtyped_lbl 997 `"Unknown"', add
label define gqtyped_lbl 999 `"Fragment (boarders and lodgers, 1900)"', add
label values gqtyped gqtyped_lbl

label define ownershp_lbl 0 `"N/A"'
label define ownershp_lbl 1 `"Owned or being bought (loan)"', add
label define ownershp_lbl 2 `"Rented"', add
label values ownershp ownershp_lbl

label define ownershpd_lbl 00 `"N/A"'
label define ownershpd_lbl 10 `"Owned or being bought"', add
label define ownershpd_lbl 11 `"Check mark (owns?)"', add
label define ownershpd_lbl 12 `"Owned free and clear"', add
label define ownershpd_lbl 13 `"Owned with mortgage or loan"', add
label define ownershpd_lbl 20 `"Rented"', add
label define ownershpd_lbl 21 `"No cash rent"', add
label define ownershpd_lbl 22 `"With cash rent"', add
label values ownershpd ownershpd_lbl

label define rent_lbl 0000 `"N/A"'
label define rent_lbl 0001 `"No cash rent (1980-1990)"', add
label define rent_lbl 0015 `"Less than $30 (1980 Puerto Rico Samples)"', add
label define rent_lbl 0025 `"$1-50"', add
label define rent_lbl 0010 `"$1-19"', add
label define rent_lbl 0002 `"0002"', add
label define rent_lbl 0003 `"0003"', add
label define rent_lbl 0004 `"0004"', add
label define rent_lbl 0005 `"0005"', add
label define rent_lbl 0006 `"0006"', add
label define rent_lbl 0007 `"0007"', add
label define rent_lbl 0008 `"0008"', add
label define rent_lbl 0009 `"0009"', add
label define rent_lbl 0011 `"0011"', add
label define rent_lbl 0012 `"0012"', add
label define rent_lbl 0013 `"0013"', add
label define rent_lbl 0014 `"0014"', add
label define rent_lbl 0016 `"0016"', add
label define rent_lbl 0017 `"0017"', add
label define rent_lbl 0018 `"0018"', add
label define rent_lbl 0019 `"0019"', add
label define rent_lbl 0020 `"0020"', add
label define rent_lbl 0021 `"0021"', add
label define rent_lbl 0022 `"0022"', add
label define rent_lbl 0023 `"0023"', add
label define rent_lbl 0024 `"0024"', add
label define rent_lbl 0026 `"0026"', add
label define rent_lbl 0027 `"0027"', add
label define rent_lbl 0028 `"0028"', add
label define rent_lbl 0029 `"0029"', add
label define rent_lbl 0035 `"$30-39"', add
label define rent_lbl 0030 `"0030"', add
label define rent_lbl 0031 `"0031"', add
label define rent_lbl 0032 `"0032"', add
label define rent_lbl 0033 `"0033"', add
label define rent_lbl 0034 `"0034"', add
label define rent_lbl 0036 `"0036"', add
label define rent_lbl 0037 `"0037"', add
label define rent_lbl 0038 `"0038"', add
label define rent_lbl 0039 `"0039"', add
label define rent_lbl 0045 `"$40-49"', add
label define rent_lbl 0040 `"0040"', add
label define rent_lbl 0041 `"0041"', add
label define rent_lbl 0042 `"0042"', add
label define rent_lbl 0043 `"0043"', add
label define rent_lbl 0044 `"0044"', add
label define rent_lbl 0046 `"0046"', add
label define rent_lbl 0047 `"0047"', add
label define rent_lbl 0048 `"0048"', add
label define rent_lbl 0049 `"0049"', add
label define rent_lbl 0055 `"$50-59"', add
label define rent_lbl 0050 `"0050"', add
label define rent_lbl 0051 `"0051"', add
label define rent_lbl 0052 `"0052"', add
label define rent_lbl 0053 `"0053"', add
label define rent_lbl 0054 `"0054"', add
label define rent_lbl 0056 `"0056"', add
label define rent_lbl 0057 `"0057"', add
label define rent_lbl 0058 `"0058"', add
label define rent_lbl 0059 `"0059"', add
label define rent_lbl 0065 `"$60-69"', add
label define rent_lbl 0060 `"0060"', add
label define rent_lbl 0061 `"0061"', add
label define rent_lbl 0062 `"0062"', add
label define rent_lbl 0063 `"0063"', add
label define rent_lbl 0064 `"0064"', add
label define rent_lbl 0066 `"0066"', add
label define rent_lbl 0067 `"0067"', add
label define rent_lbl 0068 `"0068"', add
label define rent_lbl 0069 `"0069"', add
label define rent_lbl 0075 `"$70-79"', add
label define rent_lbl 0070 `"0070"', add
label define rent_lbl 0071 `"0071"', add
label define rent_lbl 0072 `"0072"', add
label define rent_lbl 0073 `"0073"', add
label define rent_lbl 0074 `"0074"', add
label define rent_lbl 0076 `"0076"', add
label define rent_lbl 0077 `"0077"', add
label define rent_lbl 0078 `"0078"', add
label define rent_lbl 0079 `"0079"', add
label define rent_lbl 0085 `"$80-89"', add
label define rent_lbl 0090 `"$80-99 (1960 1%)"', add
label define rent_lbl 0080 `"0080"', add
label define rent_lbl 0081 `"0081"', add
label define rent_lbl 0082 `"0082"', add
label define rent_lbl 0083 `"0083"', add
label define rent_lbl 0084 `"0084"', add
label define rent_lbl 0086 `"0086"', add
label define rent_lbl 0087 `"0087"', add
label define rent_lbl 0088 `"0088"', add
label define rent_lbl 0089 `"0089"', add
label define rent_lbl 0091 `"0091"', add
label define rent_lbl 0092 `"0092"', add
label define rent_lbl 0093 `"0093"', add
label define rent_lbl 0094 `"0094"', add
label define rent_lbl 0095 `"0095"', add
label define rent_lbl 0096 `"0096"', add
label define rent_lbl 0097 `"0097"', add
label define rent_lbl 0098 `"0098"', add
label define rent_lbl 0099 `"0099"', add
label define rent_lbl 0110 `"$100-119 (1960 1%)"', add
label define rent_lbl 0100 `"0100"', add
label define rent_lbl 0101 `"0101"', add
label define rent_lbl 0102 `"0102"', add
label define rent_lbl 0103 `"0103"', add
label define rent_lbl 0104 `"0104"', add
label define rent_lbl 0105 `"0105"', add
label define rent_lbl 0106 `"0106"', add
label define rent_lbl 0107 `"0107"', add
label define rent_lbl 0108 `"0108"', add
label define rent_lbl 0109 `"0109"', add
label define rent_lbl 0115 `"$110-119"', add
label define rent_lbl 0125 `"$120-129"', add
label define rent_lbl 0135 `"$120-149 (1960 1%)"', add
label define rent_lbl 0145 `"$140-149"', add
label define rent_lbl 0155 `"$150-159"', add
label define rent_lbl 0165 `"$160-169"', add
label define rent_lbl 0175 `"$150-199 (1960 1%)"', add
label define rent_lbl 0185 `"$180-189"', add
label define rent_lbl 0195 `"$190-199"', add
label define rent_lbl 0212 `"$200-224"', add
label define rent_lbl 0237 `"$225-249"', add
label define rent_lbl 0275 `"$250-299 (Puerto Rico)"', add
label define rent_lbl 0262 `"$250-274"', add
label define rent_lbl 0287 `"$275-299"', add
label define rent_lbl 0325 `"$300-349"', add
label define rent_lbl 0375 `"$350-399"', add
label define rent_lbl 0450 `"$400-499  ($400+ Puerto Rico)"', add
label define rent_lbl 0500 `"$500+"', add
label define rent_lbl 0200 `"$200+ (1960 1%)"', add
label define rent_lbl 0112 `"$100-124"', add
label define rent_lbl 0137 `"$125-149"', add
label define rent_lbl 0162 `"$150-174"', add
label define rent_lbl 0187 `"$175-199"', add
label define rent_lbl 0282 `"$275-299"', add
label define rent_lbl 0312 `"$300-324"', add
label define rent_lbl 0337 `"$325-349"', add
label define rent_lbl 0362 `"$350-374"', add
label define rent_lbl 0387 `"$375-399"', add
label define rent_lbl 0412 `"$400-424"', add
label define rent_lbl 0437 `"$425-449"', add
label define rent_lbl 0462 `"$450-474"', add
label define rent_lbl 0487 `"$475-499"', add
label define rent_lbl 0525 `"$500-549 (Puerto Rico)"', add
label define rent_lbl 0512 `"$500-524"', add
label define rent_lbl 0537 `"$525-549"', add
label define rent_lbl 0575 `"$550-599"', add
label define rent_lbl 0625 `"$600-649"', add
label define rent_lbl 0675 `"$650-699"', add
label define rent_lbl 0725 `"$700-749"', add
label define rent_lbl 0875 `"$750-999"', add
label define rent_lbl 1000 `"$1,000+"', add
label define rent_lbl 8888 `"1960s cases to be allocated"', add
label define rent_lbl 9997 `"9997"', add
label define rent_lbl 9998 `"9998"', add
label define rent_lbl 9999 `"No cash rent (1940)"', add
label define rent_lbl -001 `"-001"', add
label values rent rent_lbl

label define valueh_lbl 0000000 `"$0 (1940)"'
label define valueh_lbl 0000250 `"Less than $500"', add
label define valueh_lbl 0000500 `"Less than $999"', add
label define valueh_lbl 0001000 `"Less than $2,000"', add
label define valueh_lbl 0001500 `"$2,000-$1,999"', add
label define valueh_lbl 0002500 `"Less than $5,000"', add
label define valueh_lbl 0003500 `"$3,000-$3,999"', add
label define valueh_lbl 0004000 `"$3,000-$4,999"', add
label define valueh_lbl 0004500 `"$4,000-$4,999"', add
label define valueh_lbl 0005000 `"Less than $10,000"', add
label define valueh_lbl 0006250 `"$5,000 - 7,499"', add
label define valueh_lbl 0008750 `"$7,500 - 9,999"', add
label define valueh_lbl 0012500 `"$10,000 - 14,999"', add
label define valueh_lbl 0011250 `"$10,000 - 12,499"', add
label define valueh_lbl 0013750 `"$12,500 - 14,999"', add
label define valueh_lbl 0017500 `"$15,000 - 19,999"', add
label define valueh_lbl 0016250 `"$15,000 - 17,499"', add
label define valueh_lbl 0018750 `"$17,500 - 19,999"', add
label define valueh_lbl 0025000 `"$20,000-$29,999"', add
label define valueh_lbl 0022500 `"$20,000 - 24,999"', add
label define valueh_lbl 0021250 `"$20,000 - 22,499"', add
label define valueh_lbl 0023750 `"$22,500 - 24,999"', add
label define valueh_lbl 0030000 `"$25,000 - 34,999"', add
label define valueh_lbl 0026250 `"$25,000 - 27,499"', add
label define valueh_lbl 0027500 `"$25,000 - 29,999"', add
label define valueh_lbl 0028750 `"$27,500 - 29,999"', add
label define valueh_lbl 0032500 `"$30,000 - 34,999"', add
label define valueh_lbl 0031250 `"$30,000-$32,499"', add
label define valueh_lbl 0033750 `"$32,500-$34,999"', add
label define valueh_lbl 0035000 `"$35,000+"', add
label define valueh_lbl 0042500 `"$35,000 - 49,999"', add
label define valueh_lbl 0037500 `"$35,000 - 39,999"', add
label define valueh_lbl 0036250 `"$35,000-$37,499"', add
label define valueh_lbl 0038750 `"$37,500-$39,999"', add
label define valueh_lbl 0045000 `"$40,000 - 49,999"', add
label define valueh_lbl 0042499 `"$40,000 - 44,999"', add
label define valueh_lbl 0047500 `"$45,000 - 49,999"', add
label define valueh_lbl 0050000 `"$50,000+"', add
label define valueh_lbl 0055000 `"$50,000 - 59,999"', add
label define valueh_lbl 0052500 `"$50,000 - 54,999"', add
label define valueh_lbl 0057500 `"$55,000 - 59,999"', add
label define valueh_lbl 0065000 `"$60,000 - 69,999"', add
label define valueh_lbl 0062500 `"$60,000 - 64,999"', add
label define valueh_lbl 0067500 `"$65,000 - 69,999"', add
label define valueh_lbl 0075000 `"$70,000 - 79,999"', add
label define valueh_lbl 0072500 `"$70,000 - 74,999"', add
label define valueh_lbl 0077500 `"$75,000 - 79,999"', add
label define valueh_lbl 0087500 `"$75,000-$99,999"', add
label define valueh_lbl 0085000 `"$80,000 - 89,999"', add
label define valueh_lbl 0095000 `"$90,000 - 99,999"', add
label define valueh_lbl 0100000 `"$100,000+"', add
label define valueh_lbl 0112500 `"$100,000 - 124,999"', add
label define valueh_lbl 0137500 `"$125,000 - 149,999"', add
label define valueh_lbl 0175000 `"$150,000 - 199,999"', add
label define valueh_lbl 0162500 `"$150,000 - 174,999"', add
label define valueh_lbl 0187500 `"$175,000 - 199,999"', add
label define valueh_lbl 0200000 `"$200,000+"', add
label define valueh_lbl 0225000 `"$200,000 - 249,999"', add
label define valueh_lbl 0275000 `"$250,000 - 299,999"', add
label define valueh_lbl 0350000 `"$300,000 - 399,999"', add
label define valueh_lbl 0400000 `"$400,000+"', add
label define valueh_lbl 0450000 `"$400,000 - 499,999"', add
label define valueh_lbl 0625000 `"$500,000 - 749,999"', add
label define valueh_lbl 0875000 `"$750,000 - 999,999"', add
label define valueh_lbl 1000000 `"$1,000,000+"', add
label define valueh_lbl 9999998 `"Missing"', add
label define valueh_lbl 9999999 `"N/A"', add
label values valueh valueh_lbl

label define vacancy_lbl 0 `"N/A"'
label define vacancy_lbl 1 `"For rent or sale"', add
label define vacancy_lbl 2 `"For sale only"', add
label define vacancy_lbl 3 `"Rented or sold but not (yet) occupied"', add
label define vacancy_lbl 4 `"For seasonal, recreational or other occasional use"', add
label define vacancy_lbl 5 `"For occasional use"', add
label define vacancy_lbl 6 `"For seasonal use"', add
label define vacancy_lbl 7 `"For migrant farm workers"', add
label define vacancy_lbl 8 `"For seasonal use or migratory"', add
label define vacancy_lbl 9 `"Other vacant"', add
label values vacancy vacancy_lbl

label define relate_lbl 01 `"Head/Householder"'
label define relate_lbl 02 `"Spouse"', add
label define relate_lbl 03 `"Child"', add
label define relate_lbl 04 `"Child-in-law"', add
label define relate_lbl 05 `"Parent"', add
label define relate_lbl 06 `"Parent-in-Law"', add
label define relate_lbl 07 `"Sibling"', add
label define relate_lbl 08 `"Sibling-in-Law"', add
label define relate_lbl 09 `"Grandchild"', add
label define relate_lbl 10 `"Other relatives"', add
label define relate_lbl 11 `"Partner, friend, visitor"', add
label define relate_lbl 12 `"Other non-relatives"', add
label define relate_lbl 13 `"Institutional inmates"', add
label values relate relate_lbl

label define related_lbl 0101 `"Head/Householder"'
label define related_lbl 0201 `"Spouse"', add
label define related_lbl 0202 `"2nd/3rd Wife (Polygamous)"', add
label define related_lbl 0301 `"Child"', add
label define related_lbl 0302 `"Adopted Child"', add
label define related_lbl 0303 `"Stepchild"', add
label define related_lbl 0304 `"Adopted, n.s."', add
label define related_lbl 0401 `"Child-in-law"', add
label define related_lbl 0402 `"Step Child-in-law"', add
label define related_lbl 0501 `"Parent"', add
label define related_lbl 0502 `"Stepparent"', add
label define related_lbl 0601 `"Parent-in-Law"', add
label define related_lbl 0602 `"Stepparent-in-law"', add
label define related_lbl 0701 `"Sibling"', add
label define related_lbl 0702 `"Step/Half/Adopted Sibling"', add
label define related_lbl 0801 `"Sibling-in-Law"', add
label define related_lbl 0802 `"Step/Half Sibling-in-law"', add
label define related_lbl 0901 `"Grandchild"', add
label define related_lbl 0902 `"Adopted Grandchild"', add
label define related_lbl 0903 `"Step Grandchild"', add
label define related_lbl 0904 `"Grandchild-in-law"', add
label define related_lbl 1000 `"Other relatives:"', add
label define related_lbl 1001 `"Other Relatives"', add
label define related_lbl 1011 `"Grandparent"', add
label define related_lbl 1012 `"Step Grandparent"', add
label define related_lbl 1013 `"Grandparent-in-law"', add
label define related_lbl 1021 `"Aunt or Uncle"', add
label define related_lbl 1022 `"Aunt,Uncle-in-law"', add
label define related_lbl 1031 `"Nephew, Niece"', add
label define related_lbl 1032 `"Neph/Niece-in-law"', add
label define related_lbl 1033 `"Step/Adopted Nephew/Niece"', add
label define related_lbl 1034 `"Grand Niece/Nephew"', add
label define related_lbl 1041 `"Cousin"', add
label define related_lbl 1042 `"Cousin-in-law"', add
label define related_lbl 1051 `"Great Grandchild"', add
label define related_lbl 1061 `"Other relatives, nec"', add
label define related_lbl 1100 `"Partner, Friend, Visitor"', add
label define related_lbl 1110 `"Partner/friend"', add
label define related_lbl 1111 `"Friend"', add
label define related_lbl 1112 `"Partner"', add
label define related_lbl 1113 `"Partner/roommate"', add
label define related_lbl 1114 `"Unmarried Partner"', add
label define related_lbl 1115 `"Housemate/Roomate"', add
label define related_lbl 1120 `"Relative of partner"', add
label define related_lbl 1130 `"Concubine/Mistress"', add
label define related_lbl 1131 `"Visitor"', add
label define related_lbl 1132 `"Companion and family of companion"', add
label define related_lbl 1139 `"Allocated partner/friend/visitor"', add
label define related_lbl 1200 `"Other non-relatives"', add
label define related_lbl 1201 `"Roomers/boarders/lodgers"', add
label define related_lbl 1202 `"Boarders"', add
label define related_lbl 1203 `"Lodgers"', add
label define related_lbl 1204 `"Roomer"', add
label define related_lbl 1205 `"Tenant"', add
label define related_lbl 1206 `"Foster child"', add
label define related_lbl 1210 `"Employees:"', add
label define related_lbl 1211 `"Servant"', add
label define related_lbl 1212 `"Housekeeper"', add
label define related_lbl 1213 `"Maid"', add
label define related_lbl 1214 `"Cook"', add
label define related_lbl 1215 `"Nurse"', add
label define related_lbl 1216 `"Other probable domestic employee"', add
label define related_lbl 1217 `"Other employee"', add
label define related_lbl 1219 `"Relative of employee"', add
label define related_lbl 1221 `"Military"', add
label define related_lbl 1222 `"Students"', add
label define related_lbl 1223 `"Members of religious orders"', add
label define related_lbl 1230 `"Other non-relatives"', add
label define related_lbl 1239 `"Allocated other non-relative"', add
label define related_lbl 1240 `"Roomers/boarders/lodgers and foster children"', add
label define related_lbl 1241 `"Roomers/boarders/lodgers"', add
label define related_lbl 1242 `"Foster children"', add
label define related_lbl 1250 `"Employees"', add
label define related_lbl 1251 `"Domestic employees"', add
label define related_lbl 1252 `"Non-domestic employees"', add
label define related_lbl 1253 `"Relative of employee"', add
label define related_lbl 1260 `"Other non-relatives (1990 includes employees)"', add
label define related_lbl 1270 `"Non-inmate 1990"', add
label define related_lbl 1281 `"Head of group quarters"', add
label define related_lbl 1282 `"Employees of group quarters"', add
label define related_lbl 1283 `"Relative of head, staff, or employee group quarters"', add
label define related_lbl 1284 `"Other non-inmate 1940-1959"', add
label define related_lbl 1291 `"Military"', add
label define related_lbl 1292 `"College dormitories"', add
label define related_lbl 1293 `"Residents of rooming houses"', add
label define related_lbl 1294 `"Other non-inmate 1980 (includes employees and non-inmates in"', add
label define related_lbl 1295 `"Other non-inmates 1960-1970 (includes employees)"', add
label define related_lbl 1296 `"Non-inmates in institutions"', add
label define related_lbl 1301 `"Institutional inmates"', add
label define related_lbl 9996 `"Unclassifiable"', add
label define related_lbl 9997 `"Unknown"', add
label define related_lbl 9998 `"Illegible"', add
label define related_lbl 9999 `"Missing"', add
label values related related_lbl

label define race_lbl 1 `"White"'
label define race_lbl 2 `"Black/African American"', add
label define race_lbl 3 `"American Indian or Alaska Native"', add
label define race_lbl 4 `"Chinese"', add
label define race_lbl 5 `"Japanese"', add
label define race_lbl 6 `"Other Asian or Pacific Islander"', add
label define race_lbl 7 `"Other race, nec"', add
label define race_lbl 8 `"Two major races"', add
label define race_lbl 9 `"Three or more major races"', add
label values race race_lbl

label define raced_lbl 100 `"White"'
label define raced_lbl 101 `"Albanian alone"', add
label define raced_lbl 102 `"Armenian alone"', add
label define raced_lbl 103 `"Austrian alone"', add
label define raced_lbl 104 `"Basque alone"', add
label define raced_lbl 105 `"Belarusian alone"', add
label define raced_lbl 106 `"Belgian alone"', add
label define raced_lbl 107 `"Bosnian and Herzegovinian alone"', add
label define raced_lbl 108 `"British alone"', add
label define raced_lbl 109 `"British Islander alone"', add
label define raced_lbl 110 `"Spanish write_in"', add
label define raced_lbl 111 `"Bulgarian alone"', add
label define raced_lbl 112 `"Celtic alone"', add
label define raced_lbl 113 `"Croatian alone"', add
label define raced_lbl 114 `"Czech alone"', add
label define raced_lbl 115 `"Danish alone"', add
label define raced_lbl 116 `"Dutch alone"', add
label define raced_lbl 117 `"English alone"', add
label define raced_lbl 118 `"Estonian alone"', add
label define raced_lbl 119 `"Finnish alone"', add
label define raced_lbl 120 `"Blank (white)"', add
label define raced_lbl 121 `"French alone"', add
label define raced_lbl 122 `"Georgian alone"', add
label define raced_lbl 123 `"German alone"', add
label define raced_lbl 124 `"Greek alone"', add
label define raced_lbl 125 `"Hungarian alone"', add
label define raced_lbl 126 `"Icelandic alone"', add
label define raced_lbl 127 `"Irish alone"', add
label define raced_lbl 128 `"Italian alone"', add
label define raced_lbl 129 `"Latvian alone"', add
label define raced_lbl 130 `"Portuguese"', add
label define raced_lbl 131 `"Lithuanian alone"', add
label define raced_lbl 132 `"Luxembourger alone"', add
label define raced_lbl 133 `"Macedonian alone"', add
label define raced_lbl 134 `"Maltese alone"', add
label define raced_lbl 135 `"Moldovan alone"', add
label define raced_lbl 136 `"Montenegrin alone"', add
label define raced_lbl 137 `"Norwegian alone"', add
label define raced_lbl 138 `"Polish alone"', add
label define raced_lbl 139 `"Romanian alone"', add
label define raced_lbl 140 `"Mexican (1930)"', add
label define raced_lbl 141 `"Russian alone"', add
label define raced_lbl 142 `"Scandinavian alone"', add
label define raced_lbl 143 `"Scots-Irish alone"', add
label define raced_lbl 144 `"Scottish alone"', add
label define raced_lbl 145 `"Serbian alone"', add
label define raced_lbl 146 `"Slavic alone"', add
label define raced_lbl 147 `"Slovak alone"', add
label define raced_lbl 148 `"Slovenian alone"', add
label define raced_lbl 149 `"Swedish alone"', add
label define raced_lbl 150 `"Puerto Rican"', add
label define raced_lbl 151 `"Swiss alone"', add
label define raced_lbl 152 `"Turkish alone"', add
label define raced_lbl 153 `"Ukrainian alone"', add
label define raced_lbl 154 `"Welsh alone"', add
label define raced_lbl 155 `"Algerian alone"', add
label define raced_lbl 156 `"Arab alone"', add
label define raced_lbl 157 `"Assyrian alone"', add
label define raced_lbl 158 `"Chaldean alone"', add
label define raced_lbl 159 `"Egyptian alone"', add
label define raced_lbl 160 `"Iranian alone"', add
label define raced_lbl 161 `"Iraqi alone"', add
label define raced_lbl 162 `"Israeli alone"', add
label define raced_lbl 163 `"Jordanian alone"', add
label define raced_lbl 164 `"Kurdish alone"', add
label define raced_lbl 165 `"Lebanese alone"', add
label define raced_lbl 166 `"Moroccan alone"', add
label define raced_lbl 167 `"Palestinian alone"', add
label define raced_lbl 168 `"Saudi alone"', add
label define raced_lbl 169 `"Syrian alone"', add
label define raced_lbl 170 `"Tunisian alone"', add
label define raced_lbl 171 `"Yemeni alone"', add
label define raced_lbl 172 `"Australian alone"', add
label define raced_lbl 173 `"Cajun alone"', add
label define raced_lbl 174 `"Canadian alone"', add
label define raced_lbl 175 `"French Canadian alone"', add
label define raced_lbl 176 `"Pennsylvania German alone"', add
label define raced_lbl 177 `"Other White alone"', add
label define raced_lbl 200 `"Black/African American"', add
label define raced_lbl 201 `"African American alone"', add
label define raced_lbl 202 `"Burundian alone"', add
label define raced_lbl 203 `"Cameroonian alone"', add
label define raced_lbl 204 `"Congolese alone"', add
label define raced_lbl 205 `"Eritrean alone"', add
label define raced_lbl 206 `"Ethiopian alone"', add
label define raced_lbl 207 `"Gambian alone"', add
label define raced_lbl 208 `"Ghanaian alone"', add
label define raced_lbl 209 `"Guinean alone"', add
label define raced_lbl 210 `"Mulatto"', add
label define raced_lbl 211 `"Ivoirian alone"', add
label define raced_lbl 212 `"Kenyan alone"', add
label define raced_lbl 213 `"Liberian alone"', add
label define raced_lbl 214 `"Nigerian (Nigeria) alone"', add
label define raced_lbl 215 `"Rwandan alone"', add
label define raced_lbl 216 `"Senegalese alone"', add
label define raced_lbl 217 `"Sierra Leonean alone"', add
label define raced_lbl 218 `"Somali alone"', add
label define raced_lbl 219 `"South African alone"', add
label define raced_lbl 220 `"South Sudanese alone"', add
label define raced_lbl 221 `"Sudanese alone"', add
label define raced_lbl 222 `"Tanzanian alone"', add
label define raced_lbl 223 `"Togolese alone"', add
label define raced_lbl 224 `"Ugandan alone"', add
label define raced_lbl 225 `"Zimbabwean alone"', add
label define raced_lbl 226 `"Bahamian alone"', add
label define raced_lbl 227 `"Barbadian alone"', add
label define raced_lbl 228 `"Grenadian alone"', add
label define raced_lbl 229 `"Haitian alone"', add
label define raced_lbl 230 `"Jamaican alone"', add
label define raced_lbl 231 `"St. Lucian alone"', add
label define raced_lbl 232 `"Trinidadian and Tobagonian alone"', add
label define raced_lbl 233 `"West Indian alone"', add
label define raced_lbl 234 `"Other Black or African American alone"', add
label define raced_lbl 300 `"American Indian/Alaska Native"', add
label define raced_lbl 302 `"Apache"', add
label define raced_lbl 303 `"Blackfoot"', add
label define raced_lbl 304 `"Cherokee"', add
label define raced_lbl 305 `"Cheyenne"', add
label define raced_lbl 306 `"Chickasaw"', add
label define raced_lbl 307 `"Chippewa"', add
label define raced_lbl 308 `"Choctaw"', add
label define raced_lbl 309 `"Comanche"', add
label define raced_lbl 310 `"Creek"', add
label define raced_lbl 311 `"Crow"', add
label define raced_lbl 312 `"Iroquois"', add
label define raced_lbl 313 `"Kiowa"', add
label define raced_lbl 314 `"Lumbee"', add
label define raced_lbl 315 `"Navajo"', add
label define raced_lbl 316 `"Osage"', add
label define raced_lbl 317 `"Paiute"', add
label define raced_lbl 318 `"Pima"', add
label define raced_lbl 319 `"Potawatomi"', add
label define raced_lbl 320 `"Pueblo"', add
label define raced_lbl 321 `"Seminole"', add
label define raced_lbl 322 `"Shoshone"', add
label define raced_lbl 323 `"Sioux"', add
label define raced_lbl 324 `"Tlingit (Tlingit_Haida, 2000/ACS)"', add
label define raced_lbl 325 `"Tohono O Odham"', add
label define raced_lbl 326 `"All other tribes (1990)"', add
label define raced_lbl 328 `"Hopi"', add
label define raced_lbl 329 `"Central American Indian"', add
label define raced_lbl 330 `"Spanish American Indian"', add
label define raced_lbl 340 `"Aztec"', add
label define raced_lbl 341 `"Inca"', add
label define raced_lbl 342 `"Maya"', add
label define raced_lbl 343 `"Mixtec"', add
label define raced_lbl 344 `"Taino"', add
label define raced_lbl 345 `"Tarasco (Purepecha)"', add
label define raced_lbl 350 `"Delaware"', add
label define raced_lbl 351 `"Latin American Indian"', add
label define raced_lbl 352 `"Puget Sound Salish"', add
label define raced_lbl 353 `"Yakama"', add
label define raced_lbl 354 `"Yaqui"', add
label define raced_lbl 355 `"Colville"', add
label define raced_lbl 356 `"Houma"', add
label define raced_lbl 357 `"Menominee"', add
label define raced_lbl 358 `"Yuman"', add
label define raced_lbl 359 `"South American Indian"', add
label define raced_lbl 360 `"Mexican American Indian"', add
label define raced_lbl 361 `"Other Amer. Indian tribe (2000,ACS)"', add
label define raced_lbl 362 `"2+ Amer. Indian tribes (2000,ACS)"', add
label define raced_lbl 363 `"American Indian alone, not specified"', add
label define raced_lbl 364 `"All other Latin American Indian alone"', add
label define raced_lbl 370 `"Alaskan Athabaskan"', add
label define raced_lbl 371 `"Aleut"', add
label define raced_lbl 372 `"Eskimo"', add
label define raced_lbl 373 `"Alaskan mixed"', add
label define raced_lbl 374 `"Inupiat"', add
label define raced_lbl 375 `"Yup'ik"', add
label define raced_lbl 379 `"Other Alaska Native tribe(s) (2000,ACS)"', add
label define raced_lbl 380 `"Alaska Native alone, not specified"', add
label define raced_lbl 381 `"Alaska Native tribes and villages alone"', add
label define raced_lbl 398 `"Both Am. Ind. and Alaska Native (2000,ACS)"', add
label define raced_lbl 399 `"Tribe not specified"', add
label define raced_lbl 400 `"Chinese"', add
label define raced_lbl 410 `"Taiwanese"', add
label define raced_lbl 420 `"Chinese and Taiwanese"', add
label define raced_lbl 500 `"Japanese"', add
label define raced_lbl 600 `"Filipino"', add
label define raced_lbl 610 `"Asian Indian (Hindu 1920_1940)"', add
label define raced_lbl 620 `"Korean"', add
label define raced_lbl 630 `"Hawaiian"', add
label define raced_lbl 631 `"Hawaiian and Asian (1900,1920)"', add
label define raced_lbl 632 `"Hawaiian and European (1900,1920)"', add
label define raced_lbl 634 `"Hawaiian mixed"', add
label define raced_lbl 640 `"Vietnamese"', add
label define raced_lbl 641 `"Bhutanese"', add
label define raced_lbl 642 `"Mongolian"', add
label define raced_lbl 643 `"Nepalese"', add
label define raced_lbl 650 `"Other Asian or Pacific Islander (1920,1980)"', add
label define raced_lbl 651 `"Asian only (CPS)"', add
label define raced_lbl 652 `"Pacific Islander only (CPS)"', add
label define raced_lbl 653 `"Asian or Pacific Islander, n.s. (1990 Internal Census files)"', add
label define raced_lbl 655 `"Afghan"', add
label define raced_lbl 656 `"Mien"', add
label define raced_lbl 657 `"Sikh"', add
label define raced_lbl 658 `"Kazakh"', add
label define raced_lbl 659 `"Uzbek"', add
label define raced_lbl 660 `"Cambodian"', add
label define raced_lbl 661 `"Hmong"', add
label define raced_lbl 662 `"Laotian"', add
label define raced_lbl 663 `"Thai"', add
label define raced_lbl 664 `"Bangladeshi"', add
label define raced_lbl 665 `"Burmese"', add
label define raced_lbl 666 `"Indonesian"', add
label define raced_lbl 667 `"Malaysian"', add
label define raced_lbl 668 `"Okinawan"', add
label define raced_lbl 669 `"Pakistani"', add
label define raced_lbl 670 `"Sri Lankan"', add
label define raced_lbl 671 `"Other Asian, n.e.c."', add
label define raced_lbl 672 `"Asian, not specified"', add
label define raced_lbl 673 `"Chinese and Japanese"', add
label define raced_lbl 674 `"Chinese and Filipino"', add
label define raced_lbl 675 `"Chinese and Vietnamese"', add
label define raced_lbl 676 `"Chinese and Asian write_in"', add
label define raced_lbl 677 `"Japanese and Filipino"', add
label define raced_lbl 678 `"Asian Indian and Asian write_in"', add
label define raced_lbl 679 `"Other Asian race combinations"', add
label define raced_lbl 680 `"Samoan"', add
label define raced_lbl 681 `"Tahitian"', add
label define raced_lbl 682 `"Tongan"', add
label define raced_lbl 683 `"Other Polynesian (1990)"', add
label define raced_lbl 684 `"1+ other Polynesian races (2000,ACS)"', add
label define raced_lbl 685 `"Chamorro"', add
label define raced_lbl 686 `"Northern Mariana Islander"', add
label define raced_lbl 687 `"Palauan"', add
label define raced_lbl 688 `"Other Micronesian (1990)"', add
label define raced_lbl 689 `"1+ other Micronesian races (2000,ACS)"', add
label define raced_lbl 690 `"Chuukese"', add
label define raced_lbl 691 `"Guamanian"', add
label define raced_lbl 692 `"Marshallese"', add
label define raced_lbl 695 `"Fijian"', add
label define raced_lbl 696 `"Other Melanesian (1990)"', add
label define raced_lbl 697 `"1+ other Melanesian races (2000,ACS)"', add
label define raced_lbl 698 `"2+ PI races from 2+ PI regions"', add
label define raced_lbl 699 `"Pacific Islander, n.s."', add
label define raced_lbl 700 `"Other race, n.e.c."', add
label define raced_lbl 710 `"Brazilian"', add
label define raced_lbl 720 `"Cabo Verdean"', add
label define raced_lbl 730 `"Guyanese"', add
label define raced_lbl 801 `"White and Black"', add
label define raced_lbl 802 `"White and AIAN"', add
label define raced_lbl 810 `"White and Asian"', add
label define raced_lbl 811 `"White and Chinese"', add
label define raced_lbl 812 `"White and Japanese"', add
label define raced_lbl 813 `"White and Filipino"', add
label define raced_lbl 814 `"White and Asian Indian"', add
label define raced_lbl 815 `"White and Korean"', add
label define raced_lbl 816 `"White and Vietnamese"', add
label define raced_lbl 817 `"White and Asian write_in"', add
label define raced_lbl 818 `"White and other Asian race(s)"', add
label define raced_lbl 819 `"White and two or more Asian groups"', add
label define raced_lbl 820 `"White and PI"', add
label define raced_lbl 821 `"White and Native Hawaiian"', add
label define raced_lbl 822 `"White and Samoan"', add
label define raced_lbl 823 `"White and Chamorro"', add
label define raced_lbl 824 `"White and PI write_in"', add
label define raced_lbl 825 `"White and other PI race(s)"', add
label define raced_lbl 826 `"White and other race write_in"', add
label define raced_lbl 827 `"White and other race, n.e.c."', add
label define raced_lbl 830 `"Black and AIAN"', add
label define raced_lbl 831 `"Black and Asian"', add
label define raced_lbl 832 `"Black and Chinese"', add
label define raced_lbl 833 `"Black and Japanese"', add
label define raced_lbl 834 `"Black and Filipino"', add
label define raced_lbl 835 `"Black and Asian Indian"', add
label define raced_lbl 836 `"Black and Korean"', add
label define raced_lbl 837 `"Black and Asian write_in"', add
label define raced_lbl 838 `"Black and other Asian race(s)"', add
label define raced_lbl 840 `"Black and PI"', add
label define raced_lbl 841 `"Black and PI write_in"', add
label define raced_lbl 842 `"Black and other PI race(s)"', add
label define raced_lbl 845 `"Black and other race write_in"', add
label define raced_lbl 850 `"AIAN and Asian"', add
label define raced_lbl 851 `"AIAN and Filipino (2000 1%)"', add
label define raced_lbl 852 `"AIAN and Asian Indian"', add
label define raced_lbl 853 `"AIAN and Asian write_in (2000 1%)"', add
label define raced_lbl 854 `"AIAN and other Asian race(s)"', add
label define raced_lbl 855 `"AIAN and PI"', add
label define raced_lbl 856 `"AIAN and other race write_in"', add
label define raced_lbl 860 `"Asian and PI"', add
label define raced_lbl 861 `"Chinese and Hawaiian"', add
label define raced_lbl 862 `"Chinese, Filipino, Hawaiian (2000 1%)"', add
label define raced_lbl 863 `"Japanese and Hawaiian (2000 1%)"', add
label define raced_lbl 864 `"Filipino and Hawaiian"', add
label define raced_lbl 865 `"Filipino and PI write_in"', add
label define raced_lbl 866 `"Asian Indian and PI write_in (2000 1%)"', add
label define raced_lbl 867 `"Asian write_in and PI write_in"', add
label define raced_lbl 868 `"Other Asian race(s) and PI race(s)"', add
label define raced_lbl 869 `"Japanese and Korean (ACS)"', add
label define raced_lbl 880 `"Asian and other race write_in"', add
label define raced_lbl 881 `"Chinese and other race write_in"', add
label define raced_lbl 882 `"Japanese and other race write_in"', add
label define raced_lbl 883 `"Filipino and other race write_in"', add
label define raced_lbl 884 `"Asian Indian and other race write_in"', add
label define raced_lbl 885 `"Asian write_in and other race write_in"', add
label define raced_lbl 886 `"Other Asian race(s) and other race write_in"', add
label define raced_lbl 887 `"Chinese and Korean"', add
label define raced_lbl 890 `"PI and other race write_in:"', add
label define raced_lbl 891 `"PI write_in and other race write_in"', add
label define raced_lbl 892 `"Other PI race(s) and other race write_in"', add
label define raced_lbl 893 `"Native Hawaiian or PI other race(s)"', add
label define raced_lbl 899 `"API and other race write_in"', add
label define raced_lbl 901 `"White, Black, AIAN"', add
label define raced_lbl 902 `"White, Black, Asian"', add
label define raced_lbl 903 `"White, Black, PI"', add
label define raced_lbl 904 `"White, Black, other race write_in"', add
label define raced_lbl 905 `"White, AIAN, Asian"', add
label define raced_lbl 906 `"White, AIAN, PI"', add
label define raced_lbl 907 `"White, AIAN, other race write_in"', add
label define raced_lbl 910 `"White, Asian, PI"', add
label define raced_lbl 911 `"White, Chinese, Hawaiian"', add
label define raced_lbl 912 `"White, Chinese, Filipino, Hawaiian (2000 1%)"', add
label define raced_lbl 913 `"White, Japanese, Hawaiian (2000 1%)"', add
label define raced_lbl 914 `"White, Filipino, Hawaiian"', add
label define raced_lbl 915 `"Other White, Asian race(s), PI race(s)"', add
label define raced_lbl 916 `"White, AIAN and Filipino"', add
label define raced_lbl 917 `"White, Black, and Filipino"', add
label define raced_lbl 920 `"White, Asian, other race write_in"', add
label define raced_lbl 921 `"White, Filipino, other race write_in (2000 1%)"', add
label define raced_lbl 922 `"White, Asian write_in, other race write_in (2000 1%)"', add
label define raced_lbl 923 `"Other White, Asian race(s), other race write_in (2000 1%)"', add
label define raced_lbl 925 `"White, PI, other race write_in"', add
label define raced_lbl 926 `"White and Japanese and Native Hawaiian and Pacific Islander"', add
label define raced_lbl 927 `"White and Asian and Native Hawaiian and Pacific Islander"', add
label define raced_lbl 930 `"Black, AIAN, Asian"', add
label define raced_lbl 931 `"Black, AIAN, PI"', add
label define raced_lbl 932 `"Black, AIAN, other race write_in"', add
label define raced_lbl 933 `"Black, Asian, PI"', add
label define raced_lbl 934 `"Black, Asian, other race write_in"', add
label define raced_lbl 935 `"Black, PI, other race write_in"', add
label define raced_lbl 936 `"Black and Native Hawaiian and Other Pacific Islander"', add
label define raced_lbl 940 `"AIAN, Asian, PI"', add
label define raced_lbl 941 `"AIAN, Asian, other race write_in"', add
label define raced_lbl 942 `"AIAN, PI, other race write_in"', add
label define raced_lbl 943 `"Asian, PI, other race write_in"', add
label define raced_lbl 944 `"Asian (Chinese, Japanese, Korean, Vietnamese); and Native Hawaiian or PI; and Other"', add
label define raced_lbl 949 `"2 or 3 races (CPS)"', add
label define raced_lbl 950 `"White, Black, AIAN, Asian"', add
label define raced_lbl 951 `"White, Black, AIAN, PI"', add
label define raced_lbl 952 `"White, Black, AIAN, other race write_in"', add
label define raced_lbl 953 `"White, Black, Asian, PI"', add
label define raced_lbl 954 `"White, Black, Asian, other race write_in"', add
label define raced_lbl 955 `"White, Black, PI, other race write_in"', add
label define raced_lbl 960 `"White, AIAN, Asian, PI"', add
label define raced_lbl 961 `"White, AIAN, Asian, other race write_in"', add
label define raced_lbl 962 `"White, AIAN, PI, other race write_in"', add
label define raced_lbl 963 `"White, Asian, PI, other race write_in"', add
label define raced_lbl 964 `"White, Chinese, Japanese, Native Hawaiian"', add
label define raced_lbl 970 `"Black, AIAN, Asian, PI"', add
label define raced_lbl 971 `"Black, AIAN, Asian, other race write_in"', add
label define raced_lbl 972 `"Black, AIAN, PI, other race write_in"', add
label define raced_lbl 973 `"Black, Asian, PI, other race write_in"', add
label define raced_lbl 974 `"AIAN, Asian, PI, other race write_in"', add
label define raced_lbl 975 `"AIAN, Asian, PI, Hawaiian other race write_in"', add
label define raced_lbl 976 `"Two specified Asian  (Chinese and other Asian, Chinese and Japanese, Japanese and other Asian, Korean and other Asian); Native Hawaiian/PI; and Other Race"', add
label define raced_lbl 980 `"White, Black, AIAN, Asian, PI"', add
label define raced_lbl 981 `"White, Black, AIAN, Asian, other race write_in"', add
label define raced_lbl 982 `"White, Black, AIAN, PI, other race write_in"', add
label define raced_lbl 983 `"White, Black, Asian, PI, other race write_in"', add
label define raced_lbl 984 `"White, AIAN, Asian, PI, other race write_in"', add
label define raced_lbl 985 `"Black, AIAN, Asian, PI, other race write_in"', add
label define raced_lbl 986 `"Black, AIAN, Asian, PI, Hawaiian, other race write_in"', add
label define raced_lbl 989 `"4 or 5 races (CPS)"', add
label define raced_lbl 990 `"White, Black, AIAN, Asian, PI, other race write_in"', add
label define raced_lbl 991 `"White race; Some other race; Black or African American race and/or American Indian and Alaska Native race and/or Asian groups and/or Native Hawaiian and Other Pacific Islander groups"', add
label define raced_lbl 996 `"2+ races, n.e.c. (CPS)"', add
label define raced_lbl 997 `"Unknown"', add
label values raced raced_lbl

label define bpl_lbl 001 `"Alabama"'
label define bpl_lbl 002 `"Alaska"', add
label define bpl_lbl 004 `"Arizona"', add
label define bpl_lbl 005 `"Arkansas"', add
label define bpl_lbl 006 `"California"', add
label define bpl_lbl 008 `"Colorado"', add
label define bpl_lbl 009 `"Connecticut"', add
label define bpl_lbl 010 `"Delaware"', add
label define bpl_lbl 011 `"District of Columbia"', add
label define bpl_lbl 012 `"Florida"', add
label define bpl_lbl 013 `"Georgia"', add
label define bpl_lbl 015 `"Hawaii"', add
label define bpl_lbl 016 `"Idaho"', add
label define bpl_lbl 017 `"Illinois"', add
label define bpl_lbl 018 `"Indiana"', add
label define bpl_lbl 019 `"Iowa"', add
label define bpl_lbl 020 `"Kansas"', add
label define bpl_lbl 021 `"Kentucky"', add
label define bpl_lbl 022 `"Louisiana"', add
label define bpl_lbl 023 `"Maine"', add
label define bpl_lbl 024 `"Maryland"', add
label define bpl_lbl 025 `"Massachusetts"', add
label define bpl_lbl 026 `"Michigan"', add
label define bpl_lbl 027 `"Minnesota"', add
label define bpl_lbl 028 `"Mississippi"', add
label define bpl_lbl 029 `"Missouri"', add
label define bpl_lbl 030 `"Montana"', add
label define bpl_lbl 031 `"Nebraska"', add
label define bpl_lbl 032 `"Nevada"', add
label define bpl_lbl 033 `"New Hampshire"', add
label define bpl_lbl 034 `"New Jersey"', add
label define bpl_lbl 035 `"New Mexico"', add
label define bpl_lbl 036 `"New York"', add
label define bpl_lbl 037 `"North Carolina"', add
label define bpl_lbl 038 `"North Dakota"', add
label define bpl_lbl 039 `"Ohio"', add
label define bpl_lbl 040 `"Oklahoma"', add
label define bpl_lbl 041 `"Oregon"', add
label define bpl_lbl 042 `"Pennsylvania"', add
label define bpl_lbl 044 `"Rhode Island"', add
label define bpl_lbl 045 `"South Carolina"', add
label define bpl_lbl 046 `"South Dakota"', add
label define bpl_lbl 047 `"Tennessee"', add
label define bpl_lbl 048 `"Texas"', add
label define bpl_lbl 049 `"Utah"', add
label define bpl_lbl 050 `"Vermont"', add
label define bpl_lbl 051 `"Virginia"', add
label define bpl_lbl 053 `"Washington"', add
label define bpl_lbl 054 `"West Virginia"', add
label define bpl_lbl 055 `"Wisconsin"', add
label define bpl_lbl 056 `"Wyoming"', add
label define bpl_lbl 090 `"Native American"', add
label define bpl_lbl 099 `"United States, ns"', add
label define bpl_lbl 100 `"American Samoa"', add
label define bpl_lbl 105 `"Guam"', add
label define bpl_lbl 110 `"Puerto Rico"', add
label define bpl_lbl 115 `"U.S. Virgin Islands"', add
label define bpl_lbl 120 `"Other US Possessions"', add
label define bpl_lbl 150 `"Canada"', add
label define bpl_lbl 155 `"St. Pierre and Miquelon"', add
label define bpl_lbl 160 `"Atlantic Islands"', add
label define bpl_lbl 199 `"North America, ns"', add
label define bpl_lbl 200 `"Mexico"', add
label define bpl_lbl 210 `"Central America"', add
label define bpl_lbl 250 `"Cuba"', add
label define bpl_lbl 260 `"West Indies"', add
label define bpl_lbl 299 `"Americas, n.s."', add
label define bpl_lbl 300 `"SOUTH AMERICA"', add
label define bpl_lbl 400 `"Denmark"', add
label define bpl_lbl 401 `"Finland"', add
label define bpl_lbl 402 `"Iceland"', add
label define bpl_lbl 403 `"Lapland, n.s."', add
label define bpl_lbl 404 `"Norway"', add
label define bpl_lbl 405 `"Sweden"', add
label define bpl_lbl 410 `"England"', add
label define bpl_lbl 411 `"Scotland"', add
label define bpl_lbl 412 `"Wales"', add
label define bpl_lbl 413 `"United Kingdom, ns"', add
label define bpl_lbl 414 `"Ireland"', add
label define bpl_lbl 419 `"Northern Europe, ns"', add
label define bpl_lbl 420 `"Belgium"', add
label define bpl_lbl 421 `"France"', add
label define bpl_lbl 422 `"Liechtenstein"', add
label define bpl_lbl 423 `"Luxembourg"', add
label define bpl_lbl 424 `"Monaco"', add
label define bpl_lbl 425 `"Netherlands"', add
label define bpl_lbl 426 `"Switzerland"', add
label define bpl_lbl 429 `"Western Europe, ns"', add
label define bpl_lbl 430 `"Albania"', add
label define bpl_lbl 431 `"Andorra"', add
label define bpl_lbl 432 `"Gibraltar"', add
label define bpl_lbl 433 `"Greece"', add
label define bpl_lbl 434 `"Italy"', add
label define bpl_lbl 435 `"Malta"', add
label define bpl_lbl 436 `"Portugal"', add
label define bpl_lbl 437 `"San Marino"', add
label define bpl_lbl 438 `"Spain"', add
label define bpl_lbl 439 `"Vatican City"', add
label define bpl_lbl 440 `"Southern Europe, ns"', add
label define bpl_lbl 450 `"Austria"', add
label define bpl_lbl 451 `"Bulgaria"', add
label define bpl_lbl 452 `"Czechoslovakia"', add
label define bpl_lbl 453 `"Germany"', add
label define bpl_lbl 454 `"Hungary"', add
label define bpl_lbl 455 `"Poland"', add
label define bpl_lbl 456 `"Romania"', add
label define bpl_lbl 457 `"Yugoslavia"', add
label define bpl_lbl 458 `"Central Europe, ns"', add
label define bpl_lbl 459 `"Eastern Europe, ns"', add
label define bpl_lbl 460 `"Estonia"', add
label define bpl_lbl 461 `"Latvia"', add
label define bpl_lbl 462 `"Lithuania"', add
label define bpl_lbl 463 `"Baltic States, ns"', add
label define bpl_lbl 465 `"Other USSR/Russia"', add
label define bpl_lbl 499 `"Europe, ns"', add
label define bpl_lbl 500 `"China"', add
label define bpl_lbl 501 `"Japan"', add
label define bpl_lbl 502 `"Korea"', add
label define bpl_lbl 509 `"East Asia, ns"', add
label define bpl_lbl 510 `"Brunei"', add
label define bpl_lbl 511 `"Cambodia (Kampuchea)"', add
label define bpl_lbl 512 `"Indonesia"', add
label define bpl_lbl 513 `"Laos"', add
label define bpl_lbl 514 `"Malaysia"', add
label define bpl_lbl 515 `"Philippines"', add
label define bpl_lbl 516 `"Singapore"', add
label define bpl_lbl 517 `"Thailand"', add
label define bpl_lbl 518 `"Vietnam"', add
label define bpl_lbl 519 `"Southeast Asia, ns"', add
label define bpl_lbl 520 `"Afghanistan"', add
label define bpl_lbl 521 `"India"', add
label define bpl_lbl 522 `"Iran"', add
label define bpl_lbl 523 `"Maldives"', add
label define bpl_lbl 524 `"Nepal"', add
label define bpl_lbl 530 `"Bahrain"', add
label define bpl_lbl 531 `"Cyprus"', add
label define bpl_lbl 532 `"Iraq"', add
label define bpl_lbl 533 `"Iraq/Saudi Arabia"', add
label define bpl_lbl 534 `"Israel/Palestine"', add
label define bpl_lbl 535 `"Jordan"', add
label define bpl_lbl 536 `"Kuwait"', add
label define bpl_lbl 537 `"Lebanon"', add
label define bpl_lbl 538 `"Oman"', add
label define bpl_lbl 539 `"Qatar"', add
label define bpl_lbl 540 `"Saudi Arabia"', add
label define bpl_lbl 541 `"Syria"', add
label define bpl_lbl 542 `"Turkey"', add
label define bpl_lbl 543 `"United Arab Emirates"', add
label define bpl_lbl 544 `"Yemen Arab Republic (North)"', add
label define bpl_lbl 545 `"Yemen, PDR (South)"', add
label define bpl_lbl 546 `"Persian Gulf States, n.s."', add
label define bpl_lbl 547 `"Middle East, ns"', add
label define bpl_lbl 548 `"Southwest Asia, nec/ns"', add
label define bpl_lbl 549 `"Asia Minor, ns"', add
label define bpl_lbl 550 `"South Asia, nec"', add
label define bpl_lbl 599 `"Asia, nec/ns"', add
label define bpl_lbl 600 `"AFRICA"', add
label define bpl_lbl 700 `"Australia and New Zealand"', add
label define bpl_lbl 710 `"Pacific Islands"', add
label define bpl_lbl 800 `"Antarctica, ns/nec"', add
label define bpl_lbl 900 `"Abroad (unknown) or at sea"', add
label define bpl_lbl 950 `"Other n.e.c."', add
label define bpl_lbl 997 `"Unknown"', add
label define bpl_lbl 999 `"Missing/blank"', add
label values bpl bpl_lbl

label define bpld_lbl 00100 `"Alabama"'
label define bpld_lbl 00200 `"Alaska"', add
label define bpld_lbl 00400 `"Arizona"', add
label define bpld_lbl 00500 `"Arkansas"', add
label define bpld_lbl 00600 `"California"', add
label define bpld_lbl 00800 `"Colorado"', add
label define bpld_lbl 00810 `"Colorado Territory"', add
label define bpld_lbl 00900 `"Connecticut"', add
label define bpld_lbl 01000 `"Delaware"', add
label define bpld_lbl 01100 `"District of Columbia"', add
label define bpld_lbl 01200 `"Florida"', add
label define bpld_lbl 01300 `"Georgia"', add
label define bpld_lbl 01500 `"Hawaii"', add
label define bpld_lbl 01600 `"Idaho"', add
label define bpld_lbl 01610 `"Idaho Territory"', add
label define bpld_lbl 01700 `"Illinois"', add
label define bpld_lbl 01800 `"Indiana"', add
label define bpld_lbl 01900 `"Iowa"', add
label define bpld_lbl 02000 `"Kansas"', add
label define bpld_lbl 02100 `"Kentucky"', add
label define bpld_lbl 02200 `"Louisiana"', add
label define bpld_lbl 02300 `"Maine"', add
label define bpld_lbl 02400 `"Maryland"', add
label define bpld_lbl 02500 `"Massachusetts"', add
label define bpld_lbl 02600 `"Michigan"', add
label define bpld_lbl 02700 `"Minnesota"', add
label define bpld_lbl 02710 `"Minnesota Territory"', add
label define bpld_lbl 02800 `"Mississippi"', add
label define bpld_lbl 02900 `"Missouri"', add
label define bpld_lbl 03000 `"Montana"', add
label define bpld_lbl 03010 `"Montana Territory"', add
label define bpld_lbl 03100 `"Nebraska"', add
label define bpld_lbl 03110 `"Nebraska Territory"', add
label define bpld_lbl 03200 `"Nevada"', add
label define bpld_lbl 03210 `"Nevada Territory"', add
label define bpld_lbl 03300 `"New Hampshire"', add
label define bpld_lbl 03400 `"New Jersey"', add
label define bpld_lbl 03500 `"New Mexico"', add
label define bpld_lbl 03510 `"New Mexico Territory"', add
label define bpld_lbl 03600 `"New York"', add
label define bpld_lbl 03700 `"North Carolina"', add
label define bpld_lbl 03800 `"North Dakota"', add
label define bpld_lbl 03900 `"Ohio"', add
label define bpld_lbl 04000 `"Oklahoma"', add
label define bpld_lbl 04010 `"Indian Territory"', add
label define bpld_lbl 04100 `"Oregon"', add
label define bpld_lbl 04200 `"Pennsylvania"', add
label define bpld_lbl 04400 `"Rhode Island"', add
label define bpld_lbl 04500 `"South Carolina"', add
label define bpld_lbl 04600 `"South Dakota"', add
label define bpld_lbl 04610 `"Dakota Territory"', add
label define bpld_lbl 04700 `"Tennessee"', add
label define bpld_lbl 04800 `"Texas"', add
label define bpld_lbl 04900 `"Utah"', add
label define bpld_lbl 04910 `"Utah Territory"', add
label define bpld_lbl 05000 `"Vermont"', add
label define bpld_lbl 05100 `"Virginia"', add
label define bpld_lbl 05300 `"Washington"', add
label define bpld_lbl 05310 `"Washington Territory"', add
label define bpld_lbl 05400 `"West Virginia"', add
label define bpld_lbl 05500 `"Wisconsin"', add
label define bpld_lbl 05600 `"Wyoming"', add
label define bpld_lbl 05610 `"Wyoming Territory"', add
label define bpld_lbl 09000 `"Native American"', add
label define bpld_lbl 09900 `"United States, ns"', add
label define bpld_lbl 10000 `"American Samoa"', add
label define bpld_lbl 10010 `"Samoa, 1940-1950"', add
label define bpld_lbl 10500 `"Guam"', add
label define bpld_lbl 11000 `"Puerto Rico"', add
label define bpld_lbl 11500 `"U.S. Virgin Islands"', add
label define bpld_lbl 11510 `"St. Croix"', add
label define bpld_lbl 11520 `"St. John"', add
label define bpld_lbl 11530 `"St. Thomas"', add
label define bpld_lbl 12000 `"Other US Possessions:"', add
label define bpld_lbl 12010 `"Johnston Atoll"', add
label define bpld_lbl 12020 `"Midway Islands"', add
label define bpld_lbl 12030 `"Wake Island"', add
label define bpld_lbl 12040 `"Other US Caribbean Islands"', add
label define bpld_lbl 12041 `"Navassa Island"', add
label define bpld_lbl 12050 `"Other US Pacific Islands"', add
label define bpld_lbl 12051 `"Baker Island"', add
label define bpld_lbl 12052 `"Howland Island"', add
label define bpld_lbl 12053 `"Jarvis Island"', add
label define bpld_lbl 12054 `"Kingman Reef"', add
label define bpld_lbl 12055 `"Palmyra Atoll"', add
label define bpld_lbl 12056 `"Canton and Enderbury Island"', add
label define bpld_lbl 12090 `"US outlying areas, ns"', add
label define bpld_lbl 12091 `"US possessions, ns"', add
label define bpld_lbl 12092 `"US territory, ns"', add
label define bpld_lbl 15000 `"Canada"', add
label define bpld_lbl 15010 `"English Canada"', add
label define bpld_lbl 15011 `"British Columbia"', add
label define bpld_lbl 15013 `"Alberta"', add
label define bpld_lbl 15015 `"Saskatchewan"', add
label define bpld_lbl 15017 `"Northwest"', add
label define bpld_lbl 15019 `"Ruperts Land"', add
label define bpld_lbl 15020 `"Manitoba"', add
label define bpld_lbl 15021 `"Red River"', add
label define bpld_lbl 15030 `"Ontario/Upper Canada"', add
label define bpld_lbl 15031 `"Upper Canada"', add
label define bpld_lbl 15032 `"Canada West"', add
label define bpld_lbl 15040 `"New Brunswick"', add
label define bpld_lbl 15050 `"Nova Scotia"', add
label define bpld_lbl 15051 `"Cape Breton"', add
label define bpld_lbl 15052 `"Halifax"', add
label define bpld_lbl 15060 `"Prince Edward Island"', add
label define bpld_lbl 15070 `"Newfoundland"', add
label define bpld_lbl 15080 `"French Canada"', add
label define bpld_lbl 15081 `"Quebec"', add
label define bpld_lbl 15082 `"Lower Canada"', add
label define bpld_lbl 15083 `"Canada East"', add
label define bpld_lbl 15500 `"St. Pierre and Miquelon"', add
label define bpld_lbl 16000 `"Atlantic Islands"', add
label define bpld_lbl 16010 `"Bermuda"', add
label define bpld_lbl 16020 `"Cape Verde"', add
label define bpld_lbl 16030 `"Falkland Islands"', add
label define bpld_lbl 16040 `"Greenland"', add
label define bpld_lbl 16050 `"St. Helena and Ascension"', add
label define bpld_lbl 16060 `"Canary Islands"', add
label define bpld_lbl 19900 `"North America, ns"', add
label define bpld_lbl 20000 `"Mexico"', add
label define bpld_lbl 21000 `"Central America"', add
label define bpld_lbl 21010 `"Belize/British Honduras"', add
label define bpld_lbl 21020 `"Costa Rica"', add
label define bpld_lbl 21030 `"El Salvador"', add
label define bpld_lbl 21040 `"Guatemala"', add
label define bpld_lbl 21050 `"Honduras"', add
label define bpld_lbl 21060 `"Nicaragua"', add
label define bpld_lbl 21070 `"Panama"', add
label define bpld_lbl 21071 `"Canal Zone"', add
label define bpld_lbl 21090 `"Central America, ns"', add
label define bpld_lbl 25000 `"Cuba"', add
label define bpld_lbl 26000 `"West Indies"', add
label define bpld_lbl 26010 `"Dominican Republic"', add
label define bpld_lbl 26020 `"Haiti"', add
label define bpld_lbl 26030 `"Jamaica"', add
label define bpld_lbl 26040 `"British West Indies"', add
label define bpld_lbl 26041 `"Anguilla"', add
label define bpld_lbl 26042 `"Antigua-Barbuda"', add
label define bpld_lbl 26043 `"Bahamas"', add
label define bpld_lbl 26044 `"Barbados"', add
label define bpld_lbl 26045 `"British Virgin Islands"', add
label define bpld_lbl 26046 `"Anegada"', add
label define bpld_lbl 26047 `"Cooper"', add
label define bpld_lbl 26048 `"Jost Van Dyke"', add
label define bpld_lbl 26049 `"Peter"', add
label define bpld_lbl 26050 `"Tortola"', add
label define bpld_lbl 26051 `"Virgin Gorda"', add
label define bpld_lbl 26052 `"Br. Virgin Islands, ns"', add
label define bpld_lbl 26053 `"Cayman Islands"', add
label define bpld_lbl 26054 `"Dominica"', add
label define bpld_lbl 26055 `"Grenada"', add
label define bpld_lbl 26056 `"Montserrat"', add
label define bpld_lbl 26057 `"St. Kitts-Nevis"', add
label define bpld_lbl 26058 `"St. Lucia"', add
label define bpld_lbl 26059 `"St. Vincent"', add
label define bpld_lbl 26060 `"Trinidad and Tobago"', add
label define bpld_lbl 26061 `"Turks and Caicos"', add
label define bpld_lbl 26069 `"Br. Virgin Islands, ns"', add
label define bpld_lbl 26070 `"Other West Indies"', add
label define bpld_lbl 26071 `"Aruba"', add
label define bpld_lbl 26072 `"Netherlands Antilles"', add
label define bpld_lbl 26073 `"Bonaire"', add
label define bpld_lbl 26074 `"Curacao"', add
label define bpld_lbl 26075 `"Dutch St. Maarten"', add
label define bpld_lbl 26076 `"Saba"', add
label define bpld_lbl 26077 `"St. Eustatius"', add
label define bpld_lbl 26079 `"Dutch Caribbean, ns"', add
label define bpld_lbl 26080 `"French St. Maarten"', add
label define bpld_lbl 26081 `"Guadeloupe"', add
label define bpld_lbl 26082 `"Martinique"', add
label define bpld_lbl 26083 `"St. Barthelemy"', add
label define bpld_lbl 26089 `"French Caribbean, ns"', add
label define bpld_lbl 26090 `"Antilles, ns"', add
label define bpld_lbl 26091 `"Caribbean, ns"', add
label define bpld_lbl 26092 `"Latin America, ns"', add
label define bpld_lbl 26093 `"Leeward Islands, ns"', add
label define bpld_lbl 26094 `"West Indies, ns"', add
label define bpld_lbl 26095 `"Windward Islands, ns"', add
label define bpld_lbl 29900 `"Americas, ns"', add
label define bpld_lbl 30000 `"South America"', add
label define bpld_lbl 30005 `"Argentina"', add
label define bpld_lbl 30010 `"Bolivia"', add
label define bpld_lbl 30015 `"Brazil"', add
label define bpld_lbl 30020 `"Chile"', add
label define bpld_lbl 30025 `"Colombia"', add
label define bpld_lbl 30030 `"Ecuador"', add
label define bpld_lbl 30035 `"French Guiana"', add
label define bpld_lbl 30040 `"Guyana/British Guiana"', add
label define bpld_lbl 30045 `"Paraguay"', add
label define bpld_lbl 30050 `"Peru"', add
label define bpld_lbl 30055 `"Suriname"', add
label define bpld_lbl 30060 `"Uruguay"', add
label define bpld_lbl 30065 `"Venezuela"', add
label define bpld_lbl 30090 `"South America, ns"', add
label define bpld_lbl 30091 `"South and Central America, n.s."', add
label define bpld_lbl 40000 `"Denmark"', add
label define bpld_lbl 40010 `"Faeroe Islands"', add
label define bpld_lbl 40100 `"Finland"', add
label define bpld_lbl 40200 `"Iceland"', add
label define bpld_lbl 40300 `"Lapland, ns"', add
label define bpld_lbl 40400 `"Norway"', add
label define bpld_lbl 40410 `"Svalbard and Jan Meyen"', add
label define bpld_lbl 40411 `"Svalbard"', add
label define bpld_lbl 40412 `"Jan Meyen"', add
label define bpld_lbl 40500 `"Sweden"', add
label define bpld_lbl 41000 `"England"', add
label define bpld_lbl 41010 `"Channel Islands"', add
label define bpld_lbl 41011 `"Guernsey"', add
label define bpld_lbl 41012 `"Jersey"', add
label define bpld_lbl 41020 `"Isle of Man"', add
label define bpld_lbl 41100 `"Scotland"', add
label define bpld_lbl 41200 `"Wales"', add
label define bpld_lbl 41300 `"United Kingdom, ns"', add
label define bpld_lbl 41400 `"Ireland"', add
label define bpld_lbl 41410 `"Northern Ireland"', add
label define bpld_lbl 41900 `"Northern Europe, ns"', add
label define bpld_lbl 42000 `"Belgium"', add
label define bpld_lbl 42100 `"France"', add
label define bpld_lbl 42110 `"Alsace-Lorraine"', add
label define bpld_lbl 42111 `"Alsace"', add
label define bpld_lbl 42112 `"Lorraine"', add
label define bpld_lbl 42200 `"Liechtenstein"', add
label define bpld_lbl 42300 `"Luxembourg"', add
label define bpld_lbl 42400 `"Monaco"', add
label define bpld_lbl 42500 `"Netherlands"', add
label define bpld_lbl 42600 `"Switzerland"', add
label define bpld_lbl 42900 `"Western Europe, ns"', add
label define bpld_lbl 43000 `"Albania"', add
label define bpld_lbl 43100 `"Andorra"', add
label define bpld_lbl 43200 `"Gibraltar"', add
label define bpld_lbl 43300 `"Greece"', add
label define bpld_lbl 43310 `"Dodecanese Islands"', add
label define bpld_lbl 43320 `"Turkey Greece"', add
label define bpld_lbl 43330 `"Macedonia"', add
label define bpld_lbl 43400 `"Italy"', add
label define bpld_lbl 43500 `"Malta"', add
label define bpld_lbl 43600 `"Portugal"', add
label define bpld_lbl 43610 `"Azores"', add
label define bpld_lbl 43620 `"Madeira Islands"', add
label define bpld_lbl 43630 `"Cape Verde Islands"', add
label define bpld_lbl 43640 `"St. Miguel"', add
label define bpld_lbl 43700 `"San Marino"', add
label define bpld_lbl 43800 `"Spain"', add
label define bpld_lbl 43900 `"Vatican City"', add
label define bpld_lbl 44000 `"Southern Europe, ns"', add
label define bpld_lbl 45000 `"Austria"', add
label define bpld_lbl 45010 `"Austria-Hungary"', add
label define bpld_lbl 45020 `"Austria-Graz"', add
label define bpld_lbl 45030 `"Austria-Linz"', add
label define bpld_lbl 45040 `"Austria-Salzburg"', add
label define bpld_lbl 45050 `"Austria-Tyrol"', add
label define bpld_lbl 45060 `"Austria-Vienna"', add
label define bpld_lbl 45070 `"Austria-Kaernsten"', add
label define bpld_lbl 45080 `"Austria-Neustadt"', add
label define bpld_lbl 45100 `"Bulgaria"', add
label define bpld_lbl 45200 `"Czechoslovakia"', add
label define bpld_lbl 45210 `"Bohemia"', add
label define bpld_lbl 45211 `"Bohemia-Moravia"', add
label define bpld_lbl 45212 `"Slovakia"', add
label define bpld_lbl 45213 `"Czech Republic"', add
label define bpld_lbl 45300 `"Germany"', add
label define bpld_lbl 45301 `"Berlin"', add
label define bpld_lbl 45302 `"West Berlin"', add
label define bpld_lbl 45303 `"East Berlin"', add
label define bpld_lbl 45310 `"West Germany"', add
label define bpld_lbl 45311 `"Baden"', add
label define bpld_lbl 45312 `"Bavaria"', add
label define bpld_lbl 45313 `"Braunschweig"', add
label define bpld_lbl 45314 `"Bremen"', add
label define bpld_lbl 45315 `"Hamburg"', add
label define bpld_lbl 45316 `"Hanover"', add
label define bpld_lbl 45317 `"Hessen"', add
label define bpld_lbl 45318 `"Hesse-Nassau"', add
label define bpld_lbl 45319 `"Lippe"', add
label define bpld_lbl 45320 `"Lubeck"', add
label define bpld_lbl 45321 `"Oldenburg"', add
label define bpld_lbl 45322 `"Rheinland"', add
label define bpld_lbl 45323 `"Schaumburg-Lippe"', add
label define bpld_lbl 45324 `"Schleswig"', add
label define bpld_lbl 45325 `"Sigmaringen"', add
label define bpld_lbl 45326 `"Schwarzburg"', add
label define bpld_lbl 45327 `"Westphalia"', add
label define bpld_lbl 45328 `"Wurttemberg"', add
label define bpld_lbl 45329 `"Waldeck"', add
label define bpld_lbl 45330 `"Wittenberg"', add
label define bpld_lbl 45331 `"Frankfurt"', add
label define bpld_lbl 45332 `"Saarland"', add
label define bpld_lbl 45333 `"Nordrhein-Westfalen"', add
label define bpld_lbl 45340 `"East Germany"', add
label define bpld_lbl 45341 `"Anhalt"', add
label define bpld_lbl 45342 `"Brandenburg"', add
label define bpld_lbl 45344 `"Kingdom of Saxony"', add
label define bpld_lbl 45345 `"Mecklenburg"', add
label define bpld_lbl 45346 `"Saxony"', add
label define bpld_lbl 45347 `"Thuringian States"', add
label define bpld_lbl 45348 `"Sachsen-Meiningen"', add
label define bpld_lbl 45349 `"Sachsen-Weimar-Eisenach"', add
label define bpld_lbl 45350 `"Probable Saxony"', add
label define bpld_lbl 45351 `"Schwerin"', add
label define bpld_lbl 45352 `"Strelitz"', add
label define bpld_lbl 45353 `"Probably Thuringian States"', add
label define bpld_lbl 45360 `"Prussia, nec"', add
label define bpld_lbl 45361 `"Hohenzollern"', add
label define bpld_lbl 45362 `"Niedersachsen"', add
label define bpld_lbl 45400 `"Hungary"', add
label define bpld_lbl 45500 `"Poland"', add
label define bpld_lbl 45510 `"Austrian Poland"', add
label define bpld_lbl 45511 `"Galicia"', add
label define bpld_lbl 45520 `"German Poland"', add
label define bpld_lbl 45521 `"East Prussia"', add
label define bpld_lbl 45522 `"Pomerania"', add
label define bpld_lbl 45523 `"Posen"', add
label define bpld_lbl 45524 `"Prussian Poland"', add
label define bpld_lbl 45525 `"Silesia"', add
label define bpld_lbl 45526 `"West Prussia"', add
label define bpld_lbl 45530 `"Russian Poland"', add
label define bpld_lbl 45600 `"Romania"', add
label define bpld_lbl 45610 `"Transylvania"', add
label define bpld_lbl 45700 `"Yugoslavia"', add
label define bpld_lbl 45710 `"Croatia"', add
label define bpld_lbl 45720 `"Montenegro"', add
label define bpld_lbl 45730 `"Serbia"', add
label define bpld_lbl 45740 `"Bosnia"', add
label define bpld_lbl 45750 `"Dalmatia"', add
label define bpld_lbl 45760 `"Slovonia"', add
label define bpld_lbl 45770 `"Carniola"', add
label define bpld_lbl 45780 `"Slovenia"', add
label define bpld_lbl 45790 `"Kosovo"', add
label define bpld_lbl 45800 `"Central Europe, ns"', add
label define bpld_lbl 45900 `"Eastern Europe, ns"', add
label define bpld_lbl 46000 `"Estonia"', add
label define bpld_lbl 46100 `"Latvia"', add
label define bpld_lbl 46200 `"Lithuania"', add
label define bpld_lbl 46300 `"Baltic States, ns"', add
label define bpld_lbl 46500 `"Other USSR/Russia"', add
label define bpld_lbl 46510 `"Byelorussia"', add
label define bpld_lbl 46520 `"Moldavia"', add
label define bpld_lbl 46521 `"Bessarabia"', add
label define bpld_lbl 46530 `"Ukraine"', add
label define bpld_lbl 46540 `"Armenia"', add
label define bpld_lbl 46541 `"Azerbaijan"', add
label define bpld_lbl 46542 `"Republic of Georgia"', add
label define bpld_lbl 46543 `"Kazakhstan"', add
label define bpld_lbl 46544 `"Kirghizia"', add
label define bpld_lbl 46545 `"Tadzhik"', add
label define bpld_lbl 46546 `"Turkmenistan"', add
label define bpld_lbl 46547 `"Uzbekistan"', add
label define bpld_lbl 46548 `"Siberia"', add
label define bpld_lbl 46590 `"USSR, ns"', add
label define bpld_lbl 49900 `"Europe, ns."', add
label define bpld_lbl 50000 `"China"', add
label define bpld_lbl 50010 `"Hong Kong"', add
label define bpld_lbl 50020 `"Macau"', add
label define bpld_lbl 50030 `"Mongolia"', add
label define bpld_lbl 50040 `"Taiwan"', add
label define bpld_lbl 50100 `"Japan"', add
label define bpld_lbl 50200 `"Korea"', add
label define bpld_lbl 50210 `"North Korea"', add
label define bpld_lbl 50220 `"South Korea"', add
label define bpld_lbl 50900 `"East Asia, ns"', add
label define bpld_lbl 51000 `"Brunei"', add
label define bpld_lbl 51100 `"Cambodia (Kampuchea)"', add
label define bpld_lbl 51200 `"Indonesia"', add
label define bpld_lbl 51210 `"East Indies"', add
label define bpld_lbl 51220 `"East Timor"', add
label define bpld_lbl 51300 `"Laos"', add
label define bpld_lbl 51400 `"Malaysia"', add
label define bpld_lbl 51500 `"Philippines"', add
label define bpld_lbl 51600 `"Singapore"', add
label define bpld_lbl 51700 `"Thailand"', add
label define bpld_lbl 51800 `"Vietnam"', add
label define bpld_lbl 51900 `"Southeast Asia, ns"', add
label define bpld_lbl 51910 `"Indochina, ns"', add
label define bpld_lbl 52000 `"Afghanistan"', add
label define bpld_lbl 52100 `"India"', add
label define bpld_lbl 52110 `"Bangladesh"', add
label define bpld_lbl 52120 `"Bhutan"', add
label define bpld_lbl 52130 `"Burma (Myanmar)"', add
label define bpld_lbl 52140 `"Pakistan"', add
label define bpld_lbl 52150 `"Sri Lanka (Ceylon)"', add
label define bpld_lbl 52200 `"Iran"', add
label define bpld_lbl 52300 `"Maldives"', add
label define bpld_lbl 52400 `"Nepal"', add
label define bpld_lbl 53000 `"Bahrain"', add
label define bpld_lbl 53100 `"Cyprus"', add
label define bpld_lbl 53200 `"Iraq"', add
label define bpld_lbl 53210 `"Mesopotamia"', add
label define bpld_lbl 53300 `"Iraq/Saudi Arabia"', add
label define bpld_lbl 53400 `"Israel/Palestine"', add
label define bpld_lbl 53410 `"Gaza Strip"', add
label define bpld_lbl 53420 `"Palestine"', add
label define bpld_lbl 53430 `"West Bank"', add
label define bpld_lbl 53440 `"Israel"', add
label define bpld_lbl 53500 `"Jordan"', add
label define bpld_lbl 53600 `"Kuwait"', add
label define bpld_lbl 53700 `"Lebanon"', add
label define bpld_lbl 53800 `"Oman"', add
label define bpld_lbl 53900 `"Qatar"', add
label define bpld_lbl 54000 `"Saudi Arabia"', add
label define bpld_lbl 54100 `"Syria"', add
label define bpld_lbl 54200 `"Turkey"', add
label define bpld_lbl 54210 `"European Turkey"', add
label define bpld_lbl 54220 `"Asian Turkey"', add
label define bpld_lbl 54300 `"United Arab Emirates"', add
label define bpld_lbl 54400 `"Yemen Arab Republic (North)"', add
label define bpld_lbl 54500 `"Yemen, PDR (South)"', add
label define bpld_lbl 54600 `"Persian Gulf States, ns"', add
label define bpld_lbl 54700 `"Middle East, ns"', add
label define bpld_lbl 54800 `"Southwest Asia, nec/ns"', add
label define bpld_lbl 54900 `"Asia Minor, ns"', add
label define bpld_lbl 55000 `"South Asia, nec"', add
label define bpld_lbl 59900 `"Asia, nec/ns"', add
label define bpld_lbl 60000 `"Africa"', add
label define bpld_lbl 60010 `"Northern Africa"', add
label define bpld_lbl 60011 `"Algeria"', add
label define bpld_lbl 60012 `"Egypt/United Arab Rep."', add
label define bpld_lbl 60013 `"Libya"', add
label define bpld_lbl 60014 `"Morocco"', add
label define bpld_lbl 60015 `"Sudan"', add
label define bpld_lbl 60016 `"Tunisia"', add
label define bpld_lbl 60017 `"Western Sahara"', add
label define bpld_lbl 60019 `"North Africa, ns"', add
label define bpld_lbl 60020 `"Benin"', add
label define bpld_lbl 60021 `"Burkina Faso"', add
label define bpld_lbl 60022 `"Gambia"', add
label define bpld_lbl 60023 `"Ghana"', add
label define bpld_lbl 60024 `"Guinea"', add
label define bpld_lbl 60025 `"Guinea-Bissau"', add
label define bpld_lbl 60026 `"Ivory Coast"', add
label define bpld_lbl 60027 `"Liberia"', add
label define bpld_lbl 60028 `"Mali"', add
label define bpld_lbl 60029 `"Mauritania"', add
label define bpld_lbl 60030 `"Niger"', add
label define bpld_lbl 60031 `"Nigeria"', add
label define bpld_lbl 60032 `"Senegal"', add
label define bpld_lbl 60033 `"Sierra Leone"', add
label define bpld_lbl 60034 `"Togo"', add
label define bpld_lbl 60038 `"Western Africa, ns"', add
label define bpld_lbl 60039 `"French West Africa, ns"', add
label define bpld_lbl 60040 `"British Indian Ocean Territory"', add
label define bpld_lbl 60041 `"Burundi"', add
label define bpld_lbl 60042 `"Comoros"', add
label define bpld_lbl 60043 `"Djibouti"', add
label define bpld_lbl 60044 `"Ethiopia"', add
label define bpld_lbl 60045 `"Kenya"', add
label define bpld_lbl 60046 `"Madagascar"', add
label define bpld_lbl 60047 `"Malawi"', add
label define bpld_lbl 60048 `"Mauritius"', add
label define bpld_lbl 60049 `"Mozambique"', add
label define bpld_lbl 60050 `"Reunion"', add
label define bpld_lbl 60051 `"Rwanda"', add
label define bpld_lbl 60052 `"Seychelles"', add
label define bpld_lbl 60053 `"Somalia"', add
label define bpld_lbl 60054 `"Tanzania"', add
label define bpld_lbl 60055 `"Uganda"', add
label define bpld_lbl 60056 `"Zambia"', add
label define bpld_lbl 60057 `"Zimbabwe"', add
label define bpld_lbl 60058 `"Bassas de India"', add
label define bpld_lbl 60059 `"Europa"', add
label define bpld_lbl 60060 `"Gloriosos"', add
label define bpld_lbl 60061 `"Juan de Nova"', add
label define bpld_lbl 60062 `"Mayotte"', add
label define bpld_lbl 60063 `"Tromelin"', add
label define bpld_lbl 60064 `"Eastern Africa, nec/ns"', add
label define bpld_lbl 60065 `"Eritrea"', add
label define bpld_lbl 60066 `"South Sudan"', add
label define bpld_lbl 60070 `"Central Africa"', add
label define bpld_lbl 60071 `"Angola"', add
label define bpld_lbl 60072 `"Cameroon"', add
label define bpld_lbl 60073 `"Central African Republic"', add
label define bpld_lbl 60074 `"Chad"', add
label define bpld_lbl 60075 `"Congo"', add
label define bpld_lbl 60076 `"Equatorial Guinea"', add
label define bpld_lbl 60077 `"Gabon"', add
label define bpld_lbl 60078 `"Sao Tome and Principe"', add
label define bpld_lbl 60079 `"Zaire"', add
label define bpld_lbl 60080 `"Central Africa, ns"', add
label define bpld_lbl 60081 `"Equatorial Africa, ns"', add
label define bpld_lbl 60082 `"French Equatorial Africa, ns"', add
label define bpld_lbl 60090 `"Southern Africa"', add
label define bpld_lbl 60091 `"Botswana"', add
label define bpld_lbl 60092 `"Lesotho"', add
label define bpld_lbl 60093 `"Namibia"', add
label define bpld_lbl 60094 `"South Africa (Union of)"', add
label define bpld_lbl 60095 `"Swaziland"', add
label define bpld_lbl 60096 `"Southern Africa, ns"', add
label define bpld_lbl 60099 `"Africa, ns/nec"', add
label define bpld_lbl 70000 `"Australia and New Zealand"', add
label define bpld_lbl 70010 `"Australia"', add
label define bpld_lbl 70011 `"Ashmore and Cartier Islands"', add
label define bpld_lbl 70012 `"Coral Sea Islands Territory"', add
label define bpld_lbl 70013 `"Christmas Island"', add
label define bpld_lbl 70014 `"Cocos Islands"', add
label define bpld_lbl 70020 `"New Zealand"', add
label define bpld_lbl 71000 `"Pacific Islands"', add
label define bpld_lbl 71010 `"New Caledonia"', add
label define bpld_lbl 71012 `"Papua New Guinea"', add
label define bpld_lbl 71013 `"Solomon Islands"', add
label define bpld_lbl 71014 `"Vanuatu (New Hebrides)"', add
label define bpld_lbl 71015 `"Fiji"', add
label define bpld_lbl 71016 `"Melanesia, ns"', add
label define bpld_lbl 71017 `"Norfolk Islands"', add
label define bpld_lbl 71018 `"Niue"', add
label define bpld_lbl 71020 `"Cook Islands"', add
label define bpld_lbl 71022 `"French Polynesia"', add
label define bpld_lbl 71023 `"Tonga"', add
label define bpld_lbl 71024 `"Wallis and Futuna Islands"', add
label define bpld_lbl 71025 `"Western Samoa"', add
label define bpld_lbl 71026 `"Pitcairn Island"', add
label define bpld_lbl 71027 `"Tokelau"', add
label define bpld_lbl 71028 `"Tuvalu"', add
label define bpld_lbl 71029 `"Polynesia, ns"', add
label define bpld_lbl 71032 `"Kiribati"', add
label define bpld_lbl 71033 `"Canton and Enderbury"', add
label define bpld_lbl 71034 `"Nauru"', add
label define bpld_lbl 71039 `"Micronesia, ns"', add
label define bpld_lbl 71040 `"US Pacific Trust Territories"', add
label define bpld_lbl 71041 `"Marshall Islands"', add
label define bpld_lbl 71042 `"Micronesia"', add
label define bpld_lbl 71043 `"Kosrae"', add
label define bpld_lbl 71044 `"Pohnpei"', add
label define bpld_lbl 71045 `"Truk"', add
label define bpld_lbl 71046 `"Yap"', add
label define bpld_lbl 71047 `"Northern Mariana Islands"', add
label define bpld_lbl 71048 `"Palau"', add
label define bpld_lbl 71049 `"Pacific Trust Terr, ns"', add
label define bpld_lbl 71050 `"Clipperton Island"', add
label define bpld_lbl 71090 `"Oceania, ns/nec"', add
label define bpld_lbl 80000 `"Antarctica, ns/nec"', add
label define bpld_lbl 80010 `"Bouvet Islands"', add
label define bpld_lbl 80020 `"British Antarctic Terr."', add
label define bpld_lbl 80030 `"Dronning Maud Land"', add
label define bpld_lbl 80040 `"French Southern and Antarctic Lands"', add
label define bpld_lbl 80050 `"Heard and McDonald Islands"', add
label define bpld_lbl 90000 `"Abroad (unknown) or at sea"', add
label define bpld_lbl 90010 `"Abroad, ns"', add
label define bpld_lbl 90011 `"Abroad (US citizen)"', add
label define bpld_lbl 90020 `"At sea"', add
label define bpld_lbl 90021 `"At sea (US citizen)"', add
label define bpld_lbl 90022 `"At sea or abroad (U.S. citizen)"', add
label define bpld_lbl 95000 `"Other n.e.c."', add
label define bpld_lbl 99700 `"Unknown"', add
label define bpld_lbl 99900 `"Missing/blank"', add
label values bpld bpld_lbl

label define mbpl_lbl 000 `"Not Applicable"'
label define mbpl_lbl 001 `"Alabama"', add
label define mbpl_lbl 002 `"Alaska"', add
label define mbpl_lbl 004 `"Arizona"', add
label define mbpl_lbl 005 `"Arkansas"', add
label define mbpl_lbl 006 `"California"', add
label define mbpl_lbl 008 `"Colorado"', add
label define mbpl_lbl 009 `"Connecticut"', add
label define mbpl_lbl 010 `"Delaware"', add
label define mbpl_lbl 011 `"District of Columbia"', add
label define mbpl_lbl 012 `"Florida"', add
label define mbpl_lbl 013 `"Georgia"', add
label define mbpl_lbl 015 `"Hawaii"', add
label define mbpl_lbl 016 `"Idaho"', add
label define mbpl_lbl 017 `"Illinois"', add
label define mbpl_lbl 018 `"Indiana"', add
label define mbpl_lbl 019 `"Iowa"', add
label define mbpl_lbl 020 `"Kansas"', add
label define mbpl_lbl 021 `"Kentucky"', add
label define mbpl_lbl 022 `"Louisiana"', add
label define mbpl_lbl 023 `"Maine"', add
label define mbpl_lbl 024 `"Maryland"', add
label define mbpl_lbl 025 `"Massachusetts"', add
label define mbpl_lbl 026 `"Michigan"', add
label define mbpl_lbl 027 `"Minnesota"', add
label define mbpl_lbl 028 `"Mississippi"', add
label define mbpl_lbl 029 `"Missouri"', add
label define mbpl_lbl 030 `"Montana"', add
label define mbpl_lbl 031 `"Nebraska"', add
label define mbpl_lbl 032 `"Nevada"', add
label define mbpl_lbl 033 `"New Hampshire"', add
label define mbpl_lbl 034 `"New Jersey"', add
label define mbpl_lbl 035 `"New Mexico"', add
label define mbpl_lbl 036 `"New York"', add
label define mbpl_lbl 037 `"North Carolina"', add
label define mbpl_lbl 038 `"North Dakota"', add
label define mbpl_lbl 039 `"Ohio"', add
label define mbpl_lbl 040 `"Oklahoma"', add
label define mbpl_lbl 041 `"Oregon"', add
label define mbpl_lbl 042 `"Pennsylvania"', add
label define mbpl_lbl 044 `"Rhode Island"', add
label define mbpl_lbl 045 `"South Carolina"', add
label define mbpl_lbl 046 `"South Dakota"', add
label define mbpl_lbl 047 `"Tennessee"', add
label define mbpl_lbl 048 `"Texas"', add
label define mbpl_lbl 049 `"Utah"', add
label define mbpl_lbl 050 `"Vermont"', add
label define mbpl_lbl 051 `"Virginia"', add
label define mbpl_lbl 053 `"Washington"', add
label define mbpl_lbl 054 `"West Virginia"', add
label define mbpl_lbl 055 `"Wisconsin"', add
label define mbpl_lbl 056 `"Wyoming"', add
label define mbpl_lbl 090 `"Native American"', add
label define mbpl_lbl 099 `"United States, ns"', add
label define mbpl_lbl 100 `"American Samoa"', add
label define mbpl_lbl 105 `"Guam"', add
label define mbpl_lbl 110 `"Puerto Rico"', add
label define mbpl_lbl 115 `"U.S. Virgin Islands"', add
label define mbpl_lbl 120 `"Other US Possessions"', add
label define mbpl_lbl 150 `"Canada"', add
label define mbpl_lbl 155 `"St. Pierre and Miquelon"', add
label define mbpl_lbl 160 `"Atlantic Islands"', add
label define mbpl_lbl 199 `"North America, n.s."', add
label define mbpl_lbl 200 `"Mexico"', add
label define mbpl_lbl 210 `"Central America"', add
label define mbpl_lbl 250 `"Cuba"', add
label define mbpl_lbl 260 `"West Indies"', add
label define mbpl_lbl 299 `"Americas, n.s."', add
label define mbpl_lbl 300 `"SOUTH AMERICA"', add
label define mbpl_lbl 400 `"Denmark"', add
label define mbpl_lbl 401 `"Finland"', add
label define mbpl_lbl 402 `"Iceland"', add
label define mbpl_lbl 403 `"Lapland, n.s."', add
label define mbpl_lbl 404 `"Norway"', add
label define mbpl_lbl 405 `"Sweden"', add
label define mbpl_lbl 410 `"England"', add
label define mbpl_lbl 411 `"Scotland"', add
label define mbpl_lbl 412 `"Wales"', add
label define mbpl_lbl 413 `"United Kingdom, ns"', add
label define mbpl_lbl 414 `"Ireland"', add
label define mbpl_lbl 419 `"Northern Europe, ns"', add
label define mbpl_lbl 420 `"Belgium"', add
label define mbpl_lbl 421 `"France"', add
label define mbpl_lbl 422 `"Liechtenstein"', add
label define mbpl_lbl 423 `"Luxembourg"', add
label define mbpl_lbl 424 `"Monaco"', add
label define mbpl_lbl 425 `"Netherlands"', add
label define mbpl_lbl 426 `"Switzerland"', add
label define mbpl_lbl 429 `"Western Europe, ns"', add
label define mbpl_lbl 430 `"Albania"', add
label define mbpl_lbl 431 `"Andorra"', add
label define mbpl_lbl 432 `"Gibraltar"', add
label define mbpl_lbl 433 `"Greece"', add
label define mbpl_lbl 434 `"Italy"', add
label define mbpl_lbl 435 `"Malta"', add
label define mbpl_lbl 436 `"Portugal"', add
label define mbpl_lbl 437 `"San Marino"', add
label define mbpl_lbl 438 `"Spain"', add
label define mbpl_lbl 439 `"Vatican City"', add
label define mbpl_lbl 440 `"Southern Europe, n.s."', add
label define mbpl_lbl 450 `"Austria"', add
label define mbpl_lbl 451 `"Bulgaria"', add
label define mbpl_lbl 452 `"Czechoslovakia"', add
label define mbpl_lbl 453 `"Germany"', add
label define mbpl_lbl 454 `"Hungary"', add
label define mbpl_lbl 455 `"Poland"', add
label define mbpl_lbl 456 `"Romania"', add
label define mbpl_lbl 457 `"Yugoslavia"', add
label define mbpl_lbl 458 `"Central Europe, ns"', add
label define mbpl_lbl 459 `"Eastern Europe, n.s."', add
label define mbpl_lbl 460 `"Estonia"', add
label define mbpl_lbl 461 `"Latvia"', add
label define mbpl_lbl 462 `"Lithuania"', add
label define mbpl_lbl 463 `"Baltic States, ns"', add
label define mbpl_lbl 465 `"Other USSR/Russia"', add
label define mbpl_lbl 499 `"Europe, nec/ns"', add
label define mbpl_lbl 500 `"China"', add
label define mbpl_lbl 501 `"Japan"', add
label define mbpl_lbl 502 `"Korea"', add
label define mbpl_lbl 509 `"East Asia, n.s."', add
label define mbpl_lbl 510 `"Brunei"', add
label define mbpl_lbl 511 `"Cambodia (Kampuchea)"', add
label define mbpl_lbl 512 `"Indonesia"', add
label define mbpl_lbl 513 `"Laos"', add
label define mbpl_lbl 514 `"Malaysia"', add
label define mbpl_lbl 515 `"Philippines"', add
label define mbpl_lbl 516 `"Singapore"', add
label define mbpl_lbl 517 `"Thailand"', add
label define mbpl_lbl 518 `"Vietnam"', add
label define mbpl_lbl 519 `"Southeast Asia, ns"', add
label define mbpl_lbl 520 `"Afghanistan"', add
label define mbpl_lbl 521 `"India"', add
label define mbpl_lbl 522 `"Iran"', add
label define mbpl_lbl 523 `"Maldives"', add
label define mbpl_lbl 524 `"Nepal"', add
label define mbpl_lbl 530 `"Bahrain"', add
label define mbpl_lbl 531 `"Cyprus"', add
label define mbpl_lbl 532 `"Iraq"', add
label define mbpl_lbl 533 `"Iraq/Saudi Arabia"', add
label define mbpl_lbl 534 `"Israel/Palestine"', add
label define mbpl_lbl 535 `"Jordan"', add
label define mbpl_lbl 536 `"Kuwait"', add
label define mbpl_lbl 537 `"Lebanon"', add
label define mbpl_lbl 538 `"Oman"', add
label define mbpl_lbl 539 `"Qatar"', add
label define mbpl_lbl 540 `"Saudi Arabia"', add
label define mbpl_lbl 541 `"Syria"', add
label define mbpl_lbl 542 `"Turkey"', add
label define mbpl_lbl 543 `"United Arab Emirates"', add
label define mbpl_lbl 544 `"Yemen Arab Republic (North)"', add
label define mbpl_lbl 545 `"Yemen, PDR (South)"', add
label define mbpl_lbl 546 `"Persian Gulf States, n.s."', add
label define mbpl_lbl 547 `"Middle East, n.s."', add
label define mbpl_lbl 548 `"Southwest Asia, nec/ns"', add
label define mbpl_lbl 549 `"Asia Minor, n.s."', add
label define mbpl_lbl 550 `"South Asia, n.e.c."', add
label define mbpl_lbl 599 `"Asia, nec/ns"', add
label define mbpl_lbl 600 `"AFRICA"', add
label define mbpl_lbl 700 `"Australia and New Zealand"', add
label define mbpl_lbl 710 `"Pacific Islands"', add
label define mbpl_lbl 900 `"Abroad (unknown) or at sea"', add
label define mbpl_lbl 950 `"Other n.e.c."', add
label define mbpl_lbl 997 `"Unknown"', add
label define mbpl_lbl 999 `"Missing/blank"', add
label values mbpl mbpl_lbl

label define mbpld_lbl 00000 `"Not Applicable"'
label define mbpld_lbl 00100 `"Alabama"', add
label define mbpld_lbl 00200 `"Alaska"', add
label define mbpld_lbl 00400 `"Arizona"', add
label define mbpld_lbl 00500 `"Arkansas"', add
label define mbpld_lbl 00600 `"California"', add
label define mbpld_lbl 00800 `"Colorado"', add
label define mbpld_lbl 00810 `"Colorado Territory"', add
label define mbpld_lbl 00900 `"Connecticut"', add
label define mbpld_lbl 01000 `"Delaware"', add
label define mbpld_lbl 01100 `"District of Columbia"', add
label define mbpld_lbl 01200 `"Florida"', add
label define mbpld_lbl 01300 `"Georgia"', add
label define mbpld_lbl 01500 `"Hawaii"', add
label define mbpld_lbl 01600 `"Idaho"', add
label define mbpld_lbl 01610 `"Idaho Territory"', add
label define mbpld_lbl 01700 `"Illinois"', add
label define mbpld_lbl 01800 `"Indiana"', add
label define mbpld_lbl 01900 `"Iowa"', add
label define mbpld_lbl 02000 `"Kansas"', add
label define mbpld_lbl 02100 `"Kentucky"', add
label define mbpld_lbl 02200 `"Louisiana"', add
label define mbpld_lbl 02300 `"Maine"', add
label define mbpld_lbl 02400 `"Maryland"', add
label define mbpld_lbl 02500 `"Massachusetts"', add
label define mbpld_lbl 02600 `"Michigan"', add
label define mbpld_lbl 02700 `"Minnesota"', add
label define mbpld_lbl 02800 `"Mississippi"', add
label define mbpld_lbl 02900 `"Missouri"', add
label define mbpld_lbl 03000 `"Montana"', add
label define mbpld_lbl 03010 `"Montana Territory"', add
label define mbpld_lbl 03100 `"Nebraska"', add
label define mbpld_lbl 03110 `"Nebraska Territory"', add
label define mbpld_lbl 03200 `"Nevada"', add
label define mbpld_lbl 03210 `"Nevada Territory"', add
label define mbpld_lbl 03300 `"New Hampshire"', add
label define mbpld_lbl 03400 `"New Jersey"', add
label define mbpld_lbl 03500 `"New Mexico"', add
label define mbpld_lbl 03510 `"New Mexico Territory"', add
label define mbpld_lbl 03600 `"New York"', add
label define mbpld_lbl 03700 `"North Carolina"', add
label define mbpld_lbl 03800 `"North Dakota"', add
label define mbpld_lbl 03900 `"Ohio"', add
label define mbpld_lbl 04000 `"Oklahoma"', add
label define mbpld_lbl 04010 `"Indian Territory"', add
label define mbpld_lbl 04100 `"Oregon"', add
label define mbpld_lbl 04200 `"Pennsylvania"', add
label define mbpld_lbl 04400 `"Rhode Island"', add
label define mbpld_lbl 04500 `"South Carolina"', add
label define mbpld_lbl 04600 `"South Dakota"', add
label define mbpld_lbl 04610 `"Dakota Territory"', add
label define mbpld_lbl 04700 `"Tennessee"', add
label define mbpld_lbl 04800 `"Texas"', add
label define mbpld_lbl 04900 `"Utah"', add
label define mbpld_lbl 04910 `"Utah Territory"', add
label define mbpld_lbl 05000 `"Vermont"', add
label define mbpld_lbl 05100 `"Virginia"', add
label define mbpld_lbl 05300 `"Washington"', add
label define mbpld_lbl 05310 `"Washington Territory"', add
label define mbpld_lbl 05400 `"West Virginia"', add
label define mbpld_lbl 05500 `"Wisconsin"', add
label define mbpld_lbl 05600 `"Wyoming"', add
label define mbpld_lbl 05610 `"Wyoming Territory"', add
label define mbpld_lbl 09000 `"Native American"', add
label define mbpld_lbl 09900 `"United States, n.s."', add
label define mbpld_lbl 10000 `"American Samoa"', add
label define mbpld_lbl 10010 `"Samoa, 1940-1950"', add
label define mbpld_lbl 10500 `"Guam"', add
label define mbpld_lbl 11000 `"Puerto Rico"', add
label define mbpld_lbl 11500 `"U.S. Virgin Islands"', add
label define mbpld_lbl 11510 `"St. Croix"', add
label define mbpld_lbl 11520 `"St. John"', add
label define mbpld_lbl 11530 `"St. Thomas"', add
label define mbpld_lbl 12000 `"Other US Possessions"', add
label define mbpld_lbl 12010 `"Johnston Atoll"', add
label define mbpld_lbl 12020 `"Midway Islands"', add
label define mbpld_lbl 12030 `"Wake Island"', add
label define mbpld_lbl 12040 `"Other US Caribbean Islands"', add
label define mbpld_lbl 12041 `"Navassa Island"', add
label define mbpld_lbl 12050 `"Other US Pacific Is."', add
label define mbpld_lbl 12051 `"Baker Island"', add
label define mbpld_lbl 12052 `"Howland Island"', add
label define mbpld_lbl 12053 `"Jarvis Island"', add
label define mbpld_lbl 12054 `"Kingman Reef"', add
label define mbpld_lbl 12055 `"Palmyra Atoll"', add
label define mbpld_lbl 12056 `"Canton and Enderbury Island"', add
label define mbpld_lbl 12090 `"US outlying areas, ns"', add
label define mbpld_lbl 12091 `"US Possessions, n.s."', add
label define mbpld_lbl 12092 `"US territory, ns"', add
label define mbpld_lbl 15000 `"Canada"', add
label define mbpld_lbl 15010 `"English Canada"', add
label define mbpld_lbl 15011 `"British Columbia"', add
label define mbpld_lbl 15013 `"Alberta"', add
label define mbpld_lbl 15015 `"Saskatchewan"', add
label define mbpld_lbl 15017 `"Northwest"', add
label define mbpld_lbl 15019 `"Ruperts Land"', add
label define mbpld_lbl 15020 `"Manitoba"', add
label define mbpld_lbl 15021 `"Red River"', add
label define mbpld_lbl 15030 `"Ontario/Upper Canada"', add
label define mbpld_lbl 15031 `"Upper Canada"', add
label define mbpld_lbl 15032 `"Canada West"', add
label define mbpld_lbl 15040 `"New Brunswick"', add
label define mbpld_lbl 15050 `"Nova Scotia"', add
label define mbpld_lbl 15051 `"Cape Breton"', add
label define mbpld_lbl 15052 `"Halifax"', add
label define mbpld_lbl 15060 `"Prince Edward Island"', add
label define mbpld_lbl 15070 `"Newfoundland"', add
label define mbpld_lbl 15080 `"French Canada"', add
label define mbpld_lbl 15081 `"Quebec"', add
label define mbpld_lbl 15082 `"Lower Canada"', add
label define mbpld_lbl 15083 `"Canada East"', add
label define mbpld_lbl 15500 `"St. Pierre and Miquelon"', add
label define mbpld_lbl 16000 `"Atlantic Islands"', add
label define mbpld_lbl 16010 `"Bermuda"', add
label define mbpld_lbl 16020 `"Cape Verde"', add
label define mbpld_lbl 16030 `"Falkland Islands"', add
label define mbpld_lbl 16040 `"Greenland"', add
label define mbpld_lbl 16050 `"St. Helena and Ascension"', add
label define mbpld_lbl 16060 `"Canary Islands"', add
label define mbpld_lbl 19900 `"North America, n.s."', add
label define mbpld_lbl 20000 `"Mexico"', add
label define mbpld_lbl 21000 `"Central America"', add
label define mbpld_lbl 21010 `"Belize/British Honduras"', add
label define mbpld_lbl 21020 `"Costa Rica"', add
label define mbpld_lbl 21030 `"El Salvador"', add
label define mbpld_lbl 21040 `"Guatemala"', add
label define mbpld_lbl 21050 `"Honduras"', add
label define mbpld_lbl 21060 `"Nicaragua"', add
label define mbpld_lbl 21070 `"Panama"', add
label define mbpld_lbl 21071 `"Canal Zone"', add
label define mbpld_lbl 21090 `"Central America, ns"', add
label define mbpld_lbl 25000 `"Cuba"', add
label define mbpld_lbl 26000 `"West Indies"', add
label define mbpld_lbl 26010 `"Dominican Republic"', add
label define mbpld_lbl 26020 `"Haiti"', add
label define mbpld_lbl 26030 `"Jamaica"', add
label define mbpld_lbl 26040 `"British West Indies"', add
label define mbpld_lbl 26041 `"Anguilla"', add
label define mbpld_lbl 26042 `"Antigua-Barbuda"', add
label define mbpld_lbl 26043 `"Bahamas"', add
label define mbpld_lbl 26044 `"Barbados"', add
label define mbpld_lbl 26045 `"British Virgin Islands"', add
label define mbpld_lbl 26046 `"Anegada"', add
label define mbpld_lbl 26047 `"Cooper"', add
label define mbpld_lbl 26048 `"Jost Van Dyke"', add
label define mbpld_lbl 26049 `"Peter"', add
label define mbpld_lbl 26050 `"Tortola"', add
label define mbpld_lbl 26051 `"Virgin Gorda"', add
label define mbpld_lbl 26052 `"Br. Virgin Islands, ns"', add
label define mbpld_lbl 26053 `"Cayman Isles"', add
label define mbpld_lbl 26054 `"Dominica"', add
label define mbpld_lbl 26055 `"Grenada"', add
label define mbpld_lbl 26056 `"Montserrat"', add
label define mbpld_lbl 26057 `"St. Kitts-Nevis"', add
label define mbpld_lbl 26058 `"St. Lucia"', add
label define mbpld_lbl 26059 `"St. Vincent"', add
label define mbpld_lbl 26060 `"Trinidad and Tobago"', add
label define mbpld_lbl 26061 `"Turks and Caicos"', add
label define mbpld_lbl 26069 `"British West Indies, ns"', add
label define mbpld_lbl 26070 `"Other West Indies"', add
label define mbpld_lbl 26071 `"Aruba"', add
label define mbpld_lbl 26072 `"Netherlands Antilles"', add
label define mbpld_lbl 26073 `"Bonaire"', add
label define mbpld_lbl 26074 `"Curacao"', add
label define mbpld_lbl 26075 `"Dutch St. Maarten"', add
label define mbpld_lbl 26076 `"Saba"', add
label define mbpld_lbl 26077 `"St. Eustatius"', add
label define mbpld_lbl 26079 `"Dutch Caribbean, ns"', add
label define mbpld_lbl 26080 `"French St. Maarten"', add
label define mbpld_lbl 26081 `"Guadeloupe"', add
label define mbpld_lbl 26082 `"Martinique"', add
label define mbpld_lbl 26083 `"St. Barthelemy"', add
label define mbpld_lbl 26089 `"French Caribbean, ns"', add
label define mbpld_lbl 26090 `"Antilles, n.s."', add
label define mbpld_lbl 26091 `"Caribbean, n.s. / n.e.c."', add
label define mbpld_lbl 26092 `"Latin America, ns"', add
label define mbpld_lbl 26093 `"Leeward Islands, n.s."', add
label define mbpld_lbl 26094 `"West Indies, ns"', add
label define mbpld_lbl 26095 `"Winward Islands"', add
label define mbpld_lbl 29900 `"Americas, ns"', add
label define mbpld_lbl 30000 `"SOUTH AMERICA"', add
label define mbpld_lbl 30005 `"Argentina"', add
label define mbpld_lbl 30010 `"Bolivia"', add
label define mbpld_lbl 30015 `"Brazil"', add
label define mbpld_lbl 30020 `"Chile"', add
label define mbpld_lbl 30025 `"Colombia"', add
label define mbpld_lbl 30030 `"Ecuador"', add
label define mbpld_lbl 30035 `"French Guiana"', add
label define mbpld_lbl 30040 `"Guyana/British Guiana"', add
label define mbpld_lbl 30045 `"Paraguay"', add
label define mbpld_lbl 30050 `"Peru"', add
label define mbpld_lbl 30055 `"Suriname"', add
label define mbpld_lbl 30060 `"Uruguay"', add
label define mbpld_lbl 30065 `"Venezuela"', add
label define mbpld_lbl 30090 `"South America, n.s."', add
label define mbpld_lbl 30091 `"South and Central America, n.s."', add
label define mbpld_lbl 40000 `"Denmark"', add
label define mbpld_lbl 40010 `"Faroe Islands"', add
label define mbpld_lbl 40100 `"Finland"', add
label define mbpld_lbl 40200 `"Iceland"', add
label define mbpld_lbl 40300 `"Lapland, ns"', add
label define mbpld_lbl 40400 `"Norway"', add
label define mbpld_lbl 40410 `"Svalbard and Jan Meyen"', add
label define mbpld_lbl 40411 `"Svalbard"', add
label define mbpld_lbl 40412 `"Jan Meyen"', add
label define mbpld_lbl 40500 `"Sweden"', add
label define mbpld_lbl 41000 `"England"', add
label define mbpld_lbl 41010 `"Channel Islands"', add
label define mbpld_lbl 41011 `"Guernsey"', add
label define mbpld_lbl 41012 `"Jersey"', add
label define mbpld_lbl 41020 `"Isle of Man"', add
label define mbpld_lbl 41100 `"Scotland"', add
label define mbpld_lbl 41200 `"Wales"', add
label define mbpld_lbl 41300 `"United Kingdom, n.s."', add
label define mbpld_lbl 41400 `"Ireland"', add
label define mbpld_lbl 41410 `"Northern Ireland"', add
label define mbpld_lbl 41900 `"Northern Europe, ns"', add
label define mbpld_lbl 42000 `"Belgium"', add
label define mbpld_lbl 42100 `"France"', add
label define mbpld_lbl 42110 `"Alsace-Lorraine"', add
label define mbpld_lbl 42111 `"Alsace"', add
label define mbpld_lbl 42112 `"Lorraine"', add
label define mbpld_lbl 42200 `"Liechtenstein"', add
label define mbpld_lbl 42300 `"Luxembourg"', add
label define mbpld_lbl 42400 `"Monaco"', add
label define mbpld_lbl 42500 `"Netherlands"', add
label define mbpld_lbl 42600 `"Switzerland"', add
label define mbpld_lbl 42900 `"Western Euproe, ns"', add
label define mbpld_lbl 43000 `"Albania"', add
label define mbpld_lbl 43100 `"Andorra"', add
label define mbpld_lbl 43200 `"Gibraltar"', add
label define mbpld_lbl 43300 `"Greece"', add
label define mbpld_lbl 43310 `"Dodecanese Islands"', add
label define mbpld_lbl 43320 `"Turkey Greece"', add
label define mbpld_lbl 43330 `"Macedonia"', add
label define mbpld_lbl 43400 `"Italy"', add
label define mbpld_lbl 43500 `"Malta"', add
label define mbpld_lbl 43600 `"Portugal"', add
label define mbpld_lbl 43610 `"Azores"', add
label define mbpld_lbl 43620 `"Madeira Islands"', add
label define mbpld_lbl 43630 `"Cape Verde Islands"', add
label define mbpld_lbl 43640 `"St. Miguel"', add
label define mbpld_lbl 43700 `"San Marino"', add
label define mbpld_lbl 43800 `"Spain"', add
label define mbpld_lbl 43900 `"Vatican City"', add
label define mbpld_lbl 44000 `"Southern Europe, ns"', add
label define mbpld_lbl 45000 `"Austria"', add
label define mbpld_lbl 45010 `"Austria-Hungary"', add
label define mbpld_lbl 45020 `"Austria-Graz"', add
label define mbpld_lbl 45030 `"Austria-Linz"', add
label define mbpld_lbl 45040 `"Austria-Salzburg"', add
label define mbpld_lbl 45050 `"Austria-Tyrol"', add
label define mbpld_lbl 45060 `"Austria-Vienna"', add
label define mbpld_lbl 45070 `"Austria-Kaernten"', add
label define mbpld_lbl 45080 `"Austria-Neustadt"', add
label define mbpld_lbl 45100 `"Bulgaria"', add
label define mbpld_lbl 45200 `"Czechoslovakia"', add
label define mbpld_lbl 45210 `"Bohemia"', add
label define mbpld_lbl 45211 `"Bohemia-Moravia"', add
label define mbpld_lbl 45212 `"Slovakia"', add
label define mbpld_lbl 45213 `"Czech Republic"', add
label define mbpld_lbl 45300 `"Germany"', add
label define mbpld_lbl 45301 `"Berlin"', add
label define mbpld_lbl 45310 `"West Germany"', add
label define mbpld_lbl 45311 `"Baden"', add
label define mbpld_lbl 45312 `"Bavaria"', add
label define mbpld_lbl 45313 `"Bremen"', add
label define mbpld_lbl 45314 `"Braunschweig"', add
label define mbpld_lbl 45315 `"Hamburg"', add
label define mbpld_lbl 45316 `"Hanover"', add
label define mbpld_lbl 45317 `"Hessen"', add
label define mbpld_lbl 45318 `"Hesse-Nassau"', add
label define mbpld_lbl 45319 `"Holstein"', add
label define mbpld_lbl 45320 `"Lippe"', add
label define mbpld_lbl 45321 `"Lubeck"', add
label define mbpld_lbl 45322 `"Oldenburg"', add
label define mbpld_lbl 45323 `"Rheinland"', add
label define mbpld_lbl 45324 `"Schleswig"', add
label define mbpld_lbl 45325 `"Schleswig-Holstein"', add
label define mbpld_lbl 45326 `"Schwarzburg"', add
label define mbpld_lbl 45327 `"Waldeck"', add
label define mbpld_lbl 45328 `"West Berlin"', add
label define mbpld_lbl 45329 `"Westphalia"', add
label define mbpld_lbl 45330 `"Wurttemberg"', add
label define mbpld_lbl 45331 `"Frankfurt"', add
label define mbpld_lbl 45332 `"Saarland"', add
label define mbpld_lbl 45333 `"Nordrhein-Westfalen"', add
label define mbpld_lbl 45340 `"East Germany"', add
label define mbpld_lbl 45341 `"Anhalt"', add
label define mbpld_lbl 45342 `"Brandenburg"', add
label define mbpld_lbl 45343 `"East Berlin"', add
label define mbpld_lbl 45344 `"Mecklenburg"', add
label define mbpld_lbl 45345 `"Sachsen-Altenburg"', add
label define mbpld_lbl 45346 `"Sachsen-Coburg"', add
label define mbpld_lbl 45347 `"Sachsen-Gotha"', add
label define mbpld_lbl 45348 `"Sachsen-Meiningen"', add
label define mbpld_lbl 45349 `"Sachsen-Weimar-Eisenach"', add
label define mbpld_lbl 45350 `"Saxony"', add
label define mbpld_lbl 45351 `"Schwerin"', add
label define mbpld_lbl 45352 `"Strelitz"', add
label define mbpld_lbl 45353 `"Thuringian States"', add
label define mbpld_lbl 45360 `"Prussia, n.e.c."', add
label define mbpld_lbl 45361 `"Hohenzollern"', add
label define mbpld_lbl 45362 `"Niedersachsen"', add
label define mbpld_lbl 45400 `"Hungary"', add
label define mbpld_lbl 45500 `"Poland"', add
label define mbpld_lbl 45510 `"Austrian Poland"', add
label define mbpld_lbl 45511 `"Galicia"', add
label define mbpld_lbl 45520 `"German Poland"', add
label define mbpld_lbl 45521 `"East Prussia"', add
label define mbpld_lbl 45522 `"Pomerania"', add
label define mbpld_lbl 45523 `"Posen"', add
label define mbpld_lbl 45524 `"Prussian Poland"', add
label define mbpld_lbl 45525 `"Silesia"', add
label define mbpld_lbl 45526 `"West Prussia"', add
label define mbpld_lbl 45530 `"Russian Poland"', add
label define mbpld_lbl 45600 `"Romania"', add
label define mbpld_lbl 45610 `"Transylvania"', add
label define mbpld_lbl 45700 `"Yugoslavia"', add
label define mbpld_lbl 45710 `"Croatia"', add
label define mbpld_lbl 45720 `"Montenegro"', add
label define mbpld_lbl 45730 `"Serbia"', add
label define mbpld_lbl 45740 `"Bosnia"', add
label define mbpld_lbl 45750 `"Dalmatia"', add
label define mbpld_lbl 45760 `"Slovonia"', add
label define mbpld_lbl 45770 `"Carniola"', add
label define mbpld_lbl 45780 `"Slovenia"', add
label define mbpld_lbl 45790 `"Kosovo"', add
label define mbpld_lbl 45800 `"Central Europe, n.s."', add
label define mbpld_lbl 45900 `"Eastern Europe, n.s."', add
label define mbpld_lbl 46000 `"Estonia"', add
label define mbpld_lbl 46100 `"Latvia"', add
label define mbpld_lbl 46200 `"Lithuania"', add
label define mbpld_lbl 46300 `"Baltic States, ns"', add
label define mbpld_lbl 46500 `"Other USSR/Russia"', add
label define mbpld_lbl 46510 `"Byelorussia"', add
label define mbpld_lbl 46520 `"Moldavia"', add
label define mbpld_lbl 46521 `"Bessarabia"', add
label define mbpld_lbl 46530 `"Ukraine"', add
label define mbpld_lbl 46540 `"Armenia"', add
label define mbpld_lbl 46541 `"Azerbaijan"', add
label define mbpld_lbl 46542 `"Republic of Georgia"', add
label define mbpld_lbl 46543 `"Kazakhstan"', add
label define mbpld_lbl 46544 `"Kirghizia"', add
label define mbpld_lbl 46545 `"Tadzhik"', add
label define mbpld_lbl 46546 `"Turkmenistan"', add
label define mbpld_lbl 46547 `"Uzbekistan"', add
label define mbpld_lbl 46548 `"Siberia"', add
label define mbpld_lbl 46590 `"USSR, ns"', add
label define mbpld_lbl 49900 `"Europe, n.e.c./n.s."', add
label define mbpld_lbl 50000 `"China"', add
label define mbpld_lbl 50010 `"Hong Kong"', add
label define mbpld_lbl 50020 `"Macau"', add
label define mbpld_lbl 50030 `"Mongolia"', add
label define mbpld_lbl 50040 `"Taiwan"', add
label define mbpld_lbl 50100 `"Japan"', add
label define mbpld_lbl 50200 `"Korea"', add
label define mbpld_lbl 50210 `"North Korea"', add
label define mbpld_lbl 50220 `"South Korea"', add
label define mbpld_lbl 50900 `"East Asia, n.s."', add
label define mbpld_lbl 51000 `"Brunei"', add
label define mbpld_lbl 51100 `"Cambodia (Kampuchea)"', add
label define mbpld_lbl 51200 `"Indonesia"', add
label define mbpld_lbl 51210 `"East Indies"', add
label define mbpld_lbl 51220 `"East Timor"', add
label define mbpld_lbl 51300 `"Laos"', add
label define mbpld_lbl 51400 `"Malaysia"', add
label define mbpld_lbl 51500 `"Philippines"', add
label define mbpld_lbl 51600 `"Singapore"', add
label define mbpld_lbl 51700 `"Thailand"', add
label define mbpld_lbl 51800 `"Vietnam"', add
label define mbpld_lbl 51900 `"Southeast Asia, ns"', add
label define mbpld_lbl 51910 `"Indochina, ns"', add
label define mbpld_lbl 52000 `"Afghanistan"', add
label define mbpld_lbl 52100 `"India"', add
label define mbpld_lbl 52110 `"Bangladesh"', add
label define mbpld_lbl 52120 `"Bhutan"', add
label define mbpld_lbl 52130 `"Burma (Myanmar)"', add
label define mbpld_lbl 52140 `"Pakistan"', add
label define mbpld_lbl 52150 `"Sri Lanka (Ceylon)"', add
label define mbpld_lbl 52200 `"Iran"', add
label define mbpld_lbl 52300 `"Maldives"', add
label define mbpld_lbl 52400 `"Nepal"', add
label define mbpld_lbl 53000 `"Bahrain"', add
label define mbpld_lbl 53100 `"Cyprus"', add
label define mbpld_lbl 53200 `"Iraq"', add
label define mbpld_lbl 53210 `"Mesopotamia"', add
label define mbpld_lbl 53300 `"Iraq/Saudi Arabia"', add
label define mbpld_lbl 53400 `"Israel/Palestine"', add
label define mbpld_lbl 53420 `"Palestine"', add
label define mbpld_lbl 53430 `"West Bank"', add
label define mbpld_lbl 53440 `"Israel"', add
label define mbpld_lbl 53410 `"Gaza Strip"', add
label define mbpld_lbl 53500 `"Jordan"', add
label define mbpld_lbl 53600 `"Kuwait"', add
label define mbpld_lbl 53700 `"Lebanon"', add
label define mbpld_lbl 53800 `"Oman"', add
label define mbpld_lbl 53900 `"Qatar"', add
label define mbpld_lbl 54000 `"Saudi Arabia"', add
label define mbpld_lbl 54100 `"Syria"', add
label define mbpld_lbl 54200 `"Turkey"', add
label define mbpld_lbl 54210 `"European Turkey"', add
label define mbpld_lbl 54220 `"Asian Turkey"', add
label define mbpld_lbl 54300 `"United Arab Emirates"', add
label define mbpld_lbl 54400 `"Yemen Arab Republic (North)"', add
label define mbpld_lbl 54500 `"Yemen, PDR (South)"', add
label define mbpld_lbl 54600 `"Persian Gulf States, ns"', add
label define mbpld_lbl 54700 `"Middle East, n.s."', add
label define mbpld_lbl 54800 `"Southwest Asia, nec/ns"', add
label define mbpld_lbl 54900 `"Asia Minor, n.s."', add
label define mbpld_lbl 55000 `"South Asia, n.e.c."', add
label define mbpld_lbl 59900 `"Asia, nec/ns"', add
label define mbpld_lbl 60000 `"AFRICA"', add
label define mbpld_lbl 60010 `"Northern Africa"', add
label define mbpld_lbl 60011 `"Algeria"', add
label define mbpld_lbl 60012 `"Egypt/United Arab Rep."', add
label define mbpld_lbl 60013 `"Libya"', add
label define mbpld_lbl 60014 `"Morocco"', add
label define mbpld_lbl 60015 `"Sudan"', add
label define mbpld_lbl 60016 `"Tunisia"', add
label define mbpld_lbl 60017 `"Western Sahara"', add
label define mbpld_lbl 60019 `"North Africa, ns"', add
label define mbpld_lbl 60020 `"Benin"', add
label define mbpld_lbl 60021 `"Burkina Faso"', add
label define mbpld_lbl 60022 `"Gambia"', add
label define mbpld_lbl 60023 `"Ghana"', add
label define mbpld_lbl 60024 `"Guinea"', add
label define mbpld_lbl 60025 `"Guinea-Bissau"', add
label define mbpld_lbl 60026 `"Ivory Coast"', add
label define mbpld_lbl 60027 `"Liberia"', add
label define mbpld_lbl 60028 `"Mali"', add
label define mbpld_lbl 60029 `"Mauritania"', add
label define mbpld_lbl 60030 `"Niger"', add
label define mbpld_lbl 60031 `"Nigeria"', add
label define mbpld_lbl 60032 `"Senegal"', add
label define mbpld_lbl 60033 `"Sierra Leone"', add
label define mbpld_lbl 60034 `"Togo"', add
label define mbpld_lbl 60038 `"Western Africa, n.s."', add
label define mbpld_lbl 60039 `"French West Africa, ns"', add
label define mbpld_lbl 60040 `"British Indian Ocean Territory"', add
label define mbpld_lbl 60041 `"Burundi"', add
label define mbpld_lbl 60042 `"Comoros"', add
label define mbpld_lbl 60043 `"Djibouti"', add
label define mbpld_lbl 60044 `"Ethiopia"', add
label define mbpld_lbl 60045 `"Kenya"', add
label define mbpld_lbl 60046 `"Madagascar"', add
label define mbpld_lbl 60047 `"Malawi"', add
label define mbpld_lbl 60048 `"Mauritius"', add
label define mbpld_lbl 60049 `"Mozambique"', add
label define mbpld_lbl 60050 `"Reunion"', add
label define mbpld_lbl 60051 `"Rwanda"', add
label define mbpld_lbl 60052 `"Seychelles"', add
label define mbpld_lbl 60053 `"Somalia"', add
label define mbpld_lbl 60054 `"Tanzania"', add
label define mbpld_lbl 60055 `"Uganda"', add
label define mbpld_lbl 60056 `"Zambia"', add
label define mbpld_lbl 60057 `"Zimbabwe"', add
label define mbpld_lbl 60058 `"Bassas de India"', add
label define mbpld_lbl 60059 `"Europa"', add
label define mbpld_lbl 60060 `"Gloriosos"', add
label define mbpld_lbl 60061 `"Juan de Nova"', add
label define mbpld_lbl 60062 `"Mayotte"', add
label define mbpld_lbl 60063 `"Tromelin"', add
label define mbpld_lbl 60064 `"Eastern Africa, nec/ns"', add
label define mbpld_lbl 60065 `"Eritrea"', add
label define mbpld_lbl 60070 `"Central Africa"', add
label define mbpld_lbl 60071 `"Angola"', add
label define mbpld_lbl 60072 `"Cameroon"', add
label define mbpld_lbl 60073 `"Central African Republic"', add
label define mbpld_lbl 60074 `"Chad"', add
label define mbpld_lbl 60075 `"Congo"', add
label define mbpld_lbl 60076 `"Equatorial Guinea"', add
label define mbpld_lbl 60077 `"Gabon"', add
label define mbpld_lbl 60078 `"Sao Tome and Principe"', add
label define mbpld_lbl 60079 `"Zaire"', add
label define mbpld_lbl 60080 `"Central Africa, ns"', add
label define mbpld_lbl 60081 `"Equatorial Africa, ns"', add
label define mbpld_lbl 60082 `"French Equatorial Africa, ns"', add
label define mbpld_lbl 60090 `"Southern Africa"', add
label define mbpld_lbl 60091 `"Botswana"', add
label define mbpld_lbl 60092 `"Lesotho"', add
label define mbpld_lbl 60093 `"Namibia"', add
label define mbpld_lbl 60094 `"South Africa (Union of)"', add
label define mbpld_lbl 60095 `"Swaziland"', add
label define mbpld_lbl 60096 `"Southern Africa, n.s."', add
label define mbpld_lbl 60099 `"Africa, ns/nec"', add
label define mbpld_lbl 70000 `"Australia and New Zealand"', add
label define mbpld_lbl 70010 `"Australia"', add
label define mbpld_lbl 70011 `"Ashmore and Cartier Islands"', add
label define mbpld_lbl 70012 `"Coral Sea Islands Territory"', add
label define mbpld_lbl 70013 `"Christmas Island"', add
label define mbpld_lbl 70014 `"Cocos Islands"', add
label define mbpld_lbl 70020 `"New Zealand"', add
label define mbpld_lbl 71000 `"Pacific Islands"', add
label define mbpld_lbl 71010 `"New Caledonia"', add
label define mbpld_lbl 71012 `"Papua New Guinea"', add
label define mbpld_lbl 71013 `"Solomon Islands"', add
label define mbpld_lbl 71014 `"Vanuatu (New Hebrides)"', add
label define mbpld_lbl 71015 `"Fiji"', add
label define mbpld_lbl 71016 `"Melanesia, ns"', add
label define mbpld_lbl 71017 `"Norfolk Islands"', add
label define mbpld_lbl 71018 `"Niue"', add
label define mbpld_lbl 71020 `"Cook Islands"', add
label define mbpld_lbl 71021 `"Fiji"', add
label define mbpld_lbl 71022 `"French Polynesia"', add
label define mbpld_lbl 71023 `"Tonga"', add
label define mbpld_lbl 71024 `"Wallis and Futuna Islands"', add
label define mbpld_lbl 71025 `"Western Samoa"', add
label define mbpld_lbl 71026 `"Pitcairn Island"', add
label define mbpld_lbl 71027 `"Tokelau"', add
label define mbpld_lbl 71028 `"Tuvalu"', add
label define mbpld_lbl 71029 `"Polynesia, n.s."', add
label define mbpld_lbl 71032 `"Kiribati"', add
label define mbpld_lbl 71033 `"Canton and Enderbury"', add
label define mbpld_lbl 71034 `"Nauru"', add
label define mbpld_lbl 71039 `"Micronesia, ns"', add
label define mbpld_lbl 71040 `"US Pacific Trust Territories"', add
label define mbpld_lbl 71041 `"Marshall Islands"', add
label define mbpld_lbl 71042 `"Micronesia"', add
label define mbpld_lbl 71043 `"Kosrae"', add
label define mbpld_lbl 71044 `"Pohnpei"', add
label define mbpld_lbl 71045 `"Truk"', add
label define mbpld_lbl 71046 `"Yap"', add
label define mbpld_lbl 71047 `"Northern Mariana Islands"', add
label define mbpld_lbl 71048 `"Palau"', add
label define mbpld_lbl 71049 `"Pacific Trust Terr, ns"', add
label define mbpld_lbl 71050 `"Clipperton Island"', add
label define mbpld_lbl 71090 `"Oceania, ns/nec"', add
label define mbpld_lbl 80000 `"Antarctica, ns/nec"', add
label define mbpld_lbl 80010 `"Bouvet Islands"', add
label define mbpld_lbl 80020 `"British Antarctic Terr."', add
label define mbpld_lbl 80030 `"Dronning Maud Land"', add
label define mbpld_lbl 80040 `"French Southern and Antarctic Lands"', add
label define mbpld_lbl 80050 `"Heard and McDonald Islands"', add
label define mbpld_lbl 90000 `"Abroad (unknown) or at sea"', add
label define mbpld_lbl 90010 `"Abroad, ns"', add
label define mbpld_lbl 90011 `"Abroad (US citizen)"', add
label define mbpld_lbl 90020 `"At sea"', add
label define mbpld_lbl 90021 `"At sea (US citizen)"', add
label define mbpld_lbl 90022 `"At sea or abroad (U.S. citizen)"', add
label define mbpld_lbl 95000 `"Other n.e.c."', add
label define mbpld_lbl 99700 `"Unknown"', add
label define mbpld_lbl 99900 `"Missing/blank"', add
label values mbpld mbpld_lbl

label define fbpl_lbl 000 `"Not Applicable"'
label define fbpl_lbl 001 `"Alabama"', add
label define fbpl_lbl 002 `"Alaska"', add
label define fbpl_lbl 004 `"Arizona"', add
label define fbpl_lbl 005 `"Arkansas"', add
label define fbpl_lbl 006 `"California"', add
label define fbpl_lbl 008 `"Colorado"', add
label define fbpl_lbl 009 `"Connecticut"', add
label define fbpl_lbl 010 `"Delaware"', add
label define fbpl_lbl 011 `"District of Columbia"', add
label define fbpl_lbl 012 `"Florida"', add
label define fbpl_lbl 013 `"Georgia"', add
label define fbpl_lbl 015 `"Hawaii"', add
label define fbpl_lbl 016 `"Idaho"', add
label define fbpl_lbl 017 `"Illinois"', add
label define fbpl_lbl 018 `"Indiana"', add
label define fbpl_lbl 019 `"Iowa"', add
label define fbpl_lbl 020 `"Kansas"', add
label define fbpl_lbl 021 `"Kentucky"', add
label define fbpl_lbl 022 `"Louisiana"', add
label define fbpl_lbl 023 `"Maine"', add
label define fbpl_lbl 024 `"Maryland"', add
label define fbpl_lbl 025 `"Massachusetts"', add
label define fbpl_lbl 026 `"Michigan"', add
label define fbpl_lbl 027 `"Minnesota"', add
label define fbpl_lbl 028 `"Mississippi"', add
label define fbpl_lbl 029 `"Missouri"', add
label define fbpl_lbl 030 `"Montana"', add
label define fbpl_lbl 031 `"Nebraska"', add
label define fbpl_lbl 032 `"Nevada"', add
label define fbpl_lbl 033 `"New Hampshire"', add
label define fbpl_lbl 034 `"New Jersey"', add
label define fbpl_lbl 035 `"New Mexico"', add
label define fbpl_lbl 036 `"New York"', add
label define fbpl_lbl 037 `"North Carolina"', add
label define fbpl_lbl 038 `"North Dakota"', add
label define fbpl_lbl 039 `"Ohio"', add
label define fbpl_lbl 040 `"Oklahoma"', add
label define fbpl_lbl 041 `"Oregon"', add
label define fbpl_lbl 042 `"Pennsylvania"', add
label define fbpl_lbl 044 `"Rhode Island"', add
label define fbpl_lbl 045 `"South Carolina"', add
label define fbpl_lbl 046 `"South Dakota"', add
label define fbpl_lbl 047 `"Tennessee"', add
label define fbpl_lbl 048 `"Texas"', add
label define fbpl_lbl 049 `"Utah"', add
label define fbpl_lbl 050 `"Vermont"', add
label define fbpl_lbl 051 `"Virginia"', add
label define fbpl_lbl 053 `"Washington"', add
label define fbpl_lbl 054 `"West Virginia"', add
label define fbpl_lbl 055 `"Wisconsin"', add
label define fbpl_lbl 056 `"Wyoming"', add
label define fbpl_lbl 090 `"Native American"', add
label define fbpl_lbl 099 `"United States, ns"', add
label define fbpl_lbl 100 `"American Samoa"', add
label define fbpl_lbl 105 `"Guam"', add
label define fbpl_lbl 110 `"Puerto Rico"', add
label define fbpl_lbl 115 `"US Virgin Islands"', add
label define fbpl_lbl 120 `"Other US Possessions"', add
label define fbpl_lbl 150 `"Canada"', add
label define fbpl_lbl 155 `"St Pierre and Miquelon"', add
label define fbpl_lbl 160 `"Atlantic Islands"', add
label define fbpl_lbl 199 `"North America, n.s."', add
label define fbpl_lbl 200 `"Mexico"', add
label define fbpl_lbl 210 `"Central America"', add
label define fbpl_lbl 250 `"Cuba"', add
label define fbpl_lbl 260 `"West Indies"', add
label define fbpl_lbl 299 `"Americas, n.s."', add
label define fbpl_lbl 300 `"SOUTH AMERICA"', add
label define fbpl_lbl 400 `"Denmark"', add
label define fbpl_lbl 401 `"Finland"', add
label define fbpl_lbl 402 `"Iceland"', add
label define fbpl_lbl 403 `"Lapland, n.s."', add
label define fbpl_lbl 404 `"Norway"', add
label define fbpl_lbl 405 `"Sweden"', add
label define fbpl_lbl 406 `"Svalbard"', add
label define fbpl_lbl 410 `"England"', add
label define fbpl_lbl 411 `"Scotland"', add
label define fbpl_lbl 412 `"Wales"', add
label define fbpl_lbl 413 `"United Kingdom, ns"', add
label define fbpl_lbl 414 `"Ireland"', add
label define fbpl_lbl 419 `"Northern Europe, ns"', add
label define fbpl_lbl 420 `"Belgium"', add
label define fbpl_lbl 421 `"France"', add
label define fbpl_lbl 422 `"Liechtenstein"', add
label define fbpl_lbl 423 `"Luxembourg"', add
label define fbpl_lbl 424 `"Monaco"', add
label define fbpl_lbl 425 `"Netherlands"', add
label define fbpl_lbl 426 `"Switzerland"', add
label define fbpl_lbl 429 `"Western Europe, ns"', add
label define fbpl_lbl 430 `"Albania"', add
label define fbpl_lbl 431 `"Andorra"', add
label define fbpl_lbl 432 `"Gibraltar"', add
label define fbpl_lbl 433 `"Greece"', add
label define fbpl_lbl 434 `"Italy"', add
label define fbpl_lbl 435 `"Malta"', add
label define fbpl_lbl 436 `"Portugal"', add
label define fbpl_lbl 437 `"San Marino"', add
label define fbpl_lbl 438 `"Spain"', add
label define fbpl_lbl 439 `"Vatican City"', add
label define fbpl_lbl 440 `"Southern Europe, n.s."', add
label define fbpl_lbl 450 `"Austria"', add
label define fbpl_lbl 451 `"Bulgaria"', add
label define fbpl_lbl 452 `"Czechoslovakia"', add
label define fbpl_lbl 453 `"Germany"', add
label define fbpl_lbl 454 `"Hungary"', add
label define fbpl_lbl 455 `"Poland"', add
label define fbpl_lbl 456 `"Romania"', add
label define fbpl_lbl 457 `"Yugoslavia"', add
label define fbpl_lbl 458 `"Central Europe, ns"', add
label define fbpl_lbl 459 `"Eastern Europe, ns"', add
label define fbpl_lbl 460 `"Estonia"', add
label define fbpl_lbl 461 `"Latvia"', add
label define fbpl_lbl 462 `"Lithuania"', add
label define fbpl_lbl 463 `"Baltic States, ns"', add
label define fbpl_lbl 465 `"Other USSR/Russia"', add
label define fbpl_lbl 499 `"Europe, nec/ns"', add
label define fbpl_lbl 500 `"China"', add
label define fbpl_lbl 501 `"Japan"', add
label define fbpl_lbl 502 `"Korea"', add
label define fbpl_lbl 510 `"Brunei"', add
label define fbpl_lbl 511 `"Cambodia (Kampuchea)"', add
label define fbpl_lbl 512 `"Indonesia"', add
label define fbpl_lbl 513 `"Laos"', add
label define fbpl_lbl 514 `"Malaysia"', add
label define fbpl_lbl 515 `"Philippines"', add
label define fbpl_lbl 516 `"Singapore"', add
label define fbpl_lbl 517 `"Thailand"', add
label define fbpl_lbl 518 `"Vietnam"', add
label define fbpl_lbl 519 `"Southeast Asia, ns"', add
label define fbpl_lbl 520 `"Afghanistan"', add
label define fbpl_lbl 521 `"India"', add
label define fbpl_lbl 522 `"Iran"', add
label define fbpl_lbl 523 `"Maldives"', add
label define fbpl_lbl 524 `"Nepal"', add
label define fbpl_lbl 530 `"Bahrain"', add
label define fbpl_lbl 531 `"Cyprus"', add
label define fbpl_lbl 532 `"Iraq"', add
label define fbpl_lbl 533 `"Iraq/Saudi Arabia"', add
label define fbpl_lbl 534 `"Israel/Palestine"', add
label define fbpl_lbl 535 `"Jordan"', add
label define fbpl_lbl 536 `"Kuwait"', add
label define fbpl_lbl 537 `"Lebanon"', add
label define fbpl_lbl 538 `"Oman"', add
label define fbpl_lbl 539 `"Qatar"', add
label define fbpl_lbl 540 `"Saudi Arabia"', add
label define fbpl_lbl 541 `"Syria"', add
label define fbpl_lbl 542 `"Turkey"', add
label define fbpl_lbl 543 `"United Arab Emirates"', add
label define fbpl_lbl 544 `"Yemen Arab Republic (North)"', add
label define fbpl_lbl 545 `"Yemen, PDR (South)"', add
label define fbpl_lbl 546 `"Persian Gulf States, n.s."', add
label define fbpl_lbl 547 `"Middle East, ns"', add
label define fbpl_lbl 548 `"Southwest Asia, nec/ns"', add
label define fbpl_lbl 549 `"Asia Minor, n.s."', add
label define fbpl_lbl 550 `"South Asia, n.e.c."', add
label define fbpl_lbl 599 `"Asia, nec/ns"', add
label define fbpl_lbl 600 `"AFRICA"', add
label define fbpl_lbl 700 `"Australia and New Zealand"', add
label define fbpl_lbl 710 `"Pacific Islands"', add
label define fbpl_lbl 900 `"Abroad (unknown) or at sea"', add
label define fbpl_lbl 950 `"Other n.e.c."', add
label define fbpl_lbl 997 `"Unknown"', add
label define fbpl_lbl 998 `"Illegible"', add
label define fbpl_lbl 999 `"Missing/blank"', add
label values fbpl fbpl_lbl

label define fbpld_lbl 00000 `"Not Applicable"'
label define fbpld_lbl 00100 `"Alabama"', add
label define fbpld_lbl 00200 `"Alaska"', add
label define fbpld_lbl 00400 `"Arizona"', add
label define fbpld_lbl 00500 `"Arkansas"', add
label define fbpld_lbl 00600 `"California"', add
label define fbpld_lbl 00800 `"Colorado"', add
label define fbpld_lbl 00810 `"Colorado Territory"', add
label define fbpld_lbl 00900 `"Connecticut"', add
label define fbpld_lbl 01000 `"Delaware"', add
label define fbpld_lbl 01100 `"District of Columbia"', add
label define fbpld_lbl 01200 `"Florida"', add
label define fbpld_lbl 01300 `"Georgia"', add
label define fbpld_lbl 01500 `"Hawaii"', add
label define fbpld_lbl 01600 `"Idaho"', add
label define fbpld_lbl 01610 `"Idaho Territory"', add
label define fbpld_lbl 01700 `"Illinois"', add
label define fbpld_lbl 01800 `"Indiana"', add
label define fbpld_lbl 01900 `"Iowa"', add
label define fbpld_lbl 02000 `"Kansas"', add
label define fbpld_lbl 02100 `"Kentucky"', add
label define fbpld_lbl 02200 `"Louisiana"', add
label define fbpld_lbl 02300 `"Maine"', add
label define fbpld_lbl 02400 `"Maryland"', add
label define fbpld_lbl 02500 `"Massachusetts"', add
label define fbpld_lbl 02600 `"Michigan"', add
label define fbpld_lbl 02700 `"Minnesota"', add
label define fbpld_lbl 02800 `"Mississippi"', add
label define fbpld_lbl 02900 `"Missouri"', add
label define fbpld_lbl 03000 `"Montana"', add
label define fbpld_lbl 03010 `"Montana Territory"', add
label define fbpld_lbl 03100 `"Nebraska"', add
label define fbpld_lbl 03110 `"Nebraska Territory"', add
label define fbpld_lbl 03200 `"Nevada"', add
label define fbpld_lbl 03210 `"Nevada Territory"', add
label define fbpld_lbl 03300 `"New Hampshire"', add
label define fbpld_lbl 03400 `"New Jersey"', add
label define fbpld_lbl 03500 `"New Mexico"', add
label define fbpld_lbl 03510 `"New Mexico Territory"', add
label define fbpld_lbl 03600 `"New York"', add
label define fbpld_lbl 03700 `"North Carolina"', add
label define fbpld_lbl 03800 `"North Dakota"', add
label define fbpld_lbl 03900 `"Ohio"', add
label define fbpld_lbl 04000 `"Oklahoma"', add
label define fbpld_lbl 04010 `"Indian Territory"', add
label define fbpld_lbl 04100 `"Oregon"', add
label define fbpld_lbl 04200 `"Pennsylvania"', add
label define fbpld_lbl 04400 `"Rhode Island"', add
label define fbpld_lbl 04500 `"South Carolina"', add
label define fbpld_lbl 04600 `"South Dakota"', add
label define fbpld_lbl 04610 `"Dakota Territory"', add
label define fbpld_lbl 04700 `"Tennessee"', add
label define fbpld_lbl 04800 `"Texas"', add
label define fbpld_lbl 04900 `"Utah"', add
label define fbpld_lbl 04910 `"Utah Territory"', add
label define fbpld_lbl 05000 `"Vermont"', add
label define fbpld_lbl 05100 `"Virginia"', add
label define fbpld_lbl 05300 `"Washington"', add
label define fbpld_lbl 05310 `"Washington Territory"', add
label define fbpld_lbl 05400 `"West Virginia"', add
label define fbpld_lbl 05500 `"Wisconsin"', add
label define fbpld_lbl 05600 `"Wyoming"', add
label define fbpld_lbl 05610 `"Wyoming Territory"', add
label define fbpld_lbl 09000 `"Native American"', add
label define fbpld_lbl 09900 `"United States, ns"', add
label define fbpld_lbl 10000 `"American Samoa"', add
label define fbpld_lbl 10010 `"Samoa, 1940-1950"', add
label define fbpld_lbl 10500 `"Guam"', add
label define fbpld_lbl 11000 `"Puerto Rico"', add
label define fbpld_lbl 11500 `"US Virgin Islands"', add
label define fbpld_lbl 11510 `"St Croix"', add
label define fbpld_lbl 11520 `"St. John"', add
label define fbpld_lbl 11530 `"St Thomas"', add
label define fbpld_lbl 12000 `"Other US Possessions"', add
label define fbpld_lbl 12010 `"Johnston Atoll"', add
label define fbpld_lbl 12020 `"Midway Islands"', add
label define fbpld_lbl 12030 `"Wake Island"', add
label define fbpld_lbl 12040 `"Other US Caribbean Islands"', add
label define fbpld_lbl 12041 `"Navassa Island"', add
label define fbpld_lbl 12050 `"Other US Pacific Is."', add
label define fbpld_lbl 12051 `"Baker Island"', add
label define fbpld_lbl 12052 `"Howland Island"', add
label define fbpld_lbl 12053 `"Jarvis Island"', add
label define fbpld_lbl 12054 `"Kingman Reef"', add
label define fbpld_lbl 12055 `"Palmyra Atoll"', add
label define fbpld_lbl 12056 `"Canton and Enderbury Island"', add
label define fbpld_lbl 12090 `"US outlying areas, ns"', add
label define fbpld_lbl 12091 `"US Possessions, ns"', add
label define fbpld_lbl 12092 `"US territory, ns"', add
label define fbpld_lbl 15000 `"Canada"', add
label define fbpld_lbl 15010 `"English Canada"', add
label define fbpld_lbl 15011 `"British Columbia"', add
label define fbpld_lbl 15013 `"Alberta"', add
label define fbpld_lbl 15015 `"Saskatchewan"', add
label define fbpld_lbl 15017 `"Northwest"', add
label define fbpld_lbl 15019 `"Ruperts Land"', add
label define fbpld_lbl 15020 `"Manitoba"', add
label define fbpld_lbl 15021 `"Red River"', add
label define fbpld_lbl 15030 `"Ontario/Upper Canada"', add
label define fbpld_lbl 15031 `"Upper Canada"', add
label define fbpld_lbl 15032 `"Canada West"', add
label define fbpld_lbl 15040 `"New Brunswick"', add
label define fbpld_lbl 15042 `"Canada West"', add
label define fbpld_lbl 15050 `"Nova Scotia"', add
label define fbpld_lbl 15051 `"Cape Breton"', add
label define fbpld_lbl 15052 `"Halifax"', add
label define fbpld_lbl 15060 `"Prince Edward Island"', add
label define fbpld_lbl 15070 `"Newfoundland"', add
label define fbpld_lbl 15080 `"French Canada"', add
label define fbpld_lbl 15081 `"Quebec"', add
label define fbpld_lbl 15082 `"Lower Canada"', add
label define fbpld_lbl 15083 `"Canada East"', add
label define fbpld_lbl 15500 `"St Pierre and Miquelon"', add
label define fbpld_lbl 16000 `"Atlantic Islands"', add
label define fbpld_lbl 16010 `"Bermuda"', add
label define fbpld_lbl 16020 `"Cape Verde"', add
label define fbpld_lbl 16030 `"Falkland Islands"', add
label define fbpld_lbl 16040 `"Greenland"', add
label define fbpld_lbl 16050 `"St Helena and Ascension"', add
label define fbpld_lbl 16060 `"Canary Islands"', add
label define fbpld_lbl 19900 `"North America, n.s."', add
label define fbpld_lbl 20000 `"Mexico"', add
label define fbpld_lbl 21000 `"Central America"', add
label define fbpld_lbl 21010 `"Belize/British Honduras"', add
label define fbpld_lbl 21020 `"Costa Rica"', add
label define fbpld_lbl 21030 `"El Salvador"', add
label define fbpld_lbl 21040 `"Guatemala"', add
label define fbpld_lbl 21050 `"Honduras"', add
label define fbpld_lbl 21060 `"Nicaragua"', add
label define fbpld_lbl 21070 `"Panama"', add
label define fbpld_lbl 21071 `"Canal Zone"', add
label define fbpld_lbl 21090 `"Central America, ns"', add
label define fbpld_lbl 25000 `"Cuba"', add
label define fbpld_lbl 26000 `"West Indies"', add
label define fbpld_lbl 26010 `"Dominican Republic"', add
label define fbpld_lbl 26020 `"Haiti"', add
label define fbpld_lbl 26030 `"Jamaica"', add
label define fbpld_lbl 26040 `"British West Indies"', add
label define fbpld_lbl 26041 `"Anguilla"', add
label define fbpld_lbl 26042 `"Antigua-Barbuda"', add
label define fbpld_lbl 26043 `"Bahamas"', add
label define fbpld_lbl 26044 `"Barbados"', add
label define fbpld_lbl 26045 `"British Virgin Islands"', add
label define fbpld_lbl 26046 `"Anegada"', add
label define fbpld_lbl 26047 `"Cooper"', add
label define fbpld_lbl 26048 `"Jost Van Dyke"', add
label define fbpld_lbl 26049 `"Peter"', add
label define fbpld_lbl 26050 `"Tortola"', add
label define fbpld_lbl 26051 `"Virgin Gorda"', add
label define fbpld_lbl 26052 `"Br. Virgin Islands, ns"', add
label define fbpld_lbl 26053 `"Cayman Islands"', add
label define fbpld_lbl 26054 `"Dominica"', add
label define fbpld_lbl 26055 `"Grenada"', add
label define fbpld_lbl 26056 `"Montserrat"', add
label define fbpld_lbl 26057 `"St Kitts-Nevis"', add
label define fbpld_lbl 26058 `"St Lucia"', add
label define fbpld_lbl 26059 `"St Vincent"', add
label define fbpld_lbl 26060 `"Trinidad and Tobago"', add
label define fbpld_lbl 26061 `"Turks and Caicos"', add
label define fbpld_lbl 26069 `"British West Indies, ns"', add
label define fbpld_lbl 26070 `"Other West Indies"', add
label define fbpld_lbl 26071 `"Aruba"', add
label define fbpld_lbl 26072 `"Netherlands Antilles"', add
label define fbpld_lbl 26073 `"Bonaire"', add
label define fbpld_lbl 26074 `"Curacao"', add
label define fbpld_lbl 26075 `"Dutch St. Maarten"', add
label define fbpld_lbl 26076 `"Saba"', add
label define fbpld_lbl 26077 `"St. Eustatius"', add
label define fbpld_lbl 26079 `"Dutch Caribbean, ns"', add
label define fbpld_lbl 26080 `"French St Maarten"', add
label define fbpld_lbl 26081 `"Guadeloupe"', add
label define fbpld_lbl 26082 `"Martinique"', add
label define fbpld_lbl 26083 `"St. Barthelemy"', add
label define fbpld_lbl 26089 `"French Caribbean, ns"', add
label define fbpld_lbl 26090 `"Antilles, n.s."', add
label define fbpld_lbl 26091 `"Caribbean, n.s. / n.e.c."', add
label define fbpld_lbl 26092 `"Latin America, ns"', add
label define fbpld_lbl 26093 `"Leeward Islands, ns"', add
label define fbpld_lbl 26094 `"West Indies, ns"', add
label define fbpld_lbl 26095 `"Winward Islands"', add
label define fbpld_lbl 29900 `"Americas, ns"', add
label define fbpld_lbl 30000 `"South America"', add
label define fbpld_lbl 30005 `"Argentina"', add
label define fbpld_lbl 30010 `"Bolivia"', add
label define fbpld_lbl 30015 `"Brazil"', add
label define fbpld_lbl 30020 `"Chile"', add
label define fbpld_lbl 30025 `"Colombia"', add
label define fbpld_lbl 30030 `"Ecuador"', add
label define fbpld_lbl 30035 `"French Guiana"', add
label define fbpld_lbl 30040 `"Guyana/British Guiana"', add
label define fbpld_lbl 30045 `"Paraguay"', add
label define fbpld_lbl 30050 `"Peru"', add
label define fbpld_lbl 30055 `"Suriname"', add
label define fbpld_lbl 30060 `"Uruguay"', add
label define fbpld_lbl 30065 `"Venezuela"', add
label define fbpld_lbl 30090 `"South America, ns"', add
label define fbpld_lbl 30091 `"South and Central America, n.s."', add
label define fbpld_lbl 40000 `"Denmark"', add
label define fbpld_lbl 40010 `"Faroe Islands"', add
label define fbpld_lbl 40100 `"Finland"', add
label define fbpld_lbl 40200 `"Iceland"', add
label define fbpld_lbl 40300 `"Lapland, ns"', add
label define fbpld_lbl 40400 `"Norway"', add
label define fbpld_lbl 40410 `"Svalbard and Jan Meyen"', add
label define fbpld_lbl 40412 `"Jan Meyen"', add
label define fbpld_lbl 40500 `"Sweden"', add
label define fbpld_lbl 40600 `"Svalbard"', add
label define fbpld_lbl 41000 `"England"', add
label define fbpld_lbl 41010 `"Channel Islands"', add
label define fbpld_lbl 41011 `"Guernsey"', add
label define fbpld_lbl 41012 `"Jersey"', add
label define fbpld_lbl 41020 `"Isle of Man"', add
label define fbpld_lbl 41100 `"Scotland"', add
label define fbpld_lbl 41200 `"Wales"', add
label define fbpld_lbl 41300 `"United Kingdom, ns"', add
label define fbpld_lbl 41400 `"Ireland"', add
label define fbpld_lbl 41410 `"Northern Ireland"', add
label define fbpld_lbl 41900 `"Northern Europe, ns"', add
label define fbpld_lbl 42000 `"Belgium"', add
label define fbpld_lbl 42100 `"France"', add
label define fbpld_lbl 42110 `"Alsace-Lorraine"', add
label define fbpld_lbl 42111 `"Alsace"', add
label define fbpld_lbl 42112 `"Lorraine"', add
label define fbpld_lbl 42200 `"Liechtenstein"', add
label define fbpld_lbl 42300 `"Luxembourg"', add
label define fbpld_lbl 42400 `"Monaco"', add
label define fbpld_lbl 42500 `"Netherlands"', add
label define fbpld_lbl 42600 `"Switzerland"', add
label define fbpld_lbl 42900 `"Western Europe, ns"', add
label define fbpld_lbl 43000 `"Albania"', add
label define fbpld_lbl 43100 `"Andorra"', add
label define fbpld_lbl 43200 `"Gibraltar"', add
label define fbpld_lbl 43300 `"Greece"', add
label define fbpld_lbl 43310 `"Dodecanese Islands"', add
label define fbpld_lbl 43320 `"Turkey Greece"', add
label define fbpld_lbl 43330 `"Macedonia"', add
label define fbpld_lbl 43400 `"Italy"', add
label define fbpld_lbl 43500 `"Malta"', add
label define fbpld_lbl 43600 `"Portugal"', add
label define fbpld_lbl 43610 `"Azores"', add
label define fbpld_lbl 43620 `"Madeira Islands"', add
label define fbpld_lbl 43630 `"Cape Verde Islands"', add
label define fbpld_lbl 43640 `"St Miguel"', add
label define fbpld_lbl 43700 `"San Marino"', add
label define fbpld_lbl 43800 `"Spain"', add
label define fbpld_lbl 43900 `"Vatican City"', add
label define fbpld_lbl 44000 `"Southern Europe, ns"', add
label define fbpld_lbl 45000 `"Austria"', add
label define fbpld_lbl 45010 `"Austria-Hungary"', add
label define fbpld_lbl 45020 `"Austria-Graz"', add
label define fbpld_lbl 45030 `"Austria-Linz"', add
label define fbpld_lbl 45040 `"Austria-Salzburg"', add
label define fbpld_lbl 45050 `"Austria-Tyrol"', add
label define fbpld_lbl 45060 `"Austria-Vienna"', add
label define fbpld_lbl 45070 `"Austria-Kaernsten"', add
label define fbpld_lbl 45080 `"Austria-Neustadt"', add
label define fbpld_lbl 45100 `"Bulgaria"', add
label define fbpld_lbl 45200 `"Czechoslovakia"', add
label define fbpld_lbl 45210 `"Bohemia"', add
label define fbpld_lbl 45211 `"Bohemia-Moravia"', add
label define fbpld_lbl 45212 `"Slovakia"', add
label define fbpld_lbl 45213 `"Czech Republic"', add
label define fbpld_lbl 45300 `"Germany"', add
label define fbpld_lbl 45301 `"Berlin"', add
label define fbpld_lbl 45310 `"West Germany"', add
label define fbpld_lbl 45311 `"Baden"', add
label define fbpld_lbl 45312 `"Bavaria"', add
label define fbpld_lbl 45313 `"Bremen"', add
label define fbpld_lbl 45314 `"Braunschweig"', add
label define fbpld_lbl 45315 `"Hamburg"', add
label define fbpld_lbl 45316 `"Hanover"', add
label define fbpld_lbl 45317 `"Hessen"', add
label define fbpld_lbl 45318 `"Hesse-Nassau"', add
label define fbpld_lbl 45319 `"Holstein"', add
label define fbpld_lbl 45320 `"Lippe"', add
label define fbpld_lbl 45321 `"Lubeck"', add
label define fbpld_lbl 45322 `"Oldenburg"', add
label define fbpld_lbl 45323 `"Rheinland"', add
label define fbpld_lbl 45324 `"Schleswig"', add
label define fbpld_lbl 45325 `"Schleswig-Holstein"', add
label define fbpld_lbl 45326 `"Schwarzburg"', add
label define fbpld_lbl 45327 `"Waldeck"', add
label define fbpld_lbl 45328 `"West Berlin"', add
label define fbpld_lbl 45329 `"Westphalia"', add
label define fbpld_lbl 45330 `"Wurttemberg"', add
label define fbpld_lbl 45331 `"Frankfurt"', add
label define fbpld_lbl 45332 `"Saarland"', add
label define fbpld_lbl 45333 `"Nordrhein-Westfalen"', add
label define fbpld_lbl 45340 `"East Germany"', add
label define fbpld_lbl 45341 `"Anhalt"', add
label define fbpld_lbl 45342 `"Brandenburg"', add
label define fbpld_lbl 45343 `"East Berlin"', add
label define fbpld_lbl 45344 `"Mecklenburg"', add
label define fbpld_lbl 45345 `"Sachsen-Altenburg"', add
label define fbpld_lbl 45346 `"Sachsen-Coburg"', add
label define fbpld_lbl 45347 `"Sachsen-Gotha"', add
label define fbpld_lbl 45348 `"Sachsen-Meiningen"', add
label define fbpld_lbl 45349 `"Sachsen-Weimar-Eisenach"', add
label define fbpld_lbl 45350 `"Saxony"', add
label define fbpld_lbl 45351 `"Schwerin"', add
label define fbpld_lbl 45352 `"Strelitz"', add
label define fbpld_lbl 45353 `"Thuringian States"', add
label define fbpld_lbl 45360 `"Prussia, nec"', add
label define fbpld_lbl 45361 `"Hohenzollern"', add
label define fbpld_lbl 45362 `"Niedersachsen"', add
label define fbpld_lbl 45400 `"Hungary"', add
label define fbpld_lbl 45500 `"Poland"', add
label define fbpld_lbl 45510 `"Austrian Poland"', add
label define fbpld_lbl 45511 `"Galicia"', add
label define fbpld_lbl 45520 `"German Poland"', add
label define fbpld_lbl 45521 `"East Prussia"', add
label define fbpld_lbl 45522 `"Pomerania"', add
label define fbpld_lbl 45523 `"Posen"', add
label define fbpld_lbl 45524 `"Prussian Poland"', add
label define fbpld_lbl 45525 `"Silesia"', add
label define fbpld_lbl 45526 `"West Prussia"', add
label define fbpld_lbl 45530 `"Russian Poland"', add
label define fbpld_lbl 45600 `"Romania"', add
label define fbpld_lbl 45610 `"Transylvania"', add
label define fbpld_lbl 45700 `"Yugoslavia"', add
label define fbpld_lbl 45710 `"Croatia"', add
label define fbpld_lbl 45720 `"Montenegro"', add
label define fbpld_lbl 45730 `"Serbia"', add
label define fbpld_lbl 45740 `"Bosnia"', add
label define fbpld_lbl 45750 `"Dalmatia"', add
label define fbpld_lbl 45760 `"Slovonia"', add
label define fbpld_lbl 45770 `"Carniola"', add
label define fbpld_lbl 45780 `"Slovenia"', add
label define fbpld_lbl 45790 `"Kosovo"', add
label define fbpld_lbl 45800 `"Central Europe, ns"', add
label define fbpld_lbl 45900 `"Eastern Europe, ns"', add
label define fbpld_lbl 46000 `"Estonia"', add
label define fbpld_lbl 46100 `"Latvia"', add
label define fbpld_lbl 46200 `"Lithuania"', add
label define fbpld_lbl 46300 `"Baltic States, ns"', add
label define fbpld_lbl 46500 `"Other USSR/Russia"', add
label define fbpld_lbl 46510 `"Byelorussia"', add
label define fbpld_lbl 46520 `"Moldavia"', add
label define fbpld_lbl 46521 `"Bessarabia"', add
label define fbpld_lbl 46530 `"Ukraine"', add
label define fbpld_lbl 46540 `"Armenia"', add
label define fbpld_lbl 46541 `"Azerbaijan"', add
label define fbpld_lbl 46542 `"Republic of Georgia"', add
label define fbpld_lbl 46543 `"Kazakhstan"', add
label define fbpld_lbl 46544 `"Kirghizia"', add
label define fbpld_lbl 46545 `"Tadzhik"', add
label define fbpld_lbl 46546 `"Turkmenistan"', add
label define fbpld_lbl 46547 `"Uzbekistan"', add
label define fbpld_lbl 46548 `"Siberia"', add
label define fbpld_lbl 46590 `"USSR, ns"', add
label define fbpld_lbl 49900 `"Europe, nec/ns"', add
label define fbpld_lbl 50000 `"China"', add
label define fbpld_lbl 50010 `"Hong Kong"', add
label define fbpld_lbl 50020 `"Macau"', add
label define fbpld_lbl 50030 `"Mongolia"', add
label define fbpld_lbl 50040 `"Taiwan"', add
label define fbpld_lbl 50100 `"Japan"', add
label define fbpld_lbl 50200 `"Korea"', add
label define fbpld_lbl 50210 `"North Korea"', add
label define fbpld_lbl 50220 `"South Korea"', add
label define fbpld_lbl 50900 `"East Asia, n.s."', add
label define fbpld_lbl 51000 `"Brunei"', add
label define fbpld_lbl 51100 `"Cambodia (Kampuchea)"', add
label define fbpld_lbl 51200 `"Indonesia"', add
label define fbpld_lbl 51210 `"East Indies"', add
label define fbpld_lbl 51220 `"East Timor"', add
label define fbpld_lbl 51300 `"Laos"', add
label define fbpld_lbl 51400 `"Malaysia"', add
label define fbpld_lbl 51500 `"Philippines"', add
label define fbpld_lbl 51600 `"Singapore"', add
label define fbpld_lbl 51700 `"Thailand"', add
label define fbpld_lbl 51800 `"Vietnam"', add
label define fbpld_lbl 51900 `"Southeast Asia, ns"', add
label define fbpld_lbl 51910 `"Indochina, ns"', add
label define fbpld_lbl 52000 `"Afghanistan"', add
label define fbpld_lbl 52100 `"India"', add
label define fbpld_lbl 52110 `"Bangladesh"', add
label define fbpld_lbl 52120 `"Bhutan"', add
label define fbpld_lbl 52130 `"Burma (Myanmar)"', add
label define fbpld_lbl 52140 `"Pakistan"', add
label define fbpld_lbl 52150 `"Sri Lanka (Ceylon)"', add
label define fbpld_lbl 52200 `"Iran"', add
label define fbpld_lbl 52300 `"Maldives"', add
label define fbpld_lbl 52400 `"Nepal"', add
label define fbpld_lbl 53000 `"Bahrain"', add
label define fbpld_lbl 53100 `"Cyprus"', add
label define fbpld_lbl 53200 `"Iraq"', add
label define fbpld_lbl 53210 `"Mesopotamia"', add
label define fbpld_lbl 53300 `"Iraq/Saudi Arabia"', add
label define fbpld_lbl 53400 `"Israel/Palestine"', add
label define fbpld_lbl 53410 `"Gaza Strip"', add
label define fbpld_lbl 53420 `"Palestine"', add
label define fbpld_lbl 53430 `"West Bank"', add
label define fbpld_lbl 53440 `"Israel"', add
label define fbpld_lbl 53500 `"Jordan"', add
label define fbpld_lbl 53600 `"Kuwait"', add
label define fbpld_lbl 53700 `"Lebanon"', add
label define fbpld_lbl 53800 `"Oman"', add
label define fbpld_lbl 53900 `"Qatar"', add
label define fbpld_lbl 54000 `"Saudi Arabia"', add
label define fbpld_lbl 54100 `"Syria"', add
label define fbpld_lbl 54200 `"Turkey"', add
label define fbpld_lbl 54210 `"European Turkey"', add
label define fbpld_lbl 54220 `"Asian Turkey"', add
label define fbpld_lbl 54300 `"United Arab Emirates"', add
label define fbpld_lbl 54400 `"Yemen Arab Republic (North)"', add
label define fbpld_lbl 54500 `"Yemen, PDR (South)"', add
label define fbpld_lbl 54600 `"Persian Gulf States, ns"', add
label define fbpld_lbl 54700 `"Middle East, ns"', add
label define fbpld_lbl 54800 `"Southwest Asia, nec/ns"', add
label define fbpld_lbl 54900 `"Asia Minor, ns"', add
label define fbpld_lbl 55000 `"South Asia, n.e.c."', add
label define fbpld_lbl 59900 `"Asia, nec/ns"', add
label define fbpld_lbl 60000 `"Africa"', add
label define fbpld_lbl 60010 `"Northern Africa"', add
label define fbpld_lbl 60011 `"Algeria"', add
label define fbpld_lbl 60012 `"Egypt/United Arab Rep"', add
label define fbpld_lbl 60013 `"Libya"', add
label define fbpld_lbl 60014 `"Morocco"', add
label define fbpld_lbl 60015 `"Sudan"', add
label define fbpld_lbl 60016 `"Tunisia"', add
label define fbpld_lbl 60017 `"Western Sahara"', add
label define fbpld_lbl 60019 `"North Africa, ns"', add
label define fbpld_lbl 60020 `"Benin"', add
label define fbpld_lbl 60021 `"Burkina Faso"', add
label define fbpld_lbl 60022 `"Gambia"', add
label define fbpld_lbl 60023 `"Ghana"', add
label define fbpld_lbl 60024 `"Guinea"', add
label define fbpld_lbl 60025 `"Guinea-Bissau"', add
label define fbpld_lbl 60026 `"Ivory Coast"', add
label define fbpld_lbl 60027 `"Liberia"', add
label define fbpld_lbl 60028 `"Mali"', add
label define fbpld_lbl 60029 `"Mauritania"', add
label define fbpld_lbl 60030 `"Niger"', add
label define fbpld_lbl 60031 `"Nigeria"', add
label define fbpld_lbl 60032 `"Senegal"', add
label define fbpld_lbl 60033 `"Sierra Leone"', add
label define fbpld_lbl 60034 `"Togo"', add
label define fbpld_lbl 60038 `"Western Africa, n.s."', add
label define fbpld_lbl 60039 `"French West Africa, ns"', add
label define fbpld_lbl 60040 `"British Indian Ocean Territory"', add
label define fbpld_lbl 60041 `"Burundi"', add
label define fbpld_lbl 60042 `"Comoros"', add
label define fbpld_lbl 60043 `"Djibouti"', add
label define fbpld_lbl 60044 `"Ethiopia"', add
label define fbpld_lbl 60045 `"Kenya"', add
label define fbpld_lbl 60046 `"Madagascar"', add
label define fbpld_lbl 60047 `"Malawi"', add
label define fbpld_lbl 60048 `"Mauritius"', add
label define fbpld_lbl 60049 `"Mozambique"', add
label define fbpld_lbl 60050 `"Reunion"', add
label define fbpld_lbl 60051 `"Rwanda"', add
label define fbpld_lbl 60052 `"Seychelles"', add
label define fbpld_lbl 60053 `"Somalia"', add
label define fbpld_lbl 60054 `"Tanzania"', add
label define fbpld_lbl 60055 `"Uganda"', add
label define fbpld_lbl 60056 `"Zambia"', add
label define fbpld_lbl 60057 `"Zimbabwe"', add
label define fbpld_lbl 60058 `"Bassas de India"', add
label define fbpld_lbl 60059 `"Europa"', add
label define fbpld_lbl 60060 `"Gloriosos"', add
label define fbpld_lbl 60061 `"Juan de Nova"', add
label define fbpld_lbl 60062 `"Mayotte"', add
label define fbpld_lbl 60063 `"Tromelin"', add
label define fbpld_lbl 60064 `"Eastern Africa, nec/ns"', add
label define fbpld_lbl 60065 `"Eritrea"', add
label define fbpld_lbl 60070 `"Central Africa"', add
label define fbpld_lbl 60071 `"Angola"', add
label define fbpld_lbl 60072 `"Cameroon"', add
label define fbpld_lbl 60073 `"Central African Republic"', add
label define fbpld_lbl 60074 `"Chad"', add
label define fbpld_lbl 60075 `"Congo"', add
label define fbpld_lbl 60076 `"Equatorial Guinea"', add
label define fbpld_lbl 60077 `"Gabon"', add
label define fbpld_lbl 60078 `"Sao Tome and Principe"', add
label define fbpld_lbl 60079 `"Zaire"', add
label define fbpld_lbl 60080 `"Central Africa, ns"', add
label define fbpld_lbl 60081 `"Equatorial Africa, ns"', add
label define fbpld_lbl 60082 `"French Equatorial Africa, ns"', add
label define fbpld_lbl 60090 `"Southern Africa"', add
label define fbpld_lbl 60091 `"Botswana"', add
label define fbpld_lbl 60092 `"Lesotho"', add
label define fbpld_lbl 60093 `"Namibia"', add
label define fbpld_lbl 60094 `"South Africa (Union of)"', add
label define fbpld_lbl 60095 `"Swaziland"', add
label define fbpld_lbl 60096 `"Southern Africa, n.s."', add
label define fbpld_lbl 60099 `"Africa, ns/nec"', add
label define fbpld_lbl 70000 `"Australia and New Zealand"', add
label define fbpld_lbl 70010 `"Australia"', add
label define fbpld_lbl 70011 `"Ashmore and Cartier Islands"', add
label define fbpld_lbl 70012 `"Coral Sea Islands Territory"', add
label define fbpld_lbl 70013 `"Christmas Island"', add
label define fbpld_lbl 70014 `"Cocos Islands"', add
label define fbpld_lbl 70020 `"New Zealand"', add
label define fbpld_lbl 71000 `"Pacific Islands"', add
label define fbpld_lbl 71010 `"New Caledonia"', add
label define fbpld_lbl 71012 `"Papua New Guinea"', add
label define fbpld_lbl 71013 `"Solomon Islands"', add
label define fbpld_lbl 71014 `"Vanuatu (New Hebrides)"', add
label define fbpld_lbl 71015 `"Fiji"', add
label define fbpld_lbl 71016 `"Melanesia, ns"', add
label define fbpld_lbl 71017 `"Norfolk Islands"', add
label define fbpld_lbl 71018 `"Niue"', add
label define fbpld_lbl 71020 `"Cook Islands"', add
label define fbpld_lbl 71021 `"Fiji"', add
label define fbpld_lbl 71022 `"French Polynesia"', add
label define fbpld_lbl 71023 `"Tonga"', add
label define fbpld_lbl 71024 `"Wallis and Futuna Islands"', add
label define fbpld_lbl 71025 `"Western Samoa"', add
label define fbpld_lbl 71026 `"Pitcairn Island"', add
label define fbpld_lbl 71027 `"Tokelau"', add
label define fbpld_lbl 71028 `"Tuvalu"', add
label define fbpld_lbl 71029 `"Polynesia, n.s."', add
label define fbpld_lbl 71032 `"Kiribati"', add
label define fbpld_lbl 71033 `"Canton and Enderbury"', add
label define fbpld_lbl 71034 `"Nauru"', add
label define fbpld_lbl 71039 `"Micronesia, ns"', add
label define fbpld_lbl 71040 `"US Pacific Trust Territories"', add
label define fbpld_lbl 71041 `"Marshall Islands"', add
label define fbpld_lbl 71042 `"Micronesia"', add
label define fbpld_lbl 71043 `"Kosrae"', add
label define fbpld_lbl 71044 `"Pohnpei"', add
label define fbpld_lbl 71045 `"Truk"', add
label define fbpld_lbl 71046 `"Yap"', add
label define fbpld_lbl 71047 `"Northern Mariana Islands"', add
label define fbpld_lbl 71048 `"Palau"', add
label define fbpld_lbl 71049 `"Pacific Trust Terr, ns"', add
label define fbpld_lbl 71050 `"Clipperton Island"', add
label define fbpld_lbl 71090 `"Oceania, ns/nec"', add
label define fbpld_lbl 80000 `"Antarctica, ns/nec"', add
label define fbpld_lbl 80010 `"Bouvet Islands"', add
label define fbpld_lbl 80020 `"British Antarctic Terr."', add
label define fbpld_lbl 80030 `"Dronning Maud Land"', add
label define fbpld_lbl 80040 `"French Southern and Antarctic Lands"', add
label define fbpld_lbl 80050 `"Heard and McDonald Islands"', add
label define fbpld_lbl 90000 `"Abroad (unknown) or at sea"', add
label define fbpld_lbl 90010 `"Abroad, ns"', add
label define fbpld_lbl 90011 `"Abroad (US citizen)"', add
label define fbpld_lbl 90020 `"At sea"', add
label define fbpld_lbl 90021 `"At sea (US citizen)"', add
label define fbpld_lbl 90022 `"At sea or abroad (U.S. citizen)"', add
label define fbpld_lbl 95000 `"Other n.e.c."', add
label define fbpld_lbl 99700 `"Unknown"', add
label define fbpld_lbl 99800 `"Illegible"', add
label define fbpld_lbl 99900 `"Missing/blank"', add
label values fbpld fbpld_lbl

label define occ_lbl 0000 `"0000"'
label define occ_lbl 0001 `"0001"', add
label define occ_lbl 0002 `"0002"', add
label define occ_lbl 0003 `"0003"', add
label define occ_lbl 0004 `"0004"', add
label define occ_lbl 0005 `"0005"', add
label define occ_lbl 0006 `"0006"', add
label define occ_lbl 0007 `"0007"', add
label define occ_lbl 0008 `"0008"', add
label define occ_lbl 0009 `"0009"', add
label define occ_lbl 0010 `"0010"', add
label define occ_lbl 0011 `"0011"', add
label define occ_lbl 0012 `"0012"', add
label define occ_lbl 0013 `"0013"', add
label define occ_lbl 0014 `"0014"', add
label define occ_lbl 0015 `"0015"', add
label define occ_lbl 0016 `"0016"', add
label define occ_lbl 0017 `"0017"', add
label define occ_lbl 0018 `"0018"', add
label define occ_lbl 0019 `"0019"', add
label define occ_lbl 0020 `"0020"', add
label define occ_lbl 0021 `"0021"', add
label define occ_lbl 0022 `"0022"', add
label define occ_lbl 0023 `"0023"', add
label define occ_lbl 0024 `"0024"', add
label define occ_lbl 0025 `"0025"', add
label define occ_lbl 0026 `"0026"', add
label define occ_lbl 0027 `"0027"', add
label define occ_lbl 0028 `"0028"', add
label define occ_lbl 0029 `"0029"', add
label define occ_lbl 0030 `"0030"', add
label define occ_lbl 0031 `"0031"', add
label define occ_lbl 0032 `"0032"', add
label define occ_lbl 0033 `"0033"', add
label define occ_lbl 0034 `"0034"', add
label define occ_lbl 0035 `"0035"', add
label define occ_lbl 0036 `"0036"', add
label define occ_lbl 0037 `"0037"', add
label define occ_lbl 0038 `"0038"', add
label define occ_lbl 0039 `"0039"', add
label define occ_lbl 0040 `"0040"', add
label define occ_lbl 0041 `"0041"', add
label define occ_lbl 0042 `"0042"', add
label define occ_lbl 0043 `"0043"', add
label define occ_lbl 0044 `"0044"', add
label define occ_lbl 0045 `"0045"', add
label define occ_lbl 0046 `"0046"', add
label define occ_lbl 0047 `"0047"', add
label define occ_lbl 0048 `"0048"', add
label define occ_lbl 0049 `"0049"', add
label define occ_lbl 0050 `"0050"', add
label define occ_lbl 0051 `"0051"', add
label define occ_lbl 0052 `"0052"', add
label define occ_lbl 0053 `"0053"', add
label define occ_lbl 0054 `"0054"', add
label define occ_lbl 0055 `"0055"', add
label define occ_lbl 0056 `"0056"', add
label define occ_lbl 0057 `"0057"', add
label define occ_lbl 0058 `"0058"', add
label define occ_lbl 0059 `"0059"', add
label define occ_lbl 0060 `"0060"', add
label define occ_lbl 0061 `"0061"', add
label define occ_lbl 0062 `"0062"', add
label define occ_lbl 0063 `"0063"', add
label define occ_lbl 0064 `"0064"', add
label define occ_lbl 0065 `"0065"', add
label define occ_lbl 0066 `"0066"', add
label define occ_lbl 0067 `"0067"', add
label define occ_lbl 0068 `"0068"', add
label define occ_lbl 0069 `"0069"', add
label define occ_lbl 0070 `"0070"', add
label define occ_lbl 0071 `"0071"', add
label define occ_lbl 0072 `"0072"', add
label define occ_lbl 0073 `"0073"', add
label define occ_lbl 0074 `"0074"', add
label define occ_lbl 0075 `"0075"', add
label define occ_lbl 0076 `"0076"', add
label define occ_lbl 0077 `"0077"', add
label define occ_lbl 0078 `"0078"', add
label define occ_lbl 0079 `"0079"', add
label define occ_lbl 0080 `"0080"', add
label define occ_lbl 0081 `"0081"', add
label define occ_lbl 0082 `"0082"', add
label define occ_lbl 0083 `"0083"', add
label define occ_lbl 0084 `"0084"', add
label define occ_lbl 0085 `"0085"', add
label define occ_lbl 0086 `"0086"', add
label define occ_lbl 0087 `"0087"', add
label define occ_lbl 0088 `"0088"', add
label define occ_lbl 0089 `"0089"', add
label define occ_lbl 0090 `"0090"', add
label define occ_lbl 0091 `"0091"', add
label define occ_lbl 0092 `"0092"', add
label define occ_lbl 0093 `"0093"', add
label define occ_lbl 0094 `"0094"', add
label define occ_lbl 0095 `"0095"', add
label define occ_lbl 0096 `"0096"', add
label define occ_lbl 0097 `"0097"', add
label define occ_lbl 0098 `"0098"', add
label define occ_lbl 0099 `"0099"', add
label define occ_lbl 0100 `"0100"', add
label define occ_lbl 0101 `"0101"', add
label define occ_lbl 0102 `"0102"', add
label define occ_lbl 0103 `"0103"', add
label define occ_lbl 0104 `"0104"', add
label define occ_lbl 0105 `"0105"', add
label define occ_lbl 0106 `"0106"', add
label define occ_lbl 0107 `"0107"', add
label define occ_lbl 0108 `"0108"', add
label define occ_lbl 0109 `"0109"', add
label define occ_lbl 0110 `"0110"', add
label define occ_lbl 0111 `"0111"', add
label define occ_lbl 0112 `"0112"', add
label define occ_lbl 0113 `"0113"', add
label define occ_lbl 0114 `"0114"', add
label define occ_lbl 0115 `"0115"', add
label define occ_lbl 0116 `"0116"', add
label define occ_lbl 0117 `"0117"', add
label define occ_lbl 0118 `"0118"', add
label define occ_lbl 0119 `"0119"', add
label define occ_lbl 0120 `"0120"', add
label define occ_lbl 0121 `"0121"', add
label define occ_lbl 0122 `"0122"', add
label define occ_lbl 0123 `"0123"', add
label define occ_lbl 0124 `"0124"', add
label define occ_lbl 0125 `"0125"', add
label define occ_lbl 0126 `"0126"', add
label define occ_lbl 0127 `"0127"', add
label define occ_lbl 0128 `"0128"', add
label define occ_lbl 0129 `"0129"', add
label define occ_lbl 0130 `"0130"', add
label define occ_lbl 0131 `"0131"', add
label define occ_lbl 0132 `"0132"', add
label define occ_lbl 0133 `"0133"', add
label define occ_lbl 0134 `"0134"', add
label define occ_lbl 0135 `"0135"', add
label define occ_lbl 0136 `"0136"', add
label define occ_lbl 0137 `"0137"', add
label define occ_lbl 0138 `"0138"', add
label define occ_lbl 0139 `"0139"', add
label define occ_lbl 0140 `"0140"', add
label define occ_lbl 0141 `"0141"', add
label define occ_lbl 0142 `"0142"', add
label define occ_lbl 0143 `"0143"', add
label define occ_lbl 0144 `"0144"', add
label define occ_lbl 0145 `"0145"', add
label define occ_lbl 0146 `"0146"', add
label define occ_lbl 0147 `"0147"', add
label define occ_lbl 0148 `"0148"', add
label define occ_lbl 0149 `"0149"', add
label define occ_lbl 0150 `"0150"', add
label define occ_lbl 0151 `"0151"', add
label define occ_lbl 0152 `"0152"', add
label define occ_lbl 0153 `"0153"', add
label define occ_lbl 0154 `"0154"', add
label define occ_lbl 0155 `"0155"', add
label define occ_lbl 0156 `"0156"', add
label define occ_lbl 0157 `"0157"', add
label define occ_lbl 0158 `"0158"', add
label define occ_lbl 0159 `"0159"', add
label define occ_lbl 0160 `"0160"', add
label define occ_lbl 0161 `"0161"', add
label define occ_lbl 0162 `"0162"', add
label define occ_lbl 0163 `"0163"', add
label define occ_lbl 0164 `"0164"', add
label define occ_lbl 0165 `"0165"', add
label define occ_lbl 0166 `"0166"', add
label define occ_lbl 0167 `"0167"', add
label define occ_lbl 0168 `"0168"', add
label define occ_lbl 0169 `"0169"', add
label define occ_lbl 0170 `"0170"', add
label define occ_lbl 0171 `"0171"', add
label define occ_lbl 0172 `"0172"', add
label define occ_lbl 0173 `"0173"', add
label define occ_lbl 0174 `"0174"', add
label define occ_lbl 0175 `"0175"', add
label define occ_lbl 0176 `"0176"', add
label define occ_lbl 0177 `"0177"', add
label define occ_lbl 0178 `"0178"', add
label define occ_lbl 0179 `"0179"', add
label define occ_lbl 0180 `"0180"', add
label define occ_lbl 0181 `"0181"', add
label define occ_lbl 0182 `"0182"', add
label define occ_lbl 0183 `"0183"', add
label define occ_lbl 0184 `"0184"', add
label define occ_lbl 0185 `"0185"', add
label define occ_lbl 0186 `"0186"', add
label define occ_lbl 0187 `"0187"', add
label define occ_lbl 0188 `"0188"', add
label define occ_lbl 0189 `"0189"', add
label define occ_lbl 0190 `"0190"', add
label define occ_lbl 0191 `"0191"', add
label define occ_lbl 0192 `"0192"', add
label define occ_lbl 0193 `"0193"', add
label define occ_lbl 0194 `"0194"', add
label define occ_lbl 0195 `"0195"', add
label define occ_lbl 0196 `"0196"', add
label define occ_lbl 0197 `"0197"', add
label define occ_lbl 0198 `"0198"', add
label define occ_lbl 0199 `"0199"', add
label define occ_lbl 0200 `"0200"', add
label define occ_lbl 0201 `"0201"', add
label define occ_lbl 0202 `"0202"', add
label define occ_lbl 0203 `"0203"', add
label define occ_lbl 0204 `"0204"', add
label define occ_lbl 0205 `"0205"', add
label define occ_lbl 0206 `"0206"', add
label define occ_lbl 0207 `"0207"', add
label define occ_lbl 0208 `"0208"', add
label define occ_lbl 0209 `"0209"', add
label define occ_lbl 0210 `"0210"', add
label define occ_lbl 0211 `"0211"', add
label define occ_lbl 0212 `"0212"', add
label define occ_lbl 0213 `"0213"', add
label define occ_lbl 0214 `"0214"', add
label define occ_lbl 0215 `"0215"', add
label define occ_lbl 0216 `"0216"', add
label define occ_lbl 0217 `"0217"', add
label define occ_lbl 0218 `"0218"', add
label define occ_lbl 0219 `"0219"', add
label define occ_lbl 0220 `"0220"', add
label define occ_lbl 0221 `"0221"', add
label define occ_lbl 0222 `"0222"', add
label define occ_lbl 0223 `"0223"', add
label define occ_lbl 0224 `"0224"', add
label define occ_lbl 0225 `"0225"', add
label define occ_lbl 0226 `"0226"', add
label define occ_lbl 0227 `"0227"', add
label define occ_lbl 0228 `"0228"', add
label define occ_lbl 0229 `"0229"', add
label define occ_lbl 0230 `"0230"', add
label define occ_lbl 0231 `"0231"', add
label define occ_lbl 0232 `"0232"', add
label define occ_lbl 0233 `"0233"', add
label define occ_lbl 0234 `"0234"', add
label define occ_lbl 0235 `"0235"', add
label define occ_lbl 0236 `"0236"', add
label define occ_lbl 0237 `"0237"', add
label define occ_lbl 0238 `"0238"', add
label define occ_lbl 0239 `"0239"', add
label define occ_lbl 0240 `"0240"', add
label define occ_lbl 0241 `"0241"', add
label define occ_lbl 0242 `"0242"', add
label define occ_lbl 0243 `"0243"', add
label define occ_lbl 0244 `"0244"', add
label define occ_lbl 0245 `"0245"', add
label define occ_lbl 0246 `"0246"', add
label define occ_lbl 0247 `"0247"', add
label define occ_lbl 0248 `"0248"', add
label define occ_lbl 0249 `"0249"', add
label define occ_lbl 0250 `"0250"', add
label define occ_lbl 0251 `"0251"', add
label define occ_lbl 0252 `"0252"', add
label define occ_lbl 0253 `"0253"', add
label define occ_lbl 0254 `"0254"', add
label define occ_lbl 0255 `"0255"', add
label define occ_lbl 0256 `"0256"', add
label define occ_lbl 0257 `"0257"', add
label define occ_lbl 0258 `"0258"', add
label define occ_lbl 0259 `"0259"', add
label define occ_lbl 0260 `"0260"', add
label define occ_lbl 0261 `"0261"', add
label define occ_lbl 0262 `"0262"', add
label define occ_lbl 0263 `"0263"', add
label define occ_lbl 0264 `"0264"', add
label define occ_lbl 0265 `"0265"', add
label define occ_lbl 0266 `"0266"', add
label define occ_lbl 0267 `"0267"', add
label define occ_lbl 0268 `"0268"', add
label define occ_lbl 0269 `"0269"', add
label define occ_lbl 0270 `"0270"', add
label define occ_lbl 0271 `"0271"', add
label define occ_lbl 0272 `"0272"', add
label define occ_lbl 0273 `"0273"', add
label define occ_lbl 0274 `"0274"', add
label define occ_lbl 0275 `"0275"', add
label define occ_lbl 0276 `"0276"', add
label define occ_lbl 0277 `"0277"', add
label define occ_lbl 0278 `"0278"', add
label define occ_lbl 0279 `"0279"', add
label define occ_lbl 0280 `"0280"', add
label define occ_lbl 0281 `"0281"', add
label define occ_lbl 0282 `"0282"', add
label define occ_lbl 0283 `"0283"', add
label define occ_lbl 0284 `"0284"', add
label define occ_lbl 0285 `"0285"', add
label define occ_lbl 0286 `"0286"', add
label define occ_lbl 0287 `"0287"', add
label define occ_lbl 0288 `"0288"', add
label define occ_lbl 0289 `"0289"', add
label define occ_lbl 0290 `"0290"', add
label define occ_lbl 0291 `"0291"', add
label define occ_lbl 0292 `"0292"', add
label define occ_lbl 0293 `"0293"', add
label define occ_lbl 0294 `"0294"', add
label define occ_lbl 0295 `"0295"', add
label define occ_lbl 0296 `"0296"', add
label define occ_lbl 0297 `"0297"', add
label define occ_lbl 0298 `"0298"', add
label define occ_lbl 0299 `"0299"', add
label define occ_lbl 0300 `"0300"', add
label define occ_lbl 0301 `"0301"', add
label define occ_lbl 0302 `"0302"', add
label define occ_lbl 0303 `"0303"', add
label define occ_lbl 0304 `"0304"', add
label define occ_lbl 0305 `"0305"', add
label define occ_lbl 0306 `"0306"', add
label define occ_lbl 0307 `"0307"', add
label define occ_lbl 0308 `"0308"', add
label define occ_lbl 0309 `"0309"', add
label define occ_lbl 0310 `"0310"', add
label define occ_lbl 0311 `"0311"', add
label define occ_lbl 0312 `"0312"', add
label define occ_lbl 0313 `"0313"', add
label define occ_lbl 0314 `"0314"', add
label define occ_lbl 0315 `"0315"', add
label define occ_lbl 0316 `"0316"', add
label define occ_lbl 0317 `"0317"', add
label define occ_lbl 0318 `"0318"', add
label define occ_lbl 0319 `"0319"', add
label define occ_lbl 0320 `"0320"', add
label define occ_lbl 0321 `"0321"', add
label define occ_lbl 0322 `"0322"', add
label define occ_lbl 0323 `"0323"', add
label define occ_lbl 0324 `"0324"', add
label define occ_lbl 0325 `"0325"', add
label define occ_lbl 0326 `"0326"', add
label define occ_lbl 0327 `"0327"', add
label define occ_lbl 0328 `"0328"', add
label define occ_lbl 0329 `"0329"', add
label define occ_lbl 0330 `"0330"', add
label define occ_lbl 0331 `"0331"', add
label define occ_lbl 0332 `"0332"', add
label define occ_lbl 0333 `"0333"', add
label define occ_lbl 0334 `"0334"', add
label define occ_lbl 0335 `"0335"', add
label define occ_lbl 0336 `"0336"', add
label define occ_lbl 0337 `"0337"', add
label define occ_lbl 0338 `"0338"', add
label define occ_lbl 0339 `"0339"', add
label define occ_lbl 0340 `"0340"', add
label define occ_lbl 0341 `"0341"', add
label define occ_lbl 0342 `"0342"', add
label define occ_lbl 0343 `"0343"', add
label define occ_lbl 0344 `"0344"', add
label define occ_lbl 0345 `"0345"', add
label define occ_lbl 0346 `"0346"', add
label define occ_lbl 0347 `"0347"', add
label define occ_lbl 0348 `"0348"', add
label define occ_lbl 0349 `"0349"', add
label define occ_lbl 0350 `"0350"', add
label define occ_lbl 0351 `"0351"', add
label define occ_lbl 0352 `"0352"', add
label define occ_lbl 0353 `"0353"', add
label define occ_lbl 0354 `"0354"', add
label define occ_lbl 0355 `"0355"', add
label define occ_lbl 0356 `"0356"', add
label define occ_lbl 0357 `"0357"', add
label define occ_lbl 0358 `"0358"', add
label define occ_lbl 0359 `"0359"', add
label define occ_lbl 0360 `"0360"', add
label define occ_lbl 0361 `"0361"', add
label define occ_lbl 0362 `"0362"', add
label define occ_lbl 0363 `"0363"', add
label define occ_lbl 0364 `"0364"', add
label define occ_lbl 0365 `"0365"', add
label define occ_lbl 0366 `"0366"', add
label define occ_lbl 0367 `"0367"', add
label define occ_lbl 0368 `"0368"', add
label define occ_lbl 0369 `"0369"', add
label define occ_lbl 0370 `"0370"', add
label define occ_lbl 0371 `"0371"', add
label define occ_lbl 0372 `"0372"', add
label define occ_lbl 0373 `"0373"', add
label define occ_lbl 0374 `"0374"', add
label define occ_lbl 0375 `"0375"', add
label define occ_lbl 0376 `"0376"', add
label define occ_lbl 0377 `"0377"', add
label define occ_lbl 0378 `"0378"', add
label define occ_lbl 0379 `"0379"', add
label define occ_lbl 0380 `"0380"', add
label define occ_lbl 0381 `"0381"', add
label define occ_lbl 0382 `"0382"', add
label define occ_lbl 0383 `"0383"', add
label define occ_lbl 0384 `"0384"', add
label define occ_lbl 0385 `"0385"', add
label define occ_lbl 0386 `"0386"', add
label define occ_lbl 0387 `"0387"', add
label define occ_lbl 0388 `"0388"', add
label define occ_lbl 0389 `"0389"', add
label define occ_lbl 0390 `"0390"', add
label define occ_lbl 0391 `"0391"', add
label define occ_lbl 0392 `"0392"', add
label define occ_lbl 0393 `"0393"', add
label define occ_lbl 0394 `"0394"', add
label define occ_lbl 0395 `"0395"', add
label define occ_lbl 0396 `"0396"', add
label define occ_lbl 0397 `"0397"', add
label define occ_lbl 0398 `"0398"', add
label define occ_lbl 0399 `"0399"', add
label define occ_lbl 0400 `"0400"', add
label define occ_lbl 0401 `"0401"', add
label define occ_lbl 0402 `"0402"', add
label define occ_lbl 0403 `"0403"', add
label define occ_lbl 0404 `"0404"', add
label define occ_lbl 0405 `"0405"', add
label define occ_lbl 0406 `"0406"', add
label define occ_lbl 0407 `"0407"', add
label define occ_lbl 0408 `"0408"', add
label define occ_lbl 0409 `"0409"', add
label define occ_lbl 0410 `"0410"', add
label define occ_lbl 0411 `"0411"', add
label define occ_lbl 0412 `"0412"', add
label define occ_lbl 0413 `"0413"', add
label define occ_lbl 0414 `"0414"', add
label define occ_lbl 0415 `"0415"', add
label define occ_lbl 0416 `"0416"', add
label define occ_lbl 0417 `"0417"', add
label define occ_lbl 0418 `"0418"', add
label define occ_lbl 0419 `"0419"', add
label define occ_lbl 0420 `"0420"', add
label define occ_lbl 0421 `"0421"', add
label define occ_lbl 0422 `"0422"', add
label define occ_lbl 0423 `"0423"', add
label define occ_lbl 0424 `"0424"', add
label define occ_lbl 0425 `"0425"', add
label define occ_lbl 0426 `"0426"', add
label define occ_lbl 0427 `"0427"', add
label define occ_lbl 0428 `"0428"', add
label define occ_lbl 0429 `"0429"', add
label define occ_lbl 0430 `"0430"', add
label define occ_lbl 0431 `"0431"', add
label define occ_lbl 0432 `"0432"', add
label define occ_lbl 0433 `"0433"', add
label define occ_lbl 0434 `"0434"', add
label define occ_lbl 0435 `"0435"', add
label define occ_lbl 0436 `"0436"', add
label define occ_lbl 0437 `"0437"', add
label define occ_lbl 0438 `"0438"', add
label define occ_lbl 0439 `"0439"', add
label define occ_lbl 0440 `"0440"', add
label define occ_lbl 0441 `"0441"', add
label define occ_lbl 0442 `"0442"', add
label define occ_lbl 0443 `"0443"', add
label define occ_lbl 0444 `"0444"', add
label define occ_lbl 0445 `"0445"', add
label define occ_lbl 0446 `"0446"', add
label define occ_lbl 0447 `"0447"', add
label define occ_lbl 0448 `"0448"', add
label define occ_lbl 0449 `"0449"', add
label define occ_lbl 0450 `"0450"', add
label define occ_lbl 0451 `"0451"', add
label define occ_lbl 0452 `"0452"', add
label define occ_lbl 0453 `"0453"', add
label define occ_lbl 0454 `"0454"', add
label define occ_lbl 0455 `"0455"', add
label define occ_lbl 0456 `"0456"', add
label define occ_lbl 0457 `"0457"', add
label define occ_lbl 0458 `"0458"', add
label define occ_lbl 0459 `"0459"', add
label define occ_lbl 0460 `"0460"', add
label define occ_lbl 0461 `"0461"', add
label define occ_lbl 0462 `"0462"', add
label define occ_lbl 0463 `"0463"', add
label define occ_lbl 0464 `"0464"', add
label define occ_lbl 0465 `"0465"', add
label define occ_lbl 0466 `"0466"', add
label define occ_lbl 0467 `"0467"', add
label define occ_lbl 0468 `"0468"', add
label define occ_lbl 0469 `"0469"', add
label define occ_lbl 0470 `"0470"', add
label define occ_lbl 0471 `"0471"', add
label define occ_lbl 0472 `"0472"', add
label define occ_lbl 0473 `"0473"', add
label define occ_lbl 0474 `"0474"', add
label define occ_lbl 0475 `"0475"', add
label define occ_lbl 0476 `"0476"', add
label define occ_lbl 0477 `"0477"', add
label define occ_lbl 0478 `"0478"', add
label define occ_lbl 0479 `"0479"', add
label define occ_lbl 0480 `"0480"', add
label define occ_lbl 0481 `"0481"', add
label define occ_lbl 0482 `"0482"', add
label define occ_lbl 0483 `"0483"', add
label define occ_lbl 0484 `"0484"', add
label define occ_lbl 0485 `"0485"', add
label define occ_lbl 0486 `"0486"', add
label define occ_lbl 0487 `"0487"', add
label define occ_lbl 0488 `"0488"', add
label define occ_lbl 0489 `"0489"', add
label define occ_lbl 0490 `"0490"', add
label define occ_lbl 0491 `"0491"', add
label define occ_lbl 0492 `"0492"', add
label define occ_lbl 0493 `"0493"', add
label define occ_lbl 0494 `"0494"', add
label define occ_lbl 0495 `"0495"', add
label define occ_lbl 0496 `"0496"', add
label define occ_lbl 0497 `"0497"', add
label define occ_lbl 0498 `"0498"', add
label define occ_lbl 0499 `"0499"', add
label define occ_lbl 0500 `"0500"', add
label define occ_lbl 0501 `"0501"', add
label define occ_lbl 0502 `"0502"', add
label define occ_lbl 0503 `"0503"', add
label define occ_lbl 0504 `"0504"', add
label define occ_lbl 0505 `"0505"', add
label define occ_lbl 0506 `"0506"', add
label define occ_lbl 0507 `"0507"', add
label define occ_lbl 0508 `"0508"', add
label define occ_lbl 0509 `"0509"', add
label define occ_lbl 0510 `"0510"', add
label define occ_lbl 0511 `"0511"', add
label define occ_lbl 0512 `"0512"', add
label define occ_lbl 0513 `"0513"', add
label define occ_lbl 0514 `"0514"', add
label define occ_lbl 0515 `"0515"', add
label define occ_lbl 0516 `"0516"', add
label define occ_lbl 0517 `"0517"', add
label define occ_lbl 0518 `"0518"', add
label define occ_lbl 0519 `"0519"', add
label define occ_lbl 0520 `"0520"', add
label define occ_lbl 0521 `"0521"', add
label define occ_lbl 0522 `"0522"', add
label define occ_lbl 0523 `"0523"', add
label define occ_lbl 0524 `"0524"', add
label define occ_lbl 0525 `"0525"', add
label define occ_lbl 0526 `"0526"', add
label define occ_lbl 0527 `"0527"', add
label define occ_lbl 0528 `"0528"', add
label define occ_lbl 0529 `"0529"', add
label define occ_lbl 0530 `"0530"', add
label define occ_lbl 0531 `"0531"', add
label define occ_lbl 0532 `"0532"', add
label define occ_lbl 0533 `"0533"', add
label define occ_lbl 0534 `"0534"', add
label define occ_lbl 0535 `"0535"', add
label define occ_lbl 0536 `"0536"', add
label define occ_lbl 0537 `"0537"', add
label define occ_lbl 0538 `"0538"', add
label define occ_lbl 0539 `"0539"', add
label define occ_lbl 0540 `"0540"', add
label define occ_lbl 0541 `"0541"', add
label define occ_lbl 0542 `"0542"', add
label define occ_lbl 0543 `"0543"', add
label define occ_lbl 0544 `"0544"', add
label define occ_lbl 0545 `"0545"', add
label define occ_lbl 0546 `"0546"', add
label define occ_lbl 0547 `"0547"', add
label define occ_lbl 0548 `"0548"', add
label define occ_lbl 0549 `"0549"', add
label define occ_lbl 0550 `"0550"', add
label define occ_lbl 0551 `"0551"', add
label define occ_lbl 0552 `"0552"', add
label define occ_lbl 0553 `"0553"', add
label define occ_lbl 0554 `"0554"', add
label define occ_lbl 0555 `"0555"', add
label define occ_lbl 0556 `"0556"', add
label define occ_lbl 0557 `"0557"', add
label define occ_lbl 0558 `"0558"', add
label define occ_lbl 0559 `"0559"', add
label define occ_lbl 0560 `"0560"', add
label define occ_lbl 0561 `"0561"', add
label define occ_lbl 0562 `"0562"', add
label define occ_lbl 0563 `"0563"', add
label define occ_lbl 0564 `"0564"', add
label define occ_lbl 0565 `"0565"', add
label define occ_lbl 0566 `"0566"', add
label define occ_lbl 0567 `"0567"', add
label define occ_lbl 0568 `"0568"', add
label define occ_lbl 0569 `"0569"', add
label define occ_lbl 0570 `"0570"', add
label define occ_lbl 0571 `"0571"', add
label define occ_lbl 0572 `"0572"', add
label define occ_lbl 0573 `"0573"', add
label define occ_lbl 0574 `"0574"', add
label define occ_lbl 0575 `"0575"', add
label define occ_lbl 0576 `"0576"', add
label define occ_lbl 0577 `"0577"', add
label define occ_lbl 0578 `"0578"', add
label define occ_lbl 0579 `"0579"', add
label define occ_lbl 0580 `"0580"', add
label define occ_lbl 0581 `"0581"', add
label define occ_lbl 0582 `"0582"', add
label define occ_lbl 0583 `"0583"', add
label define occ_lbl 0584 `"0584"', add
label define occ_lbl 0585 `"0585"', add
label define occ_lbl 0586 `"0586"', add
label define occ_lbl 0587 `"0587"', add
label define occ_lbl 0588 `"0588"', add
label define occ_lbl 0589 `"0589"', add
label define occ_lbl 0590 `"0590"', add
label define occ_lbl 0591 `"0591"', add
label define occ_lbl 0592 `"0592"', add
label define occ_lbl 0593 `"0593"', add
label define occ_lbl 0594 `"0594"', add
label define occ_lbl 0595 `"0595"', add
label define occ_lbl 0596 `"0596"', add
label define occ_lbl 0597 `"0597"', add
label define occ_lbl 0598 `"0598"', add
label define occ_lbl 0599 `"0599"', add
label define occ_lbl 0600 `"0600"', add
label define occ_lbl 0601 `"0601"', add
label define occ_lbl 0602 `"0602"', add
label define occ_lbl 0603 `"0603"', add
label define occ_lbl 0604 `"0604"', add
label define occ_lbl 0605 `"0605"', add
label define occ_lbl 0606 `"0606"', add
label define occ_lbl 0607 `"0607"', add
label define occ_lbl 0608 `"0608"', add
label define occ_lbl 0609 `"0609"', add
label define occ_lbl 0610 `"0610"', add
label define occ_lbl 0611 `"0611"', add
label define occ_lbl 0612 `"0612"', add
label define occ_lbl 0613 `"0613"', add
label define occ_lbl 0614 `"0614"', add
label define occ_lbl 0615 `"0615"', add
label define occ_lbl 0616 `"0616"', add
label define occ_lbl 0617 `"0617"', add
label define occ_lbl 0618 `"0618"', add
label define occ_lbl 0619 `"0619"', add
label define occ_lbl 0620 `"0620"', add
label define occ_lbl 0621 `"0621"', add
label define occ_lbl 0622 `"0622"', add
label define occ_lbl 0623 `"0623"', add
label define occ_lbl 0624 `"0624"', add
label define occ_lbl 0625 `"0625"', add
label define occ_lbl 0626 `"0626"', add
label define occ_lbl 0627 `"0627"', add
label define occ_lbl 0628 `"0628"', add
label define occ_lbl 0629 `"0629"', add
label define occ_lbl 0630 `"0630"', add
label define occ_lbl 0631 `"0631"', add
label define occ_lbl 0632 `"0632"', add
label define occ_lbl 0633 `"0633"', add
label define occ_lbl 0634 `"0634"', add
label define occ_lbl 0635 `"0635"', add
label define occ_lbl 0636 `"0636"', add
label define occ_lbl 0637 `"0637"', add
label define occ_lbl 0638 `"0638"', add
label define occ_lbl 0639 `"0639"', add
label define occ_lbl 0640 `"0640"', add
label define occ_lbl 0641 `"0641"', add
label define occ_lbl 0642 `"0642"', add
label define occ_lbl 0643 `"0643"', add
label define occ_lbl 0644 `"0644"', add
label define occ_lbl 0645 `"0645"', add
label define occ_lbl 0646 `"0646"', add
label define occ_lbl 0647 `"0647"', add
label define occ_lbl 0648 `"0648"', add
label define occ_lbl 0649 `"0649"', add
label define occ_lbl 0650 `"0650"', add
label define occ_lbl 0651 `"0651"', add
label define occ_lbl 0652 `"0652"', add
label define occ_lbl 0653 `"0653"', add
label define occ_lbl 0654 `"0654"', add
label define occ_lbl 0655 `"0655"', add
label define occ_lbl 0656 `"0656"', add
label define occ_lbl 0657 `"0657"', add
label define occ_lbl 0658 `"0658"', add
label define occ_lbl 0659 `"0659"', add
label define occ_lbl 0660 `"0660"', add
label define occ_lbl 0661 `"0661"', add
label define occ_lbl 0662 `"0662"', add
label define occ_lbl 0663 `"0663"', add
label define occ_lbl 0664 `"0664"', add
label define occ_lbl 0665 `"0665"', add
label define occ_lbl 0666 `"0666"', add
label define occ_lbl 0667 `"0667"', add
label define occ_lbl 0668 `"0668"', add
label define occ_lbl 0669 `"0669"', add
label define occ_lbl 0670 `"0670"', add
label define occ_lbl 0671 `"0671"', add
label define occ_lbl 0672 `"0672"', add
label define occ_lbl 0673 `"0673"', add
label define occ_lbl 0674 `"0674"', add
label define occ_lbl 0675 `"0675"', add
label define occ_lbl 0676 `"0676"', add
label define occ_lbl 0677 `"0677"', add
label define occ_lbl 0678 `"0678"', add
label define occ_lbl 0679 `"0679"', add
label define occ_lbl 0680 `"0680"', add
label define occ_lbl 0681 `"0681"', add
label define occ_lbl 0682 `"0682"', add
label define occ_lbl 0683 `"0683"', add
label define occ_lbl 0684 `"0684"', add
label define occ_lbl 0685 `"0685"', add
label define occ_lbl 0686 `"0686"', add
label define occ_lbl 0687 `"0687"', add
label define occ_lbl 0688 `"0688"', add
label define occ_lbl 0689 `"0689"', add
label define occ_lbl 0690 `"0690"', add
label define occ_lbl 0691 `"0691"', add
label define occ_lbl 0692 `"0692"', add
label define occ_lbl 0693 `"0693"', add
label define occ_lbl 0694 `"0694"', add
label define occ_lbl 0695 `"0695"', add
label define occ_lbl 0696 `"0696"', add
label define occ_lbl 0697 `"0697"', add
label define occ_lbl 0698 `"0698"', add
label define occ_lbl 0699 `"0699"', add
label define occ_lbl 0700 `"0700"', add
label define occ_lbl 0701 `"0701"', add
label define occ_lbl 0702 `"0702"', add
label define occ_lbl 0703 `"0703"', add
label define occ_lbl 0704 `"0704"', add
label define occ_lbl 0705 `"0705"', add
label define occ_lbl 0706 `"0706"', add
label define occ_lbl 0707 `"0707"', add
label define occ_lbl 0708 `"0708"', add
label define occ_lbl 0709 `"0709"', add
label define occ_lbl 0710 `"0710"', add
label define occ_lbl 0711 `"0711"', add
label define occ_lbl 0712 `"0712"', add
label define occ_lbl 0713 `"0713"', add
label define occ_lbl 0714 `"0714"', add
label define occ_lbl 0715 `"0715"', add
label define occ_lbl 0716 `"0716"', add
label define occ_lbl 0717 `"0717"', add
label define occ_lbl 0718 `"0718"', add
label define occ_lbl 0719 `"0719"', add
label define occ_lbl 0720 `"0720"', add
label define occ_lbl 0721 `"0721"', add
label define occ_lbl 0722 `"0722"', add
label define occ_lbl 0723 `"0723"', add
label define occ_lbl 0724 `"0724"', add
label define occ_lbl 0725 `"0725"', add
label define occ_lbl 0726 `"0726"', add
label define occ_lbl 0727 `"0727"', add
label define occ_lbl 0728 `"0728"', add
label define occ_lbl 0729 `"0729"', add
label define occ_lbl 0730 `"0730"', add
label define occ_lbl 0731 `"0731"', add
label define occ_lbl 0732 `"0732"', add
label define occ_lbl 0733 `"0733"', add
label define occ_lbl 0734 `"0734"', add
label define occ_lbl 0735 `"0735"', add
label define occ_lbl 0736 `"0736"', add
label define occ_lbl 0737 `"0737"', add
label define occ_lbl 0738 `"0738"', add
label define occ_lbl 0739 `"0739"', add
label define occ_lbl 0740 `"0740"', add
label define occ_lbl 0741 `"0741"', add
label define occ_lbl 0742 `"0742"', add
label define occ_lbl 0743 `"0743"', add
label define occ_lbl 0744 `"0744"', add
label define occ_lbl 0745 `"0745"', add
label define occ_lbl 0746 `"0746"', add
label define occ_lbl 0747 `"0747"', add
label define occ_lbl 0748 `"0748"', add
label define occ_lbl 0749 `"0749"', add
label define occ_lbl 0750 `"0750"', add
label define occ_lbl 0751 `"0751"', add
label define occ_lbl 0752 `"0752"', add
label define occ_lbl 0753 `"0753"', add
label define occ_lbl 0754 `"0754"', add
label define occ_lbl 0755 `"0755"', add
label define occ_lbl 0756 `"0756"', add
label define occ_lbl 0757 `"0757"', add
label define occ_lbl 0758 `"0758"', add
label define occ_lbl 0759 `"0759"', add
label define occ_lbl 0760 `"0760"', add
label define occ_lbl 0761 `"0761"', add
label define occ_lbl 0762 `"0762"', add
label define occ_lbl 0763 `"0763"', add
label define occ_lbl 0764 `"0764"', add
label define occ_lbl 0765 `"0765"', add
label define occ_lbl 0766 `"0766"', add
label define occ_lbl 0767 `"0767"', add
label define occ_lbl 0768 `"0768"', add
label define occ_lbl 0769 `"0769"', add
label define occ_lbl 0770 `"0770"', add
label define occ_lbl 0771 `"0771"', add
label define occ_lbl 0772 `"0772"', add
label define occ_lbl 0773 `"0773"', add
label define occ_lbl 0774 `"0774"', add
label define occ_lbl 0775 `"0775"', add
label define occ_lbl 0776 `"0776"', add
label define occ_lbl 0777 `"0777"', add
label define occ_lbl 0778 `"0778"', add
label define occ_lbl 0779 `"0779"', add
label define occ_lbl 0780 `"0780"', add
label define occ_lbl 0781 `"0781"', add
label define occ_lbl 0782 `"0782"', add
label define occ_lbl 0783 `"0783"', add
label define occ_lbl 0784 `"0784"', add
label define occ_lbl 0785 `"0785"', add
label define occ_lbl 0786 `"0786"', add
label define occ_lbl 0787 `"0787"', add
label define occ_lbl 0788 `"0788"', add
label define occ_lbl 0789 `"0789"', add
label define occ_lbl 0790 `"0790"', add
label define occ_lbl 0791 `"0791"', add
label define occ_lbl 0792 `"0792"', add
label define occ_lbl 0793 `"0793"', add
label define occ_lbl 0794 `"0794"', add
label define occ_lbl 0795 `"0795"', add
label define occ_lbl 0796 `"0796"', add
label define occ_lbl 0797 `"0797"', add
label define occ_lbl 0798 `"0798"', add
label define occ_lbl 0799 `"0799"', add
label define occ_lbl 0800 `"0800"', add
label define occ_lbl 0801 `"0801"', add
label define occ_lbl 0802 `"0802"', add
label define occ_lbl 0803 `"0803"', add
label define occ_lbl 0804 `"0804"', add
label define occ_lbl 0805 `"0805"', add
label define occ_lbl 0806 `"0806"', add
label define occ_lbl 0807 `"0807"', add
label define occ_lbl 0808 `"0808"', add
label define occ_lbl 0809 `"0809"', add
label define occ_lbl 0810 `"0810"', add
label define occ_lbl 0811 `"0811"', add
label define occ_lbl 0812 `"0812"', add
label define occ_lbl 0813 `"0813"', add
label define occ_lbl 0814 `"0814"', add
label define occ_lbl 0815 `"0815"', add
label define occ_lbl 0816 `"0816"', add
label define occ_lbl 0817 `"0817"', add
label define occ_lbl 0818 `"0818"', add
label define occ_lbl 0819 `"0819"', add
label define occ_lbl 0820 `"0820"', add
label define occ_lbl 0821 `"0821"', add
label define occ_lbl 0822 `"0822"', add
label define occ_lbl 0823 `"0823"', add
label define occ_lbl 0824 `"0824"', add
label define occ_lbl 0825 `"0825"', add
label define occ_lbl 0826 `"0826"', add
label define occ_lbl 0827 `"0827"', add
label define occ_lbl 0828 `"0828"', add
label define occ_lbl 0829 `"0829"', add
label define occ_lbl 0830 `"0830"', add
label define occ_lbl 0831 `"0831"', add
label define occ_lbl 0832 `"0832"', add
label define occ_lbl 0833 `"0833"', add
label define occ_lbl 0834 `"0834"', add
label define occ_lbl 0835 `"0835"', add
label define occ_lbl 0836 `"0836"', add
label define occ_lbl 0837 `"0837"', add
label define occ_lbl 0838 `"0838"', add
label define occ_lbl 0839 `"0839"', add
label define occ_lbl 0840 `"0840"', add
label define occ_lbl 0841 `"0841"', add
label define occ_lbl 0842 `"0842"', add
label define occ_lbl 0843 `"0843"', add
label define occ_lbl 0844 `"0844"', add
label define occ_lbl 0845 `"0845"', add
label define occ_lbl 0846 `"0846"', add
label define occ_lbl 0847 `"0847"', add
label define occ_lbl 0848 `"0848"', add
label define occ_lbl 0849 `"0849"', add
label define occ_lbl 0850 `"0850"', add
label define occ_lbl 0851 `"0851"', add
label define occ_lbl 0852 `"0852"', add
label define occ_lbl 0853 `"0853"', add
label define occ_lbl 0854 `"0854"', add
label define occ_lbl 0855 `"0855"', add
label define occ_lbl 0856 `"0856"', add
label define occ_lbl 0857 `"0857"', add
label define occ_lbl 0858 `"0858"', add
label define occ_lbl 0859 `"0859"', add
label define occ_lbl 0860 `"0860"', add
label define occ_lbl 0861 `"0861"', add
label define occ_lbl 0862 `"0862"', add
label define occ_lbl 0863 `"0863"', add
label define occ_lbl 0864 `"0864"', add
label define occ_lbl 0865 `"0865"', add
label define occ_lbl 0866 `"0866"', add
label define occ_lbl 0867 `"0867"', add
label define occ_lbl 0868 `"0868"', add
label define occ_lbl 0869 `"0869"', add
label define occ_lbl 0870 `"0870"', add
label define occ_lbl 0871 `"0871"', add
label define occ_lbl 0872 `"0872"', add
label define occ_lbl 0873 `"0873"', add
label define occ_lbl 0874 `"0874"', add
label define occ_lbl 0875 `"0875"', add
label define occ_lbl 0876 `"0876"', add
label define occ_lbl 0877 `"0877"', add
label define occ_lbl 0878 `"0878"', add
label define occ_lbl 0879 `"0879"', add
label define occ_lbl 0880 `"0880"', add
label define occ_lbl 0881 `"0881"', add
label define occ_lbl 0882 `"0882"', add
label define occ_lbl 0883 `"0883"', add
label define occ_lbl 0884 `"0884"', add
label define occ_lbl 0885 `"0885"', add
label define occ_lbl 0886 `"0886"', add
label define occ_lbl 0887 `"0887"', add
label define occ_lbl 0888 `"0888"', add
label define occ_lbl 0889 `"0889"', add
label define occ_lbl 0890 `"0890"', add
label define occ_lbl 0891 `"0891"', add
label define occ_lbl 0892 `"0892"', add
label define occ_lbl 0893 `"0893"', add
label define occ_lbl 0894 `"0894"', add
label define occ_lbl 0895 `"0895"', add
label define occ_lbl 0896 `"0896"', add
label define occ_lbl 0897 `"0897"', add
label define occ_lbl 0898 `"0898"', add
label define occ_lbl 0899 `"0899"', add
label define occ_lbl 0900 `"0900"', add
label define occ_lbl 0901 `"0901"', add
label define occ_lbl 0902 `"0902"', add
label define occ_lbl 0903 `"0903"', add
label define occ_lbl 0904 `"0904"', add
label define occ_lbl 0905 `"0905"', add
label define occ_lbl 0906 `"0906"', add
label define occ_lbl 0907 `"0907"', add
label define occ_lbl 0908 `"0908"', add
label define occ_lbl 0909 `"0909"', add
label define occ_lbl 0910 `"0910"', add
label define occ_lbl 0911 `"0911"', add
label define occ_lbl 0912 `"0912"', add
label define occ_lbl 0913 `"0913"', add
label define occ_lbl 0914 `"0914"', add
label define occ_lbl 0915 `"0915"', add
label define occ_lbl 0916 `"0916"', add
label define occ_lbl 0917 `"0917"', add
label define occ_lbl 0918 `"0918"', add
label define occ_lbl 0919 `"0919"', add
label define occ_lbl 0920 `"0920"', add
label define occ_lbl 0921 `"0921"', add
label define occ_lbl 0922 `"0922"', add
label define occ_lbl 0923 `"0923"', add
label define occ_lbl 0924 `"0924"', add
label define occ_lbl 0925 `"0925"', add
label define occ_lbl 0926 `"0926"', add
label define occ_lbl 0927 `"0927"', add
label define occ_lbl 0928 `"0928"', add
label define occ_lbl 0929 `"0929"', add
label define occ_lbl 0930 `"0930"', add
label define occ_lbl 0931 `"0931"', add
label define occ_lbl 0932 `"0932"', add
label define occ_lbl 0933 `"0933"', add
label define occ_lbl 0934 `"0934"', add
label define occ_lbl 0935 `"0935"', add
label define occ_lbl 0936 `"0936"', add
label define occ_lbl 0937 `"0937"', add
label define occ_lbl 0938 `"0938"', add
label define occ_lbl 0939 `"0939"', add
label define occ_lbl 0940 `"0940"', add
label define occ_lbl 0941 `"0941"', add
label define occ_lbl 0942 `"0942"', add
label define occ_lbl 0943 `"0943"', add
label define occ_lbl 0944 `"0944"', add
label define occ_lbl 0945 `"0945"', add
label define occ_lbl 0946 `"0946"', add
label define occ_lbl 0947 `"0947"', add
label define occ_lbl 0948 `"0948"', add
label define occ_lbl 0949 `"0949"', add
label define occ_lbl 0950 `"0950"', add
label define occ_lbl 0951 `"0951"', add
label define occ_lbl 0952 `"0952"', add
label define occ_lbl 0953 `"0953"', add
label define occ_lbl 0954 `"0954"', add
label define occ_lbl 0955 `"0955"', add
label define occ_lbl 0956 `"0956"', add
label define occ_lbl 0957 `"0957"', add
label define occ_lbl 0958 `"0958"', add
label define occ_lbl 0959 `"0959"', add
label define occ_lbl 0960 `"0960"', add
label define occ_lbl 0961 `"0961"', add
label define occ_lbl 0962 `"0962"', add
label define occ_lbl 0963 `"0963"', add
label define occ_lbl 0964 `"0964"', add
label define occ_lbl 0965 `"0965"', add
label define occ_lbl 0966 `"0966"', add
label define occ_lbl 0967 `"0967"', add
label define occ_lbl 0968 `"0968"', add
label define occ_lbl 0969 `"0969"', add
label define occ_lbl 0970 `"0970"', add
label define occ_lbl 0971 `"0971"', add
label define occ_lbl 0972 `"0972"', add
label define occ_lbl 0973 `"0973"', add
label define occ_lbl 0974 `"0974"', add
label define occ_lbl 0975 `"0975"', add
label define occ_lbl 0976 `"0976"', add
label define occ_lbl 0977 `"0977"', add
label define occ_lbl 0978 `"0978"', add
label define occ_lbl 0979 `"0979"', add
label define occ_lbl 0980 `"0980"', add
label define occ_lbl 0981 `"0981"', add
label define occ_lbl 0982 `"0982"', add
label define occ_lbl 0983 `"0983"', add
label define occ_lbl 0984 `"0984"', add
label define occ_lbl 0985 `"0985"', add
label define occ_lbl 0986 `"0986"', add
label define occ_lbl 0987 `"0987"', add
label define occ_lbl 0988 `"0988"', add
label define occ_lbl 0989 `"0989"', add
label define occ_lbl 0990 `"0990"', add
label define occ_lbl 0991 `"0991"', add
label define occ_lbl 0992 `"0992"', add
label define occ_lbl 0993 `"0993"', add
label define occ_lbl 0994 `"0994"', add
label define occ_lbl 0995 `"0995"', add
label define occ_lbl 0996 `"0996"', add
label define occ_lbl 0997 `"0997"', add
label define occ_lbl 0998 `"0998"', add
label define occ_lbl 0999 `"0999"', add
label values occ occ_lbl

label define ind_lbl 0000 `"0000"'
label define ind_lbl 0001 `"0001"', add
label define ind_lbl 0002 `"0002"', add
label define ind_lbl 0003 `"0003"', add
label define ind_lbl 0004 `"0004"', add
label define ind_lbl 0005 `"0005"', add
label define ind_lbl 0006 `"0006"', add
label define ind_lbl 0007 `"0007"', add
label define ind_lbl 0008 `"0008"', add
label define ind_lbl 0009 `"0009"', add
label define ind_lbl 0010 `"0010"', add
label define ind_lbl 0011 `"0011"', add
label define ind_lbl 0012 `"0012"', add
label define ind_lbl 0013 `"0013"', add
label define ind_lbl 0014 `"0014"', add
label define ind_lbl 0015 `"0015"', add
label define ind_lbl 0016 `"0016"', add
label define ind_lbl 0017 `"0017"', add
label define ind_lbl 0018 `"0018"', add
label define ind_lbl 0019 `"0019"', add
label define ind_lbl 0020 `"0020"', add
label define ind_lbl 0021 `"0021"', add
label define ind_lbl 0022 `"0022"', add
label define ind_lbl 0023 `"0023"', add
label define ind_lbl 0024 `"0024"', add
label define ind_lbl 0025 `"0025"', add
label define ind_lbl 0026 `"0026"', add
label define ind_lbl 0027 `"0027"', add
label define ind_lbl 0028 `"0028"', add
label define ind_lbl 0029 `"0029"', add
label define ind_lbl 0030 `"0030"', add
label define ind_lbl 0031 `"0031"', add
label define ind_lbl 0032 `"0032"', add
label define ind_lbl 0033 `"0033"', add
label define ind_lbl 0034 `"0034"', add
label define ind_lbl 0035 `"0035"', add
label define ind_lbl 0036 `"0036"', add
label define ind_lbl 0037 `"0037"', add
label define ind_lbl 0038 `"0038"', add
label define ind_lbl 0039 `"0039"', add
label define ind_lbl 0040 `"0040"', add
label define ind_lbl 0041 `"0041"', add
label define ind_lbl 0042 `"0042"', add
label define ind_lbl 0043 `"0043"', add
label define ind_lbl 0044 `"0044"', add
label define ind_lbl 0045 `"0045"', add
label define ind_lbl 0046 `"0046"', add
label define ind_lbl 0047 `"0047"', add
label define ind_lbl 0048 `"0048"', add
label define ind_lbl 0049 `"0049"', add
label define ind_lbl 0050 `"0050"', add
label define ind_lbl 0051 `"0051"', add
label define ind_lbl 0052 `"0052"', add
label define ind_lbl 0053 `"0053"', add
label define ind_lbl 0054 `"0054"', add
label define ind_lbl 0055 `"0055"', add
label define ind_lbl 0056 `"0056"', add
label define ind_lbl 0057 `"0057"', add
label define ind_lbl 0058 `"0058"', add
label define ind_lbl 0059 `"0059"', add
label define ind_lbl 0060 `"0060"', add
label define ind_lbl 0061 `"0061"', add
label define ind_lbl 0062 `"0062"', add
label define ind_lbl 0063 `"0063"', add
label define ind_lbl 0064 `"0064"', add
label define ind_lbl 0065 `"0065"', add
label define ind_lbl 0066 `"0066"', add
label define ind_lbl 0067 `"0067"', add
label define ind_lbl 0068 `"0068"', add
label define ind_lbl 0069 `"0069"', add
label define ind_lbl 0070 `"0070"', add
label define ind_lbl 0071 `"0071"', add
label define ind_lbl 0072 `"0072"', add
label define ind_lbl 0073 `"0073"', add
label define ind_lbl 0074 `"0074"', add
label define ind_lbl 0075 `"0075"', add
label define ind_lbl 0076 `"0076"', add
label define ind_lbl 0077 `"0077"', add
label define ind_lbl 0078 `"0078"', add
label define ind_lbl 0079 `"0079"', add
label define ind_lbl 0080 `"0080"', add
label define ind_lbl 0081 `"0081"', add
label define ind_lbl 0082 `"0082"', add
label define ind_lbl 0083 `"0083"', add
label define ind_lbl 0084 `"0084"', add
label define ind_lbl 0085 `"0085"', add
label define ind_lbl 0086 `"0086"', add
label define ind_lbl 0087 `"0087"', add
label define ind_lbl 0088 `"0088"', add
label define ind_lbl 0089 `"0089"', add
label define ind_lbl 0090 `"0090"', add
label define ind_lbl 0091 `"0091"', add
label define ind_lbl 0092 `"0092"', add
label define ind_lbl 0093 `"0093"', add
label define ind_lbl 0094 `"0094"', add
label define ind_lbl 0095 `"0095"', add
label define ind_lbl 0096 `"0096"', add
label define ind_lbl 0097 `"0097"', add
label define ind_lbl 0098 `"0098"', add
label define ind_lbl 0099 `"0099"', add
label define ind_lbl 0100 `"0100"', add
label define ind_lbl 0101 `"0101"', add
label define ind_lbl 0102 `"0102"', add
label define ind_lbl 0103 `"0103"', add
label define ind_lbl 0104 `"0104"', add
label define ind_lbl 0105 `"0105"', add
label define ind_lbl 0106 `"0106"', add
label define ind_lbl 0107 `"0107"', add
label define ind_lbl 0108 `"0108"', add
label define ind_lbl 0109 `"0109"', add
label define ind_lbl 0110 `"0110"', add
label define ind_lbl 0111 `"0111"', add
label define ind_lbl 0112 `"0112"', add
label define ind_lbl 0113 `"0113"', add
label define ind_lbl 0114 `"0114"', add
label define ind_lbl 0115 `"0115"', add
label define ind_lbl 0116 `"0116"', add
label define ind_lbl 0117 `"0117"', add
label define ind_lbl 0118 `"0118"', add
label define ind_lbl 0119 `"0119"', add
label define ind_lbl 0120 `"0120"', add
label define ind_lbl 0121 `"0121"', add
label define ind_lbl 0122 `"0122"', add
label define ind_lbl 0123 `"0123"', add
label define ind_lbl 0124 `"0124"', add
label define ind_lbl 0125 `"0125"', add
label define ind_lbl 0126 `"0126"', add
label define ind_lbl 0127 `"0127"', add
label define ind_lbl 0128 `"0128"', add
label define ind_lbl 0129 `"0129"', add
label define ind_lbl 0130 `"0130"', add
label define ind_lbl 0131 `"0131"', add
label define ind_lbl 0137 `"0137"', add
label define ind_lbl 0138 `"0138"', add
label define ind_lbl 0139 `"0139"', add
label define ind_lbl 0146 `"0146"', add
label define ind_lbl 0147 `"0147"', add
label define ind_lbl 0148 `"0148"', add
label define ind_lbl 0149 `"0149"', add
label define ind_lbl 0157 `"0157"', add
label define ind_lbl 0158 `"0158"', add
label define ind_lbl 0159 `"0159"', add
label define ind_lbl 0166 `"0166"', add
label define ind_lbl 0167 `"0167"', add
label define ind_lbl 0168 `"0168"', add
label define ind_lbl 0169 `"0169"', add
label define ind_lbl 0176 `"0176"', add
label define ind_lbl 0177 `"0177"', add
label define ind_lbl 0178 `"0178"', add
label define ind_lbl 0179 `"0179"', add
label define ind_lbl 0186 `"0186"', add
label define ind_lbl 0187 `"0187"', add
label define ind_lbl 0188 `"0188"', add
label define ind_lbl 0197 `"0197"', add
label define ind_lbl 0198 `"0198"', add
label define ind_lbl 0199 `"0199"', add
label define ind_lbl 0206 `"0206"', add
label define ind_lbl 0207 `"0207"', add
label define ind_lbl 0208 `"0208"', add
label define ind_lbl 0209 `"0209"', add
label define ind_lbl 0219 `"0219"', add
label define ind_lbl 0227 `"0227"', add
label define ind_lbl 0228 `"0228"', add
label define ind_lbl 0229 `"0229"', add
label define ind_lbl 0236 `"0236"', add
label define ind_lbl 0237 `"0237"', add
label define ind_lbl 0238 `"0238"', add
label define ind_lbl 0239 `"0239"', add
label define ind_lbl 0246 `"0246"', add
label define ind_lbl 0247 `"0247"', add
label define ind_lbl 0248 `"0248"', add
label define ind_lbl 0249 `"0249"', add
label define ind_lbl 0257 `"0257"', add
label define ind_lbl 0258 `"0258"', add
label define ind_lbl 0259 `"0259"', add
label define ind_lbl 0267 `"0267"', add
label define ind_lbl 0268 `"0268"', add
label define ind_lbl 0269 `"0269"', add
label define ind_lbl 0278 `"0278"', add
label define ind_lbl 0279 `"0279"', add
label define ind_lbl 0287 `"0287"', add
label define ind_lbl 0288 `"0288"', add
label define ind_lbl 0289 `"0289"', add
label define ind_lbl 0293 `"0293"', add
label define ind_lbl 0297 `"0297"', add
label define ind_lbl 0298 `"0298"', add
label define ind_lbl 0299 `"0299"', add
label define ind_lbl 0307 `"0307"', add
label define ind_lbl 0308 `"0308"', add
label define ind_lbl 0309 `"0309"', add
label define ind_lbl 0317 `"0317"', add
label define ind_lbl 0318 `"0318"', add
label define ind_lbl 0319 `"0319"', add
label define ind_lbl 0327 `"0327"', add
label define ind_lbl 0328 `"0328"', add
label define ind_lbl 0329 `"0329"', add
label define ind_lbl 0337 `"0337"', add
label define ind_lbl 0338 `"0338"', add
label define ind_lbl 0339 `"0339"', add
label define ind_lbl 0346 `"0346"', add
label define ind_lbl 0347 `"0347"', add
label define ind_lbl 0348 `"0348"', add
label define ind_lbl 0349 `"0349"', add
label define ind_lbl 0357 `"0357"', add
label define ind_lbl 0358 `"0358"', add
label define ind_lbl 0359 `"0359"', add
label define ind_lbl 0367 `"0367"', add
label define ind_lbl 0368 `"0368"', add
label define ind_lbl 0369 `"0369"', add
label define ind_lbl 0377 `"0377"', add
label define ind_lbl 0378 `"0378"', add
label define ind_lbl 0379 `"0379"', add
label define ind_lbl 0387 `"0387"', add
label define ind_lbl 0388 `"0388"', add
label define ind_lbl 0389 `"0389"', add
label define ind_lbl 0397 `"0397"', add
label define ind_lbl 0398 `"0398"', add
label define ind_lbl 0399 `"0399"', add
label define ind_lbl 0407 `"0407"', add
label define ind_lbl 0408 `"0408"', add
label define ind_lbl 0409 `"0409"', add
label define ind_lbl 0417 `"0417"', add
label define ind_lbl 0418 `"0418"', add
label define ind_lbl 0419 `"0419"', add
label define ind_lbl 0427 `"0427"', add
label define ind_lbl 0428 `"0428"', add
label define ind_lbl 0429 `"0429"', add
label define ind_lbl 0447 `"0447"', add
label define ind_lbl 0448 `"0448"', add
label define ind_lbl 0449 `"0449"', add
label define ind_lbl 0467 `"0467"', add
label define ind_lbl 0468 `"0468"', add
label define ind_lbl 0469 `"0469"', add
label define ind_lbl 0477 `"0477"', add
label define ind_lbl 0478 `"0478"', add
label define ind_lbl 0479 `"0479"', add
label define ind_lbl 0499 `"0499"', add
label define ind_lbl 0507 `"0507"', add
label define ind_lbl 0508 `"0508"', add
label define ind_lbl 0509 `"0509"', add
label define ind_lbl 0527 `"0527"', add
label define ind_lbl 0528 `"0528"', add
label define ind_lbl 0529 `"0529"', add
label define ind_lbl 0536 `"0536"', add
label define ind_lbl 0537 `"0537"', add
label define ind_lbl 0538 `"0538"', add
label define ind_lbl 0539 `"0539"', add
label define ind_lbl 0557 `"0557"', add
label define ind_lbl 0558 `"0558"', add
label define ind_lbl 0559 `"0559"', add
label define ind_lbl 0566 `"0566"', add
label define ind_lbl 0567 `"0567"', add
label define ind_lbl 0568 `"0568"', add
label define ind_lbl 0569 `"0569"', add
label define ind_lbl 0587 `"0587"', add
label define ind_lbl 0588 `"0588"', add
label define ind_lbl 0599 `"0599"', add
label define ind_lbl 0607 `"0607"', add
label define ind_lbl 0608 `"0608"', add
label define ind_lbl 0609 `"0609"', add
label define ind_lbl 0617 `"0617"', add
label define ind_lbl 0618 `"0618"', add
label define ind_lbl 0619 `"0619"', add
label define ind_lbl 0626 `"0626"', add
label define ind_lbl 0627 `"0627"', add
label define ind_lbl 0628 `"0628"', add
label define ind_lbl 0629 `"0629"', add
label define ind_lbl 0636 `"0636"', add
label define ind_lbl 0637 `"0637"', add
label define ind_lbl 0638 `"0638"', add
label define ind_lbl 0639 `"0639"', add
label define ind_lbl 0646 `"0646"', add
label define ind_lbl 0647 `"0647"', add
label define ind_lbl 0648 `"0648"', add
label define ind_lbl 0649 `"0649"', add
label define ind_lbl 0657 `"0657"', add
label define ind_lbl 0658 `"0658"', add
label define ind_lbl 0667 `"0667"', add
label define ind_lbl 0668 `"0668"', add
label define ind_lbl 0669 `"0669"', add
label define ind_lbl 0676 `"0676"', add
label define ind_lbl 0677 `"0677"', add
label define ind_lbl 0678 `"0678"', add
label define ind_lbl 0679 `"0679"', add
label define ind_lbl 0687 `"0687"', add
label define ind_lbl 0688 `"0688"', add
label define ind_lbl 0689 `"0689"', add
label define ind_lbl 0696 `"0696"', add
label define ind_lbl 0697 `"0697"', add
label define ind_lbl 0698 `"0698"', add
label define ind_lbl 0699 `"0699"', add
label define ind_lbl 0706 `"0706"', add
label define ind_lbl 0707 `"0707"', add
label define ind_lbl 0708 `"0708"', add
label define ind_lbl 0709 `"0709"', add
label define ind_lbl 0717 `"0717"', add
label define ind_lbl 0718 `"0718"', add
label define ind_lbl 0719 `"0719"', add
label define ind_lbl 0727 `"0727"', add
label define ind_lbl 0728 `"0728"', add
label define ind_lbl 0729 `"0729"', add
label define ind_lbl 0736 `"0736"', add
label define ind_lbl 0737 `"0737"', add
label define ind_lbl 0738 `"0738"', add
label define ind_lbl 0739 `"0739"', add
label define ind_lbl 0747 `"0747"', add
label define ind_lbl 0748 `"0748"', add
label define ind_lbl 0749 `"0749"', add
label define ind_lbl 0756 `"0756"', add
label define ind_lbl 0757 `"0757"', add
label define ind_lbl 0758 `"0758"', add
label define ind_lbl 0759 `"0759"', add
label define ind_lbl 0766 `"0766"', add
label define ind_lbl 0767 `"0767"', add
label define ind_lbl 0769 `"0769"', add
label define ind_lbl 0776 `"0776"', add
label define ind_lbl 0777 `"0777"', add
label define ind_lbl 0778 `"0778"', add
label define ind_lbl 0779 `"0779"', add
label define ind_lbl 0786 `"0786"', add
label define ind_lbl 0787 `"0787"', add
label define ind_lbl 0788 `"0788"', add
label define ind_lbl 0789 `"0789"', add
label define ind_lbl 0797 `"0797"', add
label define ind_lbl 0798 `"0798"', add
label define ind_lbl 0799 `"0799"', add
label define ind_lbl 0807 `"0807"', add
label define ind_lbl 0808 `"0808"', add
label define ind_lbl 0809 `"0809"', add
label define ind_lbl 0817 `"0817"', add
label define ind_lbl 0826 `"0826"', add
label define ind_lbl 0828 `"0828"', add
label define ind_lbl 0829 `"0829"', add
label define ind_lbl 0837 `"0837"', add
label define ind_lbl 0838 `"0838"', add
label define ind_lbl 0839 `"0839"', add
label define ind_lbl 0847 `"0847"', add
label define ind_lbl 0848 `"0848"', add
label define ind_lbl 0849 `"0849"', add
label define ind_lbl 0856 `"0856"', add
label define ind_lbl 0857 `"0857"', add
label define ind_lbl 0858 `"0858"', add
label define ind_lbl 0859 `"0859"', add
label define ind_lbl 0867 `"0867"', add
label define ind_lbl 0868 `"0868"', add
label define ind_lbl 0869 `"0869"', add
label define ind_lbl 0876 `"0876"', add
label define ind_lbl 0877 `"0877"', add
label define ind_lbl 0878 `"0878"', add
label define ind_lbl 0879 `"0879"', add
label define ind_lbl 0887 `"0887"', add
label define ind_lbl 0888 `"0888"', add
label define ind_lbl 0889 `"0889"', add
label define ind_lbl 0897 `"0897"', add
label define ind_lbl 0899 `"0899"', add
label define ind_lbl 0907 `"0907"', add
label define ind_lbl 0917 `"0917"', add
label define ind_lbl 0927 `"0927"', add
label define ind_lbl 0937 `"0937"', add
label define ind_lbl 0947 `"0947"', add
label define ind_lbl 0995 `"0995"', add
label define ind_lbl 0996 `"0996"', add
label define ind_lbl 0997 `"0997"', add
label define ind_lbl 0998 `"0998"', add
label define ind_lbl 0999 `"0999"', add
label values ind ind_lbl

label define incwage_lbl 000000 `"000000"'
label define incwage_lbl 000100 `"000100"', add
label define incwage_lbl 000200 `"000200"', add
label define incwage_lbl 000300 `"000300"', add
label define incwage_lbl 000400 `"000400"', add
label define incwage_lbl 000500 `"000500"', add
label define incwage_lbl 000600 `"000600"', add
label define incwage_lbl 000700 `"000700"', add
label define incwage_lbl 000800 `"000800"', add
label define incwage_lbl 000900 `"000900"', add
label define incwage_lbl 001000 `"001000"', add
label define incwage_lbl 001100 `"001100"', add
label define incwage_lbl 001200 `"001200"', add
label define incwage_lbl 001300 `"001300"', add
label define incwage_lbl 001400 `"001400"', add
label define incwage_lbl 001500 `"001500"', add
label define incwage_lbl 001600 `"001600"', add
label define incwage_lbl 001700 `"001700"', add
label define incwage_lbl 001800 `"001800"', add
label define incwage_lbl 001900 `"001900"', add
label define incwage_lbl 002000 `"002000"', add
label define incwage_lbl 002100 `"002100"', add
label define incwage_lbl 002200 `"002200"', add
label define incwage_lbl 002300 `"002300"', add
label define incwage_lbl 002400 `"002400"', add
label define incwage_lbl 002500 `"002500"', add
label define incwage_lbl 002600 `"002600"', add
label define incwage_lbl 002700 `"002700"', add
label define incwage_lbl 002800 `"002800"', add
label define incwage_lbl 002900 `"002900"', add
label define incwage_lbl 003000 `"003000"', add
label define incwage_lbl 003100 `"003100"', add
label define incwage_lbl 003200 `"003200"', add
label define incwage_lbl 003300 `"003300"', add
label define incwage_lbl 003400 `"003400"', add
label define incwage_lbl 003500 `"003500"', add
label define incwage_lbl 003600 `"003600"', add
label define incwage_lbl 003700 `"003700"', add
label define incwage_lbl 003800 `"003800"', add
label define incwage_lbl 003900 `"003900"', add
label define incwage_lbl 004000 `"004000"', add
label define incwage_lbl 004100 `"004100"', add
label define incwage_lbl 004200 `"004200"', add
label define incwage_lbl 004300 `"004300"', add
label define incwage_lbl 004400 `"004400"', add
label define incwage_lbl 004500 `"004500"', add
label define incwage_lbl 004600 `"004600"', add
label define incwage_lbl 004700 `"004700"', add
label define incwage_lbl 004800 `"004800"', add
label define incwage_lbl 004900 `"004900"', add
label define incwage_lbl 005000 `"005000"', add
label define incwage_lbl 005100 `"005100"', add
label define incwage_lbl 005200 `"005200"', add
label define incwage_lbl 005300 `"005300"', add
label define incwage_lbl 005400 `"005400"', add
label define incwage_lbl 005500 `"005500"', add
label define incwage_lbl 005600 `"005600"', add
label define incwage_lbl 005700 `"005700"', add
label define incwage_lbl 005800 `"005800"', add
label define incwage_lbl 005900 `"005900"', add
label define incwage_lbl 006000 `"006000"', add
label define incwage_lbl 006100 `"006100"', add
label define incwage_lbl 006200 `"006200"', add
label define incwage_lbl 006300 `"006300"', add
label define incwage_lbl 006400 `"006400"', add
label define incwage_lbl 006500 `"006500"', add
label define incwage_lbl 006600 `"006600"', add
label define incwage_lbl 006700 `"006700"', add
label define incwage_lbl 006800 `"006800"', add
label define incwage_lbl 006900 `"006900"', add
label define incwage_lbl 007000 `"007000"', add
label define incwage_lbl 007100 `"007100"', add
label define incwage_lbl 007200 `"007200"', add
label define incwage_lbl 007300 `"007300"', add
label define incwage_lbl 007400 `"007400"', add
label define incwage_lbl 007500 `"007500"', add
label define incwage_lbl 007600 `"007600"', add
label define incwage_lbl 007700 `"007700"', add
label define incwage_lbl 007800 `"007800"', add
label define incwage_lbl 007900 `"007900"', add
label define incwage_lbl 008000 `"008000"', add
label define incwage_lbl 008100 `"008100"', add
label define incwage_lbl 008200 `"008200"', add
label define incwage_lbl 008300 `"008300"', add
label define incwage_lbl 008400 `"008400"', add
label define incwage_lbl 008500 `"008500"', add
label define incwage_lbl 008600 `"008600"', add
label define incwage_lbl 008700 `"008700"', add
label define incwage_lbl 008800 `"008800"', add
label define incwage_lbl 008900 `"008900"', add
label define incwage_lbl 009000 `"009000"', add
label define incwage_lbl 009100 `"009100"', add
label define incwage_lbl 009200 `"009200"', add
label define incwage_lbl 009300 `"009300"', add
label define incwage_lbl 009400 `"009400"', add
label define incwage_lbl 009500 `"009500"', add
label define incwage_lbl 009600 `"009600"', add
label define incwage_lbl 009700 `"009700"', add
label define incwage_lbl 009800 `"009800"', add
label define incwage_lbl 009900 `"009900"', add
label define incwage_lbl 010000 `"010000"', add
label define incwage_lbl 999998 `"Missing"', add
label define incwage_lbl 999999 `"N/A"', add
label values incwage incwage_lbl

label define versionhist_lbl 01 `"Public release version 1"'
label define versionhist_lbl 02 `"Public release version 2"', add
label define versionhist_lbl 03 `"Public release version 3"', add
label values versionhist versionhist_lbl