
REMOVE_TIMESTAMPS_FROM_CAPTIONS = function(captions) {
  
  # Normalize line endings
  captions = paste(captions, collapse = "\n")
  captions = gsub("\r\n?", "\n", captions)
  
  # Split into individual lines
  captions = strsplit(captions, "\n")[[1]]
  
  captions = trimws(captions)
  
  is_blank = captions == ""
  
  # SRT / SBV / VTT timestamps
  is_timestamp = grepl(
    "^\\d{1,2}:\\d{2}:\\d{2}[.,]\\d{3}\\s*(-->|,)\\s*\\d{1,2}:\\d{2}:\\d{2}[.,]\\d{3}$",
    captions
  )
  
  # SRT subtitle sequence numbers
  is_number = grepl("^\\d+$", captions)
  
  # Remove unwanted lines
  captions = captions[!(is_blank | is_number | is_timestamp)]
  
  # Join remaining text
  captions = paste(captions, collapse = " ")
  
  # Replace multiple consecutive whitespace characters with a single space
  # Replace special whitespace characters with ordinary spaces
  for (char in c(
    "\u00A0",  # NBSP
    "\u202F",  # Narrow NBSP
    "\u2007",  # Figure space
    "\u2009",  # Thin space
    "\u200B",  # Zero-width space
    "\uFEFF",  # Zero-width no-break space
    "\t"       # Tab
  )) {
    captions = gsub(char, " ", captions, fixed = TRUE)
  }
  
  # Collapse consecutive ordinary spaces
  captions = gsub(" +", " ", captions)
  
  captions = trimws(captions)
  
  return(captions)
}
