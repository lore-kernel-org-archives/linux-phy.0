Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18025606A333
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 13:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x+6p7Rk5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GejXuOX9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jivG0vAKariZF03AKs8/AhfyMjzoH7yh2ZKtOZL9F8I=; b=x+6p7Rk5CKAPDP79fyfO1Q+TgQ
	7pP8o2uQCi6JN7TACPvgS37k4NbBl40xIu3igbqKjNtq3L85ioZAkwdb4eTrB+k72lUIoX3pbOlpy
	bve4tYxLlr+gUyP0hM0xlqAT2etHbGQ1LN1HMtRlX/bnAucUomwl7ZhwOjktlz2ZlZkZVSCVHCraV
	4Yky3XcfLxarp3um+tlUJh48t50bdT4IqHDpcrUwaj8u7nXjylK/sBMkolQp33v9ani0X7jVbb389
	E9vErhwoMBt8yBwc7nj/OS8GWzRuUCg5wStm1ESavODvkfqd9x1apSx4AbA5AXKAFrRWf7mR2spsw
	oN4YUiMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iT-00000004lgc-2ryg;
	Mon, 30 Nov 2026 13:46:49 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iE-00000004lWm-0zKQ
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 13:46:37 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-491971ac844so9125163f8f.2
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 05:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046392; x=1796651192; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
        b=GejXuOX9Cshh1jiodmaUv/qSq8Wu1/snr6pyRwDuVg48nzEyKkoDT2AKN6Ma2HRZWW
         PRZiDKISE3zMdGEQrHq7T0VS4N+feUCfsKko8lyZskR5Fe3eGL2/ZOA8dEiqERr9C7bY
         +BvjwQca2MkZLxJQAAmw6da44QYolHbJOH4AjzCy7nwUIOoiBBDh4DWaf7XN9VQt+xat
         b+0Uzh6+mPvy/pr66EiQ2aw0oRvZLCzgCKOSN5jU3ntGuwNDFCnNbCtG4/5Vgm16OrEE
         qgRw/Y4USa9FI4tKErGc0fsPhdnUQVdpqntROhp+GFgNMYU+2avTQEXPs3csGBBa6Pba
         rtRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046392; x=1796651192;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
        b=2Of9AyreJpAxIACDi3MJQSevHEtgYYTR5GjB19c+MoZ9QPWe09S7tz2cICnMK9o0tJ
         8T3X514SapR0TT8FJE7nq4PRFhiFbTAYNbNQQFdiLG4TiQjMl4QE7NV0zJ8aAYg/mGbt
         I1DEYhOYHD7qe0Ngi+EoZvW9tWJ+i0UKNeG6sFYBSeHWELgT+Gbr+PPYOugGhBAMvJGK
         +qbevdDf/ewk96wgCM48mV3DzkhyZLWdB7m2uIWujjkgLp9SjUAHc68tUeRfErgeaj4A
         mbvFNLs4tTwxSM/FRqyiL4QGA44dcLlYAj4mt4m4QYa/+Kn4Zlt6CHo50yB4m1AAaGA7
         HhbA==
X-Forwarded-Encrypted: i=1; AL+hErE95rcH4+VmjiSSHAn1sEDPdcvQgsLn8GXoSvlfo7SVN3a7jmDrCCIwhaAAJ1ivacEJ1Uz77y7LxPs=@lists.infradead.org
X-Gm-Message-State: APuU4Z/gnrnucuvym/DBLiP5uxdJ7in5Edy7BZLAj82OTi6izgeZ7v60
	zDTH5wM88W97M39zjX9cdPITpWlcDmbr6kuEEK9758ZoN5ADBaUJjvQG
X-Gm-Gg: AZFdTZfPFHG96zT8Cs5R7NBLUZ27BzedhpdFrI8WDcht0eCupzZXsxZMiw2yLinbKfr
	nqbbuyW/NF8DizxXxrTR5lii00OouPkvUfF6ebfGyq+RUzUsmlTbb5l2594bBLMt6hJE+bJ3f1H
	b/UcE03+5AAqJGr/ZLKpfsEftx8HYT6NkxTzJyRSXfJrKGQF4o737tlgdOuIJAcmqJNOUteTWn5
	pLOwGTsPhJXfjN4v0zdAG3eU3x9Nre+68kTk76eXJIT+NIJdeUAvsO3FHE3bHUknjiyCQbFy3pU
	NfOW3SVSOAIMxVZTbPQUC15sd037z0WobEOx7jgLM8wxb3qvaPi40xrdxTSmtSMpOT77nxz6TBn
	/Pa+s+nwqb9EZD+jOPjo6xFWl+cU7DEl4/WIhQWSk2ciCf+tVXdMvCdGVhvcxf+H29B/oeuX4SC
	a3tOQkNCYFzLlFLOgh8N1YC8sQ1cNnbXk6pHMvXmt/iLhPjj0VvM9vAh0DsuzeUJofIh0RDp5S0
	s2YSlGV/4HiGGFdho6UQtaKkQ7SN9qq/vhPsfF9cwz/zJXU280HD+FDyCbzZ88uaX8WvuI9wBtF
	zgyc6L1yu7LjP8oWM8ovvSTOMU6HDPRSaWV/UA==
X-Received: by 2002:adf:e886:0:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4abb2dda339mr49983942f8f.37.1796046392237;
        Mon, 30 Nov 2026 05:46:32 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:31 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:16 +0000
Subject: [PATCH v4 02/12] dt-bindings: arm-smmu: Add Halliday SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-halliday-dts-v4-2-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1185;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=48k8tRM2Ds8B2KdX/k6MNHyKgJdAqOSEc8lLmnEqak0=;
 b=EmHAEYk0tLIuRp1WX1kdJqjZVydT4dKf2RLVskIX1tOYogdvwrKF/yvtlyDYKR11gA4oxvCJI
 aZTabI/lkBbDBy6yvDkvEangKCHG6/6wsOA6I9vTVItDLXdhbZMw7A/
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054636_187600_5486A69D 
X-CRM114-Status: UNSURE (   9.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the SMMU-500 on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..925afa8cca8d 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -37,6 +37,7 @@ properties:
           - enum:
               - qcom,eliza-smmu-500
               - qcom,glymur-smmu-500
+              - qcom,halliday-smmu-500
               - qcom,hawi-smmu-500
               - qcom,ipq9650-smmu-500
               - qcom,kaanapali-smmu-500
@@ -629,6 +630,7 @@ allOf:
             - enum:
                 - qcom,eliza-smmu-500
                 - qcom,glymur-smmu-500
+                - qcom,halliday-smmu-500
                 - qcom,hawi-smmu-500
                 - qcom,ipq9650-smmu-500
                 - qcom,kaanapali-smmu-500

-- 
2.55.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
