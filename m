Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC48B606A688
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wk3f9SZD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HoAo3r0b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OmauNsNf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XyBt+HerkgtL/+KfI1wO55zO72N17VLAiraNi2EdK5c=; b=Wk3f9SZD/ao/mYD3hJ3WEwEoxv
	lmvfi5EbuY6IwgDG23smqhV84433QJ3nbHJkU3ck35slV1Pw8bZh07ri6Wg14NaEgVdalVLFGttvw
	rBI1AnICVgGetr7Xb7QUZ7xpJP3SwIo4Vw3fjGAJzYugsjaLB7oxa9oMeAHvOv7ZAGog3mftfj+Nz
	u5fHxqzUc452QxFHRDragJo174fXvrFXXHKZSRmYBKOx6WmfAFKLa3657MB/16AysVRKt4QoCetFK
	mxuJ5narqVKunGB4gdHCOv6EFamNZFXVdbhZ0yn0S2ZztRaGztZyAttUjaZCOyv3HBVGta3SUPk16
	VmiX2Hug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG6D-0000000Btsy-2956;
	Wed, 09 Dec 2026 11:44:41 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG69-0000000Btr1-3s0F
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:44:39 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASMM31498674
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 11:44:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0GSAOHgUtYRBTJx8UYzF7hnBHuuHH2zm0UUPqSUKyms=; b=HoAo3r0b+o+3uIZI
	sfAbxEVFVLqLBGtOkU4i55q4h28pfMk8ijYT8o8Hu/J0e8UGQ5tty90hrccK/X1O
	GaRcdH4H28xmrZ3VUaEYm8OLrxzIaYT10zD5EYAh8UesypiMm0KHmm/VDbIJMIAD
	oq/WS6AmrD3QDboEMWx+oYEnpBkp6NSpPLL+zDAR5CVMxcoB/ghPasKKTrag1wtW
	zNOJmHCY5/Z+wTeFD8Whi2mhW5e8NPeKiucHGWzdk51hYbXdwXx53tHTcWDAAVmS
	tk51da1EF3aJWRhOwFBWOy9LDMDCWoRPoyC6QRTkcuMrBwSEGY2NV82Pi+QxTYLI
	Szb5Mw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1bcvv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 11:44:36 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f03bf163d9so197744e0c.1
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 03:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816676; x=1797421476; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0GSAOHgUtYRBTJx8UYzF7hnBHuuHH2zm0UUPqSUKyms=;
        b=OmauNsNfpfhffIhtwwifH4nWUnB6D8pFB49thzK5gisYha7TthQLdntuGvNc50c1kJ
         POljBuxS4pWYkHAkU5Mvqhx5BoivOz9JM4tnfiUK0CDfnbAedOFHTDUNmRcIKS5FquUK
         RO8uQHvNvd+pU7jAg6t2WxGrn7lYvwwh5nPIH1je9aDcaHGGYvJQ59COJdTrenFzyz0B
         iZ0LbUab+kBfcgWJXLdT71VFcdvZ+7tjBOO8ppJX2g5tikHGEAd4FWgkkNYKCVEtCEuG
         Z32dRbH/Zm2allNA8fxW7tychK+j4oKekn6vxkb0uluSHYVfbzZ2EIdhO68gCIQu/5Yj
         Y3mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816676; x=1797421476;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0GSAOHgUtYRBTJx8UYzF7hnBHuuHH2zm0UUPqSUKyms=;
        b=s/qX6BtydLNdtXK949GlwugeMy82NX3jtQbtFOFVC+m8LCIiU5L9lSzDAHnshXAUes
         yTtlVXAHwx+D2S6D51QypASm9/g4Dx1vGSackw3ZDk9bZVA5wj/CoFg4Q+iP5aK21IRZ
         x14wrXbI2a3MTozneZgnCBkYd9rrlv2Nvrw0A7WwSozx7A7Cg9usUm7VfyC1HVJwT3W0
         c+MrOASdh9NepUbkvN4W/GXz20sPETofOwTxRZ/kbaNz01W9KBFKcRnXI2urE+SGVAjl
         yQ/jUVHgbOZ7n7kjNQve7sLTppQ+u+NJSD5L29lOkFrbjqIHgC77UsX28SDb3oQhVWzn
         YjxA==
X-Forwarded-Encrypted: i=1; AL+hErG/1rONq3z+p6eXCKwQGYXl4bKr7aXn5ukAUT2r0AuGiWuWXmetxo6O9CIAi6DtfZUu5Jn7o0HQvX0=@lists.infradead.org
X-Gm-Message-State: AB4q+uHN0yew5afO9yrut7b2tBVwD45H4C1CsJdMZj5wrQrEJAJ4aHs1
	lvf3hjnx2eP+A4gI5b6B4LRo/1MMadhmlbowv2d65/JPjCneCDyz08tdenCICp6W3fMz2skWPen
	3Nph/bEdlfb47pDQyPEmwTv4fKY0BxM5dn8Ykl51OymnsIKqAJT2lz+LExTCe5hAO8XASMJalMK
	Qq
