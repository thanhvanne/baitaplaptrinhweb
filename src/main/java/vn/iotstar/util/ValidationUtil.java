package vn.iotstar.util;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;

import jakarta.validation.ConstraintViolation;
import jakarta.validation.Validation;
import jakarta.validation.Validator;
import jakarta.validation.ValidatorFactory;

public final class ValidationUtil {

    private static final ValidatorFactory FACTORY =
            Validation.buildDefaultValidatorFactory();

    private static final Validator VALIDATOR =
            FACTORY.getValidator();

    private ValidationUtil() {
    }

    public static <T> Map<String, String> validate(T object) {

        Map<String, String> errors =
                new LinkedHashMap<>();

        if (object == null) {
            return errors;
        }

        Set<ConstraintViolation<T>> violations =
                VALIDATOR.validate(object);

        for (ConstraintViolation<T> violation : violations) {

            String field =
                    violation.getPropertyPath().toString();

            errors.putIfAbsent(
                    field,
                    violation.getMessage()
            );
        }

        return errors;
    }
}