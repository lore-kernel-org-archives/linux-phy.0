Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F1D6606A684
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 10:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d1+Xr073;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OrJgq/IX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5i7c+oCTuI7+vlFKs1YJd6finrV9OxDIzTfJh8j8Fzg=; b=d1+Xr073YRfgGPNM35z9OucyGL
	5SpEBkra1Ulodq1g6MHA9U2AVd3sUen9eZtDe90UEPUtGWEPZc+eW2NhPjbaHqpXoGssJSKJOQo5P
	H9Hd+tOcHAJP8IlThue4M3dOTbd98sAm8vz6+mhDvHZJmzL6/NYqznx4LGdkXw/LmTEQmi4qi7QDu
	BJMB5XUbkhVzwTAVg3qmzGRFq4Ky38ysm5qOipdV0UylUkAtZy4Trhw2AjWhc1hLouDbgKyUbSMsC
	8yNbMcQoQP4q5+VORLoaR3UZd+/LYL/6iWWd0A5zdOksVRkuTnRTbcyPqmFMJ8roZk1Ko3UUXC4D9
	DIkJ8tWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmJb-0000000DOmR-3OHT;
	Wed, 16 Dec 2026 10:32:55 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmJZ-0000000DOky-2yFn
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 10:32:55 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so2028689a12.1
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 02:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417171; x=1798021971; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dLx8TwNDN35rKn2XcP1/n/a4R/kSwC1sC3EZHE25ODg=;
        b=OrJgq/IXekUSdHEXX+gCGJ1uH5xhuDkjvgbDmWUylYhSlL4FPXadKqvJKlVfYoexoS
         zrpn40NLV4mZnQ/SGVoZMSEhIOD07/Y50I38186WMC2QVR5n+4vN3HsHmHYTt9v2DVqD
         ATVQQoeiT3W/AUwJNMmveIC4NZX3WG+T4Bm6qIdMocJ1wVAtAYnhzHZld+Ps57HmLM4R
         nriTfyOuTPo2Ki7Hb59obX0g9PE0LQXFPHSbimmDAI38L7etpo8LadCjZZ5GLXIE3Pmi
         la1F4ujRkZsnMqsoSkmC4s89Bm9H1Kg3Aoeea/CTgJ8lGFXAe3x+tHg/O0LfaUgsNAKs
         AzMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417171; x=1798021971;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dLx8TwNDN35rKn2XcP1/n/a4R/kSwC1sC3EZHE25ODg=;
        b=c4Ha6BOqFx61ILkXBxx82opysUb99xIIlxZpmbFQmJKCK7t1ih6vt+4cMifV40m5K6
         0V46fFx6ub2wMIA24Bu4d365WT0jvBWvC7R9GSVAmbeqF99vcEz9QRip2KEC1eK31n5W
         vy2BwXw0lXSe6Hx9ZHyKgr9vvRO8DYbuFlW0sPj0T9Yi/MAjwQw7y+FDaPYOm7Oz/DRu
         vh/7eB6KgByGxjVqDnqp3PnTO+r2v3ZpDofLiQ6UUFafrt9THiJ1EZaWTNFIVS5pJY/I
         9A/o3D+DxjS/giDTRamH9Iwf2NDQGgjCkNhF27ihCEfGEtyysuCfdF2tWRCea19XnkGV
         YZJw==
X-Forwarded-Encrypted: i=1; AL+hErGPmvq9TfLNhoISHw3Ovb69SjjC41chdUraTSDRNOhB4J9oxmfm6DbzDWpEuEwk7ZTa+MAtyhFU2qM=@lists.infradead.org
X-Gm-Message-State: AB4q+uE0vjE/XJTJO7gbUlCusikry4HQsFQdFp3l8PGWxjmntXa61Q+p
	SCFRCeNH807r1Bc4Wzz/UGpp1AQ7UEwC0fQecHez1/rOkM6lipWMZG5zIKO9aUOoBLU=
X-Gm-Gg: AZFdTZdEACxdOATlVdHSyPpsRSPZMwe5cSatynEdhGDiPOVL5dN3Dt2JYMy592Rn/l9
	gLm+Tz8mQHqZMj6+9QWW6dvteUqYSG0bmh8WD1yhxEtMaBd0eDQdcTyTivNmoAhRdsBTSygwIbW
	5flvP/K4KBeW+hSZZ4QsBbSIcv4qC2JJ1gfvvqn1EY4+OZ6/XfZ7tmKgRs/CSqiJZM6JPfh4X/C
	QkS86pYUetouj+y1uZSSLRvJ9tl23kcGLrjPdDNfPv8BQxO8MvxjitAfLccg6HusarmzRH8LYZm
	ioaS9pFYmfxQ0SQ7dyUiuXDwFb1CpI3eqkj+enMmDoyunSfIW2r6gTPGgKBcAHDvMsXQNXu+vDn
	XDjF0r8L9TzFBUILWI0mWvz6RPxb+LtlPlyZbqDG2SrvIhzo7FCejKxYWyAY0u7feRADxYFnlU8
	pVeHAclqwMrCeL+61xCDwvnnbFozi1g8IUWEDHfDfbh8weOh9k4Vniey5zKPL0Tc4jF2ee4DoyL
	3b4nIySOvtyFFfZHgpIISgh2AYGwYoqkLEdsJ3ytEyQ2Qk1FlFFPGwz8erFh5a2jJ+6SNuyJQp6
	Xq6TTSnlpg0U2Orgx+RR7kbGHXIEsc3CPyfb/w==
X-Received: by 2002:a05:6402:13cd:b0:6bc:703f:63d3 with SMTP id 4fb4d7f45d1cf-6c95af41628mr1171385a12.0.1797417171137;
        Wed, 16 Dec 2026 02:32:51 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:32:50 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	jonathan@marek.ca,
	lumag@kernel.org,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH v3 1/3] dt-bindings: phy: qcom,dsi-phy-7nm: Add SC8180X
Date: Wed, 16 Dec 2026 13:32:41 +0300
Message-ID: <20261216103243.345527-2-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216103243.345527-1-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_023253_794905_90A5DB64 
X-CRM114-Status: UNSURE (   8.00  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-23.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SC8180X has two 7 nm DSI PHYs. The downstream SDMshrike device tree
identifies both as v4.0, the same revision as on SM8150. Using the
SM8150 PHY configuration restored readable output on the Huawei
MateBook E Go LTE.

Document the SC8180X compatible with qcom,dsi-phy-7nm-8150 as its
fallback.

Suggested-by: Krzysztof Kozlowski <krzk@kernel.org>
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
New in v3. An OpenAI coding assistant compared the PHY descriptions,
prepared this patch and message, and ran the host checks.

 Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml b/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml
index f397ba3f..d6358daf 100644
--- a/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml
@@ -39,6 +39,10 @@ properties:
               - qcom,qcs8300-dsi-phy-5nm
               - qcom,sc8280xp-dsi-phy-5nm
           - const: qcom,sa8775p-dsi-phy-5nm
+      - items:
+          - enum:
+              - qcom,sc8180x-dsi-phy-7nm
+          - const: qcom,dsi-phy-7nm-8150
 
   reg:
     items:

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
