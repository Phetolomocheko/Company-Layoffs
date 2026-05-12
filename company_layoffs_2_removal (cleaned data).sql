SELECT * FROM world_layoffs.company_layoffs_2_removal;



DELETE
FROM company_layoffs_2_removal
WHERE row_num>1;

SELECT * 
FROM company_layoffs_2_removal;



-- 2. Standardizing the data

SELECT company, TRIM(company)
FROM company_layoffs_2_removal;

UPDATE company_layoffs_2_removal
SET company= TRIM(company);

SELECT DISTINCT industry
FROM company_layoffs_2_removal
ORDER BY 1;

SELECT *
FROM company_layoffs_2_removal
WHERE industry LIKE 'Crypto%';

UPDATE company_layoffs_2_removal
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';

SELECT DISTINCT location
FROM company_layoffs_2_removal
;

SELECT DISTINCT country
FROM company_layoffs_2_removal
ORDER BY 1;

UPDATE company_layoffs_2_removal
SET industry = 'United States'
WHERE industry LIKE 'United States%';

SELECT 'date'
FROM company_layoffs_2_removal;

UPDATE company_layoffs_2_removal
SET `date`= STR_TO_DATE (`date`, '%m/%d/%Y');

ALTER TABLE company_layoffs_2_removal
MODIFY COLUMN `date` DATE;


SELECT * 
FROM company_layoffs_2_removal;


-- 4. NULL AND BLANK

SELECT * 
FROM company_layoffs_2_removal
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

UPDATE company_layoffs_2_removal
SET industry = NULL 
WHERE industry = ' ';

SELECT *
FROM company_layoffs_2_removal
WHERE industry IS NULL;

SELECT *
FROM company_layoffs_2_removal
WHERE company = 'Airbnb';

SELECT *
FROM company_layoffs_2_removal t1
JOIN company_layoffs_2_removall t2
	ON t1.company = t2.company
WHERE (t1.industry is NULL)
AND t2.industry is NOT NULL;

UPDATE company_layoffs_2_removal t1
JOIN company_layoffs_2_removal t2
	ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE (t1.industry is NULL)
AND t2.industry is NOT NULL;

DELETE 
FROM company_layoffs_2_removal
WHERE total_laid_offs IS NULL
AND percentage_laid_off IS NULL;

SELECT*
FROM company_layoffs_2_removal;

ALTER TABLE company_layoffs_2_removal
DROP COLUMN row_num;