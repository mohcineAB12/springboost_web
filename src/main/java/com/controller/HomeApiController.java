package com.controller;

import java.text.SimpleDateFormat;
import java.util.*;
import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.annotation.IgnoreAuth;

import com.entity.BozhuwenzhangEntity;
import com.entity.BozhuEntity;
import com.entity.YonghuEntity;
import com.entity.NewsEntity;
import com.entity.WenzhangfenleiEntity;

import com.service.BozhuwenzhangService;
import com.service.BozhuService;
import com.service.YonghuService;
import com.service.NewsService;
import com.service.WenzhangfenleiService;
import com.service.DiscussbozhuwenzhangService;

import com.utils.R;

/**
 * 首页聚合接口
 * 为前端首页提供统计数据、热门内容等
 */
@RestController
@RequestMapping("/api/home")
public class HomeApiController {

    @Autowired
    private BozhuwenzhangService bozhuwenzhangService;

    @Autowired
    private BozhuService bozhuService;

    @Autowired
    private YonghuService yonghuService;

    @Autowired
    private NewsService newsService;

    @Autowired
    private WenzhangfenleiService wenzhangfenleiService;

    @Autowired
    private DiscussbozhuwenzhangService discussService;

    /**
     * 首页统计数据
     * GET /api/home/stat
     */
    @IgnoreAuth
    @GetMapping("/stat")
    public R stat() {
        Map<String, Object> result = new HashMap<>();

        // 文章总数
        int articleCount = bozhuwenzhangService.selectCount(new EntityWrapper<BozhuwenzhangEntity>());
        result.put("articleCount", articleCount);

        // 博主总数
        int bozhuCount = bozhuService.selectCount(new EntityWrapper<BozhuEntity>());
        result.put("bozhuCount", bozhuCount);

        // 用户总数
        int userCount = yonghuService.selectCount(new EntityWrapper<YonghuEntity>());
        result.put("userCount", userCount);

        // 评论/互动总数
        int discussCount = discussService.selectCount(new EntityWrapper<>());
        result.put("discussCount", discussCount);

        // 今日新增文章（简化：最近7天）
        Calendar cal = Calendar.getInstance();
        cal.add(Calendar.DAY_OF_MONTH, -7);
        Date weekAgo = cal.getTime();
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

        EntityWrapper<BozhuwenzhangEntity> weekEw = new EntityWrapper<>();
        weekEw.ge("addtime", sdf.format(weekAgo));
        int weekNewArticle = bozhuwenzhangService.selectCount(weekEw);
        result.put("weekNewArticle", weekNewArticle);

        // 分类数量
        int categoryCount = wenzhangfenleiService.selectCount(new EntityWrapper<WenzhangfenleiEntity>());
        result.put("categoryCount", categoryCount);

        return R.ok().put("data", result);
    }

    /**
     * 热门文章
     * GET /api/home/hot-articles?limit=6
     */
    @IgnoreAuth
    @GetMapping("/hot-articles")
    public R hotArticles(@RequestParam(defaultValue = "6") int limit) {
        EntityWrapper<BozhuwenzhangEntity> ew = new EntityWrapper<>();
        ew.orderBy("clicknum", false); // 按点击量降序
        ew.last("LIMIT " + limit);

        List<BozhuwenzhangEntity> list = bozhuwenzhangService.selectList(ew);

        // 转换为前端需要的格式
        List<Map<String, Object>> result = new ArrayList<>();
        for (BozhuwenzhangEntity article : list) {
            Map<String, Object> item = new HashMap<>();
            item.put("id", article.getId());
            item.put("title", article.getWenzhangbiaoti());
            item.put("coverUrl", article.getTupian());
            item.put("summary", article.getJianshu());
            item.put("authorName", article.getBozhuming());
            item.put("authorAccount", article.getBozhuhao());
            item.put("category", article.getWenzhangfenlei());
            item.put("viewCount", article.getClicknum());
            item.put("likeCount", article.getThumbsupnum());
            item.put("addtime", article.getAddtime());
            result.add(item);
        }

        return R.ok().put("data", result);
    }

