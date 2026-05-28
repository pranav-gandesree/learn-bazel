"""Macros for rendering deploy manifests from Bazel."""

load("@bazel_skylib//rules:expand_template.bzl", "expand_template")

def service_config(name, svc, envs, port = "8080"):
    """Render a ConfigMap per env and emit a sh_test that gates each one.

    For envs = ["dev", "prod"] this produces:
      :{name}_dev, :{name}_prod          -> expand_template rules
      :verify_{name}_dev, :verify_{name}_prod -> sh_test gates
      :{name}                             -> filegroup bundling all renders
    """
    render_targets = []
    for env in envs:
        render_name = "{}_{}".format(name, env)
        out_file = "{}_{}.configmap.yaml".format(svc, env)

        expand_template(
            name = render_name,
            template = "//tools/deploy:configmap.yaml.tpl",
            out = out_file,
            substitutions = {
                "{SVC}": svc,
                "{ENV}": env,
                "{PORT}": port,
            },
        )
        render_targets.append(":" + render_name)

        native.sh_test(
            name = "verify_{}_{}".format(name, env),
            srcs = ["//tools/deploy:verify_configmap.sh"],
            args = ["$(rootpath :{})".format(render_name)],
            data = [":" + render_name],
        )

    native.filegroup(
        name = name,
        srcs = render_targets,
    )
