/*

cleaning data in sql queries

*/ 

select*
from [NashvilleHousing].[dbo].[Nashville Housing ]

---------------------------------------------------------------------------

--standardize  data format

select saledate, convert(Date,saledate)
from [NashvilleHousing].[dbo].[Nashville Housing ]

update [Nashville housing] 
set saledate = convert(date,saledate)

------------------------------------------------------------------

--populate property adress data

select *
from [NashvilleHousing].[dbo].[Nashville Housing ]
--WHERE [PropertyAddress] IS NULL
ORDER BY ParcelID


select a.ParcelID, a.PropertyAddress, b.ParcelID, b.PropertyAddress, ISNULL(a.PropertyAddress,b.PropertyAddress)
from [NashvilleHousing].[dbo].[Nashville Housing ] a
join [NashvilleHousing].[dbo].[Nashville Housing ] b
   on a.ParcelID = b.ParcelID
   and a.UniqueID <> b.UniqueID 
where a.PropertyAddress is null


update a
set PropertyAddress = isnull(a.PropertyAddress,b.PropertyAddress)
from [NashvilleHousing].[dbo].[Nashville Housing ] a
join [NashvilleHousing].[dbo].[Nashville Housing ] b
   on a.ParcelID = b.ParcelID
   and a.UniqueID <> b.UniqueID 
where a.PropertyAddress is null


------------------------------------------------------------------------------------------------------------------------------

-- Breaking out address into individual columns (address, city, state)


select PropertyAddress
from [NashvilleHousing].[dbo].[Nashville Housing ]
--WHERE [PropertyAddress] IS NULL
--ORDER BY ParcelID

select
SUBSTRING(propertyaddress, 1, CHARINDEX(',', propertyAddress) -1) as Address
, SUBSTRING(propertyaddress, CHARINDEX(',', PropertyAddress)+1 , LEN(PropertyAddress))as Address

from [NashvilleHousing].[dbo].[Nashville Housing ]
USE NashvilleHousing ;

ALTER TABLE [Nashville Housing] 
Add PropertySplitAddress Nvarchar(255);

Update [Nashville housing] 
SET PropertySplitAddress = SUBSTRING(PropertyAddress, 1, CHARINDEX(',', PropertyAddress) -1)


ALTER TABLE [Nashville Housing]
Add PropertySplitCity Nvarchar(255);

Update [Nashville Housing]
SET PropertySplitCity = SUBSTRING(PropertyAddress, CHARINDEX(',', PropertyAddress) + 1 , LEN(PropertyAddress))

SELECT *
FROM [NashvilleHousing].[dbo].[Nashville Housing]





select OwnerAddress 
From [NashvilleHousing].[dbo].[Nashville Housing]


select
PARSENAME(REPLACE(OwnerAddress, ',', '.') , 3)
,PARSENAME(REPLACE(OwnerAddress, ',', '.') , 2)
,PARSENAME(REPLACE(OwnerAddress, ',', '.') , 1)
FROM [NashvilleHousing].[dbo].[Nashville Housing]



ALTER TABLE [Nashville Housing]
Add OwnerSplitAddress Nvarchar(255);

Update [Nashville Housing]
SET OwnerSplitAddress = PARSENAME(REPLACE(OwnerAddress, ',', '.') , 3)


ALTER TABLE [Nashville Housing]
Add OwnerSplitCity Nvarchar(255);

Update [Nashville Housing]
SET OwnerSplitCity = PARSENAME(REPLACE(OwnerAddress, ',', '.') , 2)


ALTER TABLE [Nashville Housing]
Add OwnerSplitState Nvarchar(255);

Update [Nashville Housing]
SET OwnerSplitState = PARSENAME(REPLACE(OwnerAddress, ',', '.') , 1)



select * 
From [NashvilleHousing].[dbo].[Nashville Housing]




---------------------------------------------------------------------------------------------------------------------------------------


-- VALUE STANDARDIZATION [change 1 and 0 to yes and no in "sold as vacant" field]


Select Distinct (SoldAsVacant), Count(SoldAsVacant)
From [NashvilleHousing].[dbo].[Nashville Housing]
Group by SoldAsVacant
order by 2


Select 
 CASE When SoldAsVacant = '1' THEN 'Yes'
	   When SoldAsVacant = '0' THEN 'No'
	   END AS SoldAsVacant,
	   count(*) AS TotalCount
From [Nashville Housing]
GROUP by SoldAsVacant
Order by 2;

ALTER TABLE [Nashville Housing]
ALTER COLUMN SoldAsVacant VARCHAR(3)

Update [Nashville Housing]
SET SoldAsVacant = CASE When SoldAsVacant = '1' THEN 'Yes'
	   When SoldAsVacant = '0' THEN 'No'
	   ELSE SoldAsVacant
	   END


SELECT DISTINCT SoldAsVacant
From [NashvilleHousing].[dbo].[Nashville Housing]


--------------------------------------------------------------------------------------------------------------------------------

-- Remove Duplicates


WITH RowNumCTE AS(
Select*,
Row_Number() over (
PaRtition by ParcelID,
             PropertyAddress,
			 SalePrice,
			 SaleDate,
			 LegalReference
		ORDER BY 
		     UniqueID
			 ) row_num
From [NashvilleHousing].[dbo].[Nashville Housing]
--order by ParcelID			   
)
select*
from RowNumCTE
Where row_num > 1
order by PropertyAddress





WITH RowNumCTE AS(
Select*,
Row_Number() over (
PaRtition by ParcelID,
             PropertyAddress,
			 SalePrice,
			 SaleDate,
			 LegalReference
		ORDER BY 
		     UniqueID
			 ) row_num
From [NashvilleHousing].[dbo].[Nashville Housing]
--order by ParcelID			   
)
Delete
from RowNumCTE
Where row_num > 1




Select*
From [NashvilleHousing].[dbo].[Nashville Housing]



--------------------------------------------------------------------------------------------------------------------------------------

-- Delete unused columns


ALTER TABLE [NashvilleHousing].[dbo].[Nashville Housing]
DROP COLUMN OwnerAddress, TaxDistrict, PropertyAddress, SaleDate



Select*
From [NashvilleHousing].[dbo].[Nashville Housing]