-- 统一的 LSP 诊断展示配置，集中一处管理，避免各插件样式不一致
vim.diagnostic.config({
    virtual_text = {
        spacing = 2,
        severity = { min = vim.diagnostic.severity.ERROR }, -- 行末只显示 ERROR，减少干扰
    },
    signs = true,
    underline = true,
    update_in_insert = false, -- 插入模式下不刷新诊断，避免输入卡顿
    severity_sort = true,     -- 诊断列表按严重级别排序
    float = {
        border = "rounded",
        source = true, -- 浮窗里显示诊断来源（如 basedpyright/ruff）
    },
})
