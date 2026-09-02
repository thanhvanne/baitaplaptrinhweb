package vn.iotstar.util;

import java.util.Properties;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

public class EmailUtil {

    private EmailUtil() {
    }

    public static void sendOtp(
            String receiver,
            String otp,
            String purpose) throws Exception {

        // Gmail thật dùng để GỬI OTP
        String sender = System.getenv("APP_EMAIL");

        // Google App Password, KHÔNG phải password Gmail
        String appPassword =
                System.getenv("APP_EMAIL_PASSWORD");

        // Tạm thời để kiểm tra Tomcat đã nhận biến hay chưa
        System.out.println(
                "APP_EMAIL = " + sender
        );

        System.out.println(
                "APP_EMAIL_PASSWORD configured = "
                        + (appPassword != null
                        && !appPassword.isBlank())
        );

        if (sender == null
                || sender.isBlank()
                || appPassword == null
                || appPassword.isBlank()) {

            throw new IllegalStateException(
                    "Chưa cấu hình APP_EMAIL và APP_EMAIL_PASSWORD"
            );
        }

        Properties props = new Properties();

        props.put(
                "mail.smtp.auth",
                "true"
        );

        props.put(
                "mail.smtp.starttls.enable",
                "true"
        );

        props.put(
                "mail.smtp.starttls.required",
                "true"
        );

        props.put(
                "mail.smtp.host",
                "smtp.gmail.com"
        );

        props.put(
                "mail.smtp.port",
                "587"
        );

        Session session =
                Session.getInstance(
                        props,
                        new Authenticator() {

                            @Override
                            protected PasswordAuthentication
                            getPasswordAuthentication() {

                                return new PasswordAuthentication(
                                        sender,
                                        appPassword
                                );
                            }
                        }
                );

        Message message =
                new MimeMessage(session);

        message.setFrom(
                new InternetAddress(sender)
        );

        message.setRecipients(
                Message.RecipientType.TO,
                InternetAddress.parse(receiver)
        );

        message.setSubject(
                "ServletAssignment - OTP"
        );

        message.setText(
                "Mã OTP dùng để "
                        + purpose
                        + " là: "
                        + otp
                        + "\n\nOTP có hiệu lực trong 5 phút."
        );

        Transport.send(message);

        System.out.println(
                "Đã gửi OTP tới: " + receiver
        );
    }
}