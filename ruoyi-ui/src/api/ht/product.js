import request from '@/utils/request'

export function listProduct(query) {
  return request({
    url: '/ht/product/list',
    method: 'get',
    params: query
  })
}

export function getProduct(priceId) {
  return request({
    url: '/ht/product/' + priceId,
    method: 'get'
  })
}

export function matchProductPrice(query) {
  return request({
    url: '/ht/product/matchPrice',
    method: 'get',
    params: query
  })
}

export function addProduct(data) {
  return request({
    url: '/ht/product',
    method: 'post',
    data: data
  })
}

export function updateProduct(data) {
  return request({
    url: '/ht/product',
    method: 'put',
    data: data
  })
}

export function delProduct(priceId) {
  return request({
    url: '/ht/product/' + priceId,
    method: 'delete'
  })
}
