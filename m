Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC979606A31A
	for <linux-phy@archiver.kernel.org>; Sat, 26 Dec 2026 08:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=faxrVZV3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ey9EhQZo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=V9xRHPna0xsdK0rJzRaXnAqQYD+VLLlGQG9fBaBB6PY=; b=faxrVZV3+ocsCKDCSKXdlreIM+
	7tXugL8z4T1wxq5jMcJW6SF6rxK14tfqLIIDGY76bYOJgvLh9c436oHEd6W4BBWYCTOggXfITENCD
	XsqYXCrX+7Gp9H9lL1cTZeiOb3qNs7UPSlsrRaqvhiDW1joWlGeaCKe0j9HlrHI+HeQRWF6IivTUX
	NBLB18OdBcKxXKoq8AQXj0Qvi/n8OZn73CJb3OagiRuwiOkn8MC4GWyX8LFK4p6pGd8I8aHX1z9eC
	XoPS22HmJ6bgeclUmQIsZjyEhBteOcJLgz3jTQqC97k6lhnBjlVYnWGbOK7fXDgY/5CWrpUdhAzhC
	SZEnERBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMlx-0000000H8LG-0xG9;
	Sat, 26 Dec 2026 08:05:01 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMlh-0000000H8Gc-1M65
	for linux-phy@lists.infradead.org;
	Sat, 26 Dec 2026 08:04:46 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so29242925e9.0
        for <linux-phy@lists.infradead.org>; Sat, 26 Dec 2026 00:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272283; x=1798877083; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DZjIYmUG0H+AISlcCSHPLVP1OWlpEuZRj8gZF7VahcU=;
        b=Ey9EhQZovM5PXHA69cgvjHilB8OC2s1hKxIxtGydktOgUVuRIh5tQuUArKg7HttM/J
         Y/4Nt2u9JbINWx7z/p3tecISeYq40/OhDH1PNIEaS6wY/9/iAAeQ4z9CNH1d3dmMCVeJ
         LUqoAjJnl+12EXt37kSlMxhMQaJPUvFew2eatlyPstCUiUanAaxajhrpPycT7jnaihSP
         G4UgVk6MK/1dFAnOYoAKYxbda8fZ6+QSGyBcVNQC7rArEbZ8hFsjriBaLGMUGAc6UXM6
         OqPAT9CAoOImQvW08Npaj2mBJvMOJTirnJ+OBx8S0BLPRB/+BLyQqS6UjqY6WB+10KX7
         6Wog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272283; x=1798877083;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DZjIYmUG0H+AISlcCSHPLVP1OWlpEuZRj8gZF7VahcU=;
        b=yUMbhRI4MrakvpIk2Q0j3WviNwCoMkSCcYTHuuFchyWv9cBtX4wQwWBIJop9Ye2lOQ
         9Chpp4Q1kalrto32KRzB1LFeGTruzhRpgDF3EbColg0fNOLhgAXESjDZJ0prfcavtudJ
         1W59m0SEO2IO9vGDJW8TrgDuiyEMFaAQYwXtvP66wwehfHXkR0WMjp0hFWhMtcFfAhpL
         xxpJLcRkqMr0fUGTI+fRqbboi5FI4yoIoeCmU0tgpuBVAouvkgB99btVeZ/kxXUhiX6d
         vq+EY7+bYJq6Km51kdh8BjREe4N2xKRIHJJApntcCfVVjc2sa6aqkMCHbWCVWLjTjhkf
         CoXw==
X-Forwarded-Encrypted: i=1; AL+hErH5A73IJPj0L6za6RcYB9DY13T6GH5xMtFDcaoLWvwT45ypQytCmKlrTAohBLSDbYzigWIGkzvwzV8=@lists.infradead.org
X-Gm-Message-State: AB4q+uGLEyE8D86KbxaXG1bCEZ6IqQuvqOaPADhqjOV1zOtPM8jGzivc
	8QTh38aHcKCzb+/TtxdrG/z7GzIJxp8h5cm/s+V8G8ntC3bUBKNJkGs=
X-Gm-Gg: AZFdTZdFeAUGFYT7mLTct+5lhXl+cCESnOc+fyg680LZGK3fmvAQZ42Y6CQY4Ipz0uy
	G9ABaB5knjmZH0+Zpg36JOg6T4ah0EGgksx4ZuGVqAC+e4NjwnwaEWkZsIO3dW9gjAS/URlXXQ6
	pN7mZrFjGlOknHt8FN7bcSSkfFRY70zgP3PQyfZjguqp7BoDX7kQTegQZcdvpX1wFEKwtdRs0l3
	cj5XIjPOvatykWTF6+fp+dwcpwIgE9Vkrcsay+SykEAmtr5W1H5ZPh1IDHsxxH56GJX2e+QivQO
	S0syzXMQxKnog5ad8XYP4DH4Nv77BXIvTBewz/dghCpu76JQe7j8cCL2uaoHPJ1I3oYEuQ4qPKo
	ynES5RN1cMhAZHZ6LgHsSOLLTHLqRLJZlmbS7bkI2iSeSC0bjYwO8jK5Kf8Q0LdR2ZchRVyFaJO
	2my8Dw2LtzlzydX9pR3AUAsc1wRvgfMPHjl+jFXtS25vzdFWzKq4loHUQvxRqU2vEzRgzUrRnZe
	DBGxfGjVndxMgQY6qRC206FyqZx28IUUSCbTktkmzt57S5jZl3t1qeOd21KHMSWL4OmQ7VRlimj
	Ste4ezsNuudJ8ESeFLAjjheOoN9++dUsxbOJXjtkohoWu4R36jxPg+HXW6tKQ/MxFqio3f5hXow
	eyJr5NJC2O4TnYQZ0DuUPlmkT5mgnhGY7zZIxnwcplMrDFzADiwA=
