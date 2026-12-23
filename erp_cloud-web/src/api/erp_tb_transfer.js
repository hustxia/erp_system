import request, { toPageData } from '@/utils/request'

// 内部转账接口：erp_tb_transfer（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbTransferList(params) {
  return request({
    url: '/api/demo/erp_tb_transfer/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbTransfer(params) {
  return request({
    url: '/api/demo/erp_tb_transfer/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbTransferDetail(id) {
  return request({
    url: `/api/demo/erp_tb_transfer/${id}`,
    method: 'get'
  })
}
export function createErpTbTransfer(data) {
  return request({
    url: '/api/demo/erp_tb_transfer',
    method: 'post',
    data
  })
}
export function updateErpTbTransfer(id, data) {
  return request({
    url: '/api/demo/erp_tb_transfer',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbTransfer(id) {
  return request({
    url: `/api/demo/erp_tb_transfer/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
