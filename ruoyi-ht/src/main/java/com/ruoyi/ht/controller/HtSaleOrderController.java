package com.ruoyi.ht.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.ht.domain.HtSaleOrder;
import com.ruoyi.ht.service.IHtSaleOrderService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 销售订单Controller
 *
 * @author ruoyi
 * @date 2026-05-25
 */
@RestController
@RequestMapping("/ht/saleOrder")
public class HtSaleOrderController extends BaseController {

    @Autowired
    private IHtSaleOrderService htSaleOrderService;

    /**
     * 查询销售订单列表
     */
    @PreAuthorize("@ss.hasPermi('ht:saleOrder:list')")
    @GetMapping("/list")
    public TableDataInfo list(HtSaleOrder htSaleOrder) {
        startPage();
        List<HtSaleOrder> list = htSaleOrderService.selectHtSaleOrderList(htSaleOrder);
        return getDataTable(list);
    }

    /**
     * 导出销售订单列表
     */
    @PreAuthorize("@ss.hasPermi('ht:saleOrder:export')")
    @Log(title = "销售订单", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, HtSaleOrder htSaleOrder) {
        List<HtSaleOrder> list = htSaleOrderService.selectHtSaleOrderList(htSaleOrder);
        ExcelUtil<HtSaleOrder> util = new ExcelUtil<HtSaleOrder>(HtSaleOrder.class);
        util.exportExcel(response, list, "销售订单数据");
    }

    /**
     * 获取销售订单详细信息
     */
    @PreAuthorize("@ss.hasPermi('ht:saleOrder:query')")
    @GetMapping(value = "/{saleOrderId}")
    public AjaxResult getInfo(@PathVariable("saleOrderId") Long saleOrderId) {
        return success(htSaleOrderService.selectHtSaleOrderById(saleOrderId));
    }

    /**
     * 新增销售订单
     */
    @PreAuthorize("@ss.hasPermi('ht:saleOrder:add')")
    @Log(title = "销售订单", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody HtSaleOrder htSaleOrder) {
        if (htSaleOrder.getOrderItemList() == null || htSaleOrder.getOrderItemList().isEmpty()) {
            return AjaxResult.error("请至少添加一个订单明细");
        }
        return toAjax(htSaleOrderService.insertHtSaleOrder(htSaleOrder));
    }

    /**
     * 修改销售订单
     */
    @PreAuthorize("@ss.hasPermi('ht:saleOrder:edit')")
    @Log(title = "销售订单", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody HtSaleOrder htSaleOrder) {
        if (htSaleOrder.getOrderItemList() == null || htSaleOrder.getOrderItemList().isEmpty()) {
            return AjaxResult.error("请至少添加一个订单明细");
        }
        return toAjax(htSaleOrderService.updateHtSaleOrder(htSaleOrder));
    }

    /**
     * 取消订单
     */
    @PreAuthorize("@ss.hasPermi('ht:saleOrder:edit')")
    @Log(title = "销售订单", businessType = BusinessType.UPDATE)
    @PutMapping("/cancel/{saleOrderId}")
    public AjaxResult cancel(@PathVariable Long saleOrderId) {
        return toAjax(htSaleOrderService.cancelHtSaleOrder(saleOrderId));
    }

    /**
     * 变更订单状态
     */
    @PreAuthorize("@ss.hasPermi('ht:saleOrder:edit')")
    @Log(title = "销售订单", businessType = BusinessType.UPDATE)
    @PutMapping("/changeStatus")
    public AjaxResult changeStatus(@RequestBody HtSaleOrder htSaleOrder) {
        return toAjax(htSaleOrderService.changeStatus(htSaleOrder.getSaleOrderId(), htSaleOrder.getStatus()));
    }

    /**
     * 删除销售订单
     */
    @PreAuthorize("@ss.hasPermi('ht:saleOrder:remove')")
    @Log(title = "销售订单", businessType = BusinessType.DELETE)
    @DeleteMapping("/{saleOrderIds}")
    public AjaxResult remove(@PathVariable Long[] saleOrderIds) {
        return toAjax(htSaleOrderService.deleteHtSaleOrderByIds(saleOrderIds));
    }
}
