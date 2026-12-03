Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C042F606A332
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 14:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IX7e9A0H;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lI0AbHdW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BmHcK2FNIFoQjIrCkFEkio7KJ7JnCBL+h5EqSYzQe/0=; b=IX7e9A0HTBndZUPtfsA1tU//iJ
	Rcohq3JUvmoUz84oOmoQqc0zS+b7YL447AudiIDfGGkRDkPJy9bHAurYSAnulCD5QxnjvGCl5HNfx
	/t6BRdOYxWKtZVa3/vPMF41BlVrIFO3MSZPZOIDHHwV0EQxuyNyPiIi1g/3sRutp+SyKewKXjNbVI
	fAPhaqd+jzm23iwfI+BlAJ9sOctBpVjKtjFiOOu/NDi4mWGR5xGu67gJyOWk2+cCbrUc/sAkJ8EaA
	h7VaLa2stX3w/q55Yip9ZAWSNHvJZGP5JZEaxwoMhUS1tsDVzZsRmDpYqjA+7e/wSLEK+VAeLQ7QV
	wSznippQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ86v-0000000Eznk-1Otk;
	Thu, 03 Dec 2026 14:48:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ86t-0000000EznK-3Eyn
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 14:48:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 98CC64225F;
	Thu,  3 Dec 2026 14:48:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8C531F00899;
	Thu,  3 Dec 2026 14:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309314;
	bh=F+odQW8ba/LGbFx3xWoFW6QttrNPh4sqgK2xJ5VpOrE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lI0AbHdW5Gv35HUjXkIR9XvVKLGUzfd08H4PmAE/BvRhIzMwh1PfU87A81vcmdDkL
	 4/cPEDHK5gFut8kEunr7vUQpLope5/yEqm6188/+Jf5Att+NzGqUofQICA2JS/brIz
	 JyBkRPZIOVtW5teXe2yqT/fLOV+gk57eLDkWLEPVuUvhtGWyFqsgEhiyANYSJQj0Rs
	 m8DB6NkIUJ8alY2GswS2fDU4L/uG9AanGT45bAhejONy1ufOwgEx8Ov8UzIrBpDzFQ
	 P8Q/LDCuNVzRSNUVtvYsarmvG8NW6pmywxcCGDUc99eeioDrMQg/CHUaq/56AkvLiI
	 s18Lx5j2P4fVQ==
Date: Thu, 3 Dec 2026 15:48:32 +0100
From: Thierry Reding <thierry.reding@kernel.org>
To: Jon Hunter <jonathanh@nvidia.com>
Cc: JC Kuo <jckuo@nvidia.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	linux-tegra@vger.kernel.org, linux-phy@lists.infradead.org, Wayne Chang <waynec@nvidia.com>
Subject: Re: [PATCH v2 2/2] phy: tegra: xusb-tegra186: Extend Tegra264 fuse
 calibration
Message-ID: <axGBCNfg4e9O-Arv@orome>
References: <20261202-tegra-phy-tegra264-v2-0-2ef15ed73f2c@nvidia.com>
 <20261202-tegra-phy-tegra264-v2-2-2ef15ed73f2c@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261202-tegra-phy-tegra264-v2-2-2ef15ed73f2c@nvidia.com>
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============4025198168915084542=="
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============4025198168915084542==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="2yjzr7hq6fmwjksl"
Content-Disposition: inline


--2yjzr7hq6fmwjksl
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 2/2] phy: tegra: xusb-tegra186: Extend Tegra264 fuse
 calibration
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 02:52:18PM +0000, Jon Hunter wrote:
> From: Wayne Chang <waynec@nvidia.com>
>=20
> Add support for receiver offset and squelch offset calibration on
> Tegra264 to compensate for manufacturing variation in the USB2
> receivers. The receiver offset calibrates the receiver differential
> offset between D+ and D-, while squelch offset calibrates the squelch
> detector differential offset used to distinguish valid high-speed
> signaling from low-amplitude noise or idle. Each USB2 port has a 4-bit
> REC_OS (receiver offset) value and an 8-bit SQ_OS (squelch offset) value
> stored in fuses.
>=20
> Add a SoC data variable 'has_rec_sq_offsets' to indicate if the USB PHY
> supports the REC_OS and SQ_OS register fields. If the USB PHY supports
> these fields, then read REC_OS for ports 0-2 from FUSE_USB_CALIB_EXT_0
> and for port 3 from FUSE_USB_CALIB_EXT3_0 and read SQ_OS for all four
> ports from FUSE_USB_CALIB_EXT2_0. Apply these values to the corresponding
> fields in each port's USB2 pad-control register when powering on the PHY.
>=20
> Signed-off-by: Wayne Chang <waynec@nvidia.com>
> Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
> ---
>  drivers/phy/tegra/xusb-tegra186.c | 57 +++++++++++++++++++++++++++++++++=
++++++
>  drivers/phy/tegra/xusb.h          |  1 +
>  2 files changed, 58 insertions(+)

Reviewed-by: Thierry Reding <treding@nvidia.com>

--2yjzr7hq6fmwjksl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEiOrDCAFJzPfAjcif3SOs138+s6EFAmsRgT0ACgkQ3SOs138+
s6HUwQ//SIDrQ5pru4KjA6xqiQ5vzseD86A8YY8lgrsXB3lrqRXcQVDtg1tpdExu
hvUaz0HohLsi5mZJHEaji8CIc5+FAfm3F8iyFrIKQY2Qth6TKsPm9LPYNzhOVn4P
h1RyoUCGcwCvFgCHm24WT3d7PVqBOeDNTLqbN2viruxvk3T8FCYCLxtp6OZXbryV
r6E/2kap8w7ObyLugGFZZ/n8L++tRYNsbK4+VL3Rmvk0C9c/TNWo6bH6TcVeAPv9
w6/5tHlMa/HN1vQ1TUNs777C51Y1pL49pUFFnXD1xpNq+FVjvJE4nE4IwN/PdYK6
vztlKSgRKVT6l07hXQzuzZ6h5NSF+KsDdexhtFyhbSYPW91YwBhJnQtwl6GnNdda
hlU6bQFXNW2GL564whrvGPHCPsoCgu1fh87bAb8LMamktrUer4GdehOUA57TbJnE
2xFR6g6FQXjib5dA0FWCuT3t+jWulImH5Tt6d9ja3Kt8q50x4pKZ/GLGZ+m7uGCv
fxyVwTu+Fab2nCP17geAqoxJpUEZdKh/3YXxvtpBQcYmYB1lqQMQvZMK0KrxRLIu
0fEbwlDgus1Wk6zOvNNPT3XqchNRz6pTXQ9XwaIGfqapzf5Up9ZCBb7xZRezmnz2
kWH7inMbMs0YhwEX1K7JbkzSGElNVwFEqqXgaMD1jZgu38WZiI0=
=UIT1
-----END PGP SIGNATURE-----

--2yjzr7hq6fmwjksl--


--===============4025198168915084542==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

--===============4025198168915084542==--

