-- data cleaning 
SELECT * 
FROM world_layoffs.layoffs;

CREATE TABLE world2.layoffs_staging 
LIKE world_layoffs.layoffs;

INSERT layoffs_staging 
SELECT * FROM world2.layoffs;
SELECT *
FROM world2.layoffs_staging;


SELECT company, industry, total_laid_off,`date`,
		ROW_NUMBER() OVER (
			PARTITION BY company, industry, total_laid_off,`date`) AS row_num
	FROM 
		world2.layoffs_staging;
        
        
        SELECT *
FROM (
	SELECT company, industry, total_laid_off,`date`,
		ROW_NUMBER() OVER (
			PARTITION BY company, industry, total_laid_off,`date`
			) AS row_num
	FROM 
		world2.layoffs_staging
) duplicates
WHERE 
	row_num > 1;
    
    SELECT *
FROM (
	SELECT company, location, industry, total_laid_off,percentage_laid_off,`date`, stage, country, funds_raised_millions,
		ROW_NUMBER() OVER (
			PARTITION BY company, location, industry, total_laid_off,percentage_laid_off,`date`, stage, country, funds_raised_millions
			) AS row_num
	FROM 
		world2.layoffs_staging
) duplicates
WHERE 
	row_num > 1;
    
DELETE
FROM DELETE_CTE
;
WITH DELETE_CTE AS (
	SELECT company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions, 
    ROW_NUMBER() OVER (PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) AS row_num
	FROM world2.layoffs_staging
)
DELETE FROM world2.layoffs_staging
WHERE (company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions, row_num) IN (
	SELECT company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions, row_num
	FROM DELETE_CTE
) AND row_num > 1;
ALTER TABLE world2.layoffs_staging ADD row_num INT;
  SELECT * FROM world2.layoffs_staging;  
    
    
    CREATE TABLE `world2`.`layoffs_staging3` (
`company` text,
`location`text,
`industry`text,
`total_laid_off` INT,
`percentage_laid_off` text,
`date` text,
`stage`text,
`country` text,
`funds_raised_millions` int,
row_num INT
);
INSERT INTO `world2`.`layoffs_staging3`
(`company`,
`location`,
`industry`,
`total_laid_off`,
`percentage_laid_off`,
`date`,
`stage`,
`country`,
`funds_raised_millions`,
`row_num`)
SELECT `company`,
`location`,
`industry`,
`total_laid_off`,
`percentage_laid_off`,
`date`,
`stage`,
`country`,
`funds_raised_millions`,
		ROW_NUMBER() OVER (
			PARTITION BY company, location, industry, total_laid_off,percentage_laid_off,`date`, stage, country, funds_raised_millions
			) AS row_num
	FROM 
		world2.layoffs_staging;
        
        DELETE FROM world2.layoffs_staging3
WHERE row_num >= 2;


SELECT * 
FROM world2.layoffs_staging3;

SELECT DISTINCT industry
FROM layoffs_staging3
ORDER BY industry;

SELECT *
FROM layoffs_staging3
WHERE industry IS NULL 
OR industry = ''
ORDER BY industry;

SELECT *
FROM layoffs_staging3
WHERE company LIKE 'Bally%';

SELECT *
FROM layoffs_staging3
WHERE company LIKE 'airbnb%';

UPDATE layoffs_staging3
SET industry = NULL
WHERE industry = '';

SELECT *
FROM layoffs_staging3
WHERE industry IS NULL 
OR industry = ''
ORDER BY industry;

UPDATE layoffs_staging3 t1
JOIN layoffs_staging3 t2
ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL
AND t2.industry IS NOT NULL;

SELECT *
FROM layoffs_staging3
WHERE industry IS NULL 
OR industry = ''
ORDER BY industry;

SELECT DISTINCT industry
FROM layoffs_staging3
ORDER BY industry;

UPDATE layoffs_staging3
SET industry = 'Crypto'
WHERE industry IN ('Crypto Currency', 'CryptoCurrency');

SELECT DISTINCT industry
FROM layoffs_staging3
ORDER BY industry;

SELECT *
FROM layoffs_staging3;

SELECT DISTINCT country
FROM layoffs_staging3
ORDER BY country;


UPDATE layoffs_staging3
SET country = TRIM(TRAILING '.' FROM country);


SELECT DISTINCT country
FROM layoffs_staging3
ORDER BY country;

SELECT *
FROM layoffs_staging3;
UPDATE layoffs_staging3
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

ALTER TABLE layoffs_staging3
MODIFY COLUMN `date` DATE;

SELECT *
FROM layoffs_staging3;

SELECT *
FROM layoffs_staging3
WHERE total_laid_off IS NULL;

SELECT *
FROM layoffs_staging3
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;


DELETE FROM layoffs_staging3
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

SELECT * 
FROM layoffs_staging3;

ALTER TABLE layoffs_staging3
DROP COLUMN row_num;

select * from layoffs_staging3