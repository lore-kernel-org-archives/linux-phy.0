Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F747606A339
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 04:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VlORGNWo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dkVoOqSs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GESvCUOZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EcHsCR33UTTX9W1TDZU8Saq2utKHwVNDGO7rAeNPDtA=; b=VlORGNWohOBH+7FlC5wvNjL/oZ
	TGCmgjd0bn9iivByzxGYOEmib4/IKiHVGTsfDl1S7Um7WuSIn7G+wfBkgCKT/LXpkNhItOKXQg3OB
	XHZHQ1BVgxwBPaeH2iPv+rd+nFA18Kmcl3IJpnm+BiuC9SvwVsTlJwjzQ60zDS85RM2RKbeJJ7oLy
	uR3j11wBTGu52HICUq2b8Bc9S2eM9pTfJr2/osrorsuvR1aDVfwaND5Xp2Y3MWvNm7YSMGs/puNc3
	eUS0YTIUUfKo5eeiVc3ng7xOHLK2uriR50w5gfh8YNSLr6V26/rbP87157E+Cr1vz8nYk+xek6Yvd
	9DZm0H1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsW0-0000000HHwm-0xV0;
	Fri, 11 Dec 2026 04:45:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsVx-0000000HHwP-3gIH
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 04:45:51 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB2wd211227954
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 04:45:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=0730EFmBb1TNNkmUuHooK3NiEe8swfj6oiA
	XyI6e5cw=; b=dkVoOqSs2pnzSPqr/nS6Au4N6khBrivhBdgKFcc7f/j8q/k8cC/
	FjZw9b1YHiRcjNP71wWoeNQjnsDKj40UzHbuH/ERK2HUQysK4oA1CVq4NC1AmNgJ
	h6fxNMhcJoSMS7Xac8BgMYKgBw9U6jABkFxasQtY9HVVmzgQ/0EcpGzgySdYmfhq
	6QeyKvg2+3BnAp6HTOR3Fjao4uBxFz7+qKvafwNqEc1fEtQFsC8nklUCxjHez2zA
	xJ9klYNJ7IpQxOa4LB6NjqDILzh+PpAAwTlGIPGRZZiw7fTdimyrPoVnI+59tWvX
	fPOtpGh9vKya9n8f268Sphe/gixy+ZaFGrg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1spsr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 04:45:49 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so275126b3a.1
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 20:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796964348; x=1797569148; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0730EFmBb1TNNkmUuHooK3NiEe8swfj6oiAXyI6e5cw=;
        b=GESvCUOZB53hIpN7TVCkipQwloIoC+adY/Cn+coWwOmHKKfKHId2MRH6gkxcBbqZ5R
         4KLXO8+nPZ90SGde4Vcih8d7T9EobMx0cf+bx4lgEBaovTaLMEfaJSb/llvwf6UTvuMA
         XzLbuo92aBBIe0vHQy2zn0UG5IRtsJavM+pM6JyIQEYo6y1sRrXblmmF3iW7Rl+09ZLT
         eQxdbPk1lKekzX2wyVr9nL7Wm4fEnFc97SuYd+0t3N4U99RxlwL3GykNCVghsZQcGT+Z
         Z+93AHQqFdb/JM3HCeAxut4u1252yAuaddUvC2dZBHgyvTM1KtIkQCLoWfbxSVNVZeNx
         NRjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964348; x=1797569148;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0730EFmBb1TNNkmUuHooK3NiEe8swfj6oiAXyI6e5cw=;
        b=glpV03YcyMifCbOHqjxhss5Zu9S2cFFIgdN21bG6HkRHufH9GJSdLyqYkqVUf4X9/l
         FjvXpBt/NCvdaX3txZ4hoHavR/oRgDmLmN6OvIiKFl+RTwKqK/Ax12uiT0LflaEhx6xr
         s1VAF8NcONo12igHA0hqPtCTnOpGQCFcaamHa05hZcq0jjLPE0wfboWIhNgLsaScFBYs
         k7qClpmjZ4z/6Uc57cYvtBmqQhPxkUVHM9yRQYTI+mHXrMIDIMbHeptk1446s3+Z3b78
         f1wCTC/VXzf70qOFNi7lj41O+Mo1h50Pe3KJinbsr0dlnd/my6+VESZgY5IeKCwU9qet
         HPXg==
