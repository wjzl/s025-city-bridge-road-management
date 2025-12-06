package cn.zwz.bridge.serviceimpl;

import cn.zwz.bridge.mapper.CityBridgeMapper;
import cn.zwz.bridge.entity.CityBridge;
import cn.zwz.bridge.service.ICityBridgeService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * 城市桥梁 服务层接口实现
 * @author 郑为中
 */
@Slf4j
@Service
@Transactional
public class ICityBridgeServiceImpl extends ServiceImpl<CityBridgeMapper, CityBridge> implements ICityBridgeService {

    @Autowired
    private CityBridgeMapper cityBridgeMapper;
}