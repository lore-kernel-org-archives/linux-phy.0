Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A992C606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RyVIDvjh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=JNMm6HmW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f7Q+T73Qidn3iecnU1tspVUJVApWDuUOceT/c2XmX4A=; b=RyVIDvjh88qlpSZ7KJzO9MgEEz
	z3b2Zx3cvDIY5frrJ79AgKOwHSaHKMS5xip6OJWCAWv0bLofw3g5lJAOkVnopE8vKhjFxZDIWJ/Rc
	tbJMywSG6RUp5tooqeTxhFjw5eLdgESvfXQujQ39XZdL4laM25Z702HG1oc1kG3FlIUKlYtIeGiLB
	lIgr258XIl1Gpj1XCpU0D1TKMlG0OTz3GqcjEcNf54VaCBiumPArioM+yeJeeF0oB1rRQlLoXF98R
	4Naekj5msQgvCcz5705q0l7mV3KDut3p2EWXSDM/cyU9OzIRUc+825cSqD26JkMAwpt2uozZroKW0
	JUkmF18Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXi-0000000FAnY-1bVu;
	Thu, 24 Dec 2026 13:07:38 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXS-0000000FAWu-3Sf7
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 13:07:24 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4f154008758so133343f8f.0
        for <linux-phy@lists.infradead.org>; Thu, 24 Dec 2026 05:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117641; x=1798722441; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DABGI8Es1p3JEmP0mtel/5uNRJN1yvvnTI0hWeGhJWQ=;
        b=JNMm6HmWJeg6IIvdBRjZnpGmMzqXg2bPCGcLYje/bdglEVn0HejPSIUAHKIJlw/BtQ
         Ric88YQ7KTROQ7hks8gJRy+FuJ5er6KWvtAyWsb7ZLlgdPDfqs60uFxx5U2Epf0S8dpO
         9loXz5sP/kKo4gjQcotSJ4/sf96+lV9ZJdkPHgxnBA7Z6clHb1vKg9m+tRMFDbdURrTM
         1sij8uGYkNFPYNa4WNMXAkEh1XV+PgkUaBF0pnTTFBMr8lVz4ZJiHBObllT/d5ZFVsyX
         eQI7/lQE7Bpcho+obeO2aGIm2vOoR+mtafVwKqKv+JUimdlr5dyXuxMq1FBBN3qO7uLb
         Y9NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117641; x=1798722441;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DABGI8Es1p3JEmP0mtel/5uNRJN1yvvnTI0hWeGhJWQ=;
        b=T9wXZ2y6nSkmNtIpKBmh/2Fzd+KmY1sGQMlQXlFF0bHEV1/Q/bdwuNymI8PYSrdssF
         VrslvdO42MmSOC3AXFYvqjgLBX9lOIeYTcWKk4/pXBHOEtpxBs67bwMOyrO+ZhSBRj7L
         hfOMFA2057gvHn8G6Rau9Omqnc/Boz8aw8knTdQVt3Ufky7+Aclt1d09X/6YDwRr2zt0
         2tECzeQHt4aLGxWvZcy21gdaIKG7hScuMdmEjKuhHURH0B9ih7pTGkttxQYEkN8mQJ0f
         Kbd9dlYhKr1m8H5wXIPplCSZEUKDojuSXtGKAhfwJNH3Ar/ebY469UVRnC4U4eioVxJo
         CDYg==
X-Gm-Message-State: AB4q+uEkaxACvN1A1ji6SAUDNqtCEeRLHSm9nMYEUgL1D0XDyWdyihtf
	UTHrdhmuxL9PPP8ndB13KdzuuIHreSn0FpmyEWYmPDP2j/J8UFh6FbSvenf4QGPOrZU=
X-Gm-Gg: AZFdTZcV/9miwGZ4UdbTDyw5mU+QUZ6DBcIdcizNK6ncmTwEPf/ImPZrDuXXaTE9use
	jOZb1lwumhlKHh8oIImWZeAGKBIoQnQ3zpnI63DakTK/pbRoDHDW+VKKZKfLVaKluaCnRTpjS7G
	VZbnyG9PatoVaGwQhLRxkpfHtbfi01yt1fBgkxLSUUdqJ514fv6cenBEA3/jYFdSSjksPHStrB6
	Zda5l7F1uqz/UgSGUa7/Ku7+cXh59j5xttpmEbYWcb2FozP3VSNePJXaffXC9Jhrqyw0vewQyLy
	U3FLJsLUlV/2UB5TBX6LJaABQZEbzNPtcxBSe2O9nTgQHuF5ZyZoHc0lOPfQq5iPxeucDpxWWcb
	wf//dYAoOONr2kTwfciy5vlp5vjMd2+4T4P2ne1hdYyv9nJi4GaWbE8gmRBVmqPcz9cZANAtJZq
	ycdzVxP7bTAHT6vo+i/wezMiqrxA0xKiDsxYsWJGwFLsqcOs1MR2hUXPFL3txhMJRDEWDugXGB0
	K6jyblY1nQS2xTdrRgPlAl+BrL9i0f5enGlJUuAlNPvhtxCZtx+CQr3s8TOK7XAqe71TwCISP/l
	ttklgk8sfAOvS/NI4SZAsA0ur3OubCIz/HBGKwGrQc/rlNASNK9BcG4SFukgu9UH+foM
X-Received: by 2002:a05:6000:248a:b0:4f1:3f79:2dd0 with SMTP id ffacd0b85a97d-4f13f792edamr9923957f8f.18.1798117641284;
        Thu, 24 Dec 2026 05:07:21 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:07:21 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:51 +0400
Subject: [PATCH 6/6] arm64: dts: rockchip: Add HDMI PHY supplies to Khadas
 Edge 2L
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-rk3576-hdmi-supplies-v1-6-de2670cf7eb9@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=762; i=alchark@flipper.net;
 h=from:subject:message-id; bh=ZiVt8PM/ELqo/w4R1MMCRa8t8E9icAvDhGRzvRZx38M=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSrwpTYhsmLD1weX++EC2XQ1nl9Zd6RWQ9audI/5EV
 eDmQ7+1HRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEx1cxsjw6ylq/cXlS85XPkt9acIyyXlzq9VzNnGubPi94UeSXRh/M7IMHnupQX
 Tngo/PHe3QiCtKV7xwtdQkymah/9/Xnm8S/zcKyYA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050722_921125_330156F0 
X-CRM114-Status: UNSURE (   8.10  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The HDMI/eDP TX PHY on Khadas Edge 2L is powered from vdda0v75_hdmi_s0
(0.75V) and vcca_1v8_s0 (1.8V). Describe these supplies.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts b/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts
index 3121a0ba7c7c..41829ccedc7d 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts
@@ -139,6 +139,8 @@ &hdmi_sound {
 };
 
 &hdptxphy {
+	avdd-0v75-supply = <&vdda0v75_hdmi_s0>;
+	vddio-1v8-supply = <&vcca_1v8_s0>;
 	status = "okay";
 };
 

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