X-Forwarded-Encrypted: i=1; AL+hErHxRUOyL8Pms9DzkvMQC4UNT+3EWsxNrqTXYV8X8vx0BZBjHkrSiA1K3PkuhoaAPeYAR/jrCxEsjAU=@lists.infradead.org
X-Gm-Message-State: AB4q+uF4wu5SfquvmLwdgU/p0SnDBcDKmL9mgFGdetSD+z4Arl+yopGF
	O/vCoZZJf+kjhV0aB/L4ZtZhOoxsDBaGdIE51B20EBmSM/4K7+3ySPeILGzIFtP+2wmR1bpjEux
	3VB4dWuosnMMuLgsHeC9JJ6skLmdG78CfdsXtqgVnE35CDmoKaSVWi5vr18ryuGQh//V2
X-Gm-Gg: AZFdTZfj54Hx4Cvn4pPJqzfx1uXF64KQQycGOYPvpI2wvgDNHqmVQiL7pGgMQDm2m0c
	KqQ8WaSm1IZWTTR6ceVpkxC9Uq06GR5x1bqZMgl5uRykOZWE2F8eeqbR7f6EfaszrIx7kOlM8B3
	2UbD/5ugWvPVuaBACUZLAK28Go5aqGi1dwPDCdW+m3FE8Fekdajb5IcsZeiepubY1+mkiYl+kzY
	EGLbiEyY5JwC7TB4acU2gKg0i3BC3gpkw30gOB5lY3tGTxCfE1H+a0dWdpxxSbVYCGtvOnwtgya
	Bl/OsP+DaU5sFLvdlngXO5eTVMmAUlBWM+4T+R2rAzj9UC9clA0Gaxv6TqUOJuVsO4haqC01fIx
	rGX8+harC/zUFOtwnic2p1hqhmOAOrIzNgIZcJ3hs48QaiJOoMj0BL+mDDdYkC3yC5eBQy5kVuo
	Cbgeg=
X-Received: by 2002:a17:90b:1b05:b0:3b4:1d3e:3d5b with SMTP id 98e67ed59e1d1-3b8c2869b90mr336733a91.28.1796964348032;
        Thu, 10 Dec 2026 20:45:48 -0800 (PST)
X-Received: by 2002:a17:90b:1b05:b0:3b4:1d3e:3d5b with SMTP id 98e67ed59e1d1-3b8c2869b90mr336716a91.28.1796964347497;
        Thu, 10 Dec 2026 20:45:47 -0800 (PST)
Received: from hu-taparana-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24576b2sm702369b3a.37.2026.12.10.20.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:45:47 -0800 (PST)
From: Tapas Rana <tapas.rana@oss.qualcomm.com>
To: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org
Cc: abelvesa@kernel.org, krishna.kurapati@oss.qualcomm.com,
        andriy.shevchenko@intel.com, sboyd@kernel.org,
        angelogioacchino.delregno@collabora.com, wesley.cheng@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Tapas Rana <tapas.rana@oss.qualcomm.com>,
        Siva Rebbagondla <svr@qti.qualcomm.com>
Subject: [PATCH] phy: qcom: eusb2-repeater: Enable babble timer on SMB2370 Barrington V2
Date: Fri, 11 Dec 2026 10:15:41 +0530
Message-ID: <20261211044541.473776-1-tapas.rana@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxOCBTYWx0ZWRfX+os7AgRRpPCG
 pDChZEiSjHF1YeU+0gZm0ejd1NcZlpFU6lq9SSiBW1VDvurU4hsB7/AcyJlx2k7/CY0Vs+nw+R0
 mu44OKvbStUvGxFI1fOqnOAmRmIlZqGfhuU54f423pa0XKY+DnNnE1VP2FxWunzUr7WiHGAGYcq
 Pc8SKxpXOfFA7TlWKPFMKKSn+KRK4A/K1gSOJ/NG+vMkFkSe/pLspN+rSyovaMtbtnhBKNjRwu4
 +8OGisIuyFiGCS7ByBGQrW+A45cFl5OFb12qg03yFxape0/V5ZmP89c7xwKpttQbHniPLa265Ux
 M6At2Ik4NwNbIFFBmujcxB+ePO7OeytbvsDllGZqmveIIH/P5PFN6x01gc73WvoFp/0u5ZwZXzY
 iwRwZNJkxBbYXY1Fs4HIU9zg82zHQyld4Fn5PONdCuWvviDwpm8lQFdTIMTwTDNGxAZRcOIDSUK
 1YRfVWoq1ajhnzmfwwA==
X-Proofpoint-GUID: ugfvFSWcqMgNvvrAcH8Z4VbD0zZwhypC
X-Proofpoint-ORIG-GUID: ugfvFSWcqMgNvvrAcH8Z4VbD0zZwhypC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxOCBTYWx0ZWRfX+vAKUX8UitQC
 IJdokGMizLJyQLtSp/0mDKAIcVeFmnRU100JU+d1OXBfSHSnujCUEntxcpb+4ykwsfC+jfMnoNk
 BLT6HR/iB7BaZuvQTmlRxdVgECKx/qo=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1b7ffd cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=IGQeFVadYnsg9O3em-YA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_204549_927322_4A55BD53 
