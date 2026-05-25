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
import com.ruoyi.ht.domain.HtProductPrice;
import com.ruoyi.ht.service.IHtProductPriceService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 产品价格Controller
 *
 * @author ruoyi
 * @date 2026-05-25
 */
@RestController
@RequestMapping("/ht/product")
public class HtProductPriceController extends BaseController {

    @Autowired
    private IHtProductPriceService htProductPriceService;

    /**
     * 查询产品价格列表
     */
    @PreAuthorize("@ss.hasPermi('ht:product:list')")
    @GetMapping("/list")
    public TableDataInfo list(HtProductPrice htProductPrice) {
        startPage();
        List<HtProductPrice> list = htProductPriceService.selectHtProductPriceList(htProductPrice);
        return getDataTable(list);
    }

    /**
     * 导出产品价格列表
     */
    @PreAuthorize("@ss.hasPermi('ht:product:export')")
    @Log(title = "产品价格", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, HtProductPrice htProductPrice) {
        List<HtProductPrice> list = htProductPriceService.selectHtProductPriceList(htProductPrice);
        ExcelUtil<HtProductPrice> util = new ExcelUtil<HtProductPrice>(HtProductPrice.class);
        util.exportExcel(response, list, "产品价格数据");
    }

    /**
     * 获取产品价格详细信息
     */
    @PreAuthorize("@ss.hasPermi('ht:product:query')")
    @GetMapping(value = "/{priceId}")
    public AjaxResult getInfo(@PathVariable("priceId") Long priceId) {
        return success(htProductPriceService.selectHtProductPriceById(priceId));
    }

    /**
     * 匹配产品价格
     */
    @PreAuthorize("@ss.hasPermi('ht:product:list')")
    @GetMapping("/matchPrice")
    public AjaxResult matchPrice(HtProductPrice htProductPrice) {
        HtProductPrice price = htProductPriceService.matchProductPrice(htProductPrice);
        return success(price);
    }

    /**
     * 新增产品价格
     */
    @PreAuthorize("@ss.hasPermi('ht:product:add')")
    @Log(title = "产品价格", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody HtProductPrice htProductPrice) {
        return toAjax(htProductPriceService.insertHtProductPrice(htProductPrice));
    }

    /**
     * 修改产品价格
     */
    @PreAuthorize("@ss.hasPermi('ht:product:edit')")
    @Log(title = "产品价格", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody HtProductPrice htProductPrice) {
        return toAjax(htProductPriceService.updateHtProductPrice(htProductPrice));
    }

    /**
     * 删除产品价格
     */
    @PreAuthorize("@ss.hasPermi('ht:product:remove')")
    @Log(title = "产品价格", businessType = BusinessType.DELETE)
    @DeleteMapping("/{priceIds}")
    public AjaxResult remove(@PathVariable Long[] priceIds) {
        return toAjax(htProductPriceService.deleteHtProductPriceByIds(priceIds));
    }
}
