Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64185606A327
	for <linux-phy@archiver.kernel.org>; Fri, 25 Dec 2026 16:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AnUq7OcR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OlFauv0k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DmFwVfH0vEwQlMan7+dRGwGZ60hksd/OzvKCAmoAPaw=; b=AnUq7OcRdw2cJdzOeTQ4++ZcLR
	UTnbolL6QQEOp9XqA3kFXyGOTu3hRPDUbSNV1CpY/v8FzxgGd6Ff/9q/7G4yVm7SgnHG/lxOnCFmi
	eRxO3rVKqo+n6DFzPbi2EJ7jG5g1+IelXEg4eSxkFaZBI+4q6LQXSVLiPA80bn3LF59F5brgwlYAs
	86Qni1ruzzKPeLDM7TdmSEF0AKhN0ysA0/KYodRi9jbEO14JYIbU48w4I6vNfbTBtxr7y/c4EMO7F
	nDdSjLwMwG7hoRbLAs/rZhCDYksqlepUD5+rcqTOpfChDzhKfmxMdGuK+UH+iV+5mnPcPvzVMwlB4
	5zYWjh7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh8Yl-0000000GZIC-00Ap;
	Fri, 25 Dec 2026 16:54:27 +0000
Received: from mail-qt1-x829.google.com ([2607:f8b0:4864:20::829])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh8Yi-0000000GZHp-1X4f
	for linux-phy@lists.infradead.org;
	Fri, 25 Dec 2026 16:54:26 +0000
Received: by mail-qt1-x829.google.com with SMTP id d75a77b69052e-55eafee7931so50400561cf.3
        for <linux-phy@lists.infradead.org>; Fri, 25 Dec 2026 08:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798217663; x=1798822463; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ewkUC6g5sd+nQioZ3O1NwnwL/QDPCaQYUBBsJJZF/RQ=;
        b=OlFauv0kUl714jQ6Dj2B5H4Bmj52+OD8y+ooVfx2D0lu4wMvDMADL3tOgNov2RbxWk
         DBYqSo5+JyAFCOPZeXQRyikISgbbfibBhImQF1NxT9WAfMVnYbY6lBwYLknF6QqXAw5+
         OPCDn67CMolKE/Bs++lwQkB4lEY5rIg8wwrlreGJcOwKc8Al1Cy78O+se7Mq4/aLtLUP
         y5QgbVgTTg2ETYysrVa8TIri7Iji4Ykdr7PHZ8wIaw916+Ci4O/HF04tSM7Fm+9nxdSX
         ++1eoe/uo8OY303O0LWQbekrjz3qqjFsstdXfFNabOCI50ExYtVD+aWMlOqv6lgDoQny
         rb9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217663; x=1798822463;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ewkUC6g5sd+nQioZ3O1NwnwL/QDPCaQYUBBsJJZF/RQ=;
        b=FT9aIvysK63Oah0+DV4DJROrsCqLTIsmgFitUK2Qg+7n/EC0NGcoB9zYif2qFxclC6
         9LsGcNT21/DMTsRg4mddi/3qXXWmfNyUPT/A4SycerlUW1pM+kTSE/LWL4DZ9fvOVX+1
         rol3/jcHv1X6nqYdVs0TkwsukgZcT8LJk0XP8lVpOvscedEc2W0kPhrmIU7/Rv/L0P3m
         1bxuW/RA0HZTfNlNY0pPJPDl8AcIZVAJJg58/iL6utFv1aOQo4BnBPY76zqpmjd2+sJg
         MrSzmu4qDtOkE9bZW4eMEIQtqn+KmDnCgmVv+aDakUqCNZM6UFwzJOhYUJ0XHc1cWS52
         Ciww==
X-Forwarded-Encrypted: i=1; AL+hErEmtbdIm2DRPk/gPSVa0JXvwW3q/Mu+x7lrTED56VFytPnpxZ1Gk6DJLOLOL1SM2RCOAE0zZppPlBk=@lists.infradead.org
X-Gm-Message-State: AB4q+uEmHUztaGVvLbJVkxs04MRxqyRJjquTTZoXuzn4CWFfmsKrtcCf
	dUKKSGZbcQWwyydeDKfGJgYT5g9+4FnxkZ4OfCiuCz0Ag+7anM9BCWFCKyvak1d6czw=
