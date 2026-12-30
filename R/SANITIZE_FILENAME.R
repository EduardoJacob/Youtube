
SANITIZE_FILENAME = function(file_name) {
  
  # Caracteres proibidos no Windows:
  # < > : " / \ | ? *
  file_name = gsub('[<>:"/\\\\|?*,]', " ", file_name)
  file_name = gsub("'", " ", file_name)
  
  # Remove caracteres de controlo invisíveis
  file_name = gsub("[[:cntrl:]]", " ", file_name)
  
  # Substitui múltiplos espaços por um só
  file_name = gsub("\\s+", " ", file_name)
  
  # Remove espaços no início e fim
  file_name = trimws(file_name)
  
  # Remove one or more trailing dots
  file_name = sub("\\.+$", "", file_name)
  
  return(file_name)
}
