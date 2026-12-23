<template>
  <div class="layout">
    <!-- 左侧：当前子系统的 10 个一级菜单 -->
    <aside class="sidebar" :class="{ 'is-collapsed': collapsed }">
      <div class="logo-bar">
        <img src="/logo.svg" alt="智企云 ERP" class="brand-logo" />
        <div v-show="!collapsed" class="logo-text">
          <div class="logo-cn">智企云 ERP</div>
          <div class="logo-en">CLOUDERP</div>
        </div>
      </div>

      <div v-show="!collapsed" class="current-sub" :title="currentSubsystem.desc">
        <div class="current-sub-icon"><el-icon><component :is="currentSubsystem.icon" /></el-icon></div>
        <div class="current-sub-meta">
          <div class="current-sub-name">{{ currentSubsystem.name }}</div>
          <div class="current-sub-en">{{ currentSubsystem.en }}</div>
        </div>
        <span class="current-sub-count">10 菜单</span>
      </div>

      <div v-show="!collapsed" class="menu-search">
        <el-input v-model="leftKeyword" placeholder="搜索一级菜单" clearable size="small">
          <template #prefix><el-icon><Search /></el-icon></template>
        </el-input>
      </div>

      <div class="menu-scroll">
        <div v-show="!collapsed" class="section-title">工作台</div>
        <div class="menu-home" :class="{ 'is-active': $route.path === '/home' }" @click="go('/home')">
          <el-icon><HomeFilled /></el-icon>
          <span v-show="!collapsed">首页总览</span>
        </div>
        <el-tooltip v-if="collapsed" content="核心业务闭环模型" placement="right">
          <div class="menu-home" :class="{ 'is-active': $route.path === '/core/model' }" @click="go('/core/model')">
            <el-icon><DataAnalysis /></el-icon>
          </div>
        </el-tooltip>
        <div v-else class="menu-home" :class="{ 'is-active': $route.path === '/core/model' }" @click="go('/core/model')">
          <el-icon><DataAnalysis /></el-icon>
          <span>核心闭环模型</span>
        </div>
        <el-tooltip v-if="collapsed" content="人力资源模型" placement="right">
          <div class="menu-home" :class="{ 'is-active': $route.path === '/core/hr' }" @click="go('/core/hr')">
            <el-icon><User /></el-icon>
          </div>
        </el-tooltip>
        <div v-else class="menu-home" :class="{ 'is-active': $route.path === '/core/hr' }" @click="go('/core/hr')">
          <el-icon><User /></el-icon>
          <span>人力资源模型</span>
        </div>

        <div v-show="!collapsed" class="section-title section-title-second">一级菜单 · {{ currentSubsystem.name }}</div>
        <div v-for="(menu, idx) in visibleMenus" :key="menu.title" class="submenu-item"
             :class="{ 'is-active': menu.title === activeMenuTitle, 'is-drawer-open': drawerOpen && drawerMenu && drawerMenu.title === menu.title }">
          <el-tooltip v-if="collapsed" :content="menu.title" placement="right">
            <div class="submenu-link" @click="openMenu(menu)">
              <el-icon class="submenu-icon"><component :is="menu.icon" /></el-icon>
            </div>
          </el-tooltip>
          <div v-else class="submenu-link" @click="openMenu(menu)">
            <el-icon class="submenu-icon"><component :is="menu.icon" /></el-icon>
            <span class="submenu-text">{{ menu.title }}</span>
            <span class="group-count">{{ menu.pages.length }}</span>
            <el-icon class="submenu-caret"><ArrowRight /></el-icon>
          </div>
          <span v-show="!collapsed" class="menu-index">{{ String(idx + 1).padStart(2, '0') }}</span>
        </div>
        <div v-if="!visibleMenus.length && !collapsed" class="empty-tip">没有匹配的一级菜单</div>
      </div>

      <div class="collapse-bar" @click="collapsed = !collapsed">
        <el-icon><component :is="collapsed ? 'Expand' : 'Fold'" /></el-icon>
        <span v-show="!collapsed">收起菜单</span>
      </div>
    </aside>

    <div class="main">
      <!-- 顶部：7 大子系统（一级系统切换） -->
      <nav class="system-bar" aria-label="子系统导航">
        <div class="system-tabs">
          <div
            v-for="sub in subsystems"
            :key="sub.id"
            class="system-tab"
            :class="{ 'is-active': activeSubId === sub.id }"
            :style="activeSubId === sub.id ? { '--tab-accent': sub.color } : {}"
            :title="sub.name + ' · ' + sub.desc"
            @click="switchSubsystem(sub)"
          >
            <el-icon><component :is="sub.icon" /></el-icon>
            <span class="tab-name">{{ sub.name }}</span>
          </div>
        </div>
        <div class="system-bar-right">
          <span class="system-desc">{{ currentSubsystem.desc }}</span>
          <div class="home-entry" :class="{ 'is-active': $route.path === '/home' }" @click="go('/home')">
            <el-icon><HomeFilled /></el-icon><span>总览</span>
          </div>
        </div>
      </nav>

      <header class="header">
        <div class="header-left">
          <div class="crumb-home"><el-icon><House /></el-icon></div>
          <el-breadcrumb separator="/" class="crumbs">
            <el-breadcrumb-item v-for="(crumb, i) in crumbs" :key="i">{{ crumb }}</el-breadcrumb-item>
          </el-breadcrumb>
        </div>
        <div class="header-right">
          <span class="today">{{ today }}</span>
          <span class="split"></span>
          <el-tooltip content="通知公告" placement="bottom">
            <div class="header-icon"><el-icon><Bell /></el-icon><span class="bell-dot"></span></div>
          </el-tooltip>
          <el-dropdown trigger="click" @command="handleCommand">
            <div class="user-chip">
              <div class="avatar">{{ avatarText }}</div>
              <div class="user-meta">
                <span class="user-name">{{ userName }}</span>
                <span class="user-role">系统管理员</span>
              </div>
              <el-icon class="user-caret"><ArrowDown /></el-icon>
            </div>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item command="pwd">
                  <el-icon><Lock /></el-icon><span>修改密码</span>
                </el-dropdown-item>
                <el-dropdown-item command="logout" divided>
                  <el-icon><SwitchButton /></el-icon><span>退出登录</span>
                </el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </div>
      </header>
      <main class="content"><router-view /></main>
    </div>

    <!-- 二级菜单右侧滑入面板 -->
    <div v-show="drawerOpen" class="drawer-mask" @click="drawerOpen = false"></div>
    <aside class="drawer-panel" :class="{ 'is-open': drawerOpen }" aria-label="二级菜单">
      <div class="drawer-head" :style="{ '--drawer-accent': currentSubsystem.color }">
        <div class="drawer-head-icon"><el-icon><component :is="drawerMenu ? drawerMenu.icon : currentSubsystem.icon" /></el-icon></div>
        <div class="drawer-head-meta">
          <div class="drawer-head-title">{{ drawerMenu ? drawerMenu.title : '二级菜单' }}</div>
          <div class="drawer-head-sub">{{ currentSubsystem.name }} · 共 {{ drawerPages.length }} 项功能</div>
        </div>
        <div class="drawer-close" title="收起二级菜单" @click="drawerOpen = false">
          <el-icon><Close /></el-icon>
        </div>
      </div>
      <div class="drawer-search">
        <el-input v-model="drawerKeyword" placeholder="搜索二级菜单" clearable size="small">
          <template #prefix><el-icon><Search /></el-icon></template>
        </el-input>
      </div>
      <div class="drawer-scroll">
        <div
          v-for="(page, idx) in drawerPages"
          :key="page.path"
          class="drawer-item"
          :class="{ 'is-active': $route.path === page.path }"
          @click="selectPage(page)"
        >
          <span class="drawer-num">{{ String(idx + 1).padStart(2, '0') }}</span>
          <span class="drawer-item-text">{{ page.title }}</span>
          <el-icon class="drawer-item-arrow"><ArrowRight /></el-icon>
        </div>
        <div v-if="!drawerPages.length" class="empty-tip">没有匹配的二级菜单</div>
      </div>
      <div class="drawer-foot">点击二级菜单 · 右侧内容区联动</div>
    </aside>

    <!-- 修改密码弹窗 -->
    <el-dialog v-model="pwdDialog" title="修改密码" width="420px" :close-on-click-modal="false">
      <el-form :model="pwdForm" label-width="84px" @submit.prevent="doChangePwd">
        <el-form-item label="原密码" required>
          <el-input v-model="pwdForm.oldPassword" type="password" show-password placeholder="请输入原密码" />
        </el-form-item>
        <el-form-item label="新密码" required>
          <el-input v-model="pwdForm.newPassword" type="password" show-password placeholder="请输入新密码" />
        </el-form-item>
        <el-form-item label="确认密码" required>
          <el-input v-model="pwdForm.confirmPassword" type="password" show-password placeholder="请再次输入新密码" @keyup.enter="doChangePwd" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="pwdDialog = false">取消</el-button>
        <el-button type="primary" :loading="pwdLoading" @click="doChangePwd">确认修改</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script>
