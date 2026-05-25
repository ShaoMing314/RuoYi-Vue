package com.ruoyi.ht.service;

import java.util.List;
import com.ruoyi.ht.domain.HtProductPrice;

/**
 * 产品价格Service接口
 *
 * @author ruoyi
 * @date 2026-05-25
 */
public interface IHtProductPriceService {

    /**
     * 查询产品价格
     *
     * @param priceId 产品价格主键
     * @return 产品价格
     */
    public HtProductPrice selectHtProductPriceById(Long priceId);

    /**
     * 查询产品价格列表
     *
     * @param htProductPrice 产品价格
     * @return 产品价格集合
     */
    public List<HtProductPrice> selectHtProductPriceList(HtProductPrice htProductPrice);

    /**
     * 新增产品价格
     *
     * @param htProductPrice 产品价格
     * @return 结果
     */
    public int insertHtProductPrice(HtProductPrice htProductPrice);

    /**
     * 修改产品价格
     *
     * @param htProductPrice 产品价格
     * @return 结果
     */
    public int updateHtProductPrice(HtProductPrice htProductPrice);

    /**
     * 批量删除产品价格
     *
     * @param priceIds 需要删除的产品价格主键集合
     * @return 结果
     */
    public int deleteHtProductPriceByIds(Long[] priceIds);

    /**
     * 删除产品价格信息
     *
     * @param priceId 产品价格主键
     * @return 结果
     */
    public int deleteHtProductPriceById(Long priceId);

    /**
     * 匹配产品价格
     *
     * @param htProductPrice 产品价格查询条件
     * @return 产品价格
     */
    public HtProductPrice matchProductPrice(HtProductPrice htProductPrice);
}
