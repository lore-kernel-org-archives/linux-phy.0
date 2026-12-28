Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A29606A31F
	for <linux-phy@archiver.kernel.org>; Mon, 28 Dec 2026 05:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v4HxYKrr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sVkkxWYaj7wNogWcsxKofR+Qw/0EwWpLK/04jIybVjE=; b=v4HxYKrrQ4vkRgUaMyS5Z9EJkp
	Y0VYZrX/6gvJrtmYKfFFlvSXUIkaWQlXtyNkaJSTOIbyRXFA3IiKszFduKZndWNi6rJcQ+pILqCWI
	GnUHt1u27/VNKAoICy0vrgpysUTZtPRGSjMOuCmgbQtHHJx5fICBhyX/vCPVmiflw5MRBcy6ns3X+
	9YqwfQPoxaR5qeriVz7RwO4AGN5AW2hXZwx6DTfVzsbYbzwos7B4Feg6I6/X5zxZboPhpm2vHxFI0
	o7fbOaxPemvu6UqrKyPtOpdQ5+APadFP5V+TSDvhlhNAy/OjVYiEF5oei2Zl3y79I8KW4Ly1dJdYc
	1l//9vBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi32h-00000001bP5-0XHi;
	Mon, 28 Dec 2026 05:13:07 +0000
Received: from [64.106.246.77] (helo=mailsc.amlogic.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi32e-00000001bON-2wYl;
	Mon, 28 Dec 2026 05:13:05 +0000
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sun, 27 Dec
 2026 21:12:59 -0800
From: Cheng Li <cheng.li@amlogic.com>
To: <vkoul@kernel.org>, <neil.armstrong@linaro.org>, <mani@kernel.org>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<khilman@baylibre.com>, <jbrunet@baylibre.com>,
	<martin.blumenstingl@googlemail.com>, <maarten.lankhorst@linux.intel.com>,
	<mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
	<simona@ffwll.ch>
CC: <linux-phy@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-amlogic@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>
Subject: [PATCH v2 5/6] arm64: dts: amlogic: g12a: add CVBS DAC PHY support
Date: Mon, 28 Dec 2026 05:11:14 +0000
Message-ID: <20261228-cvbs-community-v2-5-aae2a041b48b@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_211304_742921_1CFE3B95 
X-CRM114-Status: UNSURE (   7.22  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the CVBS DAC PHY node to the G12A HHI syscon and reference it
from the VPU node so that the DRM CVBS encoder can control it via
the generic PHY framework.

Signed-off-by: Cheng Li <cheng.li@amlogic.com>
---
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
index 434df25f6247e..83ebce1688169 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
@@ -1623,6 +1623,8 @@ hhi: system-controller@0 {
 					compatible = "amlogic,meson-gx-hhi-sysctrl",
 						     "simple-mfd", "syscon";
 					reg = <0 0 0 0x400>;
+					#address-cells = <1>;
+					#size-cells = <1>;
 
 					clkc: clock-controller {
 						compatible = "amlogic,g12a-clkc";
@@ -1683,6 +1685,13 @@ mipi_analog_dphy: phy {
 						#phy-cells = <0>;
 						status = "disabled";
 					};
+
+					cvbs_dac: video-dac@2ec {
+						compatible = "amlogic,meson-g12a-cvbs-dac",
+							     "amlogic,meson-cvbs-dac";
+						reg = <0x2ec 0x8>;
+						#phy-cells = <0>;
+					};
 				};
 			};
 
@@ -2176,6 +2185,8 @@ vpu: vpu@ff900000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
 			amlogic,canvas = <&canvas>;
+			phys = <&cvbs_dac>;
+			phy-names = "cvbs-dac";
 
 			/* CVBS VDAC output port */
 			cvbs_vdac_port: port@0 {

-- 
2.49.0

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
