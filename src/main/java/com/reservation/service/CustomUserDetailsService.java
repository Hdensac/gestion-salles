package com.reservation.service;

import com.reservation.model.Utilisateur;
import com.reservation.repository.UtilisateurRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Optional;

@Service
public class CustomUserDetailsService implements UserDetailsService {

    @Autowired
    private UtilisateurRepository utilisateurRepository;

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        Optional<Utilisateur> opt = utilisateurRepository.findByEmail(username);
        if (opt.isEmpty()) {
            throw new UsernameNotFoundException("Utilisateur non trouvé: " + username);
        }
        Utilisateur u = opt.get();
        List<GrantedAuthority> authorities = new ArrayList<>();
        if (u.getRole() != null) {
            String normalizedRole = u.getRole().trim().toUpperCase(Locale.ROOT);
            if (normalizedRole.startsWith("ROLE_")) {
                normalizedRole = normalizedRole.substring("ROLE_".length());
            }
            authorities.add(new SimpleGrantedAuthority("ROLE_" + normalizedRole));
        }

        return User.withUsername(u.getEmail())
                .password(u.getPassword())
                .authorities(authorities)
                .accountExpired(false)
                .accountLocked(false)
                .credentialsExpired(false)
                .disabled(!u.isEnabled())
                .build();
    }
}
