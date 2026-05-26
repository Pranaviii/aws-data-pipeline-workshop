-- =====================================================
-- AWS DATA PIPELINE WORKSHOP
-- ATHENA VALIDATION & ANALYTICS QUERIES
-- =====================================================

-- =====================================================
-- 1. TOTAL ROW COUNT VALIDATION
-- =====================================================

SELECT COUNT(*) AS total_rows
FROM processed;

-- Result:
-- 7041
-- was 108,875

-- =====================================================
-- 2. NULL VALUE VALIDATION
-- =====================================================

SELECT
    COUNT(*) AS null_ratings
FROM processed
WHERE rating IS NULL
   OR rating = '';
-- 255


SELECT
    COUNT(*) AS null_movies
FROM processed
WHERE movies IS NULL
   OR movies = '';
-- 0


SELECT
    COUNT(*) AS null_genres
FROM processed
WHERE genre IS NULL
   OR genre = '';
-- 9

-- =====================================================
-- 3. AVERAGE MOVIE RATING
-- =====================================================

SELECT
    AVG(TRY_CAST(rating AS DOUBLE)) AS avg_rating
FROM processed
WHERE TRY_CAST(rating AS DOUBLE) IS NOT NULL;

-- Result:
-- 	6.86145004420862


-- =====================================================
-- 4. MIN/MAX RATING VALIDATION
-- =====================================================

SELECT
    MIN(TRY_CAST(rating AS DOUBLE)) AS min_rating,
    MAX(TRY_CAST(rating AS DOUBLE)) AS max_rating
FROM processed
WHERE TRY_CAST(rating AS DOUBLE) IS NOT NULL;
-- min - 1.1, max - 9.9

-- =====================================================
-- 5. TOP 10 HIGHEST RATED MOVIES
-- =====================================================

SELECT
    movies,
    genre,
    TRY_CAST(rating AS DOUBLE) AS rating_value
FROM processed
WHERE TRY_CAST(rating AS DOUBLE) IS NOT NULL
ORDER BY rating_value DESC
LIMIT 10;
'''
#	movies	                                    genre	                    rating_value
1	 BoJack Horseman	                  Animation, Comedy, Drama            	        9.9
2	 Avatar: The Last Airbender            Animation, Action, Adventure            	    9.9
3	 Dexter	                              Crime, Drama, Mystery            	            9.8
4	 Avatar: The Last Airbender	           Animation, Action, Adventure            	    9.8
5	 Dark	                                Crime, Drama, Mystery            	        9.7
6	 The Midnight Gospel	                Animation, Adventure, Comedy            	9.7
7	 She-Ra and the Princesses of Power	    Animation, Action, Adventure            	9.7
8	 Avatar: The Last Airbender	                Animation, Action, Adventure            9.7
9	 She-Ra and the Princesses of Power	    Animation, Action, Adventure            	9.7
10	 Avatar: The Last Airbender	            Animation, Action, Adventure            	9.6

'''


### Insights

- Crime and Drama genres dominated the highest-rated titles.
- Multiple episodes/titles from *Dark* and *Dexter* appeared in the top rankings.
- Animation-based content such as *BoJack Horseman* also achieved extremely high ratings.
- The cleaned dataset successfully enabled meaningful analytical ranking after malformed values were removed during ETL.

-- =====================================================
-- 6. TOP 10 MOST COMMON GENRES
-- =====================================================

SELECT
    genre,
    COUNT(*) AS total_movies
FROM processed
WHERE genre IS NOT NULL
  AND genre <> ''
GROUP BY genre
ORDER BY total_movies DESC
LIMIT 10;

''' 
#	genre	                            total_movies
1	Comedy                                  	595
2	Animation, Action, Adventure            	510
3	Drama            	                        365
4	Documentary                                	362
5	Crime, Drama, Mystery                    	246
6	Comedy, Drama                            	218
7	Drama, Romance                           	161
8	Comedy, Drama, Romance                    	154
9	Action, Crime, Drama                      	133
10	Animation, Adventure, Comedy            	125

'''
-- =====================================================
-- 7. MOVIES WITH HIGHEST VOTE COUNTS
-- =====================================================