import request from '@/utils/request'
import { SUBSYSTEMS, getSubsystemById, getSubsystemByPath, getDefaultPage, getMenuByPath } from '@/config/subsystems'

export default {
  name: 'Layout',
  data() {
    return {
      userName: localStorage.getItem('username') || '管理员',
      subsystems: SUBSYSTEMS,
      selectedSubId: localStorage.getItem('cc_active_subsystem') || 'master',
      selectedMenuTitle: localStorage.getItem('cc_active_menu') || '',
      leftKeyword: '',
      drawerKeyword: '',
      drawerOpen: false,
      drawerMenu: null,
      collapsed: false,
      pwdDialog: false,
      pwdLoading: false,
      pwdForm: { oldPassword: '', newPassword: '', confirmPassword: '' },
      today: new Date().toLocaleDateString('zh-CN', { year: 'numeric', month: 'long', day: 'numeric', weekday: 'long' })
    }
  },
  computed: {
    avatarText() {
      return (this.userName || '管').slice(0, 1).toUpperCase()
    },
    activeSubId() {
      const hit = getSubsystemByPath(this.$route.path)
      return hit ? hit.id : this.selectedSubId
    },
    currentSubsystem() {
      return getSubsystemById(this.activeSubId)
    },
    activeMenu() {
      const hit = getMenuByPath(this.currentSubsystem, this.$route.path)
      if (hit) return hit
      return this.currentSubsystem.menus.find(m => m.title === this.selectedMenuTitle) || this.currentSubsystem.menus[0]
    },
    activeMenuTitle() {
      return this.activeMenu ? this.activeMenu.title : ''
    },
    visibleMenus() {
      const kw = this.leftKeyword.trim().toLowerCase()
      if (!kw) return this.currentSubsystem.menus
      return this.currentSubsystem.menus.filter(m =>
        m.title.toLowerCase().includes(kw) || m.pages.some(p => p.title.toLowerCase().includes(kw))
      )
    },
    drawerPages() {
      const pages = this.drawerMenu ? this.drawerMenu.pages : []
      const kw = this.drawerKeyword.trim().toLowerCase()
      return kw ? pages.filter(p => p.title.toLowerCase().includes(kw)) : pages
    },
    crumbs() {
      const path = this.$route.path
      const sub = getSubsystemByPath(path)
      const menu = getMenuByPath(sub, path)
      if (sub && menu) {
        const page = menu.pages.find(p => p.path === path)
        return [sub.name, menu.title, page ? page.title : menu.pages[0].title]
      }
      if (path === '/core/model') return ['核心业务闭环模型']
      if (path === '/core/hr') return ['人力资源模型（重新设计）']
      return path === '/home' ? ['工作台'] : ['工作台']
    }
  },
  watch: {
    '$route.path'() { this.syncActiveMenu() }
  },
  mounted() { this.syncActiveMenu() },
  methods: {
    syncActiveMenu() {
      const menu = getMenuByPath(this.currentSubsystem, this.$route.path)
      if (menu) {
        this.selectedMenuTitle = menu.title
        localStorage.setItem('cc_active_menu', menu.title)
      }
      this.drawerOpen = false
    },
    openMenu(menu) {
      if (this.collapsed) this.collapsed = false
      this.drawerMenu = menu
      this.drawerKeyword = ''
      this.drawerOpen = true
    },
    selectPage(page) {
      this.drawerOpen = false
      this.go(page.path)
    },
    switchSubsystem(sub) {
      this.selectedSubId = sub.id
      localStorage.setItem('cc_active_subsystem', sub.id)
      this.leftKeyword = ''
      this.drawerOpen = false
      this.drawerMenu = null
      this.go(getDefaultPage(sub))
    },
    go(path) {
      if (path && this.$route.path !== path) this.$router.push(path)
    },
    handleCommand(cmd) {
      if (cmd === 'pwd') {
        this.pwdForm = { oldPassword: '', newPassword: '', confirmPassword: '' }
        this.pwdDialog = true
      } else if (cmd === 'logout') {
        this.doLogout()
      }
    },
    async doLogout() {
      try {
        await request.post('/auth/logout', {}, { silent: true })
      } catch (e) { /* 服务端会话可能已过期，仍清理本地 */ }
      localStorage.removeItem('token')
      localStorage.removeItem('username')
      localStorage.removeItem('perms')
      sessionStorage.removeItem('cc_session_invalid')
      this.$router.replace('/login')
    },
    async doChangePwd() {
      const f = this.pwdForm
      if (!f.oldPassword || !f.newPassword || !f.confirmPassword) {
        this.$message.warning('请完整填写密码信息')
        return
      }
      if (f.newPassword !== f.confirmPassword) {
        this.$message.warning('两次输入的新密码不一致')
        return
      }
      this.pwdLoading = true
      try {
        await request.post('/sysUser/changePwd', {
          oldPassword: f.oldPassword,
          newPassword: f.newPassword
        })
        this.$message.success('密码修改成功，请使用新密码重新登录')
        this.pwdDialog = false
        await request.post('/auth/logout', {}, { silent: true }).catch(() => {})
        localStorage.removeItem('token')
        localStorage.removeItem('username')
        localStorage.removeItem('perms')
        this.$router.replace('/login')
      } catch (e) {
        this.$message.error(e.message || '修改密码失败')
      } finally {
        this.pwdLoading = false
      }
    }
  }
}
</script>

