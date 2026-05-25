package com.ruoyi.ht.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.ht.mapper.HtOrderItemMapper;
import com.ruoyi.ht.domain.HtOrderItem;
import com.ruoyi.ht.service.IHtOrderItemService;

/**
 * 订单子项Service业务层处理
 *
 * @author ruoyi
 * @date 2026-05-25
 */
@Service
public class HtOrderItemServiceImpl implements IHtOrderItemService {

    @Autowired
    private HtOrderItemMapper htOrderItemMapper;

    /**
     * 查询订单子项
     *
     * @param itemId 订单子项主键
     * @return 订单子项
     */
    @Override
    public HtOrderItem selectHtOrderItemById(Long itemId) {
        return htOrderItemMapper.selectHtOrderItemById(itemId);
    }

    /**
     * 查询订单子项列表
     *
     * @param htOrderItem 订单子项
     * @return 订单子项
     */
    @Override
    public List<HtOrderItem> selectHtOrderItemList(HtOrderItem htOrderItem) {
        return htOrderItemMapper.selectHtOrderItemList(htOrderItem);
    }

    /**
     * 根据订单编号查询子订单
     *
     * @param orderNo 订单编号
     * @return 订单子项集合
     */
    @Override
    public List<HtOrderItem> selectHtOrderItemByOrderNo(String orderNo) {
        return htOrderItemMapper.selectHtOrderItemByOrderNo(orderNo);
    }

    /**
     * 新增订单子项
     *
     * @param htOrderItem 订单子项
     * @return 结果
     */
    @Override
    public int insertHtOrderItem(HtOrderItem htOrderItem) {
        htOrderItem.setCreateTime(DateUtils.getNowDate());
        return htOrderItemMapper.insertHtOrderItem(htOrderItem);
    }

    /**
     * 修改订单子项
     *
     * @param htOrderItem 订单子项
     * @return 结果
     */
    @Override
    public int updateHtOrderItem(HtOrderItem htOrderItem) {
        htOrderItem.setUpdateTime(DateUtils.getNowDate());
        return htOrderItemMapper.updateHtOrderItem(htOrderItem);
    }

    /**
     * 批量删除订单子项
     *
     * @param itemIds 需要删除的订单子项主键
     * @return 结果
     */
    @Override
    public int deleteHtOrderItemByIds(Long[] itemIds) {
        return htOrderItemMapper.deleteHtOrderItemByIds(itemIds);
    }

    /**
     * 删除订单子项信息
     *
     * @param itemId 订单子项主键
     * @return 结果
     */
    @Override
    public int deleteHtOrderItemById(Long itemId) {
        return htOrderItemMapper.deleteHtOrderItemById(itemId);
    }
}
