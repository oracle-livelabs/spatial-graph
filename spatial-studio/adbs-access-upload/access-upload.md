# Set Up Access and Load Operations Data

## Introduction

You will load four small datasets for one operating region.

Estimated Time: 25 minutes

### Objectives

In this lab, you will:

- Upload GeoJSON and address datasets to your database schema.
- Verify dataset keys, geometry columns, and timestamps.

## Task 1: Upload service-center data

1. [Download](https://c4u02.objectstorage.us-ashburn-1.oci.customer-oci.com/p/9DEArLjsgbKXuJgQtSG95E8hMXRFtxgHR8jiHbqz4HgyVYXVnSo0SC_s-zq5CJA3/n/c4u02/b/hosted-files/o/adbs-spatial-studio.zip) the workshop files and upzip.

2. In Spatial Studio, open **Datasets**, select **Create Dataset**, and then select **Local File**.

3. Upload `service-centers.geojson`, and then select **Create**.

    ![Upload service centers](./images/upload-service-centers.png "Upload service centers")

5. Review the default settings and detected columns, and then select **Submit**.

    ![Create service centers](./images/create-service-centers.png "Create service centers")

6. Open the dataset warning and confirm that `CENTER_ID` is the key and that the GeoJSON geometry column contains points.

    ![Create service centers](./images/service-centers-issues.png "Create service centers")
    ![Validate service centers](./images/validate-service-centers.png "Validate service centers")

## Task 2: Upload the address, movement, and weather datasets

1. Upload `service-center-addresses.csv` through **Create Dataset** > **Local File**. Retain the address fields as strings. Use `CENTER_ID` as the key.

2. Repeat the Local File upload for field-asset-history.geojson.

3. Name the dataset `FIELD_ASSET_HISTORY`, use `OBS_ID` as the key, and confirm that Spatial Studio imports `OBSERVED_AT` as a date column.

    ![Field asset history properties](./images/field-asset-history-properties.png "Field asset history properties")

4. Repeat the upload for weather-observations.geojson.

5. Name the dataset `WEATHER_OBSERVATIONS` and confirm that `WIND_SPEED` is numeric. Then use `OBS_ID` as the key.

    ![Create weather observations](./images/create-weather-observations.png "Create weather observations")
    ![Create weather Properties](./images/create-weather-properties.png "Create weather properties")

    You may now **proceed to the next lab**.

## Learn More

- [Access Spatial Studio](https://docs.oracle.com/en/cloud/paas/autonomous-database/serverless/adstu/access-spatial-studio.html)
- [Set Up Spatial Studio Users and Privileges](https://docs.oracle.com/en/cloud/paas/autonomous-database/serverless/adstu/set-spatial-studio-users-and-privileges.html)
- [Create a Dataset by Uploading a File](https://docs.oracle.com/en/cloud/paas/autonomous-database/serverless/adstu/create-dataset-uploading-file.html)

## Acknowledgements

- **Authors** - Denise Myrick, Oracle Database Product Management
- **Last Updated By/Date** - Denise Myrick, December 2026
