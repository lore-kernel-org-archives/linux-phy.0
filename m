Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF4F606A6B1
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tjedskpi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xwYWk4oHImC1jRryGt5v8DE5+b8S46YFb75y5841VWQ=; b=tjedskpiwSOCEZuOSKfAp8R/0U
	aRPvdFxR4R+T3LrXKHLHdR1WITt1zZm3jLv1dYlvZvxsQFZD+Iby/Ur3R8miq3/Kre9uSi01Jb10j
	/k0bzJO+EQobh1xDzNcyx15ydezeZv/K4FN6GYnhaFAC/ciqziBaXjfweKNOda4os/HWhCv5cOCeY
	RZScZ2TPqzkWzItJElsXU+nCokdcSet8w+fjWiLTQaDzsgqcv2yqQC03SF3H7EKshaC7g0T97hMG3
	QepCA4awd2uVtIZ0GtmWLaPpP/efbI92A/WmqMvqgcI4yh4bBLE5Ik4+bl+TsT2wp1CfHaJBwSE8D
	mCNV2I7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgS6-00000004WBK-1Mh1;
	Sun, 13 Dec 2026 10:05:10 +0000
Received: from mail-wm1-f53.google.com ([209.85.128.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRW-00000004VHG-3955
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:36 +0000
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc368896a1so7772095e9.0
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 02:04:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156273; x=1797761073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwKaC4A05Om1BI7AiAqT/2GEeC3o0ats6ZF/uIQ7ytw=;
        b=xPPYTUwdkLfYvd+2I8dzdZ/Tt5qXZB7Z3AWUkfD9AQ6kLTJSWYSxBzT570U0V2QOSi
         oATvSfrIvdT2JEu1WvXkBBBS6Wf+PvK7t7N0mffLE3mOqNK4tmDyQJHsfdY5ZrwD6Np4
         VPj4QhDuSMsmjmgHoZHWyq+m0j1xi88/Ct8Zv9jsjKOEfH/00mXXbuLWF1nmImGXQOpp
         vHWU5Sj9CPtCqhI60a65hCYW/4VQJ0I6feNmVR2vr8BN+nhLjOAszEKYx90n4NmqR8gm
         51H3HybgzxJsdU/er1atDR+haZBf4NYhEVaF4qtlTv8rTTPYw2SVYuOfd5uHjSqc8Alg
         yvLA==
X-Forwarded-Encrypted: i=1; AL+hErGL1y0vK9mmWvfofFKoO+Tk2xkciIElk4/uG3dtMMxBjhljCUAB6Cmw201Ye/6YUlQjD4R21RsxcwY=@lists.infradead.org
X-Gm-Message-State: APuU4Z8TYfYj337umVpW0pioOySXq1SOna237od4yxlTDlkIL1uo5SY6
	LdWoiMUbGq7aiSwqYQes1hUp2xIxAw2oZRJBjoN/KNEABB9TQipRmB68
X-Gm-Gg: AZFdTZfL1gRSVFeaOME9ZPcqqDI4oWemi5lK/KQ2svBrXPUq4RXcPB69I+plxIsQqYQ
	N/dYtEvlW7WbNw5nM0m6XnavYsGqH4phqUBnEfLayGtxmh2SkcYu2rE1ApO7YVDwpM5fU+7Z/Sf
	ZtKPoXN6b3Uy8yjGSPaaTrCMbZtPH+v3NEx/MFHZ6717mX9JoaBIS0qBVKfX9NzizQAivw0AUwJ
	Ot4yJHRzPalEnDVcy2Pp0V1+29UOVDdNMyuMhwiir34eF/uwyj62m5pZFaH4ox4+JwmFEvHljm0
	pcCI9QvUzD9DuMdqRC1Hi6tv7eHAT/H+75heFqFLeA4LS9MCCReniZ7xAJrPd2VqcRRhoWLTdrZ
	+dGpXC7+f1sXlbmYrf+8oXJqsV0Tqer2gTzytDrhuJNuBQnCF6nr9QZZu1/FXVSStO5gkIwseaD
	R8hz3xmcCPQ+5XzoDP0k/DQhwF5UWDNOocBjSAEwRQShIbhewgnM9vUZtEW7HM5K1jfTDVD6qNT
	6D5rz9qBdYnOHM/y8uqg6lHw/857pYJsQGPeFV8WH/oh5fGNlRAQutUMypb3ouUF3WIGnR83G8f
	eUNHTKAn+F4vkFHEZ1oDaTb52XwKGbxHTrKmOhujfw88gWWyjal0CLOQE+b+Q+TgW1+HVNRuIAp
	zgXpwSAtRAS34M9KbJ/4TASStt8g8U1hEcwvOjatZ4JsKEQ==
X-Received: by 2002:a05:600c:4e91:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc34d25218mr63311145e9.16.1797156272991;
        Sun, 13 Dec 2026 02:04:32 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:32 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 07/22] dt-bindings: clock: amlogic,t7-pll-clkc: add the second HDMI PLL output divider
Date: Sun, 13 Dec 2026 10:04:06 +0000
Message-ID: <20261213100421.907799-8-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020434_828928_15FA6675 
X-CRM114-Status: UNSURE (   9.39  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The T7 HDMI PLL has three output dividers in series, but the clock IDs
only cover two of them. The clock driver needs an ID for each clock it
registers, so it cannot describe the second divider.

Add an ID for it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 include/dt-bindings/clock/amlogic,t7-pll-clkc.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
index e2481f2f1163..25107d720d6e 100644
--- a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
+++ b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
@@ -39,6 +39,7 @@
 #define CLKID_HDMI_PLL_DCO	0
 #define CLKID_HDMI_PLL_OD	1
 #define CLKID_HDMI_PLL		2
+#define CLKID_HDMI_PLL_OD2	3
 
 /* MCLK */
 #define CLKID_MCLK_PLL_DCO	0
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
