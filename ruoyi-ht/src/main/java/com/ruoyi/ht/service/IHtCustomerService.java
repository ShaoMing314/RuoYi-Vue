package com.ruoyi.ht.service;

import java.util.List;
import com.ruoyi.ht.domain.HtCustomer;

/**
 * 客户管理Service接口
 *
 * @author ruoyi
 * @date 2026-05-10
 */
public interface IHtCustomerService {

    /**
     * 查询客户管理
     *
     * @param customerId 客户管理主键
     * @return 客户管理
     */
    public HtCustomer selectHtCustomerById(Long customerId);

    /**
     * 查询客户管理列表
     *
     * @param htCustomer 客户管理
     * @return 客户管理集合
     */
    public List<HtCustomer> selectHtCustomerList(HtCustomer htCustomer);

    /**
     * 新增客户管理
     *
     * @param htCustomer 客户管理
     * @return 结果
     */
    public int insertHtCustomer(HtCustomer htCustomer);

    /**
     * 修改客户管理
     *
     * @param htCustomer 客户管理
     * @return 结果
     */
    public int updateHtCustomer(HtCustomer htCustomer);

    /**
     * 批量删除客户管理
     *
     * @param customerIds 需要删除的客户管理主键集合
     * @return 结果
     */
    public int deleteHtCustomerByIds(Long[] customerIds);

    /**
     * 删除客户管理信息
     *
     * @param customerId 客户管理主键
     * @return 结果
     */
    public int deleteHtCustomerById(Long customerId);
}