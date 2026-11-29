Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8C8606A31C
	for <linux-phy@archiver.kernel.org>; Sun, 29 Nov 2026 03:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=llcHZvQs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m8jCIbkm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CzK6zqJd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:Cc:To:From:Message-ID:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8ncTQG6qCDWqec/068E8iNkV/R+fxDSTPNX04kp+79U=; b=llcHZvQsJoWYHLClPwUoJ0WqaE
	6Q8A2l6txUc/NIBzLFr9ARV1dYlu2QyvAU5kynZgikywH7N+L/WdPhoD3IF9+gbdj/fQlz8PbJvEw
	jNOTLZGOhIVJ0NR8Sax8YccwfD0R13w0QQp5ZFSpynheVlfP8kyibL0nOJ0WAPVPDLcW0Harkt1Dh
	NsqzTLcM8i7x8Oji3YfAHEUTTnjrj+KlIpin1HH0k7bnhyZuFvPS0ToOkLfR4ONL7AqJH/e6QrplO
	l3MePW5dslr9MuW0W02F02k29LQ5f/Dsmq7zl0isRdWU7Z0GeqOIhB+FCYeSw/OEQ7CE5DMzYCSAQ
	aPAj3rmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVdj-00000001XjX-2eWF;
	Sun, 29 Nov 2026 03:31:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVde-00000001Xi3-3aOP
	for linux-phy@lists.infradead.org;
	Sun, 29 Nov 2026 03:31:46 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT0FwjC673550
	for <linux-phy@lists.infradead.org>; Sun, 29 Nov 2026 03:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=; b=m8jCIbkm95kcq2BS
	KV8VmEwTJHLcIur54ZEObq/LLRSTiHdOyG6DmWiJG4E+IO3uBqQ6qJZCcL5Ss0NH
	h/hTwNV4XOR9WQp4/JZcuV6jFzBIpwKq1RWo3VvaaEfJxVOJ7y4tl1X9jdKFsk7D
	D2w4+yxePfx+8woRRFOGJ6jvFiIEpyuVYf4m4q7Tfgx/3RpdmybXM9q3RWbso/Fz
	iIljjlX0D5n954DXE0buiUbxmgFK54YIGXPiixizmo1mIy3+x068fPoXYOkOrFAG
	KiW0rhJaW5Isc7FaGQNUTIdc5R8ibgZ9Ir3AzknDYZfLp5K06dIjJgekeWpzBs+u
	vHnteA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4ja1h3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sun, 29 Nov 2026 03:31:40 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b37869f851so139272437b3.2
        for <linux-phy@lists.infradead.org>; Sat, 28 Nov 2026 19:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795923099; x=1796527899; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
        b=CzK6zqJdYzAceXjh64lig0C/tlK5GbTMkmWvq6JG6AiDplnDS/2uXhy8j4DrdJdG9D
         8IjgRZVd7XI7ZGDqa/5EhLsZZ0x2pJbHGT6U8yE/qzQvGlM0jiEHv7Ml+eG+KZua2ERQ
         ug6B4JffuRougOIHK7HF18cOZuMqXXdZ1g/H94/oKAxaSAGqNlDI5T2BSTo3ZZ/ixdfp
         y4NheYi2DPoE0gJO8X0tSNxVE/SC8lsrzvlSU5vi9Zr/nnZ4P134oBM1BinY6nWK5b53
         DoFaq7JZtPcQwFjwlO59S2FLYQQ4e4+8z+DK5o5PQkNTCiSUleEH9JdmXvrPuIRZFhlj
         aH7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795923099; x=1796527899;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
        b=mFXKb3c5EAH8ZgQ7pK9D1bMb51BaJ5mSJLbyxRmkexjdagIKd+hCyia41XTHF6tL51
         W6Z0AKlmxykqwkQJHd/Faq5e9UeGVl0rQ5vWerWn3BPKykEx8fzcYSPiPOfv7gvhsnvA
         eNQzozqM3tNq79lqjpWkkSll9V0vZ7AXgGNFqCiBbhjuvYwhG0tIeygng+juQ3L9jT1p
         Sb4lCXQZKSvzh1RIuK0rtUr8trpll1LK33KHVPOxnNxjXB9PXmGfgWzJkLT9aKIVCCfC
         lGNQABQd7dw2lvW3bgHYYv3qnFFikjVi32DGwP3GFMKCb5gxeGUsBe2mBomod9ra8B+B
         IRHA==
X-Forwarded-Encrypted: i=1; AL+hErEVH1vQjUz9zNgkIPhha+q++nEEn/W2X4V8ScVBfHYAeSXbS0NIc5KSLda9NWjHt/6bjvsNHdsELWs=@lists.infradead.org
X-Gm-Message-State: APuU4Z/gCdnVBXLUzyLgsQuhldq5xaG9gpo6Nno5Rsl289XaxkfzbMn7
	UJFMe4iSIgTLFep3XLKKc0sfxX2qFj9yiULOfFxWy25oIfIjTJw4oglcsDSJoi7ayNgVPQEoqnt
	/vbOD1fd57tXCbtN9noFo/sOb1iub27U0BqkxI8yBf7p0p0dO6LgbuAagXlkcWmxsDrv3