SELECT
    movies,
    votes
FROM processed
WHERE votes IS NOT NULL
  AND votes <> ''
ORDER BY votes DESC
LIMIT 10;
'''
#	movies	                                            votes
1	Bed & Breakfast: Love is a Happy Accident	        999
2	 She-Ra and the Princesses of Power	                999
3	 Dead to Me	                                        999
4	The Day I Met El Chapo: The Kate Del Castillo Story	998
5	 She-Ra and the Princesses of Power	                997
6	Alien Xmas	                                        997
7	 The Midnight Gospel                              	997
8	Iron Fists and Kung Fu Kicks                    	996
9	Itai no wa Iya nano de Bougyoryoku ni Kyokufuri Shitai to Omoimasu	996
10	Been So Long	                                    996

'''

-- =====================================================
-- 8. YEAR DISTRIBUTION ANALYSIS
-- =====================================================

SELECT
    year,
    COUNT(*) AS total_titles
FROM processed
WHERE year IS NOT NULL
  AND year <> ''
GROUP BY year
ORDER BY total_titles DESC
LIMIT 20;
'''
#	year	total_titles
1	(2020)	    545
2	(2020– )	489
3	(2019)	    417
4	(2018)	    380
5	(2017)	    326
6	(2021)	    310
7	(2016)	    269
8	(2019– )	263
9	(2021– )	253
10	(2018– )	209
11	(2015)	    202
12	(2014)	    151
13	(2013)	    148
14	(2017– )	140
15	(2018–2020)	110
16	(2019–2020)	108
17	(2012)	    96
18	(2005–2008)	77
19	(2017 TV Special)	77
20	(2011)	    68

'''

-- =====================================================
-- 9. RUNTIME ANALYSIS
-- =====================================================

SELECT
    AVG(runtime) AS avg_runtime,
    MIN(runtime) AS min_runtime,
    MAX(runtime) AS max_runtime
FROM processed
WHERE runtime IS NOT NULL;

'''
#	avg_runtime	min_runtime	max_runtime
1	68.68853855986366	1	853

'''
-- =====================================================
-- 10. DISTINCT GENRE COUNT
-- =====================================================

SELECT
    COUNT(DISTINCT genre) AS unique_genres
FROM processed;
-- 479

-- =====================================================
-- 11. DATA QUALITY CHECK
-- Detect malformed ratings
-- =====================================================

SELECT
    rating,
    COUNT(*) AS occurrences
FROM processed
WHERE TRY_CAST(rating AS DOUBLE) IS NULL
GROUP BY rating
ORDER BY occurrences DESC;
-- 225

-- =====================================================
-- 12. SAMPLE DATA PREVIEW
-- =====================================================

