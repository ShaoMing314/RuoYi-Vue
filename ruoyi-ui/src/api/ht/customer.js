import request from '@/utils/request'

export function listCustomer(query) {
  return request({
    url: '/ht/customer/list',
    method: 'get',
    params: query
  })
}

export function selectCustomer(query) {
  return request({
    url: '/ht/customer/select',
    method: 'get',
    params: query
  })
}

export function getCustomer(customerId) {
  return request({
    url: '/ht/customer/' + customerId,
    method: 'get'
  })
}

export function addCustomer(data) {
  return request({
    url: '/ht/customer',
    method: 'post',
    data: data
  })
}

export function updateCustomer(data) {
  return request({
    url: '/ht/customer',
    method: 'put',
    data: data
  })
}

export function delCustomer(customerId) {
  return request({
    url: '/ht/customer/' + customerId,
    method: 'delete'
  })
}