SELECT * 
FROM layoffs;

CREATE TABLE layoffs_staging
LIKE layoffs;

INSERT layoffs_staging
SELECT *
FROM layoffs;

SELECT *, 
ROW_NUMBER() OVER(
PARTITION BY company, industry, total_laid_off, percentage_laid_off, `date`) AS row_num
FROM layoffs_staging; 

WITH duplicate_cte AS
(
SELECT *, 
ROW_NUMBER() OVER(
PARTITION BY company, industry, total_laid_off, percentage_laid_off, `date`) AS row_num
FROM layoffs_staging
)
SELECT *
FROM duplicate_cte 
WHERE row_num > 1;

SELECT company, TRIM(company)
FROM layoffs _staging1;

SELECT * 
FROM layoffs_staging
WHERE industry LIKE 'crypto%' ;

SELECT DISTINCT(country), TRIM(TRAILING '.' FROM country)
FROM layoffs_staging
ORDER BY 1 ASC;

UPDATE country
SET country = TRIM(TRAILING '.' FROM country)
WHERE country LIKE 'United States%';

SELECT `date`,
STR_TO_DATE(`date`,'%m/%d/%Y')
FROM layoffs_staging;

UPDATE  layoffs_staging
SET `date` =STR_TO_DATE(`date`,'%m/%d/%Y');

ALTER TABLE layoffs_staging
MODIFY COLUMN `date` DATE;

SELECT * 
FROM layoffs_staging
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

UPDATE layoffs_staging
SET industry = NULL
WHERE industry = '';

SELECT t1.industry, t2.industry
FROM layoffs_staging t1
JOIN layoffs_staging t2 
ON t1.company = t2.company
WHERE (t1.industry IS NULL OR t1.industry = '.') AND 
t2.industry IS NOT NULL;

SELECT * 
FROM layoffs_staging
WHERE industry = NULL;


DELETE
FROM layoffs_staging
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

SELECT * 
FROM layoffs_staging

