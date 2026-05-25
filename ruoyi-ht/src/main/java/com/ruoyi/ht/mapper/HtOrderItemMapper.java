package com.ruoyi.ht.mapper;

import java.util.List;
import com.ruoyi.ht.domain.HtOrderItem;

/**
 * 订单子项Mapper接口
 *
 * @author ruoyi
 * @date 2026-05-25
 */
public interface HtOrderItemMapper {

    /**
     * 查询订单子项
     *
     * @param itemId 订单子项主键
     * @return 订单子项
     */
    public HtOrderItem selectHtOrderItemById(Long itemId);

    /**
     * 查询订单子项列表
     *
     * @param htOrderItem 订单子项
     * @return 订单子项集合
     */
    public List<HtOrderItem> selectHtOrderItemList(HtOrderItem htOrderItem);

    /**
     * 根据订单编号查询子订单
     *
     * @param orderNo 订单编号
     * @return 订单子项集合
     */
    public List<HtOrderItem> selectHtOrderItemByOrderNo(String orderNo);

    /**
     * 新增订单子项
     *
     * @param htOrderItem 订单子项
     * @return 结果
     */
    public int insertHtOrderItem(HtOrderItem htOrderItem);

    /**
     * 修改订单子项
     *
     * @param htOrderItem 订单子项
     * @return 结果
     */
    public int updateHtOrderItem(HtOrderItem htOrderItem);

    /**
     * 删除订单子项
     *
     * @param itemId 订单子项主键
     * @return 结果
     */
    public int deleteHtOrderItemById(Long itemId);

    /**
     * 批量删除订单子项
     *
     * @param itemIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteHtOrderItemByIds(Long[] itemIds);

    /**
     * 根据订单编号删除订单子项（逻辑删除）
     *
     * @param orderNo 订单编号
     * @return 结果
     */
    public int deleteHtOrderItemByOrderNo(String orderNo);
}
