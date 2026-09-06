package vn.iotstar.entity;

import java.io.Serializable;
import java.time.LocalDateTime;

import jakarta.persistence.*;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;

@Entity
@Table(name = "[User]")
@NamedQuery(
        name = "User.findAll",
        query = "SELECT u FROM User u"
)
public class User implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @NotBlank(message = "Email không được để trống.")
    @Email(message = "Email không đúng định dạng.")
    @Size(max = 255)
    @Column(nullable = false, unique = true)
    private String email;

    @NotBlank(message = "Username không được để trống.")
    @Size(
            min = 3,
            max = 100,
            message = "Username phải từ 3 đến 100 ký tự."
    )
    @Column(nullable = false, unique = true)
    private String username;

    @Size(
            max = 255,
            message = "Họ tên không được vượt quá 255 ký tự."
    )
    private String fullname;

    @NotBlank(message = "Mật khẩu không được để trống.")
    @Size(
            min = 6,
            max = 255,
            message = "Mật khẩu phải có ít nhất 6 ký tự."
    )
    @Column(
            name = "password",
            nullable = false
    )
    private String password;

    @Size(max = 500)
    private String avatar;

    private int roleid;

    @Pattern(
            regexp = "^$|^[0-9+\\- ]{9,20}$",
            message = "Số điện thoại không hợp lệ."
    )
    private String phone;

    private LocalDateTime createdDate;

    private boolean active;

    private String otp;

    private LocalDateTime otpExpiry;

    public User() {
    }

    @PrePersist
    public void prePersist() {

        if (createdDate == null) {
            createdDate = LocalDateTime.now();
        }
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getUserName() {
        return username;
    }

    public void setUserName(String username) {
        this.username = username;
    }

    public String getFullName() {
        return fullname;
    }

    public void setFullName(String fullname) {
        this.fullname = fullname;
    }

    public String getPassWord() {
        return password;
    }

    public void setPassWord(String password) {
        this.password = password;
    }

    public String getAvatar() {
        return avatar;
    }

    public void setAvatar(String avatar) {
        this.avatar = avatar;
    }

    public int getRoleid() {
        return roleid;
    }

    public void setRoleid(int roleid) {
        this.roleid = roleid;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public LocalDateTime getCreatedDate() {
        return createdDate;
    }

    public void setCreatedDate(
            LocalDateTime createdDate) {

        this.createdDate = createdDate;
    }

    public boolean isActive() {
        return active;
    }

    public boolean getActive() {
        return active;
    }

    public void setActive(boolean active) {
        this.active = active;
    }

    public String getOtp() {
        return otp;
    }

    public void setOtp(String otp) {
        this.otp = otp;
    }

    public LocalDateTime getOtpExpiry() {
        return otpExpiry;
    }

    public void setOtpExpiry(
            LocalDateTime otpExpiry) {

        this.otpExpiry = otpExpiry;
    }
}