X-CRM114-Status: GOOD (  27.05  )
X-Spam-Score: -2.8 (--)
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

When an SMB2370 eUSB2 repeater runs in host mode, transient glitches on
the USB 2.0 DP/DM lines - for example from ground bounce or supply
disturbances when a charger is attached - can drive the bus into an
invalid line state. Without any protection the repeater keeps forwarding
this abnormal activity downstream, so an attached low-speed or
full-speed device loses its connection and the port never recovers: the
device is not re-enumerated and the link stays dead until the cable is
re-plugged.

The repeater provides a babble timer to contain this. When LS/FS babble
detection is enabled, the repeater stops repeating LS/FS bus activity
that persists beyond the configured timeout instead of propagating it
indefinitely, which lets the stalled port recover and the device
re-enumerate. Enable it with an 800us timeout so that genuine LS/FS
traffic is unaffected while a stuck line state is still caught quickly.

The babble timer must only be enabled in host mode. On Barrington V2 the
hardware does not force the timer off in HS mode, so if LS/FS babble
detection is left enabled while the port acts as an HS peripheral the
host starts the HS chirp handshake but the link instead drops into
suspend and enumeration fails. This breaks peripheral-mode use such as
USB download and flashing, so BABBLE_TMR_LSFS_EN must never be set in HS
peripheral mode. Later Barrington revisions gate the timer off in HS
mode in hardware and need no such programming.

Read EUSB2_REVISION1 to detect Barrington V2, and only on V2 program the
babble timer by USB role: enable it with an 800us timeout and LS/FS
detection (0x0b) in host mode, and disable it (0x00) in any other mode.
Leave the register untouched on other revisions and on other repeaters.

Suggested-by: Siva Rebbagondla <svr@qti.qualcomm.com>
Signed-off-by: Tapas Rana <tapas.rana@oss.qualcomm.com>
---
 .../phy/qualcomm/phy-qcom-eusb2-repeater.c    | 76 +++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c b/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c
index ae00854..e337ade 100644
--- a/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c
+++ b/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c
@@ -12,9 +12,13 @@
 #include <linux/spmi.h>
 
 /* eUSB2 status registers */
+#define EUSB2_REVISION1			0x00
 #define EUSB2_RPTR_STATUS		0x08
 #define	RPTR_OK				BIT(7)
 
+/* Barrington (SMB2370) silicon revision that implements the babble timer */
+#define EUSB2_REV_BARRINGTON_V2		0x04
+
 /* eUSB2 control registers */
 #define EUSB2_EN_CTL1			0x46
 #define EUSB2_RPTR_EN			BIT(7)
@@ -25,6 +29,14 @@
 #define EUSB2_FORCE_VAL_5		0xeD
 #define V_CLK_19P2M_EN			BIT(6)
 
+#define EUSB2_BABBLE_TMR		0x43
+#define BABBLE_TMR_EN			BIT(0)
+#define BABBLE_TMR_SEL_800US		BIT(1)
+#define BABBLE_TMR_LSFS_EN		BIT(3)
+#define BABBLE_TMR_MASK			GENMASK(6, 0)
+#define BABBLE_TMR_HOST_VAL		(BABBLE_TMR_EN | BABBLE_TMR_SEL_800US | \
+					 BABBLE_TMR_LSFS_EN)
+
 #define EUSB2_TUNE_USB2_CROSSOVER	0x50
 #define EUSB2_TUNE_IUSB2		0x51
 #define EUSB2_TUNE_RES_FSDIF		0x52
