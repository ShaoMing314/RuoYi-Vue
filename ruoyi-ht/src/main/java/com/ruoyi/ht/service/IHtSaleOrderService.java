package com.ruoyi.ht.service;

import java.util.List;
import com.ruoyi.ht.domain.HtSaleOrder;

/**
 * 销售订单Service接口
 *
 * @author ruoyi
 * @date 2026-05-25
 */
public interface IHtSaleOrderService {

    /**
     * 查询销售订单
     *
     * @param saleOrderId 销售订单主键
     * @return 销售订单
     */
    public HtSaleOrder selectHtSaleOrderById(Long saleOrderId);

    /**
     * 查询销售订单列表
     *
     * @param htSaleOrder 销售订单
     * @return 销售订单集合
     */
    public List<HtSaleOrder> selectHtSaleOrderList(HtSaleOrder htSaleOrder);

    /**
     * 新增销售订单
     *
     * @param htSaleOrder 销售订单
     * @return 结果
     */
    public int insertHtSaleOrder(HtSaleOrder htSaleOrder);

    /**
     * 修改销售订单
     *
     * @param htSaleOrder 销售订单
     * @return 结果
     */
    public int updateHtSaleOrder(HtSaleOrder htSaleOrder);

    /**
     * 批量删除销售订单
     *
     * @param saleOrderIds 需要删除的销售订单主键集合
     * @return 结果
     */
    public int deleteHtSaleOrderByIds(Long[] saleOrderIds);

    /**
     * 删除销售订单信息
     *
     * @param saleOrderId 销售订单主键
     * @return 结果
     */
    public int deleteHtSaleOrderById(Long saleOrderId);

    /**
     * 取消订单
     *
     * @param saleOrderId 销售订单主键
     * @return 结果
     */
    public int cancelHtSaleOrder(Long saleOrderId);

    /**
     * 变更订单状态
     *
     * @param saleOrderId 销售订单主键
     * @param status 目标状态
     * @return 结果
     */
    public int changeStatus(Long saleOrderId, String status);
}