X-Gm-Gg: AZFdTZeHK3lumS8gdm2aHQqGrwXaCpCIkbWCg60Ar4QC14qMiG6e6txu6P0IkqUVa8B
	UCNldqiGBT46+QBnF4IihAAhKGv007P9+rGHkQMLA1pdrUasPgqHVACN50t9awL5FvFygQwxUTL
	AbcPkdmvGvcuuH6oARIeah/r2ID96Uq29YgCCQm0QCy4Nc/nqhBPacs9SyP4DsjQAlCDRD4Kem6
	ad8o4jKRvAEb7w7HzcBmKe/TLI2YR1BD0Wby4HB81VKEK4oDYbn3/U4Ckcg2OrSmopQgMwvm3K7
	7jV5O1UaiEqwxSLcpLKcCVHCZq13PHUtZ4J916IaX4h0FJUVPbTLf6PqbgnGofFYt60CQhH5bnG
	Cfg1XMJ8vwZUYNarBjE+rfRPtZwgidoChMjbnpcffMtbeNwgo3MFyFic=
X-Received: by 2002:a05:6102:3f16:b0:7cc:1ace:fd06 with SMTP id ada2fe7eead31-7db48fd3b1bmr688464137.20.1796816675673;
        Wed, 09 Dec 2026 03:44:35 -0800 (PST)
X-Received: by 2002:a05:6102:3f16:b0:7cc:1ace:fd06 with SMTP id ada2fe7eead31-7db48fd3b1bmr688454137.20.1796816675045;
        Wed, 09 Dec 2026 03:44:35 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm5721920f8f.45.2026.12.09.03.44.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:44:34 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 13:44:22 +0200
Subject: [PATCH 3/3] phy: qcom: qmp-combo: Defer mode switches while DP is
 powered on
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-3-b2df06ac46f1@oss.qualcomm.com>
References: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
In-Reply-To: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4228;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=PknPr7c60Ca2Pux1M/yYwO/6ZCyFwc7O2rxM5M4DFMY=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGT8atdcUDN0H2gKDqKPP85CdeI+BZiXRgWHT1
 mjB36lGOPOJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxk/GgAKCRAbX0TJAJUV
 VntDEAC1uV2TsYue27ypDIPIDdTIucnamHKo8FjwCXH9OIydXUb8zmpNW00URFHzCKRB1Wb0uvN
 3Icz49BxzYrsT8N1deFZTIr1/XESOvHQq3BsLOqyDqOwfdAEKnp8UNSLk9tnBUW1cS6zjXpdxX8
 dzskaSnkGIe0H5hBQeqzenLijqBPSm64JF6IVnuPGYx0QHwAkJgw+N3cRFTwXM7FYK720s15S8n
 exGM4i56aAEQ/3Keg1g7ZaLRjIJy+hqOdcJkfnhCZI/e1BT+mIG9FVyAKAjgf4BicOi4/q6HQh1
 2wLmYL2I4nzXfqB7n7F3V2vMqrQ+R0+ciy/aoaKtFAMyAawTlSIUyl6R17Zs2z4Z+Q0++kXLZWV
 lhDcSsLmtdJyfV6RHzXCW3v7+ZH0xzSb15N+24tQ0b055wRPH3D4ulni9p007H/jVn1Sfm9knDR
 fMaCacosS5k0h9+EdTqcNXIgSEaACIz5A3dWR0QzDAJaTDBhvPmZy0oKLB/m/fL74n5gkj+ntcV
 zUL28vHhBkDhdZJ9/HbI/Za4xqIrcEbik1gIE6KuRDiiDAm9m7eKkAV6TOKD0SarcieiM8jujzp
 a4vFRCU6lKcUaOJyNQ412rQSbV+U+UyyPt8XpFJSh6jzusfk8HkrKwoMsgV38U2fyWVbMAJi6om
 YhI2/HPYYPWIMhA==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-ORIG-GUID: PMTmDjHLh1yvL93xD0AhQuAWKOJynuuo
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b193f24 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=7oRZy31-tUYBJ0RT_GYA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfXxvWxflfvY5jq
 49asHr6PzlBC2UHzUUgTT8N8JPHruENYzcxCMhUjA8qqbAGE3fKGZGyIqxVnrIJvTsMmBVO3FRP
 ciRhcxzda48TfQLGPVoJClUTLebF8z6JLOTCgEVZpFSIwkJwfEQaibTMP2YGHapIEZi2d9iqD9k
 df5WY/LoPU4C7XmCmO/pTsCnfYC3heqzL5lz2Fhlvsq9XLyMx6rRqeQpxTiFtHXgqY8RooGcAwE
 vlRvSzxH7fC38pkNZvyUh6OkF5wyfnIVnTUcWvDpjBemDTFH1R4GqrRuT4+13xAbiwOPoW49Utp
 yJPCReRmbKQO2A7qSXhwGNxsIYXGeLoaoS5nyMvdaykxfPR/6J/0X81DEcqdWhdqJf5rvSJ9Cl9
 N1iPfHc8yoW0OVq4QymZjUyB4/+/OUnGQh+F1HTVHQfM8rB9zssjgzgRcdyFeXpwtASvMnMCZue
 Om2cEtj4kvf+GoB5/NA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX/3L7Z4GeTxxw
 J1iCHBJMo8TOKxkXvSEW+tL813W8jgMSkJG4PK/TlXTJ75BEAqxrBucmttc1Wn9iE+MnV+7gXmK
 5wysMYCBPiatCJCpWGE/rAMZy096NK4=
