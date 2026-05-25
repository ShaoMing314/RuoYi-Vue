package com.ruoyi.ht.domain;

import java.math.BigDecimal;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 订单子项对象 ht_order_item
 *
 * @author ruoyi
 * @date 2026-05-25
 */
public class HtOrderItem extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /** 子项ID */
    private Long itemId;

    /** 订单编号 */
    @Excel(name = "订单编号")
    private String orderNo;

    /** 子项类型（产品订单/其他订单） */
    @Excel(name = "子项类型")
    private String itemType;

    /** 产品类型 */
    @Excel(name = "产品类型")
    private String productType;

    /** 产品型号 */
    @Excel(name = "产品型号")
    private String model;

    /** 计价方式 */
    @Excel(name = "计价方式")
    private String priceUnit;

    /** 单价 */
    @Excel(name = "单价")
    private BigDecimal price;

    /** 数量 */
    @Excel(name = "数量")
    private Integer quantity;

    /** 小计 */
    @Excel(name = "小计")
    private BigDecimal totalPrice;

    /** 安装位置 */
    @Excel(name = "安装位置")
    private String location;

    /** 宽度（mm） */
    @Excel(name = "宽度")
    private String width;

    /** 高度（mm） */
    @Excel(name = "高度")
    private String height;

    /** 墙厚（mm） */
    @Excel(name = "墙厚")
    private String wallThickness;

    /** 移门轨道类型 */
    @Excel(name = "移门轨道类型")
    private String ymTrackType;

    /** 移门扇数 */
    @Excel(name = "移门扇数")
    private String ymPanelCount;

    /** 移门颜色 */
    @Excel(name = "移门颜色")
    private String ymColor;

    /** 移门玻璃类型 */
    @Excel(name = "移门玻璃类型")
    private String ymGlassType;

    /** 平开门包套类型 */
    @Excel(name = "平开门包套类型")
    private String pkmCoverType;

    /** 平开门颜色 */
    @Excel(name = "平开门颜色")
    private String pkmColor;

    /** 平开门玻璃类型 */
    @Excel(name = "平开门玻璃类型")
    private String pkmGlassType;

    /** 淋浴房形状 */
    @Excel(name = "淋浴房形状")
    private String lyShape;

    /** 淋浴房颜色 */
    @Excel(name = "淋浴房颜色")
    private String lyColor;

    /** 淋浴房玻璃类型 */
    @Excel(name = "淋浴房玻璃类型")
    private String lyGlassType;

    /** 删除标志 */
    private String delFlag;

    public void setItemId(Long itemId) {
        this.itemId = itemId;
    }

    public Long getItemId() {
        return itemId;
    }

    public void setOrderNo(String orderNo) {
        this.orderNo = orderNo;
    }

    public String getOrderNo() {
        return orderNo;
    }

    public void setItemType(String itemType) {
        this.itemType = itemType;
    }

    public String getItemType() {
        return itemType;
    }

    public void setProductType(String productType) {
        this.productType = productType;
    }

    public String getProductType() {
        return productType;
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

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public void setTotalPrice(BigDecimal totalPrice) {
        this.totalPrice = totalPrice;
    }

    public BigDecimal getTotalPrice() {
        return totalPrice;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public String getLocation() {
        return location;
    }

    public void setWidth(String width) {
        this.width = width;
    }

    public String getWidth() {
        return width;
    }

    public void setHeight(String height) {
        this.height = height;
    }

    public String getHeight() {
        return height;
    }

    public void setWallThickness(String wallThickness) {
        this.wallThickness = wallThickness;
    }

    public String getWallThickness() {
        return wallThickness;
    }

    public void setYmTrackType(String ymTrackType) {
        this.ymTrackType = ymTrackType;
    }

    public String getYmTrackType() {
        return ymTrackType;
    }

    public void setYmPanelCount(String ymPanelCount) {
        this.ymPanelCount = ymPanelCount;
    }

    public String getYmPanelCount() {
        return ymPanelCount;
    }

    public void setYmColor(String ymColor) {
        this.ymColor = ymColor;
    }

    public String getYmColor() {
        return ymColor;
    }

    public void setYmGlassType(String ymGlassType) {
        this.ymGlassType = ymGlassType;
    }

    public String getYmGlassType() {
        return ymGlassType;
    }

    public void setPkmCoverType(String pkmCoverType) {
        this.pkmCoverType = pkmCoverType;
    }

    public String getPkmCoverType() {
        return pkmCoverType;
    }

    public void setPkmColor(String pkmColor) {
        this.pkmColor = pkmColor;
    }

    public String getPkmColor() {
        return pkmColor;
    }

    public void setPkmGlassType(String pkmGlassType) {
        this.pkmGlassType = pkmGlassType;
    }

    public String getPkmGlassType() {
        return pkmGlassType;
    }

    public void setLyShape(String lyShape) {
        this.lyShape = lyShape;
    }

    public String getLyShape() {
        return lyShape;
    }

    public void setLyColor(String lyColor) {
        this.lyColor = lyColor;
    }

    public String getLyColor() {
        return lyColor;
    }

    public void setLyGlassType(String lyGlassType) {
        this.lyGlassType = lyGlassType;
    }

    public String getLyGlassType() {
        return lyGlassType;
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
                .append("itemId", getItemId())
                .append("orderNo", getOrderNo())
                .append("itemType", getItemType())
                .append("productType", getProductType())
                .append("model", getModel())
                .append("priceUnit", getPriceUnit())
                .append("price", getPrice())
                .append("quantity", getQuantity())
                .append("totalPrice", getTotalPrice())
                .append("location", getLocation())
                .append("width", getWidth())
                .append("height", getHeight())
                .append("wallThickness", getWallThickness())
                .append("ymTrackType", getYmTrackType())
                .append("ymPanelCount", getYmPanelCount())
                .append("ymColor", getYmColor())
                .append("ymGlassType", getYmGlassType())
                .append("pkmCoverType", getPkmCoverType())
                .append("pkmColor", getPkmColor())
                .append("pkmGlassType", getPkmGlassType())
                .append("lyShape", getLyShape())
                .append("lyColor", getLyColor())
                .append("lyGlassType", getLyGlassType())
                .append("createBy", getCreateBy())
                .append("createTime", getCreateTime())
                .append("updateBy", getUpdateBy())
                .append("updateTime", getUpdateTime())
                .append("remark", getRemark())
                .append("delFlag", getDelFlag())
                .toString();
    }
}
