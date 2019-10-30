namespace Terah\Tester;

use Psr\Log\LoggerInterface;
use Terah\Asrt\Asrt;
use Terah\Logger\Logger;

class Tester
{
    /** @var Suite[]  */
    protected suites            = [];

    /** @var LoggerInterface logger */
    protected logger;


    public function runTests(string fileName, string suite, string testFilter, bool recursive) -> void
    {
        var totalFailed         = 0;
        var totalTests          = 0;
        var testFiles           = this->getTestFiles(fileName, recursive);
//
        if empty testFiles
        {
            this->getLogger()->error("No test files found/specified");

            exit(1);
        }
        var fileName;
        for fileName in testFiles
        {
            this->getLogger()->debug("Loading test file " . fileName);
            require(fileName);
        }
        var suiteName;
        for suiteName, _ in this->suites
        {
            if ( suite && suiteName !== suite )
            {
                continue;
            }
            this->getLogger()->debug("Running test file " . fileName);
            var results             = this->run(suiteName, testFilter);
            let totalFailed         = totalFailed + results["totalFailed"];
            let totalTests          = totalTests + results["totalTests"];
        }
        if totalFailed > 0
        {
            this->getLogger()->error(printf("Tests failed - %d of %d tests have failed.", totalFailed, totalTests));

            exit(1);
        }
        this->getLogger()->info(printf("Tests succeeded - %d tests have passed.", totalTests));

        exit(0);
    }




    public function suite(string name) -> <Suite>
    {
        Asrt::that(name)->notEmpty();
        Asrt::that(array_key_exists(name, this->suites))->isFalse("The test with the name (" . name . ") already exists.");
        let this->suites[name]  = new Suite();

        return this->suites[name];
    }

    public function run(string name="", string testFilter="") -> array
    {
        var totalFailed         = 0;
        var totalTests          = 0;

        if ! empty name
        {
            Asrt::that(this->suites)->keyExists(name, "The test suite ({suiteName}) has not been loaded");
            let this->suites        = [];
            let this->suites[name]  = this->suite(name);
        }
        var suite;
        for suite in this->suites
        {
            let totalFailed         = totalFailed + suite->run(testFilter);
            let totalTests          = totalTests + suite->totalTestsRunCount();
        }

        return ["totalFailed" : totalFailed, "totalTests" : totalTests];
    }


    public function getLogger() -> <LoggerInterface>
    {
        if ! this->logger
        {
            let this->logger        = new Logger("php://stdin");
        }

        return this->logger;
    }


    protected function getTestFiles(string fileName="", bool recursive=false) -> array
    {
        if empty fileName
        {
            return [];
        }
        if ! file_exists(fileName)
        {
            this->getLogger()->error(fileName . " does not exist; exiting");

            exit(1);
        }
        let fileName            = realpath(fileName);
        if is_dir(fileName)
        {
            var iterator;
            let iterator            = new \DirectoryIterator(fileName);
            if ( recursive )
            {
                let iterator            = new \RecursiveDirectoryIterator(fileName);
            }
            var testFiles           = [];
            var fileInfo;
            for fileInfo in iterator
            {
                if preg_match("/Suite.php/", fileInfo->getBasename())
                {
                    let testFiles[]         = fileInfo->getPathname();
                }
            }

            return testFiles;
        }
        if ! is_file(fileName)
        {
            this->getLogger()->error(fileName . " is not a file; exiting");

            exit(1);
        }

        return [fileName];
    }
}