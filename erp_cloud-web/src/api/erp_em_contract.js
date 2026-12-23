import request, { toPageData } from '@/utils/request'

// 维保合同接口：erp_em_contract（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmContractList(params) {
  return request({
    url: '/api/demo/erp_em_contract/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmContract(params) {
  return request({
    url: '/api/demo/erp_em_contract/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmContractDetail(id) {
  return request({
    url: `/api/demo/erp_em_contract/${id}`,
    method: 'get'
  })
}
export function createErpEmContract(data) {
  return request({
    url: '/api/demo/erp_em_contract',
    method: 'post',
    data
  })
}
export function updateErpEmContract(id, data) {
  return request({
    url: '/api/demo/erp_em_contract',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmContract(id) {
  return request({
    url: `/api/demo/erp_em_contract/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
