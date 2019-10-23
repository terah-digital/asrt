namespace Terah\Asrt;

use DateTime;

class Asrt
{
    const ASSERTION_EXCEPTION           = "AssertionFailedException";
    const VALIDATION_EXCEPTION          = "ValidationFailedException";

    const INVALID_FLOAT                 = 1;
    const INVALID_INTEGER               = 2;
    const INVALID_DIGIT                 = 3;
    const INVALID_INTEGERISH            = 4;
    const INVALID_BOOLEAN               = 5;
    const VALUE_EMPTY                   = 6;
    const VALUE_NULL                    = 7;
    const INVALID_STRING                = 8;
    const INVALID_REGEX                 = 9;
    const INVALID_MIN_LENGTH            = 10;
    const INVALID_MAX_LENGTH            = 11;
    const INVALID_STRING_START          = 12;
    const INVALID_STRING_CONTAINS       = 13;
    const INVALID_CHOICE                = 14;
    const INVALID_NUMERIC               = 15;
    const INVALID_ARRAY                 = 16;
    const INVALID_KEY_EXISTS            = 17;
    const INVALID_NOT_BLANK             = 18;
    const INVALID_INSTANCE_OF           = 19;
    const INVALID_SUBCLASS_OF           = 20;
    const INVALID_RANGE                 = 21;
    const INVALID_ALNUM                 = 22;
    const INVALID_TRUE                  = 23;
    const INVALID_EQ                    = 24;
    const INVALID_SAME                  = 25;
    const INVALID_MIN                   = 26;
    const INVALID_MAX                   = 27;
    const INVALID_LENGTH                = 28;
    const INVALID_FALSE                 = 29;
    const INVALID_STRING_END            = 30;
    const INVALID_UUID                  = 31;
    const INVALID_COUNT                 = 32;
    const INVALID_NOT_EQ                = 33;
    const INVALID_NOT_SAME              = 34;
    const INVALID_TRAVERSABLE           = 35;
    const INVALID_ARRAY_ACCESSIBLE      = 36;
    const INVALID_KEY_ISSET             = 37;
    const INVALID_SAMACCOUNTNAME        = 38;
    const INVALID_USERPRINCIPALNAME     = 39;
    const INVALID_DIRECTORY             = 40;
    const INVALID_FILE                  = 41;
    const INVALID_READABLE              = 42;
    const INVALID_WRITEABLE             = 43;
    const INVALID_CLASS                 = 44;
    const INVALID_EMAIL                 = 45;
    const INTERFACE_NOT_IMPLEMENTED     = 46;
    const INVALID_URL                   = 47;
    const INVALID_NOT_INSTANCE_OF       = 48;
    const VALUE_NOT_EMPTY               = 49;
    const INVALID_JSON_STRING           = 50;
    const INVALID_OBJECT                = 51;
    const INVALID_METHOD                = 52;
    const INVALID_SCALAR                = 53;
    const INVALID_DATE                  = 54;
    const INVALID_CALLABLE              = 55;
    const INVALID_KEYS_EXIST            = 56;
    const INVALID_PROPERTY_EXISTS       = 57;
    const INVALID_PROPERTIES_EXIST      = 58;
    const INVALID_UTF8                  = 59;
    const INVALID_DOMAIN_NAME           = 60;
    const INVALID_NOT_FALSE             = 61;
    const INVALID_FILE_OR_DIR           = 62;
    const INVALID_ASCII                 = 63;
    const INVALID_NOT_REGEX             = 64;
    const INVALID_GREATER_THAN          = 65;
    const INVALID_LESS_THAN             = 66;
    const INVALID_GREATER_THAN_OR_EQ    = 67;
    const INVALID_LESS_THAN_OR_EQ       = 68;
    const INVALID_IP_ADDRESS            = 69;
    const INVALID_AUS_MOBILE            = 70;
    const INVALID_ISNI                  = 71;
    const INVALID_DATE_RANGE            = 72;
    const INVALID_UNC_PATH              = 73;
    const INVALID_DRIVE_LETTER          = 74;

    const EMERGENCY                     = "emergency";
    const ALERT                         = "alert";
    const CRITICAL                      = "critical";
    const ERROR                         = "error";
    const WARNING                       = "warning";
    const NOTICE                        = "notice";
    const INFO                          = "info";
    const DEBUG                         = "debug";

    /** @var bool */
    protected nullOr                   = false;

    /** @var bool */
    protected emptyOr                  = false;

    /** @var mixed */
    protected value                    = null;

    /** @var bool */
    protected all                      = false;

    /** @var string */
    protected fieldName                = "";

    /** @var string */
    protected propertyPath             = "";

    /** @var string */
    protected level                    = "critical";

    /** @var int */
    protected overrideCode             = null;

    /** @var string */
    protected overrideError            = "";

    /**
     * Exception to throw when an assertion failed.
     *
     * @var string
     */
    protected exceptionClass           = "";


    public function __construct(var value)
    {
        this->value(value);
        this->setExceptionClass(Asrt::ASSERTION_EXCEPTION);
    }

//    /**
//     * @param \Closure[] validators
//     * @return array
//     */
//    public static function runValidators(array validators) -> array
//    {
//        let errors = [];
//        for fieldName, validator in validators
//        {
//            try
//            {
//                validator->__invoke();
//            }
//            catch AssertionFailedException, e
//            {
//                errors[fieldName]     = e->getMessage();
//            }
//        }
//
//        return errors;
//    }


    public static function that(var value, string fieldName="", int code=0, string error="", string level="warning") -> <Asrt>
    {
        var asrt;
        let asrt                = new Asrt(value);
        if fieldName
        {
            asrt->fieldName(fieldName);
        }
        if code
        {
            asrt->code(code);
        }
        if error
        {
            asrt->error(error);
        }
        if level
        {
            asrt->level(level);
        }

        return asrt;
    }


