Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404EB606A31C
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 13:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vzHk6NJJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wk9Ko46s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fjMMV/V754nkDXuBMroaqxUfg9JeiQmOhykfmIE1NUk=; b=vzHk6NJJYzoiPsit8NvZTXP6MW
	3BQ41MbwJ2CTbjzUAMNCn6tiGWA1KxhJuRT3U7qisdRDjfuiWzWwVOXB1ijUh8v8/Pt0rFj3vEo/I
	FrzxmnhWJfV3N0YnTnQFsNrFYyztXG+e659Nf0Tr99iXTi/h3EwyVvZMjBIG0iOGtAR6z+B7JsnRS
	wUxbtsCgV6RcleuobJ4tnOoEfg6JMdt09p+JjglKZ4Ab62FrocDgOc+4YgOcId+gNzzuww0swlt1S
	CUsJ8PVLxnyRbJdf/nCOXeRoqkBE/ZAAc24aqXnRa+FKfNLl3AGWxaZJdCQ10m1Gm3Denw67Wmxmb
	rMRMhjWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iq-00000004lvI-4APE;
	Mon, 30 Nov 2026 13:47:12 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iM-00000004lbg-3ZeC
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 13:46:46 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4a42b34e930so9299391f8f.2
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 05:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046401; x=1796651201; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXtG7unj8KPVo5ZHcswWaKsEJQuS7Y5YiwYYtQMu/f4=;
        b=Wk9Ko46syR2niMHLWER1NPLjSmrUw3VGXzIIe52xv2KYHDM0OMyC80VolTogfoo8VL
         SFAveFZqZqVi0N4BzdyclHK6SVwn8jQ0F6Hlf3g1CB6tls01BO8IzYMrzmgHzh8l7e3Y
         xK3zft0YLudReTGMGnuBR76wu7+X8o4VX4fHNasPUVJvCVxD/XH9oDTwF7j/uGVQZEzQ
         NHJDcTgxqUOBTfQt/VOHOMb4OTgCS7Co17ABDXgNVSSKgWLJ6uezv8cvYgJuFp34HFzY
         zo/JXpmtOX9/d/7XzuJC1oNv/Yju/Iam5EJFKAMtqs0to/6qf7XpVJN6m4LuwQ1PVHoM
         lTTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046401; x=1796651201;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXtG7unj8KPVo5ZHcswWaKsEJQuS7Y5YiwYYtQMu/f4=;
        b=WUMgtYTqixm2umhCOsZOTgDj4D8PmLH7CAqzzVBpy967WAjtR2qfmLMYprkXCcwPfx
         VYyewtM6rMzzA3Tb9+5smo39RVL+xQ9xJ5poVIZ9z8oQP/EkzuMdFZbFzpd3KjRAyKL8
         I8j7soF7lyQdnFkYobjLzUWFt+mtamWobNf3hm1TZjJfPdscWXagwd/cNEKVKslxbvnC
         cAj0Fx+Ad3tyCC19N+TB+iG73KVjodA5wjmU9HH2cH2ESGjWle2mbO8Z8AEU10n5GMgH
         G6gXkQrvwiT3uI5c6GQXq6GkIIYCc20eowM6Wn37v8o4bHpZT8SnrqL+WdbJi9eNdaDJ
         Uz4Q==
X-Forwarded-Encrypted: i=1; AL+hErFP1lDIlyf2A3lMm13JHRLVv+JzpcOBMbWCpAIKu2mCevfFFYZFNsGPUbOlibu3hRBOYw2oZhoULKU=@lists.infradead.org
X-Gm-Message-State: APuU4Z87brTmGjKsgZMS3WeE9ii/7Hz8BRs41Lq7zuW++dpIyjG9Ecwu
	vwcTbXxvHrgzlNmO9ZuTaKpFAOs91aoBCGwJOt3GGK3/OuT7O66BYm+P
X-Gm-Gg: AZFdTZeikuNry3wP7pNcsnRIgeEQ/MgZAEKjDMpdhM48lArRBnloKF+J3NA0ft6amfZ
	LZuvVZJTehgbJeThbzzvauh9GBEd+M45ABhcs0nvG7DQeo1jZ6/jQmLQSgdg5JMPLthYrzmnoHU
	Xje+DUlRHSSNRZYyGoef6atYDMnIn5p075B5qsVUPQ+gS7VsWsFrvhvIdWZ0vy5hqPLessYtZQA
	ReWl1q8kEW4933ql9/dEUaC72JHM7XpsPQ/JJfCS2Zj2eExrCsDo332af5j/CY/m+DXchzW5DzM
	h6xYaIYRSRBJCc3fb5OkmXf11wT3CrDZ5DHYLyuHs2LE3OGsJcNYe/4QBi5oZ3FuqOYUE/y081p
	PV7wW10ACyLqdUXEZTLGvhlkiP7ZDR/PTIFVFGNqiQsgCIAAH/hXXo12P17a1kYZpwbk37PNjSb
	ckin7zc2QuOdzzB4ZxA4YHrdLqmMy0PuzLtOR1N5lduYgUlAUVrIy/Ax2vXooD5XNM68lQ4Gj4l
	9Prm1+ixGN3fcxI+McKw5lORASfw+3NbVHO7U1CMgTm1bM/GQH3MwPcLT9rHKVcUIqvKfpUU116
	iSTgo4VriNURkO8tSW2sN2JS0s6k65nVOsrDDA==
X-Received: by 2002:a05:6000:2313:b0:490:50c1:f359 with SMTP id ffacd0b85a97d-4abb4d70071mr67707506f8f.39.1796046401129;
        Mon, 30 Nov 2026 05:46:41 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:40 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:18 +0000
Subject: [PATCH v4 04/12] dt-bindings: phy: qcom,usb-snps-femto-v2: Add
 Halliday HS PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-halliday-dts-v4-4-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=961;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=vc+yCVm63yJiTEyLJCU/ghFkRJa2TidHkMEEWzw/3Gc=;
 b=gWwu75RZh5tSMl+LYVXf2TolDngGBrpAoHM/xsVJ48w29n5sjrD73YTwLIcKgcOqmjyH7MKQX
 QbDOtEB2EWbA0hESSqCpNj6Bc8a89ixeBkxzWBxGFhFJRa9aDL0kdOb
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054643_790477_E4D6D418 
X-CRM114-Status: UNSURE (   9.14  )
X-CRM114-Notice: Please train this message.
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the Synopsys femto USB high-speed PHY on the Qualcomm Halliday
SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
index 661759b25064..8ff1db4a1d79 100644
--- a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
@@ -22,6 +22,7 @@ properties:
           - const: qcom,usb-snps-hs-5nm-phy
       - items:
           - enum:
+              - qcom,halliday-usb-hs-phy
               - qcom,qcs8300-usb-hs-phy
               - qcom,qdu1000-usb-hs-phy
               - qcom,sc7280-usb-hs-phy

-- 
2.55.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
