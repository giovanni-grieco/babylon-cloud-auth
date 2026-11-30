package test.babylon.blog.core.services;

import java.util.List;
import java.util.NoSuchElementException;

import org.springframework.stereotype.Service;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.Setter;
import test.babylon.blog.configs.AppProperties;
import test.babylon.blog.core.domain.Post;
import test.babylon.blog.core.services.exceptions.NotAllowedException;
import test.babylon.blog.repository.PostRepository;

@Service 
@AllArgsConstructor 
@Getter 
@Setter 
public class PostService {
    

    private final AppProperties appProperties;
    private final PostRepository postRepository;

    public List<Post> GetAllPosts(){
        return postRepository.findAll();
    }

    public Post GetPost(Long postId, String userEmail) throws NoSuchElementException, NotAllowedException{
        Post post = postRepository.findById(postId).orElseThrow();
        if (post.canAccessPost(userEmail)){
            return post;
        }else{
            throw new NotAllowedException("User: "+userEmail+" is not allowed to access this post");
        }
    }

    public Post NewPost(String title, String body, String author, String authorHomeRealm, List<String> allowedEmails){
        
        if(!authorHomeRealm.equals(appProperties.realm())){
            throw new RuntimeException("Not Authorized");
        }

        Post post = new Post();
        post.setTitle(title);
        post.setBody(body);
        post.setAuthor(author);
        post.setAllowedEmails(allowedEmails);

        return postRepository.save(post);
    }
}
