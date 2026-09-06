package vn.iotstar.entity;

import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDateTime;

import jakarta.persistence.*;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

@Entity
@Table(name = "Products")
@NamedQuery(
        name = "Product.findAll",
        query = "SELECT p FROM Product p "
                + "ORDER BY p.createdDate DESC"
)
public class Product implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "ProductId")
    private int productId;

    @NotBlank(message = "Tên sản phẩm không được để trống.")
    @Size(
            max = 255,
            message = "Tên sản phẩm không được vượt quá 255 ký tự."
    )
    @Column(
            name = "ProductName",
            nullable = false,
            length = 255
    )
    private String productName;

    @Size(
            max = 5000,
            message = "Mô tả sản phẩm quá dài."
    )
    @Column(
            name = "Description",
            columnDefinition = "NVARCHAR(MAX)"
    )
    private String description;

    @NotNull(message = "Giá sản phẩm không được để trống.")
    @DecimalMin(
            value = "0.0",
            inclusive = true,
            message = "Giá sản phẩm phải lớn hơn hoặc bằng 0."
    )
    @Column(name = "Price", nullable = false)
    private BigDecimal price;

    @Size(
            max = 500,
            message = "Đường dẫn hình ảnh không được vượt quá 500 ký tự."
    )
    @Column(name = "Images", length = 500)
    private String images;

    @Column(name = "Status")
    private int status;

    @Column(name = "CreatedDate")
    private LocalDateTime createdDate;

    @NotNull(message = "Vui lòng chọn danh mục.")
    @ManyToOne
    @JoinColumn(
            name = "CategoryId",
            nullable = false
    )
    private Category category;

    public Product() {
    }

    @PrePersist
    public void prePersist() {

        if (createdDate == null) {
            createdDate = LocalDateTime.now();
        }
    }

    public int getProductId() {
        return productId;
    }

    public void setProductId(int productId) {
        this.productId = productId;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(
            String productName) {

        this.productName = productName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(
            String description) {

        this.description = description;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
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

    public LocalDateTime getCreatedDate() {
        return createdDate;
    }

    public void setCreatedDate(
            LocalDateTime createdDate) {

        this.createdDate = createdDate;
    }

    public Category getCategory() {
        return category;
    }

    public void setCategory(
            Category category) {

        this.category = category;
    }
}