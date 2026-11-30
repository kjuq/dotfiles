if not status is-interactive
	exit 1
end

if [ -e "$__fish_config_dir/kjuq/local/pre.fish"  ]
	source "$__fish_config_dir/kjuq/local/pre.fish"
end

for f in $__fish_config_dir/kjuq/conf.d/*.fish
	source "$f"
end

if [ -e "$__fish_config_dir/kjuq/local/post.fish"  ]
	source "$__fish_config_dir/kjuq/local/post.fish"
end

set -gx PIP_UPLOADED_PRIOR_TO P7D
