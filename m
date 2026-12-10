Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9271606A330
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ud0tiYHF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wx5xs4ij
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eEoLo7CdQUKrc1wjzjuSnsYb9Zm2aHoptrkOqqV4HIA=; b=ud0tiYHF75KRjgxQMc2FNpNOXS
	VqSef7IOs2jfhG1d3pVCS/BaroW54bVlmBBisfjfdolX7BXCVPSk41w6XE1U6d4OwffB0MHlrqqIc
	+CI+4NkEqYbI5bbZBua4n8jsONScUcL26Gmm+8Mz1SIoZwYypb6qI8Nl8Nm2EBPBDFwEFcAhPCW8h
	bDm6xzFOc73TmIKcM6GdPEYRBcdFaXUHz1fgdP6p1U26sHRLhr6L7SDqliTB7S8OdnVhrIMUEW36m
	nHzssU5/hYaLkMfnrcDRfSwd0ZbB+yodj0D/KG1VAH0EaUpccudRVRQfNmp+8qW2eTwrF2RCQ6n5K
	fHRzqX8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1N-0000000FSiQ-2f7m;
	Thu, 10 Dec 2026 14:21:21 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1J-0000000FSdx-1MNe
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:20 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so16854465e9.2
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 06:21:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912474; x=1797517274; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ylB7xIjnFsLAWUDNNkiS4wDmm06FGlu2+txrxGo3ZBI=;
        b=wx5xs4ijT6bGnsXZergWMwnXm23YdIcJ0MieXLEAwWzokFVVo8dJLQaHskf5nHXmzo
         LaTKFW98cSF4UiYjFRpOPu29ilCxoCb+cjLl1oDCE9BgNYZZwAdFFJ65S+0/hY8/owBa
         QPxX/VpTPzxDJttqSD7V0usU3bCVrk8IvAr5VqAED2DLhgszsmYmbX/Qk7W8UDBsPZ6X
         259iYrqUohBK5cfJlgy65U11tgBuIz8SLs4dx5iapPAWSdvKaWEDq+Mzu6MM2LRYILYC
         q6f7fWlpAgOQ8XhDnMkpd4zRFHQsE+o6U/xkiIEmtDlfCas5xuoL68yBF1XUSIR4sBsI
         9RzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912474; x=1797517274;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ylB7xIjnFsLAWUDNNkiS4wDmm06FGlu2+txrxGo3ZBI=;
        b=q/Rh8cWddeRFgI3y3e2/KHzsMnySHGu7nlWdEe62evHFeVirPb+r6eYuy2iN74RDqi
         ZEMbeH1WjOmO9V8Y9noN1/IFJZR3+PevLb4refCkp/fw5G/3IU0dF8wGoveIX77sETXu
         sxJc36qfPQBymZDgahrlPTh45pG/Z1hbhmKDMiz+jGQDWlq6/i+rTqnx3FTOLWE2Vgns
         0m6QL4i2CdBDulcNpspUta9EXykjs4FblHpKx8W9LN3ybTY7BTGfHcruDfBM3i3Huyaj
         P7kLYjUiRHAR0b9h1IvZHTEZCgTyUEY2MH17zVqTVqBTHxJAwBFsH3T9wMdNq6+YL1yI
         Ujeg==
X-Forwarded-Encrypted: i=1; AL+hErFkq48G/lO+sUziU6nn9ANvNspFRuRR7supZ95Pq8q+FakzsMH0mzA0lbK8H9DcJC6/hYO2nOtpd2E=@lists.infradead.org
X-Gm-Message-State: APuU4Z9H3gr2Y4pF4/4Pk4uAXdUk8usG5kUIr3wsy7niJ0qcTobGcAYN
	ZQ9HwlVJ9XhvcB6YMGeaY7H1Q8Ya+QmV/Hbbz4dIeY+65GXY9nq05ZhA
