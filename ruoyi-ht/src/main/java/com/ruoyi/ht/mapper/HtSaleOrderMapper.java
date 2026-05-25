package com.ruoyi.ht.mapper;

import java.util.List;
import com.ruoyi.ht.domain.HtSaleOrder;

/**
 * 销售订单Mapper接口
 *
 * @author ruoyi
 * @date 2026-05-25
 */
public interface HtSaleOrderMapper {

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
     * 查询当天最大订单编号
     *
     * @param prefix 日期前缀
     * @return 当天最大订单编号
     */
    public String selectMaxOrderNoByDate(String prefix);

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
     * 删除销售订单
     *
     * @param saleOrderId 销售订单主键
     * @return 结果
     */
    public int deleteHtSaleOrderById(Long saleOrderId);

    /**
     * 批量删除销售订单
     *
     * @param saleOrderIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteHtSaleOrderByIds(Long[] saleOrderIds);
}
