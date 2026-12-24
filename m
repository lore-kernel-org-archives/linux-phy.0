Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B536E606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 16:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WWIpExdK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=dmOjzqtO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6hXpnUDwIVpCWDhv/N/0m614bwp8kbomca2DTYD3nxM=; b=WWIpExdKOy50yBXTcwH15hIQ+g
	FPA+Z54uwukmLXBwWjJq1HCUFD/GvakxjXgdcB1RT4ZEskHAe/W9MPRoJYARCl+S1iarMng2R8Ysu
	HWqgALjF1OJptgXqk4LZbMO4byZ7y4RokQ/B3uTe5O9mb0tdr2h5yVDdEZZLgCwOzbDobtYVpyJAT
	3lpoDFx2hTFR5KQQKnbsmIi+JgNYIvsWrV95xG/xjb/zdnBv2H6McrEdVweX6KPFg+Z7DctaeiG4P
	e3kfJJSwFA27ZEzIKb+vXUvogHTqnqMp60JxRN3pGjlloPaD3z34W5rjcegYXb3WH7UzTHtqKJDJo
	CWqfEtsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglFL-0000000FQ8C-1E3i;
	Thu, 24 Dec 2026 16:00:51 +0000
Received: from out28-170.mail.aliyun.com ([115.124.28.170])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglFH-0000000FQ5p-1QBX
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 16:00:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1798128039; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=5qHHdBMkpnfnJRBYCIIOoswAzU3FqljPO11xqIpgaFY=;
	b=dmOjzqtOmgwUZOUGxg/GddpjOuFSTJfziQ3B2xU/dmRXIguc/uBEwhw9/G22B8in0PweT03E08asfwoL5mHePjeP9J/OrxavghmdCWD2YNr79ruX9EX/aBeAi1YK++045Yyu3rVs3j6G1R3G62MPCB0aBl7+5E4siIp6zFgWEuo=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.07454472|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.342189-0.000706034-0.657105;FP=9458336669431817078|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034020;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kVNlj.K_1798128038;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kVNlj.K_1798128038 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 00:00:38 +0800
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
Subject: [PATCH v2] phy: qcom-edp: bound the DP voltage and pre-emphasis levels
Date: Fri, 25 Dec 2026 00:00:37 +0800
Message-ID: <20261224160037.3257691-1-liuwb@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_080047_933684_1127505F 
X-CRM114-Status: GOOD (  11.18  )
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
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qcom_edp_set_voltages() indexes 4x4 lookup tables with the maximum per-
lane voltage and pre-emphasis levels from dp_opts, and walks
dp_opts->lanes entries of the four-element voltage[] and pre[] arrays.
Out-of-range lanes or levels cause out-of-bounds reads.

Bound dp_opts->lanes and both levels before use, selecting the table set
for the requested link rate and checking both dimensions.

No hardware testing was possible; verified with a userspace replica of
the affected code path in QEMU.

Fixes: 2300d1cb24b3 ("phy: qcom: edp: Introduce support for DisplayPort")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---

v2:
 - select the RBR/HBR or HBR2/HBR3 table set before validation
 - check both axes of the selected lookup tables

 drivers/phy/qualcomm/phy-qcom-edp.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-edp.c b/drivers/phy/qualcomm/phy-qcom-edp.c
index 5e773843d6e6..d3fa5f18ff7e 100644
--- a/drivers/phy/qualcomm/phy-qcom-edp.c
+++ b/drivers/phy/qualcomm/phy-qcom-edp.c
@@ -351,6 +351,8 @@ out_disable_supplies:
 static int qcom_edp_set_voltages(struct qcom_edp *edp, const struct phy_configure_opts_dp *dp_opts)
 {
 	const struct qcom_edp_swing_pre_emph_cfg *cfg;
+	const u8 (*swing_table)[4][4];
+	const u8 (*pre_emph_table)[4][4];
 	unsigned int v_level = 0;
 	unsigned int p_level = 0;
 	int ret;
@@ -363,19 +365,31 @@ static int qcom_edp_set_voltages(struct qcom_edp *edp, const struct phy_configur
 	else
 		cfg = edp->cfg->dp_swing_pre_emph_cfg;
 
+	if (dp_opts->lanes > ARRAY_SIZE(dp_opts->voltage))
+		return -EINVAL;
+
 	for (i = 0; i < dp_opts->lanes; i++) {
 		v_level = max(v_level, dp_opts->voltage[i]);
 		p_level = max(p_level, dp_opts->pre[i]);
 	}
 
 	if (dp_opts->link_rate <= 2700) {
-		swing = (*cfg->swing_hbr_rbr)[v_level][p_level];
-		emph = (*cfg->pre_emphasis_hbr_rbr)[v_level][p_level];
+		swing_table = cfg->swing_hbr_rbr;
+		pre_emph_table = cfg->pre_emphasis_hbr_rbr;
 	} else {
-		swing = (*cfg->swing_hbr3_hbr2)[v_level][p_level];
-		emph = (*cfg->pre_emphasis_hbr3_hbr2)[v_level][p_level];
+		swing_table = cfg->swing_hbr3_hbr2;
+		pre_emph_table = cfg->pre_emphasis_hbr3_hbr2;
 	}
 
+	if (v_level >= ARRAY_SIZE(*swing_table) ||
+	    p_level >= ARRAY_SIZE((*swing_table)[0]) ||
+	    v_level >= ARRAY_SIZE(*pre_emph_table) ||
+	    p_level >= ARRAY_SIZE((*pre_emph_table)[0]))
+		return -EINVAL;
+
+	swing = (*swing_table)[v_level][p_level];
+	emph = (*pre_emph_table)[v_level][p_level];
+
 	if (swing == 0xff || emph == 0xff)
 		return -EINVAL;
 
-- 
2.50.1

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
