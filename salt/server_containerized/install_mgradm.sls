mgradm_config:
  file.managed:
    - name: /root/mgradm.yaml
    - source: salt://server_containerized/mgradm.yaml
    - template: jinja

{% if not (grains.get('server_hub_peripheral') | default(false, true)) and not (grains.get('skip_server_install') | default(false, true)) %}
mgradm_install:
  cmd.run:
    - name: export UYUNI_SKIP_PREREQUISITES=1 ; mgradm install podman --logLevel=debug --config /root/mgradm.yaml {{ grains['fqdn'] }}
    - unless: podman ps | grep uyuni-server
    - require:
      - sls: server_containerized.install_common
      - sls: server_containerized.install_podman
      - file: mgradm_config
{% endif %}
