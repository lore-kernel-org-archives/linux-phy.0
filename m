Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A22606A320
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 10:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IUJn0Axs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DmMTPAUe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/Ev5fvxY98nVcufC8STtbFLvDewYDTc76AwG95qQ+JM=; b=IUJn0AxsL1pQA/5dHb3IRzdflC
	oYC1bpYnwpKDtN6zCCjBpF4tYrtMKYzBpNQeBS74klA1ShP0YFu+f8ezboiJnZfFrDkTqRAexXkTA
	GLM6zgbUIs5ODZgcUsoQrBnWxVD9dgQTWe3oqDl2gXaaqR4FUoCfD0BE7IDmRff90gOmkZqaKUVXy
	oykSie2A/bJI4KU0g6Ozv3rBxvSEh16T/zDFBlQsYzBU+SXS0sZh7AAOkvW0x0jQhWbTzUMOgs1oa
	JdmuW+dYwU0b0Ye4Dzdci1x5Ydn8ft0gkXQzLwppfJJ2nFdAeHInsooiRw20DmcdZcHH3IIcHnbVE
	pxwqaroQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmJe-0000000DOnl-3YpL;
	Wed, 16 Dec 2026 10:32:58 +0000
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmJc-0000000DOm2-2CHI
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 10:32:57 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso3310682a12.0
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 02:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417174; x=1798021974; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwvfMPJXGDsNrv0FOvpK2Ujh8SX+gyhdNwwtnn9cIrI=;
        b=DmMTPAUertMigdNzIYIZnknjTeCLrh7ECDx8AI5dQEOM3ZVeuM1Ej1S3kKAEXE+Z9l
         CTW/E8aLw+3uP9qVc3KTcMhB2RiqlnsbeelVuvy9vUO8dXDQg7Yz7QOMmmTmrZg8FJzr
         iD5qoOnpiSYTCLkpEKp00f2uzOv6hnyvNacGKDoHnnif/wmju/djeZwEX4ickEy0ZuPH
         6VxYN8b6ZML550XxpnukvCWXiq13Molljt/oOyGAzBhTNLza3P4oKkk/1ZfVI2Hi5eZt
         /AK6Mqeni4upLPxcao51tupEUxc8MNP7ixVreNSxZadukatJfQF2cvIFyvaXZRJ6/mdU
         tnsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417174; x=1798021974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AwvfMPJXGDsNrv0FOvpK2Ujh8SX+gyhdNwwtnn9cIrI=;
        b=LVR0DnN3+la2sr+In9a7d/NSa3XzeIAbOQvaGS/cVb3HnVdgJsQAuniLpYazF7frXr
         DWi6z0pfJJf/aaOE5M/Hmi32xiCfXDvRgVNdRcrdDn+1wwiAqXGHbn/napvMObvV+joq
         dazXAqKWxS3C1uSe30UzOxioKKRFpsc0ySw0I9gl+CC33YU7Rm+NKN8l0xL5epEoaMFV
         DSrae7GSnkwj3IQSlqMGwQPYBHDKGWqNns5gq7qQFO6rMvnPl8iF9lp8Xp7yQvBZInNT
         vC6ZXlNvetFN3b3DUpQJzyS2oemKi0xJwMa1Fyja+o1cWDsN9Y2HYwdn1kAnivd2eAwS
         b22Q==
X-Forwarded-Encrypted: i=1; AL+hErFA/u41zKbdOS+cs6djY2ZpDMPwQzSHrSm34Z4dlgqcvHJBOfeUVwdNjFR3mbmKL73gxr+AwX8sgmY=@lists.infradead.org
X-Gm-Message-State: AB4q+uEiQNg/h/bql27BE+fWzQ7bEYeMxqUhDa+hz8/kZNg9lggGTO9B
	YSXIKBHKTMi/BBnbUN7xNAkKF8hOu6xWsQn12n+pLb7+hiCDtb0ZeO4QZ24Xt9R4xBw=
