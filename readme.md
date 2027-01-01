# nixos: már edition 🐱

![a screenshot of the desktop environment from my desktop](./screenshots/desktop.png)

---

welcome to my [nixos](https://nixos.org/) dots! here you'll find the
configuration for my personal computer, alongside its configuration using
[home-manager](https://nix-community.github.io/home-manager/).

i made this config aiming to have a simple, minimalist environment that helps me
focus while having a pleasant visual that makes everything feels connected.

the configuration can be found in the [`modules`](./modules) and
[`hosts`](./hosts) folders:

- [`modules/`](./modules): the modules each host uses. if you want to change or
  yank some setting, it's probably there.
- [`hosts/`](./hosts): the configuration for each of my machines. `hardware.nix`
  has the contents of the auto-generated `hardware-configuration.nix` file.

for this configuration, i have a simple `use` function that will import modules
by name. this allows for a module depending on another, and for the mix of both
`nixos` and `hm` (home-manager) configurations to coexist in a single file.

keep in mind that this configuration is made specifically _for my needs_.
however, feel free to copy or use any of my modules for your own configs.