    /**
     * 最新文章
     * GET /api/home/latest-articles?limit=6
     */
    @IgnoreAuth
    @GetMapping("/latest-articles")
    public R latestArticles(@RequestParam(defaultValue = "6") int limit) {
        EntityWrapper<BozhuwenzhangEntity> ew = new EntityWrapper<>();
        ew.orderBy("addtime", false); // 按时间降序
        ew.last("LIMIT " + limit);

        List<BozhuwenzhangEntity> list = bozhuwenzhangService.selectList(ew);

        List<Map<String, Object>> result = new ArrayList<>();
        for (BozhuwenzhangEntity article : list) {
            Map<String, Object> item = new HashMap<>();
            item.put("id", article.getId());
            item.put("title", article.getWenzhangbiaoti());
            item.put("coverUrl", article.getTupian());
            item.put("summary", article.getJianshu());
            item.put("authorName", article.getBozhuming());
            item.put("authorAccount", article.getBozhuhao());
            item.put("category", article.getWenzhangfenlei());
            item.put("viewCount", article.getClicknum());
            item.put("likeCount", article.getThumbsupnum());
            item.put("addtime", article.getAddtime());
            result.add(item);
        }

        return R.ok().put("data", result);
    }

    /**
     * 活跃博主
     * GET /api/home/active-bozhu?limit=5
     */
    @IgnoreAuth
    @GetMapping("/active-bozhu")
    public R activeBozhu(@RequestParam(defaultValue = "5") int limit) {
        // 获取博主列表
        EntityWrapper<BozhuEntity> ew = new EntityWrapper<>();
        ew.last("LIMIT " + limit);
        List<BozhuEntity> list = bozhuService.selectList(ew);

        List<Map<String, Object>> result = new ArrayList<>();
        for (BozhuEntity bozhu : list) {
            Map<String, Object> item = new HashMap<>();
            item.put("id", bozhu.getId());
            item.put("account", bozhu.getBozhuhao());
            item.put("nickName", bozhu.getBozhuming());
            item.put("avatar", bozhu.getTouxiang());
            item.put("intro", bozhu.getJianjie());

            // 统计该博主的文章数
            EntityWrapper<BozhuwenzhangEntity> articleEw = new EntityWrapper<>();
            articleEw.eq("bozhuhao", bozhu.getBozhuhao());
            int articleCount = bozhuwenzhangService.selectCount(articleEw);
            item.put("articleCount", articleCount);

            result.add(item);
        }

        return R.ok().put("data", result);
    }

    /**
     * 系统公告
     * GET /api/home/announces?limit=5
     */
    @IgnoreAuth
    @GetMapping("/announces")
    public R announces(@RequestParam(defaultValue = "5") int limit) {
        EntityWrapper<NewsEntity> ew = new EntityWrapper<>();
        ew.orderBy("addtime", false);
        ew.last("LIMIT " + limit);

        List<NewsEntity> list = newsService.selectList(ew);

        List<Map<String, Object>> result = new ArrayList<>();
        for (NewsEntity news : list) {
            Map<String, Object> item = new HashMap<>();
            item.put("id", news.getId());
            item.put("title", news.getTitle());
            item.put("content", news.getContent());
            item.put("addtime", news.getAddtime());
            result.add(item);
        }

        return R.ok().put("data", result);
    }

    /**
     * 热门分类/标签
     * GET /api/home/hot-tags?limit=10
     */
    @IgnoreAuth
    @GetMapping("/hot-tags")
    public R hotTags(@RequestParam(defaultValue = "10") int limit) {
        EntityWrapper<WenzhangfenleiEntity> ew = new EntityWrapper<>();
        ew.last("LIMIT " + limit);

        List<WenzhangfenleiEntity> list = wenzhangfenleiService.selectList(ew);

        List<Map<String, Object>> result = new ArrayList<>();
        for (WenzhangfenleiEntity tag : list) {
            Map<String, Object> item = new HashMap<>();
            item.put("id", tag.getId());
            item.put("name", tag.getWenzhangfenlei());

            // 统计该分类下的文章数
            EntityWrapper<BozhuwenzhangEntity> articleEw = new EntityWrapper<>();
            articleEw.eq("wenzhangfenlei", tag.getWenzhangfenlei());
            int count = bozhuwenzhangService.selectCount(articleEw);
            item.put("count", count);

            result.add(item);
        }

        return R.ok().put("data", result);
    }

