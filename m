Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F11606A6A3
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 13:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2WABJ58A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eaOz/qID
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Rwb2tyC0DMNeWvbfKZ1gWuPevHj4O7tD8eIfE4MT6cA=; b=2WABJ58A/2WLFhKsOQqjLJuNFA
	B75UaKbm+XYAei1A2ibqG2W6e+U1nIq4OtKoopo8PWf3tJ/DXkQGFv/JoXBnJ0ZJRb/y61FgB19Tw
	c8p/z3ZRGghrn8lkHi2phQzc3NZBgxzRWH3GXIXA/YX20V9apNsoAAA11wzdPT/h7cI4U7w/qDdCW
	mLYNgR2s23tmtSlKFjfUUAQsa0g54cZfJhCyP6bsZXmxhQumlCum4MdI3A6s7Qzsm6lFvHlnUtLUp
	Ht2NYX4+3Qipqowdq/c7xcxri6fK0aiUy3DghXJYw+/BYfPCpZTIvIZWZeVn864YtMuIZEXl46c1X
	V7YoM9Wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1i8-00000004lV8-3xDc;
	Mon, 30 Nov 2026 13:46:28 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1i5-00000004lTI-1YMe
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 13:46:27 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so9014044f8f.1
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 05:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046383; x=1796651183; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mSQQqPCc8gqtnnJd0ytd8KZiV1tS4TZ88w5oywKL4DQ=;
        b=eaOz/qIDFohfn4P2MjboBf5z5NLkuO0SoRTcA5VJniu9nLoYHRItGDwGpA/6yoHfjd
         e6ydJq/b1CBQ5yI/fJy6/SfSKO7XpubFn7u7fC2Z+pqbKibYBx4pVNDhVux15vJlrwy+
         QhQ5q7XGSMebnKb/COnwLgoRDKdeCChis99VnMJD0OcMzlbziGSfdoe4emTVoKkR9y+9
         V9MQZF8WzaE1AN93wbf5ioZVdmchNb4HjDBJIcFpY3MvOx1WOQFv+sOFNjul29lCFYIM
         KEWhGl+eOGUuHKj4o8i6kq8hzK9nT1W4szFRsE1cK4vl2apfp6J2jccI+TnIQcRV6nLv
         2xaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046383; x=1796651183;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mSQQqPCc8gqtnnJd0ytd8KZiV1tS4TZ88w5oywKL4DQ=;
        b=iCx/rBPdb9NVTKgywYZMC7mU3lZNOdve18V6vVVxEIwd6W9NC0ItXykXo2amz5T5T5
         v3OsGiZjW47m8ve6GzPAQp3Y7ZnCwVYJw/5mHzqgeKk+a1+fnLJYZ7Dh0QgauQxFvcqE
         apmh1+CjLIy58X4HtBUvozrQdhSr50/TnLoAqaQ8K4aTkeI+EB5Q4HxpP47gjLMhst8c
         N7i91jNtOogNyUrqBAi37ULTReow7L2CIpZsKzXr/A3rADHzjs81mEp3G28X+Z8tAuNd
         XaaRGkny+FOILvE+K5pQ2Xv1jADk2NGis0RaX4I5KAQ1K7dq+vd7SXtDyIuya29Sv5lo
         9ubg==
X-Forwarded-Encrypted: i=1; AL+hErHYQ6Acc6Z7nc7UyPDZlTK9owJcOFfDT1BAVVU/LPfiIgNEQexTED9Byjzw1nYt93DWhulDklx8RWg=@lists.infradead.org
X-Gm-Message-State: APuU4Z+V4o12L35MvQJKlhabYQodI0FXtu6y0HIM9azpU5oQpyY2kZPa
	hALuDjaJ4WXfJhtCjksDby2b8qEvX0AnuurrnmoRJJ0HmSmO2rWCZr9Y
