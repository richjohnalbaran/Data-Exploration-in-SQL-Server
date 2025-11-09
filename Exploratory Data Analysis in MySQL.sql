-- Exploratory Data Analysis

SELECT * 
FROM layoffs_staging2;

-- Check the highest value of laid off employees
SELECT MAX(total_laid_off)
FROM layoffs_staging2;

-- Check for the highest total and percentage laid off
SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM layoffs_staging2;

-- Check which company/companies have the highest number of laid off employees.
SELECT *
FROM layoffs_staging2
WHERE total_laid_off = 22000;

-- Check which companies have percentage laid off 98%
SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = '98%';

-- Check which companies have laid off percentage of 100% and ordered by the most laid off employees.
SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = '100%'
ORDER BY total_laid_off DESC;

-- Check which companies have percentage laid off of 100% and have the highest funding.
SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = '100%'
ORDER BY funds_raised DESC;

-- Check the total laid off employees per company and its consecutive laid off dates.
SELECT company, SUM(total_laid_off), `date`
FROM layoffs_staging2
GROUP BY company, `date`
ORDER BY 2 DESC;

SELECT MIN(`date`), MAX(`date`)
FROM layoffs_staging2;

SELECT company, MAX(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;

SELECT industry, MAX(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY industry
ORDER BY 2 DESC;

SELECT country, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY country
ORDER BY 2 DESC;

SELECT YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY 1 DESC;

SELECT SUBSTRING(`date`, 1, 7) AS `Month`, SUM(total_laid_off)
FROM layoffs_staging2
WHERE SUBSTRING(`date`, 1, 7) IS NOT NULL
GROUP BY `Month`
ORDER BY 1 ASC;

WITH Rolling_Total AS 
(
SELECT SUBSTRING(`date`, 1, 7) AS `Month`, SUM(total_laid_off) AS total_off
FROM layoffs_staging2
WHERE SUBSTRING(`date`, 1, 7) IS NOT NULL
GROUP BY `Month`
ORDER BY 1 ASC
)
SELECT `Month`, total_off, SUM(total_off) OVER(ORDER BY `Month`) AS rolling_total
FROM Rolling_Total;

SELECT company, YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, YEAR(`date`)
ORDER BY 3 DESC;

WITH Company_Year (company, years, total_laid_off) AS 
(
SELECT company, YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, YEAR(`date`)
), Company_Year_Rank AS 
(SELECT *, 
DENSE_RANK() OVER (PARTITION BY years ORDER BY total_laid_off DESC) AS Ranking
FROM Company_Year
WHERE years IS NOT NULL
)
SELECT * 
FROM Company_Year_Rank
WHERE Ranking <= 5
;












