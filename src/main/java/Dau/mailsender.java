package Dau;
import jakarta.mail.*;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

import java.util.Properties;
public class mailsender {

        public static  void sendMail(String to, String subject, String message) throws MessagingException {
            final  String myMail="sakshishahu81@gmail.com";
            final String pass="gywc jcrk vwuv qogc";


            Properties props= new Properties();
            props.put("mail.smtp.auth",true);
            props.put("mail.smtp.starttls.enable",true);
            props.put("mail.smtp.host","smtp.gmail.com");
            props.put("mail.smtp.port","587");


            Session session=Session.getInstance(props,

                    new Authenticator(){
                        @Override
                        protected PasswordAuthentication getPasswordAuthentication() {
                            return  new PasswordAuthentication(myMail, pass);
                        }
                    }
            );

            Message mess=new MimeMessage(session);


            //create a new email message

            mess.setFrom(new InternetAddress(myMail));
            mess.setRecipients(Message.RecipientType.TO,InternetAddress.parse(to));

            mess.setSubject(subject);
            mess.setText(message);


            Transport.send(mess);
            System.out.println("Email sent successfully ");




        }


    }