    public function reset(value) -> <Asrt>
    {
        return this->all(false)->nullOr(false)->value(value);
    }


    public function value(var value) -> <Asrt>
    {
        let this->value         = value;

        return this;
    }

    /**
     * Allow value to pass assertion if it is null.
     */
    public function nullOr(bool nullOr=true) -> <Asrt>
    {
        let this->nullOr        = nullOr;

        return this;
    }


    public function emptyOr(bool emptyOr=true) -> <Asrt>
    {
        let this->emptyOr       = emptyOr;

        return this;
    }


    public function all(bool all=true) -> <Asrt>
    {
        let this->all           = all;

        return this;
    }


    public function getException(int code, string message, string defaultMessage, string fieldName="", array constraints=[], string level="") -> <AssertionFailedException>
    {
        var msg             = message;
        // prefer the passed in message then the override message then the default message
        if likely empty message {

            let msg                 = this->getError(defaultMessage);
        }
        let msg             = sprintf(msg, this->stringify(this->value));
        // prefer the overrideCode then the passed in code
        let code                = (int)this->getCode(code);
        // prefer the passed in field over the globally set one
        if likely empty fieldName
        {
            let fieldName           = this->getFieldName(fieldName);
        }
        if likely empty level
        {
            let level               = this->getLevel(level);
        }
        if this->getExceptionClass() === Asrt::VALIDATION_EXCEPTION
        {
            return new ValidationFailedException(msg, code, fieldName, this->value, constraints, level, this->propertyPath);
        }

        return new AssertionFailedException(msg, code, fieldName, this->value, constraints, level, this->propertyPath);
    }


    public function setExceptionClass(string exceptionClass) -> <Asrt>
    {
        let this->exceptionClass = exceptionClass;

        return this;
    }


    public function getExceptionClass(string def="") -> string
    {
        if unlikely ! empty this->exceptionClass
        {
            return (string)this->exceptionClass;
        }

        return def;
    }


    public function code(int code) -> <Asrt>
    {
        let this->overrideCode = code;

        return this;
    }


    public function getCode(int def) -> int
    {
        if unlikely ! empty this->overrideCode
        {
            return (int)this->overrideCode;
        }

        return def;
    }


    public function fieldName(string fieldName) -> <Asrt>
    {
        let this->fieldName = fieldName;

        return this;
    }


    public function getFieldName(string def) -> string
    {
        if unlikely ! empty this->fieldName
        {
            return (string)this->fieldName;
        }

        return def;
    }


    public function name(string fieldName) -> <Asrt>
    {
        let this->fieldName = fieldName;

        return this;
    }


    public function level(string level) -> <Asrt>
    {
        let this->level = level;

        return this;
    }


    public function getLevel(string def) -> string
    {
        if unlikely ! empty this->level
        {
            return (string)this->level;
        }

        return def;
    }


    public function error(string error) -> <Asrt>
    {
        let this->overrideError = error;

        return this;
    }


    public function getError(string def) -> string
    {
        if unlikely ! empty this->overrideError
        {
            return (string)this->overrideError;
        }

        return def;
    }


    public function propertyPath(string propertyPath) -> <Asrt>
    {
        let this->propertyPath = propertyPath;

        return this;
    }


    public function getPropertyPath(string def) -> string
    {
        if unlikely ! empty this->propertyPath
        {
            return (string)this->propertyPath;
        }

        return def;
    }


    public function eq(value2, string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely this->value != value2
        {
            throw this->getException(Asrt::INVALID_EQ, message, "Value '%s' does not equal expected value '%s'.", fieldName);
        }

        return this;
    }


    public function greaterThan(value2, string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely this->value <= value2
        {
            throw this->getException(Asrt::INVALID_EQ, message, "Value '%s' does not greater then expected value '%s'.", fieldName, ["expected": value2]);
        }

        return this;
    }