SELECT *
FROM processed
LIMIT 20;
/*

# 🎬 Movies & TV Shows

| # | Title | Year | Genre | Rating | Votes | Runtime | Stars |
|---|-------|------|-------|--------|-------|---------|-------|
| 1 | Blood Red Sky | 2021 | Action, Horror, Thriller | ⭐ 6.1 | 21,062 | 121 min | Peri Baumeister, Carl Anton Koch, Alexander Scheer, Kais Setti |
| 2 | Masters of the Universe: Revelation | 2021– | Animation, Action, Adventure | ⭐ 5.0 | 17,870 | 25 min | Chris Wood, Sarah Michelle Gellar, Lena Headey, Mark Hamill |
| 3 | The Walking Dead | 2010–2022 | Drama, Horror, Thriller | ⭐ 8.2 | 885,805 | 44 min | Andrew Lincoln, Norman Reedus, Melissa McBride, Lauren Cohan |
| 4 | Rick and Morty | 2013– | Animation, Adventure, Comedy | ⭐ 9.2 | 414,849 | 23 min | Justin Roiland, Chris Parnell, Spencer Grammer, Sarah Chalke |
| 5 | Outer Banks | 2020– | Action, Crime, Drama | ⭐ 7.6 | 25,858 | 50 min | Chase Stokes, Madelyn Cline, Madison Bailey, Jonathan Daviss |
| 6 | The Last Letter from Your Lover | 2021 | Drama, Romance | ⭐ 6.8 | 5,283 | 110 min | Shailene Woodley, Joe Alwyn, Wendy Nottingham, Felicity Jones |
| 7 | Dexter | 2006–2013 | Crime, Drama, Mystery | ⭐ 8.6 | 665,387 | 53 min | Michael C. Hall, Jennifer Carpenter, David Zayas, James Remar |
| 8 | Never Have I Ever | 2020– | Comedy | ⭐ 7.9 | 34,530 | 30 min | Maitreyi Ramakrishnan, Poorna Jagannathan, Darren Barnet, John McEnroe |
| 9 | Virgin River | 2019– | Drama, Romance | ⭐ 7.4 | 27,279 | 44 min | Alexandra Breckenridge, Martin Henderson, Colin Lawrence, Tim Matheson |
| 10 | Gunpowder Milkshake | 2021 | Action, Adventure, Thriller | ⭐ 6.0 | 17,989 | 114 min | Karen Gillan, Lena Headey, Carla Gugino, Michelle Yeoh |
| 11 | Lucifer | 2016–2021 | Crime, Drama, Fantasy | ⭐ 8.1 | 264,222 | 42 min | Tom Ellis, Lesley-Ann Brandt, Lauren German, D.B. Woodside |
| 12 | Fear Street: 1994 | 2021 | Drama, Horror, Mystery | ⭐ 6.2 | 50,148 | 107 min | Kiana Madeira, Olivia Scott Welch, Benjamin Flores Jr., Julia Rehwald |
| 13 | American Horror Story | 2011– | Drama, Horror, Thriller | ⭐ 8.0 | 286,488 | 60 min | Lady Gaga, Kathy Bates, Angela Bassett, Sarah Paulson |
| 14 | Grey's Anatomy | 2005– | Drama, Romance | ⭐ 7.5 | 266,258 | 41 min | Ellen Pompeo, Chandra Wilson, James Pickens Jr., Justin Chambers |
| 15 | Breaking Bad | 2008–2013 | Crime, Drama, Thriller | ⭐ 9.4 | 1,552,311 | 49 min | Bryan Cranston, Aaron Paul, Anna Gunn, Betsy Brandt |
| 16 | The Good Doctor | 2017– | Drama | ⭐ 8.1 | 70,871 | 41 min | Freddie Highmore, Hill Harper, Richard Schiff, Antonia Thomas |
| 17 | Atypical | 2017–2021 | Comedy, Drama | ⭐ 8.3 | 71,544 | 30 min | Jennifer Jason Leigh, Keir Gilchrist, Brigette Lundy-Paine, Michael Rapaport |
| 18 | Stranger Things | 2016– | Drama, Fantasy, Horror | ⭐ 8.7 | 885,856 | 51 min | Millie Bobby Brown, Finn Wolfhard, Winona Ryder, David Harbour |
| 19 | Fear Street: 1978 | 2021 | Drama, Horror, Mystery | ⭐ 6.8 | 36,634 | 109 min | Sadie Sink, Emily Rudd, Ryan Simpkins, McCabe Slye |
| 20 | Friends | 1994–2004 | Comedy, Romance | ⭐ 8.9 | 880,918 | 22 min | Jennifer Aniston, Courteney Cox, Lisa Kudrow, Matt LeBlanc |

---

## Descriptions

### 1. Blood Red Sky (2021)
**Genre:** Action, Horror, Thriller | **Rating:** 6.1 | **Runtime:** 121 min

A woman with a mysterious illness is forced into action when a group of terrorists attempt to hijack a transatlantic overnight flight.


### 2. Masters of the Universe: Revelation (2021–)
**Genre:** Animation, Action, Adventure | **Rating:** 5.0 | **Runtime:** 25 min

The war for Eternia begins again in what may be the final battle between He-Man and Skeletor. A new animated series from writer-director Kevin Smith.

---

### 3. The Walking Dead (2010–2022)
**Genre:** Drama, Horror, Thriller | **Rating:** 8.2 | **Runtime:** 44 min

Sheriff Deputy Rick Grimes wakes up from a coma to learn the world is in ruins and must lead a group of survivors to stay alive.

---

### 4. Rick and Morty (2013–)
**Genre:** Animation, Adventure, Comedy | **Rating:** 9.2 | **Runtime:** 23 min

An animated series that follows the exploits of a super scientist and his not-so-bright grandson.

---

### 5. Outer Banks (2020–)
**Genre:** Action, Crime, Drama | **Rating:** 7.6 | **Runtime:** 50 min

A group of teenagers from the wrong side of the tracks stumble upon a treasure map that unearths a long buried secret.

---

### 6. The Last Letter from Your Lover (2021)
**Genre:** Drama, Romance | **Rating:** 6.8 | **Runtime:** 110 min

A pair of interwoven stories set in the past and present follow an ambitious journalist determined to solve the mystery of a forbidden love affair at the center of a trove of secret love letters from 1965.

---

### 7. Dexter (2006–2013)
**Genre:** Crime, Drama, Mystery | **Rating:** 8.6 | **Runtime:** 53 min

By day, mild-mannered Dexter is a blood-spatter analyst for the Miami police. But at night, he is a serial killer who only targets other murderers.

---

### 8. Never Have I Ever (2020–)
**Genre:** Comedy | **Rating:** 7.9 | **Runtime:** 30 min

The complicated life of a modern-day first generation Indian American teenage girl, inspired by Mindy Kaling's own childhood.

---

### 9. Virgin River (2019–)
**Genre:** Drama, Romance | **Rating:** 7.4 | **Runtime:** 44 min

Seeking a fresh start, nurse practitioner Melinda Monroe moves from Los Angeles to a remote Northern California town and is surprised by what and who she finds.

---

### 10. Gunpowder Milkshake (2021)
**Genre:** Action, Adventure, Thriller | **Rating:** 6.0 | **Runtime:** 114 min

Three generations of women fight back against those who could take everything from them.

---

### 11. Lucifer (2016–2021)
**Genre:** Crime, Drama, Fantasy | **Rating:** 8.1 | **Runtime:** 42 min

Lucifer Morningstar has decided he's had enough of being the dutiful servant in Hell and decides to spend some time on Earth to better understand humanity. He settles in Los Angeles - the City of Angels.

---

### 12. Fear Street: 1994 (2021)
**Genre:** Drama, Horror, Mystery | **Rating:** 6.2 | **Runtime:** 107 min

A circle of teenage friends accidentally encounter the ancient evil responsible for a series of brutal murders that have plagued their town for over 300 years. Welcome to Shadyside.

---

### 13. American Horror Story (2011–)
**Genre:** Drama, Horror, Thriller | **Rating:** 8.0 | **Runtime:** 60 min

An anthology series centering on different characters and locations, including a house with a murderous past, an insane asylum, a witch coven, a freak show circus, a haunted hotel, a possessed farmhouse, a cult, the apocalypse, and a slasher summer camp.

---

### 14. Grey's Anatomy (2005–)
**Genre:** Drama, Romance | **Rating:** 7.5 | **Runtime:** 41 min

A drama centered on the personal and professional lives of five surgical interns and their supervisors.

---

### 15. Breaking Bad (2008–2013)
**Genre:** Crime, Drama, Thriller | **Rating:** 9.4 | **Runtime:** 49 min

A high school chemistry teacher diagnosed with inoperable lung cancer turns to manufacturing and selling methamphetamine in order to secure his family's future.

---

### 16. The Good Doctor (2017–)
**Genre:** Drama | **Rating:** 8.1 | **Runtime:** 41 min

Shaun Murphy, a young surgeon with autism and Savant syndrome, is recruited into the surgical unit of a prestigious hospital.

---

### 17. Atypical (2017–2021)
**Genre:** Comedy, Drama | **Rating:** 8.3 | **Runtime:** 30 min

Sam, an 18-year-old on the autism spectrum, decides it's time to find a girlfriend, a journey that sets Sam's mom on her own life-changing path as her son seeks more independence.

---

### 18. Stranger Things (2016–)
**Genre:** Drama, Fantasy, Horror | **Rating:** 8.7 | **Runtime:** 51 min

When a young boy disappears, his mother, a police chief and his friends must confront terrifying supernatural forces in order to get him back.

---

### 19. Fear Street: 1978 (2021)
**Genre:** Drama, Horror, Mystery | **Rating:** 6.8 | **Runtime:** 109 min

Shadyside, 1978. School's out for summer and the activities at Camp Nightwing are about to begin. But when another Shadysider is possessed with the urge to kill, the fun in the sun becomes a gruesome fight for survival.

---

### 20. Friends (1994–2004)
**Genre:** Comedy, Romance | **Rating:** 8.9 | **Runtime:** 22 min

Follows the personal and professional lives of six twenty to thirty-something-year-old friends living in Manhattan.

*/

