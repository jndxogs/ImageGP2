#!/usr/bin/env Rscript




data = "f8aa9db1-d415-4820-b013-775916b78345.txt"
supplyNumbers = FALSE
title = ""
header = TRUE
item_variable = "TAX"
set_variable = "GROUP"
set_variable_order = "NULL"
width = 4
height = 4
numVector = "NULL"
labelVector = "NULL"
manual_color_vector = "#f69c0aFF,#2169ddFF,#a009caFF"
alpha = 0.4
label_size = 1
margin = 0.3
outputprefix = "03bb60f4-06cc-4726-8d6c-f133f1e674e6"
outputpictype = "pdf"
saveppt = FALSE


library(VennDiagram)

# For all users
# devtools::install_github("ImageGP")
# For chinese users
# devtools::install_git("ImageGP.git")
library(ImageGP)



if (outputprefix == "") {
  outputprefix = data
}

filename = paste0(outputprefix, '.vennDiagram.', outputpictype)

if (!sp.is.null(numVector)) {
  numVector = as.numeric(sp_string2vector (numVector))
}
labelVector = sp_string2vector (labelVector)
set_variable_order = sp_string2vector(set_variable_order)
manual_color_vector = sp_string2vector (manual_color_vector)

cat(sp_current_time(), "Starting...\n")

sp_vennDiagram2(
  data = data,
  supplyNumbers = supplyNumbers,
  header = header,
  title = title,
  manual_color_vector = manual_color_vector,
  item_variable = item_variable,
  set_variable = set_variable,
  set_variable_order = set_variable_order,
  numVector = numVector,
  labelVector = labelVector,
  alpha = alpha,
  label_size = label_size,
  margin = margin,
  filename = filename,
  width = width,
  height = height,
  saveppt = saveppt
)

cat(sp_current_time(), "Success.\n")

