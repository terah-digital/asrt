namespace Terah\Tester;

use Closure;
use Throwable;
use Psr\Log\LoggerInterface as Logger;
use Terah\Asrt\Asrt;

class Suite
{
    /** @var Closure[] */
    protected suiteUps         = [];

    /** @var Closure[] */
    protected setUps           = [];

    /** @var Closure[] */
    protected tearDowns        = [];

    /** @var Closure[] */
    protected suiteDowns       = [];

    /** @var Test[] */
    protected tests            = [];

    /** @var Closure[] */
    protected fixtureClosures  = [];

    /** @var mixed[] */
    protected fixtures         = [];

    /** @var Logger */
    protected logger           = null;

    /** @var int **/
    protected failedCount      = 0;

    /** @var int */
    protected runCount         = 0;


    public function run(string filter="") -> int
    {
        var filter              = preg_quote(filter, "/");
        var func;
        for func in this->suiteUps
        {
            func->__invoke(this);
        }
        var testCase;
        for testCase in this->tests
        {
            this->runTest(testCase, filter);
        }
        for func in this->suiteDowns
        {
            func->__invoke(this);
        }

        return this->failedTestsCount();
    }


    protected function runTest(<Test> testCase, string filter) -> bool
    {
        var testName            = testCase->getTestName();
        var func;
        var e;
        if filter && ! preg_match("/{filter}/", testName)
        {
            return true;
        }
        let this->runCount++;
        try
        {
            this->getLogger()->info("[{testName}] - Starting...");
            for func in this->setUps
            {
                func->__invoke(this);
            }
            testCase->runTest(this);
            if ( testCase->exceptionType )
            {
                throw new \Exception("The test was suppose to throw a {testCase->exceptionType} exception but didn't");
            }
            for func in this->tearDowns
            {
                func->__invoke(this);
            }
            this->getLogger()->info("[" . testName . "] - " . testCase->getSuccessMessage());
        }
        catch Throwable, e
        {
            var expectedCode        = testCase->getExceptionCode();
            var expectedClass       = testCase->getExceptionType();
            var expectedMsg         = testCase->getExceptionMsg();
            var code                = e->getCode();
            var message             = e->getMessage();
            var exception           = get_class(e);
            var context             = [["testName" : testName], e];
            if ( ! expectedClass &&  ! expectedCode )
            {
                this->getLogger()->error(e->getMessage(), context);
                let this->failedCount++;

                return false;
            }
            if ( expectedCode && expectedCode !== code )
            {
                this->getLogger()->error("Exception code({code}) was expected to be ({expectedCode})", context);
                let this->failedCount++;

                return false;
            }
            if ( expectedMsg && expectedMsg !== message )
            {
                this->getLogger()->error("Exception message({message}) was expected to be ({expectedMsg})", context);
                let this->failedCount++;

                return false;
            }
            if ( expectedClass && expectedClass !== exception )
            {
                this->getLogger()->error("Exception class({exception}) was expected to be ({expectedClass})", context);
                let this->failedCount++;

                return false;
            }
            this->getLogger()->info("[{testName}] - " . testCase->getSuccessMessage());
        }

        return true;
    }


    public function totalTestsRunCount() -> int
    {
        return this->runCount;
    }

    public function failedTestsCount() -> int
    {
        return this->failedCount;
    }


    public function onSuiteStart(<Closure> callback) -> <Suite>
    {
        let this->suiteUps[]    = callback;

        return this;
    }


    public function onSuiteFinish(<Closure> callback) -> <Suite>
    {
        let this->suiteDowns[]  = callback;

        return this;
    }


    public function setUp(<Closure> callback) -> <Suite>
    {
        let this->setUps[]      = callback;

        return this;
    }


    public function tearDown(<Closure> callback) -> <Suite>
    {
        let this->tearDowns[]   = callback;

        return this;
    }


    public function test(string testName, <Closure> test, string successMessage="", int exceptionCode=0, string exceptionClass="", string exceptionMsg="") -> <Suite>
    {
        let this->tests[]       = new Test(testName, test, successMessage, exceptionCode, exceptionClass, exceptionMsg);

        return this;
    }


    public function fixture(string fixtureName, <Closure> value) -> <Suite>
    {
        let this->fixtureClosures[fixtureName] = value;

        return this;
    }

    public function getFixture(string fixtureName, bool forceReload=false)
    {
        Asrt::that(this->fixtureClosures)->keyExists(fixtureName, "The fixture ({fixtureName}) does not exist.");

        if ( forceReload || ! array_key_exists(fixtureName, this->fixtures) && is_callable(this->fixtureClosures[fixtureName]) )
        {
            let this->fixtures[fixtureName] = this->fixtureClosures[fixtureName]->__invoke(this);
        }
        Asrt::that(this->fixtures)->keyExists(fixtureName, "The fixture with the key ({fixtureName}) does not exist.");

        return this->fixtures[fixtureName];
    }

    public function setLogger(<Logger> logger) -> <Suite>
    {
        let this->logger        = logger;

        return this;
    }


    public function getLogger() -> <Logger>
    {
        if ( ! this->logger )
        {
            // let this->logger        = new Logger();
        }

        return this->logger;
    }

}