import request from '@/utils/request'

export function listSaleOrder(query) {
  return request({
    url: '/ht/saleOrder/list',
    method: 'get',
    params: query
  })
}

export function getSaleOrder(saleOrderId) {
  return request({
    url: '/ht/saleOrder/' + saleOrderId,
    method: 'get'
  })
}

export function getOrderItemByOrderNo(orderNo) {
  return request({
    url: '/ht/orderItem/listByOrderNo',
    method: 'get',
    params: { orderNo }
  })
}

export function addSaleOrder(data) {
  return request({
    url: '/ht/saleOrder',
    method: 'post',
    data: data
  })
}

export function updateSaleOrder(data) {
  return request({
    url: '/ht/saleOrder',
    method: 'put',
    data: data
  })
}

export function cancelSaleOrder(saleOrderId) {
  return request({
    url: '/ht/saleOrder/cancel/' + saleOrderId,
    method: 'put'
  })
}

export function changeSaleOrderStatus(data) {
  return request({
    url: '/ht/saleOrder/changeStatus',
    method: 'put',
    data: data
  })
}

export function delSaleOrder(saleOrderId) {
  return request({
    url: '/ht/saleOrder/' + saleOrderId,
    method: 'delete'
  })
}