-- =====================================================
-- 13. PARQUET DATA VALIDATION
-- =====================================================

SHOW CREATE TABLE processed;

'''
CREATE EXTERNAL TABLE `processed`(
  `movies` string, 
  `year` string, 
  `genre` string, 
  `rating` string, 
  `one-line` string, 
  `stars` string, 
  `votes` string, 
  `runtime` bigint, 
  `gross` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  's3://pranavi-aws-workshop-2026/processed/'
TBLPROPERTIES (
  'CRAWL_RUN_ID'='6d03f599-95e7-4656-8fcf-560f1f33ce22', 
  'CrawlerSchemaDeserializerVersion'='1.0', 
  'CrawlerSchemaSerializerVersion'='1.0', 
  'UPDATED_BY_CRAWLER'='proc_data', 
  'averageRecordSize'='283', 
  'classification'='parquet', 
  'compressionType'='none', 
  'objectCount'='1', 
  'recordCount'='7041', 
  'sizeKey'='1253802', 
  'typeOfData'='file')
'''
-- =====================================================
-- 14. GENRE VS AVG RATING ANALYSIS
-- =====================================================

SELECT
    genre,
    ROUND(AVG(TRY_CAST(rating AS DOUBLE)), 2) AS avg_genre_rating,
    COUNT(*) AS total_titles
