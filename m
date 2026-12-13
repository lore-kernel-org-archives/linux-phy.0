Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2AA606A33A
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 10:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K13mmRtJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cgadhve3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9rUuu+hG3gy1jOR2isocH5MdSpPzr0HogYhp6yqNbs4=; b=K13mmRtJyBWj/US+muFZC2jqhb
	1mTBjZdMxTwoP1EyA2cFhzJMAlpe2j42dTWQ5OhCy9hwvnxnS6MFd4Rso9uwxfes93PEQoiVai3jL
	tzkWrJvQgfW1Fdng+R+iAu/QgD1n7Oi+GSNWmOtGUnyBooEJpwi2oAH+OmnDPbvzaHwSZ5j+J2zoU
	GIL8NljTtX17yV6qyWleijUMnFMqq2g1j+q3zDJaGxaP41+bKSewcsCz9PbC6ZC0W7AXs/avPRKz+
	F2t/g20I/wFBuU8JmfgMwO7hvRLAcqjhJ0CITYGBArdFPzqMMj3lGv/s5+nhzXK0IXmIRIeP1VzLt
	XCckCKTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgmj-00000004aXB-0mO8;
	Sun, 13 Dec 2026 10:26:29 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgmh-00000004aVo-1w8y
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 10:26:28 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c55e785b41fso237674966b.2
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 02:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797157585; x=1797762385; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1v75OaES4TSnakss5t6vzbSspDIu1n1YPLjw53SkunA=;
        b=cgadhve3OhBJBx5nx1uVIM/hWzX4FB0GrjwVekO5CAgVFMD7noHhTDPRPYOgDCVw++
         RHAeP+BAvl9T4RBBfHCK7ubmqIC2EC/yLIBqCMeqKgkRMRDKoj90baVPd18apgDcF8Ua
         M29DVh5qzzISXgUWNK8U9yjq4VBkqdWlrZynRvIOBH6twkuLUT4VxX9xgl6fAA3Nax+f
         l5tacu8jzQwkDgXRRGn8p58RKOCf27FwDuMNQ1rYRxNIVWwvGTZ8q0ZXOdcoYe0dFSIz
         +Bc/YwPCkaZwIRM2OwC9NhqXOjBE9D+g+gFThglsnIX/w+NW81wlCKDh9BMsWaYB+ixT
         96eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157585; x=1797762385;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1v75OaES4TSnakss5t6vzbSspDIu1n1YPLjw53SkunA=;
        b=n7lPwF4w3gpwENZOIeqHN+5E2pRDv8PH0CBHo5FTl7vcP9E3swT/WUJAN0YH+bmVht
         Wki8ZSG7Q9kPrJmeZy32qnfq/ziZuPNHkzaN+92kKZmnilRIKFJ6EOz3swDI3aSDQm40
         fwJBsftp63byYTDZtGQXdfNFhI6Hlb0xVSHQr8geUNIZh1dwy09NOKkKzSbiypfsAm5X
         tnCzvODAdiiko3nc59NXTTYLdyxn3aDAd5CzCc1QT0kLoHL+SZnAAqX1VudoLDdTl9It
         2hz7Ehv1ORaLFdMxr9MbZwosCbJdVfjnnE2rEAK2H3dZ6HiLfHOe0wmKyB3qmQpNah98
         b3Wg==
X-Forwarded-Encrypted: i=1; AL+hErHD85DbqbMR1Js/dAEySWkM1EkIOs7zE9HxdgDyGxpuW0LJnK6of+bBxPUsux2uj69A1hG/k4PuhtY=@lists.infradead.org
X-Gm-Message-State: AB4q+uEGqQmejJBKv4boZJ8S87QP2yP6pzvYDx9bH3N972pgTEHiiteQ
	D9DEVJBXuOqcrUvfwH3/OomqYFLoc8//dj0WjCzUJuVJrXg2erD08+xHb1pK8taN7z0=
