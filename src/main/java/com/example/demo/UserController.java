package com.example.demo;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.net.InetAddress;
import java.net.UnknownHostException;

@RestController
public class UserController {

    @GetMapping("/address")
    public String getAdress() throws UnknownHostException {
        return System.currentTimeMillis() + " [" + InetAddress.getLocalHost().getHostAddress() + "]";
    }
}
