package vn.iotstar.entity;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

@Entity
@Table(name = "categories")
@NamedQuery(
        name = "Category.findAll",
        query = "SELECT c FROM Category c"
)
public class Category implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "CategoryId")
    private int categoryid;

    @NotBlank(message = "Tên danh mục không được để trống.")
    @Size(
            max = 50,
            message = "Tên danh mục không được vượt quá 50 ký tự."
    )
    @Column(
            name = "CategoryName",
            nullable = false,
            length = 50
    )
    private String categoryname;

    @Size(
            max = 500,
            message = "Đường dẫn hình ảnh không được vượt quá 500 ký tự."
    )
    @Column(name = "Images", length = 500)
    private String images;

    @Column(name = "Status")
    private int status;

    @OneToMany(mappedBy = "category")
    private List<Video> videos =
            new ArrayList<>();

    @OneToMany(mappedBy = "category")
    private List<Product> products =
            new ArrayList<>();

    public Category() {
    }

    public int getCategoryid() {
        return categoryid;
    }

    public void setCategoryid(int categoryid) {
        this.categoryid = categoryid;
    }

    public String getCategoryname() {
        return categoryname;
    }

    public void setCategoryname(String categoryname) {
        this.categoryname = categoryname;
    }

    public String getImages() {
        return images;
    }

    public void setImages(String images) {
        this.images = images;
    }

    public int getStatus() {
        return status;
    }

    public void setStatus(int status) {
        this.status = status;
    }

    public List<Video> getVideos() {
        return videos;
    }

    public void setVideos(List<Video> videos) {
        this.videos = videos;
    }

    public List<Product> getProducts() {
        return products;
    }

    public void setProducts(List<Product> products) {
        this.products = products;
    }

    public Video addVideo(Video video) {
        videos.add(video);
        video.setCategory(this);
        return video;
    }

    public Video removeVideo(Video video) {
        videos.remove(video);
        video.setCategory(null);
        return video;
    }
}