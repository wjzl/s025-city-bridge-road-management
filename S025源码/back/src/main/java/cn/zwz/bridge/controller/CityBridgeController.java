package cn.zwz.bridge.controller;

import cn.zwz.basics.utils.PageUtil;
import cn.zwz.basics.utils.ResultUtil;
import cn.zwz.basics.baseVo.PageVo;
import cn.zwz.basics.baseVo.Result;
import cn.zwz.data.utils.ZwzNullUtils;
import cn.zwz.bridge.entity.CityBridge;
import cn.zwz.bridge.service.ICityBridgeService;
import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * @author 郑为中
 * CSDN: Designer 小郑
 */
@Slf4j
@RestController
@Api(tags = "城市桥梁管理接口")
@RequestMapping("/zwz/cityBridge")
@Transactional
public class CityBridgeController {

    @Autowired
    private ICityBridgeService iCityBridgeService;

    @RequestMapping(value = "/getOne", method = RequestMethod.GET)
    @ApiOperation(value = "查询单条城市桥梁")
    public Result<CityBridge> get(@RequestParam String id){
        return new ResultUtil<CityBridge>().setData(iCityBridgeService.getById(id));
    }

    @RequestMapping(value = "/count", method = RequestMethod.GET)
    @ApiOperation(value = "查询全部城市桥梁个数")
    public Result<Long> getCount(){
        return new ResultUtil<Long>().setData(iCityBridgeService.count());
    }

    @RequestMapping(value = "/getAll", method = RequestMethod.GET)
    @ApiOperation(value = "查询全部城市桥梁")
    public Result<List<CityBridge>> getAll(){
        return new ResultUtil<List<CityBridge>>().setData(iCityBridgeService.list());
    }

    @RequestMapping(value = "/getByPage", method = RequestMethod.GET)
    @ApiOperation(value = "查询城市桥梁")
    public Result<IPage<CityBridge>> getByPage(@ModelAttribute CityBridge cityBridge ,@ModelAttribute PageVo page){
        QueryWrapper<CityBridge> qw = new QueryWrapper<>();
        if(!ZwzNullUtils.isNull(cityBridge.getTitle())) {
            qw.like("title",cityBridge.getTitle());
        }
        if(!ZwzNullUtils.isNull(cityBridge.getCode())) {
            qw.like("code",cityBridge.getCode());
        }
        if(!ZwzNullUtils.isNull(cityBridge.getType())) {
            qw.eq("type",cityBridge.getType());
        }
        if(!ZwzNullUtils.isNull(cityBridge.getBuildCompany())) {
            qw.like("build_company",cityBridge.getBuildCompany());
        }
        if(!ZwzNullUtils.isNull(cityBridge.getMaintainCompany())) {
            qw.like("maintain_company",cityBridge.getMaintainCompany());
        }
        IPage<CityBridge> data = iCityBridgeService.page(PageUtil.initMpPage(page),qw);
        return new ResultUtil<IPage<CityBridge>>().setData(data);
    }

    @RequestMapping(value = "/insertOrUpdate", method = RequestMethod.POST)
    @ApiOperation(value = "增改城市桥梁")
    public Result<CityBridge> saveOrUpdate(CityBridge cityBridge){
        if(iCityBridgeService.saveOrUpdate(cityBridge)){
            return new ResultUtil<CityBridge>().setData(cityBridge);
        }
        return ResultUtil.error();
    }

    @RequestMapping(value = "/insert", method = RequestMethod.POST)
    @ApiOperation(value = "新增城市桥梁")
    public Result<CityBridge> insert(CityBridge cityBridge){
        iCityBridgeService.saveOrUpdate(cityBridge);
        return new ResultUtil<CityBridge>().setData(cityBridge);
    }

    @RequestMapping(value = "/update", method = RequestMethod.POST)
    @ApiOperation(value = "编辑城市桥梁")
    public Result<CityBridge> update(CityBridge cityBridge){
        iCityBridgeService.saveOrUpdate(cityBridge);
        return new ResultUtil<CityBridge>().setData(cityBridge);
    }

    @RequestMapping(value = "/delByIds", method = RequestMethod.POST)
    @ApiOperation(value = "删除城市桥梁")
    public Result<Object> delByIds(@RequestParam String[] ids){
        for(String id : ids){
            iCityBridgeService.removeById(id);
        }
        return ResultUtil.success();
    }
}
