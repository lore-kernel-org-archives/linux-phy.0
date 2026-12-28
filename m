Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53979606A31F
	for <linux-phy@archiver.kernel.org>; Mon, 28 Dec 2026 09:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FuOhetKY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dOz6McVU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QD2trmkk7ZdhDJgPBSOKDyfgfeOcnApUxWwxtyFlbOg=; b=FuOhetKYkJvc+lFa+NMLjMb4ma
	/ue7IPMVRItuZpv9+LtqtqtuGttIgesIF7hsm0BgMsA8RpZMH89X0i8b0/NQexJqn5hz3Xf3kmOA1
	+u1DIyS3Hdw9n2tkK37FQZSCT08Luhe0Gg5FyccHfw/NPm0IyjIof+7ycFPx2WCyJTvXMFUYJ/a9g
	XoFgClorFssx5WLgpZmBzYqYMvB04s8kK8J80Z1Tx8mPBqnBQli0NpoQY9yEOJbjsJBIIkkqiP6r+
	OcHmFPzMkIooPivlTZTTZMIPqQGSouuQABqWe7IY+tYZEv2HpCzMxp+TG3FrrvZd/p66A57GgHNju
	71y6W1AQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7Cy-00000001rrz-3tq4;
	Mon, 28 Dec 2026 09:40:00 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7Cv-00000001rqK-370g
	for linux-phy@lists.infradead.org;
	Mon, 28 Dec 2026 09:40:00 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so1078076f8f.0
        for <linux-phy@lists.infradead.org>; Mon, 28 Dec 2026 01:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798450795; x=1799055595; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UJVZIwE7poAElMB7O/fJ5HCX8h2latdmKn4kTinfdkE=;
        b=dOz6McVUJoAGoNnOZmlsj9peS/asJNy51+lB6WcsAs8UHOSFIIG3/Lk4w1RSHNBMqH
         yseBewU3rqHKkYqX/1nJkga8j0hXIpzmaWOV7boo3XiEjlbaCS9jec+/QHkKciWMiiQf
         CUV5ZxTD09Xaneu2cn0ujNOg4bSTn1D8tOErAZHwhkIUlyQirW8yX0vnrEMJQcO67NR6
         QwasXWizl2Rf3NjPIHfzkhKT8+0nKRByjbYOlUpoo2D8pu3edEKlVfJxYAcOjy6Ksa8g
         smKSmgEorCca6oeH+7cOAFlKlHgIBb3Zp6Cilx6KSQGcaPFpUzi/Iy57r0AFWf2vA/+t
         iVIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450795; x=1799055595;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJVZIwE7poAElMB7O/fJ5HCX8h2latdmKn4kTinfdkE=;
        b=UY1BXWr8XCIJLGUVCOsTwfk0L36g2xDzrJLH8bQzhmToO6lTEWn71fSJQVV1ivK9/X
         00+aZ0Z5zgSPGtNbu+hOiuWHoaCKu6AZLgOMC5eXgmtaaqFC1ssmUgxcScZlDejq2yZd
         27AgmdfXZBW2nfw6G+2XZDC2+AMzXb6UGoZPCiiaaMYv+K4NCzWDxI0OvogbA04plVj/
         6GIyhCjzSSVoazaqw3Vd7Qch4BJuksE9m5eq+cR/jNecZsJAfz06Un5F44GPGsZm/9Oo
         Jx+0k9DMxk1i4ULzvkfWQe6gzFvZPA5fuKYES7Q669ESfC2G5WBn09nNglof3Zdx5hC7
         MA3w==
X-Forwarded-Encrypted: i=1; AL+hErHk2byPFYinHTt8ZDkPauf7fWPHaMVS6o28mAZ+CYGfv5IzGmY/8jS2wIbUmRYhPFJZw4MqyVINZGo=@lists.infradead.org
X-Gm-Message-State: AB4q+uF5U7CvVeWdvgCY0OWDhNRv92RVSjHFp9mBrYUgvY3PJ1T7OB7H
	SRjtAXb4mkmB2QORBJRU7Vvg+jLzc3JOWel/7HkgcLAe0IF9HyPLoo4fBApZ7lEL5bI=
