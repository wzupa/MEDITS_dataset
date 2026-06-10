library(terra)

# ============================================================
# Load bricks from RDS files
# ============================================================
load_env_bricks_from_files <- function(env_dir,
                                       selected_vars,
                                       file_template = "{var}{suffix}",
                                       suffix = "_months5-11_years2014-2023.rds") {
    selected_vars <- unique(selected_vars)
    
    file_names <- vapply(selected_vars, function(v) {
        x <- gsub("\\{suffix\\}", suffix, file_template)
        x <- gsub("\\{var\\}", v, x)
        x
    }, character(1))
    
    files <- file.path(env_dir, file_names)
    
    exists_file <- file.exists(files)
    if (any(!exists_file)) {
        missing_vars <- selected_vars[!exists_file]
        stop(
            sprintf("RDS files not found for: %s", paste(missing_vars, collapse = ", ")),
            call. = FALSE
        )
    }
    
    bricks <- lapply(files, readRDS)
    names(bricks) <- selected_vars
    
    bricks
}

# ============================================================
# Extract the correct value based on YEAR + MONTH
# ============================================================
extract_env_for_hauls <- function(haul_data,
                                  env_bricks,
                                  var_name,
                                  year_col = "YEAR",
                                  month_col = "MONTH",
                                  lon_col = "MEAN_LONGITUDE_DEC",
                                  lat_col = "MEAN_LATITUDE_DEC",
                                  crs_pts = "EPSG:4326") {
    if (is.null(env_bricks[[var_name]])) {
        stop(sprintf("Brick not available for variable: %s", var_name), call. = FALSE)
    }
    
    required_cols <- c(year_col, month_col, lon_col, lat_col)
    missing_cols <- required_cols[!required_cols %in% names(haul_data)]
    if (length(missing_cols) > 0) {
        stop(
            sprintf("Missing columns in haul_data: %s", paste(missing_cols, collapse = ", ")),
            call. = FALSE
        )
    }
    
    brick_obj <- env_bricks[[var_name]]
    
    layer_keys <- sprintf(
        "%04d_%02d",
        as.integer(haul_data[[year_col]]),
        as.integer(haul_data[[month_col]])
    )
    
    out <- rep(NA_real_, nrow(haul_data))
    available_layers <- match(layer_keys, names(brick_obj))
    valid_rows <- which(!is.na(available_layers))
    
    if (length(valid_rows) > 0) {
        coords <- haul_data[, c(lon_col, lat_col), drop = FALSE]
        
        for (layer_idx in unique(available_layers[valid_rows])) {
            rows <- which(available_layers == layer_idx)
            out[rows] <- terra::extract(
                brick_obj[[layer_idx]],
                coords[rows, , drop = FALSE],
                method = "bilinear"
            )[, 2]
        }
    }
    
    out
}

# ============================================================
# Add all selected variables to the dataset
# ============================================================
add_selected_env_to_hauls <- function(haul_data,
                                      env_dir,
                                      selected_vars,
                                      year_col = "YEAR",
                                      month_col = "MONTH",
                                      lon_col = "MEAN_LONGITUDE_DEC",
                                      lat_col = "MEAN_LATITUDE_DEC",
                                      crs_pts = "EPSG:4326",
                                      file_template = "{var}{suffix}",
                                      suffix = "_months5-11_years2014-2023.rds") {
    env_bricks <- load_env_bricks_from_files(
        env_dir = env_dir,
        selected_vars = selected_vars,
        file_template = file_template,
        suffix = suffix
    )
    
    for (v in selected_vars) {
        haul_data[[v]] <- extract_env_for_hauls(
            haul_data = haul_data,
            env_bricks = env_bricks,
            var_name = v,
            year_col = year_col,
            month_col = month_col,
            lon_col = lon_col,
            lat_col = lat_col,
            crs_pts = crs_pts
        )
    }
    
    haul_data
}