X-Gm-Gg: AZFdTZdPRMHZG+CGPhyE/+MV6WYDU302WkD84StAWDRm65AIz8UrV7DBTXxeRit5qB+
	KQ96670EAZAjP5GW3kU5l/1MGFTBJPYq1UY/QTY2eboZTxaR/1QS6sJlrv3efbCgNJYrhTOyZzb
	xP+bHApY+v0Txoj7HQM/tFtqgWtVzlFLSoDdxf+FXVAW4p3ZlbNEbVj34Ve5DnsBEC3oDZZVESX
	GjdQFn/iylYl7umQVdS96VciM4YGQpKvmBZXdMpuYm5rD5RPxaIinmLvgM0Lc8vNNuHvEPvUAC/
	XE6cvcTb9p99K+t5VnLiL+5UF5lGw+t47EfjK6+pLWgMg1Dz1LYc1hYjOz9x4sdZHiOXxfE6yZ5
	yaNCKSC439FHcXhLz19HTnWPMFWCafJkGJaLO0tDeP+qRgq0NGGt+jJyZcvWQm92AJ8NhnJAdri
	KZWmqPhL7vSFXgdrHF6+m/NWSLCKuPnm+IvR2tK4MFcrozP9neESTJbl6rfKpYwl0BZtLEQiKNe
	22/iCX67ET/UBCCTsnWn38vsFGWL5g0qeIeK2XjIclD3WhCVJYeRh55AECGHF8jgGPHanQFcvIc
	p5Ip0ImEEphmQIeOpyD7bz9koopZhIaPVejFcdM=
X-Received: by 2002:a17:907:7287:b0:c56:752e:9229 with SMTP id a640c23a62f3a-c56752e949dmr126108166b.20.1797417174364;
        Wed, 16 Dec 2026 02:32:54 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:32:53 -0800 (PST)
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
Subject: [PATCH v3 2/3] dt-bindings: display/msm: Fix SC8180X DSI PHY selection
Date: Wed, 16 Dec 2026 13:32:42 +0300
Message-ID: <20261216103243.345527-3-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216103243.345527-1-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_023256_588049_FFB1EA7E 
X-CRM114-Status: UNSURE (   8.74  )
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

The SC8180X MDSS binding requires qcom,dsi-phy-7nm, which selects
v4.1 PLL and lane settings. Both PHYs are v4.0. With the v4.1 settings
the Huawei MateBook E Go LTE displays noise instead of a readable
image. Neither in-tree SC8180X board enables DSI: Qualcomm Primus and
Lenovo Flex 5G both use eDP.

Require the SC8180X PHY compatible and update both examples. The PHY
binding specifies the SM8150 fallback.

Fixes: fd5c9b3c99da ("dt-bindings: display/msm: describe MDSS on SC8180X")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
v3: Require the SoC-specific compatible instead of retaining the old
    value as deprecated. Explain the impact on existing boards.

An OpenAI coding assistant checked the in-tree users, prepared this
patch and message, and ran the host checks.

 .../devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml   | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
index 00e82bdb..d4645c59 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
@@ -78,7 +78,8 @@ patternProperties:
 
     properties:
       compatible:
-        const: qcom,dsi-phy-7nm
+        contains:
+          const: qcom,sc8180x-dsi-phy-7nm
 
 unevaluatedProperties: false
 
@@ -267,7 +268,8 @@ examples:
         };
 
         dsi0_phy: phy@ae94400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,sc8180x-dsi-phy-7nm",
+                         "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae94400 0x200>,
                   <0x0ae94600 0x280>,
                   <0x0ae94900 0x260>;
@@ -339,7 +341,8 @@ examples:
         };
 
         dsi1_phy: phy@ae96400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,sc8180x-dsi-phy-7nm",
+                         "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae96400 0x200>,
                   <0x0ae96600 0x280>,
                   <0x0ae96900 0x260>;

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
