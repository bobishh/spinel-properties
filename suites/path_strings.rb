
def run_request(f)
  s = decode_string(f[1])
  ext = decode_string(f[2])
  glob = decode_string(f[3])
  n = f[4].to_i
  case f[0]
  when "path_leaf"
    [File.basename(s),File.basename(s,".*"),File.basename(s,ext),File.extname(s)]
  when "path_parent"
    [File.split(s),File.dirname(s,n)]
  when "path_join"
    [File.join(s,[ext,"z"]),File.join("",s,"")]
  when "path_expand"
    File.expand_path(s,"/a/b")
  when "path_absolute"
    [File.absolute_path(s,"/a/b"),File.absolute_path?(s)]
  when "path_glob"
    [File.fnmatch(glob,s,n),File.fnmatch?(glob,s,File::FNM_PATHNAME)]
  when "path_escape"
    File.fnmatch?("{a,b,*.RB}",s,File::FNM_EXTGLOB | File::FNM_CASEFOLD)
  end

end
