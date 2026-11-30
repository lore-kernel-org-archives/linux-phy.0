Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B26E606A320
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 13:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I4KI/1VV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kz1xpnRO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VnJ7JLKcUbTg0Sd/1iNz3/l+wPbtZXBAwe1SFBdNDZY=; b=I4KI/1VVMhlwTZrxgShfuPjb9I
	YBr3Cyh2mDuHIkFyrDoBmnzsZcmynXB33KdFkpfz9VeSsAVzlAcPxZXgsOM5QJN4CCIM7i/anibZu
	4t10JeCqa61Ct+3KquwJ6fw2DX8yQxw7MWg3dG+wGnilIFPnqAHks5JWIgvVpvlM99OxRIiLh5OdC
	YF0Vk8hIAnzbYBdtr1PfrQ0wkCwaa+eSkJmt/Q+8+n1GKOLQ/GOy3SR74MvkbfLLy/03atc95twe8
	nYA7jFe3UmGbkaQkX3Iev2H7ppDvZMIwwoKixLnP4dAVyvweiXl5j5++r1N2FjMZUkBwbrrN0mwax
	XIh2bQTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1jV-00000004mcR-0szr;
	Mon, 30 Nov 2026 13:47:53 +0000
Received: from mail-wr1-f47.google.com ([209.85.221.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iw-00000004m15-36Dk
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 13:47:28 +0000
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a42b34e930so9300042f8f.2
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 05:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046436; x=1796651236; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKpPBMnyQAoEf1eZfWK9lMkhJsuBImrts0qFYM9hP3E=;
        b=kz1xpnROY3/9EvDt2+2FLQr+RxdwIvIXH+OZrqpK3yU5p4yVUGTWBS5g5Jhi4eR7Ca
         t6vhy9tMkxXrt+f6iwRrnBpRSmlc2oL2/7CwN4shwNh3UG3ECz3jA82QCHGivuRXUyHK
         D/6YE01A4qkH6SE0AulON9qoWvl/X5Bv7ORy7YClLYkdADUgEECaiH+NNNn/Qyv2SjHT
         sYiU68BMqWvfOlU/1WT82mdYrIwJOvxdfnnko60+58SC+2S+1hmpU90vzq2sBrKxJP1a
         3zlPltrC91gm3SWVmY8I4wyDaxgLhV0LTdpmt2JVVUH8Zi0x6V1rBWHJzzo/uqQLuVwg
         n2Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046436; x=1796651236;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gKpPBMnyQAoEf1eZfWK9lMkhJsuBImrts0qFYM9hP3E=;
        b=xSdYUULDtPaf5js24P4fWP3y/0Tu73KCDOT1MpviSUNIF3/wa5RaniJFrn/eN03bGi
         4Yhm+505Ek4DdwVpyd5Uq/pPCICxkfg2WovnwMjFd9OyxFarNOhXxXTc8smk3bIf1LjV
         h2i7Gx1MCrDJjC4zO9sbYtQOlDtVSdf2KkRJqHPQsNMjE2vdEeeCa15EwYT0vC+pyF2U
         nqqqsgxFcDly2MBtm8g1IAMwKh8Ch4cbJJyjfXvAOVzlzgffX6b193YjPY7X1FObTz0a
         aTCksKSIwmqV+RlBJY+1/L9o9MkCPxoHpLNAajHJWpUs0+fnUt1L7wdrmIIIxYvqDWQx
         r4zA==
X-Forwarded-Encrypted: i=1; AL+hErFESXsVL4HNfCvOeIa9+CRv8e0LONzPNuTXLfLrdt2OVfuSI/t/OleizFLbShgKAPR9QuqiM3WkUPM=@lists.infradead.org
X-Gm-Message-State: APuU4Z8vcQ547LZ/bi5fxAgA2S3T3OzDQxsqPRpwFGZ1RaXJzfYyemQW
	Q56LlvsKtKn4JyB9Z3fJh+QKppF+dH/JbQm7iA5U0SN3litR0ql5Afwc
X-Gm-Gg: AZFdTZcdpZJJ4Gh+RmJYa+2IpI3NzfvJzYLuHW9xxoOR3id6ehyPzzqUXKOmUsp9Q8o
	8m5Kkix2yOFOHnI9Aq1HEJMjg+yvnNIHi+O+NqJC3OA5msdqt2TTpuKqaWkcbKRkdJ6Nt17EYmm
	NKzdDquaSWQD22amMb2L0BIz1Ymkg5HDGX6JbeSY2qVwCQ0/q9X+mqJNtOld9dQx2WOu64f9UB0
	+a4ePkQyr9Vgtw0Bc1Oe4+mQSph45orFzv7NIKsb9MLqqy2CwaP1/AA1ALB2QOYoAT7aA4VAER+
	oJzJRKth99s5LMdQ9BDvIyxK5LmdCWwZlc4Od2mmF0/7oha+EmW7zobG8WcHEHb+a0tQmHaNDs5
	T7Y5jHb1Y+igvOuJ4Edaob0kHALq54UW8jOn7VNJnWQqX1E2ON8w36f9glBHNdgYztorwJGoIhU
	1qGb82s302KpRGhZ2KkomqmQnJrhKZ2BX+sMhJnUHSqdUOgDCUbWFCywM6d9ZJYc+hwGWqS/VOS
	TWi4xMYcScbudhOTZ8ahRX8d+rBF92X/i9/fywAzoJlMDurrq34Iy5gLrH5IHJzLbzMiAWFXqiB
	NKQroFuXtJoiKs/ZgW8uUySYIjQ+UdUfNM1Lkg==
X-Received: by 2002:a05:6000:200f:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4c35e14011amr11360296f8f.11.1796046435498;
        Mon, 30 Nov 2026 05:47:15 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.47.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:47:14 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:26 +0000
Subject: [PATCH v4 12/12] arm64: dts: qcom: Add Samsung Galaxy XR
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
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
 Stanislav Aleksandrov <lightofmysoul@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=8003;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=0/jzbw28x2fK+F6XkamH+H90ALLhw70vTUFXLk2HSv8=;
 b=uUK72NP6kdzNDcWs8E47i6VsI36v1pOngPh5gzLNU6UW1leL3ljoIKRZpKfzBr9vsxr4nYMXP
 UbGXceDkB0qAH5MWfsTh0mhF/msn+xFczT8AoCoFcR/hYodyFrrP5vm
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054718_947754_C30E6F6A 
X-CRM114-Status: GOOD (  17.59  )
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

Add the device tree for the Samsung Galaxy XR headset, which is based on
the Qualcomm Halliday SoC (SXR2250P).

Supported so far: the PMICs and their regulators, the power and volume
down keys, USB in high-speed peripheral mode and UFS storage.

The vendor firmware has separate device trees for rev22 and rev25.
They differ in hardware that is not described here yet: the display
panels, their supplies and the DMIC drive strength. So the two .dts
files only set the compatible for now, and the rest is in
halliday-samsung-xrvst2.dtsi.

Tested on a headset with board id 24, which gets rev22. The rev25 one
is not tested on hardware.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |   2 +
 .../dts/qcom/halliday-samsung-xrvst2-rev22.dts     |  12 ++
 .../dts/qcom/halliday-samsung-xrvst2-rev25.dts     |  12 ++
 .../boot/dts/qcom/halliday-samsung-xrvst2.dtsi     | 215 +++++++++++++++++++++
 4 files changed, 241 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 19310879349d..3db0b12bb432 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -26,6 +26,8 @@ dtb-$(CONFIG_ARCH_QCOM)	+= glymur-hp-elitebook-x-g2q.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-lenovo-yoga-slim7x.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-qcb.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-sip-crd.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= halliday-samsung-xrvst2-rev22.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= halliday-samsung-xrvst2-rev25.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-advantech-som-db5830.dtb
 
 hamoa-advantech-som-db5830-el2-dtbs	:= hamoa-advantech-som-db5830.dtb x1-el2.dtbo
diff --git a/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
new file mode 100644
index 000000000000..5f9b5e29ce84
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "halliday-samsung-xrvst2.dtsi"
+
+/ {
+	compatible = "samsung,xrvst2-rev22", "samsung,xrvst2", "qcom,halliday";
+};
diff --git a/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev25.dts b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev25.dts
new file mode 100644
index 000000000000..1996dce79c69
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev25.dts
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "halliday-samsung-xrvst2.dtsi"
+
+/ {
+	compatible = "samsung,xrvst2-rev25", "samsung,xrvst2", "qcom,halliday";
+};
diff --git a/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi
new file mode 100644
index 000000000000..60a2049e0157
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi
@@ -0,0 +1,215 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
+ */
+
+#define PMK8550VE_SID 5
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include <dt-bindings/regulator/qcom,rpmh-regulator.h>
+
+#include "halliday.dtsi"
+#include "pm7550.dtsi"
+#include "pm8550ve.dtsi"
+#include "pm8550vs.dtsi"
+#include "pmk8550.dtsi"
+
+/delete-node/ &adsp_mem;
+/delete-node/ &cdsp_mem;
+/delete-node/ &video_mem;
+
+/ {
+	model = "Samsung Galaxy XR";
+	chassis-type = "headset";
+
+	reserved-memory {
+		video_mem: video-region@87c00000 {
+			reg = <0x0 0x87c00000 0x0 0x700000>;
+			no-map;
+		};
+
+		adsp_mem: adsp-region@88300000 {
+			reg = <0x0 0x88300000 0x0 0x3400000>;
+			no-map;
+		};
+
+		cdsp_mem: cdsp-region@8b700000 {
+			reg = <0x0 0x8b700000 0x0 0xf00000>;
+			no-map;
+		};
+
+		sec_xbl_ramdump_mem: sec-xbl-ramdump-region@a7d00000 {
+			reg = <0x0 0xa7d00000 0x0 0x300000>;
+			no-map;
+		};
+
+		uh_heap_mem: uh-heap-region@b0200000 {
+			reg = <0x0 0xb0200000 0x0 0x40000>;
+			no-map;
+		};
+
+		uh_guest_mem: uh-guest-region@b1000000 {
+			reg = <0x0 0xb1000000 0x0 0x1e00000>;
+			no-map;
+		};
+
+		splash_mem: splash-region@bfc00000 {
+			reg = <0x0 0xbfc00000 0x0 0x7e90000>;
+			no-map;
+		};
+
+		sec_debug_pool_mem: sec-debug-pool-region@800100000 {
+			reg = <0x8 0x00100000 0x0 0xff000>;
+			no-map;
+		};
+
+		sec_debug_log_mem: sec-debug-log-region@8001ff000 {
+			reg = <0x8 0x001ff000 0x0 0x901000>;
+			no-map;
+		};
+	};
+};
+
+&apps_rsc {
+	regulators-0 {
+		compatible = "qcom,pm7550-rpmh-regulators";
+		qcom,pmic-id = "b";
+
+		vreg_l1b_0p912: ldo1 {
+			regulator-name = "vreg_l1b_0p912";
+			regulator-min-microvolt = <912000>;
+			regulator-max-microvolt = <912000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3b_1p2: ldo3 {
+			regulator-name = "vreg_l3b_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l10b_1p8: ldo10 {
+			regulator-name = "vreg_l10b_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l13b_2p504: ldo13 {
+			regulator-name = "vreg_l13b_2p504";
+			regulator-min-microvolt = <2504000>;
+			regulator-max-microvolt = <2504000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l15b_3p072: ldo15 {
+			regulator-name = "vreg_l15b_3p072";
+			regulator-min-microvolt = <3072000>;
+			regulator-max-microvolt = <3072000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-1 {
+		compatible = "qcom,pm8550vs-rpmh-regulators";
+		qcom,pmic-id = "c";
+
+		vreg_l2c_1p2: ldo2 {
+			regulator-name = "vreg_l2c_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-2 {
+		compatible = "qcom,pm8550vs-rpmh-regulators";
+		qcom,pmic-id = "d";
+
+		vreg_l1d_0p88: ldo1 {
+			regulator-name = "vreg_l1d_0p88";
+			regulator-min-microvolt = <880000>;
+			regulator-max-microvolt = <880000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-3 {
+		compatible = "qcom,pm8550ve-rpmh-regulators";
+		qcom,pmic-id = "f";
+
+		vreg_l2f_0p88: ldo2 {
+			regulator-name = "vreg_l2f_0p88";
+			regulator-min-microvolt = <880000>;
+			regulator-max-microvolt = <880000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+};
+
+&gcc {
+	vdda-refgen-0p9-supply = <&vreg_l2f_0p88>;
+	vdda-refgen-1p2-supply = <&vreg_l2c_1p2>;
+};
+
+&pm8550vs_c {
+	status = "okay";
+};
+
+&pm8550vs_d {
+	status = "okay";
+};
+
+&pon_pwrkey {
+	status = "okay";
+};
+
+&pon_resin {
+	linux,code = <KEY_VOLUMEDOWN>;
+
+	status = "okay";
+};
+
+&sleep_clk {
+	clock-frequency = <32764>;
+};
+
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 224 GPIO_ACTIVE_LOW>;
+
+	vcc-supply = <&vreg_l13b_2p504>;
+	vcc-max-microamp = <1300000>;
+	vccq-supply = <&vreg_l3b_1p2>;
+	vccq-max-microamp = <1200000>;
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l2f_0p88>;
+	vdda-pll-supply = <&vreg_l2c_1p2>;
+
+	status = "okay";
+};
+
+&usb_1 {
+	dr_mode = "peripheral";
+	maximum-speed = "high-speed";
+	qcom,select-utmi-as-pipe-clk;
+
+	status = "okay";
+};
+
+&usb_1_hsphy {
+	vdda-pll-supply = <&vreg_l1d_0p88>;
+	vdda18-supply = <&vreg_l10b_1p8>;
+	vdda33-supply = <&vreg_l15b_3p072>;
+
+	status = "okay";
+};
+
+&xo_board {
+	clock-frequency = <76800000>;
+};

-- 
2.55.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