X-Gm-Gg: AZFdTZe1QFxVZCX9vA5hnQnexXw0qnTHE+fqy5IDgAUjACg9TF4OIq6Gfo7KfDUqFH0
	pNpNDAogMZ1Iz3SMzDvvSK3BQUQNW96MRq3ZC2bd0Ak65JCpuRpnVVH3b/I2HDN88CjKij5Q79i
	WKSnN/Tm7oa5Eikfd1vnzpdhPwyAQxt3/TMabCXrDEWC1kTlIESSiZ7tJF1rO+DFi4LXgmyKNaG
	MTWy0/kTAeTpM1nDcO0wcNcskgN0rbmTeeFT1lO8MwQplm1DsJmi2sgRqufWA9yhnfvQOjp44B8
	dnDYoS7H0uiFFAcrF2Df3wUo2o5X5WO38XOeP+liPzVQfc95egBAJ2bJHIjeH1TjqxchojnFY28
	rJAPJD2nvAzQAMjzbqIcAI55h+2r2Zo/iYgXJxHkFOJMqzg8hcBVHs8iyIkrtLyJZS3cGGZQBBl
	blMG4s9NqOZmArC/HQd5rKFQQ4LeW/hFbHyqQyK8EZVkM1Sow0LC/VDPMpJbVx2eHqzQRaxO2hJ
	CTSXxL/vW69sPQJcyirP/sJsTUdPj1Wx/bMIMoTgRom374GhnZNeZJFbGKTsNBsoguMF+2fhf7p
	qnhiESQ9tn9HO4Coq2BPfGAGng8=
X-Received: by 2002:ac8:5a43:0:b0:560:2e99:1d92 with SMTP id d75a77b69052e-5608f42f2bemr221489581cf.1.1798217663013;
        Fri, 25 Dec 2026 08:54:23 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm168273171cf.2.2026.12.25.08.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:54:22 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-phy@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] phy: qcom: qmp-combo: read DP_TUNNELING_CLOCK_GEN_EN from DP_COM_PHY_MODE_CTRL
Date: Fri, 25 Dec 2026 11:54:17 -0500
Message-ID: <20261225165417.14840-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_085425_093105_69D5B31A 
X-CRM114-Status: GOOD (  13.49  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DP_TUNNELING_CLOCK_GEN_EN (BIT(3)) is a bit of
QPHY_V3_DP_COM_PHY_MODE_CTRL, not QPHY_V3_DP_COM_RESET_OVRD_CTRL (where
BIT(3) is SW_USB3PHY_RESET_MUX).

Read QPHY_V3_DP_COM_PHY_MODE_CTRL when checking for an active DP tunnel
in qmp_combo_com_init().

Fixes: 89563a152973 ("phy: qualcomm: qmp-combo: Add preliminary USB4 support")
Assisted-by: LLM
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
Apologies for sending a compile-tested-only patch -- I do not have a
USB4 host-router setup here (nor is there an upstream QMP_USB43DP_USB4_PHY
consumer in next/master yet to exercise QMPPHY_MODE_USB4), and I only
spotted this by inspection while chasing an unrelated Type-C mode-switch
issue.  Since the register mismatch is clear from the bit definitions, I
figured it was better to send the one-liner than sit on it; please feel
free to drop or fold it if it is already fixed in an out-of-tree USB4
branch.

While looking at the same QMPPHY_MODE_USB4 block, two other things caught
my eye that I deliberately left alone without hardware to test:
1. Both the pcs_aon clamp write and this DP_COM read happen before
   regulator_bulk_enable() / clk_bulk_prepare_enable() in
   qmp_combo_com_init().
2. When DP_TUNNELING_CLOCK_GEN_EN is set, clearing SW_DPPHY_RESET_MUX
   leaves SW_DPPHY_RESET set (hardware-controlled rather than held out
   of reset), and the subsequent writel(USB4_MODE, ...) overwrites
   DP_TUNNELING_CLOCK_GEN_EN.

 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index cd3b30b99335..25020d853a6e 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -4113,7 +4113,7 @@ static int qmp_combo_com_init(struct qmp_combo *qmp, bool force)
 		qphy_setbits(pcs_aon, cfg->regs[QPHY_PCS_USB4_CLAMP_ENABLE], CLAMP_EN);
 
 		/* Do not disturb the DP PLL in case there's an active DP tunnel */
-		if (readl(com + QPHY_V3_DP_COM_RESET_OVRD_CTRL) & DP_TUNNELING_CLOCK_GEN_EN)
+		if (readl(com + QPHY_V3_DP_COM_PHY_MODE_CTRL) & DP_TUNNELING_CLOCK_GEN_EN)
 			dp_reset_val &= ~SW_DPPHY_RESET_MUX;
 	}
 
-- 
2.56.1

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
