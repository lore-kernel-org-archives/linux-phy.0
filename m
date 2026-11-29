Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A81606A31C
	for <linux-phy@archiver.kernel.org>; Sun, 29 Nov 2026 03:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3mXSIKgA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvWwo0E8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bNHN7tOV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:Cc:To:From:Message-ID:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6NJJysk3Ip63+Op2rov57tiSe3qKThXD8NDZ4zRih60=; b=3mXSIKgArjvLxSv6cMC38oljun
	BSwbUmd3cuLQGgO1oO3ziZF9VINCqWzrVyaipjkpZdy5r6DyKKMB2cMTMRWbkYH+JrOG9yXdWV/9J
	VzddsB5Sscfc2vr9gSz3rp1z1c1tOsDetsa16I4SH6PRvM3PIACwMaWiRBS6wOxIZXyQWJpgFM08A
	EcN6bMJSRAA/dy4WcX/Z9JoMp2TygsYXl7HUZ9aBLDBaAJoEI5ooEVEkQdM1opiY0Woq6mrOvq+LH
	osxtMjjXqvVJOBhMuCbBqVShiczw+esawq2acFHmEKz6Vf/l2gZ53dRJt5E+rFzMS70ccP2lug0Rv
	wG066WFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVfm-00000001XxM-3oRJ;
	Sun, 29 Nov 2026 03:33:54 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVfj-00000001XwX-2SjR
	for linux-phy@lists.infradead.org;
	Sun, 29 Nov 2026 03:33:53 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT0G4ZG1802296
	for <linux-phy@lists.infradead.org>; Sun, 29 Nov 2026 03:33:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=; b=BvWwo0E88hc4fWrd
	FffQ8OjK7PCoZiFcBEo2t/WfN5dt5J7NuWGTTpe1BF413W+EWbcMSlGCH3GN6ZA4
	OGca6N1s9/KvqAnjSmqdo0W8QYWemYjITsc6Xu2vmwpF+ZSPIeil/ug0R31AyooR
	wcSD4imQdLZ/1hDm7VkR+WEhXj8ZPrCnwpP2mn/uJNxfkPnBhOyBdK4szxolnTeT
	e5vLepoB4nmUUmsEpReJepZezjvIJwgItPoZDHc0icAa7nuvhqFsDrhY4+YuR8nd
	9TqI5IlQ8wIZz6O2euUF+XGti/GBKlBaa+ApeDTSt7EpryKY9pz0ZCgZ5yPc+Iap
	e0ZjuA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqej4yt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sun, 29 Nov 2026 03:33:50 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b0e878f574so137857947b3.1
        for <linux-phy@lists.infradead.org>; Sat, 28 Nov 2026 19:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795923230; x=1796528030; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=;
        b=bNHN7tOVm36nGBAyBDyK2IY0mH7Wlq5Z/w/buRToCgubPlREhjotXbHjxet3N/fOmo
         CW6cYjF1OoVNefS3Z8uikbqaG0nVk4Qog2jynXB8iFKpx/EPunJSzEplhFdStIt1EPKA
         UKHzeHBqs+E39OfF6Av3ZDT58nVal2tTXp48+f2u/eCJDCEcL5lyM1+aUvwomofwkKWG
         k6E6DEI2OmVN9fuSvVbyxF0KOuNTlUOof7ndrBoCj5DdAwI6Du+DDTBeSb3pARd1eoka
         +o1rS5vEw6HnfXlc1flrhhbSqKPMnK/NOxxzOaq1faZuBTuZfr5p0fgHiRjf6ggF9dct
         72cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795923230; x=1796528030;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=;
        b=sjHyMXTyNuEAbEk6vd8R7Btb9CeSR/lGQjVWbJ7vgWYGtlKC0khhU6alA9up5c+fxZ
         A0oLjXM7jXiA+hCD+KmFN+dZmmKPXc3mp27BM2CpChNTvvCApVWycyonUI/+fJ/5+nNl
         GjZasoV3/UsGIS1GfKcBeIctUsoOtM5p4xZbZWSF9i6+ITVwnENiho2tpWkJUjQNWe51
         mMOyBKjZcFLDHSrMXHYpCEZlpNw3RPMOUKDyehhCWfIh10HfNCT6wIwGrT6dqmBTtQxp
         wUwegyGQ+PIV02NfykpY6Forlj+X2gzNZNTziNyQwv9LDzQoQA8dHaDAtLq55j+YYrru
         01gg==
X-Forwarded-Encrypted: i=1; AL+hErH7PIysCYIwMzDPNs1/JfmfsZsYkUjOD7AS/LpEm2F2uO7PzrHQ5AmQCZtGDvVAaw/d6t7minbiIRg=@lists.infradead.org
X-Gm-Message-State: APuU4Z9GLNi2H6yZ3F4gmGB4+sJNxXzJwvbZbZe9dX30spY5+ixKyZOT
	XJGSSdfy53BHEyAygGn0hWSjSwumGTAXGrGGsRftOo2RxPumjonI+ddUhUfh0U8zaR1MTaC2kah
	m9u0lrK9hvCn6bJKFlkojRzVE/CnQnlWrjnFIdEZBNJtSeAnNLSIMS8AtHB7e8/CEtRf4
