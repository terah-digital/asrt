<?php

namespace Terah\Tester;

use Psr\Log\LoggerInterface;
use Terah\Asrt\Asrt;
use Terah\Logger\Logger;

class Tester
{
    /**
     * @var Suite[]
     */
    protected $suites = array();

    /**
     * @var LoggerInterface logger
     */
    protected $logger;


    /**
     * @param string $fileName
     * @param string $suite
     * @param string $testFilter
     * @param bool $recursive
     */
    public function runTests(string $fileName, string $suite, string $testFilter, bool $recursive)
    {
    }

    /**
     * @param string $name
     * @return Suite
     */
    public function suite(string $name): Suite
    {
    }

    /**
     * @param string $name
     * @param string $testFilter
     * @return array
     */
    public function run(string $name = '', string $testFilter = ''): array
    {
    }

    /**
     * @return \Psr\Log\LoggerInterface
     */
    public function getLogger(): LoggerInterface
    {
    }

    /**
     * @param string $fileName
     * @param bool $recursive
     * @return array
     */
    protected function getTestFiles(string $fileName = '', bool $recursive = false): array
    {
    }

}