X-Gm-Gg: AZFdTZcGl8G8mF7PL25x0ccXk7f2dbF8KpyhlYP47vmc0SUt6BhQpuFuX1fO7yLjmsk
	FXJZ+/1UgJQn0Q4035q07WK+s95Vpj/F2gqnQ8BDlpjaV/Bokfn/njtpzL2yBQQzxRPEQKtG4m/
	q5X7996Fqp8Yi6xfTYR3hPL7EMM7XASd/zlJ6IB3jAROB0AnB3Eh5ISc0x/Ar0z4vPguHN+V9rR
	NtWMl/OeyhCaKnFeUTJ7f2d3aM79ACIbhHZNp6tF/jWHgKmhdwqSRUWh/Pj5xB3wAELjznYlOu4
	ttOtHPJ5A+O99W/Shsl+ITx9zjw90CjtTcILwCcoMrNQzLQc7zoX779LOphSHrMFR3NyU+4YnxJ
	pxTDX4jClsK+6Qtj3/RjX5Hpemkb06XFLt1Q/qIHdkPz1lLfdwm23NlzA+nSMhc7Dg1Dn3AABky
	HOVO4n58ibJj7NTtY3zQsThmdsjADKb5s2bmxBuGbGs9BmYlPO2LPytd9nd/6rEFIoCFy+XWF1x
	dAwJ3v31M24AxZc6MNOuVRULhSaIRmqftLGYKW7HJgyzwjTrumDLoe9d3DJeGEgBODAMxwf0DEp
	JEjTcuDc80+6gxOZsv0Gfllp
X-Received: by 2002:a17:907:3d90:b0:c55:8df1:402d with SMTP id a640c23a62f3a-c55edd661a2mr238508966b.35.1797157585124;
        Sun, 13 Dec 2026 02:26:25 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601817e57sm51981866b.83.2026.12.13.02.26.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:26:23 -0800 (PST)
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
	lumag@kernel.org,
	vkoul@kernel.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	linux-pci@vger.kernel.org
Subject: [RFC PATCH] arm64: dts: qcom: sc8180x: Use the x1 PHY layout for PCIe0
Date: Sun, 13 Dec 2026 13:26:20 +0300
Message-ID: <20261213102620.872440-1-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_022627_519941_187FAFC0 
X-CRM114-Status: GOOD (  12.26  )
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
X-Spam-Status: No, score=-22.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SC8180X QMP PCIe configuration selects the two-lane layout with
PCS at offset 0xa00. On the Huawei MateBook E Go LTE (gaokun2),
PCIe0 PHY initialization times out with this configuration.

The downstream SA8195P description places the status and power-down
registers at 0x814 and 0x840 for the PHY at 0x1c06000, but at 0xa14
and 0xa40 for PCIe1. The first pair matches the v4 x1 layout used by
qcom,sm8150-qmp-gen3x1-pcie-phy.

Select that layout for PCIe0 and describe one lane on the controller.
Together these changes removed the PHY timeout. With the power
sequencing module available, the QCA6390 trained at Gen2 x1 and
ath11k could scan. Leave the other three PCIe instances unchanged.

The initial comparison used an out-of-tree board DT on v7.4-rc3.
A follow-up RAM boot used this patch unchanged on linux-qclaptops
b46f2b89ca3d without the board overrides for lane count or PHY
compatible. The PCIe0 controller and PHY nodes matched the patched
Qualcomm tree byte for byte. The live DT showed one lane and the
SM8150 x1 compatible. The controller reported a Gen2 x1 link, sysfs
showed 5.0 GT/s at width x1, and a fresh Wi-Fi scan with ath11k
returned nine results.

An OpenAI coding assistant compared the sources, prepared this patch
and message, and ran the automated follow-up test.

Fixes: d20b6c84f56a ("arm64: dts: qcom: sc8180x: Add PCIe instances")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sa8195p-pcie.dtsi#L175-L183
Signed-off-by: Roman Linev <admin@mswin.me>
---
Commit 1db6b0a4246c ("phy: qcom-qmp-pcie: sc8180x PCIe PHY has 2 lanes")
says all four PHYs have two lanes. The negotiated width alone does not
establish the PHY layout. Do the PCIe0-specific register offsets and
observed behavior warrant reusing the SM8150 x1 compatible, or does
this instance need its own binding and tuning? No Gen3 rate was tested.

 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -1727,7 +1727,7 @@
 			device_type = "pci";
 			linux,pci-domain = <0>;
 			bus-range = <0x00 0xff>;
-			num-lanes = <2>;
+			num-lanes = <1>;
 
 			#address-cells = <3>;
 			#size-cells = <2>;
@@ -1806,7 +1806,7 @@
 		};
 
 		pcie0_phy: phy@1c06000 {
-			compatible = "qcom,sc8180x-qmp-pcie-phy";
+			compatible = "qcom,sm8150-qmp-gen3x1-pcie-phy";
 			reg = <0 0x01c06000 0 0x1000>;
 			clocks = <&gcc GCC_PCIE_PHY_AUX_CLK>,
 				 <&gcc GCC_PCIE_0_CFG_AHB_CLK>,

base-commit: 90a44fb36062b767370792952417b1bf5ba729dd

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
