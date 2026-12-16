package edu.cornell.testoutputstream;

import lombok.NonNull;
import java.io.PrintStream;

/**
 * A class allowing the test runner to log its results with clients through a given output stream.
 */
class PrintTestOutputStream implements TestOutputStream {

    /**
     * The output stream.
     */
    private static final PrintStream OUT = System.out;

    @Override
    public void sendTestResult(@NonNull String testName, @NonNull TestResult result, 
            int elapsedTime) {
        OUT.println(testName + " : " + result + " : " + elapsedTime);
    }

    @Override
    public void done() {
        // No-op
    }

    @Override
    public void close() {
        // No-op
    }
}
