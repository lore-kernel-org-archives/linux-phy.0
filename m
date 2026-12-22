Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2319606A31A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H73QdGYR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=AdRIxBfk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xG8m944yaV5nVEs3lMgK83qLL6v+PYvrh7uW58MQLOg=; b=H73QdGYRDowQ0OMMofa65w1IUT
	gP0UqB5nGIZqjdD1u6jnKA0w6zc7HTTqUKo9g2O+3JqdpIPmjj1hGvdjHotsBj4mfzWjnqXWdL4xV
	h12fE0LvWsBEluWykCQwSUG1ip/+5ewrLAWSbHTp13warkXWfUEJ8P8QofpYuA3JgUt+hDszLL/h0
	KYU/H7HZbEFA/SsEvRTfUmFb7nmHRonYjKdEfhEceva9NBV/7nka9LuEp5AFIqPTjvcBGUYuLFOAH
	+u4B/+ctUTGnHfOx7PQ+2PIr6dwILjfZBtv5FGAcp53Mi1cqof54pQoo9zOIolinZ45BC8dUnV32I
	Yc+4ez8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvQB-0000000A7Xv-1UHX;
	Tue, 22 Dec 2026 08:40:35 +0000
Received: from out28-49.mail.aliyun.com ([115.124.28.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvQ2-0000000A7UN-47H6
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 08:40:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797928824; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=yEwaoiV/5jS81HwAe2BZB0zSA2QL7guMs3NwsPgTSBQ=;
	b=AdRIxBfk7TaOEtAPpOVSbvaDZ/7tZW+4HiRpkZNCPBWQ2I66VhzyvVxRUzL1HYjH7c1y8wuEat8qtF/iAhEvyvI+vn/oeLUzYhhIPlvtcZ//XszfMhyC1SnDGQwKrHLVJVo5tThJ+Qm8zs50eJc5dF/+BU+TDXT/iUlshMXSZ3Q=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.09381456|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0161069-0.000441041-0.983452;FP=12849564781162194742|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kTW5x.x_1797928823;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kTW5x.x_1797928823 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 16:40:24 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Val Packett <val@packett.cool>,
	linux-arm-msm@vger.kernel.org,
	linux-phy@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] phy: qcom-edp: bound the DP voltage and pre-emphasis levels
Date: Tue, 22 Dec 2026 16:40:22 +0800
Message-ID: <20261222084023.896845-1-liuwb@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_004027_221964_0145BEF1 
X-CRM114-Status: UNSURE (   7.55  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qcom_edp_set_voltages() indexes 4x4 lookup tables with the maximum per-
lane voltage and pre-emphasis levels from dp_opts, and walks
dp_opts->lanes entries of the four-element voltage[] and pre[] arrays.
Out-of-range lanes or levels cause out-of-bounds reads.

Bound dp_opts->lanes and both levels before use.

No hardware testing was possible; verified with a userspace replica of
the affected code path in QEMU.

Fixes: 2300d1cb24b3 ("phy: qcom: edp: Introduce support for DisplayPort")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/phy/qualcomm/phy-qcom-edp.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-edp.c b/drivers/phy/qualcomm/phy-qcom-edp.c
index 5e773843d6e6..f8f7ac854416 100644
--- a/drivers/phy/qualcomm/phy-qcom-edp.c
+++ b/drivers/phy/qualcomm/phy-qcom-edp.c
@@ -363,11 +363,18 @@ static int qcom_edp_set_voltages(struct qcom_edp *edp, const struct phy_configur
 	else
 		cfg = edp->cfg->dp_swing_pre_emph_cfg;
 
+	if (dp_opts->lanes > ARRAY_SIZE(dp_opts->voltage))
+		return -EINVAL;
+
 	for (i = 0; i < dp_opts->lanes; i++) {
 		v_level = max(v_level, dp_opts->voltage[i]);
 		p_level = max(p_level, dp_opts->pre[i]);
 	}
 
+	if (v_level >= ARRAY_SIZE(*cfg->swing_hbr_rbr) ||
+	    p_level >= ARRAY_SIZE(*cfg->pre_emphasis_hbr_rbr))
+		return -EINVAL;
+
 	if (dp_opts->link_rate <= 2700) {
 		swing = (*cfg->swing_hbr_rbr)[v_level][p_level];
 		emph = (*cfg->pre_emphasis_hbr_rbr)[v_level][p_level];
-- 
2.50.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
