package com.controller;

import java.util.*;
import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.annotation.IgnoreAuth;
import com.entity.AnswerEntity;
import com.entity.QuestionEntity;
import com.service.AnswerService;
import com.service.QuestionService;
import com.utils.MPUtil;
import com.utils.PageUtils;
import com.utils.R;

/**
 * 回答控制器
 */
@RestController
@RequestMapping("/answer")
public class AnswerController {

    @Autowired
    private AnswerService answerService;

    @Autowired
    private QuestionService questionService;

    /**
     * 获取问题的所有回答
     */
    @IgnoreAuth
    @RequestMapping("/list/{questionId}")
    public R list(@PathVariable("questionId") Long questionId) {
        EntityWrapper<AnswerEntity> ew = new EntityWrapper<AnswerEntity>();
        ew.eq("question_id", questionId).eq("status", 1);
        // 被采纳的排最前，然后按点赞数排序
        ew.orderBy("is_accepted", false).orderBy("upvote_count", false).orderBy("addtime", true);
        List<AnswerEntity> list = answerService.selectList(ew);
        return R.ok().put("data", list);
    }

    /**
     * 详情
     */
    @IgnoreAuth
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id) {
        AnswerEntity entity = answerService.selectById(id);
        return R.ok().put("data", entity);
    }

    /**
     * 新增回答
     */
    @RequestMapping("/save")
    public R save(@RequestBody AnswerEntity entity, HttpServletRequest request) {
        entity.setAddtime(new Date());
        entity.setUpvoteCount(0);
        entity.setDownvoteCount(0);
        entity.setIsAccepted(0);
        entity.setStatus(1);
        answerService.insert(entity);

        // 更新问题的回答数
        QuestionEntity question = questionService.selectById(entity.getQuestionId());
        if (question != null) {
            question.setAnswerCount(question.getAnswerCount() + 1);
            questionService.updateById(question);
        }

        return R.ok().put("id", entity.getId());
    }

    /**
     * 修改回答
     */
    @RequestMapping("/update")
    public R update(@RequestBody AnswerEntity entity) {
        entity.setUpdatetime(new Date());
        answerService.updateById(entity);
        return R.ok();
    }

    /**
     * 删除回答
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids) {
        answerService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }

    /**
     * 点赞回答
     */
    @RequestMapping("/upvote/{id}")
    public R upvote(@PathVariable("id") Long id) {
        AnswerEntity entity = answerService.selectById(id);
        if (entity != null) {
            entity.setUpvoteCount(entity.getUpvoteCount() + 1);
            answerService.updateById(entity);
        }
        return R.ok().put("upvoteCount", entity.getUpvoteCount());
    }

    /**
     * 反对回答
     */
    @RequestMapping("/downvote/{id}")
    public R downvote(@PathVariable("id") Long id) {
        AnswerEntity entity = answerService.selectById(id);
        if (entity != null) {
            entity.setDownvoteCount(entity.getDownvoteCount() + 1);
            answerService.updateById(entity);
        }
        return R.ok().put("downvoteCount", entity.getDownvoteCount());
    }

    /**
     * 获取用户的所有回答
     */
    @RequestMapping("/myAnswers")
    public R myAnswers(@RequestParam Long userId, @RequestParam String userType) {
        EntityWrapper<AnswerEntity> ew = new EntityWrapper<AnswerEntity>();
        ew.eq("user_id", userId).eq("user_type", userType).orderBy("addtime", false);
        List<AnswerEntity> list = answerService.selectList(ew);
        return R.ok().put("data", list);
    }
}