X-Gm-Gg: AZFdTZeZOVUuX5T+3/HNNZbucnBg6kVti6AcgtrRHZftWvAP1mUF5EHFywNqjy9s5Vp
	BsgwQI3R4agHDmrM2Oy+/BVcYaxNy839cgqrxMng6ZwxT0XOhtZfgmf5AvPlsRRXl+jH/eQzj+/
	75LMOKrXzg6Ag2Nnjab4yv9FR16dXwIQIY8gzQq/hFNa0Sc9rO6qDYRFWQT/eeW3LFoziF1LZ0T
	XqTHxSRos3Mh2Zzxst77zBpZDWWWTRAA6Oq2oW6wvHHn/dd88/VCUFj4W8ThqGK39pduwTZviJn
	WuM3QlF1OkPVXHDKCdiU/Kg8OrFFWdDXk30/gehakfrbGiCDc6zYBcTGOt526T3Bj/LytKmxg38
	Xl4vfdfnJOcpH1/NgD5Ky3lcZ3tJ3q8uE9jZjTLrV6n34PDJUg4I0SzA5d43jnZrIuFBBrWgt6u
	e5r5q1TErEPiMdmHRxCvUWN3QY55FAnGHeSCpvSTBwgNUTdR96NvodcNvSfDs6b78SflgYW44GX
	X9CJggOJF2oteGFqJqGmpuFg9IPwFOVIKcw7dFNeUdDumrGBL+3top+z+G9H2RseJ5FB3YqpW9R
	LFdSMK9vMBn3ZezWPbLWnKsUVqHmiqzguRCmyftn81ufAKWSslw/UGVq
X-Received: by 2002:a05:6000:4283:b0:4ed:35eb:5722 with SMTP id ffacd0b85a97d-4effb796fdamr28859140f8f.2.1798450795465;
        Mon, 28 Dec 2026 01:39:55 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm33780540f8f.35.2026.12.28.01.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:39:54 -0800 (PST)
Date: Mon, 28 Dec 2026 10:39:52 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Cheng Li <cheng.li@amlogic.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, khilman@baylibre.com, 
	jbrunet@baylibre.com, martin.blumenstingl@googlemail.com, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, 
	simona@ffwll.ch, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 2/6] phy: amlogic: Add a new driver for the CVBS DAC
 (CVBS PHY)
Message-ID: <azItV8RIxpOd3SSo@monoceros>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
 <20261228-cvbs-community-v2-2-aae2a041b48b@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261228-cvbs-community-v2-2-aae2a041b48b@amlogic.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_013957_807619_19CEDCD8 
X-CRM114-Status: GOOD (  13.65  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============2440427992541274237=="
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============2440427992541274237==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="y4ae2uzs4oekwtnw"
Content-Disposition: inline


--y4ae2uzs4oekwtnw
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/6] phy: amlogic: Add a new driver for the CVBS DAC
 (CVBS PHY)
MIME-Version: 1.0

Hello,

On Mon, Dec 28, 2026 at 05:11:11AM +0000, Cheng Li wrote:
> +#include <linux/mod_devicetable.h>
> [...[
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. You're only using
platform_device_id form is and that is already provided by
<linux/platform_device.h> with less build dependencies.

As I'm working on removing <linux/mod_devicetable.h>, I appreciate if no
new includers are added.

> [...]
> +static struct platform_driver phy_meson_cvbs_dac_driver = {
> +	.driver = {
> +		.name		= "phy-meson-cvbs-dac",
> +		.of_match_table	= phy_meson_cvbs_dac_of_match,
> +	},
> +	.id_table = phy_meson_cvbs_dac_device_ids,
> +	.probe = phy_meson_cvbs_dac_probe,

Only aligning the ='s below .driver looks strange to my eyes. In my
experience such alignment diverges over time so better don't try it from
the start. I recommend a single space before a = as you did in the
structs above phy_meson_cvbs_dac_driver.

Best regards
Uwe

--y4ae2uzs4oekwtnw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyLmQACgkQj4D7WH0S
/k4tQgf/fn7kToPaw44iC92QuV3nhnbSRVWxIJJ84dv4zQJhpyNUIaNwiJO7l1lm
wbSKZRAkMfDJhFgN/gmIxV1BrXWG4BZndGDwsE6+KEzh4zLGTRr8+vd5CM5FJ+RU
S/BnHi0jyb09L6QmH36aK5Z/gFtDZyooD5wE2v959TBVLMaQ+JuyifTav0yz3ytW
gB3o6VfqC1GJWoxVe5A6npVLKHvnhAvccizfwgYshTKbdpbX6PIXMteOW0ySnhVM
HC3fydp76VJBOo0NVXLMOIcoro900mowp+jRFp1UQIEP94sRnjvbAsJSZtnnt860
7xWiZr9rlWp+PxXlKrwy5fx51SMhjg==
=S/ZR
-----END PGP SIGNATURE-----

--y4ae2uzs4oekwtnw--


--===============2440427992541274237==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

--===============2440427992541274237==--

