package com.epicfree.app.security;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
public class SecurityConfig {

  @Bean
  public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
    http.csrf(csrf -> csrf.disable());
    http.authorizeHttpRequests(auth -> auth
        .requestMatchers("/h2/**").permitAll()
        .requestMatchers("/api/**").permitAll()
        .anyRequest().permitAll()
    );
    http.headers(h -> h.frameOptions(f -> f.disable()));
    http.httpBasic(Customizer.withDefaults());
    return http.build();
  }
}
