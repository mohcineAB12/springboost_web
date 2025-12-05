package com.service;

import com.baomidou.mybatisplus.service.IService;
import com.entity.UserFollowEntity;
import com.utils.PageUtils;
import java.util.Map;

/**
 * 用户关注 服务接口
 */
public interface UserFollowService extends IService<UserFollowEntity> {
    PageUtils queryPage(Map<String, Object> params);
}
