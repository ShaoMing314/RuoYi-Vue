<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="订单编号" prop="orderNo">
        <el-input
          v-model="queryParams.orderNo"
          placeholder="请输入订单编号"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="客户名称" prop="customerName">
        <el-input
          v-model="queryParams.customerName"
          placeholder="请输入客户名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="订单状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择订单状态" clearable>
          <el-option
            v-for="dict in dict.type.ht_order_status"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['ht:saleOrder:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="el-icon-edit"
          size="mini"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['ht:saleOrder:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-close"
          size="mini"
          :disabled="single"
          @click="handleCancel"
          v-hasPermi="['ht:saleOrder:edit']"
        >取消</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="el-icon-delete"
          size="mini"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['ht:saleOrder:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['ht:saleOrder:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="saleOrderList" @selection-change="handleSelectionChange" @expand-change="handleExpandChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column type="expand">
        <template slot-scope="props">
          <el-table :data="props.row.orderItemList" border style="margin-top: 10px">
            <el-table-column label="子项类型" prop="itemType" width="120" />
            <el-table-column label="产品类型" prop="productType" width="120" />
            <el-table-column label="产品型号" prop="model" width="150" />
            <el-table-column label="单价" prop="price" width="100" />
            <el-table-column label="数量" prop="quantity" width="80" />
            <el-table-column label="小计" prop="totalPrice" width="100" />
            <el-table-column label="安装位置" prop="location" width="120" />
            <el-table-column label="备注" prop="remark" :show-overflow-tooltip="true" />
          </el-table>
        </template>
      </el-table-column>
      <el-table-column label="订单编号" align="center" prop="orderNo" width="180" />
      <el-table-column label="客户名称" align="center" prop="customerName" />
      <el-table-column label="联系电话" align="center" prop="customerPhone" />
      <el-table-column label="安装地址" align="center" prop="address" :show-overflow-tooltip="true" />
      <el-table-column label="合计金额" align="center" prop="totalAmount" width="120" />
      <el-table-column label="订单状态" align="center" prop="status" width="100">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.ht_order_status" :value="scope.row.status"/>
        </template>
      </el-table-column>
      <el-table-column label="创建时间" align="center" prop="createTime" width="160">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.createTime) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="280">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['ht:saleOrder:edit']"
            :disabled="scope.row.status === '已完成' || scope.row.status === '已取消'"
          >修改</el-button>
          <el-button
            v-if="scope.row.status === '待确认' || scope.row.status === '已确认'"
            size="mini"
            type="text"
            icon="el-icon-close"
            @click="handleCancel(scope.row)"
            v-hasPermi="['ht:saleOrder:edit']"
          >取消</el-button>
          <el-dropdown v-if="scope.row.status !== '已完成' && scope.row.status !== '已取消'" @command="handleChangeStatus(scope.row, $event)">
            <el-button size="mini" type="text">
              变更状态<i class="el-icon-arrow-down el-icon--right"></i>
            </el-button>
            <el-dropdown-menu slot="dropdown">
              <el-dropdown-item v-if="scope.row.status === '待确认'" command="已确认">确认</el-dropdown-item>
              <el-dropdown-item v-if="scope.row.status === '已确认'" command="生产中">开始生产</el-dropdown-item>
              <el-dropdown-item v-if="scope.row.status === '生产中'" command="待安装">生产完成</el-dropdown-item>
              <el-dropdown-item v-if="scope.row.status === '待安装'" command="已完成">安装完成</el-dropdown-item>
            </el-dropdown-menu>
          </el-dropdown>
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-form-item label="客户名称" prop="customerId">
          <el-select
            v-model="form.customerId"
            filterable
            remote
            placeholder="请输入客户名称搜索"
            :remote-method="getCustomerList"
            :loading="customerLoading"
            @change="handleCustomerChange"
            @focus="getCustomerList('')"
          >
            <el-option
              v-for="item in customerOptions"
              :key="item.customerId"
              :label="item.customerName"
              :value="item.customerId"
            >
              <span style="float: left">{{ item.customerName }}</span>
              <span style="float: right; color: #8492a6; font-size: 13px">{{ item.customerPhone }}</span>
            </el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="联系电话" prop="customerPhone">
          <el-input v-model="form.customerPhone" placeholder="请输入联系电话" />
        </el-form-item>
        <el-form-item label="安装地址" prop="address">
          <el-input v-model="form.address" placeholder="请输入安装地址" />
        </el-form-item>
        <el-form-item label="订单明细">
          <el-table :data="form.orderItemList" border>
            <el-table-column label="子项类型" width="120">
              <template slot-scope="scope">
                <el-select v-model="scope.row.itemType" size="mini" @change="handleItemTypeChange(scope.row)">
                  <el-option label="产品订单" value="产品订单" />
                  <el-option label="其他订单" value="其他订单" />
                </el-select>
              </template>
            </el-table-column>
            <el-table-column label="产品类型" width="120">
              <template slot-scope="scope">
                <el-select v-model="scope.row.productType" size="mini" placeholder="请选择" @change="handleProductTypeChange(scope.row)" v-if="scope.row.itemType === '产品订单'">
                  <el-option
                    v-for="dict in dict.type.ht_product_type"
                    :key="dict.value"
                    :label="dict.label"
                    :value="dict.value"
                  />
                </el-select>
              </template>
            </el-table-column>
            <el-table-column label="产品型号" width="150">
              <template slot-scope="scope">
                <el-input v-model="scope.row.model" size="mini" placeholder="请输入" v-if="scope.row.itemType === '产品订单'" @blur="handleModelChange(scope.row)" />
              </template>
            </el-table-column>
            <el-table-column label="计价方式" width="100">
              <template slot-scope="scope">
                <el-select v-model="scope.row.priceUnit" size="mini" placeholder="请选择" v-if="scope.row.itemType === '产品订单'">
                  <el-option
                    v-for="dict in dict.type.ht_price_unit"
                    :key="dict.value"
                    :label="dict.label"
                    :value="dict.value"
                  />
                </el-select>
              </template>
            </el-table-column>
            <el-table-column label="单价" width="100">
              <template slot-scope="scope">
                <el-input v-model="scope.row.price" size="mini" placeholder="请输入" @change="calculateItemTotal(scope.row)" />
              </template>
            </el-table-column>
            <el-table-column label="数量" width="80">
              <template slot-scope="scope">
                <el-input v-model="scope.row.quantity" size="mini" placeholder="请输入" @change="calculateItemTotal(scope.row)" />
              </template>
            </el-table-column>
            <el-table-column label="宽(mm)" width="100">
              <template slot-scope="scope">
                <el-input v-model="scope.row.width" size="mini" placeholder="请输入" v-if="scope.row.itemType === '产品订单'" />
              </template>
            </el-table-column>
            <el-table-column label="高(mm)" width="100">
              <template slot-scope="scope">
                <el-input v-model="scope.row.height" size="mini" placeholder="请输入" v-if="scope.row.itemType === '产品订单'" />
              </template>
            </el-table-column>
            <el-table-column label="小计" width="100">
              <template slot-scope="scope">
                {{ scope.row.totalPrice }}
              </template>
            </el-table-column>
            <el-table-column label="安装位置" width="120">
              <template slot-scope="scope">
                <el-input v-model="scope.row.location" size="mini" placeholder="请输入" />
              </template>
            </el-table-column>
            <el-table-column label="备注">
              <template slot-scope="scope">
                <el-input v-model="scope.row.remark" size="mini" placeholder="请输入" />
              </template>
            </el-table-column>
            <el-table-column label="操作" width="80">
              <template slot-scope="scope">
                <el-button size="mini" type="text" icon="el-icon-delete" @click="removeOrderItem(scope.$index)">删除</el-button>
              </template>
            </el-table-column>
          </el-table>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" size="mini" icon="el-icon-plus" @click="addOrderItem">添加订单明细</el-button>
          <span style="margin-left: 20px; font-weight: bold;">合计金额: {{ totalAmount }}</span>
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" type="textarea" placeholder="请输入备注" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listSaleOrder, getSaleOrder, delSaleOrder, addSaleOrder, updateSaleOrder, cancelSaleOrder, changeSaleOrderStatus } from "@/api/ht/saleOrder"
import { matchProductPrice } from "@/api/ht/product"
import { selectCustomer } from "@/api/ht/customer"

export default {
  name: "SaleOrder",
  dicts: ['ht_order_status', 'ht_product_type', 'ht_price_unit'],
  data() {
    return {
      loading: true,
      customerLoading: false,
      customerOptions: [],
      ids: [],
      single: true,
      multiple: true,
      showSearch: true,
      total: 0,
      saleOrderList: [],
      title: "",
      open: false,
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        orderNo: null,
        customerName: null,
        status: null
      },
      form: {},
      rules: {
        customerName: [
          { required: true, message: "客户名称不能为空", trigger: "change" }
        ]
      }
    }
  },
  computed: {
    totalAmount() {
      let total = 0
      if (this.form.orderItemList) {
        for (let item of this.form.orderItemList) {
          total += Number(item.totalPrice || 0)
        }
      }
      return total.toFixed(2)
    }
  },
  created() {
    this.getList()
  },
  methods: {
    getCustomerList(query) {
      this.customerLoading = true
      return selectCustomer({ customerName: query }).then(response => {
        this.customerOptions = response.data || []
        this.customerLoading = false
      }).catch(() => {
        this.customerLoading = false
      })
    },
    handleCustomerChange(customerId) {
      const customer = this.customerOptions.find(item => item.customerId === customerId)
      if (customer) {
        this.form.customerName = customer.customerName
        this.form.customerPhone = customer.customerPhone
        this.form.address = customer.customerAddress
      }
    },
    getList() {
      this.loading = true
      listSaleOrder(this.queryParams).then(response => {
        this.saleOrderList = response.rows
        this.total = response.total
        this.loading = false
      })
    },
    handleExpandChange(row, expandedRows) {
      if (expandedRows.includes(row)) {
        getSaleOrder(row.saleOrderId).then(response => {
          row.orderItemList = response.data.orderItemList || []
        })
      }
    },
    cancel() {
      this.open = false
      this.reset()
    },
    reset() {
      this.form = {
        saleOrderId: null,
        orderNo: null,
        customerId: null,
        customerName: null,
        customerPhone: null,
        address: null,
        totalAmount: null,
        status: null,
        remark: null,
        orderItemList: []
      }
      this.resetForm("form")
    },
    handleQuery() {
      this.queryParams.pageNum = 1
      this.getList()
    },
    resetQuery() {
      this.resetForm("queryForm")
      this.handleQuery()
    },
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.saleOrderId)
      this.single = selection.length !== 1
      this.multiple = !selection.length
    },
    handleAdd() {
      this.reset()
      this.getCustomerList('')
      this.open = true
      this.title = "添加销售订单"
    },
    handleUpdate(row) {
      this.reset()
      const saleOrderId = row.saleOrderId || this.ids
      Promise.all([
        getSaleOrder(saleOrderId),
        this.getCustomerList('')
      ]).then(([orderResponse]) => {
        this.form = orderResponse.data
        this.open = true
        this.title = "修改销售订单"
      })
    },
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (!this.form.orderItemList || this.form.orderItemList.length === 0) {
            this.$modal.msgError("请至少添加一个订单明细")
            return
          }
          this.form.totalAmount = this.totalAmount
          if (this.form.saleOrderId != null) {
            updateSaleOrder(this.form).then(response => {
              this.$modal.msgSuccess("修改成功")
              this.open = false
              this.getList()
            })
          } else {
            addSaleOrder(this.form).then(response => {
              this.$modal.msgSuccess("新增成功")
              this.open = false
              this.getList()
            })
          }
        }
      })
    },
    handleCancel(row) {
      const saleOrderId = row.saleOrderId || this.ids
      this.$modal.confirm('是否确认取消订单编号为"' + row.orderNo + '"的订单？').then(function() {
        return cancelSaleOrder(saleOrderId)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("取消成功")
      }).catch(() => {})
    },
    handleChangeStatus(row, status) {
      this.$modal.confirm('是否确认将订单状态变更为"' + status + '"？').then(function() {
        return changeSaleOrderStatus({ saleOrderId: row.saleOrderId, status: status })
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("变更成功")
      }).catch(() => {})
    },
    handleDelete(row) {
      const saleOrderIds = row.saleOrderId || this.ids
      this.$modal.confirm('是否确认删除订单编号为"' + saleOrderIds + '"的数据项？').then(function() {
        return delSaleOrder(saleOrderIds)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("删除成功")
      }).catch(() => {})
    },
    handleExport() {
      this.download('ht/saleOrder/export', {
        ...this.queryParams
      }, `saleOrder_${new Date().getTime()}.xlsx`)
    },
    addOrderItem() {
      if (!this.form.orderItemList) {
        this.form.orderItemList = []
      }
      this.form.orderItemList.push({
        itemType: '产品订单',
        productType: null,
        model: null,
        priceUnit: null,
        price: null,
        quantity: 1,
        totalPrice: null,
        location: null,
        width: null,
        height: null,
        wallThickness: null,
        remark: null
      })
    },
    removeOrderItem(index) {
      this.form.orderItemList.splice(index, 1)
    },
    handleItemTypeChange(row) {
      if (row.itemType === '其他订单') {
        row.productType = null
        row.model = null
        row.priceUnit = null
        row.width = null
        row.height = null
        row.wallThickness = null
      }
    },
    handleProductTypeChange(row) {
      row.model = null
      row.priceUnit = null
      row.price = null
      if (row.productType === '移门') {
        row.priceUnit = '按平方'
      } else if (row.productType === '平开门') {
        row.priceUnit = '按套'
      } else if (row.productType === '淋浴房') {
        row.priceUnit = '按平方'
      }
    },
    handleModelChange(row) {
      if (row.model && row.productType) {
        matchProductPrice({
          productType: row.productType,
          model: row.model
        }).then(response => {
          if (response.data) {
            row.priceUnit = response.data.priceUnit
            row.price = response.data.unitPrice
            this.calculateItemTotal(row)
          }
        })
      }
    },
    calculateItemTotal(row) {
      let total = 0
      if (row.priceUnit === '按平方' && row.width && row.height) {
        const area = (Number(row.width) * Number(row.height)) / 1000000
        total = area * Number(row.price) * Number(row.quantity || 1)
      } else if (row.priceUnit === '按套') {
        total = Number(row.price) * Number(row.quantity || 1)
      } else if (row.itemType === '其他订单') {
        total = Number(row.price)
      }
      row.totalPrice = total.toFixed(2)
    }
  }
}
</script>