X-Gm-Gg: AZFdTZf3GD+2bPFaezvpm6i6QPTB70AetdGWW4g7b1dGIyk8EgwXQVXwvF9chgp8Eve
	weA6i8fUwGnZlJBQvueVpb90bbjEWJxSqe3CE1gDuuEfJRff/fJN9/7l82VHuZeCL9G8XGfbr6q
	/VVAlPEitCsceH8a+RlNHP/AQmjLXLsquXuAiZxeDGsbJ/wKLFQBOs2IU3c0kLkh9SXRcPkjuJd
	hr896afx6S4n1XnPpYZej4L5J0ftFo3ZFUn4KwgFujakNRpTf86UsdJhBa2NrT3KD9S24Tn/zNI
	Mtv0HSA+z15YpGAzlWUmpBppe/iwx089PjdoV6isHPlfio/nDxQeAg+lhdOQeaMVZR3S0JxP+ZZ
	/jhbFCgim9OPTOVSI2h6KjdEk0L/FbuLBzM155trNaLjG2/P+4/woev6SzCfVx4suKttxJzUGGZ
	NdQMqTYIboCSmU0s44DJrb9Yv+7OTw5dI32HWiEpKpUtPs8dczn5/MOgDRFcmO5pdCXM92KVDna
	l/ZlY/VL/cOM1rGg0qilyDC1c74VIaIR3/IDPz5L5iTZW9C2uk5dCnztnFW1Rs7dYDO8hdGmKzt
	J6xueMZVTh3FoE3h2uwJbg823HXhHdn3HpvAQw==
X-Received: by 2002:adf:e006:0:10b0:4a6:8012:19a with SMTP id ffacd0b85a97d-4abb18cb896mr45282500f8f.22.1796046383120;
        Mon, 30 Nov 2026 05:46:23 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:22 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Subject: [PATCH v4 00/12] Add initial support for Qualcomm Halliday and
 Samsung Galaxy XR
Date: Mon, 30 Nov 2026 13:46:14 +0000
Message-Id: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIACd+DWsC/4WR2W7DIBBFfyXyc4lgABusqsp/VH1gGRJaL41xr
 EZR/r04sZQ0rdQXpGHm3DvLqUg4RExFvToVA04xxb7LgXhaFW5nui2S6HNcAIWSMarIzjRN9OZ
 I/JgIlui5ASudp0VGPgcM8esi9/p2jdPBvqMbZ42lYsD9IfuM17KbTb36bTI2bUsCSMorkTNI6
 0kU9739Bbnmg/ASmKZBBOl9PcG/THSOlNJIIcCiknphWkzJLNDzlQJO9q5vSepd7EKfU3kVxMb
 Ox26byASEEiGpcMyhKrXZ9Cmt9wfTZKhd5+dlFrYmIZl/4livMGgAWwEzErXmQgXHglSUBY9WQ
 IXIBKIOxbzTXUxjPxwvF5vYZYXLOPrncSaWOwGlGRPGKqarzbY1sZlbuAjlCW8wKx/geQxwGgR
 XrnSifIT5HQzyAeYZlk5xxhy1FbX38Pl8/gYRdMvOdgIAAA==
X-Change-ID: 20261108-halliday-dts-e6ed3a2b5cd0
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=6648;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=6NPy1CPXT65F8bos+UBCqkTdwrhl7VvKyf23mv0Etjs=;
 b=SmPCkux+jGm1s9+T6Hmio3r9ur4XlhK1Ws2Asam9oIO2d7PWI3h1afz277nEVVVaUI5ixZVMZ
 Mva9391VIwODKd66ICZvtDwVvIxw4APlehJ6H/B+62FEM9/c2UvpiY7
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054625_735918_95514B7F 
X-CRM114-Status: GOOD (  18.29  )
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,TRACKER_ID,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series introduces initial Devicetree support for the Qualcomm Halliday
(SXR2250P / Snapdragon XR2+ Gen 2) and the Samsung Galaxy XR headset
(board compatibles "samsung,xrvst2-rev22" and "samsung,xrvst2-rev25").

With this DT and the driver series, the headset boots to an initramfs
with a shell over USB NCM.

UFS, cpufreq and the thermal zones work too. PCIe with Wi-Fi and more
will follow.

Dependencies:
- The dts patches need v2 of the clock series:
  https://lore.kernel.org/r/20261116-halliday-clk-v2-0-28208928da36@gmail.com
- The dts patches also need the TLMM and interconnect series, which are
  applied to pinctrl-qcom/for-next and icc-next.
- The SoC ID patch needs "soc: qcom: socinfo: Drop DT bindings with IDs":
  https://lore.kernel.org/r/20261123-qcom-socinfo-id-dt-bindings-v2-0-4504c1ce869a@oss.qualcomm.com
- The cpufreq series and the TCSR, rpmpd and UFS bindings are applied
  to the cpufreq, MFD, PM domain and SCSI trees.