X-Received: by 2002:a05:600c:1d97:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdcf8d69edmr220410485e9.20.1798272283327;
        Sat, 26 Dec 2026 00:04:43 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm610340635e9.3.2026.12.26.00.04.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:04:42 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	linux-phy@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] phy: rockchip: samsung-hdptx: Validate against the requested HDMI mode
Date: Sat, 26 Dec 2026 09:04:33 +0100
Message-ID: <20261226080434.59946-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_000445_409126_6173B2E6 
X-CRM114-Status: GOOD (  15.23  )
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

rk_hdptx_phy_validate() ignores its submode argument. It checks the
options against hdptx->hdmi_cfg.mode, the mode that was last set, so
phy_validate() for an FRL configuration reads the TMDS member of the
union when the PHY is in TMDS mode, and the other way round.

Pass the mode to rk_hdptx_phy_verify_hdmi_config(). validate() now uses
submode and refuses values that are neither TMDS nor FRL, while
configure() still uses the current mode.

Fixes: de5dba833118 ("phy: rockchip: samsung-hdptx: Add HDMI 2.1 FRL support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/20260901201245.C9B701F000E9@smtp.kernel.org/
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
Nothing in the tree calls phy_validate() on this PHY yet, so I didn't
tag it for stable. I need it for a fix to the dw-hdmi-qp FRL series,
where atomic_check() should validate the PHY options instead of applying
them.

Compile tested on phy next. The same change runs on my ROCK 5B+ (RK3588)
in a 7.4 kernel with the FRL patches and that fix, which calls
phy_validate(), at 4K 60 Hz over TMDS and 4K 120 Hz over FRL.

I wrote the patch and this text with the help of an LLM (Claude), which
also ran the tests on my board.

 drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
index 6879eecc5a9fd..18a17a1bc0699 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
@@ -1775,13 +1775,13 @@ static int rk_hdptx_phy_power_off(struct phy *phy)
 	return rk_hdptx_phy_consumer_put(hdptx, false);
 }
 
-static int rk_hdptx_phy_verify_hdmi_config(struct rk_hdptx_phy *hdptx,
+static int rk_hdptx_phy_verify_hdmi_config(enum phy_hdmi_mode mode,
 					   struct phy_configure_opts_hdmi *hdmi_in,
 					   struct rk_hdptx_hdmi_cfg *hdmi_out)
 {
 	int i;
 
-	if (hdptx->hdmi_cfg.mode == PHY_HDMI_MODE_FRL) {
+	if (mode == PHY_HDMI_MODE_FRL) {
 		unsigned long long frl_rate = 100000000ULL * hdmi_in->frl.lanes *
 					      hdmi_in->frl.rate_per_lane;
 
@@ -2134,7 +2134,8 @@ static int rk_hdptx_phy_configure(struct phy *phy, union phy_configure_opts *opt
 	int ret;
 
 	if (mode != PHY_MODE_DP) {
-		ret = rk_hdptx_phy_verify_hdmi_config(hdptx, &opts->hdmi, &hdptx->hdmi_cfg);
+		ret = rk_hdptx_phy_verify_hdmi_config(hdptx->hdmi_cfg.mode, &opts->hdmi,
+						      &hdptx->hdmi_cfg);
 		if (ret) {
 			dev_err(hdptx->dev, "invalid hdmi params for phy configure\n");
 		} else {
@@ -2194,8 +2195,12 @@ static int rk_hdptx_phy_validate(struct phy *phy, enum phy_mode mode,
 {
 	struct rk_hdptx_phy *hdptx = phy_get_drvdata(phy);
 
-	if (mode != PHY_MODE_DP)
-		return rk_hdptx_phy_verify_hdmi_config(hdptx, &opts->hdmi, NULL);
+	if (mode != PHY_MODE_DP) {
+		if (submode != PHY_HDMI_MODE_TMDS && submode != PHY_HDMI_MODE_FRL)
+			return -EINVAL;
+
+		return rk_hdptx_phy_verify_hdmi_config(submode, &opts->hdmi, NULL);
+	}
 
 	return rk_hdptx_phy_verify_dp_config(hdptx, &opts->dp);
 }

base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
-- 
2.54.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