X-Gm-Gg: AZFdTZd0ftKLjfkvMQmAoo651K3SAl99sDmtb1Efqlm+iPe92ups0FGC09eKUGijTvM
	VC6DiWa1Ov8rmxW6yr12DBSamdVjKfc0gZX1A75jNn0dKmcc5qteFnR4ZLDVsJaYIE1baqPldWc
	VXgZ4NjXjnSdvhf3yRcBP2l1keM7AmsG8NCLYfE0xa9Hh6SUVKVOTFh57Fr2ZGNN+trblo3aIyj
	spH6ROjqmSJJpMI3M1C+dHvmi4lHxkheBv641nPS0fxniX/IfTkhXURAk3MfynJKX2xNoe0RDqD
	DBtufX5NbSfScu+NXXrLZ6RITM/P7E6bhLolNZWJh8P+DOIuY70mBxaQSTakdWfcbv7jexudqxG
	vz/CrxiO6ofwoFJaDDRLB9MmUmbUJ3M19NmcckJkXvx9wnC+J+4FCxNMcbiB2LYnfSKkhWVRLo/
	WQoB0ZWAvERg==
X-Received: by 2002:a05:690e:1698:b0:67c:831:4a2a with SMTP id 956f58d0204a3-67df445362cmr10497406d50.59.1795923098827;
        Sat, 28 Nov 2026 19:31:38 -0800 (PST)
X-Received: by 2002:a05:690e:1698:b0:67c:831:4a2a with SMTP id 956f58d0204a3-67df445362cmr10497381d50.59.1795923098081;
        Sat, 28 Nov 2026 19:31:38 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33e01e1sm13324388d50.23.2026.11.28.19.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:31:37 -0800 (PST)
Date: Sat, 28 Nov 2026 22:31:33 -0500
Message-ID: <96f49428e3a3f9ea4e58ae8f85bc66ac.guodong.xu@oss.qualcomm.com>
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
Subject: Re: [PATCH v3 09/17] drm/spacemit: add Saturn DPU hardware backend
In-Reply-To: <20261121-k3-display-v3-9-ec419e8e96b8@gmail.com>
References: <20261121-k3-display-v3-0-ec419e8e96b8@gmail.com>
 <20261121-k3-display-v3-9-ec419e8e96b8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: dbVS5XwSyfXsMlxnpEaEazNN0rAAscfq
X-Proofpoint-GUID: dbVS5XwSyfXsMlxnpEaEazNN0rAAscfq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfX2NPpoTUngg1d
 EL+ImojS6OzKPGJqdFY52+e4wR01iEDW3c+IAq9+/pwxvvYtKFDNI0Is4Zwm1AdLzmUWdV+TYey
 MxuHHea+vckMWjtXt/ULyeWLaw1e/Uwdk5Zv8rZESTJSAgos6KagVbxtY1t1I8dGlOwp2pnubFV
 vNO+QF6qcJfEo4g6uh1bxpSfjXqjRYQ5Fmg+iE6ZsXoGz9iCtcoG5CyAcblWoEvBa3QM4Lc1f2g
 nyN4TuClpJ+VDacwwV2QHuDsAfBUuEz7xD/fT3F5NIJCWRKTJmgVGYcpA9Ytw3JHNPD3RmRHRix
 rk0TjTHTalZvbetIBhCCt0g+1pvP17jSfSUPJezGlJ1y8SJeZg2e/6Vm1CvzozlbpZVbUMb5n/R
 HhCd/AB40KSPBR8LG/8gbDlxcR3qlw595Asllo8JB/L2QMqckUojiaKuodRmM78+puTisW8DaIq
 6gspekVsKmwQN02ph7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfXyyxe7AYZDPMM
 4XChUjbAca/FBiKF9t3a2X/B/2SF1viJKGl44aWazT+zOPYX8c5dZ6WJkVpkq+uESoWvevkrEMS
 8Zg6aXPzDJlCD5KCZvgszFC/Q4S15yM=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0b9c9c cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=Q4ON_txRMTLcrLp_3zoA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1011
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290013
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_193142_899298_141BA434 
X-CRM114-Status: GOOD (  13.21  )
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

On Sat, 21 Nov 2026 15:40:48 +0800, Cody Kang via B4 Relay wrote:
[...]
> +int spacemit_dpu_enable_clocks(struct spacemit_drm_private *priv)
> +{
> +	struct dpu_clk_context *clk_ctx = &priv->clk_ctx;
> +	int ret;
> +
> +	/*
> +	 * Rate left alone: the mode's pixel clock is the DP PHY's PLL. This
> +	 * input only has to run for the "lcd" reset to reach the DPU.
> +	 */
> +	ret = clk_prepare_enable(clk_ctx->pxclk);
> +	if (ret)
> +		goto err;
> +
> +	ret = clk_prepare_enable(clk_ctx->mclk);
> +	if (ret)
> +		goto err_pxclk;
> +	spacemit_dpu_clk_set_rate(priv->dev, clk_ctx->mclk, DPU_MCLK_DEFAULT,
> +				  "mclk");
> +
> +	/* The escape clock only has to run for the "esc" reset to propagate. */
> +	ret = clk_prepare_enable(clk_ctx->escclk);
> +	if (ret)
> +		goto err_mclk;
> +
> +	ret = clk_prepare_enable(clk_ctx->aclk);
> +	if (ret)
> +		goto err_escclk;
> +	spacemit_dpu_clk_set_rate(priv->dev, clk_ctx->aclk, DPU_AXICLK_DEFAULT,
> +				  "aclk");
> +
> +	ret = clk_prepare_enable(clk_ctx->dscclk);
> +	if (ret)
> +		goto err_aclk;

Could these five calls be one call with the clk bulk API?

> +
> +	return 0;
> +
> +err_aclk:
> +	clk_disable_unprepare(clk_ctx->aclk);
> +err_escclk:
> +	clk_disable_unprepare(clk_ctx->escclk);
> +err_mclk:
> +	clk_disable_unprepare(clk_ctx->mclk);
> +err_pxclk:
> +	clk_disable_unprepare(clk_ctx->pxclk);

Then these labels could go as well.

Guodong

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
