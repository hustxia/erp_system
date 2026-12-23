import request, { toPageData } from '@/utils/request'

// 资产处置接口：erp_fa_disposal（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaDisposalList(params) {
  return request({
    url: '/api/demo/erp_fa_disposal/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaDisposal(params) {
  return request({
    url: '/api/demo/erp_fa_disposal/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaDisposalDetail(id) {
  return request({
    url: `/api/demo/erp_fa_disposal/${id}`,
    method: 'get'
  })
}
export function createErpFaDisposal(data) {
  return request({
    url: '/api/demo/erp_fa_disposal',
    method: 'post',
    data
  })
}
export function updateErpFaDisposal(id, data) {
  return request({
    url: '/api/demo/erp_fa_disposal',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaDisposal(id) {
  return request({
    url: `/api/demo/erp_fa_disposal/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
