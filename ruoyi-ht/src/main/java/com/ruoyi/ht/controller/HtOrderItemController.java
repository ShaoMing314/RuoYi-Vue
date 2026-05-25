package com.ruoyi.ht.controller;

import java.util.List;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.ht.domain.HtOrderItem;
import com.ruoyi.ht.service.IHtOrderItemService;

/**
 * 订单子项Controller
 *
 * @author ruoyi
 * @date 2026-05-25
 */
@RestController
@RequestMapping("/ht/orderItem")
public class HtOrderItemController extends BaseController {

    @Autowired
    private IHtOrderItemService htOrderItemService;

    /**
     * 查询订单子项列表
     */
    @PreAuthorize("@ss.hasPermi('ht:saleOrder:list')")
    @GetMapping("/listByOrderNo")
    public AjaxResult listByOrderNo(String orderNo) {
        List<HtOrderItem> list = htOrderItemService.selectHtOrderItemByOrderNo(orderNo);
        return success(list);
    }
}