X-Gm-Gg: AZFdTZcMweZPY1sOPdlqMm+nM5sClA55DD3eCleXVbbQgcFnA1TRlcavGBJq9IYKASZ
	saclZgyVMS8ls8z4+El5eYSeaQYmQvCeif6mJ0Fyk80FE8bI5vTQc9kwRY4Xo7X9EiAre/WP9p+
	DvY8GJwcTb7nS1yf5vpF7+ez2WMMUWRpYpKMgmZzIVnf+/Bj4/S8PFF2v4fDizCguqmn2XzWsDT
	lyCMoQjip+MfGJkGEeqYYNUDXBjLf3OvTA8RydhQl4aYvrBgBv9rwIhVCrV4GkB8zz1NIduAeCl
	kqJp/7bljTwmHnkJyijrJKAc7E/ceINZHOHUPer25oXWLhot0lqOtX6dvxeauwUw7SyYXCv3PoD
	SG/O7Qkp2O5/uwyxW5JOiNra56kU6j5jE0xDeqasnlBFcef1VPKPK7UM4ADqMwUiEicA7PtirhI
	XAwy+yAcXvkQ==
X-Received: by 2002:a05:690c:a40f:20b0:8b5:635b:51e8 with SMTP id 00721157ae682-8b5635b5228mr48472757b3.9.1795923229878;
        Sat, 28 Nov 2026 19:33:49 -0800 (PST)
X-Received: by 2002:a05:690c:a40f:20b0:8b5:635b:51e8 with SMTP id 00721157ae682-8b5635b5228mr48472337b3.9.1795923229226;
        Sat, 28 Nov 2026 19:33:49 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52033f617sm110791247b3.39.2026.11.28.19.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:33:48 -0800 (PST)
Date: Sat, 28 Nov 2026 22:33:44 -0500
Message-ID: <31bf13bfae6d7778f472303bfe101b32.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Cody Kang <codykang.hk@gmail.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, Yao Zi <me@ziyao.cc>,
        Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        Icenowy Zheng <uwu@icenowy.me>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Sarah Emery <sarah.emery@canonical.com>,
        Ze Huang <ze.huang@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Cody Kang <codykang@vsit.ai>,
        dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
        devicetree@vger.kernel.org, spacemit@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-clk@vger.kernel.org
Subject: Re: [PATCH v3 10/17] drm/spacemit: add Saturn DPU KMS pipeline
In-Reply-To: <20261121-k3-display-v3-10-ec419e8e96b8@gmail.com>
References: <20261121-k3-display-v3-0-ec419e8e96b8@gmail.com>
 <20261121-k3-display-v3-10-ec419e8e96b8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-GUID: wadWaIsCAxx1V2Yafo2Yz_ScKnBeMqPL
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0b9d1e cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EeVw9TY5Ke_yehSuVZUA:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-ORIG-GUID: wadWaIsCAxx1V2Yafo2Yz_ScKnBeMqPL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfX8VeLJBaVYGG4
 4H4QZpeQ7NaUJJnkKrHkcUuVQVBNGWRcHqItVqoK9wIdeQfATttG4JXUwcC/SR89p8iSVN3P1jX
 rQAsAX8rE8c2u+JXsQ0b7LxkXH6clxo7p8fnfmLJEAEGKeHjyvjRlTra4nylRx9SbTGC5EVzvUS
 bebWWOSdOLhBVVuDJHJvpUpVjrQInLk/KWKr+wovvxPLOt5ugd356OV9g+ZZi/slVBVQ8AcIl5X
 0SoWjZcPyCknVnUNUFcMcJtIPIn8ja1JIP8Ugyhr/lwVZ9IQlfno/ANtpBWBXvo7GwnP+3j6R1m
 MOr8YMEZzI2wWUicQLSIddtDYOTt4+i0q11+1x+RM+SCaLjP87pY+Xpj/6L6RXS3N9uoeyk0Y4z
 kn9zeX5M+tHyHNf0CpYNtPL41WczQ1xzKVpV1QysvD/KGY3NiwlUT35xQFEr/7GOV17QD8o29EA
 D/npjmHio4w9agpzjig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfX/aN3VOp1Bz+L
 vIZWTeY7vpTfjrJ3pTbQcquenY4hKxeNb+5woJVQI6stFRmYtI4FKkhbpKMZO46bIO5lB1iw0+5
 vmeAdf1G4y+1yLJWC8Z72YPWDr0eI40=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1011 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290013
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_193351_712266_4CD0F7A5 
X-CRM114-Status: GOOD (  12.13  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cody,

On Sat, 21 Nov 2026 15:40:49 +0800, Cody Kang via B4 Relay wrote:
[...]
> +static int spacemit_drm_master_bind(struct device *dev)
> +{
> +	struct spacemit_drm_private *priv = dev_get_drvdata(dev);
> +	struct spacemit_crtc *a_crtc;
> +	struct drm_device *drm;
> +	int ret;
> +
> +	ret = aperture_remove_all_conflicting_devices(spacemit_drm_drv.name);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "failed to remove existing framebuffers\n");
> +
> +	/*
> +	 * Bind-scoped, not devm: the aggregate can rebind without this
> +	 * device being re-probed, and each bind must release its own
> +	 * drm_device.
> +	 */
> +	drm = drm_dev_alloc(&spacemit_drm_drv, dev);

drm_dev_alloc() is deprecated. Its kernel-doc in drivers/gpu/drm/drm_drv.c:
"This is the deprecated version of devm_drm_dev_alloc()".

> +	if (IS_ERR(drm))
> +		return PTR_ERR(drm);
> +	priv->ddev = drm;
> +	drm->dev_private = priv;

So is dev_private.

Guodong

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