    /**
     * 按分类获取文章
     * GET /api/home/articles-by-category?category=xxx&limit=10
     */
    @IgnoreAuth
    @GetMapping("/articles-by-category")
    public R articlesByCategory(
            @RequestParam String category,
            @RequestParam(defaultValue = "10") int limit) {

        EntityWrapper<BozhuwenzhangEntity> ew = new EntityWrapper<>();
        ew.eq("wenzhangfenlei", category);
        ew.orderBy("addtime", false);
        ew.last("LIMIT " + limit);

        List<BozhuwenzhangEntity> list = bozhuwenzhangService.selectList(ew);

        List<Map<String, Object>> result = new ArrayList<>();
        for (BozhuwenzhangEntity article : list) {
            Map<String, Object> item = new HashMap<>();
            item.put("id", article.getId());
            item.put("title", article.getWenzhangbiaoti());
            item.put("coverUrl", article.getTupian());
            item.put("summary", article.getJianshu());
            item.put("authorName", article.getBozhuming());
            item.put("viewCount", article.getClicknum());
            item.put("likeCount", article.getThumbsupnum());
            item.put("addtime", article.getAddtime());
            result.add(item);
        }

        return R.ok().put("data", result);
    }

    /**
     * 搜索文章
     * GET /api/home/search?keyword=xxx&limit=20
     */
    @IgnoreAuth
    @GetMapping("/search")
    public R search(
            @RequestParam String keyword,
            @RequestParam(defaultValue = "20") int limit) {

        EntityWrapper<BozhuwenzhangEntity> ew = new EntityWrapper<>();
        ew.like("wenzhangbiaoti", keyword)
                .or().like("jianshu", keyword)
                .or().like("wenzhangfenlei", keyword);
        ew.orderBy("addtime", false);
        ew.last("LIMIT " + limit);

        List<BozhuwenzhangEntity> list = bozhuwenzhangService.selectList(ew);

        List<Map<String, Object>> result = new ArrayList<>();
        for (BozhuwenzhangEntity article : list) {
            Map<String, Object> item = new HashMap<>();
            item.put("id", article.getId());
            item.put("title", article.getWenzhangbiaoti());
            item.put("coverUrl", article.getTupian());
            item.put("summary", article.getJianshu());
            item.put("authorName", article.getBozhuming());
            item.put("category", article.getWenzhangfenlei());
            item.put("viewCount", article.getClicknum());
            item.put("likeCount", article.getThumbsupnum());
            item.put("addtime", article.getAddtime());
            result.add(item);
        }

        return R.ok().put("data", result);
    }

    /**
     * 学习路径列表
     * GET /api/home/learning-paths
     */
    @IgnoreAuth
    @GetMapping("/learning-paths")
    public R learningPaths() {
        // 返回预定义的学习路径
        List<Map<String, Object>> paths = new ArrayList<>();

        Map<String, Object> path1 = new HashMap<>();
        path1.put("id", 1);
        path1.put("name", "编程入门");
        path1.put("icon", "bi-code-slash");
        path1.put("description", "从零开始学编程，掌握基础语法与逻辑思维");
        path1.put("color", "#667eea");
        paths.add(path1);

        Map<String, Object> path2 = new HashMap<>();
        path2.put("id", 2);
        path2.put("name", "算法与数据结构");
        path2.put("icon", "bi-diagram-3");
        path2.put("description", "刷题进阶，攻克算法面试与竞赛");
        path2.put("color", "#f093fb");
        paths.add(path2);

        Map<String, Object> path3 = new HashMap<>();
        path3.put("id", 3);
        path3.put("name", "Web全栈开发");
        path3.put("icon", "bi-globe");
        path3.put("description", "前端后端一体化，打造完整Web应用");
        path3.put("color", "#4facfe");
        paths.add(path3);

        Map<String, Object> path4 = new HashMap<>();
        path4.put("id", 4);
        path4.put("name", "人工智能与大模型");
        path4.put("icon", "bi-robot");
        path4.put("description", "深度学习、NLP、大模型应用开发");
        path4.put("color", "#11998e");
        paths.add(path4);

        Map<String, Object> path5 = new HashMap<>();
        path5.put("id", 5);
        path5.put("name", "系统与数据库");
        path5.put("icon", "bi-database");
        path5.put("description", "操作系统、数据库原理与实践");
        path5.put("color", "#fa709a");
        paths.add(path5);

        Map<String, Object> path6 = new HashMap<>();
        path6.put("id", 6);
        path6.put("name", "求职面试");
        path6.put("icon", "bi-briefcase");
        path6.put("description", "简历优化、面试技巧、经验分享");
        path6.put("color", "#fee140");
        paths.add(path6);

        return R.ok().put("data", paths);
    }
}
