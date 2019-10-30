<?php declare(strict_types=1);


namespace Terah\Asrt;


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
    const INVALID_NOT_VALID_REGEX       = 75;

    const EMERGENCY                     = "emergency";
    const ALERT                         = "alert";
    const CRITICAL                      = "critical";
    const ERROR                         = "error";
    const WARNING                       = "warning";
    const NOTICE                        = "notice";
    const INFO                          = "info";
    const DEBUG                         = "debug";

    public static function runValidators(array $validators) : array
    {
        return [];
    }
    
    public static function that($value, string $fieldName='', int $code=0, string $error='', string $level=Asrt::WARNING) : Asrt
    {
        return new Asrt();
    }
    
    public function reset($value) : Asrt
    {
        return $this;
    }
    
    public function value($value) : Asrt
    {
        return $this;
    }
    
    public function nullOr(bool $nullOr = true) : Asrt
    {
        return $this;
    }
    
    public function emptyOr(bool $emptyOr = true) : Asrt
    {
        return $this;
    }
    
    public function all(bool $all = true) : Asrt
    {
        return $this;
    }
    
    public function setExceptionClass(string $exceptionClass) : Asrt
    {
        return $this;
    }
    
    public function code(int $code) : Asrt
    {
        return $this;
    }
    
    public function fieldName(string $fieldName) : Asrt
    {
        return $this;
    }
    
    public function name(string $fieldName) : Asrt
    {
        return $this;
    }
    
    public function level(string $level) : Asrt
    {
        return $this;
    }
    
    public function error(string $error) : Asrt
    {
        return $this;
    }
    
    public function propertyPath(string $propertyPath) : Asrt
    {
        return $this;
    }
    
    public function eq($value2, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function greaterThan($value2, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function greaterThanOrEq($value2, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function lessThan($value2, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function lessThanOrEq($value2, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function same($value2, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function notEq($value2, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function isCallable(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function notSame($value2, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function id(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function unsignedInt(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function flag(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function status(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function nullOrId(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function allIds(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }

    public function isInt(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function isFloat(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function digit(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function date(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function dateRange(string $dateMin, string $dateMax, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function after($afterDate, string $message='', string $fieldName='')
    {
        return $this;
    }
    
    public function integerish(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function isBool(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function scalar(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function notEmpty(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function noContent(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function notNull(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function isString(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function regex(string $pattern, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function ipAddress(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function notRegex(string $pattern, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function length(int $length, string $message='', string $fieldName='', string $encoding='utf8') : Asrt
    {
        return $this;
    }
    
    public function minLength(int $minLength, string $message='', string $fieldName='', string $encoding='utf8') : Asrt
    {
        return $this;
    }
    
    public function maxLength(int $maxLength, string $message='', string $fieldName='', string $encoding='utf8') : Asrt
    {
        return $this;
    }
    
    public function betweenLength(int $minLength, int $maxLength, string $message='', string $fieldName='', string $encoding='utf8') : Asrt
    {
        return $this;
    }
    
    public function startsWith(string $needle, string $message='', string $fieldName='', string $encoding='utf8') : Asrt
    {
        return $this;
    }
    
    public function endsWith(string $needle, string $message='', string $fieldName='', string $encoding='utf8') : Asrt
    {
        return $this;
    }
    
    public function contains(string $needle, string $message='', string $fieldName='', string $encoding='utf8') : Asrt
    {
        return $this;
    }
    
    public function choice(array $choices, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function inArray(array $choices, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function numeric(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function nonEmptyArray(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function nonEmptyInt(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function nonEmptyString(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function isArray(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function isTraversable(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function isArrayAccessible(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function keyExists($key, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function keysExist(array $keys, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function propertyExists($key, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function propertiesExist(array $keys, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function utf8(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function ascii(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function keyIsset($key, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function notEmptyKey($key, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function notBlank(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function isInstanceOf(string $className, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function notIsInstanceOf(string $className, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function subclassOf(string $className, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function range(float $minValue, float $maxValue, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function min(int $minValue, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function max(int $maxValue, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function file(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function fileOrDirectoryExists(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function directory(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function readable(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function writeable(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function email(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function emailPrefix(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function url(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function domainName(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function ausMobile(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public static function isAusMobile(string $value) : bool
    {
        return true;
    }
    
    public function alnum(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function isTrue(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function truthy(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function isFalse(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function notFalse(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function classExists(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function implementsInterface(string $interfaceName, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function isJsonString(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function uuid(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function samAccountName(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function userPrincipalName(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function unc(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function driveLetter(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function isni(string $message='', string $fieldName='')
    {
        return $this;
    }
    
    public function count(int $count, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function choicesNotEmpty(array $choices, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function methodExists($object, string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    
    public function isObject(string $message='', string $fieldName='') : Asrt
    {
        return $this;
    }
    

}

class AssertionFailedException extends \Exception
{}

class ValidationFailedException extends \Exception
{}