ga() {
	find * -name .git -type d \
		| sed 's/\/\.git$//' \
		| sort \
		| xargs -I % bash -c \
			" \
				echo && \
				echo % && \
				git -C % $* \
			"
}

dna() {
        find * -name *.sln -type f \
                | grep -v node_modules \
                | grep -v bin \
                | xargs -I % bash -c \
                        " \
                                echo && \
                                echo % && \
                                dotnet $* % \
                        "
}

ya() {
	find * -name package.json -type f \
		| grep -v node_modules \
		| grep -v bin \
		| xargs -I % bash -c \
			" \
				echo && \
				echo % && \
				yarn --cwd % $* \
			"
}

gr() {
	git l \
	| grep Bump \
	| wc -l \
	| xargs -I % git rebase -i HEAD~%^
}