X-Gm-Gg: AZFdTZfAoMOvmSQamxjVWP0BWsNT1QjfnO8GUkbY3gL+Z3YCgvBUyccaaP27FU4IvsW
	Qj1MV9zF4/5KZRC5/GPd38622wnQph/lWiTzYG1gjLAX2LYC2L1NF5FISLWIHr1qArSLx5r07Rl
	UcjNyy/U73+SwS5GzEYJz8qwYy+Q4ukofVb2K8z7eozKMyfxUUCtyh+8AqeXcWotMrZUHfPQvaX
	Bpdz9Uu+gtTApuQCPDoZUfupP09W0YbNCZD1z6ZiurYI3c9p7Ym9qjeFRPWJGOo8VPnUshC44FN
	YsxLi/navCu5pwx0HJ8OWnFTeLh1/YhhEkwNmh50fwbH4pH5H6N3UThrtmJaN44nTYJa8eWUhjW
	yVrcAtIYbkaG/cwxIYtTNtilT3mA0Fy1fmZGEWqnjb30paO4nw/U3E51sZYmYGy0DH1kHwrCaL0
	tMlsV8o+uxQD8gjPK5uI4j+7z6VRyLUjJ1UuoE+82YefDLhjhQ+eNxyOSnGGjsACWxubPN6jIEx
	BOlYrmwrxPiI+XlX1+cktt2tn5nFhDeVMZHS2+kbR7Tkns80NLGPz3cwKKznhimrdU1Spbt7iLt
	S2DaJjOp8lnJZHJUcyPtG+1AfgwUtJ/cIDjJNq436L/PWfneebHoVl37KUTaJiHVswbxtP/ICMe
	U
X-Received: by 2002:a05:600c:1f91:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bc0ed3e643mr118507315e9.34.1796912474351;
        Thu, 10 Dec 2026 06:21:14 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:13 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Subject: [PATCH v5 00/10] Add initial support for Qualcomm Halliday and
 Samsung Galaxy XR
Date: Thu, 10 Dec 2026 14:20:40 +0000
Message-Id: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIADm1GmsC/13OTW7DIBAF4KtErEvEAMbQVe4RZcHPJKZy4gYcq
 1HkuxcnreqyfGi+93iQjCliJu+bB0k4xRyHSwnN24b4zl5OSGMomXDGFQDTtLN9H4O90zBmigq
 DsNw1PjBSyGfCY/x61u0Pr5xv7gP9uHT8XCS83srO+HfWxTwO6f78xATL6++e+b83AWWUawMgr
 dNg2t3pbGO/9cOZLEUTX2FQFeYL9oZLob3yUtVYrDBvKiwKbrwWAJ65lrkayxUWrMKyYO2CUHj
 UxrVyjed5/gblaaJFhgEAAA==
X-Change-ID: 20261108-halliday-dts-e6ed3a2b5cd0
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=5258;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=oez903krqDSPaiYhkPPcMd8CqD087Liqm9mrwLLmhn8=;
 b=NjZDnBwkjyyZsUtS5jXMHI12LZv5YQ6B0i+BnWhNgt++2Hi7sihDonkkCTXRyCGYpYT3peja9
 BX3j51FiAiuB9RSwhx6OE7Ob6rJ0PFLRsmEqyShJ0mpUKQ9ZJkPCyKX
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062117_419497_CE90ACD8 
X-CRM114-Status: GOOD (  16.72  )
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

This series introduces initial Devicetree support for the Qualcomm Halliday
(SXR2250P / Snapdragon XR2+ Gen 2) and the Samsung Galaxy XR headset
(board compatibles "samsung,xrvst2-rev22" and "samsung,xrvst2-rev25").

With this DT and the driver series, the headset boots to an initramfs
with a shell over USB NCM.

UFS, cpufreq and the thermal zones work too. PCIe with Wi-Fi and more
will follow.

The series is based on next-20261209, where all dependencies are already
present.

This work was made together with Claude, ChatGPT and Gemini.
Reviewed and tested on my Galaxy XR.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
Changes in v5:
- Rebase onto next-20261209, which has all the prerequisites
- Drop the tsens and SCM bindings, they are applied (Daniel, Bjorn)
- Rebase the ICE binding, it conflicted with the Glymur one in cryptodev
- Board: move model into the two .dts and add the revision to it
  (Konrad)
- Board: add Konrad's Reviewed-by
- Link to v4: https://patch.msgid.link/20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com

Changes in v4:
- Split the board DTS into halliday-samsung-xrvst2.dtsi and one .dts
  per revision, rev22 and rev25, and add their compatibles to the
  binding, as discussed with Konrad:
  https://lore.kernel.org/r/34fd1f24-0bc8-4b72-9544-ec4d74312232@oss.qualcomm.com
  Drop Krzysztof's Acked-by from the binding and Konrad's Reviewed-by
  from the board DTS, because both patches changed.
