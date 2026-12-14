package org.molgenis.armadillo.config;

import java.util.List;

/** Thrown at startup when the config files contain keys Armadillo does not recognise. */
class UnknownConfigKeysException extends RuntimeException {

  UnknownConfigKeysException(List<String> problems) {
    super(String.join("\n", problems));
  }
}
