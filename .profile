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

gra() {
	find * -name .git -type d \
		| sed 's/\/\.git$//' \
		| sort \
		| xargs -I % bash -c \
			" \
				echo && \
				echo % && \
				git -C % lh | grep -v \"Update dependencies\" && \
				git -C % l \
				| grep Bump \
				| wc -l \
				| xargs -I @ bash -c \" \
					if [[ @ -gt 0 ]]; then \
						git -C % rebase -i HEAD~@^; \
					else \
						echo Already up to date.; \
					fi \
				\" \
			"
}