@@ -59,6 +71,7 @@ struct eusb2_repeater_cfg {
 	int init_tbl_num;
 	const char * const *vreg_list;
 	int num_vregs;
+	bool babble_tmr;
 };
 
 struct eusb2_repeater {
@@ -68,6 +81,7 @@ struct eusb2_repeater {
 	struct regulator_bulk_data *vregs;
 	const struct eusb2_repeater_cfg *cfg;
 	enum phy_mode mode;
+	bool has_babble_tmr;
 };
 
 static const char * const pm8550b_vreg_l[] = {
@@ -120,6 +134,7 @@ static const struct eusb2_repeater_cfg smb2370_eusb2_cfg = {
 	.init_tbl_num	= ARRAY_SIZE(smb2370_init_tbl),
 	.vreg_list	= pm8550b_vreg_l,
 	.num_vregs	= ARRAY_SIZE(pm8550b_vreg_l),
+	.babble_tmr	= true,
 };
 
 static int eusb2_repeater_init_vregs(struct eusb2_repeater *rptr)
@@ -138,6 +153,23 @@ static int eusb2_repeater_init_vregs(struct eusb2_repeater *rptr)
 	return devm_regulator_bulk_get(dev, num, rptr->vregs);
 }
 
+/*
+ * LS/FS babble detection must only be enabled while acting as a host; it must
+ * not be set in HS peripheral mode. Program it per role on the instances that
+ * have the timer, and leave the register untouched everywhere else.
+ */
+static int eusb2_repeater_set_babble_tmr(struct eusb2_repeater *rptr,
+					 enum phy_mode mode)
+{
+	if (!rptr->has_babble_tmr)
+		return 0;
+
+	return regmap_update_bits(rptr->regmap, EUSB2_BABBLE_TMR,
+				  BABBLE_TMR_MASK,
+				  mode == PHY_MODE_USB_HOST ?
+				  BABBLE_TMR_HOST_VAL : 0);
+}
+
 static int eusb2_repeater_init(struct phy *phy)
 {
 	struct eusb2_repeater *rptr = phy_get_drvdata(phy);
@@ -182,6 +214,10 @@ static int eusb2_repeater_init(struct phy *phy)
 		}
 	}
 
+	ret = eusb2_repeater_set_babble_tmr(rptr, rptr->mode);
+	if (ret)
+		goto err_disable;
+
 	/* Wait for status OK */
 	ret = regmap_read_poll_timeout(regmap, EUSB2_RPTR_STATUS, poll_val,
 				       poll_val & RPTR_OK, 10, 5);
@@ -189,6 +225,12 @@ static int eusb2_repeater_init(struct phy *phy)
 		dev_err(rptr->dev, "initialization timed-out\n");
 
 	return ret;
+
+err_disable:
+	regmap_write(regmap, EUSB2_EN_CTL1, 0);
+	regulator_bulk_disable(rptr->cfg->num_vregs, rptr->vregs);
+
+	return ret;
 }
 
 static int eusb2_repeater_set_mode(struct phy *phy,
@@ -196,6 +238,7 @@ static int eusb2_repeater_set_mode(struct phy *phy,
 {
 	struct eusb2_repeater *rptr = phy_get_drvdata(phy);
 	struct regmap *regmap = rptr->regmap;
+	int ret;
 
 	switch (mode) {
 	case PHY_MODE_USB_HOST:
@@ -206,8 +249,20 @@ static int eusb2_repeater_set_mode(struct phy *phy,
 		 */
 		regmap_write(regmap, EUSB2_FORCE_EN_5, F_CLK_19P2M_EN);
 		regmap_write(regmap, EUSB2_FORCE_VAL_5, V_CLK_19P2M_EN);
+
+		ret = eusb2_repeater_set_babble_tmr(rptr, mode);
+		if (ret)
+			return ret;
 		break;
 	case PHY_MODE_USB_DEVICE:
+		/*
+		 * LS/FS babble detection must not be enabled in HS peripheral
+		 * mode; disable it before applying the device mode workaround.
+		 */
+		ret = eusb2_repeater_set_babble_tmr(rptr, mode);
+		if (ret)
+			return ret;
+
 		/*
 		 * In device mode clear host mode related workaround as there
 		 * is no repeater reset available, and enable/disable of
@@ -221,6 +276,8 @@ static int eusb2_repeater_set_mode(struct phy *phy,
 		return -EINVAL;
 	}
 
+	rptr->mode = mode;
+
 	return 0;
 }
 
@@ -281,6 +338,25 @@ static int eusb2_repeater_probe(struct platform_device *pdev)
 	if (IS_ERR(rptr->regmap))
 		return PTR_ERR(rptr->regmap);
 
+	/*
+	 * The babble timer only exists on Barrington V2 silicon. Its revision
+	 * register is an always-on SPMI peripheral register, so detect the
+	 * silicon revision here, once per instance - a board may have several
+	 * SMB2370 repeaters of differing revisions.
+	 */
+	if (rptr->cfg->babble_tmr) {
+		unsigned int rev;
+
+		ret = regmap_read(rptr->regmap, EUSB2_REVISION1, &rev);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to read eUSB2 revision\n");
+
+		rptr->has_babble_tmr = (rev == EUSB2_REV_BARRINGTON_V2);
+		dev_dbg(dev, "eUSB2 revision 0x%02x, babble timer %s\n",
+			rev, rptr->has_babble_tmr ? "present" : "absent");
+	}
+
 	ret = eusb2_repeater_init_vregs(rptr);
 	if (ret < 0) {
 		dev_err(dev, "unable to get supplies\n");
-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
