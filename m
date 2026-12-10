Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D345606A6A7
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ku9tBuot;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=STIkVkLe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a0QgnJ8mrZGbREuKfOT+FYqantYATHe6emH+Exs2S9M=; b=ku9tBuotPSuXQi6LAKvWyq/Ywo
	RPizQwK1Qim0q7yJC7UOleeh6mh1MBLp+HsGXFpPXz1V5quuK35Buof8xUiSWluTEgrY6HcYgxnO0
	sVMFn5vKG9C//QYKLbMT0Tm6jiVwbMvWPf+605YrE0Axk8E9pdUvt+qRsfdjPgHfs+J/kKfJXtBcb
	AhcPWVdtllA5g2S/8K0BMy4Nx47NO9832d2SQU6lgGoi4mD72rWjdat9fHViFqPxU21z7dKio1BBE
	Zi0Uqx6NV5BCdmt9Q9Pz1SvQ7G/YSmAipTQsbQADgZ/tM6S7WqDLudR6an24uHNF3mMlAnW9UZ4qg
	XNY52f+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1a-0000000FSxi-3z4j;
	Thu, 10 Dec 2026 14:21:34 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1X-0000000FSsj-1bGH
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:32 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so18277375e9.0
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 06:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912490; x=1797517290; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
        b=STIkVkLeVLFu/gp7EW/qJBXn4Ph2sIDxT+B2Tgw1RxQVCVge89gXBI0SEDkGVqrlQ/
         HWOrZhX33lF7deQ/cvKpbfCYcSCG3/IWHjgF5q58PLppJlQewDoJG9yG2nBUxysAK49N
         U/FEtWw2PY4dQpC4V2oi1jNnYPTGNYJ9Xop8MVOnb7QiLlx48Ao5o3A9poyCaeNq+XM2
         TOljrgxMOgCM+vL6XUyTrh0E8jhEgGeJkqtk024RK9wGAVr4/A6VmtiYa5ptnNZjQZqe
         h+X3s0YMFiMdQe7D6bC1GQ9MdsW0OzdUbZmHb4VbXxwEW5OtCJTW9gjyMgezD6w0Yd6X
         eOig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912490; x=1797517290;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
        b=bsS6GITWVPv8lPG4vgUqxUjYJ/x5Qp/m8rUwFxKMbnKiFAk2vokZBAOzgLBStB4o+p
         ovGCZIUUpzsDyRIapMuKRz1e5JdJ67ZIb5pH9bzuM/TBsqS6Bjp3pXc9T4kjeXMYWQQZ
         SmQUhkEMqDA10/DxTpIP3Q+eqc03bJ482sQXBOcBxwsHnBr3f8ESFwGh0I6MnlRJ7JTZ
         UfPG6xPZ79OMo3wv1+Oo6ME55xvFeCXUGxk/EzE60hGdxlzYTTlEqVamKXyoTbNurrCE
         nYfdTJcX6DjbQXVuzbYF3JRVQujJmAJdk3XnOqhqc16nlQQf6RpsIAiII2Sf3qcLWwRn
         ghzw==
X-Forwarded-Encrypted: i=1; AL+hErGzyCcB7tDcdic23MW2qmEtwT+uE+7APEQ9qH3V4+5L5widWlqjtRNDXS8fmGfQClmOhvLGr8fNzZQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z9reqV3a+WYHOty316kAcH27oMpp/2suvyBNthIi9miZqDUWPh7
	bGPw0Sber7oEruCxPGYeT79QRdS1hJ8NxHoDMegpuXJV3P1RHrYIz5sN
X-Gm-Gg: AZFdTZfe1G9FD7m219oO7kIm81viC311LeSs3FRzyoO50Y0pOJSbA5sbJAKr2q/hFga
	ztcV3iZbY7s9MhxVJXcJtqUMO3zoJYQ2aaa7r5SmAV6W2Qr1bgfVhQLK91D12NrIT2B+PUEQ8IJ
	acT0leWEjLpV9RBqWGQYWyfrPBIKJyCEoKbiRbRM/EcrkJWZYZ0zb+TglUP9VAwb08i6OhHKtnB
	hnHMiK9nLpXyPRsopg+PpfZ0WPCpQPr/jl8dKBNFUgsKv3ZVhAngIRCkXSeJdoMjlVOGvCxhd70
	Kffk8aBLH5eDErUYMSdQ8dSTdmZAGM2q6Z8s90ys4/rRp/KWByOYQb4HA/Chq8YLL9bjEDyYYZh
	LyibkT5Isnr0TWrB6EZw/mVverQ5Ifn3m3cvjNxg7BA50IHpXJEmb6CNwnoB4gWh9/WNODo4FQo
	2z9DDmxckVkHOzE6zAqIM5HtLw322NY1mNjiM1UWi86Q7CNWwvYih3SYV63k4Mc15xbdthwLv95
	s0rbMLDqqhfy9pUkUZIancWJSSQGmcWR0UDsnKRbiCcncro5V6CVj72oMjU9jkN07R24OHb1eTy
	6u851o4rE27adQacyl9o32GVch18Vavzk8s63g/55koNnpnUZ2430eo9oIMXVu2khk0n/PYZ5Qk
	l
X-Received: by 2002:a05:600c:64c7:b0:4bc:2368:13b8 with SMTP id 5b1f17b1804b1-4bc236841c1mr18000115e9.29.1796912489804;
        Thu, 10 Dec 2026 06:21:29 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:29 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:44 +0000
Subject: [PATCH v5 04/10] dt-bindings: phy: qcom,usb-snps-femto-v2: Add
 Halliday HS PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-halliday-dts-v5-4-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=961;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=nq2I76WtSoyzNXWSnUp5g1XlpOyHpW4jDegy1F7Qxn8=;
 b=eHYWjTX+KUiaqBeoRH7P+Z+dHoc4SlCalMmJsRHT0wgN+4gLJkUgduvs3fAxRWQkDbPA5bk2T
 SJXMlmXhE/6DbBI1YAb/ZrlSenYwhugRyxPvtCclFlxdn1W8adADULo
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062131_470806_18A3B247 
X-CRM114-Status: UNSURE (   7.48  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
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
index db00f5a99d80..0832f7c6ccac 100644
--- a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
@@ -24,6 +24,7 @@ properties:
           - const: qcom,usb-snps-hs-5nm-phy
       - items:
           - enum:
+              - qcom,halliday-usb-hs-phy
               - qcom,qcs8300-usb-hs-phy
               - qcom,qdu1000-usb-hs-phy
               - qcom,sc7280-usb-hs-phy

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
