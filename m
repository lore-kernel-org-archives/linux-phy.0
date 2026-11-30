Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E623606A333
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 13:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sCWdb/+C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CROyGR6I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7Y2Hg55tIVu0uzzk6FAdmOShPErCxfixog/sqN1F5Yg=; b=sCWdb/+CPaLEIvb+ZMY2mQRmed
	2IkLui7KG9ZPPV6I1DVTowCIfv6JMKKylXFjDapLjYIL6Q/Ps7XK00hDwnzYqBWbtju54YOg9P4Iu
	A3DXDaIVtKKfZrrwvCbsuipsVzjqlpkSYbNFQ0Xcq+yIEqY5hbu9R3S7d+U2fnzJ3wxguFpQzu6pC
	o6HSKG+rJ+FAPMEim6iwEiOw7cgFt14OAIc162MTPn+t8Z7cLEVBcs9deW+xvnb8uWnBHFRB0gZVt
	OQmdX9SeQG6iUCMupTP+qqRAaRz60evctWAw5WJmxCn+pa124DEDnBEQyv2myhQMU4nM1S8UeURj3
	cgXwHmyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1ix-00000004m5Y-3uP9;
	Mon, 30 Nov 2026 13:47:19 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1ii-00000004lpx-2NKq
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 13:47:12 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so7388380f8f.3
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 05:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046422; x=1796651222; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
        b=CROyGR6IZd3j7E9ynM2j4hONlTNejyHt3VbB62nh8f3Tf3jsVsHbVXxJzWrbcINbWX
         P5q9TFn2bvMZiSeXkQ86u1CzueXLfUNMjXM0ybPQcPVmLC1IMMhPdK/9BflEY/h0Z2SE
         CJosXg1bOfyulUFI+MIlyDB0DEtGfEq6daCXSd7Ab3Te1Avomspju90OvGA9Dolz5py3
         DaRM4Os6Ht6TR5p1PeO55eyPhGGInehGG13bpBryHPY5P+b89nSNtjG42M5gc2ZTGz73
         CoJKA20sZIhsjxx6d4wlbMqUILbFXfuGv71eg2i6vXp4BXvB4YE6hRYWKnH4wLMpikkB
         zzfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046422; x=1796651222;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
        b=dTAUHDXtWzy0zw1CWtn/PMITeofiU2X2ScIRFWkoxvUb7aG14I3F2vuh0OROFUUwTs
         XfHZNf/0vVoVPR3gHyFx9iMdwn86FGlyTFPyccnlNUVhpoFiJfGYvIJ4prcYIObchnIS
         WY/RP5h49ehKULD3j5jR+euTeSrOnMsdihjQU3lQrEIUjDTKanzp1nus6sgBCErbM3lR
         N+zmO41PXNnBORZrQKnei4pdh2pvbi+Xd8rKror7kQILQQbWG7WjV9V/hCGeeYOGP9Jx
         meM/zbUaiLTBMGPlWtBH+Kkb03MCToOQXSTKmZUgWIbReyfL9LiW+ezQznVaygAMxJP0
         eT9A==
X-Forwarded-Encrypted: i=1; AL+hErE+Znwtlpej2xwAZ+VXskvvaPHJ4ydFV13jj/0fz37jQw0mPNeQl3f2FdD576e07DD14GtG2FeMcEI=@lists.infradead.org
X-Gm-Message-State: APuU4Z+8iTrrCb/Sk8y95bVuPaEeFv+wF9BuAJ2KIx85puyeMmYwU8YD
	GTmieZ2dDWjM/b0dRzIZ4NXZAxM3B+bciYLl+KB8F1xmad0yl6a+hdgP
X-Gm-Gg: AZFdTZf01Kkvmxe0dw2GWJbyCUAmPp/8hhamKHIC8uspdzMQfWEzCO3v4Vv1NoE3tmi
	1jB3XDEYrvsts/Moj0BW4dKTT1F/yM6d7LMzbzLlul7V+0btqhUDMPuCGXptcbVb7bTBfAGGR8p
	h2C8LWhj4x4k3WAp0HHOPnXoGWRlBStk7B8qTHXG21b3Y9NXn5JcViWQXUwmPMaHU+lyrstGDHs
	7aS33h4kLGAQowjyNdyGLlTMMUq71bmukpkub1Zt/K33ZMgMtGQO1A8GSHzVBYvbfrAqE2Bz+eA
	fvIZ12/0f2DMzAFvtAMkMClFUZ6jb4/o7Y/QN+8uJGDg3r5ZfpfMUFEdh4PaR7U6LDncMefd2Rf
	G7VLKU8KK0ncl5Np4WHh/l346yekgNbO+FMo7HMntRhbuNiYESqp54ZikEqk9SEBTMkA82xc08X
	CxBA8CAYmjVdHXtlrCl/54Sf3E1BKuzT5J37yucLlUixcSZcsug7nomfhGtOzFo10FYG1qvQKty
	FifehY06lxPQNX9fOav8MBxz7eobJoTMchjzj17/A24kQQ4x3G2pRvkhJWHuR0ucNV/fBc03YDB
	rpi10hOUEEDOiDgs+LEU74imIdhMwLyX2X5vJw==
X-Received: by 2002:a05:6000:1847:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4c6e973cf96mr4639663f8f.35.1796046422399;
        Mon, 30 Nov 2026 05:47:02 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:47:01 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:23 +0000
Subject: [PATCH v4 09/12] dt-bindings: arm: qcom: Add Samsung Galaxy XR
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-halliday-dts-v4-9-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=2499;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=TtiN7Msc7uTuW6T0CJzI0zGrguODTxw5QIVDsu3TZtw=;
 b=7vFKm49YG3kuRIU+c7x104hKR4ym0Mpd2VKg+GPGDnbFBN4NTwwN8fALzpTNqh3WlCfYOPYn7
 kw4MUx5XP2qCsWm2kaC+E0qjWFBBbPeTvEIuwSU02yxSCXMhuDcBo3r
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054704_944348_8BE6AD32 
X-CRM114-Status: GOOD (  11.98  )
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

Document the Samsung Galaxy XR headset, which is based on the Qualcomm
Halliday SoC (SXR2250P), and register the "halliday" codename in the
SoC naming convention schema.

The vendor firmware has separate device trees for rev22 and rev25.
Each gets its own compatible, with "samsung,xrvst2" as the common
fallback.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 4 ++--
 Documentation/devicetree/bindings/arm/qcom.yaml     | 7 +++++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f..9d392329d437 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -30,7 +30,7 @@ select:
       contains:
         oneOf:
           - pattern: "^qcom,.*(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sar|sc|sd[amx]|sm|x1[ep])[0-9]+.*$"
-          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra).*$"
+          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra).*$"
   required:
     - compatible
 
@@ -42,7 +42,7 @@ properties:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
-        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
+        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra)-.+$"
 
         # Legacy namings - variations of existing patterns/compatibles are OK,
         # but do not add completely new entries to these:
diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a7157795870c..3817a52faba3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -107,6 +107,13 @@ properties:
               - qcom,glymur-sip-crd
           - const: qcom,glymur
 
+      - items:
+          - enum:
+              - samsung,xrvst2-rev22
+              - samsung,xrvst2-rev25
+          - const: samsung,xrvst2
+          - const: qcom,halliday
+
       - items:
           - enum:
               - 8dev,jalapeno

-- 
2.55.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
