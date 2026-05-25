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
import com.ruoyi.ht.domain.HtCustomer;
import com.ruoyi.ht.service.IHtCustomerService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 客户管理Controller
 *
 * @author ruoyi
 * @date 2026-05-10
 */
@RestController
@RequestMapping("/ht/customer")
public class HtCustomerController extends BaseController {

    @Autowired
    private IHtCustomerService customerService;

    /**
     * 查询客户管理列表
     */
    @PreAuthorize("@ss.hasPermi('ht:customer:list')")
    @GetMapping("/list")
    public TableDataInfo list(HtCustomer htCustomer) {
        startPage();
        List<HtCustomer> list = customerService.selectHtCustomerList(htCustomer);
        return getDataTable(list);
    }

    /**
     * 导出客户管理列表
     */
    @PreAuthorize("@ss.hasPermi('ht:customer:export')")
    @Log(title = "客户管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, HtCustomer htCustomer) {
        List<HtCustomer> list = customerService.selectHtCustomerList(htCustomer);
        ExcelUtil<HtCustomer> util = new ExcelUtil<HtCustomer>(HtCustomer.class);
        util.exportExcel(response, list, "客户管理数据");
    }

    /**
     * 获取客户管理详细信息
     */
    @PreAuthorize("@ss.hasPermi('ht:customer:query')")
    @GetMapping(value = "/{customerId}")
    public AjaxResult getInfo(@PathVariable("customerId") Long customerId) {
        return success(customerService.selectHtCustomerById(customerId));
    }

    /**
     * 查询客户管理列表（下拉选择用）
     */
    @PreAuthorize("@ss.hasPermi('ht:customer:list')")
    @GetMapping("/select")
    public AjaxResult select(HtCustomer htCustomer) {
        List<HtCustomer> list = customerService.selectHtCustomerList(htCustomer);
        return success(list);
    }

    /**
     * 新增客户管理
     */
    @PreAuthorize("@ss.hasPermi('ht:customer:add')")
    @Log(title = "客户管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody HtCustomer htCustomer) {
        return toAjax(customerService.insertHtCustomer(htCustomer));
    }

    /**
     * 修改客户管理
     */
    @PreAuthorize("@ss.hasPermi('ht:customer:edit')")
    @Log(title = "客户管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody HtCustomer htCustomer) {
        return toAjax(customerService.updateHtCustomer(htCustomer));
    }

    /**
     * 删除客户管理
     */
    @PreAuthorize("@ss.hasPermi('ht:customer:remove')")
    @Log(title = "客户管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{customerIds}")
    public AjaxResult remove(@PathVariable Long[] customerIds) {
        return toAjax(customerService.deleteHtCustomerByIds(customerIds));
    }
}