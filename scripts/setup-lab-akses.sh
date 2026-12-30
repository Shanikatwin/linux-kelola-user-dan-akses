#!/usr/bin/env bash
set -euo pipefail

# Konfigurasi sesuai lab Debian 12 (LINUX-02)
TARGET_USER="dev-shan"
TARGET_GROUP="tim-web"
EXTRA_GROUPS="users,tim-web"
LAB_DIR="/srv/lab-projek-web"
SRC_DIR="${LAB_DIR}/src"
TEST_FILE="${SRC_DIR}/uji-dev-shan.txt"
NOBODY_FILE="${SRC_DIR}/uji-nobody.txt"
CLEANUP_AFTER_TEST="${CLEANUP_AFTER_TEST:-true}"

require_root() {
  if [[ "$(id -u)" -ne 0 ]]; then
    echo "Error: jalankan skrip ini sebagai root." >&2
    exit 1
  fi
}

setup_group_and_user() {
  if ! getent group "${TARGET_GROUP}" >/dev/null 2>&1; then
    groupadd "${TARGET_GROUP}"
    echo "[OK] Grup ${TARGET_GROUP} dibuat."
  else
    echo "[SKIP] Grup ${TARGET_GROUP} sudah ada."
  fi

  if ! id "${TARGET_USER}" >/dev/null 2>&1; then
    useradd -m -s /bin/bash "${TARGET_USER}"
    echo "[OK] User ${TARGET_USER} dibuat."
  else
    echo "[SKIP] User ${TARGET_USER} sudah ada."
  fi

  usermod -aG "${EXTRA_GROUPS}" "${TARGET_USER}"
  echo "[OK] Keanggotaan grup ${TARGET_USER}: $(id "${TARGET_USER}")"
}

setup_permissions() {
  mkdir -p "${SRC_DIR}"
  chown -R "root:${TARGET_GROUP}" "${LAB_DIR}"
  chmod -R u=rwX,g=rwX,o=rX "${LAB_DIR}"
  chmod 2775 "${LAB_DIR}" "${SRC_DIR}"

  echo "[OK] Izin direktori kolaborasi:"
  ls -ld "${LAB_DIR}" "${SRC_DIR}"
}

test_access() {
  echo "--- Uji 1: Batas traversal /root ---"
  ls -ld /root

  echo "--- Uji 2: dev-shan (harus bisa tulis & mewarisi grup ${TARGET_GROUP}) ---"
  su -s /bin/bash "${TARGET_USER}" -c "id; touch '${TEST_FILE}'; ls -la '${SRC_DIR}'"

  echo "--- Uji 3: nobody (harus bisa baca, gagal tulis) ---"
  if su -s /bin/bash nobody -c "id; ls '${SRC_DIR}'; touch '${NOBODY_FILE}'"; then
    echo "[PERINGATAN] nobody seharusnya ditolak menulis." >&2
  else
    echo "[OK] nobody ditolak menulis sesuai kebijakan."
  fi
}

cleanup() {
  if [[ "${CLEANUP_AFTER_TEST}" == "true" ]]; then
    rm -f "${TEST_FILE}" "${NOBODY_FILE}"
    echo "[OK] Berkas uji dibersihkan."
  fi
}

main() {
  require_root
  setup_group_and_user
  setup_permissions
  test_access
  cleanup
}

main "$@"