    public function greaterThanOrEq(value2, string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely this->value < value2
        {
            throw this->getException(Asrt::INVALID_EQ, message, "Value '%s' does not greater than or equal to expected value '%s'.", fieldName, ["expected": value2]);
        }

        return this;
    }

//    /**
//     * Assert that value is less than a provided value (exclusive).
//     *
//     * @param mixed  value2
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function lessThan(value2, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely ! ( this->value < value2 )
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' does not less then expected value '%s'.",
//                this->stringify(this->value),
//                this->stringify(value2)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_LESS_THAN, fieldName, ["expected": value2]);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is less than or equal to a provided value (inclusive).
//     *
//     * @param mixed  value2
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function lessThanOrEq(value2, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely ! ( this->value <= value2 )
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' does not less than or equal to expected value '%s'.",
//                this->stringify(this->value),
//                this->stringify(value2)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_LESS_THAN_OR_EQ, fieldName, ["expected": value2]);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is the same as a provided value (using === ).
//     *
//     * @param mixed  value2
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function same(value2, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely this->value !== value2
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' is not the same as expected value '%s'.",
//                this->stringify(this->value),
//                this->stringify(value2)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_SAME, fieldName, ["expected": value2]);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is not equal to a provided value (using == ).
//     *
//     * @param mixed  value2
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function notEq(value2, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely this->value == value2
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' is equal to expected value '%s'.",
//                this->stringify(this->value),
//                this->stringify(value2)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_NOT_EQ, fieldName, ["expected": value2]);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value can be called as a function (using is_callable()).
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function isCallable(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely ! is_callable(this->value)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' is not callable.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_NOT_EQ, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is not the same as a provided value (using === ).
//     *
//     * @param mixed  value2
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function notSame(value2, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely this->value === value2
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' is the same as expected value '%s'.",
//                this->stringify(this->value),
//                this->stringify(value2)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_NOT_SAME, fieldName, ["expected": value2]);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }


    public function id(string message="", string fieldName="") -> <Asrt>
    {
        var msg             = message;
        let msg             = msg ? msg : this->overrideError;
        let msg             = msg ? msg : "Value '%s' is not an integer id.";

        return this->nonEmptyInt(message, fieldName)->range(1, PHP_INT_MAX, message, fieldName);
    }


    public function unsignedInt(string message="", string fieldName="") -> <Asrt>
    {
        var msg             = message;
        let msg             = msg ? msg : this->overrideError;
        let msg             = msg ? msg : "Value '%s' is not an integer id.";

        return this->isInt(message, fieldName)->range(0, PHP_INT_MAX, message, fieldName);
    }

//    /**
//     * Assert that value is a valid flag (0 or 1).
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function flag(string message="", string fieldName="") -> <Asrt>
//    {
//        message = message ?: this->overrideError;
//        message = message ?: "Value '%s' is not a 0 or 1.";
//
//        return this->range(0, 1, message, fieldName);
//    }
//
//    /**
//     * Assert that value is a valid status (-1, 0, or 1).
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function status(string message="", string fieldName="") -> <Asrt>
//    {
//        message = message ?: this->overrideError;
//        message = message ?: "Value '%s' is not a valid status.";
//
//        return this->isInt(message, fieldName)->inArray([-1, 0, 1]);
//    }


    public function nullOrId(string message="", string fieldName="") -> <Asrt>
    {
        return this->nullOr()->id(message, fieldName);
    }



    public function allIds(string message="", string fieldName="") -> <Asrt>
    {
        return this->all()->id(message, fieldName);
    }


    public function isInt(string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely ! is_int(this->value)
        {
            throw this->getException(Asrt::INVALID_INTEGER, message, "Value '%s' is not an integer.", fieldName);
        }

        return this;
    }


    public function isFloat(string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely ! is_float(this->value)
        {
            throw this->getException(Asrt::INVALID_FLOAT, message, "Value '%s' is not a float.", fieldName);
        }

        return this;
    }


//    public function digit(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely ! ctype_digit((string)this->value)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' is not a digit.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_DIGIT, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }


    public function date(string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        this->notEmpty(message, fieldName);
        if unlikely is_object(this->value) && get_class(this->value) === "\DateTime"
        {
            return this;
        }
        if unlikely strtotime(this->value) === false
        {
            throw this->getException(Asrt::INVALID_DATE, message, "Value '%s' is not a date.");
        }

        return this;
    }


//    public function dateRange(string dateMin, string dateMax, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->date(message, fieldName);
//        Asrt::that(dateMin)->date("Invalid input date for dateMin");
//        Asrt::that(dateMax)->date("Invalid input date for dateMax");
//        date                   = this->value instanceof \DateTime ? this->value->format("U") : strtotime(this->value);
//        min                    = strtotime(dateMin);
//        max                    = strtotime(dateMax);
//        if unlikely date < min || date > max
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value \"%s\" is not between {dateMin} and {dateMax}.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_DATE_RANGE, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * @param        afterDate
//     * @param string message
//     * @param string fieldName
//     * @return this
//     * @throws AssertionFailedException
//     */
//    public function after(afterDate, string message="", string fieldName="")
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->notEmpty(message, fieldName);
//        if unlikely ( strtotime(this->value) === false && strtotime(afterDate) === false && strtotime(this->value) < strtotime(afterDate) )
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' is not a date, comparison date is not a date or value is not before comparison date.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_DATE, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }



    public function integerish(string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely is_object(this->value) || strval(intval(this->value)) != this->value || is_bool(this->value) || is_null(this->value)
        {
            throw this->getException(Asrt::INVALID_INTEGERISH, message, "Value '%s' is not an integer or a number castable to integer.", fieldName);
        }

        return this;
    }



    public function isBool(string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely ( ! is_bool(this->value) )
        {
            throw this->getException(Asrt::INVALID_BOOLEAN, message, "Value '%s' is not a boolean.", fieldName);
        }

        return this;
    }


    public function scalar(string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely ! is_scalar(this->value)
        {
            throw this->getException(Asrt::INVALID_SCALAR, message, "Value '%s' is not a scalar.", fieldName);
        }

        return this;
    }


    public function notEmpty(string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely ( is_object(this->value) && empty (array)this->value ) || empty this->value
        {
            throw this->getException(Asrt::VALUE_EMPTY, message, "Value '%s' is empty, but non empty value was expected.", fieldName);
        }

        return this;
    }


    public function noContent(string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely ! empty this->value
        {
            throw this->getException(Asrt::VALUE_NOT_EMPTY, message, "Value '%s' is not empty, but empty value was expected.", fieldName);
        }

        return this;
    }


    public function notNull(string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely this->value === null
        {
            throw this->getException(Asrt::VALUE_NULL, message, "Value '%s' is null, but non null value was expected.", fieldName);
        }

        return this;
    }


    public function isString(string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely ! is_string(this->value)
        {
            throw this->getException(Asrt::INVALID_STRING, message, "Value '%s' expected to be string, type " . gettype(this->value) . " given.", fieldName);
        }

        return this;
    }


    public function regex(string pattern, string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        this->isString(message, fieldName);
        if unlikely ! preg_match(pattern, this->value)
        {
            throw this->getException(Asrt::INVALID_REGEX, message, "Value '%s' does not match expression.", fieldName, ["pattern": pattern]);
        }

        return this;
    }

//    /**
//     * Assert that value is a valid IP address.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function ipAddress(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isString(message, fieldName);
//        pattern   = "/^(([0-9]|[1-9][0-9]|1[0-9]{2}|2[0-4][0-9]|25[0-5])\.){3}([0-9]|[1-9][0-9]|1[0-9]{2}|2[0-4][0-9]|25[0-5])/";
//        if unlikely ! preg_match(pattern, this->value)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' was expected to be a valid IP Address",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_IP_ADDRESS, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value does not match a provided Regex.
//     *
//     * @param string pattern
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function notRegex(string pattern, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isString(message, fieldName);
//        if unlikely ( preg_match(pattern, this->value) )
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' does not match expression.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_REGEX, fieldName, ["pattern": pattern]);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is a string and has a character count which is equal to a given length.
//     *
//     * @param int    length
//     * @param string message
//     * @param string fieldName
//     * @param string encoding
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function length(int length, string message="", string fieldName="", string encoding="utf8") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isString(message, fieldName);
//        if unlikely ( mb_strlen(this->value, encoding) !== length )
//        {
//            message    = message ?: this->overrideError;
//            message    = sprintf(
//                message ?: "Value '%s' has to be %d exactly characters long, but length is %d.",
//                this->stringify(this->value),
//                length,
//                mb_strlen(this->value, encoding)
//            );
//            constraints = ["length": length, "encoding": encoding];
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_LENGTH, fieldName, constraints);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }


    public function minLength(int minLength, string message="", string fieldName="", string encoding="utf8") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        this->isString(message, fieldName);
        if unlikely mb_strlen(this->value, encoding) < minLength
        {
            throw this->getException(Asrt::INVALID_MIN_LENGTH, message, "Value '%s' is too short, it should have more than " . minLength . " characters, but only has " . mb_strlen(this->value, encoding) . " characters.", fieldName, ["min_length": minLength, "encoding": encoding]);
        }

        return this;
    }


    public function maxLength(int maxLength, string message="", string fieldName="", string encoding="utf8") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        this->isString(message, fieldName);
        if unlikely mb_strlen(this->value, encoding) > maxLength
        {
            throw this->getException(Asrt::INVALID_MAX_LENGTH, message,"Value '%s' is too long, it should have no more than ". maxLength ." characters, but has " . mb_strlen(this->value, encoding) . " characters.", fieldName, ["max_length": maxLength, "encoding": encoding]);
        }

        return this;
    }


    public function betweenLength(int minLength, int maxLength, string message="", string fieldName="", string encoding="utf8") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        this->isString(message, fieldName);
        this->minLength(minLength, message, fieldName, encoding);
        this->maxLength(maxLength, message, fieldName, encoding);

        return this;
    }


    public function startsWith(string needle, string message="", string fieldName="", string encoding="utf8") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        this->isString(message, fieldName);
        if unlikely mb_strpos(this->value, needle, 0, encoding) !== 0
        {
            throw this->getException(Asrt::INVALID_STRING_START, message, "Value '%s' does not start with '" . this->stringify(needle) . "'.", fieldName, ["needle": needle, "encoding": encoding]);
        }

        return this;
    }



    public function endsWith(string needle, string message="", string fieldName="", string encoding="utf8") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        this->isString(message, fieldName);
        var stringPosition      = 0;
        let stringPosition      = mb_strlen(this->value, encoding) - mb_strlen(needle, encoding);
        if unlikely mb_strripos(this->value, needle, 0 , encoding) !== stringPosition
        {
            throw this->getException(Asrt::INVALID_STRING_END, message, "Value '%s' does not end with '" . needle . "'.", fieldName, ["needle": needle, "encoding": encoding]);
        }

        return this;
    }


