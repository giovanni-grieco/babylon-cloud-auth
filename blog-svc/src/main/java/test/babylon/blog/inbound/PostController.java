package test.babylon.blog.inbound;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpServletResponse;

import org.springframework.http.HttpStatus;
import lombok.AllArgsConstructor;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Base64;
import java.util.List;
import java.util.NoSuchElementException;
import test.babylon.blog.core.domain.Post;
import test.babylon.blog.core.services.PostService;
import test.babylon.blog.core.services.exceptions.NotAllowedException;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.ObjectMapper;

@Controller 
@AllArgsConstructor 
public class PostController {
    
    private PostService postService;

    @GetMapping("/posts")
    public String getAllPosts(Model model){
        model.addAttribute("posts", postService.GetAllPosts());
        return "posts";
    }

    @GetMapping("/posts/new")
    public String newPost() {
        return "new-post";
    }

    @PostMapping("/posts")
    public String createPost(
            @RequestParam("title") String title,
            @RequestParam("body") String body,
            @RequestParam("access_list") String accessList,
            @RequestHeader(name = "X-Auth-Request-Email", required = true) String authorEmail,
            @RequestHeader("X-Auth-Request-Access-Token") String accessToken,
            RedirectAttributes redirectAttributes) throws Exception{
        
        String payload = new String(
            Base64.getUrlDecoder().decode(accessToken.split("\\.")[1]),
            StandardCharsets.UTF_8
        );
        ObjectMapper mapper = new ObjectMapper();
        JsonNode claims = mapper.readTree(payload);
        String realm = claims.path("realm").asString();

        List<String> allowedEmails = parseAccessListRequestParam(accessList);

        try{
            Post newPost = postService.NewPost(title, body, authorEmail, realm, allowedEmails);
            return "redirect:/posts/"+newPost.getId();
        }catch (Exception e){
            redirectAttributes.addAttribute("message", "Not Authorized");
            return "redirect:/post/error";
        }
    }

    @GetMapping("/post/error")
    public String postError(@RequestParam("message") String errorMsg, Model model) {
        model.addAttribute("errorMsg", errorMsg);
        return "error";
    }

    @GetMapping("/posts/{postId}")
    public String getPost(
            @PathVariable Long postId, 
            @RequestHeader(name = "X-Auth-Request-Email", required = true) String userEmail, 
            Model model,
            HttpServletResponse response) {
        try {
            Post post = postService.GetPost(postId, userEmail);
            model.addAttribute("post", post);
        } catch (NoSuchElementException ex) {
            //throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Post not found", ex);
            response.setStatus(HttpStatus.NOT_FOUND.value());
            model.addAttribute("errorMsg", "Post not found");
            return "error";
        } catch (NotAllowedException ex) {
            //throw new ResponseStatusException(HttpStatus.FORBIDDEN, "Not Allowed", ex);
            response.setStatus(HttpStatus.FORBIDDEN.value());
            model.addAttribute("errorMsg", "User Not Allowed");
            return "error";
        }
        response.setStatus(HttpStatus.OK.value());
        return "post";
    }


    private List<String> parseAccessListRequestParam(String rawAccessList){
        List<String> result = new ArrayList<>();

        if(rawAccessList != null && !rawAccessList.isEmpty()){
            String[] tokens = rawAccessList.split(",");
            for (String token : tokens){
                result.add(token);
            }
        }

        return result;
    }
}