FROM processed
WHERE TRY_CAST(rating AS DOUBLE) IS NOT NULL
GROUP BY genre
HAVING COUNT(*) > 20
ORDER BY avg_genre_rating DESC
LIMIT 15;

'''
#	genre	                    avg_genre_rating	total_titles
1	Action, Drama, History            	8.09	        23
2   Animation, Comedy, Drama            8.03	        50
3	Crime, Drama, Mystery            	7.71	        244
4	Animation, Action, Adventure        7.69	        504
5	Action, Drama, Fantasy            	7.68	        26
6	Comedy, Drama, Fantasy            	7.65	        31
7	Crime, Drama, Fantasy            	7.63	        30
8	Animation, Action, Comedy           7.62	        69
9	Documentary, Sport            	    7.54	        45
10	Animation, Comedy            	    7.53            22
11	Comedy, Crime, Drama            	7.49	        64
12	Documentary, History            	7.38	        32
13	Documentary, Crime, History         7.36	        36
14	Animation, Action, Fantasy          7.36	        27
15	Animation, Action, Drama            7.35	        35

'''
-- =====================================================
-- 15. TOP RATED DRAMA MOVIES
-- =====================================================

SELECT
    movies,
    genre,
    TRY_CAST(rating AS DOUBLE) AS rating_value
FROM processed
WHERE genre LIKE '%Drama%'
  AND TRY_CAST(rating AS DOUBLE) IS NOT NULL
ORDER BY rating_value DESC
LIMIT 10;

'''
#	movies	                genre	                    rating_value
1	 BoJack Horseman	    Animation, Comedy, Drama            9.9
2	 Dexter	                Crime, Drama, Mystery            	9.8
3	 Dark	                Crime, Drama, Mystery            	9.7
4	 Dark	                Crime, Drama, Mystery            	9.6
5	 Anne	                Drama, Family                   	9.6
6	 Dexter	                Crime, Drama, Mystery            	9.6
7	 Dark                   Crime, Drama, Mystery            	9.6
8	 BoJack Horseman	    Animation, Comedy, Drama            9.6
9	 Cobra Kai	            Action, Comedy, Drama            	9.5
10	 Dark	                Crime, Drama, Mystery            	9.5

'''

-- =====================================================
-- END OF VALIDATION QUERIES
-- =====================================================