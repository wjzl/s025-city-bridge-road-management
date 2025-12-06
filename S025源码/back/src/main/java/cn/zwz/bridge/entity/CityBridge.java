package cn.zwz.bridge.entity;

import cn.zwz.basics.baseClass.ZwzBaseEntity;
import com.baomidou.mybatisplus.annotation.TableName;
import io.swagger.annotations.ApiModelProperty;
import io.swagger.annotations.ApiModel;
import lombok.Data;
import org.hibernate.annotations.DynamicInsert;
import org.hibernate.annotations.DynamicUpdate;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import java.math.BigDecimal;

/**
 * @author 郑为中
 * CSDN: Designer 小郑
 */
@Data
@Entity
@DynamicInsert
@DynamicUpdate
@Table(name = "a_city_bridge")
@TableName("a_city_bridge")
@ApiModel(value = "城市桥梁")
public class CityBridge extends ZwzBaseEntity {

    private static final long serialVersionUID = 1L;

    /**
     * 项目名称、编号、类型（大型桥梁、一般桥梁、高速公路、一般公路）、屯位、长度、建设单位、造价、建成时间、养护单位
     */

    @ApiModelProperty(value = "项目名称")
    private String title;

    @ApiModelProperty(value = "编号")
    private String code;

    @ApiModelProperty(value = "类型")
    private String type;

    @ApiModelProperty(value = "图片")
    private String image;

    @ApiModelProperty(value = "屯位")
    private String garrison;

    @ApiModelProperty(value = "长度")
    private String length;

    @ApiModelProperty(value = "建设单位")
    private String buildCompany;

    @ApiModelProperty(value = "造价")
    private BigDecimal cost;

    @ApiModelProperty(value = "建成时间")
    private String buildTime;

    @ApiModelProperty(value = "养护单位")
    private String maintainCompany;
}
