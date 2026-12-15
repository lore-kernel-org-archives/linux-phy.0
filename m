Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22776606A31F
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 23:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3kyQ9Mvv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T0k0P44toCwF36xrF9tskMXhP+4+W6KpLGlcjXuXMCw=; b=3kyQ9MvvXgI0RMFEadTpMHjr/q
	NRNI0yHYl67cy9dRrBJzUuFNDHXxbQRWJF6eO/+VBEoxgGDxIZq8wIXkG2pD5SKm/lIyA4KX1eX39
	2ozr7zvsVsZTx6nGOA/zGivLfPnQepJ9+1ALb0vv7Lo2oVzHpL78Exxjh7Xc67UHk41katXxTGywi
	z1gQqCAGhlUMBdYLaklbZnQY9QAqrA0iubIXaU0/DXQtPYHRz9ZgXB5QY9EDIGaceM+cGrALx/TcE
	HKwnghxfbBUPheCEaKIjzEkaNBMqRQnK/yZ4uP9ZQoi92YYI/6TU7sg28+5us7TYRFAarwzppa60E
	rm4aMfTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVw-0000000BnEM-3Wqr;
	Tue, 15 Dec 2026 23:00:56 +0000
Received: from mail-wm1-f45.google.com ([209.85.128.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVn-0000000BmzJ-04H5
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:48 +0000
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso12022805e9.2
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 15:00:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375645; x=1797980445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4lOubShrO8WbFVpO27vIYKUop98mK90amIvf6w4iXhg=;
        b=Or9VOEXLrmJC6NHuhzNoXQ4DX+rRuwH4ZqpGAy79iPRlTC7dBxRFsmIr/0jHJGTpB/
         A/qP8Qu4T/Jordl27BZ3fEXmalj6z8tHhWWJSRfASA5KZdm4ptKfhOKdCgSPuvXEKBVb
         iyaQNVblFjOL5vL9eHek/DH3R36cmkESS7olSgNDxJPiQfR1VDztdJCGJHqfDoPmnlIR
         V2xR1SsgjirwZUmajor/ytSkDNuvY2wZvKDxBYUIeCTzqbzgx8nqLrCrGhzIgCz5/Jpz
         y6I9OVO5vmrO4KpWmnGKgo8m9sac6ZqGH7YpzaxniGoNvCBhF3z+D8A880w10DddydVL
         K3Ew==
X-Forwarded-Encrypted: i=1; AL+hErFKJL9c6LCqxc9cCQJZk/6BwJhfM4tiwwSkLQUT4bG0k5HJ96ej5essqj6XGnc8Vwjz3MPtHKEUSWI=@lists.infradead.org
X-Gm-Message-State: AB4q+uGJqi5OOmst3HnzkVRViYjEOhkoRbw23mnuRtRbywgHP+aBWkoj
	xoaZUdNA3by1elersZzD9KhFUoBHEuopn2tAQO32ClG3Tws0dZaeIH0yq+FmRWt9
X-Gm-Gg: AZFdTZdeC7Ed9Lpy79MwZvFxXTIrIqCQ2MqR0etgqX/ljH1QoX9IeVOQkQ5hAwZP6zw
	2Se4u+e5t5eanOztLeo59epSgWJzzkJO/D8ASfz5CjIMfOCdIHIL9ivyiR/QOz0gb9Ok16tlims
	vymAGq3rPmTqkki1gI++JYkyGjYIy5aDaJq6QOUhuQ6PKMnm0g4ThVJ3Jb0K7awAEP7DYHGY+dJ
	9J3VcLxX7VOmEuz/GcpkyhwSapOsOaHPg5zRkGJ5WTY2ExSjQGrm5f+uhS/z7iEkaZNkmg2Kah2
	fecpRlSw1qJgpe0nwoP8aEpz3Xns3DzcryWZa5smG26zu2XVB49tDLnON67srEvlKvvpTdaXZH8
	AQ5lmSb/KA1zH6lcdKFsnkPOlYQkp+UmjEuBL5OGA2AnRkf9ImEdDtU2BwbJXIiHUt326EEeVuS
	TuqWHezbPx3UVFUQdrKk0xCBpFbwNDwCjUhfrwJ3rNHltRPf0VJlnVy45yQzZqyd8cgruW44ulp
	WA0jzG1iM9r7Qph9NhrYOmOFy5fy82Eg9r4BQvUzPQc2LGVY75E3qouO2BV0a/KX+7ki0AwobIB
	sO/+++Z6oxadQ3wRx18dJ13lW/MXqRouLBJs5blCjLUELvlWvGJnKKv0Kn9ySfvormWwDISsp6+
	j+gGNDhSTc3lD4Ss2Tlaki33s
X-Received: by 2002:a05:600c:c0c6:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bd92d06f8fmr11036925e9.6.1797375645361;
        Tue, 15 Dec 2026 15:00:45 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:44 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 3/7] phy: amlogic: phy-meson-axg-pcie: add T7 support
Date: Tue, 15 Dec 2026 23:00:33 +0000
Message-ID: <20261215230037.460215-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150047_075780_50326B49 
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver always asks for an analog PHY, which T7 does not have, so it
cannot probe on T7. Treat the analog PHY as optional and match the T7
compatible.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/phy/amlogic/phy-meson-axg-pcie.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/amlogic/phy-meson-axg-pcie.c b/drivers/phy/amlogic/phy-meson-axg-pcie.c
index 63d2ffe2fee7..f880d7bd796f 100644
--- a/drivers/phy/amlogic/phy-meson-axg-pcie.c
+++ b/drivers/phy/amlogic/phy-meson-axg-pcie.c
@@ -148,7 +148,7 @@ static int phy_axg_pcie_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->reset))
 		return PTR_ERR(priv->reset);
 
-	priv->analog = devm_phy_get(dev, "analog");
+	priv->analog = devm_phy_optional_get(dev, "analog");
 	if (IS_ERR(priv->analog))
 		return PTR_ERR(priv->analog);
 
@@ -168,6 +168,9 @@ static const struct of_device_id phy_axg_pcie_of_match[] = {
 	{
 		.compatible = "amlogic,axg-pcie-phy",
 	},
+	{
+		.compatible = "amlogic,t7-pcie-phy",
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(of, phy_axg_pcie_of_match);
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
