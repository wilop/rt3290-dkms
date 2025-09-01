pkgname=rt3290-dkms
pkgver=3.9.6.1
pkgrel=1
pkgdesc="Bluetooth driver and initialization service for Ralink RT3290."
arch=('x86_64')
url="https://github.com/wilop/rtbth-dkms"
license=('GPL')
depends=('dkms')
install=${pkgname}.install
source=("https://github.com/wilop/rtbth-dkms/archive/refs/tags/v${pkgver}.tar.gz"
        "ralink-bt-init.sh"
        "ralink-bt-sleep.sh"
        "ralink-bt.service")
sha256sums=('SKIP'
        '9b4b5bfcb9493f6da9bad09e251ec01ea1067aea447dee678093d865061e4f66'
        'e7d58e6693ce06d53f84cd8bd214f9c810a8c8ea2df958214de93017491529cf'
        '926ad5855674151f0c4e2cf2a6e106a0d87bcfc380b500dffa5316e6b898b88c'
    )

package() {
    install -dm 755 ${pkgdir}/usr
    install -dm 755 ${pkgdir}/usr/src
    install -dm 755 ${pkgdir}/usr/local
    install -dm 755 ${pkgdir}/usr/lib
    cp -r "${srcdir}/rtbth-dkms-${pkgver}/" "${pkgdir}/usr/src/${pkgname}-${pkgver}"
    install -Dm 755 ${srcdir}/rtbth-dkms-${pkgver}/tools/rtbt ${pkgdir}/usr/bin/rtbt
    install -Dm 755 ralink-bt-init.sh ${pkgdir}/usr/local/bin/ralink-bt-init.sh
	install -Dm 755 ralink-bt-sleep.sh ${pkgdir}/usr/lib/systemd/system-sleep/ralink-bt-sleep.sh
	install -Dm 755 ralink-bt.service ${pkgdir}/usr/lib/systemd/system/ralink-bt.service
}