    public function contains(string needle, string message="", string fieldName="", string encoding="utf8") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        this->isString(message, fieldName);
        if unlikely mb_strpos(this->value, needle, 0, encoding) === false
        {
            throw this->getException(Asrt::INVALID_STRING_CONTAINS, message, "Value '%s' does not contain '" . needle . "'.", fieldName, ["needle": needle, "encoding": encoding]);
        }

        return this;
    }


    public function choice(array choices, string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely ! in_array(this->value, choices, true)
        {
            var idx                     = 0;
            var choice                  = "";
            for idx, choice in choices
            {
                let choices[idx]            = this->stringify(choice);
            }
            throw this->getException(Asrt::INVALID_CHOICE, message, "Value '%s' is not an element of the valid values: '" . implode(", ", choices) . ".", fieldName, ["choices": choices]);
        }

        return this;
    }

//    /**
//     * Alias of {@see choice()}
//     *
//     * @param array  choices
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function inArray(array choices, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->choice(choices, message, fieldName);
//
//        return this;
//    }



    public function numeric(string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely ! is_numeric(this->value)
        {
            throw this->getException(Asrt::INVALID_NUMERIC, message, "Value '%s' is not numeric.", fieldName);
        }

        return this;
    }


    public function nonEmptyArray(string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        this->isArray(message, fieldName);
        if unlikely empty this->value
        {
            throw this->getException(Asrt::INVALID_NOT_BLANK, message, "Value '%s' is not a non-empty array.", fieldName);
        }

        return this;
    }


    public function nonEmptyInt(string message="", string fieldName="") -> <Asrt>
    {
        var msg                 = message;
        let msg                 = msg ? msg : "Value '%s' is not a non-empty integer.";

        return this->isInt(message, fieldName)->notEmpty(message, fieldName);
    }


    public function nonEmptyString(string message="", string fieldName="") -> <Asrt>
    {
        var msg                 = message;
        let msg                 = msg ? msg : "Value '%s' is not a non-empty string.";

        return this->isString(message, fieldName)->notEmpty(message, fieldName);
    }


    public function isArray(string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely ! is_array(this->value)
        {
            throw this->getException(Asrt::INVALID_ARRAY, message, "Value '%s' is not an array.", fieldName);
        }

        return this;
    }

    /**
     * Assert that value is an array or a traversable object.
     *
     * @param string message
     * @param string fieldName
     * @return Assert
     * @throws AssertionFailedException
     */
    public function isTraversable(string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely ! is_array(this->value) && typeof this->value !== "object" && this->value instanceof \Datetime
        {
            throw this->getException(Asrt::INVALID_TRAVERSABLE, message, "Value '%s' is not an array and does not implement Traversable.", fieldName);
        }

        return this;
    }

//    /**
//     * Assert that value is an array or an array-accessible object.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function isArrayAccessible(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely ! is_array(this->value) && !this->value instanceof \ArrayAccess
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' is not an array and does not implement ArrayAccess.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_ARRAY_ACCESSIBLE, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//

    public function keyExists(var key, string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        this->isArray(message, fieldName);
        if unlikely ! array_key_exists(key, this->value)
        {
            throw this->getException(Asrt::INVALID_KEY_EXISTS, message, "Array does not contain an element with key '%s'", fieldName, ["key": key]);
        }

        return this;
    }


//    public function keysExist(array keys, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isArray(message, fieldName);
//        foreach ( keys as key )
//        {
//            if unlikely ! array_key_exists(key, this->value)
//            {
//                message = message
//                    ?: sprintf(
//                        "Array does not contain an element with key '%s'",
//                        this->stringify(key)
//                    );
//                throw this->createException(message, this->overrideCode ?: Asrt::INVALID_KEYS_EXIST, fieldName, ["key": key]);
//                throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//            }
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that a property (key) exists in the values array.
//     *
//     * @param string|integer key
//     * @param string|null    message
//     * @param string|null    fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function propertyExists(key, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isObject(message, fieldName);
//        if unlikely ! property_exists(this->value, key) && !isset( this->value->{key} )
//        {
//            message = message
//                ?: sprintf(
//                    "Object does not contain a property with key '%s'",
//                    this->stringify(key)
//                );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_PROPERTY_EXISTS, fieldName, ["key": key]);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that properties (keys) exist in the values array.
//     *
//     * @param array  keys
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function propertiesExist(array keys, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isObject(message, fieldName);
//        foreach ( keys as key )
//        {
//            // Using isset to allow resolution of magically defined properties
//            if unlikely ! property_exists(this->value, key) && !isset( this->value->{key} )
//            {
//                message = message
//                    ?: sprintf(
//                        "Object does not contain a property with key '%s'",
//                        this->stringify(key)
//                    );
//                throw this->createException(message, this->overrideCode ?: Asrt::INVALID_PROPERTIES_EXIST, fieldName, ["key": key]);
//                throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//            }
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is valid utf8.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function utf8(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isString(message, fieldName);
//        if unlikely mb_detect_encoding(this->value, "UTF-8", true) !== "UTF-8"
//        {
//            message = message
//                ?: sprintf(
//                    "Value '%s' was expected to be a valid UTF8 string",
//                    this->stringify(this->value)
//                );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_UTF8, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//
//    /**
//     * Assert that value is valid ascii.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function ascii(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isString(message, fieldName);
//        if unlikely ! preg_match("/^[ -~]+/", this->value)
//        {
//            message = message
//                ?: sprintf(
//                    "Value '%s' was expected to be a valid ASCII string",
//                    this->stringify(this->value)
//                );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_ASCII, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that key exists in an array/array-accessible object
//     * (using isset()).
//     *
//     * @param string|integer key
//     * @param string|null    message
//     * @param string|null    fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function keyIsset(key, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isArrayAccessible(message, fieldName);
//        if unlikely ! isset( this->value[key] )
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "The element with key '%s' was not found",
//                this->stringify(key)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_KEY_ISSET, fieldName, ["key": key]);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that key exists in an array/array-accessible object
//     * and its value is not empty.
//     *
//     * @param string|integer key
//     * @param string|null    message
//     * @param string|null    fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function notEmptyKey(key, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->keyIsset(key, message, fieldName);
//        Asrt::that(this->value[key])->setExceptionClass(this->exceptionClass)->notEmpty(message, fieldName);
//
//        return this;
//    }
//
//    /**
//     * Assert that value is not blank.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function notBlank(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely false === this->value || ( empty( this->value ) && "0" != this->value )
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' is blank, but was expected to contain a value.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_NOT_BLANK, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is an instance of a given class-name.
//     *
//     * @param string className
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function isInstanceOf(string className, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely ! ( this->value instanceof className )
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Class '%s' was expected to be instanceof of '%s' but is not.",
//                this->stringify(this->value),
//                className
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_INSTANCE_OF, fieldName, ["class": className]);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is not an instance of given class-name.
//     *
//     * @param string className
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function notIsInstanceOf(string className, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely this->value instanceof className
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Class '%s' was not expected to be instanceof of '%s'.",
//                this->stringify(this->value),
//                className
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_NOT_INSTANCE_OF, fieldName, ["class": className]);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is a subclass of given class-name.
//     *
//     * @param string className
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function subclassOf(string className, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely ! is_subclass_of(this->value, className)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Class '%s' was expected to be subclass of '%s'.",
//                this->stringify(this->value),
//                className
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_SUBCLASS_OF, fieldName, ["class": className]);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }


    public function range(float minValue, float maxValue, string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        this->numeric(message, fieldName);
        if unlikely this->value < minValue || this->value > maxValue
        {
            let message = sprintf(
                message,
                this->stringify(this->value),
                this->stringify(minValue),
                this->stringify(maxValue)
            );

            throw this->getException(Asrt::INVALID_RANGE, message, "Number '%s' was expected to be at least '%d' and at most '%d'.", fieldName, ["min": minValue, "max": maxValue]);
        }

        return this;
    }


//    public function min(int minValue, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->numeric(message, fieldName);
//        if unlikely this->value < minValue
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Number '%s' was expected to be at least '%d'.",
//                this->stringify(this->value),
//                this->stringify(minValue)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_MIN, fieldName, ["min": minValue]);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is smaller than or equal to a given upper limit.
//     *
//     * @param int    maxValue
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function max(int maxValue, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->numeric(message, fieldName);
//        if unlikely this->value > maxValue
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Number '%s' was expected to be at most '%d'.",
//                this->stringify(this->value),
//                this->stringify(maxValue)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_MAX, fieldName, ["max": maxValue]);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is a file that exists.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function file(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isString(message, fieldName);
//        this->notEmpty(message, fieldName);
//        if unlikely ! is_file(this->value)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "File '%s' was expected to exist.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_FILE, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is a file or directory that exists.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function fileOrDirectoryExists(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isString(message, fieldName);
//        this->notEmpty(message, fieldName);
//        if unlikely ! file_exists(this->value)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "File or directory '%s' was expected to exist.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_FILE_OR_DIR, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is a directory that exists.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function directory(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isString(message, fieldName);
//        if unlikely ! is_dir(this->value)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Path '%s' was expected to be a directory.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_DIRECTORY, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is something readable.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function readable(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isString(message, fieldName);
//        if unlikely ! is_readable(this->value)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Path '%s' was expected to be readable.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_READABLE, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is something writeable.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function writeable(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isString(message, fieldName);
//        if unlikely ! is_writeable(this->value)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Path '%s' was expected to be writeable.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_WRITEABLE, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is a valid email address (using input_filter/FILTER_VALIDATE_EMAIL).
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function email(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isString(message, fieldName);
//        if unlikely ! filter_var(this->value, FILTER_VALIDATE_EMAIL)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' was expected to be a valid e-mail address.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_EMAIL, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is a valid email prefix.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function emailPrefix(string message="", string fieldName="") -> <Asrt>
//    {
//        this->value(this->value . "@example.com");
//
//        return this->email(message, fieldName);
//    }
//
//    /**
//     * Assert that value is a valid URL.
//     *
//     * This code snipped was taken from the Symfony project and modified to the special demands of this method.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     *
//     *
//     * @link https://github.com/symfony/Validator/blob/master/Constraints/UrlValidator.php
//     * @link https://github.com/symfony/Validator/blob/master/Constraints/Url.php
//     */
//    public function url(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isString(message, fieldName);
//        protocols = ["http", "https"];
//        pattern   = "~^
//            (%s)://                                 # protocol
//            (
//                ([\pL\pN\pS-]+\.)+[\pL]+                   # a domain name
//                    |                                     #  or
//                \d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}      # a IP address
//                    |                                     #  or
//                \[
//                    (?:(?:(?:(?:(?:(?:(?:[0-9a-f]{1,4})):){6})(?:(?:(?:(?:(?:[0-9a-f]{1,4})):(?:(?:[0-9a-f]{1,4})))|(?:(?:(?:(?:(?:25[0-5]|(?:[1-9]|1[0-9]|2[0-4])?[0-9]))\.){3}(?:(?:25[0-5]|(?:[1-9]|1[0-9]|2[0-4])?[0-9])))))))|(?:(?:::(?:(?:(?:[0-9a-f]{1,4})):){5})(?:(?:(?:(?:(?:[0-9a-f]{1,4})):(?:(?:[0-9a-f]{1,4})))|(?:(?:(?:(?:(?:25[0-5]|(?:[1-9]|1[0-9]|2[0-4])?[0-9]))\.){3}(?:(?:25[0-5]|(?:[1-9]|1[0-9]|2[0-4])?[0-9])))))))|(?:(?:(?:(?:(?:[0-9a-f]{1,4})))?::(?:(?:(?:[0-9a-f]{1,4})):){4})(?:(?:(?:(?:(?:[0-9a-f]{1,4})):(?:(?:[0-9a-f]{1,4})))|(?:(?:(?:(?:(?:25[0-5]|(?:[1-9]|1[0-9]|2[0-4])?[0-9]))\.){3}(?:(?:25[0-5]|(?:[1-9]|1[0-9]|2[0-4])?[0-9])))))))|(?:(?:(?:(?:(?:(?:[0-9a-f]{1,4})):){0,1}(?:(?:[0-9a-f]{1,4})))?::(?:(?:(?:[0-9a-f]{1,4})):){3})(?:(?:(?:(?:(?:[0-9a-f]{1,4})):(?:(?:[0-9a-f]{1,4})))|(?:(?:(?:(?:(?:25[0-5]|(?:[1-9]|1[0-9]|2[0-4])?[0-9]))\.){3}(?:(?:25[0-5]|(?:[1-9]|1[0-9]|2[0-4])?[0-9])))))))|(?:(?:(?:(?:(?:(?:[0-9a-f]{1,4})):){0,2}(?:(?:[0-9a-f]{1,4})))?::(?:(?:(?:[0-9a-f]{1,4})):){2})(?:(?:(?:(?:(?:[0-9a-f]{1,4})):(?:(?:[0-9a-f]{1,4})))|(?:(?:(?:(?:(?:25[0-5]|(?:[1-9]|1[0-9]|2[0-4])?[0-9]))\.){3}(?:(?:25[0-5]|(?:[1-9]|1[0-9]|2[0-4])?[0-9])))))))|(?:(?:(?:(?:(?:(?:[0-9a-f]{1,4})):){0,3}(?:(?:[0-9a-f]{1,4})))?::(?:(?:[0-9a-f]{1,4})):)(?:(?:(?:(?:(?:[0-9a-f]{1,4})):(?:(?:[0-9a-f]{1,4})))|(?:(?:(?:(?:(?:25[0-5]|(?:[1-9]|1[0-9]|2[0-4])?[0-9]))\.){3}(?:(?:25[0-5]|(?:[1-9]|1[0-9]|2[0-4])?[0-9])))))))|(?:(?:(?:(?:(?:(?:[0-9a-f]{1,4})):){0,4}(?:(?:[0-9a-f]{1,4})))?::)(?:(?:(?:(?:(?:[0-9a-f]{1,4})):(?:(?:[0-9a-f]{1,4})))|(?:(?:(?:(?:(?:25[0-5]|(?:[1-9]|1[0-9]|2[0-4])?[0-9]))\.){3}(?:(?:25[0-5]|(?:[1-9]|1[0-9]|2[0-4])?[0-9])))))))|(?:(?:(?:(?:(?:(?:[0-9a-f]{1,4})):){0,5}(?:(?:[0-9a-f]{1,4})))?::)(?:(?:[0-9a-f]{1,4})))|(?:(?:(?:(?:(?:(?:[0-9a-f]{1,4})):){0,6}(?:(?:[0-9a-f]{1,4})))?::))))
//                \]  # a IPv6 address
//            )
//            (:[0-9]+)?                              # a port (optional)
//            (/?|/\S+)                               # a /, nothing or a / with something
//        ~ixu";
//        pattern   = sprintf(pattern, implode("|", protocols));
//        if unlikely ! preg_match(pattern, this->value)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' was expected to be a valid URL starting with http or https",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_URL, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is domain name.
//     *
//     * This code snipped was taken from the Symfony project and modified to the special demands of this method.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     *
//     */
//    public function domainName(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isString(message, fieldName);
//        pattern   = "/^[a-z0-9]+([\-\.]{1}[a-z0-9]+)*\.[a-z]{2,6}/";
//        if unlikely ! preg_match(pattern, this->value)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' was expected to be a valid domain name",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_DOMAIN_NAME, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that string is Australian Mobile Number
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function ausMobile(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->isString(message, fieldName);
//        if unlikely ! static::isAusMobile(this->value)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message
//                    ?: "Value '%s' is not an australian mobile number.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_AUS_MOBILE, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * @param string value
//     * @return bool
//     */
//    public static function isAusMobile(string value) : bool
//    {
//        value                  = trim(str_replace(" ", "", value));
//        value                  = preg_replace("/^\+61/", "0", value);
//
//        return preg_match("/^04[0-9]{8}/", value) ? true : false;
//    }
//
//    /**
//     * Assert that value is alphanumeric.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function alnum(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        try
//        {
//            this->regex("(^([a-zA-Z]{1}[a-zA-Z0-9]*))", message, fieldName);
//        }
//        catch (AssertionFailedException e)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message
//                    ?: "Value '%s' is not alphanumeric, starting with letters and containing only letters and numbers.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_ALNUM, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is boolean True.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function true(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely this->value !== true
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' is not TRUE.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_TRUE, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is boolean True.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function truthy(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely ! this->value
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' is not truthy.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_TRUE, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }

    /**
     * Assert that value is boolean False.
     *
     * @param string message
     * @param string fieldName
     * @return Assert
     * @throws AssertionFailedException
     */
    public function isFalse(string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely this->value !== false
        {
            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
        }

        return this;
    }

//    /**
//     * Assert that value is not boolean False.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function notFalse(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely this->value === false
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' is not FALSE.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_NOT_FALSE, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that the class exists.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function classExists(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely ! class_exists(this->value)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Class '%s' does not exist.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_CLASS, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * @param string interfaceName
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     * @throws \ReflectionException
//     */
//    public function implementsInterface(string interfaceName, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        reflection = new \ReflectionClass(this->value);
//        if unlikely ! reflection->implementsInterface(interfaceName)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Class '%s' does not implement interface '%s'.",
//                this->stringify(this->value),
//                this->stringify(interfaceName)
//            );
//
//            throw this->createException(message, Asrt::INTERFACE_NOT_IMPLEMENTED, fieldName, ["interface": interfaceName]);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is a valid json string.
//     *
//     * NOTICE:
//     * Since this does a json_decode to determine its validity
//     * you probably should consider, when using the variable
//     * content afterwards, just to decode and check for yourself instead
//     * of using this assertion.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function isJsonString(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if null === json_decode(this->value) && JSON_ERROR_NONE !== json_last_error()
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' is not a valid JSON string.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_JSON_STRING, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is a valid UUID.
//     *
//     * Uses code from {@link https://github.com/ramsey/uuid} that is MIT licensed.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function uuid(string message="", string fieldName="") -> <Asrt>
//    {
//        if unlikely this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->value = str_replace(["urn:", "uuid:", "{", "}"], "", this->value);
//        if unlikely this->value === "00000000-0000-0000-0000-000000000000"
//        {
//            return this;
//        }
//        if unlikely ! preg_match("/^[0-9A-Fa-f]{8}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{12}/", this->value)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' is not a valid UUID.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_UUID, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//    /**
//     * Assert that value is a valid samAccountName (in line with Active
//     * directory sAMAccountName restrictions for users).
//     *
//     * From: @link https://social.technet.microsoft.com/wiki/contents/articles/11216.active-directory-requirements-for-creating-objects.aspx#Objects_with_sAMAccountName_Attribute
//     *      The schema allows 256 characters in sAMAccountName values. However, the system limits sAMAccountName to
//     *      20 characters for user objects and 16 characters for computer objects. The following characters are not
//     *      allowed in sAMAccountName values: " [ ] : ; | = + * ? < > / \ ,
//     *      You cannot logon to a domain using a sAMAccountName that includes the "@" character. If a user has a
//     *      sAMAccountName with this character, they must logon using their userPrincipalName (UPN).
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function samAccountName(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        try
//        {
//            this->regex("/^([a-z0-9]{4,20})/", message, fieldName);
//        }
//        catch (AssertionFailedException e)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' is not a valid samAccountName.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_SAMACCOUNTNAME, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is a valid userPrincipalName.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function userPrincipalName(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        try
//        {
//            this->email(message, fieldName);
//        }
//        catch (AssertionFailedException e)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message
//                    ?: "Value '%s' is not a valid userPrincipalName.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_USERPRINCIPALNAME, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is a valid a json-friendly UNC path. (e.g. \\\\someserver\\somelocation)
//     *
//     * @param string message
//     * @param string fieldName
//     * @calls regex
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function unc(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        try
//        {
//            this->regex("/^\\\\\\\\[a-zA-Z0-9\.\-_]{1,}(\\\\[a-zA-Z0-9\-_]{1,}){1,}[\]{0,1}/", message, fieldName);
//        }
//        catch (AssertionFailedException e)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' is not a valid UNC path.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_UNC_PATH, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that value is a valid drive letter. (e.g. "H:")
//     *
//     * @param string message
//     * @param string fieldName
//     * @calls regex
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function driveLetter(string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        try
//        {
//            this->regex("/^[a-zA-Z]:/", message, fieldName);
//        }
//        catch (AssertionFailedException e)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' is not a valid drive letter.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_DRIVE_LETTER, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that the given string is a valid UUID
//     *
//     * Uses code from {@link https://github.com/ramsey/uuid} that is MIT licensed.
//     *
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function isni(string message="", string fieldName="")
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely ! preg_match("/^[0-9]{4}-[0-9]{4}-[0-9]{4}-[0-9]{3}[0-9X]{1}/", this->value)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "Value '%s' is not a valid ISNI.",
//                this->stringify(this->value)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_ISNI, fieldName);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }
//
//    /**
//     * Assert that the count of countable is equal to count.
//     *
//     * @param int    count
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function count(int count, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        if unlikely count !== count(this->value)
//        {
//            message = message ?: this->overrideError;
//            message = sprintf(
//                message ?: "List does not contain exactly '%d' elements.",
//                this->stringify(this->value),
//                this->stringify(count)
//            );
//
//            throw this->createException(message, this->overrideCode ?: Asrt::INVALID_COUNT, fieldName, ["count": count]);
//            throw this->getException(Asrt::INVALID_FALSE, message, "Value '%s' is not FALSE.", fieldName);
//        }
//
//        return this;
//    }


    protected function doAllOrNullOr(func, args) -> boolean
    {
        if unlikely this->nullOr && is_null(this->value)
        {
            return true;
        }
        if this->emptyOr && empty(this->value)
        {
            return true;
        }
        if unlikely this->all && Asrt::that(this->value)->setExceptionClass(this->getExceptionClass())->isTraversable()
        {
            var value;
            for value in this->value
            {
                var obj = Asrt::that(value)
                                ->setExceptionClass(this->getExceptionClass(""))
                                ->fieldName(this->getFieldName(""))
                                ->code(this->getCode(0))
                                ->error(this->getError(""));
                call_user_func_array([obj, func], args);
            }

            return true;
        }
        if unlikely this->nullOr && is_null(this->value)
        {
            return true;
        }
        if this->emptyOr && empty(this->value)
        {
            return true;
        }

        return false;
    }

//    /**
//     * Assert if values array has every choice as key and that this choice has content.
//     *
//     * @param array  choices
//     * @param string message
//     * @param string fieldName
//     * @return Assert
//     * @throws AssertionFailedException
//     */
//    public function choicesNotEmpty(array choices, string message="", string fieldName="") -> <Asrt>
//    {
//        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
//        {
//            return this;
//        }
//        this->notEmpty(message, fieldName);
//        foreach ( choices as choice )
//        {
//            this->notEmptyKey(choice, message, fieldName);
//        }
//
//        return this;
//    }


    public function methodExists(var obj, string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        Asrt::that(obj)->setExceptionClass(this->exceptionClass)->isObject(message, fieldName);
        if unlikely ! method_exists(obj, this->value)
        {
            throw this->getException(Asrt::INVALID_METHOD, message, "Expected '%s' does not a exist in provided object.", fieldName);
        }

        return this;
    }


    public function isObject(string message="", string fieldName="") -> <Asrt>
    {
        if this->doAllOrNullOr(__FUNCTION__, func_get_args())
        {
            return this;
        }
        if unlikely ! is_object(this->value)
        {
            throw this->getException(Asrt::INVALID_OBJECT, message, "Provided '%s' is not a valid object.", fieldName);
        }

        return this;
    }


    private function stringify(var value) -> string
    {
        if unlikely typeof value === "boolean"
        {
            return value ? "<TRUE>" : "<FALSE>";
        }
        if typeof value === "integer" || typeof value === "float" || typeof value === "string"
        {
            var val             = "";
            if typeof value !== "string"
            {
                let val             = (string)value;
            }
            if strlen(val) > 100
            {
                let val             = substr(val, 0, 97) . "...";
            }

            return val;
        }
        if typeof value === "array"
        {
            return "<ARRAY>";
        }
        if typeof value === "object"
        {
            return get_class(value);
        }
        if is_resource(value)
        {
            return "<RESOURCE>";
        }
        if value === null
        {
            return "<NULL>";
        }

        return "unknown";
    }
}

