package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;
import com.dao.AnswerDao;
import com.entity.AnswerEntity;
import com.service.AnswerService;

/**
 * 回答 服务实现类
 */
@Service("answerService")
public class AnswerServiceImpl extends ServiceImpl<AnswerDao, AnswerEntity> implements AnswerService {

    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<AnswerEntity> page = this.selectPage(
                new Query<AnswerEntity>(params).getPage(),
                new EntityWrapper<AnswerEntity>());
        return new PageUtils(page);
    }
}
