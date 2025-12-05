package com.controller;

import java.util.*;
import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.entity.UserFollowEntity;
import com.service.UserFollowService;
import com.utils.PageUtils;
import com.utils.R;

/**
 * 用户关注控制器
 * 关注/取关/粉丝列表
 */
@RestController
@RequestMapping("/userfollow")
public class UserFollowController {

    @Autowired
    private UserFollowService userFollowService;

    /**
     * 关注用户
     */
    @RequestMapping("/follow")
    public R follow(@RequestBody UserFollowEntity entity) {
        // 检查是否已关注
        EntityWrapper<UserFollowEntity> ew = new EntityWrapper<UserFollowEntity>();
        ew.eq("follower_id", entity.getFollowerId())
                .eq("follower_type", entity.getFollowerType())
                .eq("followed_id", entity.getFollowedId())
                .eq("followed_type", entity.getFollowedType());
        UserFollowEntity existing = userFollowService.selectOne(ew);

        if (existing != null) {
            return R.error("已经关注过了");
        }

        entity.setAddtime(new Date());
        userFollowService.insert(entity);
        return R.ok().put("message", "关注成功");
    }

    /**
     * 取消关注
     */
    @RequestMapping("/unfollow")
    public R unfollow(@RequestBody UserFollowEntity entity) {
        EntityWrapper<UserFollowEntity> ew = new EntityWrapper<UserFollowEntity>();
        ew.eq("follower_id", entity.getFollowerId())
                .eq("follower_type", entity.getFollowerType())
                .eq("followed_id", entity.getFollowedId())
                .eq("followed_type", entity.getFollowedType());
        userFollowService.delete(ew);
        return R.ok().put("message", "已取消关注");
    }

    /**
     * 检查是否已关注
     */
    @RequestMapping("/check")
    public R checkFollow(@RequestParam Long followerId, @RequestParam String followerType,
            @RequestParam Long followedId, @RequestParam String followedType) {
        EntityWrapper<UserFollowEntity> ew = new EntityWrapper<UserFollowEntity>();
        ew.eq("follower_id", followerId)
                .eq("follower_type", followerType)
                .eq("followed_id", followedId)
                .eq("followed_type", followedType);
        UserFollowEntity existing = userFollowService.selectOne(ew);
        return R.ok().put("data", existing != null);
    }

    /**
     * 获取关注列表(我关注的人)
     */
    @RequestMapping("/following")
    public R getFollowing(@RequestParam Long userId, @RequestParam String userType) {
        EntityWrapper<UserFollowEntity> ew = new EntityWrapper<UserFollowEntity>();
        ew.eq("follower_id", userId).eq("follower_type", userType).orderBy("addtime", false);
        List<UserFollowEntity> list = userFollowService.selectList(ew);
        return R.ok().put("data", list);
    }

    /**
     * 获取粉丝列表(关注我的人)
     */
    @RequestMapping("/followers")
    public R getFollowers(@RequestParam Long userId, @RequestParam String userType) {
        EntityWrapper<UserFollowEntity> ew = new EntityWrapper<UserFollowEntity>();
        ew.eq("followed_id", userId).eq("followed_type", userType).orderBy("addtime", false);
        List<UserFollowEntity> list = userFollowService.selectList(ew);
        return R.ok().put("data", list);
    }

    /**
     * 获取关注数和粉丝数
     */
    @RequestMapping("/count")
    public R getCount(@RequestParam Long userId, @RequestParam String userType) {
        // 关注数
        EntityWrapper<UserFollowEntity> ewFollowing = new EntityWrapper<UserFollowEntity>();
        ewFollowing.eq("follower_id", userId).eq("follower_type", userType);
        int followingCount = userFollowService.selectCount(ewFollowing);

        // 粉丝数
        EntityWrapper<UserFollowEntity> ewFollowers = new EntityWrapper<UserFollowEntity>();
        ewFollowers.eq("followed_id", userId).eq("followed_type", userType);
        int followerCount = userFollowService.selectCount(ewFollowers);

        Map<String, Integer> data = new HashMap<>();
        data.put("followingCount", followingCount);
        data.put("followerCount", followerCount);

        return R.ok().put("data", data);
    }
}
