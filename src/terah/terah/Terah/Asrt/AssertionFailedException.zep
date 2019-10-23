namespace Terah\Asrt;

use \stdClass;

/**
 * Assert
 *
 * LICENSE
 *
 * This source file is subject to the new BSD license that is bundled
 * with this package in the file LICENSE.txt.
 * If you did not receive a copy of the license and are unable to
 * obtain it through the world-wide-web, please send an email
 * to terry@terah.com.au so I can send you a copy immediately.
 */

/**
 * AssertionFailedException
 *
 * @author Benjamin Eberlei <kontakt@beberlei.de>
 * @author Terry Cullen <terry@terah.com.au>
 *
 */
class AssertionFailedException extends \Exception
{
    private fieldName;
    private value;
    private constraints;
    private level;
    private propertyPath;
    private location;

    public function __construct(string message, int code, string fieldName="", value="", array constraints=[], string level="critical", string propertyPath="")
    {
        parent::__construct(message, code);
        let this->fieldName     = fieldName;
        let this->value         = value;
        let this->constraints   = constraints;
        let this->level         = level;
        let this->propertyPath  = propertyPath;

        var stackTrace          = this->getTrace();
        var idx                 = 0;
        var point               = [];
        for idx, point in stackTrace {

            var className           = "";
            if ! empty point["class"] {

                let className           = point["class"];
            }
            if ( className !== "\\Terah\Asrt\Asrt" )
            {
                if ! empty stackTrace[idx - 1] {

                    let this->location  = (object)stackTrace[idx - 1];
                }
                else
                {
                    let this->location  = (object)point;
                }

                break;
            }
        }
    }

    /**
     * Get the field name that was set for the assertion object.
     *
     * @return string
     */
    public function getFieldName() -> string
    {
        return this->fieldName;
    }

    /**
     * Get the value that caused the assertion to fail.
     *
     * @return mixed
     */
    public function getValue()
    {
        return this->value;
    }

    /**
     * Get the constraints that applied to the failed assertion.
     *
     * @return array
     */
    public function getConstraints() -> array
    {
        return this->constraints;
    }

    /**
     * Get the error level.
     *
     * @return string
     */
    public function getLevel() -> string
    {
        if this->level {

            return this->level;
        }

        return "critical";
    }

    /**
     * User controlled way to define a sub-property causing
     * the failure of a currently asserted objects.
     *
     * Useful to transport information about the nature of the error
     * back to higher layers.
     *
     * @return string
     */
    public function getPropertyPath() -> string
    {
        if this->propertyPath {

            return this->propertyPath;
        }

        return "General Error";
    }

    /**
     * Get the propertyPath, combined with the calling file and line location.
     *
     * @return string
     */
    public function getPropertyPathAndCallingLocation() -> string
    {
        return this->getPropertyPath() . " in " . this->getCallingFileAndLine();
    }

    /**
     * Get the calling file and line from where the failing assertion
     * was called.
     *
     * @return string
     */
    protected function getCallingFileAndLine() -> string
    {
        var stackTrace          = this->getTrace();
        var trace               = [];
        for trace in stackTrace {

            let trace               = (object)trace;
            if ( empty trace->file )
            {
                continue;
            }
            var file                = static::beforeLast(".php", static::afterLast("/", trace->file));
            if ( in_array(file, ["AssertionChain", "Assertion"]) )
            {
                continue;
            }
            return "{trace->file}:{trace->line}";
        }

        return "";
    }

    /**
     * Get the trace location of where the failing assertion
     * was called.
     *
     * @return object
     */
    public function getLocation() -> <stdClass>
    {
        if ( ! this->location )
        {
            return new stdClass();
        }

        return this->location;
    }

    /**
     * @param string needle
     * @param string haystack
     * @param bool returnOriginal
     * @return string
     */
    public static function afterLast(string needle, string haystack, bool returnOriginal=false) -> string
    {
        if ( static::strrevpos(haystack, needle) !== -1 )
        {
            return mb_substr(haystack, static::strrevpos(haystack, needle) + mb_strlen(needle));
        }
        if returnOriginal {

            return haystack;
        }

        return "";
    }

    /**
     * @param string string
     * @param string needle
     * @return int
     */
    public static function strrevpos(string str, string needle) -> int
    {
        var revStr          = mb_strpos(strrev(str), strrev(needle));
        if revStr === false {

            return -1;
        }

        return mb_strlen(str) - revStr - mb_strlen(needle);
    }

    /**
     * @param string needle
     * @param string haystack
     * @return string
     */
    public static function beforeLast(string needle, string haystack) -> string
    {
        var position   = static::strrevpos(haystack, needle);
        if position === -1 {

            return "";
        }

        return mb_substr(haystack, 0, static::strrevpos(haystack, needle));
    }
}