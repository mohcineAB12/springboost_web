package com.controller;

import java.util.*;
import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.annotation.IgnoreAuth;
import com.entity.QuestionEntity;
import com.entity.AnswerEntity;
import com.service.QuestionService;
import com.service.AnswerService;
import com.utils.MPUtil;
import com.utils.PageUtils;
import com.utils.R;

/**
 * 问答控制器
 * StackOverflow式问答系统
 */
@RestController
@RequestMapping("/question")
public class QuestionController {

    @Autowired
    private QuestionService questionService;

    @Autowired
    private AnswerService answerService;

    /**
     * 分页列表
     */
    @IgnoreAuth
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, QuestionEntity entity) {
        EntityWrapper<QuestionEntity> ew = new EntityWrapper<QuestionEntity>();
        PageUtils page = questionService.queryPage(params,
                MPUtil.sort(MPUtil.between(MPUtil.allLike(ew, entity), params), params));
        return R.ok().put("data", page);
    }

    /**
     * 获取问题列表(按最新/热门/未解决)
     */
    @IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam(defaultValue = "latest") String sort,
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "10") Integer limit) {
        EntityWrapper<QuestionEntity> ew = new EntityWrapper<QuestionEntity>();
        ew.eq("status", 1);

        if ("hot".equals(sort)) {
            ew.orderBy("view_count", false);
        } else if ("unsolved".equals(sort)) {
            ew.eq("is_solved", 0).orderBy("addtime", false);
        } else {
            ew.orderBy("addtime", false);
        }

        List<QuestionEntity> list = questionService.selectList(ew);
        return R.ok().put("data", list);
    }

    /**
     * 详情(同时增加浏览次数)
     */
    @IgnoreAuth
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id) {
        QuestionEntity entity = questionService.selectById(id);
        if (entity != null) {
            // 增加浏览次数
            entity.setViewCount(entity.getViewCount() + 1);
            questionService.updateById(entity);
        }
        return R.ok().put("data", entity);
    }

    /**
     * 新增问题
     */
    @RequestMapping("/save")
    public R save(@RequestBody QuestionEntity entity, HttpServletRequest request) {
        entity.setAddtime(new Date());
        entity.setViewCount(0);
        entity.setAnswerCount(0);
        entity.setIsSolved(0);
        entity.setStatus(1);
        if (entity.getBountyPoints() == null) {
            entity.setBountyPoints(0);
        }
        questionService.insert(entity);
        return R.ok().put("id", entity.getId());
    }

    /**
     * 修改问题
     */
    @RequestMapping("/update")
    public R update(@RequestBody QuestionEntity entity) {
        entity.setUpdatetime(new Date());
        questionService.updateById(entity);
        return R.ok();
    }

    /**
     * 删除问题
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids) {
        questionService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }

    /**
     * 采纳答案
     */
    @RequestMapping("/accept/{questionId}/{answerId}")
    public R acceptAnswer(@PathVariable("questionId") Long questionId,
            @PathVariable("answerId") Long answerId,
            HttpServletRequest request) {
        QuestionEntity question = questionService.selectById(questionId);
        if (question == null) {
            return R.error("问题不存在");
        }

        // 更新问题状态
        question.setIsSolved(1);
        question.setAcceptedAnswerId(answerId);
        question.setUpdatetime(new Date());
        questionService.updateById(question);

        // 更新答案状态
        AnswerEntity answer = answerService.selectById(answerId);
        if (answer != null) {
            answer.setIsAccepted(1);
            answer.setUpdatetime(new Date());
            answerService.updateById(answer);
        }

        return R.ok().put("message", "已采纳该回答");
    }

    /**
     * 按标签搜索问题
     */
    @IgnoreAuth
    @RequestMapping("/searchByTag")
    public R searchByTag(@RequestParam String tag) {
        EntityWrapper<QuestionEntity> ew = new EntityWrapper<QuestionEntity>();
        ew.eq("status", 1).like("tags", tag).orderBy("addtime", false);
        List<QuestionEntity> list = questionService.selectList(ew);
        return R.ok().put("data", list);
    }
}
