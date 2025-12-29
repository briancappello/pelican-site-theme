# Install using:
#
#   npm install
#   uv sync
#
# built in styles: ['monokai', 'manni', 'rrt', 'perldoc', 'borland', 'colorful',
# 'default', 'murphy', 'vs', 'trac', 'tango', 'fruity', 'autumn', 'bw', 'emacs',
# 'vim', 'pastie', 'friendly', 'native']

STYLE = default

sass:
	npm exec sass static/css/style.scss static/css/style.css

pygments:
	uv run pygmentize -S ${STYLE} -f html > ./static/css/pygments.css

css: sass pygments
