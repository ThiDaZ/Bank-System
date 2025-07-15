package lk.thidas.app.web.security;

import jakarta.ejb.EJB;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.security.enterprise.credential.Credential;
import jakarta.security.enterprise.credential.UsernamePasswordCredential;
import jakarta.security.enterprise.identitystore.CredentialValidationResult;
import jakarta.security.enterprise.identitystore.IdentityStore;
import lk.thidas.app.core.model.User;
import lk.thidas.app.core.service.UserService;

import java.util.Set;

@ApplicationScoped
public class AppIdentityStore implements IdentityStore {

    @EJB
    private UserService userService;

    @Override
    public CredentialValidationResult validate(Credential credential) {
        if (credential instanceof UsernamePasswordCredential) {
            UsernamePasswordCredential upc = (UsernamePasswordCredential) credential;

            if (userService.validateUser(upc.getCaller(), upc.getPasswordAsString())) {
                User user = userService.getUserByUsername(upc.getCaller());
                return new CredentialValidationResult(user.getUsername(), Set.of(user.getUserRole().name()));
            }

        }

        return CredentialValidationResult.INVALID_RESULT;
    }
}
