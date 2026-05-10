package com.ruoyi.ht.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.ht.mapper.HtCustomerMapper;
import com.ruoyi.ht.domain.HtCustomer;
import com.ruoyi.ht.service.IHtCustomerService;

/**
 * 客户管理Service业务层处理
 *
 * @author ruoyi
 * @date 2026-05-10
 */
@Service
public class HtCustomerServiceImpl implements IHtCustomerService {

    @Autowired
    private HtCustomerMapper customerMapper;

    /**
     * 查询客户管理
     *
     * @param customerId 客户管理主键
     * @return 客户管理
     */
    @Override
    public HtCustomer selectHtCustomerById(Long customerId) {
        return customerMapper.selectHtCustomerById(customerId);
    }

    /**
     * 查询客户管理列表
     *
     * @param htCustomer 客户管理
     * @return 客户管理
     */
    @Override
    public List<HtCustomer> selectHtCustomerList(HtCustomer htCustomer) {
        return customerMapper.selectHtCustomerList(htCustomer);
    }

    /**
     * 新增客户管理
     *
     * @param htCustomer 客户管理
     * @return 结果
     */
    @Override
    public int insertHtCustomer(HtCustomer htCustomer) {
        htCustomer.setCreateTime(DateUtils.getNowDate());
        return customerMapper.insertHtCustomer(htCustomer);
    }

    /**
     * 修改客户管理
     *
     * @param htCustomer 客户管理
     * @return 结果
     */
    @Override
    public int updateHtCustomer(HtCustomer htCustomer) {
        htCustomer.setUpdateTime(DateUtils.getNowDate());
        return customerMapper.updateHtCustomer(htCustomer);
    }

    /**
     * 批量删除客户管理
     *
     * @param customerIds 需要删除的客户管理主键
     * @return 结果
     */
    @Override
    public int deleteHtCustomerByIds(Long[] customerIds) {
        return customerMapper.deleteHtCustomerByIds(customerIds);
    }

    /**
     * 删除客户管理信息
     *
     * @param customerId 客户管理主键
     * @return 结果
     */
    @Override
    public int deleteHtCustomerById(Long customerId) {
        return customerMapper.deleteHtCustomerById(customerId);
    }
}