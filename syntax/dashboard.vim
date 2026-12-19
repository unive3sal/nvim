syntax match DashboardOrnament /·.*󰞇.*·/ contains=DashboardEmblem nextgroup=DashboardMotto skipnl
syntax match DashboardEmblem /[◇󰞇]/ contained
syntax match DashboardMotto /.*$/ contained

highlight default link DashboardOrnament Identifier
highlight default link DashboardEmblem Special
highlight default DashboardMotto gui=italic cterm=italic
