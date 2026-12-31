-- Plugin to facilitate Java development

return {
  'nvim-java/nvim-java',
  ft = 'java', -- load (with spring-boot.nvim) only when a Java file is opened
  config = function()
    require('java').setup {
      jdk = {
        auto_install = false,
        -- jdtls 1.54 needs Java 21-25; system default is 27, so pin JDK 21.
        path = '/usr/lib/jvm/java-21-openjdk',
      },
    }
    -- nvim-java v4 registers jdtls via vim.lsp.config; enable it natively.
    vim.lsp.enable 'jdtls'
  end,
}
