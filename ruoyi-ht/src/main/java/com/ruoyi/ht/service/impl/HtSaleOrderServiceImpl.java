package com.ruoyi.ht.service.impl;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.ht.domain.HtOrderItem;
import com.ruoyi.ht.mapper.HtOrderItemMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.ht.mapper.HtSaleOrderMapper;
import com.ruoyi.ht.domain.HtSaleOrder;
import com.ruoyi.ht.service.IHtSaleOrderService;

/**
 * 销售订单Service业务层处理
 *
 * @author ruoyi
 * @date 2026-05-25
 */
@Service
public class HtSaleOrderServiceImpl implements IHtSaleOrderService {

    @Autowired
    private HtSaleOrderMapper htSaleOrderMapper;

    @Autowired
    private HtOrderItemMapper htOrderItemMapper;

    /**
     * 查询销售订单
     *
     * @param saleOrderId 销售订单主键
     * @return 销售订单
     */
    @Override
    public HtSaleOrder selectHtSaleOrderById(Long saleOrderId) {
        HtSaleOrder saleOrder = htSaleOrderMapper.selectHtSaleOrderById(saleOrderId);
        if (saleOrder != null && StringUtils.isNotEmpty(saleOrder.getOrderNo())) {
            List<HtOrderItem> orderItemList = htOrderItemMapper.selectHtOrderItemByOrderNo(saleOrder.getOrderNo());
            saleOrder.setOrderItemList(orderItemList);
        }
        return saleOrder;
    }

    /**
     * 查询销售订单列表
     *
     * @param htSaleOrder 销售订单
     * @return 销售订单
     */
    @Override
    public List<HtSaleOrder> selectHtSaleOrderList(HtSaleOrder htSaleOrder) {
        return htSaleOrderMapper.selectHtSaleOrderList(htSaleOrder);
    }

    /**
     * 新增销售订单
     *
     * @param htSaleOrder 销售订单
     * @return 结果
     */
    @Override
    @Transactional
    public int insertHtSaleOrder(HtSaleOrder htSaleOrder) {
        // 生成订单编号
        String orderNo = generateOrderNo();
        htSaleOrder.setOrderNo(orderNo);
        htSaleOrder.setStatus("待确认");
        htSaleOrder.setCreateTime(DateUtils.getNowDate());

        // 计算总金额
        BigDecimal totalAmount = BigDecimal.ZERO;
        if (htSaleOrder.getOrderItemList() != null && !htSaleOrder.getOrderItemList().isEmpty()) {
            for (HtOrderItem item : htSaleOrder.getOrderItemList()) {
                item.setOrderNo(orderNo);
                item.setCreateTime(DateUtils.getNowDate());
                totalAmount = totalAmount.add(item.getTotalPrice() != null ? item.getTotalPrice() : BigDecimal.ZERO);
            }
        }
        htSaleOrder.setTotalAmount(totalAmount);

        // 插入订单主表
        int result = htSaleOrderMapper.insertHtSaleOrder(htSaleOrder);

        // 插入订单子表
        if (htSaleOrder.getOrderItemList() != null && !htSaleOrder.getOrderItemList().isEmpty()) {
            for (HtOrderItem item : htSaleOrder.getOrderItemList()) {
                htOrderItemMapper.insertHtOrderItem(item);
            }
        }

        return result;
    }

    /**
     * 修改销售订单
     *
     * @param htSaleOrder 销售订单
     * @return 结果
     */
    @Override
    @Transactional
    public int updateHtSaleOrder(HtSaleOrder htSaleOrder) {
        htSaleOrder.setUpdateTime(DateUtils.getNowDate());

        // 计算总金额
        BigDecimal totalAmount = BigDecimal.ZERO;
        if (htSaleOrder.getOrderItemList() != null && !htSaleOrder.getOrderItemList().isEmpty()) {
            for (HtOrderItem item : htSaleOrder.getOrderItemList()) {
                totalAmount = totalAmount.add(item.getTotalPrice() != null ? item.getTotalPrice() : BigDecimal.ZERO);
            }
        }
        htSaleOrder.setTotalAmount(totalAmount);

        // 更新订单主表
        int result = htSaleOrderMapper.updateHtSaleOrder(htSaleOrder);

        // 处理订单子表
        if (htSaleOrder.getOrderItemList() != null) {
            // 先删除旧的子订单（逻辑删除）
            htOrderItemMapper.deleteHtOrderItemByOrderNo(htSaleOrder.getOrderNo());

            // 插入新的子订单
            for (HtOrderItem item : htSaleOrder.getOrderItemList()) {
                if (item.getItemId() == null) {
                    // 新增子订单
                    item.setOrderNo(htSaleOrder.getOrderNo());
                    item.setCreateTime(DateUtils.getNowDate());
                    htOrderItemMapper.insertHtOrderItem(item);
                } else {
                    // 修改子订单
                    item.setUpdateTime(DateUtils.getNowDate());
                    item.setDelFlag("0"); // 恢复删除标记
                    htOrderItemMapper.updateHtOrderItem(item);
                }
            }
        }

        return result;
    }

