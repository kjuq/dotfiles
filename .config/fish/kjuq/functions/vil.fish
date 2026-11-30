function vil --description 'View image with `viu`, resizing it to fit'
	if [ $(count $argv) -ne 1 ]
		echo 'Invalid argument' 1>&2
		return 1
	end
	set f "$argv[1]"
	if [ ! -e $f ]
		echo "File not exists: $f" 1>&2
		return 1
	end
	set t "$(mktemp --suffix="$(path extension $f)")"
	sips -Z 1024 $f --out $t >/dev/null
	viu $t
	command rm $t
end
