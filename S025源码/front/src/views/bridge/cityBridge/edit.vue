<template>
<div>
    <Card>
        <div slot="title">
            <div class="edit-head">
                <a @click="close" class="back-title">
                    <Icon type="ios-arrow-back" />返回
                </a>
                <div class="head-name">编辑</div>
                <span></span>
                <a @click="close" class="window-close">
                    <Icon type="ios-close" size="31" class="ivu-icon-ios-close" />
                </a>
            </div>
        </div>
        <Form ref="form" :model="form" :label-width="100" :rules="formValidate" label-position="left">
            <FormItem label="项目名称" prop="title">
                <Input v-model="form.title" type="textarea" :rows="2" show-word-limit maxlength="240" placeholder="请输入项目名称..." clearable style="width:570px" />
            </FormItem>
            <FormItem label="编号" prop="code">
                <Input v-model="form.code" clearable placeholder="请输入项目编号..." style="width:570px" />
            </FormItem>
            <FormItem label="类型" prop="type">
                <Select v-model="form.type" clearable placeholder="请选择项目类型..." style="width:570px">
                    <Option value="大型桥梁">大型桥梁</Option>
                    <Option value="一般桥梁">一般桥梁</Option>
                    <Option value="高速公路">高速公路</Option>
                    <Option value="一般公路">一般公路</Option>
                    <Option value="其他">其他</Option>
                </Select>
            </FormItem>
            <FormItem label="图片" prop="image">
                <upload-pic-input v-model="form.image" placeholder="请上传图片..." style="width:570px"></upload-pic-input>
            </FormItem>
            <FormItem label="屯位" prop="garrison">
                <Input v-model="form.garrison" clearable placeholder="请输入屯位..." style="width:570px" />
            </FormItem>
            <FormItem label="长度(KM)" prop="length">
                <Input v-model="form.length" clearable placeholder="请输入桥梁/道路长度..." style="width:570px" />
            </FormItem>
            <FormItem label="建设单位" prop="buildCompany">
                <Input v-model="form.buildCompany" clearable placeholder="请输入建设单位..." style="width:570px" />
            </FormItem>
            <FormItem label="造价(万)" prop="cost">
                <InputNumber v-model="form.cost" min="0" max="5000000" placeholder="请输入项目造价..." style="width:570px"></InputNumber>
            </FormItem>
            <FormItem label="建成时间" prop="buildTime">
                <DatePicker type="date" format="yyyy-MM-dd" @on-change="changeBuildTime" clearable :placeholder="form.buildTime" style="width:570px"></DatePicker>
            </FormItem>
            <FormItem label="养护单位" prop="maintainCompany">
                <Input v-model="form.maintainCompany" clearable placeholder="请输入养护单位..." style="width:570px" />
            </FormItem>
            <Form-item class="br">
                <Button @click="handleSubmit" :loading="submitLoading" type="primary">提交并保存</Button>
                <Button @click="handleReset">重置</Button>
                <Button type="dashed" @click="close">关闭</Button>
            </Form-item>
        </Form>
    </Card>
</div>
</template>

<script>
import {
    editCityBridge
} from "./api.js";
import uploadPicInput from "@/views/template/upload-pic-input";
export default {
    name: "edit",
    components: {
        uploadPicInput
    },
    props: {
        data: Object
    },
    data() {
        return {
            submitLoading: false, // 表单提交状态
            form: { // 添加或编辑表单对象初始化数据
                title: "",
                code: "",
                type: "",
                garrison: "",
                length: "",
                buildCompany: "",
                cost: 0,
                buildTime: "",
                maintainCompany: "",
            },
            // 表单验证规则
            formValidate: {}
        };
    },
    methods: {
        init() {
            this.handleReset();
            this.form = this.data;
        },
        changeBuildTime(e) {
            this.form.buildTime = e;
        },
        handleReset() {
            this.$refs.form.resetFields();
        },
        handleSubmit() {
            this.$refs.form.validate(valid => {
                if (valid) {
                    editCityBridge(this.form).then(res => {
                        this.submitLoading = false;
                        if (res.success) {
                            this.$Message.success("操作成功");
                            this.submited();
                        }
                    });
                }
            });
        },
        close() {
            this.$emit("close", true);
        },
        submited() {
            this.$emit("submited", true);
        }
    },
    mounted() {
        this.init();
    }
};
</script>

<style lang="less">
// 建议引入通用样式 具体路径自行修改 可删除下面样式代码
// @import "../../../styles/single-common.less";
.edit-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
    position: relative;

    .back-title {
        color: #515a6e;
        display: flex;
        align-items: center;
    }

    .head-name {
        display: inline-block;
        height: 20px;
        line-height: 20px;
        font-size: 16px;
        color: #17233d;
        font-weight: 500;
        overflow: hidden;
        text-overflow: ellipsis;
        white-space: nowrap;
    }

    .window-close {
        z-index: 1;
        font-size: 12px;
        position: absolute;
        right: 0px;
        top: -5px;
        overflow: hidden;
        cursor: pointer;

        .ivu-icon-ios-close {
            color: #999;
            transition: color .2s ease;
        }
    }

    .window-close .ivu-icon-ios-close:hover {
        color: #444;
    }
}
</style>