- Drop the rpmpd and UFS bindings, they are applied (Ulf, Martin)
- Add the Reviewed-by tags (Krzysztof, Konrad)
- Link to v3: https://patch.msgid.link/20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com

Changes in v3:
- Drop the TCSR binding, it is applied (Lee)
- Replace the qcom,ids.h and socinfo patches with one that adds the ID
  to include/linux/soc/qcom/socinfo.h, on top of "soc: qcom: socinfo:
  Drop DT bindings with IDs" (Krzysztof). Remove Konrad's Reviewed-by,
  because it was for a different patch.
- Rebase onto qcom/for-next, where that series applies
- The cpufreq series is applied and is no longer listed as a prerequisite
- Add the Reviewed-by and Acked-by tags (Krzysztof)
- Link to v2: https://patch.msgid.link/20261116-halliday-dts-v2-0-2c92438c6c46@gmail.com

Changes in v2:
- Order the patches by subsystem, with the SoC ones last (Krzysztof)
- Squash the "halliday" codename patch into the board binding
  (Krzysztof)
- Add the SoC ID patches, which were a separate series in v1
  (Krzysztof):
  https://patch.msgid.link/20261108-sxr2250p-socinfo-v1-0-06244862f5c6@gmail.com
- Move the OSM L3 binding to the interconnect series (Krzysztof) and
  the cpufreq-hw binding to the cpufreq series, so that each subsystem
  gets its patches in one series
- dtsi: Keep the Linaro copyright of sm8550.dtsi, which the layout
  comes from (Krzysztof)
- dtsi: Drop the empty chosen node (Krzysztof)
- dtsi: Sort the thermal trips by temperature (Krzysztof)
- dtsi: Put idle-states before domain-idle-states and
  arm,psci-suspend-param before the latencies, like glymur.dtsi
  (Konrad)
- dtsi: Use 0x0 for zeroes in reg, ranges, dma-ranges and
  redistributor-stride (Konrad)
- dtsi: Break the reg-names, interrupt-names, clocks and clock-names
  lists into one entry per line (Konrad)
- Cc Ulf Hansson for the rpmpd binding
- Link to v1: https://patch.msgid.link/20261109-halliday-dts-v1-0-289114ab8197@gmail.com

---
Stanislav Aleksandrov (10):
      dt-bindings: interrupt-controller: qcom,pdc: Document Halliday PDC
      dt-bindings: arm-smmu: Add Halliday SMMU
      dt-bindings: usb: qcom,snps-dwc3: Add Halliday
      dt-bindings: phy: qcom,usb-snps-femto-v2: Add Halliday HS PHY
      dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add Halliday
      dt-bindings: crypto: qcom,inline-crypto-engine: Add Halliday
      dt-bindings: arm: qcom: Add Samsung Galaxy XR
      soc: qcom: socinfo: Add SXR2250P SoC ID
      arm64: dts: qcom: Add initial Halliday dtsi
      arm64: dts: qcom: Add Samsung Galaxy XR

 .../devicetree/bindings/arm/qcom-soc.yaml          |    4 +-
 Documentation/devicetree/bindings/arm/qcom.yaml    |    7 +
 .../bindings/crypto/qcom,inline-crypto-engine.yaml |    1 +
 .../bindings/interrupt-controller/qcom,pdc.yaml    |    1 +
 .../devicetree/bindings/iommu/arm,smmu.yaml        |    2 +
 .../bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml    |    4 +
 .../bindings/phy/qcom,usb-snps-femto-v2.yaml       |    1 +
 .../devicetree/bindings/usb/qcom,snps-dwc3.yaml    |    3 +
 arch/arm64/boot/dts/qcom/Makefile                  |    2 +
 .../dts/qcom/halliday-samsung-xrvst2-rev22.dts     |   13 +
 .../dts/qcom/halliday-samsung-xrvst2-rev25.dts     |   13 +
 .../boot/dts/qcom/halliday-samsung-xrvst2.dtsi     |  214 +++
 arch/arm64/boot/dts/qcom/halliday.dtsi             | 1871 ++++++++++++++++++++
 drivers/soc/qcom/socinfo.c                         |    1 +
 include/linux/soc/qcom/socinfo.h                   |    1 +
 15 files changed, 2136 insertions(+), 2 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261108-halliday-dts-e6ed3a2b5cd0

Best regards,
--  
Stanislav Aleksandrov <lightofmysoul@gmail.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
