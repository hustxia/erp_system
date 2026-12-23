import request, { toPageData } from '@/utils/request'

// 销售合同接口：erp_so_contract（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoContractList(params) {
  return request({
    url: '/api/demo/erp_so_contract/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoContract(params) {
  return request({
    url: '/api/demo/erp_so_contract/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoContractDetail(id) {
  return request({
    url: `/api/demo/erp_so_contract/${id}`,
    method: 'get'
  })
}
export function createErpSoContract(data) {
  return request({
    url: '/api/demo/erp_so_contract',
    method: 'post',
    data
  })
}
export function updateErpSoContract(id, data) {
  return request({
    url: '/api/demo/erp_so_contract',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoContract(id) {
  return request({
    url: `/api/demo/erp_so_contract/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
