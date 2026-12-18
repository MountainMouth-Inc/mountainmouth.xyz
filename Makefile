.PHONY: setup run check build preview workers-check clean

setup:
	pnpm install --frozen-lockfile

run:
	pnpm run dev

check:
	pnpm run check

build:
	pnpm run build

preview: build
	pnpm exec wrangler dev --local

workers-check: build
	test -s dist/index.html
	test -s dist/404.html
	test -s dist/sitemap-index.xml
	test -s dist/fuji.webp
	pnpm exec wrangler deploy --dry-run

clean:
	rm -rf dist .astro
