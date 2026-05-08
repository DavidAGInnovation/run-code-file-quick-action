for f in "$@"; do
  dir=$(dirname "$f")
  file=$(basename "$f")
  ext="${file##*.}"

  quoted_dir=$(printf "%q" "$dir")
  quoted_file=$(printf "%q" "$file")
  quoted_full=$(printf "%q" "$f")

  first_line=$(head -n 1 "$f")

  if [[ "$first_line" == '#!'* ]]; then
    cmd="chmod +x $quoted_full; cd $quoted_dir; ./$quoted_file"
  else
    case "$ext" in
      sh) cmd="cd $quoted_dir; bash $quoted_file" ;;
      py) cmd="cd $quoted_dir; python3 $quoted_file" ;;
      js) cmd="cd $quoted_dir; node $quoted_file" ;;
      ts) cmd="cd $quoted_dir; npx ts-node $quoted_file" ;;
      rb) cmd="cd $quoted_dir; ruby $quoted_file" ;;
      php) cmd="cd $quoted_dir; php $quoted_file" ;;
      pl) cmd="cd $quoted_dir; perl $quoted_file" ;;
      lua) cmd="cd $quoted_dir; lua $quoted_file" ;;
      *)
        cmd="echo Unsupported file type: .$ext; echo; read -n 1 -s -r -p 'Press any key to close...'"
        ;;
    esac
  fi

  osascript <<EOF
tell application "Terminal"
  activate
  do script "$cmd"
end tell
EOF

done
