Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86793606A336
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 01:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LPmA41xK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mlc0kvU+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FxBGfBpzOlrFTlueXlk7R7JrrzFYDuxzwGEMbGc08LI=; b=LPmA41xKIgoGrP6YmfrKzM9288
	dOaeTGIXjF7k8i59pf8F2RqcOQpSUJ7L8C31voR0Rf0PM9SW1JUbB80PuGLUNt/UUvaRjgU7mGWqB
	1PGTfEDq78eOUng52wHAWacVgeDuyZD93wTishqMYI+ti3/IheGfNQICJhO/DDaJFiCTEwgIW0sjJ
	SaEaDTU3dAs0J60JR4ZXDtzUY8EWEGV+qGcwT/p/P4zhNw+Ofl/dWhkw5vODAQQx5Ph0HdRPqFwU2
	zRJWxe30KSC5GmtzzxBWgP27/62pSiqxlAXoffM6iqjZBebgV1hC7AuQg7Fsxgkr8eF1fKFKnItfi
	5j8Oawtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0Lb-0000000FUpy-0tQu;
	Thu, 17 Dec 2026 01:31:55 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0LX-0000000FUn3-3s8W
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 01:31:53 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so1777945e9.2
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 17:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471110; x=1798075910; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V4TBHp6ywv8WUQBEjYBpzwlvwxfgHzcvNeA6NQ9tu14=;
        b=mlc0kvU+jHIWEJBR21T2ue5DPRrIyo4NQeHIbQuMsefRfZSNqFIJsLcYOFxTr4MehA
         071+djHMRMFfeZWarA4isC50nb6ZcsLU6KsOGzGJTXySBbGJYyEl1LfWsIN+tzGR3b9A
         q9d9H9GtrDHX+1GtMbQUILVvo3R8I70sT3zIm+xeQ1cCtTBWnXO6BfqsqyuuAvT+KPGT
         h39zkjiDdVLZr+b49xu1N7LELPaJnDa3WMH2xppmHpKZLpU7gxTSvTJyAmRBaUg5iwPv
         MBgtG/C1MUi5+iXQK5xVv4uht7VCUDlhMJ8vlGw7jMeUnHcxUA0qqy7Bfw1I6IBA96Vw
         6F8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471110; x=1798075910;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4TBHp6ywv8WUQBEjYBpzwlvwxfgHzcvNeA6NQ9tu14=;
        b=M37pEmQFSfki7NLSF3YU3R7GihT2HikicnMUf4HK87Psf3kKqWdqPV28Yp2LRn/PeG
         OCBitTEuXs/VEUu831/6M3IjP9UdAdIwWvlIgn/1d5F6M8NkTcYVGEZ81ArbMkOLpJZM
         5Wv++I8/f2221Sec49iG5n9h6nXCOoYAC4HYKzOtoN/Nzu+06WSd63OdAGcVH43qh8xy
         g7u6Ituuh7JohR1yytGmAbtCSj/Q0hDqhIBKaXohYxM+gHYplnJy+sVaWXjuBfsBRgDH
         2w8r64J3radQe2UcXH9/C7ZKo+JIZHCcz+gBQ6siFWQkawtpo5oB6IP7yd9mxQ1cPmN4
         Sddw==
X-Forwarded-Encrypted: i=1; AL+hErFWRsXt0sFMTKXz/Rn4pVo1cduy42GiBxvVICkPflMaKL1g5E24NKuZ1fAezSNKPekvOVKFvFk8BmE=@lists.infradead.org
X-Gm-Message-State: AB4q+uGAkA6AXHXFuvcLveKl0I1n7jRIan0w0d47bFUBuOSyWdTGkip8
	QPwDYrbwGSGbJ+VkPCW7IUy6QynNKDAXHOC+LEtjebyBPPa9PfqHyd9i
X-Gm-Gg: AZFdTZdlP94YDDFlCZbblrIS/TSXAVO1zddYH2tbJGc3yVvX9FAAKTVrqOTZEa5DjII
	Jeby6KqR8veZUEZB442MUEn3gyQj002mUfaaHV5ld7O1wEKcPP8v/FHm+Mjj5NLZLj3OYlU5U//
	Xz6eV0SYQevnBUpbsbVaI8dfyHBaqtyJ1CwJOPNNuJHKHMvwr4uIY2FXs8ePcXfwwppUseTzI4S
	wKShq44aosISy4oYDhpB2ON4w3vC2n+uaGjQQ78gYC7/LCMWh4T4IxqpRqXFxRlhy6o0K5mQCyK
	EP+qjfwBqgWhLXeSm8XQLSg/EsQ22NpLnqI1UWFBWbjMKSZvkmZtkpTb8zYqRUTQGalK6IEO/ks
	goup+8JAw1fjRVfVWo/Lj8hjyQ+Fo8ADSjlaJ32AGdOBpvCKvefpIRLKVl8BhMKeFZY7d6+SUoZ
	qXUQW7BCumwzWjPHyJ7y4LXHkokUUUr4GiECiSNrPeTv9QQKIqPcN6eGrhPNjB6i1GFGvGuW5kG
	Pu9R9OLw1iJtP1pGi913pZoEyx79NK99ogwMCcuAjrZUeGHEYukfGQA7uZ62o/x0KdPnRa6gyyQ
	Tj6Qrg/BQvZt9IsQszO/hfVH7Ds0exDYR4m7TbQaeWpj8xXF7rBXyG0xfxJptqxMUNiIiqiJNKW
	w7qkECCHaQw/+TgRjAiy3CAOZz/1of6WXAiGV5ptzLcdblDUlxD6l+FC8at4S4R1NcQe3dho=
X-Received: by 2002:a05:600c:8b58:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bd9e0faa82mr4888875e9.35.1797471109965;
        Wed, 16 Dec 2026 17:31:49 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm142621685e9.9.2026.12.16.17.31.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:31:49 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
Date: Thu, 17 Dec 2026 02:30:32 +0100
Subject: [PATCH v4 1/2] dt-bindings: phy: samsung,usb3-drd-phy: Add
 Exynos7885 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-linux-phy-next-7885_usb_phy-v4-1-ffd69bd78024@gmail.com>
References: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
In-Reply-To: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Virag <virag.david003@gmail.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_173152_014732_757EBF6B 
X-CRM114-Status: UNSURE (   9.00  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document Exynos7885 compatible.
Exynos7885 USB PHY has two clocks (ref and phy) like Exynos850, which
are already described in bindings.

Signed-off-by: David Virag <virag.david003@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
---
Changes in v2:
 - Add Reviewed-by: tag

Changes in v3:
 - None

Changes in v4:
 - None
---
 Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml b/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
index a9af03066d8d..b258c6597700 100644
--- a/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
@@ -33,6 +33,7 @@ properties:
       - samsung,exynos5515-usbdrd-phy
       - samsung,exynos7-usbdrd-phy
       - samsung,exynos7870-usbdrd-phy
+      - samsung,exynos7885-usbdrd-phy
       - samsung,exynos850-usbdrd-phy
       - samsung,exynos990-usbdrd-phy
       - samsung,exynosautov920-usb31drd-combo-ssphy
@@ -236,6 +237,7 @@ allOf:
               - samsung,exynos5420-usbdrd-phy
               - samsung,exynos5515-usbdrd-phy
               - samsung,exynos7870-usbdrd-phy
+              - samsung,exynos7885-usbdrd-phy
               - samsung,exynos850-usbdrd-phy
               - samsung,exynos990-usbdrd-phy
               - samsung,exynosautov920-usb31drd-combo-ssphy

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
