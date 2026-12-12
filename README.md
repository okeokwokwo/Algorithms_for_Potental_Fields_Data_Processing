# Potential Fields Processing Algorithms Using the Generic Mapping  Tools (GMT) and Python Programming
## Coordinate Transformation Using Generic Mapping Tools (GMT)

### 1. Introduction 
Coordinate transformation is an essential step in the processing of potential-field datasets because spatial data may be given in different coordinate reference systems (CRS). Transforming coordinates into the appropriate reference system helps ensure consistency in the spatial representation and subsequent analysis of the datasets.

This work presents a Bash-based implementation of coordinate transformation using the Generic Mapping Tools (GMT), particularly the `mapproject` command. AWK is used for reading and processing input datasets, while Bash controls the execution of the script and collects user inputs. 

### 2. Purpose of the Script
The script was developed to provide a simple and automated approach for transforming coordinates in potential-field datasets using Generic Mapping Tools (GMT). It allows users to specify the source and destination projections, coordinate columns, and geographic region required for the transformation. 

### 3. Software and Tools  Required
The following software and tools are required for the coordinate transformation script:

**1. Bash:** Bash is used to control the execution of the script and collect the required inputs from the user.

**2. AWK:** AWK is used to read and process the input CSV dataset. It handles field separation using the comma delimiter (`-F','`), extracts the specified X and Y coordinates, and replaces them with the transformed coordinate values.

**3. Generic Mapping Tools (GMT):** GMT is used to perform coordinate transformation through its `mapproject` command. The command supports both inverse and forward coordinate transformations.
### 4. Input Dataset
The script accepts input datasets in CSV (Comma Separated Values) format. The dataset is expected to contain the coordinate columns and any additional features associated with the potential-field measurements.
 The user is expected to specify the column numbers containing the X and Y coordinates when running the script. 

 The script retains the header and other data columns while replacing the selected coordinate values with their transformed values.

 ### 5. How to Run the Script

To run the coordinate transformation script, follow these steps:

1. Open Git Bash or a terminal.
2. Go to the project directory.
3. Run the script using the command below:

```bash
bash scripts/coordinates_transform_gmt.sh
```

The script will require you to provide the following information:

- Input CSV file.
- Output CSV file.
- X-coordinate column number.
- Y-coordinate column number.
- Source projection.
- Destination projection.
- Geographic region (`-R`).

After you provide the required information, the script processes the dataset and saves the transformed coordinates in the specified output CSV file.

### 6. User Inputs and Their Functions

When the script is run, it asks the user to provide some information needed for the coordinate transformation. These inputs tell the script which dataset to process, where the X and Y coordinates are located, the coordinate system of the original data, the coordinate system to be used for the output, and the geographic region for the transformation.
 The seven inputs are explained below:  

**1. Input CSV file:** This is the name of the CSV file containing the dataset to be processed or transformed. The user provides the file path so that the script can locate and read the data.

**2. Output CSV file:** This is the name of the CSV file that will contain the transformed dataset. The user provides the file path where the script will save the processed dataset.

**3. X-coordinate column number:** This refers to the column in the dataset that contains the X-coordinate values. The user is required to specify the column number where the X coordinates are located.

**4. Y-coordinate column number:** This refers to the column in the datset that contains the Y-coordinates values. The user is expected to specify the column number where the Y coordiantes are located. 

**5. Source projection:** This is the aspect that allows the user to indicated or specify the type of Coordinate Reference System in which the input dataset is originally  defined.

**6. Destination projection:** This allows the users to specify the type of Coordinate Reference System(CRS) into which the orignal dataset will be transformed.

**7. Geographical region:** This allows the user to specify the geographic boundaries of the area covered by the dataset. The region is supplied using GMT's -R option and is used during the coordinate transformation

### 7. Coordinate Transformation Procedure
The script uses GMT's `mapproject` command to transform coordinates. It first converts projected coordinates to geographic coordinates where necessary, then transforms them into the destination projection specified by the user.

**7.1 Inverse Transformation**
When the source coordinates are projected, the script uses GMT's `mapproject` command with the `-I` option to convert them into geographic coordinates (longitude and latitude).

**7.2 Forward Transformation**
The script uses GMT's `mapproject` command to convert the geographic coordinates into the destination projection specified by the user.
### 8. Output Dataset
After the transformation, the script saves the resulting dataset in the output CSV file specified by the user. The transformed coordinates replace the original coordinate values, while the other data columns and header remain unchanged.

### 9. Testing and Validation
The script was tested using a sample CSV dataset to check its ability to perform coordinate transformations. Both forward and inverse transformations were examined to ensure that the resulting coordinates were consistent with the original values.

### 10. Limitations and Improvements Going forward 

At the moment, the script works with CSV files separated by commas. In the future, it can be improved to support other file formats, handle errors more effectively, and provide more coordinate transformation options.

### 11. Conclusion

The script provides a simple way to transform coordinates between different coordinate reference systems using GMT, Bash, and AWK.