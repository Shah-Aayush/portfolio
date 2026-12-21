# shah-aayush.github.io

Source for [my site](https://shah-aayush.github.io). Built with [Astro](https://astro.build): one HTML page, one small
script, one font file, no UI framework.

- The name in the hero is real text. Its lower half is 44 thin strips of the same word, each drifting a little.
- "Let an agent show you around" is a scripted tour. It is a small imitation of [Periscope](https://github.com/Shah-Aayush/periscope).
- With reduced motion turned on, everything still works and nothing moves on its own.

```bash
npm install
npm run dev      # local preview
npm run deploy   # build and publish
```

Posts are Markdown files in `src/content/blog/`. `draft: true` keeps a post out of the published site.
