;; ~/.config/nvim/fnl/init.fnl

;; bootstrap lazy.nvim
(local lazypath (.. (vim.fn.stdpath "data") "/lazy/lazy.nvim"))
(when (not (vim.loop.fs_stat lazypath))
  (vim.fn.system ["git" "clone" "--filter=blob:none"
                  "https://github.com/folke/lazy.nvim.git"
                  "--branch=stable" lazypath]))
(vim.opt.rtp:prepend lazypath)

;; now load
(local lazy (require :lazy))
(when (not (. vim.g :lazy_did_setup))
  (lazy.setup
   [
   {:name "fennel"
    :url "https://github.com/bakpakin/Fennel"
    :lazy false
    }
   {:name "tangerine"
     :url "https://github.com/eric-zhu-2019/tangerine.nvim"
     :lazy false
   }
   ]))

;; then require your core modules
;; list the optional modules you plan to add later
(let [mods [:core.options :core.mappings :core.autocmds]]
  (each [_ m (ipairs mods)]
    (pcall require m)))   ;; succeeds or silently no-ops
(fn safe-setup [modsym]
  (let [(ok mod) (pcall require modsym)]
    (if ok
      (let [setup (. mod :setup)]
        (when setup (setup))))
      (print (.. "no setup:" modsym ))))
    

(safe-setup :core.options)
(safe-setup :core.mappings)
(safe-setup :core.autocmds)
