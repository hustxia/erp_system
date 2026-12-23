import request, { toPageData } from '@/utils/request'

// 安装验收接口：erp_em_install（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmInstallList(params) {
  return request({
    url: '/api/demo/erp_em_install/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmInstall(params) {
  return request({
    url: '/api/demo/erp_em_install/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmInstallDetail(id) {
  return request({
    url: `/api/demo/erp_em_install/${id}`,
    method: 'get'
  })
}
export function createErpEmInstall(data) {
  return request({
    url: '/api/demo/erp_em_install',
    method: 'post',
    data
  })
}
export function updateErpEmInstall(id, data) {
  return request({
    url: '/api/demo/erp_em_install',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmInstall(id) {
  return request({
    url: `/api/demo/erp_em_install/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
