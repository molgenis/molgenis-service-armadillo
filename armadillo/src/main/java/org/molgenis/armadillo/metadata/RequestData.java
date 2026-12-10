package org.molgenis.armadillo.metadata;

import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.google.auto.value.AutoValue;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.Pattern;

@AutoValue
public abstract class RequestData {
  @JsonProperty("project")
  @Pattern(regexp = "^[a-z0-9][a-z0-9-]{1,61}[a-z0-9]$")
  public abstract String getProject();

  @JsonProperty("object")
  @Pattern(regexp = "^[^/]+/[^/]+$")
  public abstract String getObject();

  @JsonProperty("variables")
  @NotEmpty
  public abstract String getVariables();

  @JsonCreator
  public static RequestData create(
      @JsonProperty("project") String project,
      @JsonProperty("object") String object,
      @JsonProperty("variables") String variables) {
    return new AutoValue_RequestData(project, object, variables);
  }
}
