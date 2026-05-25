package com.ruoyi.ht.domain;

import java.math.BigDecimal;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 产品价格对象 ht_product_price
 *
 * @author ruoyi
 * @date 2026-05-25
 */
public class HtProductPrice extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /** 价格ID */
    private Long priceId;

    /** 产品类型（移门/平开门/淋浴房） */
    @Excel(name = "产品类型")
    private String productType;

    /** 客户ID，为空则为默认价格 */
    private Long customerId;

    /** 客户名称 */
    private String customerName;

    /** 产品型号 */
    @Excel(name = "产品型号")
    private String model;

    /** 计价方式（按平方/按套） */
    @Excel(name = "计价方式")
    private String priceUnit;

    /** 单价 */
    @Excel(name = "单价")
    private BigDecimal unitPrice;

    /** 删除标志 */
    private String delFlag;

    public void setPriceId(Long priceId) {
        this.priceId = priceId;
    }

    public Long getPriceId() {
        return priceId;
    }

    public void setProductType(String productType) {
        this.productType = productType;
    }

    public String getProductType() {
        return productType;
    }

    public void setCustomerId(Long customerId) {
        this.customerId = customerId;
    }

    public Long getCustomerId() {
        return customerId;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }

    public String getCustomerName() {
        return customerName;
    }

    public void setModel(String model) {
        this.model = model;
    }

    public String getModel() {
        return model;
    }

    public void setPriceUnit(String priceUnit) {
        this.priceUnit = priceUnit;
    }

    public String getPriceUnit() {
        return priceUnit;
    }

    public void setUnitPrice(BigDecimal unitPrice) {
        this.unitPrice = unitPrice;
    }

    public BigDecimal getUnitPrice() {
        return unitPrice;
    }

    public void setDelFlag(String delFlag) {
        this.delFlag = delFlag;
    }

    public String getDelFlag() {
        return delFlag;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("priceId", getPriceId())
                .append("productType", getProductType())
                .append("customerId", getCustomerId())
                .append("model", getModel())
                .append("priceUnit", getPriceUnit())
                .append("unitPrice", getUnitPrice())
                .append("createBy", getCreateBy())
                .append("createTime", getCreateTime())
                .append("updateBy", getUpdateBy())
                .append("updateTime", getUpdateTime())
                .append("remark", getRemark())
                .append("delFlag", getDelFlag())
                .toString();
    }
}
