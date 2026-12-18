package org.molgenis.armadillo.exceptions;

import static java.lang.String.format;
import static org.springframework.http.HttpStatus.NOT_FOUND;

import org.springframework.web.bind.annotation.ResponseStatus;

@ResponseStatus(NOT_FOUND)
public class UnknownWorkspaceException extends RuntimeException {

  public UnknownWorkspaceException(String id) {
    super(format("Workspace '%s' does not exist", id));
  }
}
