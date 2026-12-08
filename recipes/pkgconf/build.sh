PKG_CODE="SSTpkgcf"
VERSION="2.5.1"
URL="https://distfiles.ariadne.space/pkgconf/pkgconf-${VERSION}.tar.xz"
SHA256="cd05c9589b9f86ecf044c10a2269822bc9eb001eced2582cfffd658b0a50c243"

build_pkgconf() {
    banner "Building: pkgconf ${VERSION}"
    local dest="${STAGING}/pkgconf"
    rm -rf "$dest" "${WORK}/pkgconf-${VERSION}"

    download "${URL}" "${SOURCES}/pkgconf-${VERSION}.tar.xz"
    cd "$WORK" && tar xf "${SOURCES}/pkgconf-${VERSION}.tar.xz"

    std_cross_build pkgconf "${WORK}/pkgconf-${VERSION}" "$dest" \
        --with-system-libdir=/usr/lib \
        --with-system-includedir=/usr/include

    # Create pkg-config compatibility symlink
    if [ -f "${dest}${PREFIX}/bin/pkgconf" ]; then
        ln -sf pkgconf "${dest}${PREFIX}/bin/pkg-config"
    fi

    pkg_staging "${PKG_CODE}" "${VERSION}" "${dest}" "${PACKAGES_DIR}/pkgconf"
}
