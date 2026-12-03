Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE83D606A32F
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 14:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=efg5h950;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Icp+tqC9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=61nSNPJtd+kVNyNbwcqi3HJ/MyTfutADnbCFJXKdg7I=; b=efg5h950CcZDHu3LbCLlxR2SsP
	y8NEma5tRp7KTpzGD7as6wdg96/EeyGpXrCzIvvr3Pk/2cKcr2fOcb2AZYIma7wWwfVR5mkgWHSti
	NZhscdKyi4v7mvkNKWBl/6vanwUfYsU/ngUSDs7yZXFg22n9OEGtHwNooydojb1ceSz26yaBQe5di
	F94HMULboDdyVXR6Mf9e2KezxNNmyuKS87Z0eqHjdqL+at8rk6Ps3xm3csqEvnvlavaaZIEIDf8Rx
	bo0QQ1TAxXkKFW2p/wZdkvUFaLylUml7jemvzyzkgGV/nsggTxA9rAY8o6QsEuDHXLfJ/bK6/YmRO
	1ISv3HEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7wh-0000000EymF-3KZZ;
	Thu, 03 Dec 2026 14:38:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7wg-0000000EylU-2akd
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 14:38:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B2AFF628F2;
	Thu,  3 Dec 2026 14:38:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1B201F0089A;
	Thu,  3 Dec 2026 14:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308681;
	bh=0vcWC6PyZzAfbObZ3zgcH9N0ytJ/PaNmJIaUNsP716o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Icp+tqC9LsYalP/cGttV4b54mKq372UIClUFGAXfBLDlDgsPaSt2t1AHe+HvEclRi
	 br/G6wQTuiFsQqNK5lzQoZyFGV7ZoiJox1BJJdZPYjexq9GbD3ZAqe5mbaxTCbnzys
	 8qH+JC8pLnwsdpqrFH9bHF4OZnrvj6JctgKh7cckvnrOe/UZlUJMOww5FDLdc9loH5
	 JoxaIEWalJVUNvN10Hdqr+cI1BE4ItoblE5KC/TyYfPWgX/PemSQtia1+F+HDAuf0Q
	 5l9fr03q1/u69UybFo1nub4gTM1E1ikVI2YdCzmPWOdkpNM4/gsb6xuH4t06gMfB4i
	 4htg4+JLPJn3A==
Date: Thu, 3 Dec 2026 15:37:58 +0100
From: Thierry Reding <thierry.reding@kernel.org>
To: Jon Hunter <jonathanh@nvidia.com>
Cc: JC Kuo <jckuo@nvidia.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	linux-tegra@vger.kernel.org, linux-phy@lists.infradead.org, Wayne Chang <waynec@nvidia.com>
Subject: Re: [PATCH v2 1/2] soc/tegra: fuse: Add USB fuse calibration
 registers for Tegra264
Message-ID: <axF-u2Y5NAO5G8Ou@orome>
References: <20261202-tegra-phy-tegra264-v2-0-2ef15ed73f2c@nvidia.com>
 <20261202-tegra-phy-tegra264-v2-1-2ef15ed73f2c@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261202-tegra-phy-tegra264-v2-1-2ef15ed73f2c@nvidia.com>
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============1847039613366017269=="
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============1847039613366017269==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="edo5f7hkmly57hqi"
Content-Disposition: inline


--edo5f7hkmly57hqi
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 1/2] soc/tegra: fuse: Add USB fuse calibration
 registers for Tegra264
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 02:52:17PM +0000, Jon Hunter wrote:
> From: Wayne Chang <waynec@nvidia.com>
>=20
> Add definitions for the FUSE_USB_CALIB_EXT2 and FUSE_USB_CALIB_EXT3
> registers which are used for USB calibration on the Tegra264 device.
>=20
> Signed-off-by: Wayne Chang <waynec@nvidia.com>
> Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
> ---
>  include/soc/tegra/fuse.h | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Thierry Reding <treding@nvidia.com>

--edo5f7hkmly57hqi
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEiOrDCAFJzPfAjcif3SOs138+s6EFAmsRfsMACgkQ3SOs138+
s6Fk2g//WmwrMU7Fqh3uodQ5/VrDbWy4K5x54RWAFsogH6Nr18GatEEuJ3xLpcNw
kO+xQwXgManhURN9hIelvJUnQwVvaTlGxrCHk2eAQp8NO3wzvZpliFKHBNUMlVTx
lANogV1OyQeqdZpnBG7DICDffoBglLDL39xkvYho8gxreQT7Qy2xGRsAJwYXD97I
J07K8vAOdcv4ZwVAJszhWnLMFzweh3Mu4KNSVF2yEwreO3R/jOGaSvdyGyVY1Tqc
cyPTSsCK7pu7YIQDwJd7mATihOFtPYRe5yBxUPVn8kMqUfgIqP+jFYrzlk1HbEbR
fX2OKKnZeVrrlZSAi9NuFTcaKJCKuUy6M4iXzxLl0tXJjUwjCRJ6qeeP/trqwy/4
XwrdO5WYXe21hGSRm9Ge7v5QpsFdgoi2PQ7i3uP+lgJWBUnub1SZpfIxwbfOAuor
/oiusw5+G9Lju40OXOGSZV8/HzE7WrbOJO4aCbdipKfAat57H6rAl0hAOgpJObXn
1NPBZkIbQj2bGgSWFtIeIXo62PmsKCppPeBGp4ctpDWMJTdnKYwRvHrgvyto4rjR
hbnyt709LpLErBKvSHDNArdIDcRlEIBWfThh9dANr60csQMz0QP7cGnoEYo9DXcI
kpABDI9SCgG8gadne7lrkwrwSzijQ1Tj+SG0HzlQT6D4EXKFnnk=
=EgP9
-----END PGP SIGNATURE-----

--edo5f7hkmly57hqi--


--===============1847039613366017269==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

--===============1847039613366017269==--

