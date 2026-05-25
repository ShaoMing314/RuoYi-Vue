package com.ruoyi.ht.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.ht.mapper.HtProductPriceMapper;
import com.ruoyi.ht.domain.HtProductPrice;
import com.ruoyi.ht.service.IHtProductPriceService;

/**
 * 产品价格Service业务层处理
 *
 * @author ruoyi
 * @date 2026-05-25
 */
@Service
public class HtProductPriceServiceImpl implements IHtProductPriceService {

    @Autowired
    private HtProductPriceMapper htProductPriceMapper;

    /**
     * 查询产品价格
     *
     * @param priceId 产品价格主键
     * @return 产品价格
     */
    @Override
    public HtProductPrice selectHtProductPriceById(Long priceId) {
        return htProductPriceMapper.selectHtProductPriceById(priceId);
    }

    /**
     * 查询产品价格列表
     *
     * @param htProductPrice 产品价格
     * @return 产品价格
     */
    @Override
    public List<HtProductPrice> selectHtProductPriceList(HtProductPrice htProductPrice) {
        return htProductPriceMapper.selectHtProductPriceList(htProductPrice);
    }

    /**
     * 新增产品价格
     *
     * @param htProductPrice 产品价格
     * @return 结果
     */
    @Override
    public int insertHtProductPrice(HtProductPrice htProductPrice) {
        htProductPrice.setCreateTime(DateUtils.getNowDate());
        return htProductPriceMapper.insertHtProductPrice(htProductPrice);
    }

    /**
     * 修改产品价格
     *
     * @param htProductPrice 产品价格
     * @return 结果
     */
    @Override
    public int updateHtProductPrice(HtProductPrice htProductPrice) {
        htProductPrice.setUpdateTime(DateUtils.getNowDate());
        return htProductPriceMapper.updateHtProductPrice(htProductPrice);
    }

    /**
     * 批量删除产品价格
     *
     * @param priceIds 需要删除的产品价格主键
     * @return 结果
     */
    @Override
    public int deleteHtProductPriceByIds(Long[] priceIds) {
        return htProductPriceMapper.deleteHtProductPriceByIds(priceIds);
    }

    /**
     * 删除产品价格信息
     *
     * @param priceId 产品价格主键
     * @return 结果
     */
    @Override
    public int deleteHtProductPriceById(Long priceId) {
        return htProductPriceMapper.deleteHtProductPriceById(priceId);
    }

    /**
     * 匹配产品价格
     *
     * @param htProductPrice 产品价格查询条件
     * @return 产品价格
     */
    @Override
    public HtProductPrice matchProductPrice(HtProductPrice htProductPrice) {
        return htProductPriceMapper.matchProductPrice(htProductPrice);
    }
}