X-Proofpoint-GUID: PMTmDjHLh1yvL93xD0AhQuAWKOJynuuo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_034438_092315_9609C5F3 
X-CRM114-Status: GOOD (  22.65  )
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

qmp_combo_typec_mux_set() refuses to switch the QMPPHY mode while the DP
PHY is powered on, but the request is simply dropped. Nothing applies it
once DP gets powered off, so the PHY stays in the mode of the previous
partner.

This happens when a USB-C DP sink is unplugged: the altmode notification
leaving DP mode usually arrives before the DP controller has processed
the HPD low and powered its PHY off. When something gets plugged back in
the PHY is still in the old mode, and if the next notification asks for
that same mode, the switch is skipped altogether as nothing changed.

Remember the requested mode, like it is already done for orientation
changes, and apply both in a single reconfiguration from
qmp_combo_dp_power_off(). Drop the pending mode if the PHY is switched
back to its current mode before that.

Fixes: 896277138c13 ("phy: qcom: qmp-combo: register a typec mux to change the QMPPHY_MODE")
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 34 ++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 745d2c9810cf..956157cbe387 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2656,6 +2656,8 @@ struct qmp_combo {
 
 	/* Requested while DP was powered on, applied when it is powered off */
 	enum typec_orientation pending_orientation;
+	bool mode_change_pending;
+	enum qmpphy_mode pending_mode;
 };
 
 static void qmp_v3_dp_aux_init(struct qmp_combo *qmp);
@@ -4330,19 +4332,27 @@ static int qmp_combo_dp_power_off(struct phy *phy)
 	qmp->dp_powered_on = false;
 
 	/*
-	 * Apply an orientation change that came in while DP was running,
-	 * unless the PHY got switched to USB4 meanwhile, which has no
-	 * orientation handling and must not be reset under the USB4 router.
+	 * Apply the orientation and mode changes that came in while DP was
+	 * running, with a single PHY reconfiguration. Drop them if the PHY got
+	 * switched to USB4 meanwhile: there is no orientation handling in USB4
+	 * mode and the PHY must not be reset under the USB4 router.
 	 */
-	if (qmp->pending_orientation != TYPEC_ORIENTATION_NONE) {
+	if (qmp->pending_orientation != TYPEC_ORIENTATION_NONE ||
+	    qmp->mode_change_pending) {
+		enum qmpphy_mode mode = qmp->qmpphy_mode;
+
 		if (!qmp->usb4_init_count) {
-			qmp->orientation = qmp->pending_orientation;
+			if (qmp->pending_orientation != TYPEC_ORIENTATION_NONE)
+				qmp->orientation = qmp->pending_orientation;
+			if (qmp->mode_change_pending)
+				mode = qmp->pending_mode;
 
 			if (qmp->init_count)
-				qmp_combo_reconfigure_phy(qmp, qmp->qmpphy_mode);
+				qmp_combo_reconfigure_phy(qmp, mode);
 		}
 
 		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
+		qmp->mode_change_pending = false;
 	}
 
 	mutex_unlock(&qmp->phy_mutex);
@@ -5206,12 +5216,21 @@ static int qmp_combo_typec_mux_set(struct typec_mux_dev *mux, struct typec_mux_s
 	}
 
 	if (new_mode == qmp->qmpphy_mode) {
+		/* Switched back before a deferred change got applied */
+		qmp->mode_change_pending = false;
 		dev_dbg(qmp->dev, "typec_mux_set: same qmpphy mode, bail out\n");
 		return 0;
 	}
 
+	/*
+	 * Don't pull the lanes from under a running DP link. Remember the new
+	 * mode and apply it once the DP PHY is powered off.
+	 */
 	if (qmp->qmpphy_mode != QMPPHY_MODE_USB3_ONLY && qmp->dp_powered_on) {
-		dev_dbg(qmp->dev, "typec_mux_set: DP PHY is still in use, delaying switch\n");
+		dev_dbg(qmp->dev, "typec_mux_set: DP PHY is still in use, deferring mode %d\n",
+			new_mode);
+		qmp->pending_mode = new_mode;
+		qmp->mode_change_pending = true;
 		return 0;
 	}
 
@@ -5223,6 +5242,7 @@ static int qmp_combo_typec_mux_set(struct typec_mux_dev *mux, struct typec_mux_s
 		qmp->orientation = qmp->pending_orientation;
 		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
 	}
+	qmp->mode_change_pending = false;
 
 	/* The mux still receives Type-C events, even if all PHYs are uninitialized */
 	if (!qmp->init_count)

-- 
2.54.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
