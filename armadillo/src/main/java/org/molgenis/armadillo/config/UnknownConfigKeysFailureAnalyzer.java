package org.molgenis.armadillo.config;

import org.springframework.boot.diagnostics.AbstractFailureAnalyzer;
import org.springframework.boot.diagnostics.FailureAnalysis;

/** Shows the unknown config keys in Spring Boot's "application failed to start" report. */
public class UnknownConfigKeysFailureAnalyzer
    extends AbstractFailureAnalyzer<UnknownConfigKeysException> {

  @Override
  protected FailureAnalysis analyze(Throwable rootFailure, UnknownConfigKeysException cause) {
    return new FailureAnalysis(
        "The configuration contains keys Armadillo does not recognise:\n\n" + cause.getMessage(),
        "Fix the indentation or spelling of these keys, or set armadillo.config-check to 'warn' to"
            + " start anyway.",
        cause);
  }
}