    /**
     * 批量删除销售订单
     *
     * @param saleOrderIds 需要删除的销售订单主键
     * @return 结果
     */
    @Override
    @Transactional
    public int deleteHtSaleOrderByIds(Long[] saleOrderIds) {
        // 先删除子订单
        for (Long saleOrderId : saleOrderIds) {
            HtSaleOrder saleOrder = htSaleOrderMapper.selectHtSaleOrderById(saleOrderId);
            if (saleOrder != null && StringUtils.isNotEmpty(saleOrder.getOrderNo())) {
                htOrderItemMapper.deleteHtOrderItemByOrderNo(saleOrder.getOrderNo());
            }
        }
        // 删除订单主表
        return htSaleOrderMapper.deleteHtSaleOrderByIds(saleOrderIds);
    }

    /**
     * 删除销售订单信息
     *
     * @param saleOrderId 销售订单主键
     * @return 结果
     */
    @Override
    @Transactional
    public int deleteHtSaleOrderById(Long saleOrderId) {
        HtSaleOrder saleOrder = htSaleOrderMapper.selectHtSaleOrderById(saleOrderId);
        if (saleOrder != null && StringUtils.isNotEmpty(saleOrder.getOrderNo())) {
            htOrderItemMapper.deleteHtOrderItemByOrderNo(saleOrder.getOrderNo());
        }
        return htSaleOrderMapper.deleteHtSaleOrderById(saleOrderId);
    }

    /**
     * 取消订单
     *
     * @param saleOrderId 销售订单主键
     * @return 结果
     */
    @Override
    @Transactional
    public int cancelHtSaleOrder(Long saleOrderId) {
        HtSaleOrder saleOrder = new HtSaleOrder();
        saleOrder.setSaleOrderId(saleOrderId);
        saleOrder.setStatus("已取消");
        saleOrder.setUpdateTime(DateUtils.getNowDate());
        return htSaleOrderMapper.updateHtSaleOrder(saleOrder);
    }

    /**
     * 变更订单状态
     *
     * @param saleOrderId 销售订单主键
     * @param status 目标状态
     * @return 结果
     */
    @Override
    @Transactional
    public int changeStatus(Long saleOrderId, String status) {
        HtSaleOrder saleOrder = new HtSaleOrder();
        saleOrder.setSaleOrderId(saleOrderId);
        saleOrder.setStatus(status);
        saleOrder.setUpdateTime(DateUtils.getNowDate());
        // 如果状态变更为"已确认"，记录确认时间
        if ("已确认".equals(status)) {
            saleOrder.setConfirmTime(DateUtils.getNowDate());
        }
        return htSaleOrderMapper.updateHtSaleOrder(saleOrder);
    }

    /**
     * 生成订单编号
     * 规则: order-YYYY-MM-DD-XXX (如: order-2026-05-26-001)
     *
     * @return 订单编号
     */
    private String generateOrderNo() {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        String datePrefix = "order-" + sdf.format(new Date()) + "-";
        
        // 查询当天最大订单编号
        String maxOrderNo = htSaleOrderMapper.selectMaxOrderNoByDate(datePrefix);
        
        int sequence = 1;
        if (maxOrderNo != null && !maxOrderNo.isEmpty()) {
            // 提取序号并加1
            String lastSequence = maxOrderNo.substring(maxOrderNo.lastIndexOf("-") + 1);
            try {
                sequence = Integer.parseInt(lastSequence) + 1;
            } catch (NumberFormatException e) {
                sequence = 1;
            }
        }
        
        // 格式化序号为3位
        return datePrefix + String.format("%03d", sequence);
    }
}
