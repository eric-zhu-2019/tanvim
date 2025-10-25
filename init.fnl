;; ~/.config/nvim/fnl/init.fnl

;; require core modules if present; missing ones are ignored
(let [mods [:core.options :core.mappings :core.autocmds]]
  (each [_ m (ipairs mods)]
    (pcall require m)))

(fn safe-setup [modsym]
  (let [(ok mod) (pcall require modsym)]
    (when ok
      (let [setup (. mod :setup)]
        (when setup
          (setup))))))

(safe-setup :core.options)
(safe-setup :core.mappings)
(safe-setup :core.autocmds)