<style>
:root {
  --app-primary: #1e3a8a;
  --el-color-primary: #1e3a8a;
  --el-color-primary-light-3: color-mix(in srgb, var(--el-color-primary) 70%, white);
  --el-color-primary-light-5: color-mix(in srgb, var(--el-color-primary) 50%, white);
  --el-color-primary-light-7: color-mix(in srgb, var(--el-color-primary) 30%, white);
  --el-color-primary-light-8: color-mix(in srgb, var(--el-color-primary) 20%, white);
  --el-color-primary-light-9: color-mix(in srgb, var(--el-color-primary) 10%, white);
  --el-color-primary-dark-2: color-mix(in srgb, var(--el-color-primary) 80%, black);
}
.layout { display: flex; height: 100vh; overflow: hidden; background: #f4f6fb; }

/* ---------- 左侧：10 个一级菜单 ---------- */
.sidebar {
  position: relative; z-index: 20; flex: 0 0 232px; width: 232px;
  display: flex; flex-direction: column; color: #b8cbe2;
  background: linear-gradient(180deg, #0f1e3d 0%, #0d3156 55%, #0e3a63 100%);
  box-shadow: 2px 0 18px rgba(8, 32, 58, 0.16);
  transition: width 0.2s ease, flex-basis 0.2s ease;
}
.sidebar::before {
  content: ''; position: absolute; inset: 0; pointer-events: none; opacity: .09;
  background-image: linear-gradient(rgba(255,255,255,.22) 1px, transparent 1px),
                    linear-gradient(90deg, rgba(255,255,255,.22) 1px, transparent 1px);
  background-size: 32px 32px;
}
.sidebar.is-collapsed { flex-basis: 64px; width: 64px; }
.logo-bar {
  position: relative; height: 68px; flex: 0 0 68px; display: flex; align-items: center; gap: 10px;
  padding: 0 15px; border-bottom: 1px solid rgba(255,255,255,0.09); overflow: hidden;
}
.brand-logo { flex: 0 0 36px; width: 36px; height: 36px; border-radius: 9px; }
.logo-text { overflow: hidden; white-space: nowrap; }
.logo-cn { font-size: 16px; font-weight: 700; color: #fff; letter-spacing: 1.5px; line-height: 1.25; }
.logo-en { font-size: 9.5px; font-weight: 600; letter-spacing: 2px; color: #6df0de; margin-top: 2px; }
.current-sub {
  position: relative; display: flex; align-items: center; gap: 9px;
  margin: 10px 10px 0; padding: 9px 10px; border-radius: 9px;
  background: linear-gradient(100deg, rgba(30, 58, 138, .55), rgba(15, 181, 164, .16));
  border: 1px solid rgba(109, 240, 222, .22);
}
.current-sub-icon {
  width: 30px; height: 30px; flex: 0 0 30px; border-radius: 8px; display: flex;
  align-items: center; justify-content: center; font-size: 16px; color: #7ff0e0;
  background: rgba(255,255,255,.1);
}
.current-sub-meta { flex: 1; min-width: 0; }
.current-sub-name { font-size: 13px; font-weight: 650; color: #fff; white-space: nowrap; }
.current-sub-en { font-size: 9px; letter-spacing: 1px; color: #82c9d9; margin-top: 2px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.current-sub-count { font-size: 10px; color: #a9d8e6; padding: 2px 6px; border-radius: 8px; background: rgba(255,255,255,.1); white-space: nowrap; }
.menu-search { position: relative; padding: 12px 12px 4px; }
.menu-search .el-input__wrapper {
  background: rgba(255,255,255,0.08); box-shadow: none !important;
  border: 1px solid rgba(255,255,255,0.1); border-radius: 8px;
}
.menu-search .el-input__inner { color: #e8f2ff; font-size: 12px; }
.menu-search .el-input__inner::placeholder { color: #7a96b8; }
.menu-scroll { position: relative; flex: 1; overflow-y: auto; padding: 0 8px 10px; }
.menu-scroll::-webkit-scrollbar, .drawer-scroll::-webkit-scrollbar { width: 4px; }
.menu-scroll::-webkit-scrollbar-thumb, .drawer-scroll::-webkit-scrollbar-thumb { background: rgba(255,255,255,0.16); border-radius: 4px; }
.section-title {
  padding: 14px 12px 7px; font-size: 10px; letter-spacing: 1.6px; text-transform: uppercase;
  color: rgba(184,203,226,0.48); white-space: nowrap; font-weight: 600;
}
.section-title-second { padding-top: 16px; }
.menu-home, .submenu-link {
  position: relative; display: flex; align-items: center; gap: 10px; height: 38px; padding: 0 12px;
  margin-bottom: 2px; border-radius: 8px; font-size: 12.5px; cursor: pointer;
  transition: background .16s ease, color .16s ease; white-space: nowrap;
}
.menu-home:hover, .submenu-link:hover { background: rgba(255,255,255,0.08); color: #fff; }
.menu-home.is-active {
  background: linear-gradient(90deg, #1e3a8a, #3b5fc0); color: #fff;
  box-shadow: 0 4px 12px rgba(15, 91, 168, 0.35);
}
.menu-home.is-active::before, .submenu-item.is-active .submenu-link::before {
  content: ''; position: absolute; left: 0; top: 8px; bottom: 8px; width: 3px;
  border-radius: 0 3px 3px 0; background: #6df0de;
}
.submenu-item.is-active .submenu-link, .submenu-item.is-drawer-open .submenu-link {
  background: linear-gradient(90deg, rgba(15, 181, 164, 0.24), rgba(255,255,255,0.12));
  color: #fff; font-weight: 600;
}
.sidebar.is-collapsed .menu-home, .sidebar.is-collapsed .submenu-link { justify-content: center; padding: 0; }
.submenu-icon { flex: 0 0 18px; font-size: 15px; color: #82a9d4; }
.submenu-item.is-active .submenu-icon, .submenu-item.is-drawer-open .submenu-icon { color: #7ff0e0; }
.submenu-text { flex: 1; overflow: hidden; text-overflow: ellipsis; }
.submenu-caret { font-size: 11px; color: #7fa3c8; opacity: .75; }
.submenu-item.is-drawer-open .submenu-caret { transform: rotate(-90deg); color: #6df0de; }
.menu-index { position: absolute; right: 4px; top: 2px; font-size: 8px; color: rgba(184,203,226,.28); pointer-events: none; }
.group-count {
  font-size: 10px; min-width: 18px; text-align: center; padding: 1px 4px;
  border-radius: 9px; background: rgba(255,255,255,0.1); color: #a8c4e4;
}
.empty-tip { padding: 16px 12px; font-size: 12px; color: #829fc2; text-align: center; }
.collapse-bar {
  position: relative; flex: 0 0 44px; height: 44px; display: flex; align-items: center; justify-content: center; gap: 8px;
  border-top: 1px solid rgba(255,255,255,0.08); font-size: 12px; cursor: pointer;
  color: #87a5c8; transition: color .16s ease, background .16s ease;
}
.collapse-bar:hover { color: #fff; background: rgba(255,255,255,0.07); }

/* ---------- 主区域 ---------- */
.main { flex: 1; min-width: 0; display: flex; flex-direction: column; overflow: hidden; }
.system-bar {
  flex: 0 0 48px; height: 48px; display: flex; align-items: center; justify-content: space-between;
  gap: 12px; padding: 0 16px 0 12px; color: #c8dcf2;
  background: linear-gradient(90deg, #0f1e3d 0%, #123a68 60%, #0f4c7a 100%);
  border-bottom: 1px solid rgba(255,255,255,.08);
}
.system-tabs { display: flex; align-items: stretch; gap: 3px; height: 100%; overflow-x: auto; scrollbar-width: none; }
.system-tabs::-webkit-scrollbar { display: none; }
.system-tab {
  position: relative; display: flex; align-items: center; gap: 7px; padding: 0 15px;
  height: 100%; font-size: 12.5px; white-space: nowrap; cursor: pointer;
  border-radius: 7px 7px 0 0; transition: background .16s ease, color .16s ease;
  color: rgba(214, 231, 248, .82);
}
.system-tab:hover { background: rgba(255,255,255,.08); color: #fff; }
.system-tab.is-active {
  color: #fff; font-weight: 650; background: rgba(255,255,255,.13);
  box-shadow: inset 0 -3px 0 var(--tab-accent, #6df0de);
}
.system-tab.is-active .el-icon { color: #7ff0e0; }
.system-bar-right { display: flex; align-items: center; gap: 12px; flex: 0 0 auto; }
.system-desc { font-size: 11.5px; color: rgba(202,224,244,.7); white-space: nowrap; }
.home-entry {
  display: flex; align-items: center; gap: 5px; padding: 5px 11px; border-radius: 6px;
  font-size: 12px; cursor: pointer; background: rgba(255,255,255,.09); color: #d8e9f9;
  border: 1px solid rgba(255,255,255,.12); white-space: nowrap;
}
.home-entry:hover, .home-entry.is-active {
  background: rgba(109,240,222,.2); color: #fff; border-color: rgba(109,240,222,.4);
}
@media (max-width: 1480px) { .system-desc { display: none; } }
.header {
  flex: 0 0 64px; display: flex; align-items: center; justify-content: space-between;
  padding: 0 24px; background: #fff; border-bottom: 1px solid #e4e8f2;
  box-shadow: 0 1px 6px rgba(11, 36, 64, 0.03);
}
.header-left { display: flex; align-items: center; gap: 11px; }
.crumb-home {
  width: 28px; height: 28px; border-radius: 8px; display: flex; align-items: center; justify-content: center;
  background: #eaf4fd; color: var(--cc-primary); font-size: 14px;
}
.crumbs { font-size: 13px; }
.crumbs :deep(.el-breadcrumb__inner) { color: #3c4f68; font-weight: 500; }
.crumbs :deep(.el-breadcrumb__item:last-child .el-breadcrumb__inner) { color: #1e3a8a; font-weight: 600; }
.header-right { display: flex; align-items: center; gap: 14px; font-size: 12.5px; color: #6b7c93; }
.today { white-space: nowrap; }
.split { width: 1px; height: 16px; background: #e4e8f2; }
.header-icon {
  position: relative; width: 30px; height: 30px; border-radius: 8px; display: flex;
  align-items: center; justify-content: center; font-size: 16px; color: #6b7c93; cursor: pointer;
  transition: background .15s ease, color .15s ease;
}
.header-icon:hover { background: #eef6fd; color: var(--cc-primary); }
.bell-dot {
  position: absolute; right: 5px; top: 5px; width: 6px; height: 6px; border-radius: 50%;
  background: #f56c6c; border: 1.5px solid #fff;
}
.user-chip { display: flex; align-items: center; gap: 8px; cursor: pointer; outline: none; }
.avatar {
  width: 32px; height: 32px; border-radius: 50%; display: flex; align-items: center; justify-content: center;
  background: linear-gradient(135deg, #1e3a8a, #d97706); color: #fff;
  font-size: 13px; font-weight: 600; box-shadow: 0 3px 8px rgba(15, 91, 168, 0.22);
}
.user-meta { display: flex; flex-direction: column; line-height: 1.3; }
.user-name { color: #1f2d40; font-weight: 600; font-size: 12.5px; }
.user-role { color: #94a4b8; font-size: 10.5px; }
.user-caret { font-size: 10px; color: #a5b4c7; }
.content { flex: 1; padding: 20px 24px 26px; overflow-y: auto; background: #f4f6fb; }

/* ---------- 二级菜单右侧滑入抽屉 ---------- */
.drawer-mask {
  position: fixed; left: 232px; right: 0; top: 48px; bottom: 0; z-index: 28;
  background: rgba(8, 24, 48, .22); backdrop-filter: blur(1px);
  transition: opacity .25s ease;
}
.drawer-panel {
  position: fixed; right: 0; top: 48px; bottom: 0; width: 320px; z-index: 30;
  display: flex; flex-direction: column; background: #fff;
  box-shadow: -10px 0 32px rgba(8, 32, 58, .18);
  transform: translateX(100%);
  transition: transform .28s cubic-bezier(.22, 1, .36, 1);
  pointer-events: none;
}
.drawer-panel.is-open { transform: translateX(0); pointer-events: auto; }
.drawer-head {
  flex: 0 0 auto; display: flex; align-items: center; gap: 10px; padding: 16px 16px 14px;
  color: #fff; background: linear-gradient(120deg, #0f1e3d, #1e3a8a);
  border-top: 3px solid var(--drawer-accent, #6df0de);
}
.drawer-head-icon {
  width: 36px; height: 36px; flex: 0 0 36px; border-radius: 9px; display: flex;
  align-items: center; justify-content: center; font-size: 18px; color: #7ff0e0;
  background: rgba(255,255,255,.12);
}
.drawer-head-meta { flex: 1; min-width: 0; }
.drawer-head-title { font-size: 15px; font-weight: 650; }
.drawer-head-sub { font-size: 11px; color: rgba(214, 231, 248, .72); margin-top: 3px; }
.drawer-close {
  width: 26px; height: 26px; border-radius: 6px; display: flex; align-items: center; justify-content: center;
  cursor: pointer; color: #b8cbe2; transition: background .15s, color .15s;
}
.drawer-close:hover { background: rgba(255,255,255,.15); color: #fff; }
.drawer-search { padding: 12px 14px 8px; border-bottom: 1px solid #edf1f7; }
.drawer-search .el-input__wrapper { background: #f6f9fd; box-shadow: none !important; border: 1px solid #e4eaf3; }
.drawer-scroll { flex: 1; overflow-y: auto; padding: 6px 10px 12px; }
.drawer-item {
  display: flex; align-items: center; gap: 10px; height: 38px; padding: 0 10px;
  margin-bottom: 2px; border-radius: 7px; font-size: 12.5px; color: #43556d; cursor: pointer;
  transition: background .14s ease, color .14s ease;
}
.drawer-item:hover { background: #eef6fd; color: #1e3a8a; }
.drawer-item.is-active { background: #1e3a8a; color: #fff; font-weight: 600; }
.drawer-num { font-size: 10px; color: #9fb0c6; font-variant-numeric: tabular-nums; width: 18px; }
.drawer-item.is-active .drawer-num { color: #8ce5dc; }
.drawer-item-text { flex: 1; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.drawer-item-arrow { font-size: 11px; color: #b4c3d6; }
.drawer-item.is-active .drawer-item-arrow { color: #8ce5dc; }
.drawer-foot {
  flex: 0 0 38px; display: flex; align-items: center; justify-content: center;
  border-top: 1px solid #edf1f7; font-size: 11px; color: #94a4b8;
}
@media (max-width: 980px) {
  .drawer-mask { left: 0; }
}
</style>
