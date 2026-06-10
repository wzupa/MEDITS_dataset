#' JRC to MEDITS data conversion
#'
#' @param data_list A named list containing the data.frames (TA, TB, TC) to be processed.
#' @param survey_name The name of the survey to filter by (default: "MEDITS").
#'
#' @return A list of data.frames with mapped column names.
#' @export
JRC2MEDITS <- function(data_list, survey_name = "MEDITS") {
  
  # Define column mappings for each data type (TA, TB, TC)
  mappings <- list(
    TA = c(
      TYPE_OF_FILE = "type_of_file",
      COUNTRY = "country",
      AREA = "area",
      VESSEL = "vessel",
      GEAR = "gear",
      RIGGING = "rigging",
      DOORS = "door",
      YEAR = "year",
      MONTH = "month",
      DAY = "day",
      HAUL_NUMBER = "haul_number",
      CODEND_CLOSING = "codend_closing",
      PART_OF_THE_CODEND = "part_of_the_codend",
      SHOOTING_TIME = "shooting_time",
      SHOOTING_QUADRANT = "shooting_quadrant",
      SHOOTING_LATITUDE = "shooting_latitude",
      SHOOTING_LONGITUDE = "shooting_longitude",
      SHOOTING_DEPTH = "shooting_depth",
      HAULING_TIME = "hauling_time",
      HAULING_QUADRANT = "hauling_quadrant",
      HAULING_LATITUDE = "hauling_latitude",
      HAULING_LONGITUDE = "hauling_longitude",
      HAULING_DEPTH = "hauling_depth",
      HAUL_DURATION = "hauling_duration",
      VALIDITY = "validity",
      COURSE = "course",
      RECORDED_SPECIES = "recorded_species",
      DISTANCE = "distance",
      VERTICAL_OPENING = "vertical_opening",
      WING_OPENING = "wing_opening",
      GEOMETRICAL_PRECISION = "geometrical_precision",
      BRIDLES_LENGTH = "bridles_length",
      WARP_LENGTH = "warp_length",
      WARP_DIAMETER = "warp_diameter",
      HYDROLOGICAL_STATION = "hydrological_station",
      OBSERVATIONS = "observations",
      BOTTOM_TEMPERATURE_BEGINNING = "bottom_temperature_beginning",
      BOTTOM_TEMPERATURE_END = "bottom_temperature_end",
      MEASURING_SYSTEM = "measuring_system_temp",
      NUMBER_OF_THE_STRATUM = "number_of_the_stratum",
      BOTTOM_SALINITY_BEGINNING = "bottom_salinity_beginning",
      BOTTOM_SALINITY_END = "bottom_salinity_end",
      MEASURING_SYSTEM_SALINITY = "measuring_system_sal"
    ),
    TB = c(
      TYPE_OF_FILE = "tf",
      COUNTRY = "country",
      AREA = "area",
      VESSEL = "vessel",
      YEAR = "year",
      MONTH = "month",
      DAY = "day",
      HAUL_NUMBER = "haul_number",
      CODEND_CLOSING = "codend_closing",
      PART_OF_THE_CODEND = "partit",
      FAUNISTIC_CATEGORY = "catfau",
      GENUS = "genus",
      SPECIES = "species",
      NAME_OF_THE_REFERENCE_LIST = "lref",
      TOTAL_WEIGHT_IN_THE_HAUL = "ptot",
      TOTAL_NUMBER_IN_THE_HAUL = "nbtot",
      NB_OF_FEMALES = "nbfem",
      NB_OF_MALES = "nbmal",
      NB_OF_UNDETERMINED = "nbind"
    ),
    TC = c(
      TYPE_OF_FILE = "tf",
      COUNTRY = "country",
      AREA = "area",
      VESSEL = "vessel",
      YEAR = "year",
      MONTH = "month",
      DAY = "day",
      HAUL_NUMBER = "haul_number",
      CODEND_CLOSING = "codend_closing",
      PART_OF_THE_CODEND = "partit",
      FAUNISTIC_CATEGORY = "catfau",
      GENUS = "genus",
      SPECIES = "species",
      LENGTH_CLASSES_CODE = "codlon",
      WEIGHT_OF_THE_FRACTION = "pfrac",
      WEIGHT_OF_THE_SAMPLE_MEASURED = "pechan",
      SEX = "sex",
      NO_OF_INDIVIDUAL_OF_THE_ABOVE_SEX_MEASURED = "nbsex",
      LENGTH_CLASS = "length_class",
      MATURITY = "maturity",
      MATSUB = "matsub",
      NUMBER_OF_INDIVIDUALS_IN_THE_LENGTH_CLASS_AND_MATURITY_STAGE = "nblon"
    )
  )
  
  # Internal function to process each data.frame
  process_one <- function(kind) {
    df <- data_list[[kind]]
    
    if (is.null(df)) {
      stop(sprintf("Data object for type '%s' not found in input list.", kind))
    }
    
    # Locate 'name_of_survey' column (case-insensitive)
    survey_idx <- match("name_of_survey", tolower(names(df)))
    if (is.na(survey_idx)) {
      stop(sprintf("The data.frame '%s' does not contain the 'name_of_survey' column.", kind))
    }
    
    # Filter data based on survey_name
    df <- df[trimws(as.character(df[[survey_idx]])) == survey_name, , drop = FALSE]
    
    # Map columns based on the predefined structure
    mapping <- mappings[[kind]]
    out <- as.data.frame(
      lapply(unname(mapping), function(src_field) {
        idx <- match(tolower(src_field), tolower(names(df)))
        if (is.na(idx)) {
          stop(sprintf("Missing field in data.frame '%s': '%s'", kind, src_field))
        }
        df[[idx]]
      }),
      stringsAsFactors = FALSE
    )
    names(out) <- names(mapping)
    return(out)
  }
  
  # Iterate through the provided data types and apply mapping
  types_to_process <- intersect(names(data_list), names(mappings))
  results <- setNames(lapply(types_to_process, process_one), types_to_process)
  
  return(results)
}