This work was made together with Claude, ChatGPT and Gemini.
Reviewed and tested on my Galaxy XR.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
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
Stanislav Aleksandrov (12):
      dt-bindings: interrupt-controller: qcom,pdc: Document Halliday PDC
      dt-bindings: arm-smmu: Add Halliday SMMU
      dt-bindings: usb: qcom,snps-dwc3: Add Halliday
      dt-bindings: phy: qcom,usb-snps-femto-v2: Add Halliday HS PHY
      dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add Halliday
      dt-bindings: crypto: qcom,inline-crypto-engine: Add Halliday
      dt-bindings: thermal: qcom-tsens: Document the Halliday Temperature Sensor
      dt-bindings: firmware: qcom,scm: Document Halliday SCM
      dt-bindings: arm: qcom: Add Samsung Galaxy XR
      soc: qcom: socinfo: Add SXR2250P SoC ID
      arm64: dts: qcom: Add initial Halliday dtsi
      arm64: dts: qcom: Add Samsung Galaxy XR

 .../devicetree/bindings/arm/qcom-soc.yaml          |    4 +-
 Documentation/devicetree/bindings/arm/qcom.yaml    |    7 +
 .../bindings/crypto/qcom,inline-crypto-engine.yaml |    1 +
 .../devicetree/bindings/firmware/qcom,scm.yaml     |    2 +
 .../bindings/interrupt-controller/qcom,pdc.yaml    |    1 +
 .../devicetree/bindings/iommu/arm,smmu.yaml        |    2 +
 .../bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml    |    4 +
 .../bindings/phy/qcom,usb-snps-femto-v2.yaml       |    1 +
 .../devicetree/bindings/thermal/qcom-tsens.yaml    |    1 +
 .../devicetree/bindings/usb/qcom,snps-dwc3.yaml    |    3 +
 arch/arm64/boot/dts/qcom/Makefile                  |    2 +
 .../dts/qcom/halliday-samsung-xrvst2-rev22.dts     |   12 +
 .../dts/qcom/halliday-samsung-xrvst2-rev25.dts     |   12 +
 .../boot/dts/qcom/halliday-samsung-xrvst2.dtsi     |  215 +++
 arch/arm64/boot/dts/qcom/halliday.dtsi             | 1871 ++++++++++++++++++++
 drivers/soc/qcom/socinfo.c                         |    1 +
 include/linux/soc/qcom/socinfo.h                   |    1 +
 17 files changed, 2138 insertions(+), 2 deletions(-)
---
base-commit: ef922b721a5e99348fc1f5801fdeb427ee14ee9f
change-id: 20261108-halliday-dts-e6ed3a2b5cd0
prerequisite-change-id: 20261108-halliday-tlmm-f250374110e0:v4
prerequisite-patch-id: 93f99b14fb93baf1aa68e010d29d463cfb616b9e
prerequisite-patch-id: f94f62e85a4afa1d5caf06ca16e2ea2abe1e99ed
prerequisite-change-id: 20261108-halliday-clk-362190f4f5dd:v2
prerequisite-patch-id: 765d40b7543dba6580852939a5c3d177f12d0a1e
prerequisite-patch-id: f12c958fceb125bcefd8dc9de139f30a371f85a4
prerequisite-patch-id: a6559b14fa1badec8e7752940362d68306523557
prerequisite-patch-id: ef47e531053032f65d3d600e2213c8a78e50f20b
prerequisite-patch-id: c4b2cbea76a00aeb699d706e09a899aa18e510d9
prerequisite-change-id: 20261108-halliday-icc-65a5442be859:v2
prerequisite-patch-id: 94cd5dee75e96876c6a42852cf6d1b52df1c7ace
prerequisite-patch-id: 9ad58176d603ffd84e7f1239c3b646cede4c8a3f
prerequisite-patch-id: a5df517be2541ab439d324dfe23ceb4c71a0e655
prerequisite-message-id: <20261123-qcom-socinfo-id-dt-bindings-v2-0-4504c1ce869a@oss.qualcomm.com>
prerequisite-patch-id: cba901b3668891005366e6c699866823187d2e6b
prerequisite-patch-id: 165b8370594197636821e98c434c0db01db0f953

Best regards,
--  
Stanislav Aleksandrov <lightofmysoul@gmail.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
