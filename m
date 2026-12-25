Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE9E606A321
	for <linux-phy@archiver.kernel.org>; Fri, 25 Dec 2026 14:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gJ+mTT9H;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iq5FW/U4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/z8PDS8HukjaTHAsr4YZ0CBiU8dRD+ph1jqVN9fJ5Qg=; b=gJ+mTT9H2DETr+JBbbKXfOmKrD
	mDa5jKZVhUY8QjHlpu4nlzqQDOp5pNTyvVzft3RTx9yQOPCjsZS2KaY+EG5T67LHbZs5vl/YTVH12
	G5MjDiyiSnHySDloOulBkeD9HQs/EEBb7E1Z60uiu/eqntIg8V0Pc3QL/Fjm3gYuoL1rS35lviLND
	JL694KjkQrXzjb2TzUDCVu5aRMAHz/hpZ4R2FKxdKGJXLUesq/kU0ZwC3AWah2XFnxODiVFmHoDcR
	Q/scSl9x+YRN6f0lzf+loGwgyXiV0Id+MQOm9JWb5ij5BRyGWUdK1OMwmcmKkF0mthgEEjxSWh1uy
	/GTnQOCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh64t-0000000GRQH-3qkZ;
	Fri, 25 Dec 2026 14:15:27 +0000
Received: from mail-qv1-xf36.google.com ([2607:f8b0:4864:20::f36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh64r-0000000GRP5-2794
	for linux-phy@lists.infradead.org;
	Fri, 25 Dec 2026 14:15:26 +0000
Received: by mail-qv1-xf36.google.com with SMTP id 6a1803df08f44-91f0274f88cso43509476d6.0
        for <linux-phy@lists.infradead.org>; Fri, 25 Dec 2026 06:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798208124; x=1798812924; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9CAf0yTyCq7FTuGY4TPLMuB86QtDvUYM/M/VRNLQAoQ=;
        b=iq5FW/U4toYJdKNTHy0OcEC1ssDOE4u31da399t8NijTXTfEDUkGliwYVuBfu1pUfh
         sa71vn1AkJlujjINHF9OPoj4rkYcXuEUEJDHwkIiyHmztA0h9oTJpKVNasWcGkcflKc9
         ZBgG/56oQjYrydlMNp6LB3LNUDy38QmXOA4BhGr1FlmP+s861RsCFMR/MgnvIQw9yhn2
         zqShryhuV8gbf2TJoTRQYvDcIGVwtZV+SUfq1gfXqezifPFnSwFcetTfv43Ve9nhDSlO
         pNaKWw2pUUnXCqFu+V11j8xmOPepzKzK1nAqPQax5pEJfpSr22FOg+r6b5JICNPXEVOM
         J3ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798208124; x=1798812924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9CAf0yTyCq7FTuGY4TPLMuB86QtDvUYM/M/VRNLQAoQ=;
        b=OxygHqMP/wzV9kxolRaYfxc0VsYtYzmWTcnOj6rDS2XhGpKy71uYF0dfHBa1zWGWTz
         sxyl0SSy8mjGvJ2aU3/RiRP058Q1Rxe+cpAcHQ+QRha12yFrYBmp4eWQTsyXWLDjO51x
         nBakneaY3hXVVUQwaZ4EebLyeW4+DNkqaNvaQKLQCP/sjebPMIrpZD+xwb6zJ3iCFf+j
         UZdf9vUAC4oVZWegOjEuSnTvePmjGA50OUjDoIeTBFVKYE8Yj4l4hY1DLJUXSrjgwti7
         W80WsJuAlkOcdea7pBxxbWlgyddNuCzr09iv7yDgYaLSIoqegAY4T5D05uZPKYtEzUGL
         HI7w==
X-Forwarded-Encrypted: i=1; AL+hErFssWZZqeWdsTuX5dCNWUEkYQTPWjwtM4DQq3+9eKAcPHlU3R8Z8yJtDseAxAlbhhomNqzGRZkJR14=@lists.infradead.org
X-Gm-Message-State: AB4q+uEGbNLiWhsCAmFe1YR2/pc5vrAbDrEoxel6xUBNusBqmjFPPfjH
	Czd4K7G3SDyqIdgqPzjTsCkIaL6oHWZbI/Hsm3tE94rG0MUKNU/ISR++3W3tPJveP4Q=
X-Gm-Gg: AZFdTZdE/3ZBWdjrmMjM76ciNDDiMjmMtvwvftMop9wlORXTanyFHK6pIoMBs2PnLGu
	o4EM6PZsWLCI7uF7glY+jpR3+qj1dk09Ru+oHybUz9XVHIxR3Vb97dro2DAytcdACmOBmS68R4n
	uh0G8rYpX2H/Y+hYqPihWqsJlFi0irVUv2SHzV+lxxb5mpsXOPnPYxsrmr14dKLrL67Wpex06w8
	fUfSwvHZ09nT/458m78bPjU90Q77UUirl48HWvIgCuHpTDk3MDcLPqg7SrEZmIkNzQwhdUDNAY3
	Uxbk5GpcBZlKwACkCYyGsKANO8TX3soc1jEpmm7JUmcsV6cXDuIgvmB+Wvw6Pl0xwIzuk2Zx9cW
	DXqzWYZp8RbnuY71hGbRZWouKqxE8B/4Vr2Ogvo0O0hrvIwQupHadIja5sXZKBMWpiKKolcTt5j
	g4AonEQMsFHcHQKBLkVUH63Bko5jLY6qlZeP9xNi3+3QVopaEcmOyKYYYN0svaYG0MbQgoBOTii
	Y8TnvQwGYj+kMc9S7tAKx3CrTAJyR6Wu5vIYIVbpi458rTWjJKGTq1fEubImf0Rc23UVz6Uwehr
	gFLy7DHDCnnad+72kjnDBGwq7zg=
X-Received: by 2002:a05:6214:5546:b0:921:dadc:90cf with SMTP id 6a1803df08f44-9249fcc1a0dmr204555876d6.13.1798208124179;
        Fri, 25 Dec 2026 06:15:24 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm27158566d6.11.2026.12.25.06.15.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:15:24 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Val Packett <val@packett.cool>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-phy@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] phy: qcom: qmp-combo: reuse qmp_combo_reconfigure_phy() in typec_switch_set()
Date: Fri, 25 Dec 2026 09:15:07 -0500
Message-ID: <20261225141507.27527-3-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225141507.27527-1-lnicoara@thinkoid.org>
References: <20261225141507.27527-1-lnicoara@thinkoid.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_061525_547114_DD35048E 
X-CRM114-Status: GOOD (  10.81  )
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

qmp_combo_typec_switch_set() duplicates the teardown and re-init sequence
of qmp_combo_reconfigure_phy(), but unconditionally calls
qmp_combo_usb_power_on(qmp->usb_phy) whenever usb_init_count or
usb4_init_count is non-zero, without checking qmp->qmpphy_mode !=
QMPPHY_MODE_DP_ONLY.

When a Type-C cable is flipped 180 degrees after a 4-lane DisplayPort
session, qmp_combo_typec_switch_set() runs before
qmp_combo_typec_mux_set() while qmp->qmpphy_mode is still
QMPPHY_MODE_DP_ONLY. Calling qmp_combo_usb_power_on() on a DP-only PHY
always times out polling PHYSTATUS ("phy initialization timed-out").

Reuse qmp_combo_reconfigure_phy(qmp, qmp->qmpphy_mode) in
qmp_combo_typec_switch_set() so orientation changes follow the same
DP-only and DP power-down handling as mode switches.

Fixes: 896277138c13 ("phy: qcom: qmp-combo: register a typec mux to change the QMPPHY_MODE")
Assisted-by: LLM
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index d859557faca4..6f87f76e1a34 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -5075,7 +5075,6 @@ static int qmp_combo_typec_switch_set(struct typec_switch_dev *sw,
 				      enum typec_orientation orientation)
 {
 	struct qmp_combo *qmp = typec_switch_get_drvdata(sw);
-	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	if (qmp->qmpphy_mode == QMPPHY_MODE_USB4) {
 		/* QMPPHY has no orientation handling in USB4 mode, don't cache the setting */
@@ -5089,17 +5088,8 @@ static int qmp_combo_typec_switch_set(struct typec_switch_dev *sw,
 	guard(mutex)(&qmp->phy_mutex);
 	qmp->orientation = orientation;
 
-	if (qmp->init_count) {
-		if (qmp->usb_init_count || qmp->usb4_init_count)
-			qmp_combo_usb_power_off(qmp->usb_phy);
-		qmp_combo_com_exit(qmp, true);
-
-		qmp_combo_com_init(qmp, true);
-		if (qmp->usb_init_count || qmp->usb4_init_count)
-			qmp_combo_usb_power_on(qmp->usb_phy);
-		if (qmp->dp_init_count)
-			cfg->dp_aux_init(qmp);
-	}
+	if (qmp->init_count)
+		return qmp_combo_reconfigure_phy(qmp, qmp->qmpphy_mode);
 
 	return 0;
 }
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
